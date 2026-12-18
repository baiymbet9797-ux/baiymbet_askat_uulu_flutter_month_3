import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/home/home_state.dart';
import 'package:todo_list/models/task_model.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState(tasks: []));

  // Добавление новой задачи
  void addTask(String title) {
    final now = DateTime.now();
    final formattedDate =
        '${now.day.toString().padLeft(2, '0')}.${now.month.toString().padLeft(2, '0')}.${now.year.toString().substring(2)}';

    final newTask = TaskModel(
      title: title.trim(),
      time: formattedDate,
    );

    emit(HomeState(tasks: [...state.tasks, newTask]));
  }

  // Переключение галочки выполнения задачи
  void toggleTask(int index) {
    final updatedTasks = List<TaskModel>.from(state.tasks);
    final currentTask = updatedTasks[index];
    updatedTasks[index] = currentTask.copyWith(isDone: !currentTask.isDone);

    emit(HomeState(tasks: updatedTasks));
  }
}
