import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/app_input_field.dart';
import '../../../../shared/widgets/ghost_button.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../domain/entities/task.dart';
import '../bloc/tasks_bloc.dart';

/// Data collected by [showAddTaskDialog], handed back to the caller to
/// dispatch to the bloc. Keeps the dialog decoupled from state management.
class TaskDraft {
  const TaskDraft({
    required this.title,
    required this.section,
    required this.priority,
    this.time,
    this.tag,
  });

  final String title;
  final TaskSection section;
  final TaskPriority priority;
  final String? time;
  final String? tag;
}

/// Opens the "New Task" modal and returns the entered draft, or null if the
/// user cancels.
Future<TaskDraft?> showAddTaskDialog(BuildContext context) {
  return showDialog<TaskDraft>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.4),
    builder: (_) => const _AddTaskDialog(),
  );
}

/// Convenience flow: opens the dialog and, on submit, dispatches [TaskAdded]
/// to the [TasksBloc] found in [context].
Future<void> openAddTaskFlow(BuildContext context) async {
  final bloc = context.read<TasksBloc>();
  final draft = await showAddTaskDialog(context);
  if (draft == null) return;
  bloc.add(
    TaskAdded(
      title: draft.title,
      section: draft.section,
      priority: draft.priority,
      time: draft.time,
      tag: draft.tag,
    ),
  );
}

/// Confirms deletion of [task] and, if confirmed, dispatches [TaskDeleted].
Future<void> confirmDeleteTask(BuildContext context, Task task) async {
  final colors = context.colors;
  final bloc = context.read<TasksBloc>();
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: colors.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      title: Text(
        'Delete task',
        style: AppTypography.headingMd.copyWith(color: colors.textPrimary),
      ),
      content: Text(
        '"${task.title}" will be removed.',
        style: AppTypography.body.copyWith(color: colors.textSecondary),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(
            'Cancel',
            style: AppTypography.body.copyWith(color: colors.textSecondary),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            'Delete',
            style: AppTypography.body.copyWith(color: colors.danger),
          ),
        ),
      ],
    ),
  );
  if (confirmed == true) bloc.add(TaskDeleted(task.id));
}

class _AddTaskDialog extends StatefulWidget {
  const _AddTaskDialog();

  @override
  State<_AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<_AddTaskDialog> {
  final _titleController = TextEditingController();
  final _timeController = TextEditingController();

  TaskSection _section = TaskSection.morning;
  TaskPriority _priority = TaskPriority.medium;
  String _tag = 'Work';
  bool _titleEmpty = true;

  static const _tags = ['Work', 'Personal', 'Learning', 'Health'];

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() {
      final empty = _titleController.text.trim().isEmpty;
      if (empty != _titleEmpty) setState(() => _titleEmpty = empty);
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;
    final time = _timeController.text.trim();
    Navigator.of(context).pop(
      TaskDraft(
        title: title,
        section: _section,
        priority: _priority,
        time: time.isEmpty ? null : time,
        tag: _tag,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Dialog(
      backgroundColor: colors.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl + 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'New Task',
                    style: AppTypography.headingMd.copyWith(
                      color: colors.textPrimary,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    iconSize: 20,
                    splashRadius: 18,
                    icon: Icon(Icons.close, color: colors.textMuted),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              AppInputField(
                label: 'Task title',
                hint: 'What needs to be done?',
                controller: _titleController,
              ),
              const SizedBox(height: AppSpacing.xl),
              _FieldLabel('When'),
              const SizedBox(height: AppSpacing.sm),
              _Segmented<TaskSection>(
                value: _section,
                options: const {
                  TaskSection.morning: 'Morning',
                  TaskSection.afternoon: 'Afternoon',
                  TaskSection.evening: 'Evening',
                },
                onChanged: (v) => setState(() => _section = v),
              ),
              const SizedBox(height: AppSpacing.xl),
              _FieldLabel('Priority'),
              const SizedBox(height: AppSpacing.sm),
              _Segmented<TaskPriority>(
                value: _priority,
                options: const {
                  TaskPriority.high: 'High',
                  TaskPriority.medium: 'Medium',
                  TaskPriority.low: 'Low',
                },
                onChanged: (v) => setState(() => _priority = v),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppInputField(
                label: 'Time (optional)',
                hint: 'e.g. 9:00 AM',
                icon: Icons.schedule,
                controller: _timeController,
              ),
              const SizedBox(height: AppSpacing.xl),
              _FieldLabel('List'),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.md,
                children: [
                  for (final tag in _tags)
                    _TagChip(
                      label: tag,
                      selected: tag == _tag,
                      onTap: () => setState(() => _tag = tag),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl + 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GhostButton(
                    label: 'Cancel',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Add Task',
                    icon: Icons.add,
                    onPressed: _titleEmpty ? null : _submit,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.label.copyWith(color: context.colors.textSecondary),
    );
  }
}

class _Segmented<T> extends StatelessWidget {
  const _Segmented({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.bgInput,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          for (final entry in options.entries)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(entry.key),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: entry.key == value ? colors.bgSurface : null,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: entry.key == value
                        ? Border.all(color: colors.border)
                        : null,
                  ),
                  child: Text(
                    entry.value,
                    style: AppTypography.label.copyWith(
                      color: entry.key == value
                          ? colors.textPrimary
                          : colors.textSecondary,
                      fontWeight: entry.key == value
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.xl - 2,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.accentSoft : colors.bgInput,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: selected ? colors.accent : colors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.label.copyWith(
            color: selected ? colors.accent : colors.textSecondary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
