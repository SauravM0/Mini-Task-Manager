import 'dart:async';

import '../models/task_model.dart';

class TaskLocalDataSource {
  final List<Task> _tasks = [
    const Task(
      id: '1',
      title: 'Buy groceries',
      description: 'Milk, bread, eggs, and vegetables for the week.',
    ),
    const Task(
      id: '2',
      title: 'Prepare presentation',
      description: 'Finalize slides for the project kickoff meeting.',
    ),
    const Task(
      id: '3',
      title: 'Call the electrician',
      description: 'Schedule a visit to fix the living room lights.',
    ),
    const Task(
      id: '4',
      title: 'Workout',
      description: '30-minute cardio session and stretching.',
    ),
  ];

  Future<List<Task>> fetchTasks() async {
    await Future.delayed(const Duration(milliseconds: 800));

    return List.unmodifiable(_tasks);
  }

  Future<List<Task>> addTask(Task task) async {
    await Future.delayed(const Duration(milliseconds: 600));

    _tasks.add(task);
    return List.unmodifiable(_tasks);
  }

  Future<List<Task>> updateTask(Task updatedTask) async {
    await Future.delayed(const Duration(milliseconds: 600));

    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index == -1) {
      throw Exception('Task not found');
    }
    _tasks[index] = updatedTask;
    return List.unmodifiable(_tasks);
  }

  Future<List<Task>> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 600));

    _tasks.removeWhere((task) => task.id == id);
    return List.unmodifiable(_tasks);
  }
}
