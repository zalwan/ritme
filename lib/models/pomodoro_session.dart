import 'timer_mode.dart';

class PomodoroSession {
  const PomodoroSession({
    required this.id,
    required this.mode,
    required this.plannedDurationSeconds,
    required this.actualDurationSeconds,
    required this.completed,
    required this.finishedAt,
  });

  final String id;
  final TimerMode mode;
  final int plannedDurationSeconds;
  final int actualDurationSeconds;
  final bool completed;
  final DateTime finishedAt;

  bool get isFocus => mode == TimerMode.focus;
}
