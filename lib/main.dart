import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'data/app_database.dart';
import 'repositories/local_session_repository.dart';
import 'repositories/settings_repository.dart';
import 'services/audio_service.dart';
import 'services/notification_service.dart';
import 'services/timer_service.dart';
import 'viewmodels/history_viewmodel.dart';
import 'viewmodels/settings_viewmodel.dart';
import 'viewmodels/task_viewmodel.dart';
import 'viewmodels/timer_viewmodel.dart';
import 'views/home_view.dart';
import 'widgets/welcome_dialog.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('en_US');
  await initializeDateFormatting('id_ID');

  final prefs = await SharedPreferences.getInstance();
  final db = AppDatabase.local();
  final localRepository = LocalSessionRepository(db);
  final settingsRepository = SettingsRepository(prefs);

  final notificationService = NotificationService();
  await notificationService.init(
    onTap: (_) {},
    localeCode: settingsRepository.loadLocaleCode(),
  );

  final audioService = AudioService();
  await audioService.init();

  runApp(
    RitmeApp(
      prefs: prefs,
      localRepository: localRepository,
      settingsRepository: settingsRepository,
      notificationService: notificationService,
      audioService: audioService,
    ),
  );
}

class RitmeApp extends StatelessWidget {
  const RitmeApp({
    super.key,
    required this.prefs,
    required this.localRepository,
    required this.settingsRepository,
    required this.notificationService,
    required this.audioService,
  });

  final SharedPreferences prefs;
  final LocalSessionRepository localRepository;
  final SettingsRepository settingsRepository;
  final NotificationService notificationService;
  final AudioService audioService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<LocalSessionRepository>.value(value: localRepository),
        Provider<SettingsRepository>.value(value: settingsRepository),
        Provider<NotificationService>.value(value: notificationService),
        Provider<AudioService>.value(value: audioService),
        ChangeNotifierProvider<TimerViewModel>(
          create: (_) => TimerViewModel(
            timerService: TimerService(),
            repository: localRepository,
            settingsRepository: settingsRepository,
            notificationService: notificationService,
            audioService: audioService,
          ),
        ),
        ChangeNotifierProvider<HistoryViewModel>(
          create: (_) => HistoryViewModel(localRepository),
        ),
        ChangeNotifierProvider<TaskViewModel>(
          create: (_) => TaskViewModel(localRepository),
        ),
        ChangeNotifierProvider<SettingsViewModel>(
          create: (context) => SettingsViewModel(
            repository: settingsRepository,
            timerViewModel: context.read<TimerViewModel>(),
            sessionRepository: localRepository,
            onLocaleChanged: notificationService.setLocaleCode,
          ),
        ),
      ],
      child: Consumer<SettingsViewModel>(
        builder: (context, settingsVm, _) => MaterialApp(
          title: lookupAppLocalizations(settingsVm.locale).appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.dark,
          locale: settingsVm.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: WelcomeGate(prefs: prefs, child: const HomeView()),
        ),
      ),
    );
  }
}
