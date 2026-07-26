import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/ghost_button.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../domain/entities/board_column.dart';
import '../bloc/projects_bloc.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProjectsBloc, ProjectsState>(
      builder: (context, state) {
        if (state.status != ProjectsStatus.success) {
          return const Center(child: CircularProgressIndicator());
        }
        return Column(
          children: [
            const _Header(),
            const _SubBar(),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(AppSpacing.xxxl),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < state.columns.length; i++) ...[
                      if (i > 0) const SizedBox(width: AppSpacing.xl),
                      SizedBox(
                        width: 280,
                        child: _BoardColumnView(column: state.columns[i]),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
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
    return Container(
      decoration: BoxDecoration(
        color: colors.bgSurface,
        border: Border(bottom: BorderSide(color: colors.borderSubtle)),
      ),
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xxl,
        horizontal: AppSpacing.section,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Projects / Product',
                style: AppTypography.caption.copyWith(color: colors.textMuted),
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Text(
                    'Dashboard Redesign',
                    style: AppTypography.headingLg.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  _StatusBadge(),
                ],
              ),
            ],
          ),
          const Spacer(),
          const _MemberStack(),
          const SizedBox(width: AppSpacing.xl),
          GhostButton(label: 'Share', icon: Icons.ios_share, onPressed: () {}),
          const SizedBox(width: AppSpacing.lg),
          PrimaryButton(label: 'New Task', icon: Icons.add, onPressed: () {}),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xxs,
        horizontal: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: colors.success.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: colors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'On track',
            style: AppTypography.caption.copyWith(color: colors.success),
          ),
        ],
      ),
    );
  }
}

class _MemberStack extends StatelessWidget {
  const _MemberStack();

