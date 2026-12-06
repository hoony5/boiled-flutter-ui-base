import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../atoms/app_corner_geometry.dart';
import '../tokens/app_corner_policy.dart';

/// AppCard's actually used ShadCard rendering contract.
/// Application controls theme recipes, semantics, and touch handling.
class AppCardFrame extends StatelessWidget {
  const AppCardFrame({
    required this.child,
    required this.backgroundColor,
    required this.radius,
    this.shadows = const <BoxShadow>[],
    required this.border,
    required this.padding,
    this.clipBehavior = Clip.antiAlias,
    this.cornerRole = AppCornerRole.surface,
    this.margin,
    super.key,
  });

  final Widget child;
  final Color backgroundColor;
  final BorderRadius radius;
  final List<BoxShadow> shadows;
  final ShadBorder border;
  final EdgeInsetsGeometry padding;
  final Clip clipBehavior;
  final AppCornerRole cornerRole;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final amount = AppCornerScope.of(context).smoothing(cornerRole);
    final outline = border.toBorder();
    final smooth = AppCornerGeometry.isSmooth(radius, amount, border: outline);
    final card = ShadCard(
      padding: padding,
      backgroundColor: smooth ? const Color(0x00000000) : backgroundColor,
      radius: radius,
      shadows: smooth ? const <BoxShadow>[] : shadows,
      border: smooth ? ShadBorder.none : border,
      clipBehavior: smooth ? Clip.none : clipBehavior,
      child: child,
    );
    final surface = smooth
        ? Container(
            decoration: AppCornerGeometry.decoration(
              context,
              radius: radius,
              role: cornerRole,
              color: backgroundColor,
              border: outline,
              shadows: shadows,
            ),
            clipBehavior: clipBehavior,
            child: card,
          )
        : card;
    return margin == null ? surface : Padding(padding: margin!, child: surface);
  }
}
