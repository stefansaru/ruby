import 'package:flutter/material.dart';

/// The page while a lesson's walkthrough leads (owner, 2026-12-03:
/// "Top bar instead of card"; APP-GAM-008): the step's strip under the
/// top bar, and under it the map at the size it has without the strip,
/// the hint's bar, the notices and the cards, scrolling as one page. The
/// strip takes at most 60% of the height (2026-12-03: a step's text
/// does not scroll where it can be helped); its text scrolls inside it
/// only when what the step lights needs the room.
///
/// On a screen wider than high the map and the cards stay side by side
/// under the strip, the map in the room left (the agent's decision: a
/// phone held flat has no room to keep both at their size).
///
/// Taken out of `case_screen.dart` on 2026-12-03 (the file passed 2000
/// lines); it lays out what the case screen gives it.
class LessonPage extends StatelessWidget {
  const LessonPage({
    required this.box,
    required this.stripMax,
    required this.strip,
    required this.viewKey,
    required this.scroll,
    required this.grids,
    required this.cards,
    required this.list,
    this.under = const <Widget>[],
    super.key,
  });

  /// The room of the page under the top bar.
  final BoxConstraints box;

  /// The most the strip may take.
  final double stripMax;
  final Widget strip;

  /// The page that scrolls under the strip, and its controller.
  final GlobalKey viewKey;
  final ScrollController scroll;

  /// The map, the cards with their own scroll (side by side), and the
  /// cards alone (on the page that scrolls).
  final Widget grids;
  final Widget cards;
  final Widget list;

  /// Between the map and the cards: the hint's bar, the notices.
  final List<Widget> under;

  @override
  Widget build(BuildContext context) {
    final top = ConstrainedBox(
      constraints: BoxConstraints(maxHeight: stripMax),
      child: strip,
    );
    if (box.maxWidth > box.maxHeight) {
      return Column(
        children: <Widget>[
          top,
          Expanded(
            child: Row(
              children: <Widget>[
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Align(alignment: Alignment.topCenter, child: grids),
                  ),
                ),
                Expanded(flex: 2, child: cards),
              ],
            ),
          ),
        ],
      );
    }
    return Column(
      children: <Widget>[
        top,
        Expanded(
          child: SingleChildScrollView(
            key: viewKey,
            controller: scroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // The size the map has without the strip.
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: box.maxHeight * 0.58),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: grids,
                  ),
                ),
                for (final widget in under)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: widget,
                  ),
                list,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
