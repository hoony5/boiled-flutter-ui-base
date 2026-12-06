import 'dart:math' as math;
import 'dart:ui' show DisplayFeature;

import 'package:flutter/widgets.dart';

import '../tokens/app_design_policy.dart';

@immutable
class AppAdaptiveRatioMetrics {
  const AppAdaptiveRatioMetrics({
    required this.availableWidth,
    required this.width,
    required this.referenceWidth,
    this.scaleOverride,
  });

  final double availableWidth;
  final double width;
  final double referenceWidth;
  final double? scaleOverride;

  double get scale => scaleOverride ?? width / referenceWidth;
  double scaled(double value) => value * scale;
}

/// Compatibility scope for width-based components. Reference-fit roots already
/// scale the complete widget tree, so their descendants keep design units.
class AppAdaptiveRatioScope extends StatelessWidget {
  const AppAdaptiveRatioScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        return _AppAdaptiveRatioInherited(
          metrics: AppAdaptiveRatioMetrics(
            availableWidth: availableWidth,
            width: math.min(availableWidth, 520.0),
            referenceWidth: 360,
            scaleOverride: _rootScaleOverride(context),
          ),
          child: child,
        );
      },
    );
  }
}

class _AppAdaptiveRatioInherited extends InheritedWidget {
  const _AppAdaptiveRatioInherited({
    required this.metrics,
    required super.child,
  });

  final AppAdaptiveRatioMetrics metrics;

  @override
  bool updateShouldNotify(_AppAdaptiveRatioInherited oldWidget) =>
      metrics.availableWidth != oldWidget.metrics.availableWidth ||
      metrics.width != oldWidget.metrics.width ||
      metrics.scale != oldWidget.metrics.scale;
}

extension AppAdaptiveRatioContext on BuildContext {
  AppAdaptiveRatioMetrics get appAdaptiveRatio {
    final inherited =
        dependOnInheritedWidgetOfExactType<_AppAdaptiveRatioInherited>();
    final override = _rootScaleOverride(this);
    if (inherited != null && override == null) return inherited.metrics;
    final availableWidth = MediaQuery.sizeOf(this).width;
    return AppAdaptiveRatioMetrics(
      availableWidth: availableWidth,
      width: math.min(availableWidth, 520.0),
      referenceWidth: 360,
      scaleOverride: override,
    );
  }

  double adaptiveSpacing(double value) => appAdaptiveRatio.scaled(value);
  EdgeInsets adaptiveInsets(EdgeInsets insets) =>
      insets * appAdaptiveRatio.scale;
}

typedef AppAdaptiveRatioBuilder = Widget Function(
  BuildContext context,
  AppAdaptiveRatioMetrics metrics,
);

/// OS text enlargement is independent of the device design scale.
enum AppViewportTextScalePolicy { system, fixed }

/// Cap only the authored label scale. The outer reference-fit transform
/// still owns spacing, corners, images and every other design dimension.
/// System text scaling receives the nominal device-space font size, so
/// nonlinear accessibility scaling is not applied to the wrong font size.
@immutable
class AppReferenceTextScaler extends TextScaler {
  const AppReferenceTextScaler(this.designScale, this.system);

  static const double maximumLabelScale = 1.1;
  final double designScale;
  final TextScaler system;

  @override
  double scale(double fontSize) =>
      system.scale(fontSize * math.min(designScale, maximumLabelScale)) /
      designScale;

  @override
  double get textScaleFactor => scale(14) / 14;

  @override
  bool operator ==(Object other) =>
      other is AppReferenceTextScaler &&
      other.designScale == designScale &&
      other.system == system;

  @override
  int get hashCode => Object.hash(designScale, system);
}

@immutable
class AppAdaptiveViewportMetrics {
  const AppAdaptiveViewportMetrics({
    required this.deviceMediaQuery,
    required this.designSize,
    required this.scale,
  });

  /// Unscaled, real logical-device measurements.
  final MediaQueryData deviceMediaQuery;
  final Size designSize;
  final double scale;
  Size get deviceSize => deviceMediaQuery.size;
  double toDeviceDp(num value) => value.toDouble() * scale;
  double toDesignDp(num value) => value.toDouble() / scale;

  static AppAdaptiveViewportMetrics? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<_ReferenceViewportScope>()
      ?.metrics;
}

class _ReferenceViewportScope extends InheritedWidget {
  const _ReferenceViewportScope({required this.metrics, required super.child});

  final AppAdaptiveViewportMetrics metrics;

  @override
  bool updateShouldNotify(_ReferenceViewportScope oldWidget) =>
      metrics.deviceMediaQuery != oldWidget.metrics.deviceMediaQuery ||
      metrics.designSize != oldWidget.metrics.designSize ||
      metrics.scale != oldWidget.metrics.scale;
}

double? _rootScaleOverride(BuildContext context) =>
    AppAdaptiveViewportMetrics.maybeOf(context) == null ? null : 1.0;

typedef AppAdaptiveViewportBuilder = Widget Function(
  BuildContext context,
  Size logicalViewport,
  double scale,
);

/// Apply the app's inherited ratio policy to a live widget tree.
/// Reference-fit mode is the sole outer design-to-device transform; every
/// fixed design value (including third-party controls) is scaled exactly once.
/// Available source coordinates still fill the viewport and support reflow.
class AppAdaptiveViewport extends StatelessWidget {
  const AppAdaptiveViewport({
    super.key,
    required this.referenceSize,
    required this.builder,
    this.policy,
    this.textScalePolicy = AppViewportTextScalePolicy.system,
  });

