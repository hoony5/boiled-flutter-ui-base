// Flutter imports:
import 'package:flutter/widgets.dart';

@immutable
class DpColorScale {
  const DpColorScale({
    required this.c50,
    required this.c100,
    required this.c200,
    required this.c300,
    required this.c400,
    required this.c500,
    required this.c600,
    required this.c700,
    required this.c800,
    required this.c900,
  });

  final Color c50;
  final Color c100;
  final Color c200;
  final Color c300;
  final Color c400;
  final Color c500;
  final Color c600;
  final Color c700;
  final Color c800;
  final Color c900;
}

class DpGrayColors {
  const DpGrayColors({
    required this.g100,
    required this.g100Soft,
    required this.g200,
    required this.g300,
    required this.g300Disabled,
    required this.g400,
    required this.g500,
    required this.g600,
    required this.g700,
    required this.g750,
    required this.g800,
    required this.g900,
  });

  final Color g100;
  final Color g100Soft;
  final Color g200;
  final Color g300;
  final Color g300Disabled;
  final Color g400;
  final Color g500;
  final Color g600;
  final Color g700;
  final Color g750;
  final Color g800;
  final Color g900;
}

abstract final class DpFigmaColorIds {
  static const String primary50 = 'primary_50';
  static const String primary100 = 'primary_100';
  static const String primary200 = 'primary_200';
  static const String primary300 = 'primary_300';
  static const String primary400 = 'primary_400';
  static const String primary500 = 'primary_500';
  static const String primary600 = 'primary_600';
  static const String primary700 = 'primary_700';
  static const String primary800 = 'primary_800';
  static const String primary900 = 'primary_900';

  static const String secondary50 = 'secondary_50';
  static const String secondary100 = 'secondary_100';
  static const String secondary200 = 'secondary_200';
  static const String secondary300 = 'secondary_300';
  static const String secondary400 = 'secondary_400';
  static const String secondary500 = 'secondary_500';
  static const String secondary600 = 'secondary_600';
  static const String secondary700 = 'secondary_700';
  static const String secondary800 = 'secondary_800';
  static const String secondary900 = 'secondary_900';

  static const String gray100Background = 'gray_100_background';
  static const String gray1001FillLine = 'gray_100_1_fill_line';
  static const String gray200FillLine = 'gray_200_fill_line';
  static const String gray300Disable = 'gray_300_disable';
  static const String gray400Placeholder = 'gray_400_placeholder';
  static const String gray500FillLine = 'gray_500_fill_line';
  static const String gray600Body = 'gray_600_body';
  static const String gray700Body = 'gray_700_body';
  static const String gray750Body = 'gray_750_body';
  static const String gray800Body = 'gray_800_body';
  static const String gray900Title = 'gray_900_title';

  static const String info50 = 'info_50';
  static const String info100 = 'info_100';
  static const String info200 = 'info_200';
  static const String info300 = 'info_300';
  static const String info400 = 'info_400';
  static const String info500 = 'info_500';
  static const String info600 = 'info_600';
  static const String info700 = 'info_700';
  static const String info800 = 'info_800';
  static const String info900 = 'info_900';

  static const String success50 = 'success_50';
  static const String success100 = 'success_100';
  static const String success200 = 'success_200';
  static const String success300 = 'success_300';
  static const String success400 = 'success_400';
  static const String success500 = 'success_500';
  static const String success600 = 'success_600';
  static const String success700 = 'success_700';
  static const String success800 = 'success_800';
  static const String success900 = 'success_900';

  static const String warning50 = 'warning_50';
  static const String warning100 = 'warning_100';
  static const String warning200 = 'warning_200';
  static const String warning300 = 'warning_300';
  static const String warning400 = 'warning_400';
  static const String warning500 = 'warning_500';
  static const String warning600 = 'warning_600';
  static const String warning700 = 'warning_700';
  static const String warning800 = 'warning_800';
  static const String warning900 = 'warning_900';
  static const String reviewStar = 'review_star';

