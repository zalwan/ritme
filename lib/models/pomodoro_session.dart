import 'timer_mode.dart';

class PomodoroSession {
  const PomodoroSession({
    required this.id,
    required this.mode,
    required this.plannedDurationSeconds,
    required this.actualDurationSeconds,
    required this.completed,
    required this.finishedAt,
    this.taskId,
    this.taskTitle,
  });

  final String id;
  final TimerMode mode;
  final int plannedDurationSeconds;
  final int actualDurationSeconds;
  final bool completed;
  final DateTime finishedAt;

  /// Task this focus session was linked to, if any.
  final String? taskId;

  /// Snapshot of the task title at finish time, so history stays correct
  /// even if the task is later renamed or deleted.
  final String? taskTitle;

  bool get isFocus => mode == TimerMode.focus;
}
