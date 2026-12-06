// Flutter imports:
import 'package:flutter/widgets.dart';

class DpFontFamilies {
  DpFontFamilies._();

  static const String title = 'Pretendard-Bold';
  static const String pretendardThin = 'Pretendard-Thin';
  static const String pretendardExtraLight = 'Pretendard-ExtraLight';
  static const String pretendardLight = 'Pretendard-Light';
  static const String pretendardRegular = 'Pretendard-Regular';
  static const String pretendardMedium = 'Pretendard-Medium';
  static const String pretendardSemiBold = 'Pretendard-SemiBold';
  static const String pretendardBold = 'Pretendard-Bold';
  static const String pretendardExtraBold = 'Pretendard-ExtraBold';
  static const String pretendardBlack = 'Pretendard-Black';

  static String pretendardForWeight(FontWeight weight) {
    final value = weight.value;
    if (value <= 100) {
      return pretendardThin;
    }
    if (value <= 200) {
      return pretendardExtraLight;
    }
    if (value <= 300) {
      return pretendardLight;
    }
    if (value <= 400) {
      return pretendardRegular;
    }
    if (value <= 500) {
      return pretendardMedium;
    }
    if (value <= 600) {
      return pretendardSemiBold;
    }
    if (value <= 700) {
      return pretendardBold;
    }
    if (value <= 800) {
      return pretendardExtraBold;
    }
    return pretendardBlack;
  }
}

class DpTypographySizes {
  DpTypographySizes._();

  // 앱 타이포 크기는 11 / 12 / 14 / 16 / 20 다섯 밴드로 고정한다.
  // 아래 별칭은 이 다섯 값에만 매핑되며, 새로운 크기를 임의로 추가하지 않는다.
  // 크기별 *역할* (굵기·색은 아래 semantic/alias 및 위젯 역할로 지정):
  //  - micro  = 11 : 아주 짧은 보조 라벨·상태 메타데이터. 주요 설정 행 금지.
  //  - x3s    = 12 : 설명/캡션. 탭 가능한 설정 행의 주 레이블 금지.
  //  - x2s/xs = 14 : 기본 설정 라벨·우측 선택값·태그·메모·분할 선택.
  //  - sm/md  = 16 : 섹션 헤더·중요 입력(할 일 제목)·숫자·주요 액션.
  //  - lg/xl/title/display = 20 : 최상위 화면 제목.
  // 이름이 달라도 같은 밴드인 별칭이 많으므로 숫자보다 역할 토큰을 우선한다.
  static const double micro = 11;
  static const double x3s = 12;
  static const double x2s = 14;
  static const double xs = 14;
  static const double sm = 16;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 20;
  static const double title = 20;
  static const double displaySm = 20;
  static const double displayLg = 20;
}

class DpLineHeights {
  DpLineHeights._();

  // 텍스트 종류별 줄높이 역할: 선택 라벨은 dense, 일반 입력은 compact,
  // 화면 제목이나 긴 읽기 텍스트는 relaxed. 위젯의 고정 높이와 혼동하지 말 것.
  static const double tight = 1.3;
  static const double dense = 1.3;
  static const double compact = 1.4;
  static const double standard = 1.4;
  static const double relaxed = 1.6;
}

@immutable
class DpTypographyToken {
  const DpTypographyToken({
    required this.fontSize,
    required this.fontWeight,
    required this.lineHeightScale,
    this.letterSpacing,
    this.useMutedForeground = false,
    this.useDisplayFont = false,
  });

  final double fontSize;
  final FontWeight fontWeight;
  final double lineHeightScale;
  final double? letterSpacing;
  final bool useMutedForeground;
  final bool useDisplayFont;
}

abstract final class DpFigmaTypographyIds {
  static const String display06Bold = 'display_06_bold';
  static const String display06Regular = 'display_06_regular';
  static const String display06Light = 'display_06_light';
  static const String display05Bold = 'display_05_bold';
  static const String display05Regular = 'display_05_regular';
  static const String display05Light = 'display_05_light';
  static const String display04Bold = 'display_04_bold';
  static const String display04Regular = 'display_04_regular';
  static const String display04Light = 'display_04_light';
  static const String display03Bold = 'display_03_bold';
  static const String display03Regular = 'display_03_regular';
  static const String display03Light = 'display_03_light';
  static const String display02Bold = 'display_02_bold';
  static const String display02Regular = 'display_02_regular';
  static const String display02Light = 'display_02_light';
  static const String display01Bold = 'display_01_bold';
  static const String display01Regular = 'display_01_regular';
  static const String display01Light = 'display_01_light';

