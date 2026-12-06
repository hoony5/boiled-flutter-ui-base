import 'package:flutter/widgets.dart';

/// Curvature is dimensionless and independent of the authored radius.
/// Existing hosts keep circular corners unless they explicitly opt in.
enum AppCornerRole { surface, control, overlay, chip }

@immutable
class AppCornerPolicy {
  const AppCornerPolicy({
    this.surface = 0,
    this.control = 0,
    this.overlay = 0,
    this.chip = 0,
    this.nativeShadControls = false,
  }) : assert(surface >= 0 && surface <= 1),
       assert(control >= 0 && control <= 1),
       assert(overlay >= 0 && overlay <= 1),
       assert(chip >= 0 && chip <= 1);

  /// Explicit opt-in profile for Figma-style continuous corners. This is a
  /// calibration starting point, not a measured Figma parity claim.
  static const continuous = AppCornerPolicy(
    surface: .6,
    control: .6,
    overlay: .6,
    nativeShadControls: true,
  );

  final double surface, control, overlay, chip;
  // Shad's built-in continuous shape is native Flutter, not an adjustable
  // Figma curve. Keep that choice separate from numeric smoothing.
  final bool nativeShadControls;

  double smoothing(AppCornerRole role) => switch (role) {
    AppCornerRole.surface => surface,
    AppCornerRole.control => control,
    AppCornerRole.overlay => overlay,
    AppCornerRole.chip => chip,
  };
}

class AppCornerScope extends InheritedWidget {
  const AppCornerScope({required this.policy, required super.child, super.key});
  final AppCornerPolicy policy;
  static AppCornerPolicy? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppCornerScope>()?.policy;
  static AppCornerPolicy of(BuildContext context) =>
      maybeOf(context) ?? const AppCornerPolicy();

  @override
  bool updateShouldNotify(AppCornerScope oldWidget) =>
      policy.surface != oldWidget.policy.surface ||
      policy.control != oldWidget.policy.control ||
      policy.overlay != oldWidget.policy.overlay ||
      policy.chip != oldWidget.policy.chip ||
      policy.nativeShadControls != oldWidget.policy.nativeShadControls;
}
