import 'dart:async';
import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../l10n/app_localizations.dart';

import '../models/pomodoro_session.dart';
import '../models/timer_mode.dart';
import '../models/timer_settings.dart';
import '../repositories/session_repository.dart';
import '../repositories/settings_repository.dart';
import '../services/audio_service.dart';
import '../services/notification_service.dart';
import '../services/timer_service.dart';

enum TimerPhase { idle, running, paused, finished }

class TimerViewModel extends ChangeNotifier {
  // ignore: prefer_initializing_formals
  TimerViewModel({
    required TimerService timerService,
    required this._repository,
    required this._settingsRepository,
    required NotificationService notificationService,
    required AudioService audioService,
    Uuid? uuid,
  }) : _timer = timerService,
       _notifications = notificationService,
       _audio = audioService,
       _uuid = uuid ?? const Uuid() {
    _notifications.setTimerActionHandler(_handleNotificationAction);
    _selectedTaskId = _settingsRepository.loadSelectedTaskId();
    _settings = _settingsRepository.load();
    _remaining = _settings.durationFor(_mode);
    _subscriptions.add(
      _timer.ticks.listen((left) {
        _remaining = left;
        final second = left.inSeconds;
        if (_phase == TimerPhase.running && second != _lastNotifiedSecond) {
          _lastNotifiedSecond = second;
          unawaited(_showRunningTimerNotification(remaining: left));
        }
        notifyListeners();
      }),
    );
    _subscriptions.add(_timer.onFinished.listen((_) => _handleFinished()));
  }

  final TimerService _timer;
  final SessionRepository _repository;
  final SettingsRepository _settingsRepository;
  final NotificationService _notifications;
  final AudioService _audio;
  final Uuid _uuid;

  final List<StreamSubscription<dynamic>> _subscriptions = [];

  TimerSettings _settings = const TimerSettings();
  TimerMode _mode = TimerMode.focus;
  TimerPhase _phase = TimerPhase.idle;
  Duration _remaining = const Duration(minutes: 25);
  Duration _currentTotal = const Duration(minutes: 25);
  int _completedPomodoros = 0;
  String? _selectedTaskId;
  String? _activeTaskId;
  String? _activeTaskTitle;
  DateTime? _finishAt;
  String? _notice;
  int? _lastNotifiedSecond;

  TimerSettings get settings => _settings;
  TimerMode get mode => _mode;
  TimerPhase get phase => _phase;
  Duration get remaining => _remaining;
  Duration get currentTotal => _currentTotal;
  int get completedPomodoros => _completedPomodoros;
  String? get selectedTaskId => _selectedTaskId;
  String? get activeTaskId => _activeTaskId;
  DateTime? get finishAt => _finishAt;
  String? get notice => _notice;

  bool get isRunning => _phase == TimerPhase.running;
  bool get isPaused => _phase == TimerPhase.paused;
  bool get isIdle => _phase == TimerPhase.idle;
  bool get isFinished => _phase == TimerPhase.finished;

  double get progress {
    if (_currentTotal.inMilliseconds <= 0) return 0;
    final value = _remaining.inMilliseconds / _currentTotal.inMilliseconds;
    return value.clamp(0.0, 1.0);
  }

  AppLocalizations get _l10n =>
      lookupAppLocalizations(Locale(_settingsRepository.loadLocaleCode()));

  String? get finishLabel {
    final at = _finishAt;
    if (at == null || _phase != TimerPhase.running) return null;
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    return _l10n.finishAtTime('$hh:$mm');
  }

  void consumeNotice() {
    _notice = null;
  }

  Future<void> start({bool permissionPrompt = true}) async {
    if (_phase == TimerPhase.running) return;

    if (permissionPrompt) {
      await _notifications.requestPermission();
    }

    final total = _settings.durationFor(_mode);
    _currentTotal = total;
    _remaining = total;
    _finishAt = DateTime.now().add(total);
    await _captureActiveTask();

    _timer.start(total);
    _phase = TimerPhase.running;
    _lastNotifiedSecond = total.inSeconds;
    await _scheduleNotification();
    await _showRunningTimerNotification();
    await _settingsRepository.saveTimerCheckpoint(
      modeKey: _mode.storageKey,
      finishAt: _finishAt!,
      totalSeconds: total.inSeconds,
      completedPomodoros: _completedPomodoros,
      taskId: _activeTaskId,
      taskTitle: _activeTaskTitle,
    );
    notifyListeners();
  }

