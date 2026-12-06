import 'dart:math' as math;

import 'package:flutter/widgets.dart';

enum AppResponsiveContentWidth { readable, wide }

/// 360px 화면의 값은 유지하고, 넓은 창에서는 콘텐츠 폭과 바깥 여백만 조정한다.
class AppResponsiveContentLayout {
  const AppResponsiveContentLayout._();

  static const double mediumBreakpoint = 600;
  static const double expandedBreakpoint = 840;

  static const double mediumHorizontalPadding = 24;
  static const double expandedHorizontalPadding = 32;

  static const double mediumReadableMaxWidth = 560;
  static const double expandedReadableMaxWidth = 640;
  static const double expandedWideMaxWidth = 1120;

  static double horizontalPaddingFor(
    double viewportWidth, {
    required double compactValue,
  }) {
    if (viewportWidth >= expandedBreakpoint) {
      return math.max(compactValue, expandedHorizontalPadding);
    }
    if (viewportWidth >= mediumBreakpoint) {
      return math.max(compactValue, mediumHorizontalPadding);
    }
    return compactValue;
  }

  static double maxWidthFor(
    double viewportWidth, {
    required AppResponsiveContentWidth width,
  }) {
    if (viewportWidth >= expandedBreakpoint) {
      return switch (width) {
        AppResponsiveContentWidth.readable => expandedReadableMaxWidth,
        AppResponsiveContentWidth.wide => expandedWideMaxWidth,
      };
    }
    if (viewportWidth >= mediumBreakpoint) {
      return switch (width) {
        AppResponsiveContentWidth.readable => mediumReadableMaxWidth,
        AppResponsiveContentWidth.wide => double.infinity,
      };
    }
    return double.infinity;
  }
}

/// 부모가 정한 폭 안에서 Fill 콘텐츠는 자동으로 늘어나고, 고정 크기 요소는
/// 자체 디자인 값을 유지하도록 하는 공용 콘텐츠 프레임이다.
class AppResponsiveContent extends StatelessWidget {
  const AppResponsiveContent({
    super.key,
    required this.child,
    this.width = AppResponsiveContentWidth.readable,
    this.compactHorizontalPadding = 0,
  });

  final Widget child;
  final AppResponsiveContentWidth width;
  final double compactHorizontalPadding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewportWidth = math.min(
          constraints.maxWidth,
          MediaQuery.sizeOf(context).width,
        );
        final horizontalPadding =
            AppResponsiveContentLayout.horizontalPaddingFor(
              viewportWidth,
              compactValue: compactHorizontalPadding,
            );
        final maxWidth = AppResponsiveContentLayout.maxWidthFor(
          viewportWidth,
          width: width,
        );

        return Padding(
          key: const ValueKey<String>('app-responsive-content-padding'),
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              key: const ValueKey<String>('app-responsive-content-width'),
              constraints: BoxConstraints(
                minHeight: constraints.minHeight,
                maxWidth: maxWidth,
              ),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        );
      },
    );
  }
}