  static const String error50 = 'error_50';
  static const String error100 = 'error_100';
  static const String error200 = 'error_200';
  static const String error300 = 'error_300';
  static const String error400 = 'error_400';
  static const String error500 = 'error_500';
  static const String error600 = 'error_600';
  static const String error700 = 'error_700';
  static const String error800 = 'error_800';
  static const String error900 = 'error_900';
}

abstract final class DpSemanticColorIds {
  static const String shadPrimary = 'semantic.shad.primary';
  static const String shadPrimaryForeground =
      'semantic.shad.primary_foreground';
  static const String shadSecondary = 'semantic.shad.secondary';
  static const String shadSecondaryForeground =
      'semantic.shad.secondary_foreground';
  static const String shadAccent = 'semantic.shad.accent';
  static const String shadAccentForeground = 'semantic.shad.accent_foreground';
  static const String shadRing = 'semantic.shad.ring';
  static const String shadSelection = 'semantic.shad.selection';

  static const String projectInfo = 'semantic.project.info';
  static const String projectSuccess = 'semantic.project.success';
  static const String projectWarning = 'semantic.project.warning';
  static const String projectSurfaceAccent = 'semantic.project.surface_accent';
  static const String projectSurfaceSunken = 'semantic.project.surface_sunken';
  static const String projectCbtHeaderTagBg =
      'semantic.project.cbt_header_tag_bg';
  static const String projectCbtHeaderAccent =
      'semantic.project.cbt_header_accent';
  static const String kakaoBg = 'semantic.project.kakao_bg';
  static const String kakaoText = 'semantic.project.kakao_text';
  static const String modalBarrier = 'semantic.project.modal_barrier';
  static const String cardBadge = 'semantic.project.card_badge';
  static const String coinFallbackBg = 'semantic.project.coin_fallback_bg';

  static const String darkPrimary = 'semantic.dark.primary';
  static const String darkPrimaryForeground =
      'semantic.dark.primary_foreground';
  static const String darkSecondary = 'semantic.dark.secondary';
  static const String darkSecondaryForeground =
      'semantic.dark.secondary_foreground';
  static const String darkAccent = 'semantic.dark.accent';
  static const String darkAccentForeground = 'semantic.dark.accent_foreground';
  static const String darkRing = 'semantic.dark.ring';
  static const String darkSelection = 'semantic.dark.selection';

  static const String darkGray100 = 'semantic.dark.gray_100';
  static const String darkGray100Soft = 'semantic.dark.gray_100_soft';
  static const String darkGray200 = 'semantic.dark.gray_200';
  static const String darkGray300 = 'semantic.dark.gray_300';
  static const String darkGray300Disabled = 'semantic.dark.gray_300_disabled';
  static const String darkGray400 = 'semantic.dark.gray_400';
  static const String darkGray500 = 'semantic.dark.gray_500';
  static const String darkGray600 = 'semantic.dark.gray_600';
  static const String darkGray700 = 'semantic.dark.gray_700';
  static const String darkGray750 = 'semantic.dark.gray_750';
  static const String darkGray800 = 'semantic.dark.gray_800';
  static const String darkGray900 = 'semantic.dark.gray_900';
  static const String darkInfo = 'semantic.dark.info';
  static const String darkSuccess = 'semantic.dark.success';
  static const String darkWarning = 'semantic.dark.warning';
  static const String darkSurfaceAccent = 'semantic.dark.surface_accent';
  static const String darkSurfaceSunken = 'semantic.dark.surface_sunken';
  static const String darkMint50 = 'semantic.dark.mint_50';
  static const String darkMint100 = 'semantic.dark.mint_100';
}

