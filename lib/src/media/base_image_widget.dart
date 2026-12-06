import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vector_graphics/vector_graphics.dart';

import 'base_image_fallback.dart';
import 'app_vector_image.dart';

enum AppImageType { svgAsset, svgNetwork, rasterAsset, rasterNetwork }

class BaseImageWidget extends StatelessWidget {
  const BaseImageWidget({
    super.key,
    this.type = AppImageType.rasterAsset,
    required this.path,
    this.width,
    this.height,
    this.fit,
    this.alignment = Alignment.center,
    this.color,
    this.colorBlendMode,
    this.placeholder,
    this.errorWidget,
    this.imageOffset = Offset.zero,
    this.imageScale = 1,
  }) : assert(imageScale > 0);

  final AppImageType type;
  final String path;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final AlignmentGeometry alignment;
  final Color? color;
  final BlendMode? colorBlendMode;
  final Widget? placeholder;
  final Widget? errorWidget;
  final Offset imageOffset;
  final double imageScale;

  @override
  Widget build(BuildContext context) {
    final normalizedPath = path.trim();
    final resolvedErrorWidget = errorWidget ?? buildFallback(context);
    if (normalizedPath.isEmpty) {
      return resolvedErrorWidget;
    }
    if (type == AppImageType.rasterNetwork || type == AppImageType.svgNetwork) {
      final uri = Uri.tryParse(normalizedPath);
      if (uri == null ||
          uri.host.isEmpty ||
          (uri.scheme != 'http' && uri.scheme != 'https')) {
        return resolvedErrorWidget;
      }
    }

    switch (type) {
      case AppImageType.svgAsset:
      case AppImageType.svgNetwork:
        final network = type == AppImageType.svgNetwork;
        final encoded = (Uri.tryParse(normalizedPath)?.path ?? normalizedPath)
            .toLowerCase()
            .endsWith('.vg');
        final BytesLoader loader = encoded
            ? (network
                  ? NetworkBytesLoader(Uri.parse(normalizedPath))
                  : AssetBytesLoader(normalizedPath))
            : (network
                  ? SvgNetworkLoader(normalizedPath)
                  : SvgAssetLoader(normalizedPath));
        return transform(
          AppVectorImage(
            loader: loader,
            fallback: resolvedErrorWidget,
            placeholder: placeholder,
            width: width,
            height: height,
            fit: fit ?? BoxFit.contain,
            alignment: alignment,
            color: color,
          ),
        );
      case AppImageType.rasterAsset:
        return transform(
          Image.asset(
            normalizedPath,
            width: width,
            height: height,
            fit: fit,
            alignment: alignment,
            color: color,
            colorBlendMode: colorBlendMode,
            errorBuilder: (context, error, stack) => resolvedErrorWidget,
          ),
        );
      case AppImageType.rasterNetwork:
        return transform(
          buildRasterNetwork(context, normalizedPath, resolvedErrorWidget),
        );
    }
  }

  Widget transform(Widget child) => applyImageViewportTransform(
    child,
    offset: imageOffset,
    scale: imageScale,
  );

  Widget buildFallback(BuildContext context) =>
      BaseImageFallback(width: width, height: height);

  /// The host may supply its own cached network renderer. This module owns
  /// neither cache initialization nor persistence.
  Widget buildRasterNetwork(
    BuildContext context,
    String url,
    Widget fallback,
  ) => Image.network(
    url,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    color: color,
    colorBlendMode: colorBlendMode,
    errorBuilder: (_, _, _) => fallback,
  );
}

/// Local image framing is independent of the global reference-fit scale.
/// The outer layout stays unchanged, and only the painted image is clipped.
Widget applyImageViewportTransform(
  Widget child, {
  Offset offset = Offset.zero,
  double scale = 1,
}) {
  if (offset == Offset.zero && scale == 1) return child;
  return ClipRect(
    child: Transform.translate(
      offset: offset,
      child: Transform.scale(scale: scale, child: child),
    ),
  );
}

AppImageType resolveImageType(String source) {
  final uri = Uri.tryParse(source.trim());
  final network =
      uri != null && (uri.scheme == 'https' || uri.scheme == 'http');
  final path = (uri?.path ?? source.trim()).toLowerCase();
  final svg = path.endsWith('.svg') || path.endsWith('.vg');
  return switch ((network, svg)) {
    (true, true) => AppImageType.svgNetwork,
    (true, false) => AppImageType.rasterNetwork,
    (false, true) => AppImageType.svgAsset,
    (false, false) => AppImageType.rasterAsset,
  };
}
