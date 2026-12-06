import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() {
  Widget host(Widget child, {Size size = const Size(390, 844)}) =>
      MediaQuery(
        data: MediaQueryData(size: size),
        child: Directionality(textDirection: TextDirection.ltr, child: child),
      );

  testWidgets('Atomic: text, responsive geometry and semantics are functional', (tester) async {
    await tester.pumpWidget(host(
      AppResponsiveContent(
        compactHorizontalPadding: 12,
        child: AppSemantics(
          label: 'title',
          child: const AppText('Title'),
        ),
      ),
    ));
    expect(find.text('Title'), findsOneWidget);
    expect(find.byKey(const ValueKey('app-responsive-content-padding')), findsOneWidget);
  });

  testWidgets('Atomic: adaptive scope bounds content width', (tester) async {
    await tester.pumpWidget(host(
      AppAdaptiveRatioScope(child: AppAdaptiveRatio(
        builder: (_, metrics) {
          expect(metrics.referenceWidth, 360);
          expect(metrics.width, lessThanOrEqualTo(520));
          return const SizedBox(height: 40, child: Text('ratio'));
        },
      )),
    ));
    expect(find.text('ratio'), findsOneWidget);
  });

  testWidgets('Composite and Pattern: header and entry render without app routing', (tester) async {
    await tester.pumpWidget(host(
      Column(
        children: const [
          AppHeaderLayout(title: 'Header'),
          Expanded(
            child: AppEntryContent(
              title: 'Entry',
              description: 'Description',
              body: Text('Body'),
            ),
          ),
        ],
      ),
    ));
    expect(find.text('Header'), findsOneWidget);
    expect(find.text('Entry'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Body'), findsOneWidget);
  });

  testWidgets('Adaptive split: preserves primary and agenda slots', (tester) async {
    await tester.pumpWidget(host(
      const SizedBox(
        width: 1000,
        height: 500,
        child: AppCalendarSplitPane(
          primary: Text('Main'),
          agenda: Text('Agenda'),
          showDivider: true,
        ),
      ),
      size: const Size(1000, 700),
    ));
    expect(find.text('Main'), findsOneWidget);
    expect(find.text('Agenda'), findsOneWidget);
    expect(AppCalendarSplitPane.sideBySide(839), isFalse);
    expect(AppCalendarSplitPane.sideBySide(840), isTrue);
  });
}
