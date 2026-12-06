import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() {
  const reference = Size(360, 800);
  test(
    'portrait height, rotated phone and large screen use one logical scale',
    () {
      const policy = AppViewportScalePolicy();
      expect(
        policy.scaleFor(const Size(390, 844), reference),
        closeTo(390 / 360, 1e-9),
      );
      expect(
        policy.scaleFor(const Size(390, 920), reference),
        closeTo(390 / 360, 1e-9),
      );
      expect(
        policy.scaleFor(const Size(844, 390), reference),
        closeTo(390 / 360, 1e-9),
      );
      expect(
        policy.scaleFor(const Size(834, 1194), reference),
        closeTo(520 / 360, 1e-9),
      );
      expect(
        policy.logicalViewport(const Size(432, 900), reference),
        const Size(360, 750),
      );
      expect(
        const AppViewportScalePolicy(mode: AppViewportScaleMode.responsive)
            .logicalViewport(const Size(432, 900), reference),
        const Size(432, 900),
      );
      expect(
        const AppViewportScalePolicy(mode: AppViewportScaleMode.sourceExact)
            .logicalViewport(const Size(432, 900), reference),
        reference,
      );
    },
  );
  testWidgets(
    'global policy scales live layout, text, hit testing and insets once',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(432, 900);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      const target = ValueKey('button');
      var taps = 0;
      Widget app(AppViewportScaleMode mode) => MediaQuery(
        data: const MediaQueryData(
          size: Size(432, 900),
          padding: EdgeInsets.only(top: 24),
          textScaler: TextScaler.linear(1.1),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: AppDesignPolicyScope(
            policy: AppDesignPolicy(
              viewportScale: AppViewportScalePolicy(mode: mode),
            ),
            child: AppAdaptiveViewport(
              referenceSize: reference,
              builder: (context, viewport, scale) {
                expect(MediaQuery.sizeOf(context), viewport);
                expect(
                  MediaQuery.paddingOf(context).top * scale,
                  closeTo(24, 1e-9),
                );
                expect(MediaQuery.textScalerOf(context).scale(10), 11);
                return Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
                    onTap: () => taps++,
                    child: const SizedBox(
                      key: target,
                      width: 100,
                      height: 48,
                      child: Text('Label', style: TextStyle(fontSize: 14)),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpWidget(app(AppViewportScaleMode.proportional));
      expect(tester.getRect(find.byKey(target)).width, closeTo(120, 1e-8));
      expect(tester.getRect(find.byKey(target)).height, closeTo(57.6, 1e-8));
      await tester.tap(find.byKey(target));
      expect(taps, 1);
      await tester.pumpWidget(app(AppViewportScaleMode.responsive));
      expect(tester.getRect(find.byKey(target)).width, 100);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('keyboard changes available height without changing ratio', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(432, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(432, 900),
          viewInsets: EdgeInsets.only(bottom: 600),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 432,
              height: 300,
              child: AppAdaptiveViewport(
                referenceSize: reference,
                builder: (context, viewport, scale) {
                  expect(scale, closeTo(1.2, 1e-9));
                  expect(viewport.height, closeTo(250, 1e-9));
                  expect(
                    MediaQuery.viewInsetsOf(context).bottom * scale,
                    closeTo(600, 1e-9),
                  );
                  return const SizedBox();
                },
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('same-width window resize recomputes scale while IME does not', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    const target = ValueKey('resize-target');
    late double actualScale;
    late double actualLabel;
    Future<void> pump(double windowHeight, double bodyHeight) async {
      const width = 834.0;
      tester.view.physicalSize = Size(width, windowHeight);
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(
            size: Size(width, windowHeight),
            viewInsets: EdgeInsets.only(bottom: windowHeight - bodyHeight),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                height: bodyHeight,
                child: AppAdaptiveViewport(
                  referenceSize: reference,
                  policy: const AppViewportScalePolicy(
                    mode: AppViewportScaleMode.referenceFit,
                  ),
                  builder: (context, viewport, scale) {
                    actualScale = scale;
                    actualLabel =
                        MediaQuery.textScalerOf(context).scale(16) * scale;
                    expect(viewport.height * scale, closeTo(bodyHeight, 1e-8));
                    return const Align(
                      alignment: Alignment.topLeft,
                      child: SizedBox(key: target, width: 80, height: 40),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );
      final expected = windowHeight / 800;
      expect(actualScale, closeTo(expected, 1e-8));
      expect(
        actualLabel,
        closeTo(16 * (expected <= 1.1 ? expected : 1.1), 1e-8),
      );
      expect(
        tester.getRect(find.byKey(target)).width,
        closeTo(80 * expected, 1e-7),
      );
      expect(tester.takeException(), isNull);
    }

    await pump(1200, 1200);
    await pump(1200, 500);
    await pump(600, 600);
    await pump(600, 220);
    await pump(400, 180);
    await pump(720, 300);
    await pump(1200, 1200);
  });
}
