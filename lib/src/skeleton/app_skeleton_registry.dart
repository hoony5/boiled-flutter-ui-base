import 'app_bone.dart';

enum AppSkeletonPreset {
  generic,
  reminderList,
  home,
  dashboard,
  detail,
  history,
  runningMate,
  sharedSpace,
  form,
  inbox,
}

abstract final class AppSkeletonRegistry {
  static final Map<AppSkeletonPreset, AppResponsiveBones> presets =
      <AppSkeletonPreset, AppResponsiveBones>{
        AppSkeletonPreset.generic: _responsive(
          'generic',
          mobileHeight: 560,
          mobile: _generic,
          tabletHeight: 420,
          tablet: _genericWide,
        ),
        AppSkeletonPreset.reminderList: _responsive(
          'reminder-list',
          mobileHeight: 620,
          mobile: _reminderList,
          tabletHeight: 620,
          tablet: _reminderListWide,
        ),
        AppSkeletonPreset.home: _responsive(
          'home',
          mobileHeight: 700,
          mobile: _home,
          tabletHeight: 500,
          tablet: _homeWide,
        ),
        AppSkeletonPreset.dashboard: _responsive(
          'dashboard',
          mobileHeight: 700,
          mobile: _dashboard,
          tabletHeight: 540,
          tablet: _dashboardWide,
        ),
        AppSkeletonPreset.detail: _responsive(
          'detail',
          mobileHeight: 680,
          mobile: _detail,
          tabletHeight: 560,
          tablet: _detailWide,
        ),
        AppSkeletonPreset.history: _responsive(
          'history',
          mobileHeight: 650,
          mobile: _history,
          tabletHeight: 520,
          tablet: _historyWide,
        ),
        AppSkeletonPreset.runningMate: _responsive(
          'running-mate',
          mobileHeight: 680,
          mobile: _runningMate,
          tabletHeight: 520,
          tablet: _runningMateWide,
        ),
        AppSkeletonPreset.sharedSpace: _responsive(
          'shared-space',
          mobileHeight: 720,
          mobile: _sharedSpace,
          tabletHeight: 540,
          tablet: _sharedSpaceWide,
        ),
        AppSkeletonPreset.form: _responsive(
          'form',
          mobileHeight: 660,
          mobile: _form,
          tabletHeight: 560,
          tablet: _formWide,
        ),
        AppSkeletonPreset.inbox: _responsive(
          'inbox',
          mobileHeight: 620,
          mobile: _inbox,
          tabletHeight: 560,
          tablet: _inboxWide,
        ),
      };

  static AppResponsiveBones resolve(AppSkeletonPreset preset) {
    return presets[preset]!;
  }
}

AppResponsiveBones _responsive(
  String name, {
  required double mobileHeight,
  required List<List<Object?>> mobile,
  required double tabletHeight,
  required List<List<Object?>> tablet,
}) {
  return AppResponsiveBones(
    breakpoints: <double, AppSkeletonLayout>{
      0: _layout(name, 375, 343, mobileHeight, mobile),
      600: _layout(name, 768, 720, tabletHeight, tablet),
      1024: _layout(name, 1280, 1120, tabletHeight, tablet),
    },
  );
}

AppSkeletonLayout _layout(
  String name,
  double viewportWidth,
  double width,
  double height,
  List<List<Object?>> compact,
) {
  return AppSkeletonLayout(
    name: name,
    viewportWidth: viewportWidth,
    capturedWidth: width,
    height: height,
    bones: compact.map(AppBone.fromCompact).toList(growable: false),
  );
}

const List<List<Object?>> _generic = <List<Object?>>[
  <Object?>[0, 0, 100, 144, 12, true],
  <Object?>[5, 20, 42, 20, 6],
  <Object?>[5, 52, 88, 14, 4],
  <Object?>[5, 78, 72, 14, 4],
  <Object?>[0, 168, 100, 120, 12, true],
  <Object?>[5, 188, 55, 18, 5],
  <Object?>[5, 220, 90, 14, 4],
  <Object?>[5, 246, 68, 14, 4],
  <Object?>[0, 312, 100, 120, 12, true],
  <Object?>[5, 334, 48, 18, 5],
  <Object?>[5, 366, 90, 14, 4],
  <Object?>[5, 392, 76, 14, 4],
];

