import 'dart:math' as math;

/// Reserved source-space widths for an app header's leading/trailing actions.
/// The caller owns text measurement, typography, and button construction.
class AppHeaderSlotGeometry {
  const AppHeaderSlotGeometry({required this.leading, required this.trailing});

  final double leading;
  final double trailing;

  /// Preserve the legacy minimum-title contract when measuredTitleWidth is
  /// omitted. A measured title opts into true centering only if both
  /// symmetric reserves fit; otherwise use the actual action interval.
  static AppHeaderSlotGeometry resolve({
    required double availableWidth,
    required double slotWidth,
    required double actionGap,
    required int actionCount,
    required double minimumTitleWidth,
    required bool hasLeading,
    double? leadingWidth,
    double? measuredTitleWidth,
  }) {
    assert(actionCount >= 0);
    final actionWidth = actionCount == 0
        ? slotWidth
        : actionCount * slotWidth + (actionCount - 1) * actionGap;
    final balanced = math.max(slotWidth, actionWidth);
    final canBalance = balanced * 2 + minimumTitleWidth <= availableWidth;
    if (measuredTitleWidth == null) {
      return AppHeaderSlotGeometry(
        leading:
            leadingWidth ??
            (canBalance ? balanced : (hasLeading ? slotWidth : 0.0)),
        trailing: actionWidth,
      );
    }
    final left = leadingWidth ?? (hasLeading ? slotWidth : 0.0);
    final right = actionCount == 0 ? 0.0 : actionWidth;
    final symmetric = math.max(left, right);
    if (availableWidth - 2 * symmetric >= measuredTitleWidth) {
      return AppHeaderSlotGeometry(leading: symmetric, trailing: symmetric);
    }
    return AppHeaderSlotGeometry(leading: left, trailing: right);
  }
}
