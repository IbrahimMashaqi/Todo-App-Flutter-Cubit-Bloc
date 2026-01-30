import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_bloc/controllers/task_cubit.dart';
import 'package:uuid/uuid.dart';

import 'models/task_model.dart';

void main() => runApp(ToDo());

class ToDo extends StatelessWidget {
  ToDo({super.key});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "ToDo App",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: BlocProvider(
          create: (context) => TaskCubit(),
          child: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) {
              return Column(
                children: [
                  TextField(
                    controller: controller,
                    decoration: InputDecoration(hintText: "Enter Task todo"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.text.trim() == "") return;
                      context.read<TaskCubit>().addTask(
                        TaskModel(
                          id: Uuid().v4(),
                          title: controller.text,
                          isCompleted: false,
                        ),
                      );
                      controller.clear();
                    },
                    child: Text("Add Task"),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.tasksList.length,
                      itemBuilder: (buildContext, int index) {
                        return ListTile(
                          title: Text(state.tasksList[index].title),
                          leading: Checkbox(
                            value: state.tasksList[index].isCompleted,
                            onChanged: (value) {
                              context.read<TaskCubit>().toggleTask(
                                state.tasksList[index].id,
                              );
                            },
                          ),
                          trailing: IconButton(
                            onPressed: () {
                              context.read<TaskCubit>().removeTask(
                                state.tasksList[index].id,
                              );
                            },
                            icon: Icon(Icons.delete),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
