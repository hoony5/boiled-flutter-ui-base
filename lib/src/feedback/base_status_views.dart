import 'package:flutter/widgets.dart';

import '../atoms/app_text.dart';

/// Pure view: loading/empty/error content. App owns error text mapping.
class BaseEmptyView extends StatelessWidget {
  const BaseEmptyView({super.key, required this.message, this.style});
  final String message;
  final TextStyle? style;
  @override
  Widget build(BuildContext context) => Center(
    child: AppText(message, style: style, textAlign: TextAlign.center),
  );
}

class BaseErrorView extends StatelessWidget {
  const BaseErrorView({
    super.key,
    required this.title,
    required this.message,
    required this.retry,
    required this.onRetry,
    this.titleStyle,
    this.messageStyle,
    this.spacing = 12,
    this.padding = const EdgeInsets.all(24),
  });
  final String title;
  final String message;
  final Widget retry;
  final VoidCallback onRetry;
  final TextStyle? titleStyle;
  final TextStyle? messageStyle;
  final double spacing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: padding,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(title, style: titleStyle, textAlign: TextAlign.center),
            SizedBox(height: spacing),
            AppText(message, style: messageStyle, textAlign: TextAlign.center),
            SizedBox(height: spacing),
            retry,
          ],
        ),
      ),
    ),
  );
}
