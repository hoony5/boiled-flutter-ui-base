import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppProgressRing extends StatelessWidget {
  const AppProgressRing({
    required this.value,
    required this.child,
    this.dimension = 48,
    this.strokeWidth = 5,
    this.trackColor,
    this.color,
    this.fillColor,
    super.key,
  });

  final double value;
  final Widget child;
  final double dimension;
  final double strokeWidth;
  final Color? trackColor;
  final Color? color;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,
      child: CustomPaint(
        painter: _ProgressRingPainter(
          value: value.clamp(0, 1),
          track: trackColor ?? ShadTheme.of(context).colorScheme.muted,
          color: color ?? ShadTheme.of(context).colorScheme.primary,
          fill: fillColor,
          strokeWidth: strokeWidth,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  const _ProgressRingPainter({
    required this.value,
    required this.track,
    required this.color,
    required this.fill,
    required this.strokeWidth,
  });

  final double value;
  final Color track;
  final Color color;
  final Color? fill;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final fillPaint = fill == null
        ? null
        : (Paint()
            ..color = fill!
            ..style = PaintingStyle.fill);
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    final valuePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;
    if (fillPaint != null) {
      canvas.drawCircle(center, radius, fillPaint);
    }
    canvas
      ..drawCircle(center, radius, trackPaint)
      ..drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        math.pi * 2 * value,
        false,
        valuePaint,
      );
  }

  @override
  bool shouldRepaint(_ProgressRingPainter oldDelegate) =>
      value != oldDelegate.value ||
      track != oldDelegate.track ||
      color != oldDelegate.color ||
      fill != oldDelegate.fill ||
      strokeWidth != oldDelegate.strokeWidth;
}
