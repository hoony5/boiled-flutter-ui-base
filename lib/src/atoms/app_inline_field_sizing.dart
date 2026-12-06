import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../tokens/figma/dp_spacing.dart';

/// Shared content-width policy for in-place editors. The enclosing card/row
/// keeps its existing constraints; only the visible editing surface changes.
abstract final class AppInlineFieldSizing {
  static const double maxContentWidth = 420;

  static double measureWidth({
    required BuildContext context,
    required String value,
    required String hint,
    required TextStyle style,
    required double availableWidth,
    required double extraWidth,
    double minWidth = DpSpacing.s48,
    double maxWidth = maxContentWidth,
  }) {
    final viewport = availableWidth.isFinite
        ? availableWidth
        : math.max(minWidth, MediaQuery.sizeOf(context).width - DpSpacing.s32);
    final cap = math.min(viewport, maxWidth).clamp(0.0, double.infinity);
    if (cap == 0) return 0;

    final content = value.isEmpty ? hint : value;
    final measure = TextPainter(
      text: TextSpan(text: content, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    // Use rendered line widths rather than character counts: mixed Hangul
    // and Latin strings do not have uniform glyph advance.
    final widestLine = measure.computeLineMetrics().fold<double>(
      0,
      (width, line) => math.max(width, line.width),
    );
    final desired = widestLine + extraWidth;
    measure.dispose();
    return desired.clamp(math.min(minWidth, cap), cap).toDouble();
  }
}
