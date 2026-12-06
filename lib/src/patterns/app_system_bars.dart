import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// System overlay appearance follows the actual app surface, not the OS theme.
class AppSystemBars extends StatelessWidget {
  const AppSystemBars({
    required this.background,
    required this.child,
    super.key,
  });

  final Color background;
  final Widget child;

  static SystemUiOverlayStyle styleFor(Color background) {
    // WCAG black/white contrast crossover for an opaque surface.
    final lightSurface = background.computeLuminance() > 0.179;
    final icons = lightSurface ? Brightness.dark : Brightness.light;
    return SystemUiOverlayStyle(
      statusBarColor: const Color(0x00000000),
      statusBarIconBrightness: icons,
      // iOS interprets this field as the background brightness.
      statusBarBrightness: lightSurface ? Brightness.light : Brightness.dark,
      systemNavigationBarColor: const Color(0x00000000),
      systemNavigationBarIconBrightness: icons,
    );
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: styleFor(background),
    child: child,
  );
}
