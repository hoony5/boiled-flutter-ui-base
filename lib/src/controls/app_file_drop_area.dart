import 'package:flutter/material.dart';

import '../tokens/app_neutral_tokens.dart';

/// Platform-neutral file drop presentation.
///
/// Supports Flutter-internal `DragTarget<String>` and a host file-picker action.
/// OS file drops are supplied by a platform adapter, not this UI-only module.
/// No file is read, uploaded, overwritten or persisted here.
class AppFileDropArea extends StatelessWidget {
  const AppFileDropArea({
    required this.onPick,
    required this.onDroppedName,
    this.fileName,
    this.enabled = true,
    this.label = '파일을 여기에 놓으세요',
    super.key,
  });

  final VoidCallback onPick;
  final ValueChanged<String> onDroppedName;
  final String? fileName;
  final bool enabled;
  final String label;

  @override
  Widget build(BuildContext context) => DragTarget<String>(
    onWillAcceptWithDetails: (details) =>
        enabled && details.data.trim().isNotEmpty,
    onAcceptWithDetails: (details) => onDroppedName(details.data.trim()),
    builder: (context, candidates, rejected) {
      final hovering = candidates.isNotEmpty;
      return Semantics(
        button: true,
        label: label,
        child: Material(
          color: hovering ? AppNeutralTokens.canvas : AppNeutralTokens.surface,
          borderRadius: BorderRadius.circular(AppNeutralTokens.controlRadius),
          child: InkWell(
            onTap: enabled ? onPick : null,
            borderRadius: BorderRadius.circular(AppNeutralTokens.controlRadius),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 112),
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              decoration: BoxDecoration(
                border: Border.all(
                  color: hovering
                      ? AppNeutralTokens.text
                      : AppNeutralTokens.muted,
                ),
                borderRadius: BorderRadius.circular(
                  AppNeutralTokens.controlRadius,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: AppNeutralTokens.font(weight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    fileName ?? '드래그하거나 눌러 파일 선택',
                    style: AppNeutralTokens.font(
                      size: 12,
                      color: AppNeutralTokens.muted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
