import '../datasources/task_local_datasource.dart';
import '../models/task_model.dart';

class TaskService {
  final TaskLocalDataSource _dataSource;

  TaskService({TaskLocalDataSource? dataSource})
      : _dataSource = dataSource ?? TaskLocalDataSource();

  Future<List<Task>> getTasks() {
    return _dataSource.fetchTasks();
  }

  Future<List<Task>> addTask(Task task) {
    return _dataSource.addTask(task);
  }

  Future<List<Task>> updateTask(Task task) {
    return _dataSource.updateTask(task);
  }

  Future<List<Task>> deleteTask(String id) {
    return _dataSource.deleteTask(id);
  }
}
