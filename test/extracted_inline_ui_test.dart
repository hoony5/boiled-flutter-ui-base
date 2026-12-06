import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('progress ring uses one scaled size and paints the value', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(402, 874);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const ring = ValueKey('ring');
    const color = Color(0xFF001122);
    const track = Color(0xFF334455);
    const fill = Color(0xFF667788);
    await tester.pumpWidget(
      ShadApp(
        builder: (context, child) => AppAdaptiveViewport(
          referenceSize: const Size(360, 800),
          policy: const AppViewportScalePolicy(
            mode: AppViewportScaleMode.referenceFit,
          ),
          builder: (context, viewport, scale) => child!,
        ),
        home: const Center(
          child: AppProgressRing(
            key: ring,
            value: 0.75,
            dimension: 48,
            strokeWidth: 5,
            trackColor: track,
            color: color,
            fillColor: fill,
            child: Text('75%'),
          ),
        ),
      ),
    );
    expect(tester.getRect(find.byKey(ring)).width, closeTo(48 * 1.0925, .001));
    expect(find.text('75%'), findsOneWidget);
    expect(tester.takeException(), isNull);
    final paint = tester.widget<CustomPaint>(
      find
          .descendant(of: find.byKey(ring), matching: find.byType(CustomPaint))
          .first,
    );
    expect(paint.painter, isNotNull);
    expect(
      (Canvas canvas) => paint.painter!.paint(canvas, const Size(48, 48)),
      paints
        ..circle(color: fill)
        ..circle(color: track)
        ..arc(color: color),
    );
  });

  testWidgets(
    'inline sizing measures glyphs, caps width and handles empty constraints',
    (tester) async {
      late BuildContext context;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(360, 800)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (c) {
                context = c;
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      double measure(String value, double available, {String hint = 'Hint'}) =>
          AppInlineFieldSizing.measureWidth(
            context: context,
            value: value,
            hint: hint,
            style: const TextStyle(fontSize: 14),
            availableWidth: available,
            extraWidth: 16,
          );
      expect(measure('', 300), measure('Hint', 300));
      expect(measure('a', 300), greaterThanOrEqualTo(48));
      expect(measure('abcdefghijk', 300), greaterThan(measure('a', 300)));
      expect(measure('abcdefghijklmnop', 75), 75);
      expect(measure('abc', 0), 0);
      expect(measure('abc', 20), 20);
      expect(measure('x' * 100, double.infinity), 328);
      expect(measure('x' * 100, 800), 420);
    },
  );

  testWidgets('dashed outline outset and visibility do not move child', (
    tester,
  ) async {
    const outline = ValueKey('outline');
    const content = ValueKey('content');
    const color = Color(0xFF001122);
    Future<void> pump(bool visible, EdgeInsets outset) => tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: BaseEditableDashedOutline(
            key: outline,
            showOutline: visible,
            highlightColor: color,
            paintOutset: outset,
            child: const SizedBox(key: content, width: 100, height: 20),
          ),
        ),
      ),
    );
    await pump(true, EdgeInsets.zero);
    final rect = tester.getRect(find.byKey(outline));
    final childRect = tester.getRect(find.byKey(content));

    final finder = find.descendant(
      of: find.byKey(outline),
      matching: find.byType(CustomPaint),
    );
    expect(tester.getSize(finder), const Size(116, 28));
    final original = tester.widget<CustomPaint>(finder).foregroundPainter!;
    expect(
      (Canvas canvas) => original.paint(canvas, const Size(116, 28)),
      paints..path(color: color, strokeWidth: 1.25),
    );
    await pump(true, const EdgeInsets.all(4));
    expect(tester.getRect(find.byKey(outline)), rect);
    expect(tester.getRect(find.byKey(content)), childRect);
    expect(
      tester
          .widget<CustomPaint>(finder)
          .foregroundPainter!
          .shouldRepaint(original),
      isTrue,
    );
    await pump(false, const EdgeInsets.all(4));
    expect(tester.widget<CustomPaint>(finder).foregroundPainter, isNull);
    expect(tester.getRect(find.byKey(content)), childRect);
    expect(tester.takeException(), isNull);
  });
}
