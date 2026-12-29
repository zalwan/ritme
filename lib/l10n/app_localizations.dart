import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Ritme: Focus & Pomodoro Timer'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Focus and breaks, right on rhythm.'**
  String get appTagline;

  /// No description provided for @navFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get navFocus;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get navTasks;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @modeFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get modeFocus;

  /// No description provided for @modeShortBreak.
  ///
  /// In en, this message translates to:
  /// **'Short Break'**
  String get modeShortBreak;

  /// No description provided for @modeLongBreak.
  ///
  /// In en, this message translates to:
  /// **'Long Break'**
  String get modeLongBreak;

  /// No description provided for @segmentShortBreak.
  ///
  /// In en, this message translates to:
  /// **'Short Break'**
  String get segmentShortBreak;

  /// No description provided for @segmentLongBreak.
  ///
  /// In en, this message translates to:
  /// **'Long Break'**
  String get segmentLongBreak;

  /// No description provided for @timerStatusIdle.
  ///
  /// In en, this message translates to:
  /// **'Tap start to focus'**
  String get timerStatusIdle;

  /// No description provided for @timerStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running…'**
  String get timerStatusRunning;

  /// No description provided for @timerStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused — tap resume'**
  String get timerStatusPaused;

  /// No description provided for @timerStatusFinished.
  ///
  /// In en, this message translates to:
  /// **'Session complete. Great work!'**
  String get timerStatusFinished;

  /// No description provided for @finishAtTime.
  ///
  /// In en, this message translates to:
  /// **'Finished at {time}'**
  String finishAtTime(String time);

  /// No description provided for @taskSelectorLabel.
  ///
  /// In en, this message translates to:
  /// **'Active task'**
  String get taskSelectorLabel;

  /// No description provided for @noTask.
  ///
  /// In en, this message translates to:
  /// **'No task'**
  String get noTask;

  /// No description provided for @taskProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed}/{estimated} sessions'**
  String taskProgress(int completed, int estimated);

  /// No description provided for @createTaskHint.
  ///
  /// In en, this message translates to:
  /// **'Create a task in the Tasks tab to link your focus sessions.'**
  String get createTaskHint;

  /// No description provided for @sessionCompletedNotice.
  ///
  /// In en, this message translates to:
  /// **'{mode} session complete. Great work!'**
  String sessionCompletedNotice(String mode);

  /// No description provided for @sessionCompletedTaskReachedNotice.
  ///
  /// In en, this message translates to:
  /// **'{mode} session complete. \"{task}\" reached its estimate!'**
  String sessionCompletedTaskReachedNotice(String mode, String task);

  /// No description provided for @sessionSkippedNotice.
  ///
  /// In en, this message translates to:
  /// **'{mode} session skipped.'**
  String sessionSkippedNotice(String mode);

  /// No description provided for @notificationSessionFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'{mode} session finished'**
  String notificationSessionFinishedTitle(String mode);

  /// No description provided for @notificationSessionFinishedBody.
  ///
  /// In en, this message translates to:
  /// **'Your {mode} time is up. Open Ritme to continue.'**
  String notificationSessionFinishedBody(String mode);

  /// No description provided for @notificationTimeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{remaining} left • finishes at {time}'**
  String notificationTimeRemaining(String remaining, String time);

  /// No description provided for @notificationRemainingTime.
  ///
  /// In en, this message translates to:
  /// **'{remaining} left'**
  String notificationRemainingTime(String remaining);

  /// No description provided for @notifChannelSessionName.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro sessions'**
  String get notifChannelSessionName;

  /// No description provided for @notifChannelSessionDesc.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro session finish reminders'**
  String get notifChannelSessionDesc;

  /// No description provided for @notifChannelTimerName.
  ///
  /// In en, this message translates to:
  /// **'Running timer'**
  String get notifChannelTimerName;

  /// No description provided for @notifChannelTimerDesc.
  ///
  /// In en, this message translates to:
  /// **'Running session countdown status'**
  String get notifChannelTimerDesc;

  /// No description provided for @notifActionPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get notifActionPause;

  /// No description provided for @notifActionResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get notifActionResume;

  /// No description provided for @notifActionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get notifActionSkip;

  /// No description provided for @notifSessionRunningTitle.
  ///
  /// In en, this message translates to:
  /// **'{mode} session running'**
  String notifSessionRunningTitle(String mode);

  /// No description provided for @notifSessionPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'{mode} session paused'**
  String notifSessionPausedTitle(String mode);

  /// No description provided for @tasksEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get tasksEmptyTitle;

  /// No description provided for @tasksEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the New task button to write down the work you want to get done.'**
  String get tasksEmptyBody;

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get newTask;

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get editTask;

  /// No description provided for @taskNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Task name'**
  String get taskNameLabel;

  /// No description provided for @taskNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Write the weekly report'**
  String get taskNameHint;

  /// No description provided for @taskNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get taskNotesLabel;

  /// No description provided for @estimatedPomodorosLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated Pomodoros'**
  String get estimatedPomodorosLabel;

  /// No description provided for @taskDeleted.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" deleted.'**
  String taskDeleted(String name);

  /// No description provided for @deleteTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete task?'**
  String get deleteTaskTitle;

  /// No description provided for @deleteTaskBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be permanently deleted.'**
  String deleteTaskBody(String name);

  /// No description provided for @estimateReachedNote.
  ///
  /// In en, this message translates to:
  /// **'Estimate reached — mark done when finished.'**
  String get estimateReachedNote;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Session history'**
  String get historyTitle;

  /// No description provided for @historyEmptyCount.
  ///
  /// In en, this message translates to:
  /// **'No sessions recorded yet.'**
  String get historyEmptyCount;

  /// No description provided for @historyCount.
  ///
  /// In en, this message translates to:
  /// **'{count} sessions recorded on this device.'**
  String historyCount(int count);

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Finish your first focus session from the Focus tab and it will show up here.'**
  String get historyEmptyBody;

  /// No description provided for @deleteSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete session?'**
  String get deleteSessionTitle;

  /// No description provided for @deleteSessionBody.
  ///
  /// In en, this message translates to:
  /// **'The {mode} session at {time} will be deleted from history.'**
  String deleteSessionBody(String mode, String time);

  /// No description provided for @sessionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Session deleted from history.'**
  String get sessionDeleted;

  /// No description provided for @sessionDetailPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned duration: {minutes} min'**
  String sessionDetailPlanned(int minutes);

  /// No description provided for @sessionDetailActual.
  ///
  /// In en, this message translates to:
  /// **'Actual duration: {duration}'**
  String sessionDetailActual(String duration);

  /// No description provided for @sessionDetailStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Status: Completed in full'**
  String get sessionDetailStatusCompleted;

  /// No description provided for @sessionDetailStatusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Status: Skipped / partial'**
  String get sessionDetailStatusSkipped;

  /// No description provided for @sessionTaskLabel.
  ///
  /// In en, this message translates to:
  /// **'Task: {task}'**
  String sessionTaskLabel(String task);

  /// No description provided for @statTodayFocus.
  ///
  /// In en, this message translates to:
  /// **'Today\'s focus'**
  String get statTodayFocus;

  /// No description provided for @statTotalFocusSessions.
  ///
  /// In en, this message translates to:
  /// **'Total focus sessions'**
  String get statTotalFocusSessions;

  /// No description provided for @statTotalFocusTime.
  ///
  /// In en, this message translates to:
  /// **'Total focus time'**
  String get statTotalFocusTime;

  /// No description provided for @last7DaysTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7DaysTitle;

  /// No description provided for @last7DaysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Focus minutes per day (today on the right).'**
  String get last7DaysSubtitle;

  /// No description provided for @statTipEmpty.
  ///
  /// In en, this message translates to:
  /// **'Start your first focus session to see weekly stats here.'**
  String get statTipEmpty;

  /// No description provided for @statTipConsistent.
  ///
  /// In en, this message translates to:
  /// **'Small consistency every day beats rare long sessions. Keep the rhythm!'**
  String get statTipConsistent;

  /// No description provided for @settingsDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get settingsDurationTitle;

  /// No description provided for @settingsShortBreak.
  ///
  /// In en, this message translates to:
  /// **'Short break'**
  String get settingsShortBreak;

  /// No description provided for @settingsLongBreak.
  ///
  /// In en, this message translates to:
  /// **'Long break'**
  String get settingsLongBreak;

  /// No description provided for @longBreakIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Long break interval (every … sessions)'**
  String get longBreakIntervalLabel;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @settingsAutomationTitle.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get settingsAutomationTitle;

  /// No description provided for @autoStartBreaksTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-start breaks'**
  String get autoStartBreaksTitle;

  /// No description provided for @autoStartBreaksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to break mode right after focus ends'**
  String get autoStartBreaksSubtitle;

  /// No description provided for @autoStartFocusTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-start focus'**
  String get autoStartFocusTitle;

  /// No description provided for @autoStartFocusSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Focus again right after a break ends'**
  String get autoStartFocusSubtitle;

  /// No description provided for @settingsSessionEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Session end'**
  String get settingsSessionEndTitle;

  /// No description provided for @soundOnFinishTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish sound'**
  String get soundOnFinishTitle;

  /// No description provided for @soundOnFinishSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play a short sound when a session ends'**
  String get soundOnFinishSubtitle;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageIndonesian.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageIndonesian;

  /// No description provided for @settingsDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Data & about'**
  String get settingsDataTitle;

  /// No description provided for @aboutRitme.
  ///
  /// In en, this message translates to:
  /// **'About Ritme'**
  String get aboutRitme;

  /// No description provided for @aboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App version and credits'**
  String get aboutSubtitle;

  /// No description provided for @versionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Version unavailable'**
  String get versionUnavailable;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version} ({build})'**
  String versionLabel(String version, String build);

  /// No description provided for @developedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed by'**
  String get developedBy;

  /// No description provided for @deleteAllData.
  ///
  /// In en, this message translates to:
  /// **'Delete all data'**
  String get deleteAllData;

  /// No description provided for @deleteAllDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deletes session history, tasks, and settings from this device.'**
  String get deleteAllDataSubtitle;

  /// No description provided for @deleteAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all data?'**
  String get deleteAllConfirmTitle;

  /// No description provided for @deleteAllConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'All session history, tasks, and settings will be permanently deleted from this device. This action cannot be undone.'**
  String get deleteAllConfirmBody;

  /// No description provided for @dataDeleted.
  ///
  /// In en, this message translates to:
  /// **'All data deleted.'**
  String get dataDeleted;

  /// No description provided for @settingsNote.
  ///
  /// In en, this message translates to:
  /// **'All data is stored on this device. Duration changes apply while the timer is idle.'**
  String get settingsNote;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Ritme'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Focus, take breaks, and get your tasks done at the right rhythm.\n\nStart a focus session, set durations to fit your needs, then track your progress in the History tab.'**
  String get welcomeBody;

  /// No description provided for @welcomeStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcomeStart;

  /// No description provided for @tooltipReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get tooltipReset;

  /// No description provided for @tooltipSkipSession.
  ///
  /// In en, this message translates to:
  /// **'Skip session'**
  String get tooltipSkipSession;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
