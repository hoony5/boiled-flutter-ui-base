import 'package:flutter/widgets.dart';

/// Product-agnostic page chrome taken from AppPageScaffold's final layout.
/// Safe-area, session/navigation policy, adaptive geometry and colors are inputs.
class BasePageFrame extends StatelessWidget {
  const BasePageFrame({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.backgroundColor = const Color(0xFFFFFFFF),
    this.bodyPadding = EdgeInsets.zero,
    this.fabRight = 16,
    this.fabBottom = 16,
  });
  final Widget body;
  final Widget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final Color backgroundColor;
  final EdgeInsetsGeometry bodyPadding;
  final double fabRight;
  final double fabBottom;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color:backgroundColor,
    child:Stack(
      children:<Widget>[
        Positioned.fill(
          child:Column(children:[
            ?appBar,
            Expanded(
              child:ClipRect(
                key:const ValueKey('app-page-body-clip'),
                child:Padding(
                  key:const ValueKey('app-page-body-padding'),
                  padding:bodyPadding,
                  child:body,
                ),
              ),
            ),
            ?bottomNavigationBar,
          ]),
        ),
        if (floatingActionButton case final fab?)
          Positioned(
            right:fabRight,
            bottom:fabBottom,
            child:SafeArea(top:false,child:fab),
          ),
      ],
    ),
  );
}
