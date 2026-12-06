import 'package:flutter/widgets.dart';

import '../atoms/app_text.dart';

/// Layout extracted from AppBottomSheetFrame.
/// App owns the route, overlay visibility, Navigator and localized actions.
class BaseSheetLayout extends StatelessWidget {
  const BaseSheetLayout({
    super.key,
    required this.body,
    this.title,
    this.header,
    this.subtitle,
    this.footer,
    this.titleStyle,
    this.subtitleStyle,
    this.headerTopGap = 16,
    this.horizontalPadding = 16,
    this.headerBottomGap = 12,
    this.subtitleGap = 4,
    this.maxHeightFactor = 0.9,
  }) : assert(title != null || header != null);

  final String? title;
  final Widget? header;
  final String? subtitle;
  final Widget body;
  final Widget? footer;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final double headerTopGap;
  final double horizontalPadding;
  final double headerBottomGap;
  final double subtitleGap;
  final double maxHeightFactor;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    key: const ValueKey('app-bottom-sheet-frame'),
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * maxHeightFactor,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding, headerTopGap, horizontalPadding, headerBottomGap,
          ),
          child: header ?? Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              AppText(title!, style:titleStyle, textAlign:TextAlign.center),
              if (subtitle case final text?) ...<Widget>[
                SizedBox(height:subtitleGap),
                AppText(text,style:subtitleStyle,textAlign:TextAlign.center),
              ],
            ],
          ),
        ),
        Flexible(child:body),
        ?footer,
      ],
    ),
  );
}
