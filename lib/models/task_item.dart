class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.notes,
    required this.isDone,
    required this.createdAt,
    this.estimatedPomodoros = 1,
    this.completedPomodoros = 0,
  });

  final String id;
  final String title;
  final String notes;
  final bool isDone;
  final DateTime createdAt;
  final int estimatedPomodoros;
  final int completedPomodoros;

  TaskItem copyWith({
    String? title,
    String? notes,
    bool? isDone,
    int? estimatedPomodoros,
    int? completedPomodoros,
  }) {
    return TaskItem(
      id: id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt,
      estimatedPomodoros: estimatedPomodoros ?? this.estimatedPomodoros,
      completedPomodoros: completedPomodoros ?? this.completedPomodoros,
    );
  }
}
