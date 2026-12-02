import 'package:flutter/material.dart';

import '../engine/wording.dart';
import 'clue_text.dart';
import 'ui_art.dart';

/// One step of a lesson, laid over the case screen: everything is dimmed
/// except the [holes], and a card says what to look at or what to do.
///
/// The idea is amethyst's walkthrough (a scrim with a cut-out and a card
/// beside it, always skippable). The difference: when [open] is true a tap
/// inside a hole reaches the game underneath, and the step waits for the
/// player to make the move instead of offering Next (owner, 2026-11-26).
class WalkthroughOverlay extends StatelessWidget {
  const WalkthroughOverlay({
    required this.holes,
    required this.open,
    required this.title,
    required this.text,
    required this.count,
    required this.onNext,
    required this.onSkip,
    this.last = false,
    super.key,
  });

  /// What stays lit, in this widget's own coordinates.
  final List<Rect> holes;

  /// True: taps inside the holes go through to the game.
  final bool open;
  final String title;
  final String text;

  /// "3 / 13".
  final String count;

  /// Null while the step waits for the player's move.
  final VoidCallback? onNext;
  final VoidCallback onSkip;

  /// The last step says Done.
  final bool last;

  /// Below this much room beside the holes the card lies over them, at
  /// the bottom.
  static const double _minRoom = 170;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = box.biggest;
      Rect? lit;
      for (final hole in holes) {
        lit = lit == null ? hole : lit.expandToInclude(hole);
      }
      final bounds = lit?.inflate(4).intersect(Offset.zero & size);
      final pad = MediaQuery.paddingOf(context);
      // The card goes where there is more room: under the holes or above.
      double? top;
      double? bottom;
      if (bounds == null) {
        bottom = pad.bottom + 32;
      } else {
        final below = size.height - pad.bottom - bounds.bottom;
        final above = bounds.top - pad.top;
        if (below < _minRoom && above < _minRoom) {
          bottom = pad.bottom + 12;
        } else if (below >= above) {
          top = bounds.bottom + 10;
        } else {
          bottom = size.height - bounds.top + 10;
        }
      }
      return Material(
        type: MaterialType.transparency,
        child: Stack(
          children: <Widget>[
            // What swallows the taps: everything, or everything around
            // the holes.
            if (!open || bounds == null)
              const Positioned.fill(child: _Block())
            else ...<Widget>[
              Positioned(
                left: 0,
                top: 0,
                right: 0,
                height: bounds.top,
                child: const _Block(),
              ),
              Positioned(
                left: 0,
                top: bounds.bottom,
                right: 0,
                bottom: 0,
                child: const _Block(),
              ),
              Positioned(
                left: 0,
                top: bounds.top,
                width: bounds.left,
                height: bounds.height,
                child: const _Block(),
              ),
              Positioned(
                left: bounds.right,
                top: bounds.top,
                right: 0,
                height: bounds.height,
                child: const _Block(),
              ),
            ],
            Positioned.fill(
              child: IgnorePointer(child: CustomPaint(painter: _Scrim(holes))),
            ),
            Positioned(
              left: 12,
              right: 12,
              top: top,
              bottom: bottom,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: _card(context),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );

  Widget _card(BuildContext context) {
    final theme = Theme.of(context);
    // A pinned note of the art when there is one (APP-UX-012), else the
    // card of before. The note's own borders make room for the pin and
    // the folded corner; the text keeps the same room inside either.
    return NineSlice(
      UiArt.panelHint,
      key: const ValueKey<String>('walkthrough'),
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 2),
      fallback: (context, child) =>
          Card(elevation: 6, margin: EdgeInsets.zero, child: child),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 8, 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: ClueText(text),
            ),
            // A Wrap, as in the bar of a hint: in a language with long
            // words, or on a narrow phone, the count and the button go
            // under "Skip" instead of out of the card (2026-12-01). Each
            // half scales down if it alone is wider than the card.
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: TextButton(
                      key: const ValueKey<String>('walkthrough-skip'),
                      onPressed: onSkip,
                      child: Text(words.walkSkip),
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          count,
                          maxLines: 1,
                          softWrap: false,
                          style: theme.textTheme.labelMedium,
                        ),
                        const SizedBox(width: 8),
                        if (onNext == null)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: Text(
                              words.walkYourMove,
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          )
                        else
                          PixelButton(
                            key: const ValueKey<String>('walkthrough-next'),
                            onPressed: onNext,
                            label: last ? words.walkDone : words.walkNext,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Takes the taps that must not reach the game.
class _Block extends StatelessWidget {
  const _Block();

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () {},
    child: const SizedBox.expand(),
  );
}

class _Scrim extends CustomPainter {
  _Scrim(this.holes);

  final List<Rect> holes;

  @override
  void paint(Canvas canvas, Size size) {
    var lit = Path();
    for (final hole in holes) {
      lit = Path.combine(
        PathOperation.union,
        lit,
        Path()..addRRect(
          RRect.fromRectAndRadius(hole.inflate(3), const Radius.circular(6)),
        ),
      );
    }
    canvas
      ..drawPath(
        Path.combine(
          PathOperation.difference,
          Path()..addRect(Offset.zero & size),
          lit,
        ),
        Paint()..color = const Color(0xA6000000),
      )
      ..drawPath(
        lit,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..color = Colors.white,
      );
  }

  @override
  bool shouldRepaint(_Scrim old) {
    if (old.holes.length != holes.length) return true;
    for (var i = 0; i < holes.length; i++) {
      if (old.holes[i] != holes[i]) return true;
    }
    return false;
  }
}
