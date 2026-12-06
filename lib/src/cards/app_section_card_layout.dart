import 'package:flutter/widgets.dart';
import '../atoms/app_text.dart';

/// AppSectionCard's reusable slot/layout region. Card decoration stays in AppCardFrame.
class AppSectionCardLayout extends StatelessWidget {
  const AppSectionCardLayout({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.trailing,
    this.titleStyle,
    this.subtitleStyle,
    this.contentGap = 16,
    this.subtitleGap = 4,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final double contentGap;
  final double subtitleGap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Row(
        children: <Widget>[
          Expanded(child: AppText(title, style: titleStyle)),
          ?trailing,
        ],
      ),
      if (subtitle != null) ...<Widget>[
        SizedBox(height: subtitleGap),
        AppText(subtitle!, style: subtitleStyle),
      ],
      SizedBox(height: contentGap),
      child,
    ],
  );
}