  static const _members = [
    ('AM', Color(0xFF6366F1)),
    ('SL', Color(0xFF10B981)),
    ('MD', Color(0xFFF59E0B)),
    ('JO', Color(0xFFEF4444)),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      height: 30,
      width: 30.0 + (_members.length - 1) * 20,
      child: Stack(
        children: [
          for (var i = 0; i < _members.length; i++)
            Positioned(
              left: i * 20.0,
              child: Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _members[i].$2,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.bgSurface, width: 2),
                ),
                child: Text(
                  _members[i].$1,
                  style: AppTypography.caption.copyWith(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SubBar extends StatelessWidget {
  const _SubBar();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: colors.bgSurface,
        border: Border(bottom: BorderSide(color: colors.borderSubtle)),
      ),
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
        horizontal: AppSpacing.section,
      ),
      child: Row(
        children: [
          const _ViewToggle(),
          const SizedBox(width: AppSpacing.xl),
          Container(width: 1, height: 20, color: colors.border),
          const SizedBox(width: AppSpacing.xl),
          _SubBarAction(icon: Icons.filter_list, label: 'Filter'),
          _SubBarAction(icon: Icons.swap_vert, label: 'Sort'),
          _SubBarAction(icon: Icons.dashboard_customize_outlined, label: 'Group by'),
          const Spacer(),
          Text(
            '18 / 24 tasks · 75% complete',
            style: AppTypography.caption.copyWith(color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ViewToggle extends StatelessWidget {
  const _ViewToggle();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const options = {'List': Icons.view_list, 'Board': Icons.view_kanban_outlined, 'Timeline': Icons.timeline};
    const selected = 'Board';
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: colors.bgInput,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Row(
        children: [
          for (final entry in options.entries)
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.sm - 1,
                horizontal: AppSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: entry.key == selected ? colors.bgSurface : null,
                borderRadius: BorderRadius.circular(AppRadius.xs),
              ),
              child: Row(
                children: [
                  Icon(
                    entry.value,
                    size: 15,
                    color: entry.key == selected
                        ? colors.textPrimary
                        : colors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    entry.key,
                    style: AppTypography.caption.copyWith(
                      color: entry.key == selected
                          ? colors.textPrimary
                          : colors.textSecondary,
                      fontWeight: entry.key == selected
                          ? FontWeight.w600
                          : FontWeight.w500,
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

class _SubBarAction extends StatelessWidget {
  const _SubBarAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.md),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.sm,
            horizontal: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(icon, size: 15, color: colors.textSecondary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: AppTypography.caption.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BoardColumnView extends StatelessWidget {
  const _BoardColumnView({required this.column});

  final BoardColumn column;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: colors.bgElevated,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: colors.borderSubtle),
      ),
      padding: const EdgeInsets.all(AppSpacing.xl - 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ColumnHead(title: column.title, count: column.count),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: column.cards.length + 1,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
              itemBuilder: (context, index) {
                if (index == column.cards.length) return const _AddCardButton();
                return _KanbanCard(card: column.cards[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ColumnHead extends StatelessWidget {
  const _ColumnHead({required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: colors.textMuted,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Text(
          title,
          style: AppTypography.label.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(
            vertical: 1,
            horizontal: AppSpacing.sm + 1,
          ),
          decoration: BoxDecoration(
            color: colors.bgInput,
            borderRadius: BorderRadius.circular(AppRadius.round),
          ),
          child: Text(
            '$count',
            style: AppTypography.caption.copyWith(color: colors.textSecondary),
          ),
        ),
        const Spacer(),
        Icon(Icons.add, size: 15, color: colors.textMuted),
        const SizedBox(width: AppSpacing.md),
        Icon(Icons.more_horiz, size: 15, color: colors.textMuted),
      ],
    );
  }
}

class _KanbanCard extends StatelessWidget {
  const _KanbanCard({required this.card});

  final ProjectCard card;

  static const _avatarPalette = [
    Color(0xFF6366F1),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF8B5CF6),
  ];

  Color _tagColor(BuildContext context, String tag) {
    final colors = context.colors;
    return switch (tag) {
      'Design' => const Color(0xFF8B5CF6),
      'Frontend' => colors.success,
      'Backend' => colors.warning,
      'Content' => const Color(0xFF06B6D4),
      'Product' => colors.danger,
      _ => colors.accent,
    };
  }

  (IconData, Color)? _priority(BuildContext context) {
    final colors = context.colors;
    return switch (card.priority) {
      CardPriority.high => (Icons.keyboard_double_arrow_up, colors.danger),
      CardPriority.medium => (Icons.remove, colors.warning),
      CardPriority.low => (Icons.keyboard_double_arrow_down, colors.textMuted),
      CardPriority.none => null,
    };
  }

  Color _avatarColor() {
    final key = card.assigneeInitials ?? card.id;
    return _avatarPalette[key.hashCode.abs() % _avatarPalette.length];
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final priority = _priority(context);
    return Container(
      decoration: BoxDecoration(
        color: colors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (card.tag != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.xxs,
                    horizontal: AppSpacing.md,
                  ),
                  decoration: BoxDecoration(
                    color: _tagColor(context, card.tag!).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.xs),
                  ),
                  child: Text(
                    card.tag!,
                    style: AppTypography.caption.copyWith(
                      color: _tagColor(context, card.tag!),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const Spacer(),
              if (priority != null)
                Icon(priority.$1, size: 15, color: priority.$2),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            card.title,
            style: AppTypography.label.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              if (card.date != null) ...[
                Icon(Icons.event_outlined, size: 13, color: colors.textMuted),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  card.date!,
                  style: AppTypography.caption.copyWith(
                    color: colors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
              if (card.comments > 0) ...[
                const SizedBox(width: AppSpacing.lg),
                Icon(Icons.chat_bubble_outline, size: 13, color: colors.textMuted),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '${card.comments}',
                  style: AppTypography.caption.copyWith(
                    color: colors.textMuted,
                    fontSize: 11,
                  ),
                ),
              ],
              const Spacer(),
              if (card.assigneeInitials != null)
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _avatarColor(),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    card.assigneeInitials!,
                    style: AppTypography.caption.copyWith(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddCardButton extends StatelessWidget {
  const _AddCardButton();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 15, color: colors.textSecondary),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'Add card',
              style: AppTypography.caption.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
