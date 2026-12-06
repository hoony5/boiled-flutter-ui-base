import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../atoms/app_corner_geometry.dart';
import '../tokens/app_corner_policy.dart';

/// Paint adapter for a non-expandable ShadSheet with zero route padding and
/// one child. The route still owns drag, focus, keyboard inset and scrolling.
/// Unsupported borders and expandable sheets retain their original renderer.
@immutable
class AppSheetPaint {
  const AppSheetPaint._({
    required this.radius,
    required this.color,
    required this.border,
    required this.shadows,
    required this.smoothing,
    required this.enabled,
  });

  factory AppSheetPaint.resolve(
    BuildContext context, {
    required BorderRadius radius,
    required Color color,
  }) {
    final theme = ShadTheme.of(context);
    final border =
        theme.sheetTheme.border ?? Border.all(color: theme.colorScheme.border);
    final shadows =
        theme.sheetTheme.shadows ??
        theme.primaryDialogTheme.shadows ??
        ShadShadows.lg;
    final amount = AppCornerScope.of(context).overlay;
    return AppSheetPaint._(
      radius: radius,
      color: color,
      border: border,
      shadows: shadows,
      smoothing: amount,
      enabled:
          !(theme.sheetTheme.expandable ?? false) &&
          border is Border &&
          AppCornerGeometry.isSmooth(radius, amount, border: border),
    );
  }

  final BorderRadius radius;
  final Color color;
  final BoxBorder border;
  final List<BoxShadow> shadows;
  final double smoothing;
  final bool enabled;

  Color get routeColor => enabled ? const Color(0x00000000) : color;
  BoxBorder? get routeBorder => enabled ? const Border() : null;
  List<BoxShadow>? get routeShadows => enabled ? const [] : null;

  Widget wrap(Widget child, {Key? key}) {
    if (!enabled) return child;
    // DecoratedBox adds no padding. ShadDialog's original border is paint-only.
    // The same outer path paints and clips the entire content, not just its
    // background. The surrounding ShadSheet retains the original radius.
    final shape = AppCornerGeometry.shape(
      radius,
      smoothing: smoothing,
      side: (border as Border).top,
    );
    return DecoratedBox(
      key: key,
      decoration: ShapeDecoration(color: color, shadows: shadows, shape: shape),
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: child,
      ),
    );
  }
}
