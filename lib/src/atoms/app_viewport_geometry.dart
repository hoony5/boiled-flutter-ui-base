import 'package:flutter/widgets.dart';

import 'app_adaptive_ratio.dart';

/// Explicit device/design-space conversions for responsive decisions, OS
/// insets and external measurements. Tokens are always source-space values.
@immutable
class AppViewportGeometry {
  const AppViewportGeometry({
    required this.deviceSize,
    required this.designSize,
    required this.scale,
    required this.deviceViewInsets,
  });

  factory AppViewportGeometry.of(BuildContext context) {
    final root = AppAdaptiveViewportMetrics.maybeOf(context);
    final media = MediaQuery.of(context);
    return AppViewportGeometry(
      deviceSize: root?.deviceSize ?? media.size,
      designSize: media.size,
      scale: root?.scale ?? 1,
      deviceViewInsets: root?.deviceMediaQuery.viewInsets ?? media.viewInsets,
    );
  }

  final Size deviceSize, designSize;
  final double scale;
  final EdgeInsets deviceViewInsets;

  double toDeviceDp(num designDp) => designDp.toDouble() * scale;
  double toDesignDp(num deviceDp) => deviceDp.toDouble() / scale;
  EdgeInsets get designViewInsets => deviceViewInsets / scale;

  /// ShadSheet may clear its local MediaQuery. The root's raw inset is the
  /// authority. Legacy hosts can recover the real view inset without treating
  /// raw device dp as source dp.
  static double keyboardInsetOf(BuildContext context) {
    final root = AppAdaptiveViewportMetrics.maybeOf(context);
    if (root != null) {
      return root.toDesignDp(root.deviceMediaQuery.viewInsets.bottom);
    }
    final view = View.maybeOf(context);
    return view == null
        ? MediaQuery.viewInsetsOf(context).bottom
        : view.viewInsets.bottom / view.devicePixelRatio;
  }

  bool fitsSplit(
    BoxConstraints sourceConstraints, {
    required double deviceBreakpoint,
    required double minimumSourceWidth,
    double minimumDeviceHeight = 0,
    double minimumSourceHeight = 0,
  }) {
    final width = sourceConstraints.maxWidth;
    final height = sourceConstraints.maxHeight;
    return width.isFinite &&
        toDeviceDp(width) >= deviceBreakpoint &&
        width >= minimumSourceWidth &&
        ((minimumDeviceHeight == 0 && minimumSourceHeight == 0) ||
            (height.isFinite &&
                toDeviceDp(height) >= minimumDeviceHeight &&
                height >= minimumSourceHeight));
  }
}
