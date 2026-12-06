import 'package:flutter/widgets.dart';

import '../atoms/app_semantics.dart';
import '../atoms/app_touch_targets.dart';

/// Generic gesture and touch-area composition from AppTap, without QA/sound.
class BaseTap extends StatelessWidget {
  const BaseTap({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.semanticLabel,
    this.semanticHint,
    this.semanticId,
    this.isSelected,
    this.behavior = HitTestBehavior.translucent,
  });
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final String? semanticLabel;
  final String? semanticHint;
  final String? semanticId;
  final bool? isSelected;
  final HitTestBehavior behavior;

  @override
  Widget build(BuildContext context) {
    final gesture = GestureDetector(
      behavior: behavior,
      onTap: onTap,
      onLongPress: onLongPress,
      child: child,
    );
    if ((semanticLabel ?? '').trim().isEmpty) return gesture;
    return AppExpandedTapArea(
      enabled: onTap != null || onLongPress != null,
      child: AppSemantics(
        identifier: semanticId,
        label: semanticLabel,
        hint: semanticHint,
        isButton: onTap != null || onLongPress != null,
        isSelected: isSelected,
        child: gesture,
      ),
    );
  }
}
