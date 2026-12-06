// Flutter imports:
import 'package:flutter/widgets.dart';

import '../render_calibration.dart';

class DpSpacing {
  DpSpacing._();

  static const double s0 = 0;
  static const double s1 = 1;
  static const double s2 = 2;
  static const double s4 = 4;
  static const double s6 = 6;
  static const double s8 = 8;
  static const double s10 = 10;
  static const double s12 = 12;
  static const double s13 = 13;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s28 = 28;
  static const double s30 = 30;
  static const double s32 = 32;
  static const double s36 = 36;
  static const double s40 = 40;
  static const double s44 = 44;
  static const double s48 = 48;
  static const double s60 = 60;
  static const double s64 = 64;
  static const double s72 = 72;
  static const double s80 = 80;
  static const double s100 = 100;
  static const double s120 = 120;
  static const double s121 = 121;
  static const double s160 = 160;
  static const double s200 = 200;
}

class DpRadius {
  DpRadius._();

  static const double r4Value = DpSpacing.s4;
  static const double r6Value = DpSpacing.s6;
  static const double r8Value = DpSpacing.s8;
  static const double r12Value = DpSpacing.s12;
  static const double r16Value = DpSpacing.s16;
  static const double r20Value = DpSpacing.s20;
  static const double r24Value = DpSpacing.s24;
  static const double r100Value = DpSpacing.s100;

  // 앱 공용 radius 계층은 small(8) / base(12) / large(20) 3단계로 고정한다.
  // 이 3단계만 컴포넌트에서 직접 사용하고, 새로운 곡률 값을 임의로 늘리지
  // 않는다. medium(14)은 계층이 아니라 shadcn 컴포넌트 전역 기본 radius
  // 호환 값이며, 앱 컴포넌트 레시피에서는 사용하지 않는다.
  static const double smallValue = r8Value;
  static const double baseValue = r12Value;
  static const double largeValue = r20Value;

  /// shadcn `ShadThemeData.radius` 전역 기본값 전용. 앱 3단계 계층에는
  /// 포함되지 않는다.
  static const double mediumValue = 14;
  static const double pill = 999;

  static const BorderRadius r4 = BorderRadius.all(Radius.circular(r4Value));
  static const BorderRadius r6 = BorderRadius.all(Radius.circular(r6Value));
  static const BorderRadius r8 = BorderRadius.all(Radius.circular(r8Value));
  static const BorderRadius r12 = BorderRadius.all(Radius.circular(r12Value));
  static const BorderRadius r16 = BorderRadius.all(Radius.circular(r16Value));
  static const BorderRadius r20 = BorderRadius.all(Radius.circular(r20Value));
  static const BorderRadius r24 = BorderRadius.all(Radius.circular(r24Value));
  static const BorderRadius r100 = BorderRadius.all(Radius.circular(r100Value));

  // 앱 공용 3단계 계층.
  static const BorderRadius small = r8;
  static const BorderRadius base = r12;
  static const BorderRadius large = r20;

  /// shadcn 전역 기본 radius 호환 값. 계층에는 포함되지 않는다.
  static const BorderRadius medium = BorderRadius.all(
    Radius.circular(mediumValue),
  );
  static const BorderRadius pillRadius = BorderRadius.all(
    Radius.circular(pill),
  );
}

class DpControlSize {
  DpControlSize._();

  // 아이콘 크기는 시각적 크기이고, 클릭 가능한 터치 영역 크기가 아님.
  // 설정 행의 chevron은 iconSmall, 태그 편집은 별도의 터치 박스를 사용.
  static const double iconXSmall = DpSpacing.s8;
  static const double iconSmall = 14;
  static const double iconBase = DpSpacing.s16;
  static const double iconMedium = 18;
  static const double iconLarge = DpSpacing.s20;
  static const double iconRegular = DpSpacing.s24;
  static const double iconIllustration = DpSpacing.s48;
  static const double chevronWidth = DpSpacing.s8;
  static const double chevronHeight = DpSpacing.s12;
  static const double chevronSelectionWidth = DpSpacing.s12;
  static const double chevronSelectionHeight = DpSpacing.s24;
  // 일반 조절 UI의 기본 높이(44): 짧은 보조 제어용.
  static const double controlHeight = DpSpacing.s44;
  static const double compactControlHeight = DpSpacing.s44;
  // 폼 필드/설정 행의 최소 높이(48). 긴 텍스트 확대 시 더 커질 수 있음.
  static const double inputMinHeight = DpSpacing.s48;
}

class DpInsets {
  DpInsets._();

  static const EdgeInsets surfacePadding = RenderCalibrationInsets.all(
    DpSpacing.s16,
  );
  static const EdgeInsets controlPadding = RenderCalibrationInsets.symmetric(
    horizontal: DpSpacing.s12,
    vertical: DpSpacing.s2,
  );
  static const EdgeInsets underlineControlPadding =
      RenderCalibrationInsets.fromLTRB(
        DpSpacing.s8,
        DpSpacing.s2,
        DpSpacing.s8,
        DpSpacing.s8,
      );
  static const EdgeInsets dialogPadding = RenderCalibrationInsets.all(
    DpSpacing.s24,
  );
  static const EdgeInsets syncIndicatorPadding =
      RenderCalibrationInsets.symmetric(
        horizontal: DpSpacing.s10,
        vertical: DpSpacing.s6,
      );
}

class DpElevation {
  DpElevation._();

  // 그림자 규칙(이원화):
  // - 컴포넌트 레시피가 얹는 "떠 있는 표면"의 미묘한 그림자는
  //   `AppComponentShadow`(opacity 0.10 / blur 12 / offset zero)를 사용한다.
  // - 아래 `surfaceShadows`는 카드 등 "얹힌 표면(paperElevated)"이 공유하는
  //   앱 전역 그림자다. 두 그림자를 한 화면에서 섞어 중복 적용하지 않는다.
  static const List<BoxShadow> surfaceShadows = <BoxShadow>[
    BoxShadow(color: Color(0x120F172A), blurRadius: 24, offset: Offset(0, 10)),
  ];
}

/// Shared stroke widths calibrated independently from spacing and icon geometry.
abstract final class DpStroke {
  static const double thin = 1 * RenderCalibration.borderWidthScale;
  static const double thick = 2 * RenderCalibration.borderWidthScale;
  static const double heavy = 3 * RenderCalibration.borderWidthScale;
}
