import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskRepository {
  final TaskService _service;

  TaskRepository({TaskService? service}) : _service = service ?? TaskService();

  Future<List<Task>> fetchTasks() {
    return _service.getTasks();
  }

  Future<List<Task>> addTask(Task task) {
    return _service.addTask(task);
  }

  Future<List<Task>> updateTask(Task task) {
    return _service.updateTask(task);
  }

  Future<List<Task>> deleteTask(String id) {
    return _service.deleteTask(id);
  }
}
