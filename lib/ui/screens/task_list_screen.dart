import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../viewmodel/task_cubit.dart';
import '../../viewmodel/task_state.dart';
import '../../data/models/task_model.dart';
import 'add_task_screen.dart';
import 'task_detail_edit_screen.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
      ),
      body: SafeArea(
        child: BlocBuilder<TaskCubit, TaskState>(
          builder: (context, state) {
            Widget content;
            if (state is TaskLoading || state is TaskInitial || state is TaskSaving) {
              content = const _CenteredLoader();
            } else if (state is TaskError) {
              content = _ErrorState(message: state.message);
            } else if (state is TaskEmpty) {
              content = _EmptyState(onAdd: () => _openAddTask(context));
            } else if (state is TaskLoaded) {
              content = _TaskListView(
                tasks: state.tasks,
                onRefresh: () => context.read<TaskCubit>().loadTasks(),
              );
            } else {
              content = const SizedBox.shrink();
            }

            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: KeyedSubtree(
                key: ValueKey(state.runtimeType),
                child: content,
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddTask(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _openAddTask(BuildContext context) async {
    final result = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => const AddTaskScreen(),
          ),
        ) ??
        false;

    if (result) {
      final cubit = context.read<TaskCubit>();
      if (cubit.state is! TaskLoaded && cubit.state is! TaskEmpty) {
        await cubit.loadTasks();
      }
    }
  }
}

class _TaskListView extends StatelessWidget {
  final List<Task> tasks;
  final Future<void> Function() onRefresh;

  const _TaskListView({
    required this.tasks,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          final theme = Theme.of(context);
          final colorScheme = theme.colorScheme;
          final textTheme = theme.textTheme;
          final outlineColor = colorScheme.outlineVariant.withAlpha(
            ((colorScheme.outlineVariant.a * 255) * 0.6).round(),
          );

          return Card(
            margin: EdgeInsets.zero,
            elevation: 1.4,
            shadowColor: Colors.black.withAlpha(13),
            color: colorScheme.surface,
            surfaceTintColor: colorScheme.surfaceTint,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: outlineColor),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () async {
                final result = await Navigator.of(context).push<bool>(
                      MaterialPageRoute(
                        builder: (_) => TaskDetailEditScreen(task: task),
                      ),
                    ) ??
                    false;

                if (result) {
                  final cubit = context.read<TaskCubit>();
                  if (cubit.state is! TaskLoaded && cubit.state is! TaskEmpty) {
                    await cubit.loadTasks();
                  }
                }
              },
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                title: Text(
                  task.title,
                  style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: colorScheme.outline,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 12),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;

  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => context.read<TaskCubit>().loadTasks(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyState({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 12),
            const Text(
              'No tasks found',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Start by adding your first task to stay on top of your work.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CenteredLoader extends StatelessWidget {
  const _CenteredLoader();

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