abstract final class DpShadAliasIds {
  static const String primary = 'shad.primary';
  static const String primaryForeground = 'shad.primaryForeground';
  static const String secondary = 'shad.secondary';
  static const String secondaryForeground = 'shad.secondaryForeground';
  static const String accent = 'shad.accent';
  static const String accentForeground = 'shad.accentForeground';
  static const String ring = 'shad.ring';
  static const String selection = 'shad.selection';
  static const String appInfo = 'app.info';
  static const String appSuccess = 'app.success';
  static const String appWarning = 'app.warning';
  static const String appSurfaceAccent = 'app.surfaceAccent';
  static const String appSurfaceSunken = 'app.surfaceSunken';
  static const String appCbtHeaderTagBg = 'app.cbtHeaderTagBg';
  static const String appCbtHeaderAccent = 'app.cbtHeaderAccent';
  static const String appWhite = 'app.white';
  static const String appBlack = 'app.black';
  static const String appGray100 = 'app.gray100';
  static const String appGray100Soft = 'app.gray100Soft';
  static const String appGray200 = 'app.gray200';
  static const String appGray300 = 'app.gray300';
  static const String appGray400 = 'app.gray400';
  static const String appGray500 = 'app.gray500';
  static const String appGray600 = 'app.gray600';
  static const String appGray700 = 'app.gray700';
  static const String appGray750 = 'app.gray750';
  static const String appGray800 = 'app.gray800';
  static const String appGray900 = 'app.gray900';
  static const String appMint50 = 'app.mint50';
  static const String appPrimary100 = 'app.primary100';
  static const String appPrimary200 = 'app.primary200';
  static const String appPrimary400 = 'app.primary400';
  static const String appPrimary500 = 'app.primary500';
  static const String appError500 = 'app.error500';
  static const String appProjectCbtHeaderAccent = 'app.projectCbtHeaderAccent';
  static const String appKakaoBg = 'app.kakaoBg';
  static const String appKakaoText = 'app.kakaoText';
  static const String appModalBarrier = 'app.modalBarrier';
  static const String appCardBadge = 'app.cardBadge';
  static const String appMediaScrim = 'app.mediaScrim';
  static const String appCoinFallbackBg = 'app.coinFallbackBg';
}

class DpColorTokenCatalog {
  DpColorTokenCatalog._();

