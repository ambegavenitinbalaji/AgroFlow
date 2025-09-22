import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/task_bloc.dart';
import '../../data/model/task_model.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              // Show dialog/form to add new task
              final titleController = TextEditingController();
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text("Add Task"),
                  content: TextField(
                    controller: titleController,
                    decoration: const InputDecoration(labelText: "Task Title"),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        final newTask = Task(
                          id: "",
                          farmId: "123", // TODO: dynamically set farm
                          title: titleController.text,
                          type: "sowing",
                          status: "pending",
                        );
                        context.read<TaskBloc>().add(AddTaskEvent(newTask));
                        Navigator.pop(ctx);
                      },
                      child: const Text("Save"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskLoaded) {
            if (state.tasks.isEmpty) {
              return const Center(child: Text("No tasks available"));
            }
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return Card(
                  child: ListTile(
                    title: Text(task.title),
                    subtitle: Text("Status: ${task.status}"),
                    trailing: PopupMenuButton(
                      itemBuilder: (ctx) => [
                        PopupMenuItem(
                          child: const Text("Edit"),
                          onTap: () {
                            // TODO: open edit dialog
                          },
                        ),
                        PopupMenuItem(
                          child: const Text("Delete"),
                          onTap: () {
                            context.read<TaskBloc>().add(DeleteTaskEvent(task.id));
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is TaskError) {
            print("Error: ${state.message}");
            return Center(child: Text("Error: ${state.message}"));
          }
          return const Center(child: Text("Press + to add tasks"));
        },
      ),
    );
  }
}
