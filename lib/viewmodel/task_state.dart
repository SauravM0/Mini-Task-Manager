import 'package:meta/meta.dart';

import '../data/models/task_model.dart';

@immutable
abstract class TaskState {
  const TaskState();
}

class TaskInitial extends TaskState {
  const TaskInitial();
}

class TaskLoading extends TaskState {
  const TaskLoading();
}

class TaskSaving extends TaskState {
  const TaskSaving();
}

class TaskLoaded extends TaskState {
  final List<Task> tasks;

  const TaskLoaded(this.tasks);
}

class TaskEmpty extends TaskState {
  const TaskEmpty();
}

class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);
}
