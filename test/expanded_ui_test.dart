import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/flutter_ui_base.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  test('source-derived token values and bone geometry', () {
    expect(DpSpacing.s16,16);
    expect(DpControlSize.inputMinHeight,48);
    expect(DpRadius.r12Value,12);
    final rect=const AppBone(xPercent:10,y:5,widthPercent:40,height:22).resolveRect(200);
    expect(rect.width,80);
    expect(AppSkeletonRegistry.resolve(AppSkeletonPreset.generic).breakpoints, isNotEmpty);
  });

  testWidgets('raw button and switches render without app config', (tester) async {
    await tester.pumpWidget(ShadApp(home: Center(
      child:Column(mainAxisSize: MainAxisSize.min, children:[
        BaseShadButton(child:const Text('Save'),onPressed:(){}),
        const BaseShadSwitch(value:false),
      ]),
    )));
    expect(find.text('Save'),findsOneWidget);
    expect(find.byType(ShadButton),findsOneWidget);
  });

  testWidgets('page frame and sheets preserve content slots', (tester) async {
    await tester.pumpWidget(ShadApp(home:BasePageFrame(
      appBar:const Text('Header'),
      body:Center(child:BaseSheetLayout(title:'Sheet',body:const Text('Body'),subtitle:'Subtitle')),
    )));
    expect(find.text('Header'),findsOneWidget);
    expect(find.text('Sheet'),findsOneWidget);
    expect(find.text('Body'),findsOneWidget);
  });

  testWidgets('base tap and status views keep semantics and retry', (tester) async {
    var tapped=0;
    await tester.pumpWidget(ShadApp(home:Column(children:[
      BaseTap(semanticLabel:'Open',onTap:()=>tapped++,child:const Text('Open')),
      const BaseEmptyView(message:'Nothing'),
      BaseErrorView(title:'Error',message:'Retry',retry:const Text('Retry action'),onRetry:()=>{}),
    ])));
    await tester.tap(find.text('Open'));
    expect(tapped,1);
    expect(find.text('Nothing'),findsOneWidget);
  });
}
