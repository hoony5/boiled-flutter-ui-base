// Flutter imports:
import 'package:flutter/widgets.dart';

class AppSemantics extends StatelessWidget {
  final Widget child;
  final String? label;
  final String? value;
  final String? hint;
  final String? identifier;
  final bool? isButton;
  final bool? isHeader;
  final bool? isSelected;
  final bool? isEnabled;
  final bool? isFocused;
  final bool? isImage;
  final bool? liveRegion;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;

  const AppSemantics({
    super.key,
    required this.child,
    this.label,
    this.value,
    this.hint,
    this.identifier,
    this.isButton,
    this.isHeader,
    this.isSelected,
    this.isEnabled,
    this.isFocused,
    this.isImage,
    this.liveRegion,
    this.onTap,
    this.onDismiss,
  });

  const factory AppSemantics.button({
    Key? key,
    required Widget child,
    String? label,
    String? hint,
    String? identifier,
    bool? isEnabled,
    bool? isSelected,
    VoidCallback? onTap,
  }) = _AppSemanticsButton;

  const factory AppSemantics.header({
    Key? key,
    required Widget child,
    String? label,
  }) = _AppSemanticsHeader;

  const factory AppSemantics.image({
    Key? key,
    required Widget child,
    required String label,
  }) = _AppSemanticsImage;

  static Widget merge({required Widget child}) {
    return MergeSemantics(child: child);
  }

  static Widget exclude({required Widget child}) {
    return ExcludeSemantics(child: child);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      value: value,
      hint: hint,
      identifier: identifier,
      button: isButton,
      header: isHeader,
      selected: isSelected,
      enabled: isEnabled,
      focused: isFocused,
      image: isImage,
      liveRegion: liveRegion == true,
      onTap: onTap,
      onDismiss: onDismiss,
      excludeSemantics: false,
      child: child,
    );
  }
}

class _AppSemanticsButton extends AppSemantics {
  const _AppSemanticsButton({
    super.key,
    required super.child,
    super.label,
    super.hint,
    super.identifier,
    super.isEnabled,
    super.isSelected,
    super.onTap,
  }) : super(isButton: true);
}

class _AppSemanticsHeader extends AppSemantics {
  const _AppSemanticsHeader({super.key, required super.child, super.label})
    : super(isHeader: true);
}

class _AppSemanticsImage extends AppSemantics {
  const _AppSemanticsImage({
    super.key,
    required super.child,
    required String label,
  }) : super(label: label, isImage: true);
}
