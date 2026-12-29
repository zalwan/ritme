// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Ritme: Focus & Pomodoro Timer';

  @override
  String get appTagline => 'Focus and breaks, right on rhythm.';

  @override
  String get navFocus => 'Focus';

  @override
  String get navHistory => 'History';

  @override
  String get navTasks => 'Tasks';

  @override
  String get navSettings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get undo => 'Undo';

  @override
  String get modeFocus => 'Focus';

  @override
  String get modeShortBreak => 'Short Break';

  @override
  String get modeLongBreak => 'Long Break';

  @override
  String get segmentShortBreak => 'Short Break';

  @override
  String get segmentLongBreak => 'Long Break';

  @override
  String get timerStatusIdle => 'Tap start to focus';

  @override
  String get timerStatusRunning => 'Running…';

  @override
  String get timerStatusPaused => 'Paused — tap resume';

  @override
  String get timerStatusFinished => 'Session complete. Great work!';

  @override
  String finishAtTime(String time) {
    return 'Finished at $time';
  }

  @override
  String get taskSelectorLabel => 'Active task';

  @override
  String get noTask => 'No task';

  @override
  String taskProgress(int completed, int estimated) {
    return '$completed/$estimated sessions';
  }

  @override
  String get createTaskHint =>
      'Create a task in the Tasks tab to link your focus sessions.';

  @override
  String sessionCompletedNotice(String mode) {
    return '$mode session complete. Great work!';
  }

  @override
  String sessionCompletedTaskReachedNotice(String mode, String task) {
    return '$mode session complete. \"$task\" reached its estimate!';
  }

  @override
  String sessionSkippedNotice(String mode) {
    return '$mode session skipped.';
  }

  @override
  String notificationSessionFinishedTitle(String mode) {
    return '$mode session finished';
  }

  @override
  String notificationSessionFinishedBody(String mode) {
    return 'Your $mode time is up. Open Ritme to continue.';
  }

  @override
  String notificationTimeRemaining(String remaining, String time) {
    return '$remaining left • finishes at $time';
  }

  @override
  String notificationRemainingTime(String remaining) {
    return '$remaining left';
  }

  @override
  String get notifChannelSessionName => 'Pomodoro sessions';

  @override
  String get notifChannelSessionDesc => 'Pomodoro session finish reminders';

  @override
  String get notifChannelTimerName => 'Running timer';

  @override
  String get notifChannelTimerDesc => 'Running session countdown status';

  @override
  String get notifActionPause => 'Pause';

  @override
  String get notifActionResume => 'Resume';

  @override
  String get notifActionSkip => 'Skip';

  @override
  String notifSessionRunningTitle(String mode) {
    return '$mode session running';
  }

  @override
  String notifSessionPausedTitle(String mode) {
    return '$mode session paused';
  }

  @override
  String get tasksEmptyTitle => 'No tasks yet';

  @override
  String get tasksEmptyBody =>
      'Tap the New task button to write down the work you want to get done.';

  @override
  String get newTask => 'New task';

  @override
  String get editTask => 'Edit task';

  @override
  String get taskNameLabel => 'Task name';

  @override
  String get taskNameHint => 'e.g. Write the weekly report';

  @override
  String get taskNotesLabel => 'Notes (optional)';

  @override
  String get estimatedPomodorosLabel => 'Estimated Pomodoros';

  @override
  String taskDeleted(String name) {
    return '\"$name\" deleted.';
  }

  @override
  String get deleteTaskTitle => 'Delete task?';

  @override
  String deleteTaskBody(String name) {
    return '\"$name\" will be permanently deleted.';
  }

  @override
  String get estimateReachedNote =>
      'Estimate reached — mark done when finished.';

  @override
  String get historyTitle => 'Session history';

  @override
  String get historyEmptyCount => 'No sessions recorded yet.';

  @override
  String historyCount(int count) {
    return '$count sessions recorded on this device.';
  }

  @override
  String get historyEmptyTitle => 'No history yet';

  @override
  String get historyEmptyBody =>
      'Finish your first focus session from the Focus tab and it will show up here.';

  @override
  String get deleteSessionTitle => 'Delete session?';

  @override
  String deleteSessionBody(String mode, String time) {
    return 'The $mode session at $time will be deleted from history.';
  }

  @override
  String get sessionDeleted => 'Session deleted from history.';

  @override
  String sessionDetailPlanned(int minutes) {
    return 'Planned duration: $minutes min';
  }

  @override
  String sessionDetailActual(String duration) {
    return 'Actual duration: $duration';
  }

  @override
  String get sessionDetailStatusCompleted => 'Status: Completed in full';

  @override
  String get sessionDetailStatusSkipped => 'Status: Skipped / partial';

  @override
  String sessionTaskLabel(String task) {
    return 'Task: $task';
  }

  @override
  String get statTodayFocus => 'Today\'s focus';

  @override
  String get statTotalFocusSessions => 'Total focus sessions';

  @override
  String get statTotalFocusTime => 'Total focus time';

  @override
  String get last7DaysTitle => 'Last 7 days';

  @override
  String get last7DaysSubtitle => 'Focus minutes per day (today on the right).';

  @override
  String get statTipEmpty =>
      'Start your first focus session to see weekly stats here.';

  @override
  String get statTipConsistent =>
      'Small consistency every day beats rare long sessions. Keep the rhythm!';

  @override
  String get settingsDurationTitle => 'Duration (minutes)';

  @override
  String get settingsShortBreak => 'Short break';

  @override
  String get settingsLongBreak => 'Long break';

  @override
  String get longBreakIntervalLabel => 'Long break interval (every … sessions)';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get settingsAutomationTitle => 'Automation';

  @override
  String get autoStartBreaksTitle => 'Auto-start breaks';

  @override
  String get autoStartBreaksSubtitle =>
      'Switch to break mode right after focus ends';

  @override
  String get autoStartFocusTitle => 'Auto-start focus';

  @override
  String get autoStartFocusSubtitle => 'Focus again right after a break ends';

  @override
  String get settingsSessionEndTitle => 'Session end';

  @override
  String get soundOnFinishTitle => 'Finish sound';

  @override
  String get soundOnFinishSubtitle => 'Play a short sound when a session ends';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageIndonesian => 'Bahasa Indonesia';

  @override
  String get settingsDataTitle => 'Data & about';

  @override
  String get aboutRitme => 'About Ritme';

  @override
  String get aboutSubtitle => 'App version and credits';

  @override
  String get versionUnavailable => 'Version unavailable';

  @override
  String versionLabel(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String get developedBy => 'Developed by';

  @override
  String get deleteAllData => 'Delete all data';

  @override
  String get deleteAllDataSubtitle =>
      'Deletes session history, tasks, and settings from this device.';

  @override
  String get deleteAllConfirmTitle => 'Delete all data?';

  @override
  String get deleteAllConfirmBody =>
      'All session history, tasks, and settings will be permanently deleted from this device. This action cannot be undone.';

  @override
  String get dataDeleted => 'All data deleted.';

  @override
  String get settingsNote =>
      'All data is stored on this device. Duration changes apply while the timer is idle.';

  @override
  String get welcomeTitle => 'Welcome to Ritme';

  @override
  String get welcomeBody =>
      'Focus, take breaks, and get your tasks done at the right rhythm.\n\nStart a focus session, set durations to fit your needs, then track your progress in the History tab.';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get tooltipReset => 'Reset';

  @override
  String get tooltipSkipSession => 'Skip session';
}
