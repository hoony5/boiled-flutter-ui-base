import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() {
  test('tablets split, phones stay stacked even in landscape', () {
    const policy = AppCalendarLayoutPolicy();
    expect(policy.useSideBySide(const Size(390, 844)), isFalse);
    expect(policy.useSideBySide(const Size(844, 390)), isFalse);
    expect(policy.useSideBySide(const Size(599, 1024)), isFalse);
    expect(policy.useSideBySide(const Size(600, 900)), isTrue);
    expect(policy.useSideBySide(const Size(799, 1100)), isTrue);
    expect(policy.useSideBySide(const Size(834, 1194)), isTrue);
  });

  test('right pane width leaves minimum calendar space on small tablets', () {
    const policy = AppCalendarLayoutPolicy();
    expect(policy.minimumSplitWidth, 568);
    expect(policy.readingWidth(600), 292);
    expect(policy.readingWidth(800), 392);
    expect(policy.readingWidth(834), 392);
    expect(policy.readingWidth(1280), 560);
    expect(
      600 - policy.leadingInset - policy.gutter - policy.readingWidth(600),
      policy.minimumCalendarWidth,
    );
  });

  test('consumer can override tablet rules without changing defaults', () {
    const adjusted = AppCalendarLayoutPolicy(
      tabletShortestSide: 700,
      minimumCalendarWidth: 290,
      minimumAgendaWidth: 250,
      gutter: 8,
    );
    expect(adjusted.useSideBySide(const Size(600, 900)), isFalse);
    expect(adjusted.useSideBySide(const Size(700, 900)), isTrue);
    expect(adjusted.readingWidth(700), greaterThanOrEqualTo(250));
    expect(
      const AppCalendarLayoutPolicy().useSideBySide(const Size(600, 900)),
      isTrue,
    );
  });

  testWidgets('design policy is injectable and inherited dynamically', (
    tester,
  ) async {
    const custom = AppDesignPolicy(
      calendar: AppCalendarLayoutPolicy(tabletShortestSide: 720),
    );
    Widget app(AppDesignPolicy policy) => Directionality(
      textDirection: TextDirection.ltr,
      child: AppDesignPolicyScope(
        policy: policy,
        child: Builder(
          builder: (context) => Text(
            '${AppDesignPolicyScope.of(context).calendar.tabletShortestSide}',
          ),
        ),
      ),
    );

    await tester.pumpWidget(app(custom));
    expect(find.text('720.0'), findsOneWidget);
    await tester.pumpWidget(app(const AppDesignPolicy()));
    expect(find.text('600.0'), findsOneWidget);
  });

  testWidgets('calendar split accepts externally supplied reading width', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(600, 900);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AppCalendarSplitPane(
          primary: SizedBox(key: ValueKey('calendar')),
          agenda: SizedBox(key: ValueKey('agenda')),
          calendarPolicy: AppCalendarLayoutPolicy(),
          wideAgenda: true,
        ),
      ),
    );
    final calendar = tester.getRect(find.byKey(const ValueKey('calendar')));
    final agenda = tester.getRect(find.byKey(const ValueKey('agenda')));
    expect(calendar.width, 280);
    expect(agenda.width, 292);
    expect(agenda.left - calendar.right, 12);
    expect(tester.takeException(), isNull);
  });
}
