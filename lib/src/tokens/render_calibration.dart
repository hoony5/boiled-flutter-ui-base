// ignore_for_file: deprecated_member_use, prefer_null_aware_operators
import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'figma/dp_typography.dart';
import 'figma/dp_color.dart';

/// Global rendering adjustments. Authored Figma token values remain unchanged.
/// Edit this block, then hot restart the app to recreate cached themes.
abstract final class RenderCalibration {
  static const int fontWeightSteps =
      0; // Optional global adjustment: 100 per step.
  static const double horizontalPaddingScale = 1;
  static const double verticalPaddingScale = 1;
  static const double borderWidthScale = 1;
  static const int compactMdRegularTitleToneDelta = -16;
  static const Color compactMdRegularTitleSourceColor = Color(0xFF10141A);
  static const String calibratedGmarketOtfFamily = 'Gmarket Sans';
  static const int gmarketOtfBoldWeight = 500;
  static const int gmarketOtfMediumWeight = 400;

  static FontWeight weight(
    FontWeight source, {
    String? fontFamily,
    int steps = fontWeightSteps,
  }) {
    final value = FontWeight
        .values[(source.index + steps).clamp(0, FontWeight.values.length - 1)];
    if (fontFamily == calibratedGmarketOtfFamily) {
      if (value == FontWeight.w700) return FontWeight.w500;
      if (value == FontWeight.w500) return FontWeight.w400;
    }
    return value;
  }

  static TextStyle correctTextStyle(
    TextStyle source, {
    String? typographyTokenId,
    String? colorTokenId,
    int steps = fontWeightSteps,
  }) => textStyle(
    source,
    typographyTokenId: typographyTokenId,
    colorTokenId: colorTokenId,
    steps: steps,
  );

  static Color _toneColor(Color source) {
    const delta = compactMdRegularTitleToneDelta;
    return source.withValues(
      red: (source.r + delta / 255).clamp(0.0, 1.0),
      green: (source.g + delta / 255).clamp(0.0, 1.0),
      blue: (source.b + delta / 255).clamp(0.0, 1.0),
    );
  }

  static TextStyle textStyle(
    TextStyle source, {
    String? typographyTokenId,
    String? colorTokenId,
    int steps = fontWeightSteps,
  }) {
    final family = source.fontFamily;
    final adjusted = weight(
      source.fontWeight ?? FontWeight.w400,
      fontFamily: family,
      steps: steps,
    );
    final sourceColor = source.color;
    final matchesMeasuredBodyTone =
        typographyTokenId == DpFigmaTypographyIds.compactMdRegular &&
        colorTokenId == DpFigmaColorIds.gray900Title &&
        family == 'Pretendard-Regular' &&
        source.fontSize == 16 &&
        source.fontWeight == FontWeight.w400 &&
        source.height == DpLineHeights.compact &&
        sourceColor?.toARGB32() == 0xFF10141A;
    return source.copyWith(
      fontWeight: adjusted,
      fontFamily: family != null && family.startsWith('Pretendard-')
          ? DpFontFamilies.pretendardForWeight(adjusted)
          : family,
      color: matchesMeasuredBodyTone ? _toneColor(sourceColor!) : sourceColor,
      leadingDistribution: TextLeadingDistribution.even,
    );
  }

  static ShadBorder? border(
    ShadBorder? source, {
    double scale = borderWidthScale,
  }) {
    assert(scale >= 0);
    if (source == null || scale == 1) return source;
    ShadBorderSide? side(ShadBorderSide? value) => value == null
        ? null
        : value.copyWith(width: (value.width ?? 1) * scale);
    return source.copyWith(
      top: side(source.top),
      right: side(source.right),
      bottom: side(source.bottom),
      left: side(source.left),
    );
  }

