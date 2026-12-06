import 'package:flutter/widgets.dart';

import '../tokens/app_neutral_tokens.dart';
import '../tokens/figma/dp_spacing.dart';

/// Shared visual affordance for an inline-editable value. The same painter,
/// insets and baseline apply to roadmap and reminder fields.
class BaseEditableDashedOutline extends StatelessWidget {
  const BaseEditableDashedOutline({
    required this.child,
    this.showOutline = true,
    this.padding = const EdgeInsets.symmetric(
      horizontal: DpSpacing.s8,
      vertical: DpSpacing.s4,
    ),
    this.radius = DpSpacing.s8,
    this.shrinkWrap = true,
    this.paintOutset = EdgeInsets.zero,
    this.highlightColor,
    super.key,
  });

  final Widget child;
  final bool showOutline;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool shrinkWrap;

  /// Optional outline highlight for future focus, selection, or point states.
  /// Null retains the current design-token gray without changing geometry.
  final Color? highlightColor;

  /// Paint-only room outside the existing layout bounds. Unlike padding,
  /// this never moves the child, changes its hit target, or shifts siblings.
  final EdgeInsets paintOutset;

  /// Hosts can override the brand default without duplicating the painter.
  Color resolveOutlineColor(BuildContext context) =>
      highlightColor ?? AppNeutralTokens.border;

  @override
  Widget build(BuildContext context) {
    final painted = CustomPaint(
      foregroundPainter: showOutline
          ? _AppEditableDashPainter(
              color: resolveOutlineColor(context),
              radius: radius,
              outset: paintOutset,
            )
          : null,
      child: Padding(padding: padding, child: child),
    );
    return shrinkWrap
        ? Align(alignment: Alignment.centerLeft, widthFactor: 1, child: painted)
        : painted;
  }
}

class _AppEditableDashPainter extends CustomPainter {
  const _AppEditableDashPainter({
    required this.color,
    required this.radius,
    required this.outset,
  });

  final Color color;
  final double radius;
  final EdgeInsets outset;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(
            -outset.left,
            -outset.top,
            size.width + outset.right,
            size.height + outset.bottom,
          ).deflate(.75),
          Radius.circular(radius),
        ),
      );
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round;
    for (final metric in path.computeMetrics()) {
      var position = 0.0;
      while (position < metric.length) {
        canvas.drawPath(
          metric.extractPath(
            position,
            (position + 3.5).clamp(0.0, metric.length),
          ),
          stroke,
        );
        position += 7;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AppEditableDashPainter oldDelegate) =>
      color != oldDelegate.color ||
      radius != oldDelegate.radius ||
      outset != oldDelegate.outset;
}
