import 'package:flutter/widgets.dart';

import '../tokens/app_neutral_tokens.dart';

/// Stable-sized fallback. The host supplies localized text and brand colors.
class BaseImageFallback extends StatelessWidget {
  const BaseImageFallback({
    this.width,
    this.height,
    this.label = 'Image unavailable',
    this.color = AppNeutralTokens.canvas,
    super.key,
  });

  final double? width, height;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    image: true,
    child: SizedBox(
      width: width,
      height: height,
      child: ColoredBox(color: color),
    ),
  );
}