  final Size referenceSize;
  final AppAdaptiveViewportBuilder builder;
  final AppViewportScalePolicy? policy;
  final AppViewportTextScalePolicy textScalePolicy;

  @override
  Widget build(BuildContext context) {
    final inherited = AppAdaptiveViewportMetrics.maybeOf(context);
    if (inherited != null) {
      // Startup shells, nested apps and local viewports never scale twice.
      return builder(context, MediaQuery.sizeOf(context), inherited.scale);
    }
    final resolved = policy ?? AppDesignPolicyScope.of(context).viewportScale;
    final uniformRoot = resolved.mode == AppViewportScaleMode.referenceFit;
    return LayoutBuilder(
      builder: (context, constraints) {
        final media = MediaQuery.of(context);
        final available = Size(
          constraints.hasBoundedWidth ? constraints.maxWidth : media.size.width,
          constraints.hasBoundedHeight
              ? constraints.maxHeight
              : media.size.height,
        );
        if (available.isEmpty ||
            !available.width.isFinite ||
            !available.height.isFinite) {
          return const SizedBox.shrink();
        }
        // The keyboard reduces body constraints, not the device design scale.
        final scaleBasis = Size(
          available.width,
          math.max(available.height, media.size.height),
        );
        final scale = resolved.scaleFor(scaleBasis, referenceSize);
        final viewport = resolved.mode == AppViewportScaleMode.sourceExact
            ? referenceSize
            : available / scale;
        final metrics = AppAdaptiveViewportMetrics(
          deviceMediaQuery: media.copyWith(size: scaleBasis),
          designSize: viewport,
          scale: scale,
        );
        final content = Builder(
          builder: (context) => builder(context, viewport, scale),
        );
        final systemTextScaler =
            textScalePolicy == AppViewportTextScalePolicy.fixed
            ? TextScaler.noScaling
            : media.textScaler;
        final child = SizedBox.fromSize(
          size: viewport,
          child: MediaQuery(
            data: media.copyWith(
              size: viewport,
              padding: media.padding / scale,
              viewPadding: media.viewPadding / scale,
              viewInsets: media.viewInsets / scale,
              systemGestureInsets: media.systemGestureInsets / scale,
              // Asset density in source coordinates, never an input to scale.
              devicePixelRatio: uniformRoot
                  ? media.devicePixelRatio * scale
                  : media.devicePixelRatio,
              textScaler: uniformRoot
                  ? AppReferenceTextScaler(scale, systemTextScaler)
                  : systemTextScaler,
              displayFeatures: uniformRoot
                  ? [
                      for (final feature in media.displayFeatures)
                        DisplayFeature(
                          bounds: Rect.fromLTRB(
                            feature.bounds.left / scale,
                            feature.bounds.top / scale,
                            feature.bounds.right / scale,
                            feature.bounds.bottom / scale,
                          ),
                          type: feature.type,
                          state: feature.state,
                        ),
                    ]
                  : media.displayFeatures,
            ),
            child: uniformRoot
                ? _ReferenceViewportScope(metrics: metrics, child: content)
                : content,
          ),
        );
        if (resolved.mode == AppViewportScaleMode.sourceExact) {
          return Align(alignment: Alignment.topLeft, child: child);
        }
        // Keep the same widget topology even when the factor crosses 1.0.
        if (scale == 1 && !uniformRoot) return child;
        return SizedBox.fromSize(
          size: available,
          child: FittedBox(
            fit: BoxFit.fill,
            alignment: Alignment.topLeft,
            clipBehavior: uniformRoot ? Clip.hardEdge : Clip.none,
            child: child,
          ),
        );
      },
    );
  }
}

/// Local content-width constraint. Under a reference-fit root this never
/// reapplies a device or width multiplier; explicit local fits may shrink only.
class AppAdaptiveRatio extends StatelessWidget {
  const AppAdaptiveRatio({
    required this.builder,
    this.referenceWidth = 360,
    this.maxWidth = 520,
    this.constrainWidth = true,
    this.scaleContent = false,
    this.shrinkWrapChild = false,
    this.alignment = Alignment.topCenter,
    super.key,
  }) : assert(referenceWidth > 0),
       assert(maxWidth > 0);

  final AppAdaptiveRatioBuilder builder;
  final double referenceWidth;
  final double maxWidth;
  final bool constrainWidth;
  final bool scaleContent;
  final bool shrinkWrapChild;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final mediaWidth = MediaQuery.sizeOf(context).width;
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : mediaWidth;
        final width = math.min(availableWidth, maxWidth);
        final override = _rootScaleOverride(context);
        final metrics = AppAdaptiveRatioMetrics(
          availableWidth: availableWidth,
          width: width,
          referenceWidth: referenceWidth,
          scaleOverride: override,
        );
        final child = builder(context, metrics);
        if (shrinkWrapChild) return child;
        if (scaleContent) {
          return Align(
            alignment: alignment,
            child: SizedBox(
              width: width,
              child: FittedBox(
                fit: override == null ? BoxFit.fitWidth : BoxFit.scaleDown,
                alignment: alignment,
                child: SizedBox(width: referenceWidth, child: child),
              ),
            ),
          );
        }
        if (!constrainWidth) {
          return SizedBox(width: availableWidth, child: child);
        }
        return Align(
          alignment: alignment,
          child: SizedBox(width: width, child: child),
        );
      },
    );
  }
}