  static const Map<String, Color> light = <String, Color>{
    DpFigmaColorIds.primary50: Color(0xFFE7F5F1),
    DpFigmaColorIds.primary100: Color(0xFFCEEBE3),
    DpFigmaColorIds.primary200: Color(0xFF9DD8C6),
    DpFigmaColorIds.primary300: Color(0xFF6CC4AA),
    DpFigmaColorIds.primary400: Color(0xFF2FAC86),
    DpFigmaColorIds.primary500: Color(0xFF0A9D71),
    DpFigmaColorIds.primary600: Color(0xFF008C62),
    DpFigmaColorIds.primary700: Color(0xFF00815A),
    DpFigmaColorIds.primary800: Color(0xFF006E4D),
    DpFigmaColorIds.primary900: Color(0xFF005E41),
    DpFigmaColorIds.secondary50: Color(0xFFEFF9FE),
    DpFigmaColorIds.secondary100: Color(0xFFDFF3FE),
    DpFigmaColorIds.secondary200: Color(0xFFC0E7FC),
    DpFigmaColorIds.secondary300: Color(0xFFA0DAFB),
    DpFigmaColorIds.secondary400: Color(0xFF79CBF9),
    DpFigmaColorIds.secondary500: Color(0xFF61C2F8),
    DpFigmaColorIds.secondary600: Color(0xFF49B8F5),
    DpFigmaColorIds.secondary700: Color(0xFF2AACF4),
    DpFigmaColorIds.secondary800: Color(0xFF13A1F0),
    DpFigmaColorIds.secondary900: Color(0xFF0099EE),
    DpFigmaColorIds.gray100Background: Color(0xFFF4F6FA),
    DpFigmaColorIds.gray1001FillLine: Color(0xFFECF0F6),
    DpFigmaColorIds.gray200FillLine: Color(0xFFE2E6EC),
    DpFigmaColorIds.gray300Disable: Color(0xFFD2D6DC),
    DpFigmaColorIds.gray400Placeholder: Color(0xFFC4C8CE),
    DpFigmaColorIds.gray500FillLine: Color(0xFFB4B8BE),
    DpFigmaColorIds.gray600Body: Color(0xFFA2A6AC),
    DpFigmaColorIds.gray700Body: Color(0xFF82868C),
    DpFigmaColorIds.gray750Body: Color(0xFF62666C),
    DpFigmaColorIds.gray800Body: Color(0xFF4C5258),
    DpFigmaColorIds.gray900Title: Color(0xFF10141A),
    DpFigmaColorIds.info50: Color(0xFFEAF4FE),
    DpFigmaColorIds.info100: Color(0xFFD5E9FE),
    DpFigmaColorIds.info200: Color(0xFFACD3FD),
    DpFigmaColorIds.info300: Color(0xFF82BDFC),
    DpFigmaColorIds.info400: Color(0xFF4EA2FB),
    DpFigmaColorIds.info500: Color(0xFF2F91FA),
    DpFigmaColorIds.info600: Color(0xFF0677F0),
    DpFigmaColorIds.info700: Color(0xFF0067D5),
    DpFigmaColorIds.info800: Color(0xFF0056B2),
    DpFigmaColorIds.info900: Color(0xFF003E81),
    DpFigmaColorIds.success50: Color(0xFFECF7F2),
    DpFigmaColorIds.success100: Color(0xFFDAEFE6),
    DpFigmaColorIds.success200: Color(0xFFB5DFCD),
    DpFigmaColorIds.success300: Color(0xFF90CFB5),
    DpFigmaColorIds.success400: Color(0xFF62BB96),
    DpFigmaColorIds.success500: Color(0xFF46AF83),
    DpFigmaColorIds.success600: Color(0xFF3A9A72),
    DpFigmaColorIds.success700: Color(0xFF2F8460),
    DpFigmaColorIds.success800: Color(0xFF267252),
    DpFigmaColorIds.success900: Color(0xFF1A5B40),
    DpFigmaColorIds.warning50: Color(0xFFFFF3E9),
    DpFigmaColorIds.warning100: Color(0xFFFFE8D4),
    DpFigmaColorIds.warning200: Color(0xFFFFD1A9),
    DpFigmaColorIds.warning300: Color(0xFFFFBB7F),
    DpFigmaColorIds.warning400: Color(0xFFFF9E49),
    DpFigmaColorIds.warning500: Color(0xFFFF8D29),
    DpFigmaColorIds.warning600: Color(0xFFF27406),
    DpFigmaColorIds.warning700: Color(0xFFDC6200),
    DpFigmaColorIds.warning800: Color(0xFFC55200),
    DpFigmaColorIds.warning900: Color(0xFFAB4500),
    DpFigmaColorIds.reviewStar: Color(0xFFFFBF3C),
    DpFigmaColorIds.error50: Color(0xFFFCEDED),
    DpFigmaColorIds.error100: Color(0xFFFADCDC),
    DpFigmaColorIds.error200: Color(0xFFF5BABA),
    DpFigmaColorIds.error300: Color(0xFFF09797),
    DpFigmaColorIds.error400: Color(0xFFE96B6B),
    DpFigmaColorIds.error500: Color(0xFFE55151),
    DpFigmaColorIds.error600: Color(0xFFD83B3B),
    DpFigmaColorIds.error700: Color(0xFFC72828),
    DpFigmaColorIds.error800: Color(0xFFB21414),
    DpFigmaColorIds.error900: Color(0xFF970101),
    DpSemanticColorIds.shadPrimary: Color(0xFF0A9D71),
    DpSemanticColorIds.shadPrimaryForeground: Color(0xFFFFFFFF),
    DpSemanticColorIds.shadSecondary: Color(0xFFDFF3FE),
    DpSemanticColorIds.shadSecondaryForeground: Color(0xFF10141A),
    DpSemanticColorIds.shadAccent: Color(0xFFCEEBE3),
    DpSemanticColorIds.shadAccentForeground: Color(0xFF10141A),
    DpSemanticColorIds.shadRing: Color(0xFF2AACF4),
    DpSemanticColorIds.shadSelection: Color(0x332AACF4),
    DpSemanticColorIds.projectInfo: Color(0xFF1D7CC8),
    DpSemanticColorIds.projectSuccess: Color(0xFF1E8E5A),
    DpSemanticColorIds.projectWarning: Color(0xFFB56A00),
    DpSemanticColorIds.projectSurfaceAccent: Color(0xFFF3F9FD),
    DpSemanticColorIds.projectSurfaceSunken: Color(0xFFE9EEF5),
    DpSemanticColorIds.projectCbtHeaderTagBg: Color(0xFFE9FFF5),
    DpSemanticColorIds.projectCbtHeaderAccent: Color(0xFF297653),
    DpSemanticColorIds.kakaoBg: Color(0xFFFEE500),
    DpSemanticColorIds.kakaoText: Color(0xFF371C1D),
    DpSemanticColorIds.modalBarrier: Color(0x99000000),
    DpSemanticColorIds.cardBadge: Color(0x66000000),
    DpSemanticColorIds.coinFallbackBg: Color(0xFFFFD64A),
  };

