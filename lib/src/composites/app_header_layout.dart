import 'package:flutter/widgets.dart';
import '../atoms/app_text.dart';

/// Extracted from the actively used AppHeader geometry.
class AppHeaderLayout extends StatelessWidget {
  const AppHeaderLayout({
    super.key,
    this.leading,
    this.title,
    this.trailing,
    this.titleStyle,
    this.slotWidth = 48,
    this.horizontalPadding = 20,
    this.verticalPadding = 12,
  });

  final Widget? leading;
  final String? title;
  final Widget? trailing;
  final TextStyle? titleStyle;
  final double slotWidth;
  final double horizontalPadding;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Row(
        children: [
          SizedBox(width: slotWidth, child: leading),
          Expanded(
            child: Center(
              child: title == null
                  ? const SizedBox.shrink()
                  : AppText(
                      title!,
                      style: titleStyle,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
            ),
          ),
          SizedBox(width: slotWidth, child: trailing),
        ],
      ),
    ),
  );
}
