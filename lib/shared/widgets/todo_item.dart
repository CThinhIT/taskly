import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// A single task row. Mirrors the "Todo Item" component: a check box, a title
/// with an optional meta line, and a trailing "more" affordance.
class TodoItem extends StatelessWidget {
  const TodoItem({
    super.key,
    required this.title,
    this.done = false,
    this.onToggle,
    this.onMore,
    this.meta,
    this.accentColor,
  });

  final String title;
  final bool done;
  final VoidCallback? onToggle;
  final VoidCallback? onMore;

  /// Optional secondary line (time, tags…) rendered under the title.
  final Widget? meta;

  /// Optional priority accent shown as a leading rail.
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.borderSubtle),
      ),
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xl,
        horizontal: AppSpacing.xl + 2,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (accentColor != null) ...[
            Container(
              width: 3,
              height: 34,
              margin: const EdgeInsets.only(right: AppSpacing.lg),
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(AppRadius.round),
              ),
            ),
          ],
          _Checkbox(done: done, onToggle: onToggle),
          const SizedBox(width: AppSpacing.xl - 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.body.copyWith(
                    color: done ? colors.textMuted : colors.textPrimary,
                    decoration:
                        done ? TextDecoration.lineThrough : TextDecoration.none,
                    decorationColor: colors.textMuted,
                  ),
                ),
                if (meta != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  meta!,
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          IconButton(
            onPressed: onMore,
            iconSize: 18,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            splashRadius: 18,
            icon: Icon(Icons.more_horiz, color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  const _Checkbox({required this.done, this.onToggle});

  final bool done;
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onToggle,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: done ? colors.accent : colors.bgInput,
          borderRadius: BorderRadius.circular(AppRadius.xs),
          border: Border.all(
            color: done ? colors.accent : colors.border,
            width: 1.5,
          ),
        ),
        child: done
            ? const Icon(Icons.check, size: 14, color: Colors.white)
            : null,
      ),
    );
  }
}
