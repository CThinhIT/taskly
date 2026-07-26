/// Spacing scale (4px base) used across layouts, matching the design system's
/// gaps and paddings. Prefer these over hardcoded numbers.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 6;
  static const double md = 8;
  static const double lg = 12;
  static const double xl = 16;
  static const double xxl = 20;
  static const double xxxl = 24;
  static const double section = 32;
}

/// Corner-radius scale used by cards, inputs, buttons and pills.
abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 10;
  static const double lg = 12;
  static const double xl = 14;
  static const double pill = 20;
  static const double round = 999;
}
