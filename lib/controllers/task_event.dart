import 'package:todo_cubit_bloc/models/task_model.dart';

sealed class TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final TaskModel task;
  AddTaskEvent(this.task);
}

class RemoveTaskEvent extends TaskEvent {
  final String id;
  RemoveTaskEvent(this.id);
}

class ToggleTaskEvent extends TaskEvent {
  final String id;
  ToggleTaskEvent(this.id);
}
