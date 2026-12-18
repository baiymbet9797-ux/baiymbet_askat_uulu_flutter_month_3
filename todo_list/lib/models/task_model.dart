class TaskModel {
  final String title;
  final String time;
  final bool isDone;

  TaskModel({
    required this.title,
    required this.time,
    this.isDone = false,
  });

  TaskModel copyWith({bool? isDone}) {
    return TaskModel(
      title: title,
      time: time,
      isDone: isDone ?? this.isDone,
    );
  }
}
