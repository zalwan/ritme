import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DataClassName('SessionRow')
class PomodoroSessions extends Table {
  TextColumn get id => text()();
  TextColumn get mode => text()();
  IntColumn get plannedDurationSeconds => integer()();
  IntColumn get actualDurationSeconds => integer()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
  DateTimeColumn get finishedAt => dateTime()();
  TextColumn get taskId => text().nullable()();
  TextColumn get taskTitle => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TaskRow')
class TaskItems extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get estimatedPomodoros =>
      integer().withDefault(const Constant(1))();
  IntColumn get completedPomodoros =>
      integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [PomodoroSessions, TaskItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.local() => AppDatabase(driftDatabase(name: 'ritme'));

  factory AppDatabase.memory() =>
      AppDatabase(NativeDatabase.memory(logStatements: false));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(pomodoroSessions, pomodoroSessions.taskId);
        await m.addColumn(pomodoroSessions, pomodoroSessions.taskTitle);
      }
    },
  );

  Stream<List<SessionRow>> watchSessions() => (select(
    pomodoroSessions,
  )..orderBy([(t) => OrderingTerm.desc(t.finishedAt)])).watch();

  Future<List<SessionRow>> getSessionsOnce() => (select(
    pomodoroSessions,
  )..orderBy([(t) => OrderingTerm.desc(t.finishedAt)])).get();

  Future<void> upsertSession(SessionRow row) =>
      into(pomodoroSessions).insertOnConflictUpdate(row);

  Future<void> deleteSession(String id) =>
      (delete(pomodoroSessions)..where((t) => t.id.equals(id))).go();

  Stream<List<TaskRow>> watchTasks() => (select(
    taskItems,
  )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();

  Future<List<TaskRow>> getTasksOnce() => (select(
    taskItems,
  )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).get();

  Future<void> upsertTask(TaskRow row) =>
      into(taskItems).insertOnConflictUpdate(row);

  Future<void> deleteTask(String id) =>
      (delete(taskItems)..where((t) => t.id.equals(id))).go();

  Future<void> clearAll() => transaction(() async {
    await delete(pomodoroSessions).go();
    await delete(taskItems).go();
  });
}
