import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/ghost_button.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../../../../shared/widgets/surface_card.dart';
import '../../../../shared/widgets/todo_item.dart';
import '../../../tasks/presentation/bloc/tasks_bloc.dart';
import '../../../tasks/presentation/widgets/add_task_dialog.dart';
import '../../domain/entities/dashboard_stats.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/progress_donut.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  IconData _iconFor(StatType type) => switch (type) {
        StatType.tasks => Icons.check_circle_outline,
        StatType.inProgress => Icons.autorenew,
        StatType.overdue => Icons.error_outline,
        StatType.focus => Icons.bolt_outlined,
      };

  Color _colorFor(BuildContext context, StatType type) {
    final colors = context.colors;
    return switch (type) {
      StatType.tasks => colors.accent,
      StatType.inProgress => colors.warning,
      StatType.overdue => colors.danger,
      StatType.focus => colors.success,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final stats = state.stats;
        if (state.status != DashboardStatus.success || stats == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.section),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: AppSpacing.xxl),
              Row(
                children: [
                  for (var i = 0; i < stats.stats.length; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.xl),
                    Expanded(
                      child: StatCard(
                        label: stats.stats[i].label,
                        value: stats.stats[i].value,
                        icon: _iconFor(stats.stats[i].type),
                        iconColor: _colorFor(context, stats.stats[i].type),
                        trend: stats.stats[i].trend,
                        trendPositive: stats.stats[i].trendPositive,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 2, child: _TodaysTasks()),
                    const SizedBox(width: AppSpacing.xl),
                    SizedBox(
                      width: 320,
                      child: Column(
                        children: [
                          _WeeklyProgress(stats: stats),
                          const SizedBox(height: AppSpacing.xl),
                          _TeamActivity(activities: stats.activities),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good afternoon, Alex',
                style: AppTypography.headingLg.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Here\'s what\'s happening with your projects today.',
                style: AppTypography.body.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        GhostButton(label: 'Filter', icon: Icons.tune, onPressed: () {}),
        const SizedBox(width: AppSpacing.lg),
        PrimaryButton(
          label: 'New Task',
          icon: Icons.add,
          onPressed: () => openAddTaskFlow(context),
        ),
      ],
    );
  }
}

class _TodaysTasks extends StatelessWidget {
  const _TodaysTasks();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Today\'s Tasks',
                style: AppTypography.headingMd.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'View all',
                style: AppTypography.label.copyWith(color: colors.accent),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          BlocBuilder<TasksBloc, TasksState>(
            builder: (context, state) {
              final tasks = state.tasks.take(5).toList();
              if (tasks.isEmpty) {
                return Text(
                  'No tasks yet.',
                  style: AppTypography.body.copyWith(
                    color: colors.textSecondary,
                  ),
                );
              }
              return Column(
                children: [
                  for (final task in tasks)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: TodoItem(
                        title: task.title,
                        done: task.done,
                        meta: Text(
                          task.time ?? '',
                          style: AppTypography.caption.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                        onToggle: () =>
                            context.read<TasksBloc>().add(TaskToggled(task.id)),
                        onMore: () => confirmDeleteTask(context, task),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WeeklyProgress extends StatelessWidget {
  const _WeeklyProgress({required this.stats});

  final DashboardStats stats;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Weekly Progress',
            style: AppTypography.headingMd.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Center(child: ProgressDonut(value: stats.weeklyProgress)),
          const SizedBox(height: AppSpacing.xxl),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _MiniStat(
                value: '${stats.completedThisWeek}',
                label: 'Completed',
                color: colors.success,
              ),
              _MiniStat(
                value: '${stats.remainingThisWeek}',
                label: 'Remaining',
                color: colors.warning,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headingMd.copyWith(color: color, fontSize: 20),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          label,
          style: AppTypography.caption.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}

class _TeamActivity extends StatelessWidget {
  const _TeamActivity({required this.activities});

  final List<ActivityItem> activities;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const dotColors = [
      Color(0xFF6366F1),
      Color(0xFF10B981),
      Color(0xFFF59E0B),
      Color(0xFFEF4444),
    ];
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Team Activity',
            style: AppTypography.headingMd.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: AppSpacing.xl),
          for (var i = 0; i < activities.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: dotColors[i % dotColors.length]
                          .withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      activities[i].name.characters.first,
                      style: AppTypography.caption.copyWith(
                        color: dotColors[i % dotColors.length],
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: AppTypography.caption.copyWith(
                              color: colors.textPrimary,
                              height: 1.4,
                            ),
                            children: [
                              TextSpan(
                                text: '${activities[i].name} ',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text: activities[i].action,
                                style: TextStyle(color: colors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          activities[i].time,
                          style: AppTypography.caption.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
