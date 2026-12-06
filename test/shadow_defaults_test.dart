import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'flat decoration defaults to immutable empty shadows for both shapes',
    (tester) async {
      const radius = BorderRadius.all(Radius.circular(12));
      const shadow = BoxShadow(color: Color(0x33000000), blurRadius: 8);
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Builder(
            builder: (context) {
              List<BoxShadow>? shadowsOf(Decoration value) => switch (value) {
                BoxDecoration() => value.boxShadow,
                ShapeDecoration() => value.shadows,
                _ => throw StateError('Unexpected decoration'),
              };
              for (final amount in [0.0, .6]) {
                final flat = AppCornerGeometry.decoration(
                  context,
                  radius: radius,
                  smoothing: amount,
                );
                expect(shadowsOf(flat), isEmpty);
                expect(
                  () => shadowsOf(flat)!.add(shadow),
                  throwsUnsupportedError,
                );
                expect(
                  shadowsOf(
                    AppCornerGeometry.decoration(
                      context,
                      radius: radius,
                      smoothing: amount,
                      shadows: null,
                    ),
                  ),
                  isNull,
                );
                expect(
                  shadowsOf(
                    AppCornerGeometry.decoration(
                      context,
                      radius: radius,
                      smoothing: amount,
                      shadows: const [shadow],
                    ),
                  ),
                  const [shadow],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'card frame can omit shadows without inheriting theme elevation',
    (tester) async {
      const key = ValueKey('card');
      for (final policy in [
        const AppCornerPolicy(),
        AppCornerPolicy.continuous,
      ]) {
        await tester.pumpWidget(
          ShadApp(
            home: AppCornerScope(
              policy: policy,
              child: const Center(
                child: AppCardFrame(
                  key: key,
                  backgroundColor: Color(0xFFFFFFFF),
                  radius: BorderRadius.all(Radius.circular(12)),
                  border: ShadBorder.none,
                  padding: EdgeInsets.all(16),
                  child: SizedBox(width: 80, height: 40),
                ),
              ),
            ),
          ),
        );
        expect(tester.widget<AppCardFrame>(find.byKey(key)).shadows, isEmpty);
        expect(
          tester
              .widget<ShadCard>(
                find.descendant(
                  of: find.byKey(key),
                  matching: find.byType(ShadCard),
                ),
              )
              .shadows,
          isEmpty,
        );
        expect(tester.takeException(), isNull);
      }
    },
  );
}
