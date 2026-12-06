import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../tokens/app_neutral_tokens.dart';

/// Controlled date field with an actual Cupertino date wheel.
class AppCupertinoDateField extends StatefulWidget {
  const AppCupertinoDateField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.minimumDate,
    this.maximumDate,
    this.enabled = true,
    super.key,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final DateTime? minimumDate;
  final DateTime? maximumDate;
  final bool enabled;

  @override
  State<AppCupertinoDateField> createState() => _AppCupertinoDateFieldState();
}

class _AppCupertinoDateFieldState extends State<AppCupertinoDateField> {
  bool _pickerOpen = false;

  String formatDate(DateTime? date) {
    if (date == null) return '';
    return '${date.year}년 ${date.month}월 ${date.day}일';
  }

  Future<void> _showPicker(BuildContext context) async {
    setState(() => _pickerOpen = true);
    var proposed = widget.value ?? DateTime.now();
    DateTime? selected;
    try {
      selected = await showCupertinoModalPopup<DateTime>(
        context: context,
        semanticsDismissible: true,
        builder: (popupContext) => SafeArea(
          top: false,
          child: Container(
            height: 340,
            color: AppNeutralTokens.surface,
            child: Column(
              children: [
                SizedBox(
                  height: 52,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CupertinoButton(
                        onPressed: () => Navigator.of(popupContext).pop(),
                        child: Text('취소', style: AppNeutralTokens.font()),
                      ),
                      CupertinoButton(
                        onPressed: () =>
                            Navigator.of(popupContext).pop(proposed),
                        child: Text(
                          '확인',
                          style: AppNeutralTokens.font(weight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CupertinoTheme(
                    data: CupertinoThemeData(
                      brightness: Brightness.light,
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: AppNeutralTokens.font(
                          size: 18,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      dateOrder: DatePickerDateOrder.ymd,
                      initialDateTime: proposed,
                      minimumDate: widget.minimumDate,
                      maximumDate: widget.maximumDate,
                      onDateTimeChanged: (date) => proposed = date,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _pickerOpen = false);
    }
    if (selected != null && mounted) widget.onChanged(selected);
  }

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Padding(
      padding: const EdgeInsets.only(top: 9),
      child: InputDecorator(
        isFocused: _pickerOpen,
        isEmpty: widget.value == null,
        decoration: InputDecoration(
          labelText: widget.label,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          labelStyle: AppNeutralTokens.font(
            size: 14,
            color: AppNeutralTokens.muted,
          ),
          floatingLabelStyle: AppNeutralTokens.font(
            size: 12,
            color: AppNeutralTokens.text,
          ),
          isDense: true,
          filled: true,
          fillColor: AppNeutralTokens.surface,
          enabledBorder: AppNeutralTokens.outline(),
          focusedBorder: AppNeutralTokens.outline(
            AppNeutralTokens.text,
            AppNeutralTokens.focusedBorderWidth,
          ),
          disabledBorder: AppNeutralTokens.outline(AppNeutralTokens.border),
          enabled: widget.enabled,
          contentPadding: const EdgeInsets.all(4),
        ),
        child: Semantics(
          button: true,
          label:
              '${widget.label}, ${widget.value == null ? '선택 안 됨' : formatDate(widget.value)}',
          child: SizedBox(
            width: double.infinity,
            height: 44,
            child: TextButton(
              onPressed: widget.enabled ? () => _showPicker(context) : null,
              style: TextButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                foregroundColor: AppNeutralTokens.text,
              ),
              child: Text(
                formatDate(widget.value),
                style: AppNeutralTokens.font(),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
