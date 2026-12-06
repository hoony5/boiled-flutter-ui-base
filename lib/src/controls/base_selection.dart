import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../atoms/app_touch_targets.dart';

/// Source-compatible low-level selection surface; host supplies its style.
class BaseShadSwitch extends StatelessWidget {
  const BaseShadSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
  });
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? label;

  @override
  Widget build(BuildContext context) => AppExpandedTapArea(
    enabled: onChanged != null,
    child: ShadSwitch(
      value: value,
      enabled: onChanged != null,
      onChanged: onChanged,
      label: label,
    ),
  );
}