  static const Map<String, Color> dark = <String, Color>{
    DpSemanticColorIds.darkPrimary: Color(0xFF6AB7FF),
    DpSemanticColorIds.darkPrimaryForeground: Color(0xFF06233D),
    DpSemanticColorIds.darkSecondary: Color(0xFF16324E),
    DpSemanticColorIds.darkSecondaryForeground: Color(0xFFD7E8FA),
    DpSemanticColorIds.darkAccent: Color(0xFF0E3D52),
    DpSemanticColorIds.darkAccentForeground: Color(0xFFD8F2FF),
    DpSemanticColorIds.darkRing: Color(0xFF7BC1FF),
    DpSemanticColorIds.darkSelection: Color(0x3D7BC1FF),
    DpSemanticColorIds.darkGray100: Color(0xFF14202E),
    DpSemanticColorIds.darkGray100Soft: Color(0xFF18253A),
    DpSemanticColorIds.darkGray200: Color(0xFF1E2D3F),
    DpSemanticColorIds.darkGray300: Color(0xFF2C3B4E),
    DpSemanticColorIds.darkGray300Disabled: Color(0xFFD2D6DC),
    DpSemanticColorIds.darkGray400: Color(0xFF3A4A60),
    DpSemanticColorIds.darkGray500: Color(0xFFB4B8BE),
    DpSemanticColorIds.darkGray600: Color(0xFF8A9099),
    DpSemanticColorIds.darkGray700: Color(0xFF9AA0A7),
    DpSemanticColorIds.darkGray750: Color(0xFF62666C),
    DpSemanticColorIds.darkGray800: Color(0xFF4C5258),
    DpSemanticColorIds.darkGray900: Color(0xFFEDF1F7),
    DpSemanticColorIds.darkInfo: Color(0xFF70C2FF),
    DpSemanticColorIds.darkSuccess: Color(0xFF57D89A),
    DpSemanticColorIds.darkWarning: Color(0xFFFFC266),
    DpSemanticColorIds.darkSurfaceAccent: Color(0xFF0C2233),
    DpSemanticColorIds.darkSurfaceSunken: Color(0xFF101A27),
    DpSemanticColorIds.darkMint50: Color(0xFF132A24),
    DpSemanticColorIds.darkMint100: Color(0xFF1B3D34),
  };

  static Color lightToken(String tokenId) => light[tokenId]!;

  static Color darkToken(String tokenId) => dark[tokenId] ?? light[tokenId]!;
}

class DpShadAliasMap {
  DpShadAliasMap._();

