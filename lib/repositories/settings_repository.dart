import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/timer_settings.dart';

class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String _prefix = 'ritme.settings.';

  TimerSettings load() {
    return TimerSettings(
      focusMinutes: _prefs.getInt('${_prefix}focus') ?? 25,
      shortBreakMinutes: _prefs.getInt('${_prefix}shortBreak') ?? 5,
      longBreakMinutes: _prefs.getInt('${_prefix}longBreak') ?? 15,
      longBreakInterval: _prefs.getInt('${_prefix}interval') ?? 4,
      autoStartBreaks: _prefs.getBool('${_prefix}autoBreaks') ?? false,
      autoStartPomodoros: _prefs.getBool('${_prefix}autoPomodoros') ?? false,
      soundOnFinish: _prefs.getBool('${_prefix}sound') ?? true,
    );
  }

  Future<void> save(TimerSettings settings) async {
    await _prefs.setInt('${_prefix}focus', settings.focusMinutes);
    await _prefs.setInt('${_prefix}shortBreak', settings.shortBreakMinutes);
    await _prefs.setInt('${_prefix}longBreak', settings.longBreakMinutes);
    await _prefs.setInt('${_prefix}interval', settings.longBreakInterval);
    await _prefs.setBool('${_prefix}autoBreaks', settings.autoStartBreaks);
    await _prefs.setBool(
      '${_prefix}autoPomodoros',
      settings.autoStartPomodoros,
    );
    await _prefs.setBool('${_prefix}sound', settings.soundOnFinish);
  }

  static const String localeKey = '${_prefix}localeCode';

  String loadLocaleCode() => _prefs.getString(localeKey) ?? 'en';

  Future<void> saveLocaleCode(String code) async {
    await _prefs.setString(localeKey, code);
  }

  static const String selectedTaskKey = '${_prefix}selectedTaskId';

  String? loadSelectedTaskId() => _prefs.getString(selectedTaskKey);

  Future<void> saveSelectedTaskId(String? taskId) async {
    if (taskId == null) {
      await _prefs.remove(selectedTaskKey);
    } else {
      await _prefs.setString(selectedTaskKey, taskId);
    }
  }

  static const String checkpointModeKey = '${_prefix}checkpoint.mode';
  static const String checkpointFinishAtKey = '${_prefix}checkpoint.finishAt';
  static const String checkpointTotalKey = '${_prefix}checkpoint.totalSeconds';
  static const String checkpointPomodorosKey =
      '${_prefix}checkpoint.completedPomodoros';
  static const String checkpointTaskIdKey = '${_prefix}checkpoint.taskId';
  static const String checkpointTaskTitleKey =
      '${_prefix}checkpoint.taskTitle';

  Future<void> saveTimerCheckpoint({
    required String modeKey,
    required DateTime finishAt,
    required int totalSeconds,
    required int completedPomodoros,
    String? taskId,
    String? taskTitle,
  }) async {
    await _prefs.setString(checkpointModeKey, modeKey);
    await _prefs.setString(checkpointFinishAtKey, finishAt.toIso8601String());
    await _prefs.setInt(checkpointTotalKey, totalSeconds);
    await _prefs.setInt(checkpointPomodorosKey, completedPomodoros);
    if (taskId == null) {
      await _prefs.remove(checkpointTaskIdKey);
    } else {
      await _prefs.setString(checkpointTaskIdKey, taskId);
    }
    if (taskTitle == null) {
      await _prefs.remove(checkpointTaskTitleKey);
    } else {
      await _prefs.setString(checkpointTaskTitleKey, taskTitle);
    }
  }

  Future<void> clearTimerCheckpoint() async {
    await _prefs.remove(checkpointModeKey);
    await _prefs.remove(checkpointFinishAtKey);
    await _prefs.remove(checkpointTotalKey);
    await _prefs.remove(checkpointPomodorosKey);
    await _prefs.remove(checkpointTaskIdKey);
    await _prefs.remove(checkpointTaskTitleKey);
  }

  Future<void> reset() async {
    for (final key in _prefs.getKeys().toList()) {
      if (key.startsWith(_prefix) || key == AppConstants.welcomeSeenKey) {
        await _prefs.remove(key);
      }
    }
  }
}
