import 'package:flutter/material.dart';

import '../tokens/app_neutral_tokens.dart';

/// Flutter/Web page-window contract. Null denotes a ten-page jump.
List<int?> visiblePaginationPages(int currentPage, int pageCount) {
  if (pageCount < 1 || currentPage < 1 || currentPage > pageCount) {
    throw RangeError('page must be between 1 and pageCount');
  }
  final visible = <int>{1, pageCount};
  if (pageCount <= 7) {
    for (var i = 1; i <= pageCount; i++) {
      visible.add(i);
    }
  } else {
    for (var i = currentPage - 1; i <= currentPage + 1; i++) {
      if (i >= 1 && i <= pageCount) visible.add(i);
    }
    if (currentPage <= 2) visible.addAll([1, 2, 3]);
    if (currentPage >= pageCount - 1) {
      visible.addAll([pageCount - 2, pageCount - 1, pageCount]);
    }
  }
  final sorted = visible.toList()..sort();
  final result = <int?>[];
  for (var index = 0; index < sorted.length; index++) {
    if (index > 0) {
      final gap = sorted[index] - sorted[index - 1];
      if (gap == 2) result.add(sorted[index] - 1);
      if (gap > 2) result.add(null);
    }
    result.add(sorted[index]);
  }
  return result;
}

enum _Direction { first, previous, next, last }

/// Draws the exact four 24x24 Lucide SVG directions used by the web adapter.
/// Third-party notices: doc/LUCIDE-LICENSE.txt (Lucide ISC / Feather MIT).
class _DirectionGlyph extends StatelessWidget {
  const _DirectionGlyph(this.direction, {required this.color});
  final _Direction direction;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size(
      AppNeutralTokens.directionIconSize,
      AppNeutralTokens.directionIconSize,
    ),
    painter: _DirectionPainter(direction, color),
  );
}

class _DirectionPainter extends CustomPainter {
  const _DirectionPainter(this.direction, this.color);
  final _Direction direction;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24, size.height / 24);
    final brush = Paint()
      ..color = color
      ..strokeWidth = AppNeutralTokens.directionIconStrokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path();
    final mirrored =
        direction == _Direction.next || direction == _Direction.last;
    double x(double value) => mirrored ? 24 - value : value;
    void chevron(double end, double tip, double dy) {
      path.moveTo(x(end), 12 + dy);
      path.lineTo(x(tip), 12);
      path.lineTo(x(end), 12 - dy);
    }

    if (direction == _Direction.first || direction == _Direction.last) {
      chevron(11, 6, 5);
      chevron(18, 13, 5);
    } else {
      chevron(15, 9, 6);
    }
    canvas.drawPath(path, brush);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DirectionPainter old) =>
      old.direction != direction || old.color != color;
}

class AppNumberPagination extends StatelessWidget {
  const AppNumberPagination({
    required this.page,
    required this.pageCount,
    required this.onPageSelected,
    super.key,
  }) : assert(page >= 1 && pageCount >= 1 && page <= pageCount);

  final int page;
  final int pageCount;
  final ValueChanged<int> onPageSelected;

  Widget _button({
    String? text,
    _Direction? direction,
    required String tooltip,
    required VoidCallback? action,
    bool current = false,
    Key? key,
  }) => Tooltip(
    message: tooltip,
    child: Semantics(
      selected: current,
      label: tooltip,
      child: SizedBox(
        width: AppNeutralTokens.minimumHitTarget,
        height: AppNeutralTokens.minimumHitTarget,
        child: TextButton(
          key: key,
          onPressed: action,
          style: TextButton.styleFrom(
            minimumSize: const Size(44, 44),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            backgroundColor: current
                ? AppNeutralTokens.text
                : AppNeutralTokens.surface,
            foregroundColor: current
                ? AppNeutralTokens.surface
                : AppNeutralTokens.text,
            disabledForegroundColor: AppNeutralTokens.muted,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                AppNeutralTokens.controlRadius,
              ),
            ),
          ),
          child: direction == null
              ? Text(
                  text ?? '',
                  style: AppNeutralTokens.font(
                    size: 14,
                    weight: current ? FontWeight.w700 : FontWeight.w400,
                    color: current
                        ? AppNeutralTokens.surface
                        : action == null
                        ? AppNeutralTokens.muted
                        : AppNeutralTokens.text,
                  ),
                )
              : _DirectionGlyph(
                  direction,
                  color: action == null
                      ? AppNeutralTokens.muted
                      : AppNeutralTokens.text,
                ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final pages = visiblePaginationPages(page, pageCount);
    final currentSlot = pages.indexOf(page);
    return Material(
      type: MaterialType.transparency,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _button(
              key: const ValueKey('pagination-first'),
              direction: _Direction.first,
              tooltip: '처음 페이지',
              action: page == 1 ? null : () => onPageSelected(1),
            ),
            const SizedBox(width: 2),
            _button(
              key: const ValueKey('pagination-previous'),
              direction: _Direction.previous,
              tooltip: '이전 페이지',
              action: page == 1 ? null : () => onPageSelected(page - 1),
            ),
            const SizedBox(width: 8),
            for (var slot = 0; slot < pages.length; slot++) ...[
              if (slot > 0) const SizedBox(width: 2),
              if (pages[slot] case final int index)
                _button(
                  key: ValueKey('pagination-page-$index'),
                  text: '$index',
                  tooltip: '$index페이지',
                  current: index == page,
                  action: () => onPageSelected(index),
                )
              else
                _button(
                  key: ValueKey('pagination-gap-$slot'),
                  text: '…',
                  tooltip:
                      '${(page + (slot < currentSlot ? -10 : 10)).clamp(1, pageCount)}페이지로 이동',
                  action: () => onPageSelected(
                    (page + (slot < currentSlot ? -10 : 10)).clamp(
                      1,
                      pageCount,
                    ),
                  ),
                ),
            ],
            const SizedBox(width: 8),
            _button(
              key: const ValueKey('pagination-next'),
              direction: _Direction.next,
              tooltip: '다음 페이지',
              action: page == pageCount ? null : () => onPageSelected(page + 1),
            ),
            const SizedBox(width: 2),
            _button(
              key: const ValueKey('pagination-last'),
              direction: _Direction.last,
              tooltip: '마지막 페이지',
              action: page == pageCount
                  ? null
                  : () => onPageSelected(pageCount),
            ),
          ],
        ),
      ),
    );
  }
}

class AppDotPagination extends StatelessWidget {
  const AppDotPagination({
    required this.page,
    required this.pageCount,
    required this.onPageSelected,
    super.key,
  }) : assert(page >= 1 && pageCount >= 1 && page <= pageCount);

  final int page;
  final int pageCount;
  final ValueChanged<int> onPageSelected;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: Wrap(
      spacing: 0,
      alignment: WrapAlignment.start,
      children: [
        for (var index = 1; index <= pageCount; index++)
          Semantics(
            selected: index == page,
            button: true,
            label: '$index페이지',
            child: SizedBox(
              height: 44,
              width: 44,
              child: TextButton(
                onPressed: () => onPageSelected(index),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(44, 44),
                ),
                child: Container(
                  width: index == page ? 9 : 7,
                  height: index == page ? 9 : 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == page
                        ? AppNeutralTokens.text
                        : AppNeutralTokens.border,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
