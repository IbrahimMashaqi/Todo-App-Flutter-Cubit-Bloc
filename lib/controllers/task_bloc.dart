import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_bloc/controllers/task_event.dart';
import 'package:todo_cubit_bloc/models/task_model.dart';

part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<AddTaskEvent>((event, emit) {
      emit(UpdateTask([...state.tasksList, event.task]));
    });
    on<RemoveTaskEvent>((event, emit) {
      final List<TaskModel> newList = state.tasksList
          .where((task) => task.id != event.id)
          .toList();
      emit(UpdateTask(newList));
    });
    on<ToggleTaskEvent>((event, emit) {
      final List<TaskModel> newList = state.tasksList
          .map(
            (task) => task.id == event.id
                ? task.copyWith(isCompleted: !task.isCompleted)
                : task,
          )
          .toList();

      emit(UpdateTask(newList));
    });
  }
}
