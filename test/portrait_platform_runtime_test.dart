import 'package:flutter/widgets.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'portrait canvas preserves portrait dimensions and device aspect ratio',
    () {
      for (final size in [
        const Size(390, 844),
        const Size(834, 1210),
        const Size(844, 390),
        const Size(1210, 834),
      ]) {
        final canvas = AppPortraitViewport.portraitSize(size);
        expect(canvas.height, size.height);
        expect(canvas.width, lessThanOrEqualTo(canvas.height));
        if (size.width <= size.height) {
          expect(canvas, size);
        } else {
          expect(canvas.aspectRatio, closeTo(size.height / size.width, 1e-9));
        }
      }
    },
  );

  testWidgets(
    'portrait root keeps one scale and native insets during rotation',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetPadding);
      addTearDown(tester.view.resetViewPadding);
      addTearDown(tester.view.resetViewInsets);
      addTearDown(tester.view.resetSystemGestureInsets);
      final childKey = GlobalKey();
      late AppAdaptiveViewportMetrics metrics;
      late MediaQueryData media;
      const box = ValueKey('portrait-canvas');
      Widget host = Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery.fromView(
          view: tester.view,
          child: AppPortraitViewport(
            backgroundColor: const Color(0xFFFFFFFF),
            child: _ReferenceViewport(
              child: AppPortraitViewport(
                backgroundColor: const Color(0xFFFFFFFF),
                child: _ReferenceViewport(
                  child: Builder(
                    key: childKey,
                    builder: (context) {
                      metrics = AppAdaptiveViewportMetrics.maybeOf(context)!;
                      media = MediaQuery.of(context);
                      return SizedBox.expand(key: box);
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      tester.view.physicalSize = const Size(390, 844);
      tester.view.padding = const FakeViewPadding(top: 64, bottom: 24);
      tester.view.viewPadding = const FakeViewPadding(top: 64, bottom: 24);
      await tester.pumpWidget(host);
      final originalElement = childKey.currentContext;
      for (final (size, bottom) in [
        (const Size(390, 844), 24.0),
        (const Size(834, 1210), 48.0),
        (const Size(844, 390), 48.0),
        (const Size(1210, 834), 24.0),
        (const Size(390, 844), 24.0),
      ]) {
        tester.view.physicalSize = size;
        tester.view.padding = FakeViewPadding(top: 64, bottom: bottom);
        tester.view.viewPadding = FakeViewPadding(top: 64, bottom: bottom);
        tester.view.systemGestureInsets = const FakeViewPadding(
          left: 12,
          right: 12,
        );
        await tester.pumpAndSettle();
        final canvas = AppPortraitViewport.portraitSize(size);
        final factor = _policy.scaleFor(canvas, const Size(360, 800));
        final rect = tester.getRect(find.byKey(box));
        expect(rect.width, closeTo(canvas.width, 1e-5));
        expect(rect.height, closeTo(canvas.height, 1e-5));
        expect(rect.center.dx, closeTo(size.width / 2, 1e-5));
        expect(metrics.scale, closeTo(factor, 1e-9));
        expect(media.orientation, Orientation.portrait);
        expect(media.padding.top * factor, closeTo(64, 1e-5));
        expect(media.padding.bottom * factor, closeTo(bottom, 1e-5));
        expect(
          media.systemGestureInsets.left * factor,
          closeTo(size.width > size.height ? 0 : 12, 1e-5),
        );
        expect(childKey.currentContext, same(originalElement));
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets('keyboard does not change portrait scale or lose device inset', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetViewInsets);
    late AppAdaptiveViewportMetrics metrics;
    late MediaQueryData media;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery.fromView(
          view: tester.view,
          child: AppPortraitViewport(
            backgroundColor: const Color(0xFFFFFFFF),
            child: _ReferenceViewport(
              child: Builder(
                builder: (context) {
                  metrics = AppAdaptiveViewportMetrics.maybeOf(context)!;
                  media = MediaQuery.of(context);
                  return const SizedBox.expand();
                },
              ),
            ),
          ),
        ),
      ),
    );
    final initial = metrics.scale;
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    expect(metrics.scale, initial);
    expect(media.viewInsets.bottom * initial, closeTo(300, 1e-5));
    expect(tester.takeException(), isNull);
  });
}

const _policy = AppViewportScalePolicy(mode: AppViewportScaleMode.referenceFit);

class _ReferenceViewport extends StatelessWidget {
  const _ReferenceViewport({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => AppAdaptiveViewport(
    referenceSize: const Size(360, 800),
    policy: _policy,
    textScalePolicy: AppViewportTextScalePolicy.fixed,
    builder: (context, viewport, scale) => child,
  );
}
