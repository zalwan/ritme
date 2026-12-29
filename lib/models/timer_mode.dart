import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../l10n/app_localizations.dart';

enum TimerMode {
  focus,
  shortBreak,
  longBreak;

  const TimerMode();

  String labelFor(AppLocalizations l10n) => switch (this) {
    TimerMode.focus => l10n.modeFocus,
    TimerMode.shortBreak => l10n.modeShortBreak,
    TimerMode.longBreak => l10n.modeLongBreak,
  };

  Color get color => switch (this) {
    TimerMode.focus => ModeColors.focus,
    TimerMode.shortBreak => ModeColors.shortBreak,
    TimerMode.longBreak => ModeColors.longBreak,
  };

  String get storageKey => name;

  bool get isBreak => this != TimerMode.focus;

  static TimerMode fromStorageKey(String? value) {
    return TimerMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => TimerMode.focus,
    );
  }
}
