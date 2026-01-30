import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_bloc/models/task_model.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  void addTask(TaskModel task) {
    emit(UpdateTask([...state.tasksList, task]));
  }

  void removeTask(String id) {
    final List<TaskModel> newList = state.tasksList
        .where((task) => task.id != id)
        .toList();
    emit(UpdateTask(newList));
  }

  void toggleTask(String id) {
    final List<TaskModel> newTasks = state.tasksList
        .map(
          (task) => task.id == id
              ? task.copyWith(isCompleted: !task.isCompleted)
              : task,
        )
        .toList();
    emit(UpdateTask(newTasks));
  }
}
