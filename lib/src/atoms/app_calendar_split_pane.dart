import 'package:flutter/widgets.dart';

import 'app_responsive_content.dart';
import '../tokens/app_design_policy.dart';

/// The Home calendar's full-height, left-content/right-agenda composition.
///
/// Roadmap reuses the *same* sizing and clipping rules: the leading pane
/// stretches, while the independently scrolling agenda has a bounded reading
/// width. Calendar and Roadmap opt into the wider reading layout; Wiki keeps
/// its original 38% / 360–520dp split. Compact stacks belong to callers.
class AppCalendarSplitPane extends StatelessWidget {
  const AppCalendarSplitPane({
    required this.primary,
    required this.agenda,
    this.reveal = 1,
    this.wideAgenda = false,
    this.showDivider = false,
    this.splitKey,
    this.agendaKey,
    this.dividerColor = const Color(0xFFD1D5DB),
    this.calendarPolicy,
    super.key,
  });

  final Widget primary;
  final Widget agenda;
  final double reveal;
  final bool wideAgenda;

  /// Only the Roadmap opts in to a full-height split boundary. Home and Wiki
  /// preserve their existing plain spacing between panes.
  final bool showDivider;
  final Key? splitKey;
  final Key? agendaKey;
  final Color dividerColor;

  /// Opt-in design rules for Calendar. Omission preserves legacy consumers
  /// (Roadmap/Wiki) and their existing widths and breakpoints.
  final AppCalendarLayoutPolicy? calendarPolicy;

  static bool sideBySide(double width) =>
      width >= AppResponsiveContentLayout.expandedBreakpoint;

  static double agendaWidth(double width) =>
      (width * 0.38).clamp(360.0, 520.0).toDouble();

  /// A little more room for readable calendars and multi-page node details.
  /// The left scene still retains at least ~380dp at the 800dp split boundary.
  static double readingAgendaWidth(double width) =>
      (width * .46).clamp(392.0, 560.0).toDouble();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final visible = reveal.clamp(0.0, 1.0);
      return Padding(
        padding: EdgeInsets.only(left: calendarPolicy?.leadingInset ?? 16.0),
        child: Row(
          key: splitKey,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(child: primary),
            if (visible > 0) ...<Widget>[
              SizedBox(
                // Roadmap has two plain surfaces: show only their dividing
                // stroke, without a second 12dp spacer beside it. Other
                // clients keep their original gutter.
                width:
                    (showDivider ? 1.0 : (calendarPolicy?.gutter ?? 12.0)) *
                    visible,
                child: showDivider
                    ? DecoratedBox(
                        key: const ValueKey('app-calendar-split-divider'),
                        decoration: BoxDecoration(
                          border: Border(
                            left: BorderSide(color: dividerColor, width: 1),
                          ),
                        ),
                      )
                    : null,
              ),
              ClipRect(
                child: Align(
                  alignment: Alignment.centerRight,
                  widthFactor: visible,
                  child: SizedBox(
                    key: agendaKey,
                    width: wideAgenda
                        ? (calendarPolicy?.readingWidth(constraints.maxWidth) ??
                              readingAgendaWidth(constraints.maxWidth))
                        : agendaWidth(constraints.maxWidth),
                    height: constraints.maxHeight.isFinite
                        ? constraints.maxHeight
                        : null,
                    child: agenda,
                  ),
                ),
              ),
            ],
          ],
        ),
      );
    },
  );
}
