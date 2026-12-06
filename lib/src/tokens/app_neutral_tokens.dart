import 'package:flutter/material.dart';

import 'figma/dp_typography.dart';

/// Six-color user-selected UI profile, shared with browser UI adapters.
///
/// This does not replace the host application's theme. The host remains
/// responsible for bundling appropriately licensed Pretendard font assets.
abstract final class AppNeutralTokens {
  static const Color canvas = Color(0xFFF3F4F6);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFF808C9C); // Gray 400; control boundary
  static const Color muted = Color(0xFF4B5563); // Gray 600; supporting copy
  static const Color body = Color(0xFF1F2937); // Gray 800; readable body
  static const Color text = Color(0xFF111827); // Gray 900; headings/actions
  static const Color gray400 = border;
  static const Color gray600 = muted;
  static const Color gray800 = body;
  static const Color gray900 = text;

  static const double controlRadius = 8;
  static const double panelRadius = 12;
  static const double focusedBorderWidth = 2;
  static const double minimumHitTarget = 44;
  static const double directionIconSize = 20;
  static const double directionIconStrokeWidth = 1.8;

  static const EdgeInsets buttonPadding = EdgeInsets.fromLTRB(16, 10, 16, 10);
  static const EdgeInsets cardPadding = EdgeInsets.fromLTRB(20, 20, 20, 24);
  static const EdgeInsets bubblePadding = EdgeInsets.fromLTRB(16, 16, 16, 20);

  static TextStyle font({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = body,
    double height = 1.5,
  }) => TextStyle(
    fontFamily: DpFontFamilies.pretendardForWeight(weight),
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );

  static OutlineInputBorder outline([Color color = border, double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(controlRadius),
        borderSide: BorderSide(color: color, width: width),
      );
}
