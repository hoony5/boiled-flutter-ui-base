import 'package:flutter/widgets.dart';
import 'package:readmore/readmore.dart';

/// Text retains its source font. Ellipsis is an explicit preview policy only.
class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    this.style,
    this.fontFamily,
    this.textAlign,
    this.maxLines,
    this.minFontSize,
    this.overflow,
    this.isExpandable = false,
  }) : textSpan = null;

  const AppText.rich(
    TextSpan this.textSpan, {
    super.key,
    this.style,
    this.fontFamily,
    this.textAlign,
    this.maxLines,
    this.minFontSize,
    this.overflow,
  }) : text = '',
       isExpandable = false;

  final String text;
  final TextSpan? textSpan;
  final TextStyle? style;
  final String? fontFamily;
  final TextAlign? textAlign;
  final int? maxLines;
  final double? minFontSize;
  final TextOverflow? overflow;
  final bool isExpandable;

  @override
  Widget build(BuildContext context) {
    final resolvedStyle = (style ?? DefaultTextStyle.of(context).style)
        .copyWith(fontFamily: fontFamily);
    if (isExpandable) {
      return ReadMoreText(
        text,
        trimMode: TrimMode.Line,
        trimLines: maxLines ?? 2,
        colorClickableText: resolvedStyle.color ?? const Color(0xFF000000),
        trimCollapsedText: ' 더보기...',
        trimExpandedText: ' 접기',
        style: resolvedStyle,
        textAlign: textAlign,
      );
    }

    final resolvedOverflow = overflow ?? TextOverflow.clip;
    final span = textSpan;
    final Widget content = span != null
        ? Text.rich(
            span,
            style: resolvedStyle,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: resolvedOverflow,
            softWrap: maxLines != 1,
          )
        : Text(
            text,
            style: resolvedStyle,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: resolvedOverflow,
            softWrap: maxLines != 1,
          );
    // Expand intrinsically first, then scroll within an unavoidable width cap.
    if (maxLines == 1 && overflow == null) {
      return SingleChildScrollView(
        primary: false,
        scrollDirection: Axis.horizontal,
        child: content,
      );
    }
    return content;
  }
}
