import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/details/not_enough_symbols_exception.dart';
import 'package:todo_list/details/todo_details_state.dart';
import 'package:todo_list/home/home_cubit.dart';
import 'package:todo_list/models/task_model.dart';

class TodoDetailsCubit extends Cubit<TodoDetailsState> {
  final HomeCubit homeCubit;
  final int taskIndex;
  final TaskModel initialTask;

  TodoDetailsCubit({
    required this.homeCubit,
    required this.taskIndex,
    required this.initialTask,
  }) : super(TodoDetailsState(selectedDate: initialTask.time));

 
  void changeDate(DateTime date) {
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'
    ];
    final formatted = '${date.day} ${months[date.month - 1]} ${date.year}';
    emit(state.copyWith(selectedDate: formatted, errorMessage: null));
  }

  
  Future<void> saveChanges(String newTitle) async {
    try {
      final trimmedTitle = newTitle.trim();

     
      if (trimmedTitle.length < 3) {
        throw NotEnoughSymbolsException();
      }

      final updatedTask = initialTask.copyWith(
        title: trimmedTitle,
        time: state.selectedDate,
      );

      await homeCubit.updateTodo(taskIndex, updatedTask);

      emit(state.copyWith(errorMessage: null, isSuccess: true));
    } on NotEnoughSymbolsException catch (e) {
      
      emit(state.copyWith(errorMessage: e.message, isSuccess: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Ошибка при сохранении задачи', isSuccess: false));
    }
  }

  Future<void> removeTodo() async {
    await homeCubit.deleteTodo(taskIndex);
    emit(state.copyWith(errorMessage: null, isSuccess: true));
  }
}

