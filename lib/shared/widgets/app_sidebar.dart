import 'package:flutter/material.dart';

import '../../app/app_destination.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'nav_item.dart';

/// The app's left navigation rail. Mirrors the "Sidebar" component: brand
/// header, primary nav, a "MY LISTS" section, a spacer, footer nav, and a
/// profile card.
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final AppDestination selected;
  final ValueChanged<AppDestination> onSelect;

  static const _lists = [
    TaskList('Work', Color(0xFF6366F1)),
    TaskList('Personal', Color(0xFF10B981)),
    TaskList('Learning', Color(0xFFF59E0B)),
    TaskList('Health', Color(0xFFEF4444)),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: 264,
      decoration: BoxDecoration(
        color: colors.bgSurface,
        border: Border(right: BorderSide(color: colors.borderSubtle)),
      ),
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Brand(),
          const SizedBox(height: AppSpacing.xxl),
          for (final dest in AppDestination.primary)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: NavItem(
                icon: dest.icon,
                label: dest.label,
                badge: dest.badge,
                selected: selected == dest,
                onTap: () => onSelect(dest),
              ),
            ),
          const SizedBox(height: AppSpacing.xxl),
          _SectionTitle(title: 'MY LISTS', onAdd: () {}),
          const SizedBox(height: AppSpacing.sm),
          for (final list in _lists) _ListRow(list: list),
          const Spacer(),
          for (final dest in AppDestination.footer)
            NavItem(
              icon: dest.icon,
              label: dest.label,
              selected: selected == dest,
              onTap: () => onSelect(dest),
            ),
          const SizedBox(height: AppSpacing.lg),
          const _ProfileCard(),
        ],
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: colors.accent,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: const Icon(Icons.check_rounded, size: 20, color: Colors.white),
        ),
        const SizedBox(width: AppSpacing.md + 2),
        Text(
          'Taskly',
          style: AppTypography.headingMd.copyWith(
            color: colors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Spacer(),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: colors.bgInput,
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(Icons.search, size: 15, color: colors.textSecondary),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.onAdd});

  final String title;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl - 2),
      child: Row(
        children: [
          Text(
            title,
            style: AppTypography.caption.copyWith(
              color: colors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onAdd,
            child: Icon(Icons.add, size: 14, color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _ListRow extends StatelessWidget {
  const _ListRow({required this.list});

  final TaskList list;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(AppRadius.sm),
          hoverColor: colors.bgInput,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 7,
              horizontal: AppSpacing.xl - 2,
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: list.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppSpacing.md + 2),
                Text(
                  list.name,
                  style: AppTypography.body.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        color: colors.bgElevated,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.accent,
              shape: BoxShape.circle,
            ),
            child: Text(
              'AM',
              style: AppTypography.caption.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md + 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Alex Morgan',
                  style: AppTypography.label.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'alex@fastboy.net',
                  style: AppTypography.caption.copyWith(
                    color: colors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.more_vert, size: 16, color: colors.textMuted),
        ],
      ),
    );
  }
}
