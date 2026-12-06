import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../tokens/app_corner_policy.dart';

/// One shape contract for fill, stroke, shadow and clipping. Source radii
/// are not pre-scaled: the reference viewport owns the only device transform.
abstract final class AppCornerGeometry {
  static bool _supports(BorderRadius r) => [
    r.topLeft,
    r.topRight,
    r.bottomLeft,
    r.bottomRight,
  ].every((v) => v.x == v.y && v.x >= 0);

  static bool _uniform(Border? border) =>
      border == null ||
      (border.isUniform &&
          border.top.strokeAlign == BorderSide.strokeAlignInside);

  static bool isSmooth(
    BorderRadius radius,
    double smoothing, {
    Border? border,
  }) =>
      smoothing > 0 &&
      radius != BorderRadius.zero &&
      _supports(radius) &&
      _uniform(border);

  static OutlinedBorder shape(
    BorderRadius radius, {
    required double smoothing,
    BorderSide side = BorderSide.none,
  }) {
    if (!smoothing.isFinite || smoothing < 0 || smoothing > 1) {
      throw ArgumentError.value(smoothing, 'smoothing', 'Expected 0..1');
    }
    if (!isSmooth(radius, smoothing) ||
        side.strokeAlign != BorderSide.strokeAlignInside) {
      return RoundedRectangleBorder(borderRadius: radius, side: side);
    }
    SmoothRadius corner(Radius r) =>
        SmoothRadius(cornerRadius: r.x, cornerSmoothing: smoothing);
    return SmoothRectangleBorder(
      side: side,
      borderRadius: SmoothBorderRadius.only(
        topLeft: corner(radius.topLeft),
        topRight: corner(radius.topRight),
        bottomLeft: corner(radius.bottomLeft),
        bottomRight: corner(radius.bottomRight),
        // Animated and resizable surfaces must not accumulate size-keyed paths.
        useCache: false,
      ),
    );
  }

  /// A flat surface is the default. Explicit null and authored shadows are
  /// preserved for compatibility adapters.
  static Decoration decoration(
    BuildContext context, {
    required BorderRadiusGeometry radius,
    AppCornerRole role = AppCornerRole.surface,
    double? smoothing,
    Color? color,
    Border? border,
    List<BoxShadow>? shadows = const <BoxShadow>[],
    Gradient? gradient,
    DecorationImage? image,
  }) {
    final resolved = radius.resolve(Directionality.maybeOf(context));
    final amount = smoothing ?? AppCornerScope.of(context).smoothing(role);
    if (!isSmooth(resolved, amount, border: border)) {
      return BoxDecoration(
        borderRadius: radius,
        color: color,
        border: border,
        boxShadow: shadows,
        gradient: gradient,
        image: image,
      );
    }
    return ShapeDecoration(
      color: color,
      shadows: shadows,
      gradient: gradient,
      image: image,
      shape: shape(
        resolved,
        smoothing: amount,
        side: border?.top ?? BorderSide.none,
      ),
    );
  }

  static Decoration fromBox(
    BuildContext context,
    BoxDecoration source, {
    AppCornerRole role = AppCornerRole.surface,
  }) {
    final radius = source.borderRadius;
    final border = source.border;
    if (radius == null ||
        source.shape != BoxShape.rectangle ||
        source.backgroundBlendMode != null ||
        (border != null && border is! Border)) {
      return source;
    }
    final amount = AppCornerScope.of(context).smoothing(role);
    if (!isSmooth(
      radius.resolve(Directionality.maybeOf(context)),
      amount,
      border: border as Border?,
    )) {
      return source;
    }
    return decoration(
      context,
      radius: radius,
      role: role,
      color: source.color,
      border: border,
      shadows: source.boxShadow,
      gradient: source.gradient,
      image: source.image,
    );
  }

  /// Clip to precisely the same shape used for painting, never to a second
  /// independent rounded rectangle. Non-uniform borders remain legacy.
  static Widget clip(
    BuildContext context, {
    required BorderRadiusGeometry radius,
    required Widget child,
    Key? key,
    AppCornerRole role = AppCornerRole.surface,
    double? smoothing,
    Clip clipBehavior = Clip.antiAlias,
    Border? border,
  }) {
    if (clipBehavior == Clip.none) {
      return key == null ? child : KeyedSubtree(key: key, child: child);
    }
    final resolved = radius.resolve(Directionality.maybeOf(context));
    final amount = smoothing ?? AppCornerScope.of(context).smoothing(role);
    if (!isSmooth(resolved, amount, border: border)) {
      return ClipRRect(
        key: key,
        borderRadius: radius,
        clipBehavior: clipBehavior,
        child: child,
      );
    }
    return ClipPath(
      key: key,
      clipper: ShapeBorderClipper(shape: shape(resolved, smoothing: amount)),
      clipBehavior: clipBehavior,
      child: child,
    );
  }

  static Widget clipShadControl(
    BuildContext context, {
    required BorderRadiusGeometry radius,
    required Widget child,
  }) => AppCornerScope.of(context).nativeShadControls
      ? ClipRSuperellipse(borderRadius: radius, child: child)
      : ClipRRect(borderRadius: radius, child: child);

  /// ShadDecorator can render its native superellipse but cannot accept an
  /// arbitrary ShapeBorder. Only convert explicit uniform rounded primary
  /// borders. Preserve underline/asymmetric/offset/focus-ring contracts.
  static ShadDecoration? shadDecoration(
    BuildContext context,
    ShadDecoration? value, {
    ShadDecoration? fallback,
  }) {
    if (!AppCornerScope.of(context).nativeShadControls) return value;
    final effective = fallback?.merge(value) ?? value;
    if (effective == null ||
        effective.shape == BoxShape.circle ||
        effective.backgroundBlendMode != null) {
      return value;
    }
    ShadBorder? convert(ShadBorder? border) {
      if (border == null ||
          border is ShadRoundedSuperellipseBorder ||
          border.radius == null ||
          border.radius == BorderRadius.zero ||
          border.padding != null ||
          border.offset != null) {
        return border;
      }
      final b = border.toBorder();
      if (!_uniform(b)) return border;
      return ShadRoundedSuperellipseBorder(
        canMerge: false,
        radius: border.radius,
        side: border.top,
      );
    }

    return effective.copyWith(
      border: convert(effective.border),
      focusedBorder: convert(effective.focusedBorder),
      errorBorder: convert(effective.errorBorder),
    );
  }
}