  static const String title07Bold = 'title_07_bold';
  static const String title07Regular = 'title_07_regular';
  static const String title07Light = 'title_07_light';
  static const String title06Bold = 'title_06_bold';
  static const String title06Regular = 'title_06_regular';
  static const String title06Light = 'title_06_light';
  static const String title05Bold = 'title_05_bold';
  static const String title05Regular = 'title_05_regular';
  static const String title05Light = 'title_05_light';
  static const String title04Bold = 'title_04_bold';
  static const String title04Regular = 'title_04_regular';
  static const String title04Light = 'title_04_light';
  static const String title03Bold = 'title_03_bold';
  static const String title03Regular = 'title_03_regular';
  static const String title03Light = 'title_03_light';
  static const String title02Bold = 'title_02_bold';
  static const String title02Regular = 'title_02_regular';
  static const String title02Light = 'title_02_light';
  static const String title01Bold = 'title_01_bold';
  static const String title01Regular = 'title_01_regular';
  static const String title01Light = 'title_01_light';

  static const String bodyXlBold = 'body_xl_bold';
  static const String bodyXlRegular = 'body_xl_regular';
  static const String bodyXlLight = 'body_xl_light';
  static const String bodyLgBold = 'body_lg_bold';
  static const String bodyLgRegular = 'body_lg_regular';
  static const String bodyLgLight = 'body_lg_light';
  static const String bodyMdBold = 'body_md_bold';
  static const String bodyMdRegular = 'body_md_regular';
  static const String bodyMdLight = 'body_md_light';
  static const String bodySmBold = 'body_sm_bold';
  static const String bodySmRegular = 'body_sm_regular';
  static const String bodySmLight = 'body_sm_light';
  static const String bodyXsBold = 'body_xs_bold';
  static const String bodyXsRegular = 'body_xs_regular';
  static const String bodyXsLight = 'body_xs_light';
  static const String body2xsBold = 'body_2xs_bold';
  static const String body2xsRegular = 'body_2xs_regular';
  static const String body2xsLight = 'body_2xs_light';

  static const String compactXlBold = 'compact_xl_bold';
  static const String compactXlRegular = 'compact_xl_regular';
  static const String compactXlLight = 'compact_xl_light';
  static const String compactLgBold = 'compact_lg_bold';
  static const String compactLgRegular = 'compact_lg_regular';
  static const String compactLgLight = 'compact_lg_light';
  static const String compactMdBold = 'compact_md_bold';
  static const String compactMdRegular = 'compact_md_regular';
  static const String compactMdLight = 'compact_md_light';
  static const String compactSmBold = 'compact_sm_bold';
  static const String compactSmRegular = 'compact_sm_regular';
  static const String compactSmLight = 'compact_sm_light';
  static const String compactXsBold = 'compact_xs_bold';
  static const String compactXsRegular = 'compact_xs_regular';
  static const String compactXsLight = 'compact_xs_light';
  static const String compact2xsBold = 'compact_2xs_bold';
  static const String compact2xsRegular = 'compact_2xs_regular';
  static const String compact2xsLight = 'compact_2xs_light';
}

abstract final class DpSemanticTypographyIds {
  // 제품 영역에서 의미가 유지되는 semantic 이름. 숫자 크기를 직접 나타내지 않음.
  // projectTitle: 페이지·문서 최상위 제목 (20/600/relaxed).
  static const String projectTitle = 'semantic.project.typography.title';
  // projectBody: 기본 콘텐츠·읽기 텍스트 (14/500/compact).
  static const String projectBody = 'semantic.project.typography.body';
  // projectCaption: 보조 안내·메타 설명 (12/500/보조색).
  static const String projectCaption = 'semantic.project.typography.caption';
  // projectLabel: 최소 크기의 짧은 보조 레이블 (11/600/보조색).
  static const String projectLabel = 'semantic.project.typography.label';
}

