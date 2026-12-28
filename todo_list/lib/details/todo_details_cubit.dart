import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/home/home_cubit.dart';
import 'package:todo_list/models/task_model.dart';

class TodoDetailsCubit extends Cubit<String> {
  final HomeCubit homeCubit;
  final int taskIndex;
  final TaskModel initialTask;

  TodoDetailsCubit({
    required this.homeCubit,
    required this.taskIndex,
    required this.initialTask,
  }) : super(initialTask.time);

  
  void changeDate(DateTime date) {
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'
    ];
    final formatted = '${date.day} ${months[date.month - 1]} ${date.year}';
    emit(formatted);
  }

  
  Future<void> saveChanges(String newTitle) async {
    if (newTitle.trim().isEmpty) return;

    final updatedTask = initialTask.copyWith(
      title: newTitle.trim(),
      time: state,
    );

    await homeCubit.updateTodo(taskIndex, updatedTask);
  }


  Future<void> removeTodo() async {
    await homeCubit.deleteTodo(taskIndex);
  }
}