const List<List<Object?>> _genericWide = <List<Object?>>[
  <Object?>[0, 0, 48, 180, 12, true],
  <Object?>[4, 24, 30, 20, 6],
  <Object?>[4, 58, 38, 14, 4],
  <Object?>[4, 84, 34, 14, 4],
  <Object?>[52, 0, 48, 180, 12, true],
  <Object?>[56, 24, 28, 20, 6],
  <Object?>[56, 58, 38, 14, 4],
  <Object?>[56, 84, 34, 14, 4],
  <Object?>[0, 204, 100, 120, 12, true],
  <Object?>[4, 228, 36, 18, 5],
  <Object?>[4, 260, 86, 14, 4],
];

const List<List<Object?>> _reminderList = <List<Object?>>[
  <Object?>[24, 0, 24, 44, 8],
  <Object?>[51, 0, 24, 44, 8],
  <Object?>[0, 72, 100, 92, 0, true],
  <Object?>[2, 86, 14, 12, 6],
  <Object?>[28, 84, 50, 18, 5],
  <Object?>[28, 112, 42, 13, 4],
  <Object?>[88, 86, 12, 42, '50%'],
  <Object?>[0, 180, 100, 92, 0, true],
  <Object?>[2, 194, 14, 12, 6],
  <Object?>[28, 192, 46, 18, 5],
  <Object?>[28, 220, 38, 13, 4],
  <Object?>[88, 194, 12, 42, '50%'],
  <Object?>[0, 288, 100, 92, 0, true],
  <Object?>[2, 302, 14, 12, 6],
  <Object?>[28, 300, 58, 18, 5],
  <Object?>[28, 328, 40, 13, 4],
  <Object?>[88, 302, 12, 42, '50%'],
  <Object?>[18, 520, 64, 48, 10],
];

const List<List<Object?>> _reminderListWide = <List<Object?>>[
  <Object?>[34, 0, 15, 44, 8],
  <Object?>[51, 0, 15, 44, 8],
  <Object?>[0, 72, 100, 82, 0, true],
  <Object?>[2, 86, 10, 12, 6],
  <Object?>[17, 84, 42, 18, 5],
  <Object?>[17, 112, 30, 13, 4],
  <Object?>[94, 86, 6, 42, '50%'],
  <Object?>[0, 170, 100, 82, 0, true],
  <Object?>[2, 184, 10, 12, 6],
  <Object?>[17, 182, 38, 18, 5],
  <Object?>[17, 210, 32, 13, 4],
  <Object?>[94, 184, 6, 42, '50%'],
  <Object?>[0, 268, 100, 82, 0, true],
  <Object?>[17, 280, 48, 18, 5],
  <Object?>[17, 308, 30, 13, 4],
];

const List<List<Object?>> _home = <List<Object?>>[
  <Object?>[0, 0, 100, 260, 12, true],
  <Object?>[5, 22, 30, 20, 5],
  <Object?>[5, 60, 90, 34, 8],
  <Object?>[8, 118, 12, 32, 4],
  <Object?>[23, 118, 12, 32, 4],
  <Object?>[38, 118, 12, 32, 4],
  <Object?>[53, 118, 12, 32, 4],
  <Object?>[68, 118, 12, 32, 4],
  <Object?>[0, 284, 100, 330, 12, true],
  <Object?>[22, 306, 56, 24, 6],
  <Object?>[8, 348, 84, 18, 4],
  <Object?>[8, 384, 84, 190, 8],
];

const List<List<Object?>> _homeWide = <List<Object?>>[
  <Object?>[0, 0, 48, 360, 12, true],
  <Object?>[3, 24, 22, 20, 5],
  <Object?>[3, 62, 42, 34, 8],
  <Object?>[52, 0, 48, 360, 12, true],
  <Object?>[64, 24, 24, 22, 6],
  <Object?>[56, 66, 40, 240, 8],
];

