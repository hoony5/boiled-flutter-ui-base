import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

const svg =
    '<svg xmlns="http://www.w3.org/2000/svg" width="20" height="10"><rect width="20" height="10" fill="red"/></svg>';

class _MissingAssets extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) => Future.error(StateError('missing'));
}

class _ControlledLoader extends BytesLoader {
  final bytes = Completer<ByteData>();
  final loads = <int>[];

  @override
  Future<ByteData> loadBytes(BuildContext? context) {
    loads.add(1);
    return bytes.future;
  }
}

class _HostImage extends BaseImageWidget {
  const _HostImage({required super.path, super.width, super.height})
    : super(type: AppImageType.rasterNetwork);

  @override
  Widget buildRasterNetwork(
    BuildContext context,
    String url,
    Widget fallback,
  ) => SizedBox(width: width, height: height, child: Text(url));
}

Widget host(Widget child) => Directionality(
  textDirection: TextDirection.ltr,
  child: Center(child: child),
);

void main() {
  test('source routing handles SVG/VG case and URI query independently', () {
    expect(resolveImageType(' a.SVG '), AppImageType.svgAsset);
    expect(resolveImageType('a.vg'), AppImageType.svgAsset);
    expect(
      resolveImageType('https://example.test/A.VG?q=1'),
      AppImageType.svgNetwork,
    );
    expect(
      resolveImageType('http://example.test/a.png?x=.svg'),
      AppImageType.rasterNetwork,
    );
    expect(resolveImageType('a.webp'), AppImageType.rasterAsset);
    expect(resolveImageType(''), AppImageType.rasterAsset);
  });

  testWidgets('real SVG paints, preserves aspect and releases on removal', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const AppVectorImage(
          loader: SvgStringLoader(svg),
          fallback: Text('failed'),
          width: 80,
          height: 40,
          color: Color(0xFF223344),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('failed'), findsNothing);
    expect(tester.getSize(find.byType(AppVectorImage)), const Size(80, 40));
    expect(find.byType(CustomPaint), findsOneWidget);
    expect(find.byType(ColorFiltered), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    expect(tester.takeException(), isNull);
  });

  testWidgets('superseded vector loads cannot replace current generation', (
    tester,
  ) async {
    final encoded = await const SvgStringLoader(svg).loadBytes(null);
    final oldLoader = _ControlledLoader();
    final latest = _ControlledLoader();
    final disposed = _ControlledLoader();
    Future<void> mount(BytesLoader loader) => tester.pumpWidget(
      host(
        AppVectorImage(
          loader: loader,
          width: 80,
          height: 40,
          placeholder: const SizedBox(
            key: ValueKey('pending'),
            width: 80,
            height: 40,
          ),
          fallback: const Text('failed'),
        ),
      ),
    );
    await mount(oldLoader);
    expect(find.byKey(const ValueKey('pending')), findsOneWidget);
    await mount(latest);
    oldLoader.bytes.complete(encoded);
    await tester.pumpAndSettle();
    expect(find.byType(CustomPaint), findsNothing);
    expect(find.byKey(const ValueKey('pending')), findsOneWidget);
    latest.bytes.complete(encoded);
    await tester.pumpAndSettle();
    expect(find.byType(CustomPaint), findsOneWidget);
    await mount(latest);
    expect(latest.loads.length, 1);
    await mount(disposed);
    await tester.pumpWidget(const SizedBox.shrink());
    disposed.bytes.complete(encoded);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  for (final type in [AppImageType.rasterAsset, AppImageType.svgAsset]) {
    testWidgets('missing asset preserves fixed slot: $type', (tester) async {
      await tester.pumpWidget(
        host(
          DefaultAssetBundle(
            bundle: _MissingAssets(),
            child: BaseImageWidget(
              path: 'missing.svg',
              type: type,
              width: 80,
              height: 60,
              imageOffset: const Offset(4, -2),
              imageScale: 1.5,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getSize(find.byType(BaseImageFallback)),
        const Size(80, 60),
      );
      expect(tester.getSize(find.byType(BaseImageWidget)), const Size(80, 60));
      expect(find.byType(ClipRect), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('host network renderer is invoked only for valid URL', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const _HostImage(
          path: ' https://example.test/a.png ',
          width: 200,
          height: 40,
        ),
      ),
    );
    expect(find.text('https://example.test/a.png'), findsOneWidget);
    await tester.pumpWidget(
      host(const _HostImage(path: 'not-a-url', width: 200, height: 40)),
    );
    expect(find.byType(BaseImageFallback), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('media provider and memory retain semantic label and fallback', (
    tester,
  ) async {
    final invalid = Uint8List.fromList([1, 2, 3]);
    for (final image in [
      BaseMediaImage.memory(
        bytes: invalid,
        semanticLabel: 'Cover',
        width: 40,
        height: 50,
      ),
      BaseMediaImage.provider(
        provider: MemoryImage(invalid),
        semanticLabel: 'Cover',
        width: 40,
        height: 50,
      ),
      const BaseMediaImage(
        source: ' ',
        semanticLabel: 'Cover',
        width: 40,
        height: 50,
      ),
    ]) {
      await tester.pumpWidget(host(image));
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate((widget) => widget is AppSemantics),
        findsOneWidget,
      );
      expect(
        tester
            .widget<AppSemantics>(
              find.byWidgetPredicate((widget) => widget is AppSemantics),
            )
            .label,
        'Cover',
      );
      expect(
        tester.getSize(find.byType(BaseImageFallback)),
        const Size(40, 50),
      );
      expect(tester.takeException(), isNull);
    }
  });
}
