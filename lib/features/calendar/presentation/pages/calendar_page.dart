import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../domain/entities/calendar_event.dart';
import '../bloc/calendar_bloc.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  static const _days = [
    ('Sat', '19'),
    ('Sun', '20'),
    ('Mon', '21'),
    ('Tue', '22'),
    ('Wed', '23'),
    ('Thu', '24'),
    ('Fri', '25'),
  ];

  static const _todayIndex = 3;

  Color _categoryColor(BuildContext context, EventCategory category) {
    final colors = context.colors;
    return switch (category) {
      EventCategory.work => colors.accent,
      EventCategory.personal => colors.success,
      EventCategory.learning => colors.warning,
      EventCategory.health => colors.danger,
      EventCategory.focus => const Color(0xFF8B5CF6),
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalendarBloc, CalendarState>(
      builder: (context, state) {
        if (state.status != CalendarStatus.success) {
          return const Center(child: CircularProgressIndicator());
        }
        return Padding(
          padding: const EdgeInsets.all(AppSpacing.section),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              const SizedBox(height: AppSpacing.xxl),
              Expanded(
                child: SingleChildScrollView(
                  child: IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < _days.length; i++) ...[
                          if (i > 0) const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _DayColumn(
                              weekday: _days[i].$1,
                              date: _days[i].$2,
                              isToday: i == _todayIndex,
                              events: state.eventsForDay(i),
                              colorOf: _categoryColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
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
      children: [
        Text(
          'July 19 – 25, 2026',
          style: AppTypography.headingLg.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(width: AppSpacing.lg),
        _RoundIcon(icon: Icons.chevron_left, onTap: () {}),
        const SizedBox(width: AppSpacing.xs),
        _RoundIcon(icon: Icons.chevron_right, onTap: () {}),
        const Spacer(),
        const _ViewToggle(),
        const SizedBox(width: AppSpacing.lg),
        PrimaryButton(label: 'New Event', icon: Icons.add, onPressed: () {}),
      ],
    );
  }
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: colors.bgSurface,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: colors.border),
        ),
        child: Icon(icon, size: 18, color: colors.textSecondary),
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const options = ['Day', 'Week', 'Month'];
    const selected = 'Week';
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.bgInput,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          for (final option in options)
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.sm,
                horizontal: AppSpacing.xl - 2,
              ),
              decoration: BoxDecoration(
                color: option == selected ? colors.bgSurface : null,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Text(
                option,
                style: AppTypography.label.copyWith(
                  color: option == selected
                      ? colors.textPrimary
                      : colors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DayColumn extends StatelessWidget {
  const _DayColumn({
    required this.weekday,
    required this.date,
    required this.isToday,
    required this.events,
    required this.colorOf,
  });

  final String weekday;
  final String date;
  final bool isToday;
  final List<CalendarEvent> events;
  final Color Function(BuildContext, EventCategory) colorOf;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: colors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: isToday ? colors.accent : colors.borderSubtle,
          width: isToday ? 1.5 : 1,
        ),
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Text(
                weekday,
                style: AppTypography.caption.copyWith(
                  color: isToday ? colors.accent : colors.textMuted,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                date,
                style: AppTypography.headingMd.copyWith(
                  color: isToday ? colors.accent : colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final event in events)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _EventCard(event: event, color: colorOf(context, event.category)),
            ),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.color});

  final CalendarEvent event;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            event.title,
            style: AppTypography.caption.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            event.time,
            style: AppTypography.caption.copyWith(
              color: color.withValues(alpha: 0.85),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
