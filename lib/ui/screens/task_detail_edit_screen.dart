import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/task_model.dart';
import '../../viewmodel/task_cubit.dart';
import '../../viewmodel/task_state.dart';

class TaskDetailEditScreen extends StatefulWidget {
  final Task task;

  const TaskDetailEditScreen({super.key, required this.task});

  @override
  State<TaskDetailEditScreen> createState() => _TaskDetailEditScreenState();
}

class _TaskDetailEditScreenState extends State<TaskDetailEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  String? _activeAction;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController =
        TextEditingController(text: widget.task.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleUpdate(BuildContext context) {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _activeAction = 'update';
    });

    final updatedTask = widget.task.copyWith(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
    );

    context.read<TaskCubit>().editTask(updatedTask);
  }

  Future<void> _handleDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title: const Text('Delete Task?'),
              content: const Text(
                'Are you sure you want to delete this task? This action cannot be undone.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                  child: const Text('Delete'),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!confirmed) return;

    setState(() {
      _activeAction = 'delete';
    });
    context.read<TaskCubit>().removeTask(widget.task.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Task'),
      ),
      body: SafeArea(
        child: BlocConsumer<TaskCubit, TaskState>(
          listener: (context, state) {
            if (_activeAction != null && (state is TaskLoaded || state is TaskEmpty)) {
              Navigator.pop(context, true);
            } else if (_activeAction != null && state is TaskError) {
              setState(() {
                _activeAction = null;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            final isSaving = state is TaskSaving;
            final bottomInset = MediaQuery.of(context).viewInsets.bottom;
            final colorScheme = Theme.of(context).colorScheme;

            return Stack(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: AbsorbPointer(
                    absorbing: isSaving,
                    child: SingleChildScrollView(
                      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset + 24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _titleController,
                              decoration: const InputDecoration(
                                labelText: 'Title',
                              ),
                              textInputAction: TextInputAction.next,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Title is required';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _descriptionController,
                              decoration: const InputDecoration(
                                labelText: 'Description (optional)',
                                alignLabelWithHint: true,
                              ),
                              textInputAction: TextInputAction.done,
                              maxLines: 4,
                            ),
                            const SizedBox(height: 24),
                            FilledButton.icon(
                              onPressed: isSaving ? null : () => _handleUpdate(context),
                              icon: const Icon(Icons.save_outlined),
                              label: const Text('Update'),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: isSaving ? null : () => _handleDelete(context),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: colorScheme.error,
                                side: BorderSide(color: colorScheme.error),
                              ),
                              icon: const Icon(Icons.delete),
                              label: const Text('Delete'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (isSaving)
                  Container(
                    color: Colors.black.withAlpha(13),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
