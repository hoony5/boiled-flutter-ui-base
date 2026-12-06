import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

// Deliberately nonlinear, independent of Flutter's platform font curve.
class _NonlinearScaler extends TextScaler {
  const _NonlinearScaler();
  @override
  double scale(double fontSize) => fontSize + math.sqrt(fontSize) * 2;
  @override
  double get textScaleFactor => scale(14) / 14;
}

void main() {
  test('only the nominal device label scale is capped, not OS scaling', () {
    for (final source in [1.0, 8.0, 14.0, 16.0, 20.0, 38.0]) {
      for (var i = 1; i <= 4000; i++) {
        final s = i / 1000;
        final nominal = source * (s <= 1.1 ? s : 1.1);
        for (final system in <TextScaler>[
          TextScaler.noScaling,
          const TextScaler.linear(2),
          const _NonlinearScaler(),
        ]) {
          final scaler = AppReferenceTextScaler(s, system);
          expect(
            scaler.scale(source) * s,
            closeTo(system.scale(nominal), 1e-9),
          );
        }
      }
    }
  });

  for (final s in [.1, .45, 1.0, 1.1, 1.25, 2.0]) {
    testWidgets('spacing, corner, image and label at scale $s', (tester) async {
      final size = const Size(360, 800) * s;
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      const label = ValueKey('label');
      const image = ValueKey('image');
      const vector = ValueKey('vector');
      const rounded = ValueKey('rounded');
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: const TextScaler.linear(2),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: AppAdaptiveViewport(
              referenceSize: const Size(360, 800),
              policy: const AppViewportScalePolicy(
                mode: AppViewportScaleMode.referenceFit,
              ),
              builder: (context, _, _) => Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: AppAdaptiveViewport(
                    referenceSize: const Size(360, 800),
                    builder: (context, _, _) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          key: rounded,
                          width: 100,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const BaseImageWidget(
                          key: image,
                          path: '',
                          width: 80,
                          height: 40,
                        ),
                        const AppVectorImage(
                          key: vector,
                          loader: SvgStringLoader(
                            '<svg xmlns="http://www.w3.org/2000/svg" width="20" height="10"><rect width="20" height="10" fill="red"/></svg>',
                          ),
                          fallback: Text('Vector failed'),
                          width: 80,
                          height: 40,
                        ),
                        const Text(
                          'Label',
                          key: label,
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Vector failed'), findsNothing);
      expect(
        find.descendant(
          of: find.byKey(vector),
          matching: find.byType(CustomPaint),
        ),
        findsWidgets,
      );
      final imageRect = tester.getRect(find.byKey(image));
      final vectorRect = tester.getRect(find.byKey(vector));
      final roundRect = tester.getRect(find.byKey(rounded));
      expect(roundRect.left, closeTo(12 * s, 1e-7));
      expect(imageRect.top - roundRect.bottom, closeTo(8 * s, 1e-7));
      expect(imageRect.size.width, closeTo(80 * s, 1e-7));
      expect(imageRect.size.height, closeTo(40 * s, 1e-7));
      expect(vectorRect.size.width, closeTo(80 * s, 1e-7));
      expect(vectorRect.size.height, closeTo(40 * s, 1e-7));
      final box = tester.renderObject<RenderBox>(find.byKey(rounded));
      final decoration =
          tester.widget<Container>(find.byKey(rounded)).decoration!
              as BoxDecoration;
      final radius = (decoration.borderRadius! as BorderRadius).topLeft.x;
      final p0 = box.localToGlobal(Offset.zero);
      final p1 = box.localToGlobal(Offset(radius, 0));
      expect((p1 - p0).dx, closeTo(12 * s, 1e-7));
      final paragraph = tester.renderObject<RenderParagraph>(
        find.text('Label'),
      );
      expect(
        paragraph.textScaler.scale(16) * s,
        closeTo(32 * math.min(s, 1.1), 1e-7),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
