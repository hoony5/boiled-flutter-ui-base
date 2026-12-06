import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../atoms/app_corner_geometry.dart';

/// Extracted from the raw ShadButton composition in AppButton.
/// Theme, analytics, accessibility IDs and sound are owned by the host adapter.
class BaseShadButton extends StatelessWidget {
  const BaseShadButton({
    super.key,
    this.variant = ShadButtonVariant.primary,
    this.size,
    this.leading,
    this.trailing,
    this.child,
    this.onPressed,
    this.onLongPress,
    this.enabled = true,
    this.autofocus = false,
    this.focusNode,
    this.width,
    this.height = 48,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.backgroundColor,
    this.foregroundColor,
    this.hoverBackgroundColor,
    this.hoverForegroundColor,
    this.textStyle,
    this.decoration,
    this.gap,
    this.radius,
  });
  final ShadButtonVariant variant;
  final ShadButtonSize? size;
  final Widget? leading;
  final Widget? trailing;
  final Widget? child;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool enabled;
  final bool autofocus;
  final FocusNode? focusNode;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? hoverBackgroundColor;
  final Color? hoverForegroundColor;
  final TextStyle? textStyle;
  final ShadDecoration? decoration;
  final double? gap;
  final BorderRadius? radius;

  @override
  Widget build(BuildContext context) {
    final raw = ShadButton.raw(
      variant: variant,
      size: size,
      leading: leading,
      trailing: trailing,
      enabled: enabled,
      autofocus: autofocus,
      focusNode: focusNode,
      width: width,
      height: height,
      padding: padding,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      hoverBackgroundColor: hoverBackgroundColor ?? backgroundColor,
      hoverForegroundColor: hoverForegroundColor ?? foregroundColor,
      hoverTextDecoration: TextDecoration.none,
      textStyle: textStyle,
      decoration: AppCornerGeometry.shadDecoration(context, decoration),
      gap: gap,
      onPressed: onPressed,
      onLongPress: onLongPress,
      child: child,
    );
    return radius == null
        ? raw
        : ShadTheme(
            data: ShadTheme.of(context).copyWith(radius: radius),
            child: raw,
          );
  }
}

class BaseShadIconButton extends StatelessWidget {
  const BaseShadIconButton({
    super.key,
    required this.icon,
    this.variant = ShadButtonVariant.primary,
    this.iconSize,
    this.onPressed,
    this.onLongPress,
    this.enabled = true,
    this.autofocus = false,
    this.focusNode,
    this.width,
    this.height,
    this.padding,
    this.backgroundColor,
    this.foregroundColor,
  });
  final Widget icon;
  final ShadButtonVariant variant;
  final double? iconSize;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool enabled;
  final bool autofocus;
  final FocusNode? focusNode;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) => ShadIconButton.raw(
    variant: variant,
    icon: icon,
    iconSize: iconSize,
    enabled: enabled,
    autofocus: autofocus,
    focusNode: focusNode,
    width: width,
    height: height,
    padding: padding,
    backgroundColor: backgroundColor,
    foregroundColor: foregroundColor,
    hoverBackgroundColor: backgroundColor,
    hoverForegroundColor: foregroundColor,
    onPressed: onPressed,
    onLongPress: onLongPress,
  );
}
