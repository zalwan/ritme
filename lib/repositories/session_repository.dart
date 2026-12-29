import '../models/pomodoro_session.dart';
import '../models/task_item.dart';

abstract interface class SessionRepository {
  Stream<List<PomodoroSession>> watchSessions();

  Future<List<PomodoroSession>> getSessions();

  Future<void> saveSession(PomodoroSession session);

  Future<void> deleteSession(String id);

  Stream<List<TaskItem>> watchTasks();

  Future<List<TaskItem>> getTasks();

  Future<void> saveTask(TaskItem task);

  Future<void> deleteTask(String id);

  Future<void> clearAll();
}
