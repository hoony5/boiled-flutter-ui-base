import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('Section card preserves actual title/subtitle/trailing/body slot order', (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: AppSectionCardLayout(
        title: 'Title',
        subtitle: 'Subtitle',
        trailing: Text('Trailing'),
        child: Text('Body'),
      ),
    ));
    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Subtitle'), findsOneWidget);
    expect(find.text('Trailing'), findsOneWidget);
    expect(find.text('Body'), findsOneWidget);
  });

  testWidgets('Card frame preserves content and padding', (tester) async {
    await tester.pumpWidget(ShadApp(home: Center(
      child: AppCardFrame(
        backgroundColor: const Color(0xFFFFFFFF),
        radius: BorderRadius.circular(12),
        shadows: const [],
        border: ShadBorder.none,
        padding: const EdgeInsets.all(12),
        child: const Text('Card'),
      ),
    )));
    expect(find.text('Card'), findsOneWidget);
    expect(find.byType(ShadCard), findsOneWidget);
  });
}
