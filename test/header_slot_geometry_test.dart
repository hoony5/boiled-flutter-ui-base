import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/runtime.dart';

void main() {
  AppHeaderSlotGeometry slots(
    double width, {
    double? titleWidth,
    int actions = 3,
    bool leading = true,
    double? explicit,
  }) => AppHeaderSlotGeometry.resolve(
    availableWidth: width,
    slotWidth: 48,
    actionGap: 8,
    actionCount: actions,
    minimumTitleWidth: 96,
    hasLeading: leading,
    leadingWidth: explicit,
    measuredTitleWidth: titleWidth,
  );
  test('measured title keeps true center when both reserves fit', () {
    final result = slots(600, titleWidth: 120);
    expect(result.leading, 160);
    expect(result.trailing, 160);
  });
  test('narrow header preserves actual action interval and title font', () {
    final result = slots(328, titleWidth: 120);
    expect(result.leading, 48);
    expect(result.trailing, 160);
  });
  test('legacy balance and explicit leading reservation remain unchanged', () {
    expect(slots(600).leading, 160);
    expect(slots(328).leading, 48);
    expect(slots(328, explicit: 80).leading, 80);
    expect(slots(328, titleWidth: 120, actions: 0, leading: false).trailing, 0);
  });
}
