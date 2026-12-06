import 'package:flutter/material.dart';

import '../tokens/app_neutral_tokens.dart';
import 'app_labeled_input.dart';

/// Three label positions, one dropdown control and an integrated chevron.
class AppLabeledSelect<T> extends StatelessWidget {
  const AppLabeledSelect({
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.layout = AppInputLabelLayout.floating,
    this.hint,
    this.enabled = true,
    super.key,
  });

  final String label;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final AppInputLabelLayout layout;
  final String? hint;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final field = DropdownButtonFormField<T>(
      // FormFieldState uses initialValue only on creation; reset from the
      // application must rebuild the field state instead of showing stale text.
      key: ValueKey<Object?>(value),
      initialValue: value,
      isExpanded: true,
      icon: const _Chevron(),
      iconSize: 12,
      style: AppNeutralTokens.font(),
      dropdownColor: AppNeutralTokens.surface,
      borderRadius: BorderRadius.circular(AppNeutralTokens.controlRadius),
      items: items,
      onChanged: enabled ? onChanged : null,
      decoration: InputDecoration(
        // Use one animated label as the empty-state placeholder. Never show
        // a separate hint under the label while it floats.
        labelText: layout == AppInputLabelLayout.floating ? label : null,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        hintText: layout == AppInputLabelLayout.floating ? null : hint,
        isDense: true,
        filled: true,
        fillColor: AppNeutralTokens.surface,
        enabledBorder: AppNeutralTokens.outline(),
        focusedBorder: AppNeutralTokens.outline(
          AppNeutralTokens.text,
          AppNeutralTokens.focusedBorderWidth,
        ),
        contentPadding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        labelStyle: AppNeutralTokens.font(color: AppNeutralTokens.muted),
        floatingLabelStyle: AppNeutralTokens.font(
          size: 12,
          color: AppNeutralTokens.text,
        ),
      ),
    );
    final title = Text(
      label,
      style: AppNeutralTokens.font(size: 12, weight: FontWeight.w600),
    );
    return Material(
      type: MaterialType.transparency,
      child: switch (layout) {
        AppInputLabelLayout.above => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [title, const SizedBox(height: 7), field],
        ),
        AppInputLabelLayout.leading => Row(
          children: [
            SizedBox(width: 74, child: title),
            const SizedBox(width: 12),
            Expanded(child: field),
          ],
        ),
        AppInputLabelLayout.floating => Padding(
          padding: const EdgeInsets.only(top: 9),
          child: field,
        ),
      },
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 14,
    height: 14,
    child: CustomPaint(painter: _ChevronPainter()),
  );
}

class _ChevronPainter extends CustomPainter {
  const _ChevronPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppNeutralTokens.text
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(3, 5)
        ..lineTo(size.width / 2, 9)
        ..lineTo(size.width - 3, 5),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
