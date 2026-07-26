import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/ghost_button.dart';
import '../../../../shared/widgets/surface_card.dart';
import '../../../../shared/widgets/todo_item.dart';
import '../../domain/entities/task.dart';
import '../bloc/tasks_bloc.dart';
import '../widgets/add_task_dialog.dart';

class TodayPage extends StatelessWidget {
  const TodayPage({super.key});

  static const _sectionTitles = {
    TaskSection.morning: 'Morning',
    TaskSection.afternoon: 'Afternoon',
    TaskSection.evening: 'Evening',
  };

  Color _priorityColor(BuildContext context, TaskPriority priority) {
    final colors = context.colors;
    return switch (priority) {
      TaskPriority.high => colors.danger,
      TaskPriority.medium => colors.warning,
      TaskPriority.low => colors.success,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksBloc, TasksState>(
      builder: (context, state) {
        if (state.status == TasksStatus.loading ||
            state.status == TasksStatus.initial) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.section),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(),
              const SizedBox(height: AppSpacing.xxl),
              _ProgressBar(
                completed: state.completedCount,
                total: state.totalCount,
              ),
              const SizedBox(height: AppSpacing.section),
              for (final section in TaskSection.values)
                if (state.bySection(section).isNotEmpty)
                  _Section(
                    title: _sectionTitles[section]!,
                    tasks: state.bySection(section),
                    priorityColor: _priorityColor,
                  ),
            ],
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'What\'s on your plate today',
                style: AppTypography.headingLg.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Tuesday, July 22 · 7 tasks scheduled',
                style: AppTypography.body.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        GhostButton(label: 'Filter', icon: Icons.tune, onPressed: () {}),
        const SizedBox(width: AppSpacing.lg),
        PrimaryButton(
          label: 'Add Task',
          icon: Icons.add,
          onPressed: () => openAddTaskFlow(context),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.completed, required this.total});

  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final ratio = total == 0 ? 0.0 : completed / total;

    return SurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Row(
        children: [
          Text(
            'Daily progress',
            style: AppTypography.body.copyWith(color: colors.textSecondary),
          ),
          const SizedBox(width: AppSpacing.xxl),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.round),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: colors.chartTrack,
                valueColor: AlwaysStoppedAnimation(colors.accent),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.xxl),
          Text(
            '$completed of $total done',
            style: AppTypography.body.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.tasks,
    required this.priorityColor,
  });

  final String title;
  final List<Task> tasks;
  final Color Function(BuildContext, TaskPriority) priorityColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Row(
            children: [
              Text(
                title,
                style: AppTypography.headingMd.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                '${tasks.length}',
                style: AppTypography.body.copyWith(color: colors.textMuted),
              ),
            ],
          ),
        ),
        for (final task in tasks)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: TodoItem(
              title: task.title,
              done: task.done,
              accentColor: priorityColor(context, task.priority),
              meta: _TaskMeta(task: task),
              onToggle: () =>
                  context.read<TasksBloc>().add(TaskToggled(task.id)),
              onMore: () => confirmDeleteTask(context, task),
            ),
          ),
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

class _TaskMeta extends StatelessWidget {
  const _TaskMeta({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        if (task.time != null) ...[
          Icon(Icons.schedule, size: 13, color: colors.textMuted),
          const SizedBox(width: AppSpacing.xs),
          Text(
            task.time!,
            style: AppTypography.caption.copyWith(color: colors.textMuted),
          ),
        ],
        if (task.tag != null) ...[
          const SizedBox(width: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.xxs,
              horizontal: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: colors.accentSoft,
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: Text(
              task.tag!,
              style: AppTypography.caption.copyWith(color: colors.accent),
            ),
          ),
        ],
      ],
    );
  }
}
