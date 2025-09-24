import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/model/task_model.dart';
import '../data/repository/task_repository.dart';

// EVENTS
abstract class TaskEvent {}

class LoadTasks extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final Task task;
  AddTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final String id;
  DeleteTaskEvent(this.id);
}

class UpdateTaskEvent extends TaskEvent {
  final String id;
  final Task task;
  UpdateTaskEvent(this.id, this.task);
}

// STATES
abstract class TaskState {}
class TaskInitial extends TaskState {}
class TaskLoading extends TaskState {}
class TaskLoaded extends TaskState {
  final List<Task> tasks;
  TaskLoaded(this.tasks);
}
class TaskError extends TaskState {
  final String message;
  TaskError(this.message);
}

// BLOC
class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {
    on<LoadTasks>((event, emit) async {
      emit(TaskLoading());
      try {
        final tasks = await repository.fetchTasks();
        emit(TaskLoaded(tasks));
      } catch (e) {
        print("❌ Error loading tasks: $e");
        emit(TaskError(e.toString()));
      }
    });

    on<AddTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        final currentTasks = (state as TaskLoaded).tasks;
        try {
          final newTask = await repository.addTask(event.task);
          emit(TaskLoaded([...currentTasks, newTask]));
        } catch (e) {
          print("❌ Error adding task: $e");
          emit(TaskError(e.toString()));
        }
      }
    });

    on<DeleteTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        final currentTasks = (state as TaskLoaded).tasks;
        try {
          await repository.deleteTask(event.id); // remove token
          emit(TaskLoaded(currentTasks.where((t) => t.id != event.id).toList()));
        } catch (e) {
          print("❌ Error deleting task: $e");
          emit(TaskError(e.toString()));
        }
      }
    });

    on<UpdateTaskEvent>((event, emit) async {
      if (state is TaskLoaded) {
        final currentTasks = (state as TaskLoaded).tasks;
        try {
          final updated = await repository.updateTask(event.id, event.task); // remove token
          final updatedList =
          currentTasks.map((t) => t.id == event.id ? updated : t).toList();
          emit(TaskLoaded(updatedList));
        } catch (e) {
          print("❌ Error deleting task: $e");
          emit(TaskError(e.toString()));
        }
      }
    });
  }
}
