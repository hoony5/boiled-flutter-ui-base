import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/app_neutral_tokens.dart';

/// Exactly three label placements, with the same field and value contract.
enum AppInputLabelLayout { above, leading, floating }

/// Text-length contract for the counter and input enforcement.
///
/// Flutter's built-in [TextField.maxLength] counts user-perceived characters
/// (grapheme clusters); some existing domain payload limits use Dart
/// [String.length], which counts UTF-16 code units instead. Select the
/// matching policy explicitly rather than silently changing backend rules.
enum AppInputLengthMetric { graphemeClusters, utf16CodeUnits }

/// One field implementation shared by single-line and multiline input.
///
/// The counter reports the remaining length INSIDE the field instead of
/// Flutter's default entered/maxLength footer. The unit follows [lengthMetric],
/// so existing UTF-16 domain limits can be preserved without changing the
/// default grapheme-based experience for other hosts.
class AppLabeledInput extends StatelessWidget {
  const AppLabeledInput({
    required this.controller,
    required this.label,
    this.layout = AppInputLabelLayout.floating,
    this.hint,
    this.maxLength = 200,
    this.lengthMetric = AppInputLengthMetric.graphemeClusters,
    this.multiline = false,
    this.multilineMinLines = 3,
    this.multilineMaxLines = 5,
    this.enabled = true,
    this.errorText,
    this.onChanged,
    super.key,
  }) : assert(maxLength > 0),
       assert(multilineMinLines > 0),
       assert(multilineMaxLines >= multilineMinLines);

  final TextEditingController controller;
  final String label;
  final AppInputLabelLayout layout;
  final String? hint;
  final int maxLength;

  /// Must match the domain's length validation contract for this field.
  final AppInputLengthMetric lengthMetric;
  final bool multiline;

  /// Minimum height of a multiline editor; ignored for single-line fields.
  final int multilineMinLines;

  /// Visible multiline limit, independent of maximum character count.
  final int multilineMaxLines;
  final bool enabled;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final title = Text(
      label,
      style: AppNeutralTokens.font(size: 12, weight: FontWeight.w600),
    );
    final editor = ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final used = switch (lengthMetric) {
          AppInputLengthMetric.graphemeClusters => value.text.characters.length,
          AppInputLengthMetric.utf16CodeUnits => value.text.length,
        };
        final remaining = (maxLength - used).clamp(0, maxLength);
        return Stack(
          children: [
            Semantics(
              label: label,
              child: TextField(
                controller: controller,
                enabled: enabled,
                onChanged: onChanged,
                maxLength: maxLength,
                maxLengthEnforcement: MaxLengthEnforcement.enforced,
                inputFormatters:
                    lengthMetric == AppInputLengthMetric.utf16CodeUnits
                    ? <TextInputFormatter>[
                        _Utf16LengthLimitingFormatter(maxLength),
                      ]
                    : null,
                minLines: multiline ? multilineMinLines : 1,
                maxLines: multiline ? multilineMaxLines : 1,
                style: AppNeutralTokens.font(),
                decoration: InputDecoration(
                  // The label itself acts as the initial placeholder. Material
                  // animates it to the field border on focus or nonempty text;
                  // a second hint would appear underneath and duplicate copy.
                  labelText: layout == AppInputLabelLayout.floating
                      ? label
                      : null,
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  hintText: layout == AppInputLabelLayout.floating
                      ? null
                      : hint,
                  counterText: '',
                  isDense: true,
                  filled: true,
                  fillColor: AppNeutralTokens.surface,
                  enabledBorder: AppNeutralTokens.outline(),
                  focusedBorder: AppNeutralTokens.outline(
                    AppNeutralTokens.text,
                    AppNeutralTokens.focusedBorderWidth,
                  ),
                  disabledBorder: AppNeutralTokens.outline(
                    AppNeutralTokens.border,
                  ),
                  contentPadding: EdgeInsets.fromLTRB(
                    14,
                    multiline ? 16 : 17,
                    multiline ? 14 : 108,
                    multiline ? 38 : 17,
                  ),
                  labelStyle: AppNeutralTokens.font(
                    size: 14,
                    color: AppNeutralTokens.muted,
                  ),
                  floatingLabelStyle: AppNeutralTokens.font(
                    size: 12,
                    color: AppNeutralTokens.text,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 14,
              bottom: multiline ? 14 : 18,
              child: IgnorePointer(
                child: Text(
                  '$remaining자 남음',
                  key: const ValueKey('app-remaining-count'),
                  style: AppNeutralTokens.font(
                    size: 12,
                    color: AppNeutralTokens.muted,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    Widget body;
    switch (layout) {
      case AppInputLabelLayout.above:
        body = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [title, const SizedBox(height: 7), editor],
        );
      case AppInputLabelLayout.leading:
        body = Row(
          children: [
            SizedBox(width: 74, child: title),
            const SizedBox(width: 12),
            Expanded(child: editor),
          ],
        );
      case AppInputLabelLayout.floating:
        body = Padding(padding: const EdgeInsets.only(top: 9), child: editor);
    }
    // ShadApp does not provide a Material ancestor. Material TextField needs
    // a transparent local sheet; it must not restyle the host application.
    return Material(
      type: MaterialType.transparency,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          body,
          if (errorText != null) ...[
            const SizedBox(height: 6),
            Text(
              errorText!,
              style: AppNeutralTokens.font(size: 12, weight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }
}

/// Restrict code-unit payload sizes without splitting a Unicode grapheme.
///
/// Retain an in-progress IME composing sequence until it is committed,
/// mirroring Flutter's text-input composition protections. This formatter
/// applies to user edits; programmatic controller writes still need the
/// domain's own validation before persistence.
class _Utf16LengthLimitingFormatter extends TextInputFormatter {
  const _Utf16LengthLimitingFormatter(this.limit);

  final int limit;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.length <= limit ||
        (newValue.composing.isValid && !newValue.composing.isCollapsed)) {
      return newValue;
    }

    final prefix = StringBuffer();
    var used = 0;
    for (final grapheme in newValue.text.characters) {
      if (used + grapheme.length > limit) break;
      prefix.write(grapheme);
      used += grapheme.length;
    }
    final limited = prefix.toString();
    final offset = newValue.selection.extentOffset.clamp(0, limited.length);
    return TextEditingValue(
      text: limited,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}
