import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('neutral controls operate under ShadApp without MaterialApp', (
    tester,
  ) async {
    final title = TextEditingController();
    final notes = TextEditingController();
    addTearDown(title.dispose);
    addTearDown(notes.dispose);
    var selected = '최신순';
    var numberPage = 3;
    var dotPage = 2;
    var picked = 0;
    await tester.pumpWidget(
      ShadApp(
        home: SingleChildScrollView(
          child: SizedBox(
            width: 320,
            child: StatefulBuilder(
              builder: (context, update) => Column(
                children: [
                  AppLabeledInput(
                    controller: title,
                    label: '제목',
                    maxLength: 120,
                  ),
                  AppLabeledInput(
                    controller: notes,
                    label: '내용',
                    maxLength: 2000,
                    multiline: true,
                    multilineMinLines: 8,
                    multilineMaxLines: 8,
                  ),
                  AppLabeledSelect<String>(
                    label: '정렬',
                    value: selected,
                    items: ['최신순', '이름순']
                        .map(
                          (label) => DropdownMenuItem(
                            value: label,
                            child: Text(label),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        update(() => selected = value ?? selected),
                  ),
                  AppCupertinoDateField(
                    label: '마감일',
                    value: DateTime(2026, 11, 12),
                    onChanged: (_) {},
                  ),
                  AppFileDropArea(
                    onPick: () => picked++,
                    onDroppedName: (_) {},
                  ),
                  AppNumberPagination(
                    page: numberPage,
                    pageCount: 1124,
                    onPageSelected: (value) => update(() => numberPage = value),
                  ),
                  AppDotPagination(
                    page: dotPage,
                    pageCount: 5,
                    onPageSelected: (value) => update(() => dotPage = value),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsNWidgets(2));
    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields[1].minLines, 8);
    expect(fields[1].maxLines, 8);

    await tester.enterText(find.byType(TextField).first, '제목');
    await tester.pump();
    expect(find.text('118자 남음'), findsOneWidget);
    await tester.ensureVisible(find.text('파일을 여기에 놓으세요'));
    await tester.tap(find.text('파일을 여기에 놓으세요'));
    expect(picked, 1);

    final dropdown = find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(dropdown);
    await tester.tap(dropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('이름순').last);
    await tester.pumpAndSettle();
    expect(selected, '이름순');

    final dateField = find.byType(AppCupertinoDateField);
    await tester.ensureVisible(dateField);
    await tester.tap(find.text('2026년 11월 12일'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoDatePicker), findsOneWidget);
    await tester.tap(find.text('취소').last);
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoDatePicker), findsNothing);

    expect(tester.takeException(), isNull);
  });
}
