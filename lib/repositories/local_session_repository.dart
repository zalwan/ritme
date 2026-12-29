import '../data/app_database.dart';
import '../models/pomodoro_session.dart';
import '../models/task_item.dart';
import '../models/timer_mode.dart';
import 'session_repository.dart';

class LocalSessionRepository implements SessionRepository {
  LocalSessionRepository(this._db);

  final AppDatabase _db;

  PomodoroSession _sessionFromRow(SessionRow row) {
    return PomodoroSession(
      id: row.id,
      mode: TimerMode.fromStorageKey(row.mode),
      plannedDurationSeconds: row.plannedDurationSeconds,
      actualDurationSeconds: row.actualDurationSeconds,
      completed: row.completed,
      finishedAt: row.finishedAt,
      taskId: row.taskId,
      taskTitle: row.taskTitle,
    );
  }

  SessionRow _rowFromSession(PomodoroSession s) {
    return SessionRow(
      id: s.id,
      mode: s.mode.storageKey,
      plannedDurationSeconds: s.plannedDurationSeconds,
      actualDurationSeconds: s.actualDurationSeconds,
      completed: s.completed,
      finishedAt: s.finishedAt,
      taskId: s.taskId,
      taskTitle: s.taskTitle,
    );
  }

  TaskItem _taskFromRow(TaskRow row) {
    return TaskItem(
      id: row.id,
      title: row.title,
      notes: row.notes,
      isDone: row.isDone,
      createdAt: row.createdAt,
      estimatedPomodoros: row.estimatedPomodoros,
      completedPomodoros: row.completedPomodoros,
    );
  }

  TaskRow _rowFromTask(TaskItem t) {
    return TaskRow(
      id: t.id,
      title: t.title,
      notes: t.notes,
      isDone: t.isDone,
      createdAt: t.createdAt,
      estimatedPomodoros: t.estimatedPomodoros,
      completedPomodoros: t.completedPomodoros,
    );
  }

  @override
  Stream<List<PomodoroSession>> watchSessions() =>
      _db.watchSessions().map((rows) => rows.map(_sessionFromRow).toList());

  @override
  Future<List<PomodoroSession>> getSessions() async =>
      (await _db.getSessionsOnce()).map(_sessionFromRow).toList();

  @override
  Future<void> saveSession(PomodoroSession item) =>
      _db.upsertSession(_rowFromSession(item));

  @override
  Future<void> deleteSession(String id) => _db.deleteSession(id);

  @override
  Stream<List<TaskItem>> watchTasks() =>
      _db.watchTasks().map((rows) => rows.map(_taskFromRow).toList());

  @override
  Future<List<TaskItem>> getTasks() async =>
      (await _db.getTasksOnce()).map(_taskFromRow).toList();

  @override
  Future<void> saveTask(TaskItem item) => _db.upsertTask(_rowFromTask(item));

  @override
  Future<void> deleteTask(String id) => _db.deleteTask(id);

  @override
  Future<void> clearAll() => _db.clearAll();
}
