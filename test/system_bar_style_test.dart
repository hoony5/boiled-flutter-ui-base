import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() {
  test(
    'overlay icon brightness follows surface luminance on both platforms',
    () {
      final light = AppSystemBars.styleFor(const Color(0xFFFEFEFC));
      final dark = AppSystemBars.styleFor(const Color(0xFF10141A));
      expect(light.statusBarIconBrightness, Brightness.dark);
      expect(light.statusBarBrightness, Brightness.light);
      expect(light.systemNavigationBarIconBrightness, Brightness.dark);
      expect(dark.statusBarIconBrightness, Brightness.light);
      expect(dark.statusBarBrightness, Brightness.dark);
      expect(dark.systemNavigationBarIconBrightness, Brightness.light);
    },
  );
}
