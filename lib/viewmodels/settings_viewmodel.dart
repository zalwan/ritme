// ignore_for_file: prefer_initializing_formals
import 'package:flutter/foundation.dart';

import '../models/timer_settings.dart';
import '../repositories/session_repository.dart';
import '../repositories/settings_repository.dart';
import 'timer_viewmodel.dart';

class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel({
    required this._repository,
    required this._timerViewModel,
    required SessionRepository sessionRepository,
  }) : _sessionRepository = sessionRepository {
    _settings = _repository.load();
  }

  final SettingsRepository _repository;
  final TimerViewModel _timerViewModel;
  final SessionRepository _sessionRepository;

  TimerSettings _settings = const TimerSettings();

  TimerSettings get settings => _settings;

  Future<void> update(TimerSettings next) async {
    _settings = next;
    await _repository.save(next);
    _timerViewModel.applySettings(next);
    notifyListeners();
  }

  Future<void> clearAllData() async {
    await _timerViewModel.reset();
    await _sessionRepository.clearAll();
    await _repository.reset();
    _settings = const TimerSettings();
    _timerViewModel.applySettings(_settings);
    notifyListeners();
  }
}