  static ShadDecoration? decoration(
    ShadDecoration? source, {
    double scale = borderWidthScale,
  }) {
    if (source == null || scale == 1) return source;
    return source.copyWith(
      border: border(source.border, scale: scale),
      focusedBorder: border(source.focusedBorder, scale: scale),
      errorBorder: border(source.errorBorder, scale: scale),
      secondaryBorder: border(source.secondaryBorder, scale: scale),
      secondaryFocusedBorder: border(
        source.secondaryFocusedBorder,
        scale: scale,
      ),
      secondaryErrorBorder: border(source.secondaryErrorBorder, scale: scale),
    );
  }

  /// Apply each theme-level adjustment once; raw palettes are resolved separately.
  static ShadThemeData theme(ShadThemeData source) {
    return source.copyWith(
      textTheme: textTheme(source.textTheme),
      decoration: decoration(source.decoration),
      inputTheme: source.inputTheme.copyWith(
        decoration: decoration(source.inputTheme.decoration),
      ),
      primaryButtonTheme: source.primaryButtonTheme.copyWith(
        decoration: decoration(source.primaryButtonTheme.decoration),
      ),
      secondaryButtonTheme: source.secondaryButtonTheme.copyWith(
        decoration: decoration(source.secondaryButtonTheme.decoration),
      ),
      outlineButtonTheme: source.outlineButtonTheme.copyWith(
        decoration: decoration(source.outlineButtonTheme.decoration),
      ),
      ghostButtonTheme: source.ghostButtonTheme.copyWith(
        decoration: decoration(source.ghostButtonTheme.decoration),
      ),
    );
  }

  static ShadTextTheme textTheme(
    ShadTextTheme source, {
    int steps = fontWeightSteps,
  }) {
    TextStyle adjust(TextStyle value) => correctTextStyle(value, steps: steps);
    return source.copyWith(
      h1Large: adjust(source.h1Large),
      h1: adjust(source.h1),
      h2: adjust(source.h2),
      h3: adjust(source.h3),
      h4: adjust(source.h4),
      p: adjust(source.p),
      blockquote: adjust(source.blockquote),
      table: adjust(source.table),
      list: adjust(source.list),
      lead: adjust(source.lead),
      large: adjust(source.large),
      small: adjust(source.small),
      muted: adjust(source.muted),
      custom: {
        for (final entry in source.custom.entries)
          entry.key: adjust(entry.value),
      },
    );
  }
}

/// Const-compatible padding adapter. Use for app padding, not OS safe areas.
class RenderCalibrationInsets extends EdgeInsets {
  const RenderCalibrationInsets.fromLTRB(
    double left,
    double top,
    double right,
    double bottom, {
    double horizontalScale = RenderCalibration.horizontalPaddingScale,
    double verticalScale = RenderCalibration.verticalPaddingScale,
  }) : assert(horizontalScale > 0),
       assert(verticalScale > 0),
       super.fromLTRB(
         left * horizontalScale,
         top * verticalScale,
         right * horizontalScale,
         bottom * verticalScale,
       );

  const RenderCalibrationInsets.all(
    double value, {
    double horizontalScale = RenderCalibration.horizontalPaddingScale,
    double verticalScale = RenderCalibration.verticalPaddingScale,
  }) : this.fromLTRB(
         value,
         value,
         value,
         value,
         horizontalScale: horizontalScale,
         verticalScale: verticalScale,
       );

  const RenderCalibrationInsets.symmetric({
    double horizontal = 0,
    double vertical = 0,
    double horizontalScale = RenderCalibration.horizontalPaddingScale,
    double verticalScale = RenderCalibration.verticalPaddingScale,
  }) : this.fromLTRB(
         horizontal,
         vertical,
         horizontal,
         vertical,
         horizontalScale: horizontalScale,
         verticalScale: verticalScale,
       );

  const RenderCalibrationInsets.only({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
    double horizontalScale = RenderCalibration.horizontalPaddingScale,
    double verticalScale = RenderCalibration.verticalPaddingScale,
  }) : this.fromLTRB(
         left,
         top,
         right,
         bottom,
         horizontalScale: horizontalScale,
         verticalScale: verticalScale,
       );
}