abstract final class DpTypographyAliasIds {
  static const String displayLg = 'app.typography.display_lg';
  static const String headingLg = 'app.typography.heading_lg';
  static const String headingMd = 'app.typography.heading_md';
  static const String headingSm = 'app.typography.heading_sm';
  static const String title = 'app.typography.title';
  static const String body = 'app.typography.body';
  static const String bodyRegular = 'app.typography.body_regular';
  static const String bodyEmphasis = 'app.typography.body_emphasis';
  static const String bodySm = 'app.typography.body_sm';
  static const String bodySmEmphasis = 'app.typography.body_sm_emphasis';
  static const String caption = 'app.typography.caption';
  static const String captionXsRegular = 'app.typography.caption_xs_regular';
  static const String captionEmphasis = 'app.typography.caption_emphasis';
  static const String caption2xsRegular = 'app.typography.caption_2xs_regular';
  static const String caption2xsEmphasis =
      'app.typography.caption_2xs_emphasis';
  static const String label = 'app.typography.label';
}

class DpTypographyTokenCatalog {
  DpTypographyTokenCatalog._();

  static const Map<String, DpTypographyToken> figma =
      <String, DpTypographyToken>{
        DpFigmaTypographyIds.display06Bold: DpTypographyToken(
          fontSize: 38,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display06Regular: DpTypographyToken(
          fontSize: 38,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display06Light: DpTypographyToken(
          fontSize: 38,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display05Bold: DpTypographyToken(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display05Regular: DpTypographyToken(
          fontSize: 30,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display05Light: DpTypographyToken(
          fontSize: 30,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display04Bold: DpTypographyToken(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display04Regular: DpTypographyToken(
          fontSize: 26,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display04Light: DpTypographyToken(
          fontSize: 26,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display03Bold: DpTypographyToken(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display03Regular: DpTypographyToken(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display03Light: DpTypographyToken(
          fontSize: 24,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display02Bold: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display02Regular: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display02Light: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display01Bold: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display01Regular: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.display01Light: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
          useDisplayFont: true,
        ),
        DpFigmaTypographyIds.title07Bold: DpTypographyToken(
          fontSize: 38,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title07Regular: DpTypographyToken(
          fontSize: 38,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title07Light: DpTypographyToken(
          fontSize: 38,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title06Bold: DpTypographyToken(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title06Regular: DpTypographyToken(
          fontSize: 30,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title06Light: DpTypographyToken(
          fontSize: 30,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title05Bold: DpTypographyToken(
          fontSize: DpTypographySizes.displaySm,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title05Regular: DpTypographyToken(
          fontSize: DpTypographySizes.displaySm,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title05Light: DpTypographyToken(
          fontSize: DpTypographySizes.displaySm,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title04Bold: DpTypographyToken(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title04Regular: DpTypographyToken(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title04Light: DpTypographyToken(
          fontSize: 24,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title03Bold: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title03Regular: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title03Light: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title02Bold: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title02Regular: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title02Light: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title01Bold: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title01Regular: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.title01Light: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.bodyXlBold: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyXlRegular: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyXlLight: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyLgBold: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyLgRegular: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyLgLight: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyMdBold: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyMdRegular: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodyMdLight: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpFigmaTypographyIds.bodySmBold: DpTypographyToken(
          fontSize: DpTypographySizes.sm,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.bodySmRegular: DpTypographyToken(
          fontSize: DpTypographySizes.sm,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.bodySmLight: DpTypographyToken(
          fontSize: DpTypographySizes.sm,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.bodyXsBold: DpTypographyToken(
          fontSize: DpTypographySizes.xs,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.standard,
        ),
        DpFigmaTypographyIds.bodyXsRegular: DpTypographyToken(
          fontSize: DpTypographySizes.xs,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.standard,
        ),
        DpFigmaTypographyIds.bodyXsLight: DpTypographyToken(
          fontSize: DpTypographySizes.xs,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.standard,
        ),
        DpFigmaTypographyIds.body2xsBold: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.standard,
        ),
        DpFigmaTypographyIds.body2xsRegular: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.standard,
        ),
        DpFigmaTypographyIds.body2xsLight: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.standard,
        ),
        DpFigmaTypographyIds.compactXlBold: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactXlRegular: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactXlLight: DpTypographyToken(
          fontSize: DpTypographySizes.xl,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactLgBold: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactLgRegular: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactLgLight: DpTypographyToken(
          fontSize: DpTypographySizes.lg,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactMdBold: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactMdRegular: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactMdLight: DpTypographyToken(
          fontSize: DpTypographySizes.md,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactSmBold: DpTypographyToken(
          fontSize: DpTypographySizes.sm,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactSmRegular: DpTypographyToken(
          fontSize: DpTypographySizes.sm,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactSmLight: DpTypographyToken(
          fontSize: DpTypographySizes.sm,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpFigmaTypographyIds.compactXsBold: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.dense,
        ),
        DpFigmaTypographyIds.compactXsRegular: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.dense,
        ),
        DpFigmaTypographyIds.compactXsLight: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.dense,
        ),
        DpFigmaTypographyIds.compact2xsBold: DpTypographyToken(
          fontSize: DpTypographySizes.micro,
          fontWeight: FontWeight.w700,
          lineHeightScale: DpLineHeights.dense,
        ),
        DpFigmaTypographyIds.compact2xsRegular: DpTypographyToken(
          fontSize: DpTypographySizes.micro,
          fontWeight: FontWeight.w400,
          lineHeightScale: DpLineHeights.dense,
        ),
        DpFigmaTypographyIds.compact2xsLight: DpTypographyToken(
          fontSize: DpTypographySizes.micro,
          fontWeight: FontWeight.w300,
          lineHeightScale: DpLineHeights.dense,
        ),
      };

  static const Map<String, DpTypographyToken> semantic =
      <String, DpTypographyToken>{
        DpSemanticTypographyIds.projectTitle: DpTypographyToken(
          fontSize: DpTypographySizes.title,
          fontWeight: FontWeight.w600,
          lineHeightScale: DpLineHeights.relaxed,
        ),
        DpSemanticTypographyIds.projectBody: DpTypographyToken(
          fontSize: DpTypographySizes.xs,
          fontWeight: FontWeight.w500,
          lineHeightScale: DpLineHeights.compact,
        ),
        DpSemanticTypographyIds.projectCaption: DpTypographyToken(
          fontSize: DpTypographySizes.x3s,
          fontWeight: FontWeight.w500,
          lineHeightScale: DpLineHeights.dense,
          useMutedForeground: true,
        ),
        DpSemanticTypographyIds.projectLabel: DpTypographyToken(
          fontSize: DpTypographySizes.micro,
          fontWeight: FontWeight.w600,
          lineHeightScale: DpLineHeights.dense,
          letterSpacing: 0.2,
          useMutedForeground: true,
        ),
      };

  static DpTypographyToken token(String tokenId) =>
      semantic[tokenId] ?? figma[tokenId]!;
}

class DpTypographyAliasMap {
  DpTypographyAliasMap._();

  // 앱에서 호출하는 '역할 이름' → Figma/semantic 토큰 매핑.
  // 같은 크기의 역할도 굵기/줄높이/색상 목적이 다르므로 임의로 통폐합하지 않는다.
  static const Map<String, String> app = <String, String>{
    // 화면 상위 제목·대표 강조: 20/700. 페이지별 상세 제목은 title(20/600).
    DpTypographyAliasIds.displayLg: DpFigmaTypographyIds.bodyXlBold,
    DpTypographyAliasIds.headingLg: DpFigmaTypographyIds.bodyXlBold,
    // 보조 헤딩: 16/700. 섹션/위젯 상황에 맞춰 fontWeight를 조절.
    DpTypographyAliasIds.headingMd: DpFigmaTypographyIds.bodySmBold,
    DpTypographyAliasIds.headingSm: DpFigmaTypographyIds.bodySmBold,
    // 최상위 문서/페이지 제목: 20/600, 여유 있는 1.6 줄높이.
    DpTypographyAliasIds.title: DpSemanticTypographyIds.projectTitle,
    // 본문 읽기용: 14/500. form 레이블의 regular(400)와 구별.
    DpTypographyAliasIds.body: DpSemanticTypographyIds.projectBody,
    // 기본 설정 라벨: 14/400, 최소 48dp 행과 조합.
    DpTypographyAliasIds.bodyRegular: DpFigmaTypographyIds.bodyXsRegular,
    // 섹션 헤더·중요 입력·숫자: 16/700. 화면에서는 필요시 600으로 조절.
    DpTypographyAliasIds.bodyEmphasis: DpFigmaTypographyIds.bodySmBold,
    // 작은 본문/간결한 보조 문구: 12/400 (이름 'Sm'이 14를 뜻하지 않음).
    DpTypographyAliasIds.bodySm: DpFigmaTypographyIds.compactXsRegular,
    // 작은 강조 텍스트·태그/선택 상태: 14/700.
    DpTypographyAliasIds.bodySmEmphasis: DpFigmaTypographyIds.bodyXsBold,
    // 보조 메타/읽기 전용 캡션: 12/500, 자동 보조색.
    DpTypographyAliasIds.caption: DpSemanticTypographyIds.projectCaption,
    // 일반 12/400 캡션: 정보는 읽되 주 조작에는 사용하지 않음.
    DpTypographyAliasIds.captionXsRegular:
        DpFigmaTypographyIds.compactXsRegular,
    // 강조 12/700 캡션: 작은 섹션 배지·상태 강조.
    DpTypographyAliasIds.captionEmphasis: DpFigmaTypographyIds.compactXsBold,
    // 최저 단계 11/400 메타: 설명용, 조작 라벨·날짜/시간 값에는 비권장.
    DpTypographyAliasIds.caption2xsRegular:
        DpFigmaTypographyIds.compact2xsRegular,
    // 강조 11/700 메타: 아주 제한된 공간의 보조 지표.
    DpTypographyAliasIds.caption2xsEmphasis:
        DpFigmaTypographyIds.compact2xsBold,
    // 공통 최소 라벨 역할: 11/600 (semantic, 보조색).
    DpTypographyAliasIds.label: DpSemanticTypographyIds.projectLabel,
  };
}

class DpTypographyResolver {
  DpTypographyResolver._();

  static DpTypographyToken app(String aliasId) =>
      DpTypographyTokenCatalog.token(DpTypographyAliasMap.app[aliasId]!);
}

class DpTypographyTokens {
  DpTypographyTokens._();

  static DpTypographyToken get displayLg =>
      DpTypographyResolver.app(DpTypographyAliasIds.displayLg);
  static DpTypographyToken get headingLg =>
      DpTypographyResolver.app(DpTypographyAliasIds.headingLg);
  static DpTypographyToken get headingMd =>
      DpTypographyResolver.app(DpTypographyAliasIds.headingMd);
  static DpTypographyToken get headingSm =>
      DpTypographyResolver.app(DpTypographyAliasIds.headingSm);
  static DpTypographyToken get title =>
      DpTypographyResolver.app(DpTypographyAliasIds.title);
  static DpTypographyToken get body =>
      DpTypographyResolver.app(DpTypographyAliasIds.body);
  static DpTypographyToken get bodyRegular =>
      DpTypographyResolver.app(DpTypographyAliasIds.bodyRegular);
  static DpTypographyToken get bodyEmphasis =>
      DpTypographyResolver.app(DpTypographyAliasIds.bodyEmphasis);
  static DpTypographyToken get bodySm =>
      DpTypographyResolver.app(DpTypographyAliasIds.bodySm);
  static DpTypographyToken get bodySmEmphasis =>
      DpTypographyResolver.app(DpTypographyAliasIds.bodySmEmphasis);
  static DpTypographyToken get caption =>
      DpTypographyResolver.app(DpTypographyAliasIds.caption);
  static DpTypographyToken get captionXsRegular =>
      DpTypographyResolver.app(DpTypographyAliasIds.captionXsRegular);
  static DpTypographyToken get captionEmphasis =>
      DpTypographyResolver.app(DpTypographyAliasIds.captionEmphasis);
  static DpTypographyToken get caption2xsRegular =>
      DpTypographyResolver.app(DpTypographyAliasIds.caption2xsRegular);
  static DpTypographyToken get caption2xsEmphasis =>
      DpTypographyResolver.app(DpTypographyAliasIds.caption2xsEmphasis);
  static DpTypographyToken get label =>
      DpTypographyResolver.app(DpTypographyAliasIds.label);
}
