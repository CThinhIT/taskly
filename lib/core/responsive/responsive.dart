import 'package:flutter/widgets.dart';

/// Layout breakpoints. Web is the primary target today; [mobile] / [tablet]
/// are defined now so screens can branch without a rewrite when a mobile
/// build is added later.
abstract final class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 1024;
}

enum FormFactor { mobile, tablet, desktop }

extension ResponsiveX on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  FormFactor get formFactor {
    final width = screenWidth;
    if (width < Breakpoints.mobile) return FormFactor.mobile;
    if (width < Breakpoints.tablet) return FormFactor.tablet;
    return FormFactor.desktop;
  }

  bool get isMobile => formFactor == FormFactor.mobile;
  bool get isTablet => formFactor == FormFactor.tablet;
  bool get isDesktop => formFactor == FormFactor.desktop;
}

/// Chooses a widget per form factor. [mobile]/[tablet] fall back to the next
/// larger layout when omitted, so callers only build what differs.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.desktop,
    this.tablet,
    this.mobile,
  });

  final WidgetBuilder desktop;
  final WidgetBuilder? tablet;
  final WidgetBuilder? mobile;

  @override
  Widget build(BuildContext context) {
    switch (context.formFactor) {
      case FormFactor.mobile:
        return (mobile ?? tablet ?? desktop)(context);
      case FormFactor.tablet:
        return (tablet ?? desktop)(context);
      case FormFactor.desktop:
        return desktop(context);
    }
  }
}
