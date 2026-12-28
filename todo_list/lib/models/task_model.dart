class TaskModel {
  final String title;
  final String time;
  final bool isDone;

  TaskModel({
    required this.title,
    required this.time,
    this.isDone = false,
  });

  TaskModel copyWith({String? title, String? time, bool? isDone}) {
    return TaskModel(
      title: title ?? this.title,
      time: time ?? this.time,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'time': time,
      'isDone': isDone,
    };
  }

  factory TaskModel.fromMap(Map<dynamic, dynamic> map) {
    return TaskModel(
      title: map['title'] ?? '',
      time: map['time'] ?? '',
      isDone: map['isDone'] ?? false,
    );
  }
}
