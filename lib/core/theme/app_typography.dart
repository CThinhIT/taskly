import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography scale built on Inter (the design system font).
///
/// Styles intentionally carry no color — callers apply color from
/// `context.colors` so the same style works in light and dark themes.
abstract final class AppTypography {
  static TextStyle _inter({
    required double fontSize,
    required FontWeight fontWeight,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Large display value, e.g. stat card numbers.
  static TextStyle get display =>
      _inter(fontSize: 30, fontWeight: FontWeight.w700, height: 1.2);

  /// Page / hero heading (login "Welcome back", marketing title).
  static TextStyle get headingXl =>
      _inter(fontSize: 28, fontWeight: FontWeight.w700, height: 1.15);

  /// Screen title inside the app shell.
  static TextStyle get headingLg =>
      _inter(fontSize: 22, fontWeight: FontWeight.w700, height: 1.2);

  /// Section / card heading.
  static TextStyle get headingMd =>
      _inter(fontSize: 16, fontWeight: FontWeight.w600, height: 1.3);

  static TextStyle get bodyLg =>
      _inter(fontSize: 15, fontWeight: FontWeight.w500, height: 1.4);

  static TextStyle get body =>
      _inter(fontSize: 14, fontWeight: FontWeight.w500, height: 1.45);

  static TextStyle get bodyRegular =>
      _inter(fontSize: 14, fontWeight: FontWeight.w400, height: 1.45);

  static TextStyle get label =>
      _inter(fontSize: 13, fontWeight: FontWeight.w500, height: 1.3);

  static TextStyle get caption =>
      _inter(fontSize: 12, fontWeight: FontWeight.w500, height: 1.3);

  /// Builds a Material [TextTheme] so default widgets also render in Inter.
  static TextTheme textTheme(Color primary) {
    return TextTheme(
      displayLarge: display.copyWith(color: primary),
      headlineLarge: headingXl.copyWith(color: primary),
      headlineMedium: headingLg.copyWith(color: primary),
      titleLarge: headingMd.copyWith(color: primary),
      bodyLarge: bodyLg.copyWith(color: primary),
      bodyMedium: bodyRegular.copyWith(color: primary),
      labelLarge: label.copyWith(color: primary),
      labelSmall: caption.copyWith(color: primary),
    );
  }
}
