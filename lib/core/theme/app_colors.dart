import 'package:flutter/material.dart';

/// Design tokens from the Penpot "Tasker" design system, exposed as a
/// [ThemeExtension] so both light and dark palettes resolve through [Theme].
///
/// Access from the widget tree via `context.colors` (see [AppColorsX]).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.accent,
    required this.accentHover,
    required this.accentSoft,
    required this.bgCanvas,
    required this.bgElevated,
    required this.bgInput,
    required this.bgSurface,
    required this.border,
    required this.borderSubtle,
    required this.chartTrack,
    required this.danger,
    required this.success,
    required this.warning,
    required this.textMuted,
    required this.textPrimary,
    required this.textSecondary,
  });

  final Color accent;
  final Color accentHover;
  final Color accentSoft;
  final Color bgCanvas;
  final Color bgElevated;
  final Color bgInput;
  final Color bgSurface;
  final Color border;
  final Color borderSubtle;
  final Color chartTrack;
  final Color danger;
  final Color success;
  final Color warning;
  final Color textMuted;
  final Color textPrimary;
  final Color textSecondary;

  static const AppColors light = AppColors(
    accent: Color(0xFF6366F1),
    accentHover: Color(0xFF4F46E5),
    accentSoft: Color(0xFFEEF0FF),
    bgCanvas: Color(0xFFF5F6FA),
    bgElevated: Color(0xFFF9FAFC),
    bgInput: Color(0xFFF1F3F8),
    bgSurface: Color(0xFFFFFFFF),
    border: Color(0xFFE4E7EF),
    borderSubtle: Color(0xFFEEF0F6),
    chartTrack: Color(0xFFEEF0F6),
    danger: Color(0xFFEF4444),
    success: Color(0xFF10B981),
    warning: Color(0xFFF59E0B),
    textMuted: Color(0xFF9099AD),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF5B6478),
  );

  static const AppColors dark = AppColors(
    accent: Color(0xFF6366F1),
    accentHover: Color(0xFF4F46E5),
    accentSoft: Color(0xFF1F2340),
    bgCanvas: Color(0xFF0B0D12),
    bgElevated: Color(0xFF1C202B),
    bgInput: Color(0xFF1C202B),
    bgSurface: Color(0xFF151821),
    border: Color(0xFF242938),
    borderSubtle: Color(0xFF1E2230),
    chartTrack: Color(0xFF242938),
    danger: Color(0xFFEF4444),
    success: Color(0xFF10B981),
    warning: Color(0xFFF59E0B),
    textMuted: Color(0xFF5A6377),
    textPrimary: Color(0xFFF1F3F9),
    textSecondary: Color(0xFF8A93A6),
  );

  @override
  AppColors copyWith({
    Color? accent,
    Color? accentHover,
    Color? accentSoft,
    Color? bgCanvas,
    Color? bgElevated,
    Color? bgInput,
    Color? bgSurface,
    Color? border,
    Color? borderSubtle,
    Color? chartTrack,
    Color? danger,
    Color? success,
    Color? warning,
    Color? textMuted,
    Color? textPrimary,
    Color? textSecondary,
  }) {
    return AppColors(
      accent: accent ?? this.accent,
      accentHover: accentHover ?? this.accentHover,
      accentSoft: accentSoft ?? this.accentSoft,
      bgCanvas: bgCanvas ?? this.bgCanvas,
      bgElevated: bgElevated ?? this.bgElevated,
      bgInput: bgInput ?? this.bgInput,
      bgSurface: bgSurface ?? this.bgSurface,
      border: border ?? this.border,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      chartTrack: chartTrack ?? this.chartTrack,
      danger: danger ?? this.danger,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      textMuted: textMuted ?? this.textMuted,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      accent: Color.lerp(accent, other.accent, t)!,
      accentHover: Color.lerp(accentHover, other.accentHover, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      bgElevated: Color.lerp(bgElevated, other.bgElevated, t)!,
      bgInput: Color.lerp(bgInput, other.bgInput, t)!,
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      chartTrack: Color.lerp(chartTrack, other.chartTrack, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
    );
  }
}

/// Convenience accessor: `context.colors.accent`.
extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
