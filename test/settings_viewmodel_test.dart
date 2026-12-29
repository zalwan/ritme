import 'package:flutter_test/flutter_test.dart';
import 'package:ritme/core/constants/app_constants.dart';
import 'package:ritme/data/app_database.dart';
import 'package:ritme/models/task_item.dart';
import 'package:ritme/models/timer_settings.dart';
import 'package:ritme/repositories/local_session_repository.dart';
import 'package:ritme/repositories/settings_repository.dart';
import 'package:ritme/services/audio_service.dart';
import 'package:ritme/services/timer_service.dart';
import 'package:ritme/viewmodels/settings_viewmodel.dart';
import 'package:ritme/viewmodels/timer_viewmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fake_notification_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('clearAllData mengosongkan data dan mengembalikan setelan awal', () async {
    SharedPreferences.setMockInitialValues({
      AppConstants.welcomeSeenKey: true,
    });
    final prefs = await SharedPreferences.getInstance();
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);
    final settingsRepo = SettingsRepository(prefs);

    final timer = TimerViewModel(
      timerService: TimerService(
        tickInterval: const Duration(milliseconds: 20),
      ),
      repository: repo,
      settingsRepository: settingsRepo,
      notificationService: FakeNotificationService(),
      audioService: AudioService(),
    );
    addTearDown(timer.dispose);

    final vm = SettingsViewModel(
      repository: settingsRepo,
      timerViewModel: timer,
      sessionRepository: repo,
    );
    await vm.update(const TimerSettings(focusMinutes: 45));

    await repo.saveTask(
      TaskItem(
        id: 't1',
        title: 'Tugas',
        notes: '',
        isDone: false,
        createdAt: DateTime(2026),
      ),
    );

    await vm.clearAllData();

    expect(await repo.getTasks(), isEmpty);
    expect(await repo.getSessions(), isEmpty);
    expect(vm.settings.focusMinutes, 25);
    expect(settingsRepo.load().focusMinutes, 25);
    expect(timer.settings.focusMinutes, 25);
    expect(prefs.getBool(AppConstants.welcomeSeenKey), isNull);
  });
}
