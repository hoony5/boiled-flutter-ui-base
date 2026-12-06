import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';



/// Defers hit testing to the surface, so 24px controls retain their layout but
/// accept taps in a 48px region. Actual controls win; overlapping margins use
/// the closest centre. Each route/sheet owns a separate scope.
class AppTouchTargetScope extends StatefulWidget {
  const AppTouchTargetScope({required this.child, super.key});
  final Widget child;
  @override
  State<AppTouchTargetScope> createState() => _AppTouchTargetScopeState();
}

class _AppTouchTargetScopeState extends State<AppTouchTargetScope> {
  final registry = _TouchRegistry();
  @override
  Widget build(BuildContext context) => _TouchSurface(
    registry: registry,
    child: _TouchScope(registry: registry, child: widget.child),
  );
}

class _TouchRegistry {
  final targets = <_RenderTouchTarget>{};
}

class _TouchScope extends InheritedWidget {
  const _TouchScope({required this.registry, required super.child});
  final _TouchRegistry registry;
  @override
  bool updateShouldNotify(_TouchScope oldWidget) =>
      registry != oldWidget.registry;
}

class AppExpandedTapArea extends StatelessWidget {
  const AppExpandedTapArea({
    required this.child,
    this.enabled = true,
    super.key,
  });
  final Widget child;
  final bool enabled;
  @override
  Widget build(BuildContext context) {
    final registry = context
        .dependOnInheritedWidgetOfExactType<_TouchScope>()
        ?.registry;
    if (registry == null) return child;
    return _TouchMarker(registry: registry, enabled: enabled, child: child);
  }
}

class _TouchMarker extends SingleChildRenderObjectWidget {
  const _TouchMarker({
    required this.registry,
    required this.enabled,
    required super.child,
  });
  final _TouchRegistry registry;
  final bool enabled;
  @override
  _RenderTouchTarget createRenderObject(BuildContext context) =>
      _RenderTouchTarget(registry, enabled);
  @override
  void updateRenderObject(
    BuildContext context,
    _RenderTouchTarget renderObject,
  ) {
    renderObject.registry.targets.remove(renderObject);
    renderObject
      ..registry = registry
      ..enabled = enabled;
    if (renderObject.attached) registry.targets.add(renderObject);
  }
}

class _RenderTouchTarget extends RenderProxyBox {
  _RenderTouchTarget(this.registry, this.enabled);
  _TouchRegistry registry;
  bool enabled;
  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    registry.targets.add(this);
  }

  @override
  void detach() {
    registry.targets.remove(this);
    super.detach();
  }
}

class _TouchSurface extends SingleChildRenderObjectWidget {
  const _TouchSurface({required this.registry, required super.child});
  final _TouchRegistry registry;
  @override
  _RenderTouchSurface createRenderObject(BuildContext context) =>
      _RenderTouchSurface(registry);
}

class _RenderTouchSurface extends RenderProxyBox {
  _RenderTouchSurface(this.registry);
  final _TouchRegistry registry;
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    final normal = BoxHitTestResult();
    super.hitTest(normal, position: position);
    if (!size.contains(position) ||
        normal.path.any((e) => e.target is RenderEditable)) {
      return super.hitTest(result, position: position);
    }
    final normalMarkers = normal.path
        .map((e) => e.target)
        .whereType<_RenderTouchTarget>()
        .toSet();
    final candidates = <(_RenderTouchTarget, Rect)>[];
    for (final target in registry.targets) {
      if (!target.attached ||
          !target.hasSize ||
          !target.enabled ||
          target.size.isEmpty) {
        continue;
      }
      final rect = MatrixUtils.transformRect(
        target.getTransformTo(this),
        Offset.zero & target.size,
      );
      final expanded = Rect.fromCenter(
        center: rect.center,
        width: rect.width < 48.0
            ? 48.0
            : rect.width,
        height: rect.height < 48.0
            ? 48.0
            : rect.height,
      );
      if (!expanded.contains(position)) continue;
      // A direct hit on a sibling must never be stolen by an expanded margin.
      if (normalMarkers.isNotEmpty && !normalMarkers.contains(target)) {
        RenderObject? ancestor = target.parent;
        var insideNormal = false;
        while (ancestor != null && ancestor != this) {
          if (normalMarkers.contains(ancestor)) insideNormal = true;
          ancestor = ancestor.parent;
        }
        if (!insideNormal) continue;
      }
      if (_clipped(target, position)) continue;
      candidates.add((target, rect));
    }
    candidates.sort(
      (a, b) => (a.$2.center - position).distanceSquared.compareTo(
        (b.$2.center - position).distanceSquared,
      ),
    );
    for (final candidate in candidates) {
      if (candidate.$2.contains(position)) break;
      final expandedHit = BoxHitTestResult();
      if (super.hitTest(expandedHit, position: candidate.$2.center) &&
          expandedHit.path.any((e) => identical(e.target, candidate.$1))) {
        return super.hitTest(result, position: candidate.$2.center);
      }
    }
    return super.hitTest(result, position: position);
  }

  bool _clipped(RenderObject target, Offset position) {
    final global = localToGlobal(position);
    RenderObject child = target;
    RenderObject? parent = child.parent;
    while (parent != null && parent != this) {
      if (parent is RenderOffstage && parent.offstage) return true;
      if (parent is RenderIgnorePointer && parent.ignoring) return true;
      // Rounded control surfaces clip their paint, not their touch margin.
      // Scroll viewports and page clips still bound the interactive region.
      if (parent is RenderBox &&
          (parent is RenderAbstractViewport || parent is RenderClipRect)) {
        final clip = parent.describeApproximatePaintClip(child);
        final probe = parent is RenderAbstractViewport && target is RenderBox
            ? target.localToGlobal(target.size.center(Offset.zero))
            : global;
        if (clip != null && !clip.contains(parent.globalToLocal(probe))) {
          return true;
        }
      }
      child = parent;
      parent = parent.parent;
    }
    return false;
  }
}
