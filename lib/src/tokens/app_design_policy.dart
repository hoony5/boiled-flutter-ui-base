import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// One global viewport policy; physical device pixels are never inputs.
enum AppViewportScaleMode {
  sourceExact,
  proportional,
  responsive,
  referenceFit,
}

@immutable
class AppViewportScalePolicy {
  const AppViewportScalePolicy({
    this.mode = AppViewportScaleMode.proportional,
    this.minScale = 0.75,
    this.maxScale = 520 / 360,
  }) : assert(minScale > 0),
       assert(maxScale >= minScale);

  final AppViewportScaleMode mode;
  final double minScale, maxScale;

  /// Use the shorter logical axis for rotated phone layouts. A taller
  /// portrait viewport alone does not enlarge the UI.
  double scaleFor(Size available, Size reference) {
    if (!available.width.isFinite ||
        !available.height.isFinite ||
        available.width <= 0 ||
        available.height <= 0 ||
        !reference.width.isFinite ||
        !reference.height.isFinite ||
        reference.width <= 0 ||
        reference.height <= 0) {
      throw ArgumentError('Positive finite viewport and reference required');
    }
    // Exact source aspect fit, without implicit per-axis clamps.
    if (mode == AppViewportScaleMode.referenceFit) {
      return math.min(
        available.width / reference.width,
        available.height / reference.height,
      );
    }
    if (mode != AppViewportScaleMode.proportional) return 1;
    return (available.shortestSide / reference.shortestSide)
        .clamp(minScale, maxScale)
        .toDouble();
  }

  Size logicalViewport(Size available, Size reference) {
    final scale = scaleFor(available, reference);
    return mode == AppViewportScaleMode.sourceExact
        ? reference
        : Size(available.width / scale, available.height / scale);
  }
}

/// Layout decisions shared by apps, independent of routing and state managers.
///
/// Physical device names are deliberately not used: a landscape phone can be
/// wider than a portrait tablet, while its shortest side is still phone-sized.
@immutable
class AppCalendarLayoutPolicy {
  const AppCalendarLayoutPolicy({
    this.tabletShortestSide = 600,
    this.minimumCalendarWidth = 280,
    this.minimumAgendaWidth = 260,
    this.readingAgendaMinWidth = 392,
    this.readingAgendaMaxWidth = 560,
    this.readingAgendaFraction = .46,
    this.leadingInset = 16,
    this.gutter = 12,
  }) : assert(tabletShortestSide > 0),
       assert(minimumCalendarWidth > 0),
       assert(minimumAgendaWidth > 0),
       assert(readingAgendaMinWidth >= minimumAgendaWidth),
       assert(readingAgendaMaxWidth >= readingAgendaMinWidth),
       assert(readingAgendaFraction > 0 && readingAgendaFraction <= 1),
       assert(leadingInset >= 0),
       assert(gutter >= 0);

  final double tabletShortestSide;
  final double minimumCalendarWidth;
  final double minimumAgendaWidth;
  final double readingAgendaMinWidth;
  final double readingAgendaMaxWidth;
  final double readingAgendaFraction;
  final double leadingInset;
  final double gutter;

  double get minimumSplitWidth =>
      minimumCalendarWidth + minimumAgendaWidth + leadingInset + gutter;

  /// Only tablets with enough usable width use the right-hand agenda.
  /// A wide phone in landscape remains a phone, not a two-pane tablet.
  bool useSideBySide(Size viewport, {double? availableWidth}) {
    final width = availableWidth ?? viewport.width;
    return viewport.shortestSide >= tabletShortestSide &&
        width.isFinite &&
        width >= minimumSplitWidth;
  }

  /// Keep a readable right pane without starving the calendar of width.
  double readingWidth(double availableWidth) {
    assert(availableWidth.isFinite && availableWidth >= minimumSplitWidth);
    final desired = (availableWidth * readingAgendaFraction).clamp(
      readingAgendaMinWidth,
      readingAgendaMaxWidth,
    );
    final allowed =
        availableWidth - leadingInset - gutter - minimumCalendarWidth;
    return math.min(desired, allowed).toDouble();
  }
}

/// Extensible product-level design contract. UI Base owns the defaults;
/// consuming applications can override the values without editing UI Base.
@immutable
class AppDesignPolicy {
  const AppDesignPolicy({
    this.calendar = const AppCalendarLayoutPolicy(),
    this.viewportScale = const AppViewportScalePolicy(),
  });

  final AppCalendarLayoutPolicy calendar;
  final AppViewportScalePolicy viewportScale;
}

class AppDesignPolicyScope extends InheritedWidget {
  const AppDesignPolicyScope({
    required this.policy,
    required super.child,
    super.key,
  });

  final AppDesignPolicy policy;

  static AppDesignPolicy of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<AppDesignPolicyScope>()
          ?.policy ??
      const AppDesignPolicy();

  @override
  bool updateShouldNotify(AppDesignPolicyScope oldWidget) =>
      !identical(policy, oldWidget.policy);
}
