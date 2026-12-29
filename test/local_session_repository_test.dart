import 'package:flutter_test/flutter_test.dart';
import 'package:ritme/data/app_database.dart';
import 'package:ritme/models/pomodoro_session.dart';
import 'package:ritme/models/task_item.dart';
import 'package:ritme/models/timer_mode.dart';
import 'package:ritme/repositories/local_session_repository.dart';

void main() {
  test('menyimpan, membaca, dan menghapus sesi serta tugas', () async {
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);

    final session = PomodoroSession(
      id: 's1',
      mode: TimerMode.focus,
      plannedDurationSeconds: 1500,
      actualDurationSeconds: 1200,
      completed: false,
      finishedAt: DateTime(2026, 1, 2, 9, 30),
      taskId: 't1',
      taskTitle: 'Menulis laporan',
    );
    final task = TaskItem(
      id: 't1',
      title: 'Menulis laporan',
      notes: 'Bab 1',
      isDone: false,
      createdAt: DateTime(2026, 1, 2, 8),
      estimatedPomodoros: 3,
      completedPomodoros: 1,
    );

    await repo.saveSession(session);
    await repo.saveTask(task);

    final sessions = await repo.watchSessions().first;
    final tasks = await repo.watchTasks().first;
    expect(sessions.single.id, 's1');
    expect(sessions.single.mode, TimerMode.focus);
    expect(sessions.single.actualDurationSeconds, 1200);
    expect(sessions.single.taskId, 't1');
    expect(sessions.single.taskTitle, 'Menulis laporan');
    expect(tasks.single.title, 'Menulis laporan');
    expect(tasks.single.estimatedPomodoros, 3);

    await repo.deleteSession('s1');
    await repo.deleteTask('t1');
    expect(await repo.getSessions(), isEmpty);
    expect(await repo.getTasks(), isEmpty);
  });

  test('clearAll menghapus seluruh sesi dan tugas', () async {
    final db = AppDatabase.memory();
    addTearDown(db.close);
    final repo = LocalSessionRepository(db);

    await repo.saveSession(
      PomodoroSession(
        id: 's1',
        mode: TimerMode.shortBreak,
        plannedDurationSeconds: 300,
        actualDurationSeconds: 300,
        completed: true,
        finishedAt: DateTime(2026),
      ),
    );
    await repo.saveTask(
      TaskItem(
        id: 't1',
        title: 'Tugas',
        notes: '',
        isDone: true,
        createdAt: DateTime(2026),
      ),
    );

    await repo.clearAll();

    expect(await repo.getSessions(), isEmpty);
    expect(await repo.getTasks(), isEmpty);
  });
}
