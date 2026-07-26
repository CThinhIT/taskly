import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

/// Circular progress indicator with a centered percentage label, used for the
/// "Weekly Progress" panel.
class ProgressDonut extends StatelessWidget {
  const ProgressDonut({super.key, required this.value, this.size = 128});

  /// 0..1 completion ratio.
  final double value;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 12,
              strokeCap: StrokeCap.round,
              backgroundColor: colors.chartTrack,
              valueColor: AlwaysStoppedAnimation(colors.accent),
            ),
          ),
          Text(
            '${(value * 100).round()}%',
            style: AppTypography.headingLg.copyWith(
              color: colors.textPrimary,
              fontSize: 26,
            ),
          ),
        ],
      ),
    );
  }
}