  static const Map<String, String> light = <String, String>{
    DpShadAliasIds.primary: DpFigmaColorIds.primary500,
    DpShadAliasIds.primaryForeground: DpSemanticColorIds.shadPrimaryForeground,
    DpShadAliasIds.secondary: DpFigmaColorIds.secondary100,
    DpShadAliasIds.secondaryForeground:
        DpSemanticColorIds.shadSecondaryForeground,
    DpShadAliasIds.accent: DpFigmaColorIds.primary100,
    DpShadAliasIds.accentForeground: DpSemanticColorIds.shadAccentForeground,
    DpShadAliasIds.ring: DpFigmaColorIds.secondary700,
    DpShadAliasIds.selection: DpSemanticColorIds.shadSelection,
    DpShadAliasIds.appInfo: DpSemanticColorIds.projectInfo,
    DpShadAliasIds.appSuccess: DpSemanticColorIds.projectSuccess,
    DpShadAliasIds.appWarning: DpSemanticColorIds.projectWarning,
    DpShadAliasIds.appSurfaceAccent: DpSemanticColorIds.projectSurfaceAccent,
    DpShadAliasIds.appSurfaceSunken: DpSemanticColorIds.projectSurfaceSunken,
    DpShadAliasIds.appCbtHeaderTagBg: DpSemanticColorIds.projectCbtHeaderTagBg,
    DpShadAliasIds.appCbtHeaderAccent:
        DpSemanticColorIds.projectCbtHeaderAccent,
    DpShadAliasIds.appGray100: DpFigmaColorIds.gray100Background,
    DpShadAliasIds.appGray100Soft: DpFigmaColorIds.gray1001FillLine,
    DpShadAliasIds.appGray200: DpFigmaColorIds.gray200FillLine,
    DpShadAliasIds.appGray300: DpFigmaColorIds.gray300Disable,
    DpShadAliasIds.appGray400: DpFigmaColorIds.gray400Placeholder,
    DpShadAliasIds.appGray500: DpFigmaColorIds.gray500FillLine,
    DpShadAliasIds.appGray600: DpFigmaColorIds.gray600Body,
    DpShadAliasIds.appGray700: DpFigmaColorIds.gray700Body,
    DpShadAliasIds.appGray750: DpFigmaColorIds.gray750Body,
    DpShadAliasIds.appGray800: DpFigmaColorIds.gray800Body,
    DpShadAliasIds.appGray900: DpFigmaColorIds.gray900Title,
    DpShadAliasIds.appMint50: DpFigmaColorIds.primary50,
    DpShadAliasIds.appPrimary100: DpFigmaColorIds.primary100,
    DpShadAliasIds.appPrimary200: DpFigmaColorIds.primary200,
    DpShadAliasIds.appPrimary400: DpFigmaColorIds.primary400,
    DpShadAliasIds.appPrimary500: DpFigmaColorIds.primary500,
    DpShadAliasIds.appKakaoBg: DpSemanticColorIds.kakaoBg,
    DpShadAliasIds.appKakaoText: DpSemanticColorIds.kakaoText,
    DpShadAliasIds.appModalBarrier: DpSemanticColorIds.modalBarrier,
    DpShadAliasIds.appCardBadge: DpSemanticColorIds.cardBadge,
    DpShadAliasIds.appCoinFallbackBg: DpSemanticColorIds.coinFallbackBg,
  };

