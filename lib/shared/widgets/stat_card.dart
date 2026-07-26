import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Metric tile. Mirrors the "Stat Card" component: a header (label + icon
/// chip), a large value, and a trend line.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.iconColor,
    this.trend,
    this.trendPositive = true,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color? iconColor;

  /// Optional trend text such as "+12% this week".
  final String? trend;
  final bool trendPositive;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final chip = iconColor ?? colors.accent;
    final trendColor = trendPositive ? colors.success : colors.danger;

    return Container(
      decoration: BoxDecoration(
        color: colors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: colors.borderSubtle),
      ),
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.label.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: chip.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(icon, size: 16, color: chip),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(value, style: AppTypography.display.copyWith(
            color: colors.textPrimary,
          )),
          if (trend != null) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Icon(
                  trendPositive
                      ? Icons.trending_up
                      : Icons.trending_down,
                  size: 15,
                  color: trendColor,
                ),
                const SizedBox(width: AppSpacing.xs),
                Flexible(
                  child: Text(
                    trend!,
                    style: AppTypography.caption.copyWith(color: trendColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
