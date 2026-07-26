import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Assembles [ThemeData] for light and dark modes from the design tokens.
abstract final class AppTheme {
  static ThemeData light = _build(AppColors.light, Brightness.light);
  static ThemeData dark = _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors colors, Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bgCanvas,
      canvasColor: colors.bgCanvas,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.accent,
        onPrimary: Colors.white,
        secondary: colors.accentHover,
        onSecondary: Colors.white,
        error: colors.danger,
        onError: Colors.white,
        surface: colors.bgSurface,
        onSurface: colors.textPrimary,
      ),
      textTheme: AppTypography.textTheme(colors.textPrimary),
      dividerColor: colors.border,
      extensions: <ThemeExtension<dynamic>>[colors],
    );
  }
}