  static const Map<String, String> dark = <String, String>{
    DpShadAliasIds.primary: DpSemanticColorIds.darkPrimary,
    DpShadAliasIds.primaryForeground: DpSemanticColorIds.darkPrimaryForeground,
    DpShadAliasIds.secondary: DpSemanticColorIds.darkSecondary,
    DpShadAliasIds.secondaryForeground:
        DpSemanticColorIds.darkSecondaryForeground,
    DpShadAliasIds.accent: DpSemanticColorIds.darkAccent,
    DpShadAliasIds.accentForeground: DpSemanticColorIds.darkAccentForeground,
    DpShadAliasIds.ring: DpSemanticColorIds.darkRing,
    DpShadAliasIds.selection: DpSemanticColorIds.darkSelection,
    DpShadAliasIds.appInfo: DpSemanticColorIds.darkInfo,
    DpShadAliasIds.appSuccess: DpSemanticColorIds.darkSuccess,
    DpShadAliasIds.appWarning: DpSemanticColorIds.darkWarning,
    DpShadAliasIds.appSurfaceAccent: DpSemanticColorIds.darkSurfaceAccent,
    DpShadAliasIds.appSurfaceSunken: DpSemanticColorIds.darkSurfaceSunken,
    DpShadAliasIds.appCbtHeaderTagBg: DpSemanticColorIds.projectCbtHeaderTagBg,
    DpShadAliasIds.appCbtHeaderAccent:
        DpSemanticColorIds.projectCbtHeaderAccent,
    DpShadAliasIds.appGray100: DpSemanticColorIds.darkGray100,
    DpShadAliasIds.appGray100Soft: DpSemanticColorIds.darkGray100Soft,
    DpShadAliasIds.appGray200: DpSemanticColorIds.darkGray200,
    DpShadAliasIds.appGray300: DpSemanticColorIds.darkGray300,
    DpShadAliasIds.appGray400: DpSemanticColorIds.darkGray400,
    DpShadAliasIds.appGray500: DpSemanticColorIds.darkGray500,
    DpShadAliasIds.appGray600: DpSemanticColorIds.darkGray600,
    DpShadAliasIds.appGray700: DpSemanticColorIds.darkGray700,
    DpShadAliasIds.appGray750: DpSemanticColorIds.darkGray750,
    DpShadAliasIds.appGray800: DpSemanticColorIds.darkGray800,
    DpShadAliasIds.appGray900: DpSemanticColorIds.darkGray900,
    DpShadAliasIds.appMint50: DpFigmaColorIds.primary50,
    DpShadAliasIds.appPrimary100: DpFigmaColorIds.primary100,
    DpShadAliasIds.appPrimary200: DpFigmaColorIds.primary200,
    DpShadAliasIds.appPrimary400: DpFigmaColorIds.primary400,
    DpShadAliasIds.appPrimary500: DpFigmaColorIds.primary500,
    DpShadAliasIds.appKakaoBg: DpSemanticColorIds.kakaoBg,
    DpShadAliasIds.appKakaoText: DpSemanticColorIds.kakaoText,
    DpShadAliasIds.appModalBarrier: DpSemanticColorIds.modalBarrier,
    DpShadAliasIds.appCardBadge: DpSemanticColorIds.cardBadge,
    DpShadAliasIds.appCoinFallbackBg: DpSemanticColorIds.coinFallbackBg,
  };
}

class DpShadColorResolver {
  DpShadColorResolver._();

  static Color light(String aliasId) =>
      DpColorTokenCatalog.lightToken(DpShadAliasMap.light[aliasId]!);

  static Color dark(String aliasId) =>
      DpColorTokenCatalog.darkToken(DpShadAliasMap.dark[aliasId]!);
}

class DpColors {
  DpColors._();

  static const Color onSolidDark = Color(0xFFFFFFFF);
  static const Color onSolidLight = Color(0xFF10141A);

