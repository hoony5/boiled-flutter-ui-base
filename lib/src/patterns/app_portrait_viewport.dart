import 'dart:math' as math;
import 'dart:ui' show DisplayFeature;

import 'package:flutter/widgets.dart';

import '../atoms/app_adaptive_ratio.dart' show AppAdaptiveViewportMetrics;

/// Host orientation policy, separate from reusable design scaling.
///
/// Native platforms request upright portrait. If a large-screen OS or
/// resizable window ignores the request, keep a centered portrait canvas
/// rather than switching the application's layout to landscape.
class AppPortraitViewport extends StatelessWidget {
  const AppPortraitViewport({
    required this.backgroundColor,
    required this.child,
    super.key,
  });

  final Color backgroundColor;
  final Widget child;

  static Size portraitSize(Size window) {
    if (window.isEmpty || window.width <= window.height) return window;
    return Size(window.height * window.height / window.width, window.height);
  }

  @override
  Widget build(BuildContext context) {
    // The startup shell may already own the single reference viewport.
    if (AppAdaptiveViewportMetrics.maybeOf(context) != null) return child;
    return ColoredBox(
      color: backgroundColor,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final media = MediaQuery.of(context);
          final window = media.size;
          final portrait = portraitSize(window);
          final width = constraints.hasBoundedWidth
              ? math.min(portrait.width, constraints.maxWidth)
              : portrait.width;
          final height = constraints.hasBoundedHeight
              ? math.min(portrait.height, constraints.maxHeight)
              : portrait.height;
          final side = math.max(0.0, (window.width - width) / 2);
          EdgeInsets crop(EdgeInsets inset) => EdgeInsets.fromLTRB(
            math.max(0.0, inset.left - side),
            inset.top,
            math.max(0.0, inset.right - side),
            inset.bottom,
          );
          final area = Rect.fromLTWH(side, 0, width, window.height);
          final effectiveMedia = side == 0 && width == window.width
              ? media
              : media.copyWith(
                  size: Size(width, window.height),
                  padding: crop(media.padding),
                  viewPadding: crop(media.viewPadding),
                  viewInsets: crop(media.viewInsets),
                  systemGestureInsets: crop(media.systemGestureInsets),
                  displayFeatures: [
                    for (final feature in media.displayFeatures)
                      if (feature.bounds.right >= area.left &&
                          feature.bounds.left <= area.right &&
                          feature.bounds.bottom >= area.top &&
                          feature.bounds.top <= area.bottom)
                        DisplayFeature(
                          bounds: feature.bounds
                              .intersect(area)
                              .shift(Offset(-side, 0)),
                          type: feature.type,
                          state: feature.state,
                        ),
                  ],
                );
          // Keep the same widget topology while the OS changes its window
          // geometry. Do not remount Navigator or lose a user's edit state.
          return Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: width,
              height: height,
              child: ClipRect(
                child: MediaQuery(data: effectiveMedia, child: child),
              ),
            ),
          );
        },
      ),
    );
  }
}