  Future<void> pause() async {
    if (_phase != TimerPhase.running) return;
    _timer.pause();
    _phase = TimerPhase.paused;
    _lastNotifiedSecond = null;
    await _notifications.cancelSessionNotification();
    await _notifications.showTimerPaused(
      modeLabel: _mode.labelFor(_l10n),
      remaining: _remaining,
    );
    notifyListeners();
  }

  Future<void> resume() async {
    if (_phase != TimerPhase.paused) return;
    _timer.resume();
    _phase = TimerPhase.running;
    _finishAt = DateTime.now().add(_remaining);
    _lastNotifiedSecond = _remaining.inSeconds;
    await _scheduleNotification();
    await _showRunningTimerNotification();
    if (_activeTaskId == null) await _captureActiveTask();
    await _settingsRepository.saveTimerCheckpoint(
      modeKey: _mode.storageKey,
      finishAt: _finishAt!,
      totalSeconds: _currentTotal.inSeconds,
      completedPomodoros: _completedPomodoros,
      taskId: _activeTaskId,
      taskTitle: _activeTaskTitle,
    );
    notifyListeners();
  }

  Future<void> reset() async {
    _timer.reset();
    _activeTaskId = null;
    _activeTaskTitle = null;
    _phase = TimerPhase.idle;
    _remaining = _settings.durationFor(_mode);
    _currentTotal = _remaining;
    _finishAt = null;
    _lastNotifiedSecond = null;
    await _notifications.cancelSessionNotification();
    await _notifications.cancelTimerNotification();
    await _settingsRepository.clearTimerCheckpoint();
    notifyListeners();
  }

  Future<void> skip() async {
    if (_phase == TimerPhase.idle) return;
    await _finishCurrentSession(completed: false, viaSkip: true);
  }

  Future<void> _handleFinished() async {
    if (_phase != TimerPhase.running) return;
    await _finishCurrentSession(completed: true, viaSkip: false);
  }

  Future<void> _finishCurrentSession({
    required bool completed,
    required bool viaSkip,
  }) async {
    final elapsedSeconds = (_currentTotal.inSeconds - _remaining.inSeconds)
        .clamp(0, _currentTotal.inSeconds);
    final actualSeconds = completed ? _currentTotal.inSeconds : elapsedSeconds;

    _timer.reset();
    _phase = TimerPhase.finished;
    _remaining = Duration.zero;
    _finishAt = null;
    _lastNotifiedSecond = null;
    final finishedAt = DateTime.now();

    await _notifications.cancelSessionNotification();
    await _notifications.cancelTimerNotification();
    await _settingsRepository.clearTimerCheckpoint();

    final isFocusCompleted = _mode == TimerMode.focus && completed;
    final session = PomodoroSession(
      id: _uuid.v4(),
      mode: _mode,
      plannedDurationSeconds: _currentTotal.inSeconds,
      actualDurationSeconds: actualSeconds,
      completed: completed,
      finishedAt: finishedAt,
      taskId: isFocusCompleted ? _activeTaskId : null,
      taskTitle: isFocusCompleted ? _activeTaskTitle : null,
    );
    await _repository.saveSession(session);

    String? incrementedTaskTitle;
    var taskEstimateReached = false;
    if (isFocusCompleted) {
      _completedPomodoros++;
      if (_activeTaskId != null) {
        final tasks = await _repository.getTasks();
        for (final task in tasks) {
          if (task.id != _activeTaskId || task.isDone) continue;
          final updated = task.copyWith(
            completedPomodoros: task.completedPomodoros + 1,
          );
          await _repository.saveTask(updated);
          incrementedTaskTitle = updated.title;
          taskEstimateReached =
              updated.completedPomodoros >= updated.estimatedPomodoros;
          break;
        }
      }
    }
    _activeTaskId = null;
    _activeTaskTitle = null;

    if (_settings.soundOnFinish && !viaSkip) {
      await _audio.playFinishChime(enabled: true);
    }

    final modeLabel = _mode.labelFor(_l10n);
    _notice = !completed
        ? _l10n.sessionSkippedNotice(modeLabel)
        : taskEstimateReached && incrementedTaskTitle != null
        ? _l10n.sessionCompletedTaskReachedNotice(
            modeLabel,
            incrementedTaskTitle,
          )
        : _l10n.sessionCompletedNotice(modeLabel);

    final nextMode = _nextModeAfter(_mode);
    _mode = nextMode;
    _remaining = _settings.durationFor(_mode);
    _currentTotal = _remaining;

    final shouldAutoStart =
        (_mode.isBreak && _settings.autoStartBreaks) ||
        (!_mode.isBreak && _settings.autoStartPomodoros);
    if (shouldAutoStart && completed) {
      await start(permissionPrompt: false);
    }
    notifyListeners();
  }

