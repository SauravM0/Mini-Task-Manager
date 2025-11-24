import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/task_repository.dart';
import '../data/models/task_model.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository _repository;

  TaskCubit(this._repository) : super(const TaskInitial());

  Future<void> loadTasks() async {
    emit(const TaskLoading());
    try {
      final List<Task> tasks = await _repository.fetchTasks();
      _emitTasks(tasks);
    } catch (_) {
      emit(const TaskError('Unable to load tasks. Please try again.'));
    }
  }

  Future<void> createTask(String title, String description) async {
    emit(const TaskSaving());
    try {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
      );
      final tasks = await _repository.addTask(newTask);
      _emitTasks(tasks);
    } catch (_) {
      emit(const TaskError('Unable to add task. Please try again.'));
    }
  }

  Future<void> editTask(Task task) async {
    emit(const TaskSaving());
    try {
      final tasks = await _repository.updateTask(task);
      _emitTasks(tasks);
    } catch (_) {
      emit(const TaskError('Unable to update task. Please try again.'));
    }
  }

  Future<void> removeTask(String id) async {
    emit(const TaskSaving());
    try {
      final tasks = await _repository.deleteTask(id);
      _emitTasks(tasks);
    } catch (_) {
      emit(const TaskError('Unable to delete task. Please try again.'));
    }
  }

  void _emitTasks(List<Task> tasks) {
    if (tasks.isEmpty) {
      emit(const TaskEmpty());
    } else {
      emit(TaskLoaded(tasks));
    }
  }
}
