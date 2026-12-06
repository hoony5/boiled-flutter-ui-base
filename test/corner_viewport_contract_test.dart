import 'package:figma_squircle/figma_squircle.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void expectRect(Rect actual, Rect expected) {
  expect(actual.left, closeTo(expected.left, .001));
  expect(actual.top, closeTo(expected.top, .001));
  expect(actual.right, closeTo(expected.right, .001));
  expect(actual.bottom, closeTo(expected.bottom, .001));
}

void main() {
  test('radius and smoothing are independent; no geometry distortion', () {
    const radius = BorderRadius.only(
      topLeft: Radius.circular(12),
      topRight: Radius.circular(24),
      bottomRight: Radius.circular(8),
    );
    final circular = AppCornerGeometry.shape(radius, smoothing: 0);
    final continuous =
        AppCornerGeometry.shape(radius, smoothing: .6) as SmoothRectangleBorder;
    expect(circular, isA<RoundedRectangleBorder>());
    expect(continuous.borderRadius.topLeft.x, 12);
    expect(continuous.borderRadius.topRight.x, 24);
    expect(continuous.borderRadius.bottomRight.x, 8);
    expect(continuous.borderRadius.bottomLeft.x, 0);
    expect(continuous.borderRadius.topLeft.cornerSmoothing, .6);
    expect(continuous.borderRadius.useCache, isFalse);
    const rect = Rect.fromLTWH(0, 0, 120, 80);
    final a = circular.getOuterPath(rect);
    final b = continuous.getOuterPath(rect);
    expect(a.getBounds(), b.getBounds());
    var differences = 0;
    for (var x = 0; x < 24; x++) {
      for (var y = 0; y < 24; y++) {
        final point = Offset(x.toDouble(), y.toDouble());
        if (a.contains(point) != b.contains(point)) differences++;
      }
    }
    expect(differences, greaterThan(0));
    expect(
      () => AppCornerGeometry.shape(radius, smoothing: 1.1),
      throwsArgumentError,
    );
    expect(
      AppCornerGeometry.shape(BorderRadius.zero, smoothing: .6),
      isA<RoundedRectangleBorder>(),
    );
    expect(
      AppCornerGeometry.shape(
        const BorderRadius.all(Radius.elliptical(8, 4)),
        smoothing: .6,
      ),
      isA<RoundedRectangleBorder>(),
    );
  });

  testWidgets(
    'one geometry controls the card paint and clipping, with unchanged child bounds',
    (tester) async {
      const content = ValueKey('content');
      const frame = ValueKey('frame');
      const color = Color(0xFFFFFFFF);
      const shadow = BoxShadow(
        color: Color(0x14000000),
        blurRadius: 12,
        offset: Offset(0, 4),
      );
      final border = ShadBorder.all(color: const Color(0xFF777777), width: 2);
      Future<void> pump(AppCornerPolicy policy, Size size) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        await tester.pumpWidget(
          ShadApp(
            builder: (context, child) => AppAdaptiveViewport(
              referenceSize: const Size(360, 800),
              policy: const AppViewportScalePolicy(
                mode: AppViewportScaleMode.referenceFit,
              ),
              builder: (_, _, _) =>
                  AppCornerScope(policy: policy, child: child!),
            ),
            home: Center(
              child: AppCardFrame(
                key: frame,
                radius: const BorderRadius.all(Radius.circular(12)),
                backgroundColor: color,
                shadows: const [shadow],
                border: border,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                margin: const EdgeInsets.all(4),
                child: const SizedBox(key: content, width: 100, height: 40),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
      }

      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      for (final size in [
        const Size(320, 704),
        const Size(360, 800),
        const Size(402, 874),
        const Size(834, 1194),
      ]) {
        await pump(const AppCornerPolicy(), size);
        final baseline = tester.getRect(find.byKey(content));
        final bounds = tester.getRect(find.byKey(frame));
        await pump(AppCornerPolicy.continuous, size);
        expectRect(tester.getRect(find.byKey(content)), baseline);
        expectRect(tester.getRect(find.byKey(frame)), bounds);
        final scale = const AppViewportScalePolicy(
          mode: AppViewportScaleMode.referenceFit,
        ).scaleFor(size, const Size(360, 800));
        expect(baseline.width, closeTo(100 * scale, .001));
        expect(bounds.width - baseline.width, closeTo(44 * scale, .001));
        final surface = tester
            .widgetList<Container>(
              find.descendant(
                of: find.byKey(frame),
                matching: find.byType(Container),
              ),
            )
            .firstWhere((w) => w.decoration is ShapeDecoration);
        final decoration = surface.decoration! as ShapeDecoration;
        final shape = decoration.shape as SmoothRectangleBorder;
        expect(shape.borderRadius.topLeft.x, 12);
        expect(shape.side.width, 2);
        expect(decoration.shadows, const [shadow]);
        expect(surface.clipBehavior, Clip.antiAlias);
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets(
    'source geometry keeps OS keyboard and legacy breakpoints separate',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(834, 1194);
      tester.view.viewInsets = const FakeViewPadding(bottom: 380);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetViewInsets);
      late AppViewportGeometry geometry;
      late double keyboard;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery.fromView(
            view: tester.view,
            child: AppAdaptiveViewport(
              referenceSize: const Size(360, 800),
              policy: const AppViewportScalePolicy(
                mode: AppViewportScaleMode.referenceFit,
              ),
              builder: (context, viewport, factor) =>
                  MediaQuery.removeViewInsets(
                    context: context,
                    removeBottom: true,
                    child: Builder(
                      builder: (context) {
                        geometry = AppViewportGeometry.of(context);
                        keyboard = AppViewportGeometry.keyboardInsetOf(context);
                        return const SizedBox();
                      },
                    ),
                  ),
            ),
          ),
        ),
      );
      expect(geometry.deviceSize, const Size(834, 1194));
      expect(geometry.scale, closeTo(1194 / 800, 1e-10));
      expect(keyboard * geometry.scale, closeTo(380, .0001));
      expect(
        geometry.fitsSplit(
          BoxConstraints.tight(geometry.designSize),
          deviceBreakpoint: 800,
          minimumSourceWidth: 520,
        ),
        isTrue,
      );
      expect(
        geometry.fitsSplit(
          BoxConstraints.tight(geometry.designSize),
          deviceBreakpoint: 840,
          minimumSourceWidth: 520,
        ),
        isFalse,
      );
      expect(
        geometry.fitsSplit(
          BoxConstraints.tight(geometry.designSize),
          deviceBreakpoint: 800,
          minimumSourceWidth: 600,
        ),
        isFalse,
      );
    },
  );

  testWidgets(
    'native Shad primary shape retains its radius and border states',
    (tester) async {
      late ShadDecoration actual;
      final outline = ShadBorder.all(
        width: 2,
        radius: const BorderRadius.all(Radius.circular(8)),
      );
      const underline = ShadBorder(
        radius: BorderRadius.zero,
        bottom: ShadBorderSide(width: 2),
      );
      final original = ShadDecoration(
        border: outline,
        focusedBorder: outline,
        errorBorder: underline,
        secondaryBorder: ShadBorder.none,
        disableSecondaryBorder: true,
      );
      await tester.pumpWidget(
        AppCornerScope(
          policy: AppCornerPolicy.continuous,
          child: Builder(
            builder: (context) {
              actual = AppCornerGeometry.shadDecoration(context, original)!;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(actual.border, isA<ShadRoundedSuperellipseBorder>());
      final resolved = actual.border! as ShadRoundedSuperellipseBorder;
      expect(resolved.side?.width, 2);
      expect(resolved.radius, outline.radius);
      expect(actual.focusedBorder, isA<ShadRoundedSuperellipseBorder>());
      expect(actual.errorBorder, same(underline));
      expect(actual.secondaryBorder, same(ShadBorder.none));
      expect(actual.disableSecondaryBorder, isTrue);
    },
  );
}
