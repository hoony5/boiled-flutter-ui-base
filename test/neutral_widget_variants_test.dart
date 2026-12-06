import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';

void main() {
  Widget host(Widget child) => MaterialApp(
    home: Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 390),
          child: SingleChildScrollView(
            child: Padding(padding: const EdgeInsets.all(16), child: child),
          ),
        ),
      ),
    ),
  );

  test('pagination windows match an independent finite-domain oracle', () {
    for (var count = 1; count <= 128; count++) {
      for (var page = 1; page <= count; page++) {
        final selected = <int>[
          for (var i = 1; i <= count; i++)
            if (count <= 7 ||
                i == 1 ||
                i == count ||
                (i - page).abs() <= 1 ||
                (page <= 2 && i <= 3) ||
                (page >= count - 1 && i >= count - 2))
              i,
        ];
        final expected = <int?>[];
        for (var i = 0; i < selected.length; i++) {
          if (i > 0) {
            final distance = selected[i] - selected[i - 1];
            if (distance == 2) expected.add(selected[i - 1] + 1);
            if (distance > 2) expected.add(null);
          }
          expected.add(selected[i]);
        }
        expect(
          visiblePaginationPages(page, count),
          expected,
          reason: 'page=$page count=$count',
        );
      }
    }
  });

  test('pagination windows preserve the distant final page', () {
    expect(visiblePaginationPages(3, 1124), [1, 2, 3, 4, null, 1124]);
    expect(visiblePaginationPages(1, 1), [1]);
    expect(visiblePaginationPages(1, 5), [1, 2, 3, 4, 5]);
    expect(visiblePaginationPages(1, 123), [1, 2, 3, null, 123]);
    expect(visiblePaginationPages(11, 123), [1, null, 10, 11, 12, null, 123]);
    expect(visiblePaginationPages(1124, 1124), [1, null, 1122, 1123, 1124]);
    expect(() => visiblePaginationPages(0, 3), throwsRangeError);
  });

  test('Flutter/UI browser shared colors, radii and padding values', () {
    expect(AppNeutralTokens.canvas, const Color(0xFFF3F4F6));
    expect(AppNeutralTokens.surface, const Color(0xFFFFFFFF));
    expect(AppNeutralTokens.border, const Color(0xFF808C9C));
    expect(AppNeutralTokens.muted, const Color(0xFF4B5563));
    expect(AppNeutralTokens.body, const Color(0xFF1F2937));
    expect(AppNeutralTokens.text, const Color(0xFF111827));
    expect(AppNeutralTokens.gray900, AppNeutralTokens.text);
    expect(
      AppNeutralTokens.buttonPadding.top,
      AppNeutralTokens.buttonPadding.bottom,
    );
    expect(
      AppNeutralTokens.buttonPadding.left,
      AppNeutralTokens.buttonPadding.right,
    );
    expect(
      AppNeutralTokens.cardPadding.bottom,
      greaterThan(AppNeutralTokens.cardPadding.top),
    );
    expect(AppNeutralTokens.controlRadius, 8);
    expect(AppNeutralTokens.panelRadius, 12);
    expect(AppNeutralTokens.minimumHitTarget, 44);
    expect(AppNeutralTokens.directionIconSize, 20);
    expect(AppNeutralTokens.directionIconStrokeWidth, 1.8);
  });

  testWidgets('single-line input tracks remaining grapheme clusters', (
    tester,
  ) async {
    final controller = TextEditingController(text: '한글');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(
          key: const Key('input-above'),
          controller: controller,
          label: '상단 라벨',
          hint: '프로젝트 이름',
        ),
      ),
    );
    expect(find.text('198자 남음'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '가나다');
    await tester.pump();
    expect(find.text('197자 남음'), findsOneWidget);
    controller.text = '👩‍👩‍👧‍👦';
    await tester.pump();
    expect(find.text('199자 남음'), findsOneWidget);
    expect(find.textContaining('/ 200'), findsNothing);
  });

  testWidgets('UTF-16 mode counts and enforces existing payload limits', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(
          controller: controller,
          label: '서버 기준 설정 이름',
          maxLength: 5,
          lengthMetric: AppInputLengthMetric.utf16CodeUnits,
        ),
      ),
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.maxLength, 5);
    expect(field.inputFormatters, isNotEmpty);
    await tester.enterText(find.byType(TextField), '가나😀');
    await tester.pump();
    // Korean syllables use one UTF-16 unit each; one emoji uses two.
    expect(controller.text, '가나😀');
    expect(controller.text.length, 4);
    expect(find.text('1자 남음'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '가나😀😀');
    await tester.pump();
    expect(controller.text, '가나😀');
    expect(find.text('1자 남음'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '😀😀😀');
    await tester.pump();
    expect(controller.text, '😀😀');
    expect(controller.text.length, 4);
    expect(find.text('1자 남음'), findsOneWidget);
  });

  testWidgets('UTF-16 input never cuts a composed Unicode grapheme', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(
          controller: controller,
          label: '사용자 입력',
          maxLength: 10,
          lengthMetric: AppInputLengthMetric.utf16CodeUnits,
        ),
      ),
    );
    const family = '👩‍👩‍👧‍👦';
    expect(family.length, greaterThan(10));
    await tester.enterText(find.byType(TextField), family);
    await tester.pump();
    expect(controller.text, isEmpty);
    expect(find.text('10자 남음'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'e\u0301😀');
    await tester.pump();
    expect(controller.text, 'e\u0301😀');
    expect(controller.text.length, 4);
    expect(find.text('6자 남음'), findsOneWidget);
  });

  testWidgets('UTF-16 limiter preserves IME composition until commit', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(
          controller: controller,
          label: '조합 입력',
          maxLength: 3,
          lengthMetric: AppInputLengthMetric.utf16CodeUnits,
        ),
      ),
    );
    final formatter = tester
        .widget<TextField>(find.byType(TextField))
        .inputFormatters!
        .single;
    const oldValue = TextEditingValue(text: '');
    const composing = TextEditingValue(
      text: '😀😀',
      selection: TextSelection.collapsed(offset: 4),
      composing: TextRange(start: 0, end: 4),
    );
    expect(formatter.formatEditUpdate(oldValue, composing), composing);

    final committed = formatter.formatEditUpdate(
      oldValue,
      composing.copyWith(composing: TextRange.empty),
    );
    expect(committed.text, '😀');
    expect(committed.text.length, 2);
    expect(committed.selection.extentOffset, 2);
    expect(committed.composing, TextRange.empty);
  });

  testWidgets('UTF-16 mode uses same count for multiline text', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(
          controller: controller,
          label: '추가 지침',
          maxLength: 8,
          lengthMetric: AppInputLengthMetric.utf16CodeUnits,
          multiline: true,
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), '한글\n😀');
    await tester.pump();
    expect(controller.text.length, 5);
    expect(find.text('3자 남음'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('leading and floating labels share a single field contract', (
    tester,
  ) async {
    final leading = TextEditingController();
    final floating = TextEditingController();
    addTearDown(leading.dispose);
    addTearDown(floating.dispose);
    await tester.pumpWidget(
      host(
        Column(
          children: [
            AppLabeledInput(
              controller: leading,
              label: '왼쪽 라벨',
              layout: AppInputLabelLayout.leading,
            ),
            const SizedBox(height: 22),
            AppLabeledInput(
              controller: floating,
              label: '플로팅 라벨',
              layout: AppInputLabelLayout.floating,
            ),
          ],
        ),
      ),
    );
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('왼쪽 라벨'), findsOneWidget);
    expect(find.text('플로팅 라벨'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '12');
    await tester.pump();
    expect(find.text('198자 남음'), findsOneWidget);
  });

  testWidgets(
    'floating text label animates up on focus and back when cleared',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        host(
          AppLabeledInput(
            controller: controller,
            label: '프로젝트 이름',
            hint: '중복되면 안 되는 안내문',
            layout: AppInputLabelLayout.floating,
          ),
        ),
      );
      final field = find.byType(TextField);
      final label = find.text('프로젝트 이름');
      final decoration = tester.widget<TextField>(field).decoration!;
      expect(decoration.labelText, '프로젝트 이름');
      expect(decoration.hintText, isNull);
      expect(decoration.floatingLabelBehavior, FloatingLabelBehavior.auto);
      expect(find.text('중복되면 안 되는 안내문'), findsNothing);
      double labelY() => tester.getTopLeft(label).dy;

      await tester.pumpAndSettle();
      final idleY = labelY();
      await tester.tap(field);
      await tester.pumpAndSettle();
      final focusedY = labelY();
      expect(focusedY, lessThan(idleY - 7));

      await tester.enterText(field, '기획안');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      expect(labelY(), closeTo(focusedY, 2));
      controller.clear();
      await tester.pumpAndSettle();
      expect(labelY(), closeTo(idleY, 2));
    },
  );

  testWidgets('default input layout floats; prefilled data starts on border', (
    tester,
  ) async {
    final controller = TextEditingController(text: '기존 프로젝트');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(AppLabeledInput(controller: controller, label: '프로젝트 이름')),
    );
    expect(
      tester.widget<AppLabeledInput>(find.byType(AppLabeledInput)).layout,
      AppInputLabelLayout.floating,
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.decoration!.labelText, '프로젝트 이름');
    expect(field.decoration!.hintText, isNull);
    expect(find.text('기존 프로젝트'), findsOneWidget);
  });

  testWidgets(
    'input and select use a single integrated focused outline border',
    (tester) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        host(
          Column(
            children: [
              AppLabeledInput(controller: controller, label: '프로젝트 이름'),
              AppLabeledSelect<String>(
                label: '정렬 기준',
                items: const [
                  DropdownMenuItem(value: '최신순', child: Text('최신순')),
                ],
                value: null,
                onChanged: (_) {},
              ),
              AppCupertinoDateField(
                label: '마감일',
                value: DateTime(2026, 11, 12),
                onChanged: (_) {},
              ),
            ],
          ),
        ),
      );
      final input = tester.widget<TextField>(find.byType(TextField));
      final select = tester.widget<DropdownButtonFormField<String>>(
        find.byType(DropdownButtonFormField<String>),
      );
      final date = tester.widget<InputDecorator>(
        find.descendant(
          of: find.byType(AppCupertinoDateField),
          matching: find.byType(InputDecorator),
        ),
      );
      for (final decoration in [
        input.decoration!,
        select.decoration,
        date.decoration,
      ]) {
        final normal = decoration.enabledBorder! as OutlineInputBorder;
        final focused = decoration.focusedBorder! as OutlineInputBorder;
        expect(normal.borderSide.width, 1);
        expect(focused.borderSide.width, 2);
        expect(focused.borderRadius, normal.borderRadius);
        expect(focused.borderSide.color, AppNeutralTokens.text);
      }
      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('floating multiline keeps label separate from remaining count', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(
          controller: controller,
          label: '필요한 내용을 입력하세요',
          layout: AppInputLabelLayout.floating,
          multiline: true,
        ),
      ),
    );
    final field = find.byType(TextField);
    expect(
      tester.widget<TextField>(field).decoration!.labelText,
      '필요한 내용을 입력하세요',
    );
    final idleY = tester.getTopLeft(find.text('필요한 내용을 입력하세요')).dy;
    await tester.tap(field);
    await tester.pumpAndSettle();
    expect(
      tester.getTopLeft(find.text('필요한 내용을 입력하세요')).dy,
      lessThan(idleY - 7),
    );
    await tester.enterText(field, '내용');
    await tester.pumpAndSettle();
    expect(find.text('198자 남음'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('multiline remaining count is inside the field', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppLabeledInput(controller: controller, label: '설명', multiline: true),
      ),
    );
    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.maxLines, 5);
    expect(textField.minLines, 3);
    await tester.enterText(find.byType(TextField), '내용');
    await tester.pump();
    expect(find.text('198자 남음'), findsOneWidget);
    expect(
      find.ancestor(of: find.text('198자 남음'), matching: find.byType(Stack)),
      findsOneWidget,
    );
  });

  testWidgets('dropdown layouts use one select and report selected values', (
    tester,
  ) async {
    String? selected = '최신순';
    final options = ['최신순', '이름순', '완료순']
        .map((value) => DropdownMenuItem(value: value, child: Text(value)))
        .toList();
    await tester.pumpWidget(
      host(
        StatefulBuilder(
          builder: (context, setState) => AppLabeledSelect<String>(
            label: '정렬 기준',
            layout: AppInputLabelLayout.floating,
            items: options,
            value: selected,
            onChanged: (value) => setState(() => selected = value),
          ),
        ),
      ),
    );
    expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('이름순').last);
    await tester.pumpAndSettle();
    expect(selected, '이름순');
  });

  testWidgets('floating dropdown shows one label without a duplicate hint', (
    tester,
  ) async {
    String? chosen;
    final items = ['최신순', '이름순']
        .map((value) => DropdownMenuItem(value: value, child: Text(value)))
        .toList();
    await tester.pumpWidget(
      host(
        StatefulBuilder(
          builder: (context, setState) => AppLabeledSelect<String>(
            label: '정렬 기준',
            hint: '중복 힌트',
            layout: AppInputLabelLayout.floating,
            items: items,
            value: chosen,
            onChanged: (value) => setState(() => chosen = value),
          ),
        ),
      ),
    );
    final dropdown = find.byType(DropdownButtonFormField<String>);
    final decoration = tester
        .widget<DropdownButtonFormField<String>>(dropdown)
        .decoration;
    expect(decoration.labelText, '정렬 기준');
    expect(decoration.hintText, isNull);
    expect(decoration.floatingLabelBehavior, FloatingLabelBehavior.auto);
    expect(find.text('중복 힌트'), findsNothing);
    final idleY = tester.getTopLeft(find.text('정렬 기준')).dy;
    await tester.tap(dropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('이름순').last);
    await tester.pumpAndSettle();
    expect(chosen, '이름순');
    expect(tester.getTopLeft(find.text('정렬 기준')).dy, lessThan(idleY - 7));
  });

  testWidgets('default dropdown layout floats with a preselected value', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        AppLabeledSelect<String>(
          label: '정렬 기준',
          value: '최신순',
          items: const [DropdownMenuItem(value: '최신순', child: Text('최신순'))],
          onChanged: (_) {},
        ),
      ),
    );
    expect(
      tester
          .widget<AppLabeledSelect<String>>(
            find.byType(AppLabeledSelect<String>),
          )
          .layout,
      AppInputLabelLayout.floating,
    );
    expect(
      tester
          .widget<DropdownButtonFormField<String>>(
            find.byType(DropdownButtonFormField<String>),
          )
          .decoration
          .labelText,
      '정렬 기준',
    );
  });

  testWidgets('select reflects state resets initiated outside dropdown', (
    tester,
  ) async {
    var chosen = '최신순';
    final items = ['최신순', '이름순', '완료순']
        .map((value) => DropdownMenuItem(value: value, child: Text(value)))
        .toList();
    await tester.pumpWidget(
      host(
        StatefulBuilder(
          builder: (context, setState) => Column(
            children: [
              AppLabeledSelect<String>(
                label: '정렬 기준',
                items: items,
                value: chosen,
                onChanged: (value) => setState(() => chosen = value!),
              ),
              TextButton(
                onPressed: () => setState(() => chosen = '완료순'),
                child: const Text('외부 변경'),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('외부 변경'));
    await tester.pumpAndSettle();
    final field = tester.widget<DropdownButtonFormField<String>>(
      find.byType(DropdownButtonFormField<String>),
    );
    expect(field.initialValue, '완료순');
    expect(find.text('완료순'), findsWidgets);
  });

  testWidgets('Cupertino date picker opens and confirms controlled date', (
    tester,
  ) async {
    DateTime? date = DateTime(2026, 11, 12);
    await tester.pumpWidget(
      host(
        StatefulBuilder(
          builder: (context, setState) => AppCupertinoDateField(
            label: '마감일',
            value: date,
            onChanged: (value) => setState(() => date = value),
          ),
        ),
      ),
    );
    await tester.tap(find.text('2026년 11월 12일'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoDatePicker), findsOneWidget);
    await tester.tap(find.text('확인').last);
    await tester.pumpAndSettle();
    expect(date, DateTime(2026, 11, 12));
    expect(find.byType(CupertinoDatePicker), findsNothing);
  });

  testWidgets(
    'empty date shows placeholder inside and floats during selection',
    (tester) async {
      DateTime? date;
      await tester.pumpWidget(
        host(
          StatefulBuilder(
            builder: (context, setState) => AppCupertinoDateField(
              label: '마감일',
              value: date,
              onChanged: (newDate) => setState(() => date = newDate),
            ),
          ),
        ),
      );
      expect(find.text('날짜 선택'), findsNothing);
      final label = find.text('마감일');
      final idleY = tester.getTopLeft(label).dy;
      await tester.tap(
        find.descendant(
          of: find.byType(AppCupertinoDateField),
          matching: find.byType(TextButton),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(label).dy, lessThan(idleY - 7));
      await tester.tap(find.text('확인').last);
      await tester.pumpAndSettle();
      expect(date, isNotNull);
      expect(tester.getTopLeft(label).dy, lessThan(idleY - 7));
    },
  );

  testWidgets('file drop area remains callback-driven', (tester) async {
    var picked = 0;
    var dropped = '';
    await tester.pumpWidget(
      host(
        AppFileDropArea(
          onPick: () => picked++,
          onDroppedName: (value) => dropped = value,
        ),
      ),
    );
    await tester.tap(find.text('파일을 여기에 놓으세요'));
    expect(picked, 1);
    expect(dropped, isEmpty);
  });

  testWidgets('number and dot pagination send precise page selections', (
    tester,
  ) async {
    var numeric = 3;
    var dots = 2;
    await tester.pumpWidget(
      host(
        StatefulBuilder(
          builder: (context, setState) => Column(
            children: [
              AppNumberPagination(
                page: numeric,
                pageCount: 1124,
                onPageSelected: (value) => setState(() => numeric = value),
              ),
              AppDotPagination(
                page: dots,
                pageCount: 5,
                onPageSelected: (value) => setState(() => dots = value),
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('1124'), findsOneWidget);
    expect(find.text('…'), findsOneWidget);
    await tester.tap(find.text('4'));
    await tester.pump();
    expect(numeric, 4);
    await tester.tap(
      find
          .descendant(
            of: find.byType(AppDotPagination),
            matching: find.byType(TextButton),
          )
          .at(3),
    );
    await tester.pump();
    expect(dots, 4);
  });

  testWidgets('Flutter numbered pager mirrors web first/previous/jump/last', (
    tester,
  ) async {
    var current = 1;
    await tester.pumpWidget(
      host(
        StatefulBuilder(
          builder: (context, setState) => AppNumberPagination(
            page: current,
            pageCount: 123,
            onPageSelected: (value) => setState(() => current = value),
          ),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('pagination-first')), findsOneWidget);
    expect(find.byKey(const ValueKey('pagination-previous')), findsOneWidget);
    expect(find.byKey(const ValueKey('pagination-next')), findsOneWidget);
    expect(find.byKey(const ValueKey('pagination-last')), findsOneWidget);
    expect(
      tester
          .widget<TextButton>(find.byKey(const ValueKey('pagination-first')))
          .onPressed,
      isNull,
    );
    final firstHit = tester.getSize(
      find.byKey(const ValueKey('pagination-first')),
    );
    expect(firstHit.width, greaterThanOrEqualTo(44));
    expect(firstHit.height, greaterThanOrEqualTo(44));
    await tester.ensureVisible(find.byKey(const ValueKey('pagination-last')));
    await tester.tap(find.byKey(const ValueKey('pagination-last')));
    await tester.pumpAndSettle();
    expect(current, 123);
    await tester.ensureVisible(find.byKey(const ValueKey('pagination-first')));
    await tester.tap(find.byKey(const ValueKey('pagination-first')));
    await tester.pumpAndSettle();
    expect(current, 1);
    await tester.ensureVisible(find.text('…').first);
    await tester.tap(find.text('…').first);
    await tester.pumpAndSettle();
    expect(current, 11);
    await tester.ensureVisible(
      find.byKey(const ValueKey('pagination-previous')),
    );
    await tester.tap(find.byKey(const ValueKey('pagination-previous')));
    await tester.pumpAndSettle();
    expect(current, 10);
    await tester.ensureVisible(find.byKey(const ValueKey('pagination-next')));
    await tester.tap(find.byKey(const ValueKey('pagination-next')));
    await tester.pumpAndSettle();
    expect(current, 11);
    expect(tester.takeException(), isNull);
  });
}