  TimerMode _nextModeAfter(TimerMode finished) {
    if (finished != TimerMode.focus) return TimerMode.focus;
    final remainder = _settings.longBreakInterval <= 0
        ? 0
        : _completedPomodoros % _settings.longBreakInterval;
    if (_completedPomodoros > 0 && remainder == 0) {
      return TimerMode.longBreak;
    }
    return TimerMode.shortBreak;
  }

  Future<void> _handleNotificationAction(
    String actionId,
    String? payload,
  ) async {
    if (actionId == 'pause') {
      await pause();
    } else if (actionId == 'resume') {
      await resume();
    } else if (actionId == 'skip') {
      await skip();
    }
  }

  Future<void> _showRunningTimerNotification({Duration? remaining}) async {
    final at = _finishAt;
    if (at == null) return;
    final hh = at.hour.toString().padLeft(2, '0');
    final mm = at.minute.toString().padLeft(2, '0');
    final left = remaining ?? _remaining;
    await _notifications.showTimerCountdown(
      modeLabel: _mode.labelFor(_l10n),
      finishAt: at,
      body: _l10n.notificationTimeRemaining(
        _formatCountdown(left),
        '$hh:$mm',
      ),
    );
  }

  String _formatCountdown(Duration duration) {
    final totalSeconds = duration.inSeconds < 0 ? 0 : duration.inSeconds;
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Future<void> _scheduleNotification() async {
    final at = _finishAt;
    if (at == null) return;
    final modeLabel = _mode.labelFor(_l10n);
    await _notifications.scheduleSessionFinished(
      finishAt: at,
      title: _l10n.notificationSessionFinishedTitle(modeLabel),
      body: _l10n.notificationSessionFinishedBody(modeLabel.toLowerCase()),
    );
  }

  void applySettings(TimerSettings settings) {
    _settings = settings;
    if (_phase == TimerPhase.idle) {
      _remaining = _settings.durationFor(_mode);
      _currentTotal = _remaining;
    }
    notifyListeners();
  }

  void selectTask(String? taskId) {
    if (_phase == TimerPhase.running || _phase == TimerPhase.paused) return;
    if (taskId == _selectedTaskId) return;
    _selectedTaskId = taskId;
    unawaited(_settingsRepository.saveSelectedTaskId(taskId));
    notifyListeners();
  }

  Future<void> _captureActiveTask() async {
    _activeTaskId = null;
    _activeTaskTitle = null;
    if (_mode != TimerMode.focus || _selectedTaskId == null) return;
    _activeTaskId = _selectedTaskId;
    final tasks = await _repository.getTasks();
    for (final task in tasks) {
      if (task.id == _selectedTaskId) {
        _activeTaskTitle = task.title;
        break;
      }
    }
  }

  void selectMode(TimerMode mode) {
    if (_phase == TimerPhase.running || _phase == TimerPhase.paused) return;
    _mode = mode;
    _phase = TimerPhase.idle;
    _remaining = _settings.durationFor(_mode);
    _currentTotal = _remaining;
    _finishAt = null;
    notifyListeners();
  }

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      unawaited(sub.cancel());
    }
    _timer.dispose();
    super.dispose();
  }
}
