import 'dart:typed_data';

import 'package:flutter/widgets.dart';

import '../atoms/app_semantics.dart';
import 'base_image_widget.dart';
import 'base_image_fallback.dart';

class BaseMediaImage extends StatelessWidget {
  const BaseMediaImage({
    required String this.source,
    required this.semanticLabel,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    this.imageOffset = Offset.zero,
    this.imageScale = 1,
    this.errorWidget,
    super.key,
  }) : bytes = null,
       provider = null;

  const BaseMediaImage.memory({
    required Uint8List this.bytes,
    required this.semanticLabel,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    this.imageOffset = Offset.zero,
    this.imageScale = 1,
    this.errorWidget,
    super.key,
  }) : source = null,
       provider = null;

  const BaseMediaImage.provider({
    required ImageProvider<Object> this.provider,
    required this.semanticLabel,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    this.imageOffset = Offset.zero,
    this.imageScale = 1,
    this.errorWidget,
    super.key,
  }) : source = null,
       bytes = null;

  final String? source;
  final Uint8List? bytes;
  final ImageProvider<Object>? provider;
  final String semanticLabel;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final double? width;
  final double? height;
  final Offset imageOffset;
  final double imageScale;
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    final bytes = this.bytes;
    if (bytes != null || provider != null) {
      final image = Image(
        image: provider ?? MemoryImage(bytes!),
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        errorBuilder: (_, _, _) => errorWidget ?? buildFallback(context),
      );
      return AppSemantics.image(
        label: semanticLabel,
        child: applyImageViewportTransform(
          image,
          offset: imageOffset,
          scale: imageScale,
        ),
      );
    }
    final source = this.source!.trim();
    final type = resolveImageType(source);
    return AppSemantics.image(
      label: semanticLabel,
      child: buildSourceImage(context, source, type),
    );
  }

  Widget buildFallback(BuildContext context) =>
      BaseImageFallback(width: width, height: height);

  /// The host can retain its established asset/cache/error adapter.
  Widget buildSourceImage(
    BuildContext context,
    String source,
    AppImageType type,
  ) => BaseImageWidget(
    type: type,
    path: source,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    imageOffset: imageOffset,
    imageScale: imageScale,
    errorWidget: errorWidget ?? buildFallback(context),
  );
}