const List<List<Object?>> _dashboard = <List<Object?>>[
  <Object?>[0, 0, 100, 110, 12, true],
  <Object?>[5, 22, 22, 28, 6],
  <Object?>[39, 22, 18, 28, 6],
  <Object?>[72, 22, 22, 28, 6],
  <Object?>[0, 134, 100, 220, 12, true],
  <Object?>[5, 158, 34, 18, 5],
  <Object?>[5, 196, 90, 120, 6],
  <Object?>[0, 378, 100, 220, 12, true],
  <Object?>[5, 402, 28, 18, 5],
  <Object?>[5, 440, 90, 120, 6],
];

const List<List<Object?>> _dashboardWide = <List<Object?>>[
  <Object?>[0, 0, 100, 100, 12, true],
  <Object?>[3, 22, 18, 28, 6],
  <Object?>[40, 22, 18, 28, 6],
  <Object?>[78, 22, 18, 28, 6],
  <Object?>[0, 124, 48, 250, 12, true],
  <Object?>[3, 148, 26, 18, 5],
  <Object?>[3, 190, 42, 140, 6],
  <Object?>[52, 124, 48, 250, 12, true],
  <Object?>[55, 148, 24, 18, 5],
  <Object?>[55, 190, 42, 140, 6],
];

const List<List<Object?>> _detail = <List<Object?>>[
  <Object?>[0, 0, 72, 28, 6],
  <Object?>[0, 44, 42, 16, 5],
  <Object?>[0, 76, 100, 210, 12, true],
  <Object?>[0, 312, 100, 18, 5],
  <Object?>[0, 346, 94, 14, 4],
  <Object?>[0, 372, 88, 14, 4],
  <Object?>[0, 416, 100, 160, 12, true],
  <Object?>[5, 442, 62, 16, 5],
  <Object?>[5, 474, 86, 14, 4],
  <Object?>[5, 504, 76, 14, 4],
];

const List<List<Object?>> _detailWide = <List<Object?>>[
  <Object?>[0, 0, 58, 30, 6],
  <Object?>[0, 48, 32, 16, 5],
  <Object?>[0, 88, 46, 300, 12, true],
  <Object?>[50, 88, 50, 22, 5],
  <Object?>[50, 128, 46, 14, 4],
  <Object?>[50, 154, 44, 14, 4],
  <Object?>[50, 196, 50, 174, 12, true],
];

const List<List<Object?>> _history = <List<Object?>>[
  <Object?>[0, 0, 28, 18, 5],
  <Object?>[0, 42, 100, 126, 12, true],
  <Object?>[5, 64, 66, 18, 5],
  <Object?>[5, 98, 54, 14, 4],
  <Object?>[0, 198, 28, 18, 5],
  <Object?>[0, 240, 100, 126, 12, true],
  <Object?>[5, 262, 62, 18, 5],
  <Object?>[5, 296, 52, 14, 4],
  <Object?>[18, 540, 64, 48, 10],
];

const List<List<Object?>> _historyWide = <List<Object?>>[
  <Object?>[0, 0, 18, 18, 5],
  <Object?>[0, 42, 48, 160, 12, true],
  <Object?>[52, 42, 48, 160, 12, true],
  <Object?>[0, 236, 18, 18, 5],
  <Object?>[0, 278, 48, 160, 12, true],
  <Object?>[52, 278, 48, 160, 12, true],
];

const List<List<Object?>> _runningMate = <List<Object?>>[
  <Object?>[0, 0, 100, 250, 0, true],
  <Object?>[0, 22, 30, 18, 5],
  <Object?>[78, 18, 18, 48, 10],
  <Object?>[25, 290, 50, 22, 6],
  <Object?>[5, 340, 44, 88, 12, true],
  <Object?>[51, 340, 44, 88, 12, true],
  <Object?>[28, 444, 44, 88, 12, true],
  <Object?>[0, 580, 82, 52, 10],
  <Object?>[86, 580, 14, 52, 10],
];

