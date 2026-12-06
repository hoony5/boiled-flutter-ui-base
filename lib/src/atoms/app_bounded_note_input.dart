import 'package:flutter/services.dart' show TextCapitalization, TextInputAction;
import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// A borderless long-form input for bounded, independently scrolling papers.
///
/// Unlike the regular [AppInput], the note editor must support unlimited
/// wrapped lines, a minimum paper height, and an outer-only scroll gesture.
/// These are implemented in the Atomic layer to avoid importing Material
/// TextField into any feature presentation widget.
class AppBoundedNoteInput extends StatelessWidget {
  const AppBoundedNoteInput({
    required this.controller,
    required this.maxLength,
    required this.hint,
    required this.style,
    required this.ink,
    this.minLines = 9,
    this.autofocus = true,
    super.key,
  });

  final TextEditingController controller;
  final int maxLength;
  final String hint;
  final TextStyle style;
  final Color ink;
  final int minLines;
  final bool autofocus;

  /// A book-like, full-height editor deliberately has no maximum line count.
  int? get maxLines => null;

  @override
  Widget build(BuildContext context) => ShadInput(
    controller: controller,
    autofocus: autofocus,
    keyboardType: TextInputType.multiline,
    textInputAction: TextInputAction.newline,
    textCapitalization: TextCapitalization.sentences,
    minLines: minLines,
    maxLines: maxLines,
    maxLength: maxLength,
    scrollPhysics: const NeverScrollableScrollPhysics(),
    style: style,
    cursorColor: ink,
    padding: EdgeInsets.zero,
    inputPadding: EdgeInsets.zero,
    placeholder: Text(hint),
    placeholderStyle: style.copyWith(color: ink.withValues(alpha: 0.45)),
    decoration: ShadDecoration(
      canMerge: false,
      color: ink.withValues(alpha: 0),
      border: ShadBorder.none,
      focusedBorder: ShadBorder.none,
      errorBorder: ShadBorder.none,
      secondaryBorder: ShadBorder.none,
      secondaryFocusedBorder: ShadBorder.none,
      secondaryErrorBorder: ShadBorder.none,
      disableSecondaryBorder: true,
    ),
  );
}
