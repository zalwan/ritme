import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:ritme/core/theme/app_theme.dart';
import 'package:ritme/data/app_database.dart';
import 'package:ritme/models/task_item.dart';
import 'package:ritme/models/timer_settings.dart';
import 'package:ritme/repositories/local_session_repository.dart';
import 'package:ritme/repositories/settings_repository.dart';
import 'package:ritme/services/audio_service.dart';
import 'package:ritme/services/notification_service.dart';
import 'package:ritme/services/timer_service.dart';
import 'package:ritme/viewmodels/history_viewmodel.dart';
import 'package:ritme/viewmodels/settings_viewmodel.dart';
import 'package:ritme/viewmodels/task_viewmodel.dart';
import 'package:ritme/viewmodels/timer_viewmodel.dart';
import 'package:ritme/views/home_view.dart';
import 'package:ritme/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_notification_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Ritme',
      packageName: 'com.rizalsuryawan.ritme',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
      installerStore: null,
    );
  });

  Future<SharedPreferences> prefs() => SharedPreferences.getInstance();

  testWidgets('HomeView menampilkan 4 menu utama tanpa sisa identitas UAS', (
    tester,
  ) async {
    final p = await prefs();
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);
    final settingsRepo = SettingsRepository(p);

    final timerVm = TimerViewModel(
      timerService: TimerService(
        tickInterval: const Duration(milliseconds: 20),
      ),
      repository: repo,
      settingsRepository: settingsRepo,
      notificationService: FakeNotificationService(),
      audioService: AudioService(),
    );
    addTearDown(timerVm.dispose);
    final historyVm = HistoryViewModel(repo);
    addTearDown(historyVm.dispose);
    final taskVm = TaskViewModel(repo);
    addTearDown(taskVm.dispose);
    final settingsVm = SettingsViewModel(
      repository: settingsRepo,
      timerViewModel: timerVm,
      sessionRepository: repo,
    );
    addTearDown(settingsVm.dispose);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalSessionRepository>.value(value: repo),
          Provider<SettingsRepository>.value(value: settingsRepo),
          Provider<NotificationService>.value(value: FakeNotificationService()),
          Provider<AudioService>.value(value: AudioService()),
          ChangeNotifierProvider<TimerViewModel>.value(value: timerVm),
          ChangeNotifierProvider<HistoryViewModel>.value(value: historyVm),
          ChangeNotifierProvider<TaskViewModel>.value(value: taskVm),
          ChangeNotifierProvider<SettingsViewModel>.value(value: settingsVm),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const HomeView(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Focus'), findsWidgets);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    for (final forbidden in [
      'Profil',
      'Rizal Suryawan',
      '241011750067',
      'Universitas Pamulang',
      'Demo lokal',
      'Supabase',
      'FCM',
    ]) {
      expect(find.textContaining(forbidden), findsNothing);
    }

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -800));
    await tester.pumpAndSettle();

    expect(find.text('About Ritme'), findsOneWidget);
    expect(find.text('Delete all data'), findsOneWidget);
    expect(find.text('Catat lokasi GPS'), findsNothing);
  });

  testWidgets('TimerViewModel start, jeda, lanjut, dan reset', (tester) async {
    final p = await prefs();
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);
    final settingsRepo = SettingsRepository(p);
    await settingsRepo.save(const TimerSettings(focusMinutes: 1));

    final timerVm = TimerViewModel(
      timerService: TimerService(
        tickInterval: const Duration(milliseconds: 20),
      ),
      repository: repo,
      settingsRepository: settingsRepo,
      notificationService: FakeNotificationService(),
      audioService: AudioService(),
    );
    addTearDown(timerVm.dispose);

    await timerVm.start(permissionPrompt: false);
    expect(timerVm.phase, TimerPhase.running);
    await timerVm.pause();
    expect(timerVm.phase, TimerPhase.paused);
    await timerVm.resume();
    expect(timerVm.phase, TimerPhase.running);
    await timerVm.reset();
    expect(timerVm.phase, TimerPhase.idle);
    expect(timerVm.remaining, const Duration(minutes: 1));
  });

  testWidgets('skip mencatat durasi aktual sebagian, bukan durasi penuh', (
    tester,
  ) async {
    final p = await prefs();
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);
    final settingsRepo = SettingsRepository(p);
    await settingsRepo.save(const TimerSettings(focusMinutes: 1));

    final timerVm = TimerViewModel(
      timerService: TimerService(
        tickInterval: const Duration(milliseconds: 20),
      ),
      repository: repo,
      settingsRepository: settingsRepo,
      notificationService: FakeNotificationService(),
      audioService: AudioService(),
    );
    addTearDown(timerVm.dispose);

    await timerVm.start(permissionPrompt: false);
    await tester.pump(const Duration(milliseconds: 100));
    await timerVm.skip();

    final sessions = await repo.getSessions();
    expect(sessions, hasLength(1));
    expect(sessions.single.completed, isFalse);
    expect(sessions.single.plannedDurationSeconds, 60);
    expect(sessions.single.actualDurationSeconds, lessThan(60));
  });

  test('sesi fokus selesai penuh menambah progres tugas terpilih', () async {
    final p = await prefs();
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);
    final settingsRepo = SettingsRepository(p);
    await settingsRepo.save(
      const TimerSettings(focusMinutes: 1, soundOnFinish: false),
    );
    await repo.saveTask(
      TaskItem(
        id: 't1',
        title: 'Menulis laporan',
        notes: '',
        isDone: false,
        createdAt: DateTime(2026, 1, 2, 8),
        estimatedPomodoros: 2,
      ),
    );

    final timerService = TimerService(
      tickInterval: const Duration(milliseconds: 10),
    );
    final timerVm = TimerViewModel(
      timerService: timerService,
      repository: repo,
      settingsRepository: settingsRepo,
      notificationService: FakeNotificationService(),
      audioService: AudioService(),
    );
    addTearDown(timerVm.dispose);

    timerVm.selectTask('t1');
    expect(timerVm.selectedTaskId, 't1');

    await timerVm.start(permissionPrompt: false);
    expect(timerVm.phase, TimerPhase.running);
    // Trigger the timer service's finished event without waiting a minute.
    timerService.start(Duration.zero);
    await Future<void>.delayed(const Duration(milliseconds: 300));

    final tasks = await repo.getTasks();
    expect(tasks.single.completedPomodoros, 1);

    final sessions = await repo.getSessions();
    expect(sessions, hasLength(1));
    expect(sessions.single.completed, isTrue);
    expect(sessions.single.taskId, 't1');
    expect(sessions.single.taskTitle, 'Menulis laporan');
  });

  test('skip tidak menambah progres tugas dan pilihan terkunci saat jalan', () async {
    final p = await prefs();
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);
    final settingsRepo = SettingsRepository(p);
    await settingsRepo.save(const TimerSettings(focusMinutes: 1));
    await repo.saveTask(
      TaskItem(
        id: 't1',
        title: 'Menulis laporan',
        notes: '',
        isDone: false,
        createdAt: DateTime(2026, 1, 2, 8),
        estimatedPomodoros: 2,
      ),
    );

    final timerVm = TimerViewModel(
      timerService: TimerService(
        tickInterval: const Duration(milliseconds: 20),
      ),
      repository: repo,
      settingsRepository: settingsRepo,
      notificationService: FakeNotificationService(),
      audioService: AudioService(),
    );
    addTearDown(timerVm.dispose);

    timerVm.selectTask('t1');
    await timerVm.start(permissionPrompt: false);
    timerVm.selectTask('t2');
    expect(timerVm.selectedTaskId, 't1');

    await timerVm.skip();

    final tasks = await repo.getTasks();
    expect(tasks.single.completedPomodoros, 0);

    final sessions = await repo.getSessions();
    expect(sessions.single.completed, isFalse);
    expect(sessions.single.taskId, isNull);
    expect(sessions.single.taskTitle, isNull);
  });
}
