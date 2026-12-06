import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('fromBox preserves unsupported shapes and opt-out identity', (
    tester,
  ) async {
    const circle = BoxDecoration(
      shape: BoxShape.circle,
      color: Color(0xFF000000),
    );
    const asym = BoxDecoration(
      border: Border(bottom: BorderSide(width: 2)),
      borderRadius: BorderRadius.all(Radius.circular(8)),
    );
    const rounded = BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      color: Color(0xFFFFFFFF),
      boxShadow: [BoxShadow(blurRadius: 8, offset: Offset(0, 2))],
    );
    for (final policy in [
      const AppCornerPolicy(),
      AppCornerPolicy.continuous,
    ]) {
      await tester.pumpWidget(
        AppCornerScope(
          policy: policy,
          child: Builder(
            builder: (context) {
              expect(AppCornerGeometry.fromBox(context, circle), same(circle));
              expect(AppCornerGeometry.fromBox(context, asym), same(asym));
              final result = AppCornerGeometry.fromBox(context, rounded);
              if (policy.surface == 0) {
                expect(result, same(rounded));
              } else {
                expect(result, isA<ShapeDecoration>());
                expect((result as ShapeDecoration).shadows, rounded.boxShadow);
                expect(result.color, rounded.color);
              }
              return Center(
                child: AppCornerGeometry.clip(
                  context,
                  radius: rounded.borderRadius!,
                  key: const ValueKey('clip'),
                  child: const SizedBox(width: 40, height: 30),
                ),
              );
            },
          ),
        ),
      );
      expect(find.byKey(const ValueKey('clip')), findsOneWidget);
      expect(
        tester.getSize(find.byKey(const ValueKey('clip'))),
        const Size(40, 30),
      );
    }
  });

  testWidgets(
    'sheet paint keeps actual route bounds and content inset across scales',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      const sheet = ValueKey('sheet');
      const body = ValueKey('body');
      const paint = ValueKey('paint');
      const radius = BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      );
      const padding = EdgeInsets.fromLTRB(16, 8, 16, 16);
      const color = Color(0xFFFFFFFF);
      for (final size in [
        const Size(320, 704),
        const Size(402, 874),
        const Size(834, 1194),
      ]) {
        tester.view.physicalSize = size;
        final rects = <Rect>[];
        for (final policy in [
          const AppCornerPolicy(),
          AppCornerPolicy.continuous,
        ]) {
          tester.view.resetViewInsets();
          await tester.pumpWidget(
            ShadApp(
              builder: (_, child) => AppAdaptiveViewport(
                referenceSize: const Size(360, 800),
                policy: const AppViewportScalePolicy(
                  mode: AppViewportScaleMode.referenceFit,
                ),
                builder: (_, _, _) =>
                    AppCornerScope(policy: policy, child: child!),
              ),
              home: Builder(
                builder: (context) => ShadButton(
                  child: const Text('Open'),
                  onPressed: () => showShadSheet<void>(
                    context: context,
                    side: ShadSheetSide.bottom,
                    builder: (context) {
                      final surface = AppSheetPaint.resolve(
                        context,
                        radius: radius,
                        color: color,
                      );
                      return ShadSheet(
                        key: sheet,
                        isScrollControlled: true,
                        useSafeArea: false,
                        draggable: true,
                        expandCrossSide: false,
                        radius: radius,
                        removeBorderRadiusWhenTiny: false,
                        backgroundColor: surface.routeColor,
                        border: surface.routeBorder,
                        shadows: surface.routeShadows,
                        padding: EdgeInsets.zero,
                        gap: 0,
                        closeIcon: const SizedBox.shrink(),
                        constraints: const BoxConstraints(maxWidth: 280),
                        child: surface.wrap(
                          const Padding(
                            padding: padding,
                            child: SizedBox(key: body, width: 248, height: 160),
                          ),
                          key: paint,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
          await tester.tap(find.text('Open'));
          await tester.pumpAndSettle();
          for (final keyboard in [0.0, 220.0]) {
            tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
            await tester.pumpAndSettle();
            final rect = tester.getRect(find.byKey(body));
            if (policy.overlay == 0) {
              rects.add(rect);
              expect(find.byKey(paint), findsNothing);
            } else {
              final baseline = rects[keyboard == 0 ? 0 : 1];
              expect(rect.left, closeTo(baseline.left, .01));
              expect(rect.top, closeTo(baseline.top, .01));
              expect(rect.width, closeTo(baseline.width, .01));
              expect(rect.height, closeTo(baseline.height, .01));
              expect(
                tester.getRect(find.byKey(paint)).bottom,
                closeTo(size.height - keyboard, .01),
              );
              expect(
                tester.widget<DecoratedBox>(find.byKey(paint)).decoration,
                isA<ShapeDecoration>(),
              );
            }
            expect(tester.takeException(), isNull);
          }
          tester.view.resetViewInsets();
          await tester.pumpAndSettle();
          Navigator.of(tester.element(find.byKey(body))).pop();
          await tester.pumpAndSettle();
          expect(find.byKey(sheet), findsNothing);
        }
      }
    },
  );
}