  static final DpColorScale primary = DpColorScale(
    c50: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary50),
    c100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary100),
    c200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary200),
    c300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary300),
    c400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary400),
    c500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary500),
    c600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary600),
    c700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary700),
    c800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary800),
    c900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.primary900),
  );

  static final DpColorScale secondary = DpColorScale(
    c50: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary50),
    c100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary100),
    c200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary200),
    c300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary300),
    c400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary400),
    c500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary500),
    c600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary600),
    c700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary700),
    c800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary800),
    c900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.secondary900),
  );

  static final DpGrayColors gray = DpGrayColors(
    g100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray100Background),
    g100Soft: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray1001FillLine),
    g200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray200FillLine),
    g300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray300Disable),
    g300Disabled: DpColorTokenCatalog.lightToken(
      DpFigmaColorIds.gray300Disable,
    ),
    g400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray400Placeholder),
    g500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray500FillLine),
    g600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray600Body),
    g700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray700Body),
    g750: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray750Body),
    g800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray800Body),
    g900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.gray900Title),
  );

  static final DpColorScale info = DpColorScale(
    c50: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info50),
    c100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info100),
    c200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info200),
    c300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info300),
    c400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info400),
    c500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info500),
    c600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info600),
    c700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info700),
    c800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info800),
    c900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.info900),
  );

  static final DpColorScale success = DpColorScale(
    c50: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success50),
    c100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success100),
    c200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success200),
    c300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success300),
    c400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success400),
    c500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success500),
    c600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success600),
    c700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success700),
    c800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success800),
    c900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.success900),
  );

  static final DpColorScale warning = DpColorScale(
    c50: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning50),
    c100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning100),
    c200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning200),
    c300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning300),
    c400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning400),
    c500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning500),
    c600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning600),
    c700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning700),
    c800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning800),
    c900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.warning900),
  );

  static final DpColorScale error = DpColorScale(
    c50: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error50),
    c100: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error100),
    c200: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error200),
    c300: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error300),
    c400: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error400),
    c500: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error500),
    c600: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error600),
    c700: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error700),
    c800: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error800),
    c900: DpColorTokenCatalog.lightToken(DpFigmaColorIds.error900),
  );

  static final Color shadPrimary = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.shadPrimary,
  );
  static const Color shadPrimaryForeground = onSolidDark;
  static final Color shadSecondary = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.shadSecondary,
  );
  static const Color shadSecondaryForeground = Color(0xFF10141A);
  static final Color shadAccent = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.shadAccent,
  );
  static const Color shadAccentForeground = Color(0xFF10141A);
  static final Color shadRing = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.shadRing,
  );
  static final Color shadSelection = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.shadSelection,
  );

  static final Color appInfo = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.projectInfo,
  );
  static final Color appSuccess = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.projectSuccess,
  );
  static final Color appWarning = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.projectWarning,
  );
  static final Color appSurfaceAccent = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.projectSurfaceAccent,
  );
  static final Color appSurfaceSunken = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.projectSurfaceSunken,
  );
  static final Color kakaoBg = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.kakaoBg,
  );
  static final Color kakaoText = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.kakaoText,
  );
  static final Color modalBarrier = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.modalBarrier,
  );
  static final Color cardBadge = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.cardBadge,
  );
  static final Color coinFallbackBg = DpColorTokenCatalog.lightToken(
    DpSemanticColorIds.coinFallbackBg,
  );

  static final Color darkPrimary = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkPrimary,
  );
  static final Color darkPrimaryForeground = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkPrimaryForeground,
  );
  static final Color darkSecondary = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkSecondary,
  );
  static final Color darkSecondaryForeground = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkSecondaryForeground,
  );
  static final Color darkAccent = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkAccent,
  );
  static final Color darkAccentForeground = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkAccentForeground,
  );
  static final Color darkRing = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkRing,
  );
  static final Color darkSelection = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkSelection,
  );

  static final DpGrayColors darkGray = DpGrayColors(
    g100: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray100),
    g100Soft: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray100Soft),
    g200: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray200),
    g300: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray300),
    g300Disabled: DpColorTokenCatalog.darkToken(
      DpSemanticColorIds.darkGray300Disabled,
    ),
    g400: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray400),
    g500: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray500),
    g600: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray600),
    g700: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray700),
    g750: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray750),
    g800: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray800),
    g900: DpColorTokenCatalog.darkToken(DpSemanticColorIds.darkGray900),
  );

  static final Color darkInfo = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkInfo,
  );
  static final Color darkSuccess = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkSuccess,
  );
  static final Color darkWarning = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkWarning,
  );
  static final Color darkSurfaceAccent = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkSurfaceAccent,
  );
  static final Color darkSurfaceSunken = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkSurfaceSunken,
  );
  static final Color darkMint50 = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkMint50,
  );
  static final Color darkMint100 = DpColorTokenCatalog.darkToken(
    DpSemanticColorIds.darkMint100,
  );
}
