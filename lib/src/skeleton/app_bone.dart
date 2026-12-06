import 'package:flutter/widgets.dart';

enum AppBoneRole { leaf, container }

@immutable
class AppBone {
  const AppBone({
    required this.xPercent,
    required this.y,
    required this.widthPercent,
    required this.height,
    this.radius = 8,
    this.circle = false,
    this.role = AppBoneRole.leaf,
  });

  factory AppBone.fromCompact(List<Object?> values) {
    if (values.length < 5 || values.length > 6) {
      throw const FormatException(
        'bone은 [x, y, width, height, radius, container?] 형식이어야 합니다.',
      );
    }
    final x = values[0];
    final y = values[1];
    final width = values[2];
    final height = values[3];
    final radius = values[4];
    if (x is! num || y is! num || width is! num || height is! num) {
      throw const FormatException('bone 좌표와 크기는 숫자여야 합니다.');
    }
    if (radius is! num && radius != '50%') {
      throw const FormatException('bone radius는 숫자 또는 50%여야 합니다.');
    }
    final container = values.length == 6 && values[5] == true;
    return AppBone(
      xPercent: x.toDouble(),
      y: y.toDouble(),
      widthPercent: width.toDouble(),
      height: height.toDouble(),
      radius: radius is num ? radius.toDouble() : 0,
      circle: radius == '50%',
      role: container ? AppBoneRole.container : AppBoneRole.leaf,
    );
  }

  final double xPercent;
  final double y;
  final double widthPercent;
  final double height;
  final double radius;
  final bool circle;
  final AppBoneRole role;

  Rect resolveRect(double containerWidth) {
    return Rect.fromLTWH(
      containerWidth * (xPercent / 100),
      y,
      containerWidth * (widthPercent / 100),
      height,
    );
  }

  BorderRadius resolveRadius(Rect rect) {
    if (circle) {
      return BorderRadius.circular(rect.shortestSide / 2);
    }
    return BorderRadius.circular(radius);
  }
}

@immutable
class AppSkeletonLayout {
  const AppSkeletonLayout({
    required this.name,
    required this.viewportWidth,
    required this.capturedWidth,
    required this.height,
    required this.bones,
  });

  final String name;
  final double viewportWidth;
  final double capturedWidth;
  final double height;
  final List<AppBone> bones;
}

@immutable
class AppResponsiveBones {
  AppResponsiveBones({required Map<double, AppSkeletonLayout> breakpoints})
    : _breakpoints = Map<double, AppSkeletonLayout>.unmodifiable(breakpoints);

  final Map<double, AppSkeletonLayout> _breakpoints;

  Map<double, AppSkeletonLayout> get breakpoints => _breakpoints;

  AppSkeletonLayout resolve(double width) {
    if (_breakpoints.isEmpty) {
      throw StateError('skeleton breakpoint가 없습니다.');
    }
    final keys = _breakpoints.keys.toList()..sort();
    final selected = keys.lastWhere(
      (breakpoint) => width >= breakpoint,
      orElse: () => keys.first,
    );
    return _breakpoints[selected]!;
  }
}
