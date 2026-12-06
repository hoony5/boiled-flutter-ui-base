import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

/// Owns loading and picture disposal. Some vector loaders leave detached error
/// futures; the zone is confined to this load and returns failures to this view.
class AppVectorImage extends StatefulWidget {
  const AppVectorImage({
    required this.loader,
    required this.fallback,
    this.placeholder,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.color,
    super.key,
  });
  final BytesLoader loader;
  final Widget fallback;
  final Widget? placeholder;
  final double? width, height;
  final BoxFit fit;
  final AlignmentGeometry alignment;
  final Color? color;
  @override
  State<AppVectorImage> createState() => _AppVectorImageState();
}

class _AppVectorImageState extends State<AppVectorImage> {
  Object? _key;
  PictureInfo? _picture;
  int _generation = 0;
  bool _failed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  @override
  void didUpdateWidget(AppVectorImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    _load();
  }

  void _load() {
    final key = widget.loader.cacheKey(context);
    if (_key == key) return;
    _key = key;
    final generation = ++_generation;
    _picture?.picture.dispose();
    _picture = null;
    _failed = false;
    final result = Completer<PictureInfo>();
    void failed(Object error, StackTrace stack) {
      if (!result.isCompleted) result.completeError(error, stack);
    }

    // Subscribe before starting so synchronous loader failures are handled too.
    unawaited(
      result.future.then<void>(
        (picture) {
          if (!mounted || generation != _generation) {
            picture.picture.dispose();
            return;
          }
          setState(() => _picture = picture);
        },
        onError: (Object _, StackTrace _) {
          if (mounted && generation == _generation) {
            setState(() => _failed = true);
          }
        },
      ),
    );
    runZonedGuarded(() async {
      try {
        final picture = await vg.loadPicture(widget.loader, context);
        if (!result.isCompleted) {
          result.complete(picture);
        } else {
          picture.picture.dispose();
        }
      } catch (error, stack) {
        failed(error, stack);
      }
    }, failed);
  }

  @override
  void dispose() {
    _generation++;
    _picture?.picture.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final picture = _picture;
    if (_failed) return widget.fallback;
    if (picture == null) {
      return widget.placeholder ??
          SizedBox(width: widget.width, height: widget.height);
    }
    Widget painted = CustomPaint(
      size: picture.size,
      painter: _VectorPainter(picture),
    );
    if (widget.color != null) {
      painted = ColorFiltered(
        colorFilter: ColorFilter.mode(widget.color!, BlendMode.srcIn),
        child: painted,
      );
    }
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: FittedBox(
        fit: widget.fit,
        alignment: widget.alignment,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: picture.size.width,
          height: picture.size.height,
          child: painted,
        ),
      ),
    );
  }
}

class _VectorPainter extends CustomPainter {
  const _VectorPainter(this.info);
  final PictureInfo info;
  @override
  void paint(Canvas canvas, Size size) => canvas.drawPicture(info.picture);
  @override
  bool shouldRepaint(_VectorPainter oldDelegate) => oldDelegate.info != info;
}
