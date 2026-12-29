// ignore_for_file: prefer_initializing_formals
import 'dart:ui' show Locale;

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
    void Function(String localeCode)? onLocaleChanged,
  }) : _sessionRepository = sessionRepository,
       _onLocaleChanged = onLocaleChanged {
    _settings = _repository.load();
    _localeCode = _repository.loadLocaleCode();
  }

  final SettingsRepository _repository;
  final TimerViewModel _timerViewModel;
  final SessionRepository _sessionRepository;
  final void Function(String localeCode)? _onLocaleChanged;

  TimerSettings _settings = const TimerSettings();
  String _localeCode = 'en';

  TimerSettings get settings => _settings;

  String get localeCode => _localeCode;
  Locale get locale => Locale(_localeCode);

  Future<void> setLocaleCode(String code) async {
    if (code == _localeCode) return;
    _localeCode = code;
    await _repository.saveLocaleCode(code);
    _onLocaleChanged?.call(code);
    notifyListeners();
  }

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
    _localeCode = _repository.loadLocaleCode();
    _onLocaleChanged?.call(_localeCode);
    _timerViewModel.applySettings(_settings);
    notifyListeners();
  }
}
