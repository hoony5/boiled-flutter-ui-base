import 'package:flutter/widgets.dart';

/// Reusable content region of the actively used AppEntryPageLayout pattern.
/// The application keeps responsibility for routing and page chrome.
class AppEntryContent extends StatelessWidget {
  const AppEntryContent({
    super.key,
    required this.title,
    required this.body,
    this.description,
    this.titleStyle,
    this.descriptionStyle,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    this.maxWidth = 520,
    this.descriptionGap = 12,
    this.bodyGap = 30,
  });

  final String title;
  final String? description;
  final Widget body;
  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;
  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final double descriptionGap;
  final double bodyGap;

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: ListView(
          padding: padding,
          children: [
            Text(title, textAlign: TextAlign.center, style: titleStyle),
            if (description != null) ...[
              SizedBox(height: descriptionGap),
              Text(description!, textAlign: TextAlign.center, style: descriptionStyle),
            ],
            SizedBox(height: bodyGap),
            body,
          ],
        ),
      ),
    ),
  );
}
