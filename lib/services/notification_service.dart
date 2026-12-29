import 'dart:async' show unawaited;
import 'dart:isolate';
import 'dart:ui' show IsolateNameServer, Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../l10n/app_localizations.dart';

const String timerActionPortName = 'ritme_notification_actions';

@pragma('vm:entry-point')
void notificationBackgroundResponseHandler(NotificationResponse response) {
  final actionId = response.actionId;
  if (actionId == null) return;
  final port = IsolateNameServer.lookupPortByName(timerActionPortName);
  port?.send(actionId);
}

class NotificationService {
  NotificationService([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  static const int sessionNotificationId = 1001;
  static const int timerNotificationId = 1003;
  static const String channelId = 'pomodoro_session';
  static const String timerChannelId = 'pomodoro_timer_v2';
  static const String oldTimerChannelId = 'pomodoro_timer';

  String _localeCode = 'en';

  AppLocalizations get _l10n =>
      lookupAppLocalizations(Locale(_localeCode));

  String get channelName => _l10n.notifChannelSessionName;
  String get timerChannelName => _l10n.notifChannelTimerName;

  void setLocaleCode(String code) {
    _localeCode = code;
    if (_initialized) unawaited(_createChannels());
  }

  bool _initialized = false;
  ReceivePort? _timerActionPort;

  Future<void> Function(String actionId, String? payload)? _timerActionHandler;

  void setTimerActionHandler(
    Future<void> Function(String actionId, String? payload)? handler,
  ) {
    _timerActionHandler = handler;
  }

  void _setupTimerActionPort() {
    if (_timerActionPort != null) return;
    final port = ReceivePort();
    _timerActionPort = port;
    IsolateNameServer.removePortNameMapping(timerActionPortName);
    IsolateNameServer.registerPortWithName(port.sendPort, timerActionPortName);
    port.listen((message) {
      if (message is! String) return;
      final handler = _timerActionHandler;
      if (handler != null) handler(message, null);
    });
  }

  Future<void> init({
    void Function(String? payload)? onTap,
    String? localeCode,
  }) async {
    if (localeCode != null) _localeCode = localeCode;
    if (_initialized) return;
    try {
      tz_data.initializeTimeZones();
      try {
        tz.setLocalLocation(tz.getLocation('Asia/Jakarta'));
      } catch (_) {
      }

      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const settings = InitializationSettings(android: androidSettings);
      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: (response) {
          final actionId = response.actionId;
          final handler = _timerActionHandler;
          if (actionId != null && handler != null) {
            handler(actionId, response.payload);
            return;
          }
          onTap?.call(response.payload);
        },
        onDidReceiveBackgroundNotificationResponse:
            notificationBackgroundResponseHandler,
      );
      _setupTimerActionPort();
      await _createChannels();
      _initialized = true;
    } catch (e) {
      debugPrint('NotificationService.init gagal: $e');
    }
  }

  Future<void> _createChannels() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin
    >();
    if (android == null) return;
    await android.deleteNotificationChannel(channelId: oldTimerChannelId);
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        channelId,
        channelName,
        description: _l10n.notifChannelSessionDesc,
        importance: Importance.high,
      ),
    );
    await android.createNotificationChannel(
      AndroidNotificationChannel(
        timerChannelId,
        timerChannelName,
        description: _l10n.notifChannelTimerDesc,
        importance: Importance.defaultImportance,
        playSound: false,
        enableVibration: false,
        showBadge: false,
      ),
    );
  }

  Future<bool> requestPermission() async {
    if (!_initialized) await init();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android == null) return true;
    try {
      return await android.requestNotificationsPermission() ?? true;
    } catch (_) {
      return false;
    }
  }

  Future<void> scheduleSessionFinished({
    required DateTime finishAt,
    required String title,
    required String body,
    bool exact = true,
  }) async {
    if (!_initialized) await init();
    final scheduled = tz.TZDateTime.from(finishAt, tz.local);
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: _l10n.notifChannelSessionDesc,
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
    try {
      await _plugin.zonedSchedule(
        id: sessionNotificationId,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: exact
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
        payload: 'session_finished',
      );
    } on PlatformException {
      if (exact) {
        await scheduleSessionFinished(
          finishAt: finishAt,
          title: title,
          body: body,
          exact: false,
        );
      }
    } catch (_) {
    }
  }

  Future<void> cancelSessionNotification() async {
    try {
      await _plugin.cancel(id: sessionNotificationId);
    } catch (_) {
    }
  }

  Future<void> showTimerCountdown({
    required String modeLabel,
    required DateTime finishAt,
    required String body,
  }) async {
    if (!_initialized) await init();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        timerChannelId,
        timerChannelName,
        channelDescription: _l10n.notifChannelTimerDesc,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        ongoing: true,
        autoCancel: false,
        onlyAlertOnce: true,
        showWhen: true,
        when: finishAt.millisecondsSinceEpoch,
        usesChronometer: true,
        chronometerCountDown: true,
        visibility: NotificationVisibility.public,
        playSound: false,
        enableVibration: false,
        actions: [
          AndroidNotificationAction(
            'pause',
            _l10n.notifActionPause,
            cancelNotification: false,
          ),
          AndroidNotificationAction(
            'skip',
            _l10n.notifActionSkip,
            cancelNotification: false,
          ),
        ],
      ),
    );
    try {
      await _plugin.show(
        id: timerNotificationId,
        title: _l10n.notifSessionRunningTitle(modeLabel),
        body: body,
        notificationDetails: details,
        payload: 'timer_running',
      );
    } catch (e) {
      debugPrint('NotificationService.showTimerCountdown gagal: $e');
    }
  }

  Future<void> showTimerPaused({
    required String modeLabel,
    required Duration remaining,
  }) async {
    if (!_initialized) await init();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        timerChannelId,
        timerChannelName,
        channelDescription: _l10n.notifChannelTimerDesc,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        ongoing: true,
        autoCancel: false,
        onlyAlertOnce: true,
        showWhen: false,
        visibility: NotificationVisibility.public,
        playSound: false,
        enableVibration: false,
        actions: [
          AndroidNotificationAction(
            'resume',
            _l10n.notifActionResume,
            cancelNotification: false,
          ),
          AndroidNotificationAction(
            'skip',
            _l10n.notifActionSkip,
            cancelNotification: false,
          ),
        ],
      ),
    );
    try {
      await _plugin.show(
        id: timerNotificationId,
        title: _l10n.notifSessionPausedTitle(modeLabel),
        body: _l10n.notificationRemainingTime(_formatClock(remaining)),
        notificationDetails: details,
        payload: 'timer_paused',
      );
    } catch (e) {
      debugPrint('NotificationService.showTimerPaused gagal: $e');
    }
  }

  Future<void> cancelTimerNotification() async {
    try {
      await _plugin.cancel(id: timerNotificationId);
    } catch (_) {
    }
  }

  String _formatClock(Duration duration) {
    final totalSeconds = duration.inSeconds < 0 ? 0 : duration.inSeconds;
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;
    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');
    return hours > 0 ? '$hours:$mm:$ss' : '$mm:$ss';
  }
}