const List<List<Object?>> _runningMateWide = <List<Object?>>[
  <Object?>[0, 0, 100, 240, 0, true],
  <Object?>[0, 20, 22, 18, 5],
  <Object?>[88, 16, 10, 48, 10],
  <Object?>[10, 280, 24, 88, 12, true],
  <Object?>[38, 280, 24, 88, 12, true],
  <Object?>[66, 280, 24, 88, 12, true],
  <Object?>[14, 406, 64, 52, 10],
  <Object?>[82, 406, 10, 52, 10],
];

const List<List<Object?>> _sharedSpace = <List<Object?>>[
  <Object?>[0, 0, 100, 440, 12, true],
  <Object?>[3, 16, 94, 230, 8],
  <Object?>[4, 266, 12, 36, '50%'],
  <Object?>[19, 266, 34, 16, 5],
  <Object?>[4, 320, 88, 14, 4],
  <Object?>[4, 346, 76, 14, 4],
  <Object?>[4, 386, 18, 36, 8],
  <Object?>[25, 386, 24, 36, 8],
  <Object?>[0, 468, 100, 220, 12, true],
];

const List<List<Object?>> _sharedSpaceWide = <List<Object?>>[
  <Object?>[0, 0, 48, 420, 12, true],
  <Object?>[2, 16, 44, 220, 8],
  <Object?>[2, 260, 32, 16, 5],
  <Object?>[2, 300, 42, 14, 4],
  <Object?>[52, 0, 48, 420, 12, true],
  <Object?>[54, 16, 44, 220, 8],
  <Object?>[54, 260, 32, 16, 5],
  <Object?>[54, 300, 42, 14, 4],
];

const List<List<Object?>> _form = <List<Object?>>[
  <Object?>[0, 0, 52, 24, 6],
  <Object?>[0, 52, 100, 52, 8],
  <Object?>[0, 128, 100, 52, 8],
  <Object?>[0, 204, 100, 120, 8],
  <Object?>[0, 348, 62, 18, 5],
  <Object?>[0, 382, 100, 52, 8],
  <Object?>[0, 458, 100, 52, 8],
  <Object?>[0, 548, 100, 48, 8],
];

const List<List<Object?>> _formWide = <List<Object?>>[
  <Object?>[0, 0, 38, 24, 6],
  <Object?>[0, 52, 48, 52, 8],
  <Object?>[52, 52, 48, 52, 8],
  <Object?>[0, 128, 100, 140, 8],
  <Object?>[0, 300, 48, 52, 8],
  <Object?>[52, 300, 48, 52, 8],
  <Object?>[52, 402, 48, 48, 8],
];

const List<List<Object?>> _inbox = <List<Object?>>[
  <Object?>[0, 0, 100, 44, 8],
  <Object?>[0, 70, 100, 76, 0, true],
  <Object?>[4, 86, 10, 28, '50%'],
  <Object?>[18, 82, 56, 16, 5],
  <Object?>[18, 108, 72, 13, 4],
  <Object?>[0, 162, 100, 76, 0, true],
  <Object?>[4, 178, 10, 28, '50%'],
  <Object?>[18, 174, 48, 16, 5],
  <Object?>[18, 200, 68, 13, 4],
  <Object?>[0, 254, 100, 76, 0, true],
  <Object?>[18, 266, 62, 16, 5],
  <Object?>[18, 292, 72, 13, 4],
];

const List<List<Object?>> _inboxWide = <List<Object?>>[
  <Object?>[0, 0, 100, 44, 8],
  <Object?>[0, 70, 48, 90, 10, true],
  <Object?>[4, 88, 8, 28, '50%'],
  <Object?>[15, 84, 28, 16, 5],
  <Object?>[15, 112, 30, 13, 4],
  <Object?>[52, 70, 48, 90, 10, true],
  <Object?>[56, 88, 8, 28, '50%'],
  <Object?>[67, 84, 26, 16, 5],
  <Object?>[67, 112, 28, 13, 4],
];
