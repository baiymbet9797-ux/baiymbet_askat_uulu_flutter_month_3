import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_list/home/home_state.dart';
import 'package:todo_list/models/task_model.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState(tasks: [])) {
    loadTodos();
  }

  final Box _box = Hive.box('todosBox');

  // Загрузка задач из базы при старте
  void loadTodos() {
    final tasks = _box.values
        .map((item) => TaskModel.fromMap(item as Map))
        .toList();
    emit(HomeState(tasks: tasks));
  }

  // Добавление новой задачи
  Future<void> addTask(String title, {String? customDate}) async {
    final now = DateTime.now();
    final formattedDate = customDate ??
        '${now.day.toString().padLeft(2, '0')}.${now.month.toString().padLeft(2, '0')}.${now.year.toString().substring(2)}';

    final newTask = TaskModel(
      title: title.trim(),
      time: formattedDate,
    );

    await _box.add(newTask.toMap());
    loadTodos();
  }

  // Переключение галочки выполнения
  Future<void> toggleTask(int index) async {
    final currentTask = state.tasks[index];
    final updated = currentTask.copyWith(isDone: !currentTask.isDone);
    await _box.putAt(index, updated.toMap());
    loadTodos();
  }

  // Обновление существующей задачи (используется из TodoDetailsCubit)
  Future<void> updateTodo(int index, TaskModel updatedTask) async {
    await _box.putAt(index, updatedTask.toMap());
    loadTodos();
  }

  // Удаление задачи (используется из TodoDetailsCubit)
  Future<void> deleteTodo(int index) async {
    await _box.deleteAt(index);
    loadTodos();
  }
}
