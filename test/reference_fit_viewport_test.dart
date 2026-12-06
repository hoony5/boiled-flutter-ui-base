import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() {
  const reference = Size(360, 800);
  const policy = AppViewportScalePolicy(
    mode: AppViewportScaleMode.referenceFit,
  );
  for (final (size, dpr, factor) in <(Size, double, double)>[
    (const Size(320, 704), 2, .88),
    (reference, 1, 1),
    (const Size(402, 874), 3, 1.0925),
    (const Size(720, 1600), 1, 2),
  ]) {
    testWidgets('reference fit $size at DPR $dpr scales once', (tester) async {
      tester.view.devicePixelRatio = dpr;
      tester.view.physicalSize = size * dpr;
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      var taps = 0;
      const target = ValueKey('target');
      const glyph = ValueKey('glyph');
      const label = ValueKey('label');
      const content = ValueKey('content');
      Future<void> pump(double keyboard) async {
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(
              size: size,
              devicePixelRatio: dpr,
              padding: const EdgeInsets.only(top: 24),
              viewPadding: const EdgeInsets.only(top: 24, bottom: 16),
              viewInsets: EdgeInsets.only(bottom: keyboard),
              systemGestureInsets: const EdgeInsets.only(bottom: 20),
              textScaler: const TextScaler.linear(1.3),
            ),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: AppAdaptiveViewport(
                referenceSize: reference,
                policy: policy,
                textScalePolicy: AppViewportTextScalePolicy.fixed,
                builder: (context, viewport, scale) {
                  expect(scale, closeTo(factor, 1e-9));
                  expect(
                    MediaQuery.sizeOf(context).width * scale,
                    closeTo(size.width, 1e-8),
                  );
                  expect(
                    MediaQuery.textScalerOf(context).scale(16) * scale,
                    closeTo(16 * (factor > 1.1 ? 1.1 : factor), 1e-9),
                  );
                  expect(
                    MediaQuery.viewPaddingOf(context).bottom * scale,
                    closeTo(16, 1e-8),
                  );
                  expect(
                    MediaQuery.viewInsetsOf(context).bottom * scale,
                    closeTo(keyboard, 1e-8),
                  );
                  expect(
                    MediaQuery.of(context).systemGestureInsets.bottom * scale,
                    closeTo(20, 1e-8),
                  );
                  expect(
                    AppAdaptiveViewportMetrics.maybeOf(context)?.deviceSize,
                    size,
                  );
                  return AppAdaptiveRatioScope(
                    child: AppAdaptiveViewport(
                      referenceSize: reference,
                      policy: policy,
                      builder: (context, viewport, scale) {
                        expect(context.adaptiveSpacing(16), 16);
                        return SafeArea(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: AppAdaptiveRatio(
                                shrinkWrapChild: true,
                                builder: (context, metrics) {
                                  expect(metrics.scaled(16), 16);
                                  // The authored target, not the label glyph
                                  // bounds, owns hit testing at every scale.
                                  return BaseTap(
                                    onTap: () => taps++,
                                    child: SizedBox(
                                      key: target,
                                      width: 160,
                                      height: 48,
                                      child: Row(
                                        children: const [
                                          SizedBox(
                                            key: glyph,
                                            width: 24,
                                            height: 24,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            'Label',
                                            key: label,
                                            style: TextStyle(fontSize: 16),
                                          ),
                                          SizedBox(key: content, width: 8),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
        );
      }

      await pump(0);
      final rect = tester.getRect(find.byKey(target));
      expect(rect.width, closeTo(160 * factor, 1e-6));
      expect(rect.height, closeTo(48 * factor, 1e-6));
      expect(rect.left, closeTo(16 * factor, 1e-6));
      expect(rect.top, closeTo(24 + 16 * factor, 1e-6));
      expect(
        tester.getRect(find.byKey(glyph)).width,
        closeTo(24 * factor, 1e-6),
      );
      expect(
        tester.getRect(find.byKey(label)).left -
            tester.getRect(find.byKey(glyph)).right,
        closeTo(8 * factor, 1e-6),
      );
      expect(
        tester.getRect(find.byKey(label)).height,
        closeTo(tester.getSize(find.byKey(label)).height * factor, 1e-6),
      );
      await tester.tapAt(rect.center);
      expect(taps, 1);
      await tester.tapAt(Offset(rect.right - 2, rect.bottom - 2));
      expect(taps, 2);
      await pump(220);
      expect(tester.getRect(find.byKey(target)), rect);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('single line keeps font and scrolls, ellipsis is opt-in', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 80,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  'A long source label that must remain readable',
                  maxLines: 1,
                  style: TextStyle(fontSize: 16),
                ),
                AppText(
                  'Explicit preview truncation',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final source = tester.widget<Text>(
      find.text('A long source label that must remain readable'),
    );
    expect(source.style?.fontSize, 16);
    expect(source.overflow, isNot(TextOverflow.ellipsis));
    expect(source.softWrap, false);
    expect(
      tester
          .state<ScrollableState>(find.byType(Scrollable))
          .position
          .maxScrollExtent,
      greaterThan(0),
    );
    expect(
      tester.widget<Text>(find.text('Explicit preview truncation')).overflow,
      TextOverflow.ellipsis,
    );
    expect(tester.takeException(), isNull);
  });
}
