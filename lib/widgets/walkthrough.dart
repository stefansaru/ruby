import 'dart:async';
import 'dart:math' as math;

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
///
/// The card never lies over a hole (owner, 2026-12-02; APP-GAM-008): it is
/// measured and put under the lit part or above it, whichever has room,
/// else in a gap between the holes. A tap that misses what a waiting step
/// lights makes the holes pulse and the card shake, with no words; with
/// the device's reduced motion the outline only thickens for a moment.
class WalkthroughOverlay extends StatefulWidget {
  const WalkthroughOverlay({
    required this.holes,
    required this.open,
    required this.title,
    required this.text,
    required this.count,
    required this.onNext,
    required this.onSkip,
    this.last = false,
    this.missed = 0,
    this.onMiss,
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

  /// How many taps have missed so far: each new one pulses and shakes.
  final int missed;

  /// A tap outside the holes while the step waits for a move.
  final VoidCallback? onMiss;

  /// How long one nudge lasts.
  static const Duration nudge = Duration(milliseconds: 600);

  @override
  State<WalkthroughOverlay> createState() => WalkthroughOverlayState();
}

class WalkthroughOverlayState extends State<WalkthroughOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _nudge = AnimationController(
    vsync: this,
    duration: WalkthroughOverlay.nudge,
  );

  /// The card's text, when it has to scroll.
  final ScrollController _text = ScrollController();

  /// With reduced motion: the outline is thick for a moment, nothing moves.
  bool flash = false;
  Timer? _flashTimer;

  /// How far the card is pushed sideways now: three swings that die away.
  double get shake {
    final t = _nudge.value;
    return math.sin(t * math.pi * 6) * 8 * (1 - t);
  }

  /// How much the outline glows now, 0 to 1.
  double get glow => flash
      ? 1
      : (_nudge.isAnimating ? math.sin(math.pi * 2 * _nudge.value).abs() : 0);

  @override
  void didUpdateWidget(WalkthroughOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.missed == oldWidget.missed) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _flashTimer?.cancel();
      flash = true;
      _flashTimer = Timer(WalkthroughOverlay.nudge, () {
        if (mounted) setState(() => flash = false);
      });
    } else {
      _nudge.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _flashTimer?.cancel();
    _nudge.dispose();
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = box.biggest;
      final holes = widget.holes;
      Rect? lit;
      for (final hole in holes) {
        lit = lit == null ? hole : lit.expandToInclude(hole);
      }
      final bounds = lit?.inflate(4).intersect(Offset.zero & size);
      final pad = MediaQuery.paddingOf(context);
      final miss = widget.open && widget.onNext == null ? widget.onMiss : null;
      return Material(
        type: MaterialType.transparency,
        child: Stack(
          children: <Widget>[
            // What swallows the taps: everything, or everything around
            // the holes. While a step waits, a tap there is a miss.
            if (!widget.open || bounds == null)
              Positioned.fill(child: _Block(miss))
            else ...<Widget>[
              Positioned(
                left: 0,
                top: 0,
                right: 0,
                height: bounds.top,
                child: _Block(miss),
              ),
              Positioned(
                left: 0,
                top: bounds.bottom,
                right: 0,
                bottom: 0,
                child: _Block(miss),
              ),
              Positioned(
                left: 0,
                top: bounds.top,
                width: bounds.left,
                height: bounds.height,
                child: _Block(miss),
              ),
              Positioned(
                left: bounds.right,
                top: bounds.top,
                right: 0,
                height: bounds.height,
                child: _Block(miss),
              ),
            ],
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _nudge,
                  builder: (context, _) =>
                      CustomPaint(painter: _Scrim(holes, glow)),
                ),
              ),
            ),
            Positioned.fill(
              child: CustomSingleChildLayout(
                delegate: _CardSpot(holes, pad),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: AnimatedBuilder(
                    animation: _nudge,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(shake, 0),
                      child: child,
                    ),
                    child: _card(context),
                  ),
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
        // Tight at top and bottom: on a 360 x 780 screen the two steps of
        // lesson 2 that light the lamp, the grid and the hint's bar leave
        // little room (2026-12-02, TODO 175).
        padding: const EdgeInsets.fromLTRB(14, 8, 8, 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(widget.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            // When the only room left beside the holes is short, the card
            // is too: its text scrolls rather than cover what is lit.
            // (On a 360 x 780 screen, two steps of lesson 2 that light the
            // lamp, the grid and the hint's bar at once; 2026-12-02.) The
            // bar shows that there is more.
            Flexible(
              child: Scrollbar(
                controller: _text,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: _text,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ClueText(widget.text),
                  ),
                ),
              ),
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
                      onPressed: widget.onSkip,
                      child: Text(words.walkSkip),
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          widget.count,
                          maxLines: 1,
                          softWrap: false,
                          style: theme.textTheme.labelMedium,
                        ),
                        const SizedBox(width: 8),
                        if (widget.onNext == null)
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
                            onPressed: widget.onNext,
                            label: widget.last
                                ? words.walkDone
                                : words.walkNext,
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
  const _Block(this.onTap);

  /// What a tap here does: a nudge while the step waits, else nothing.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap ?? () {},
    child: const SizedBox.expand(),
  );
}

/// Puts the card where it covers no hole (owner, 2026-12-02): in a band of
/// the screen that no hole crosses. The band right under the lit part or
/// right over it comes first (the larger first, as before); else any other
/// band, the largest first. The card is never taller than the largest
/// band: on a screen lit almost all over, its text scrolls instead.
class _CardSpot extends SingleChildLayoutDelegate {
  _CardSpot(this.holes, this.pad);

  final List<Rect> holes;
  final EdgeInsets pad;

  /// Between the card and a hole.
  static const double _gap = 10;

  /// The bands of [size] that no hole crosses, from the top: (start, end).
  List<(double, double)> _bands(Size size) {
    final top = pad.top + 4;
    final bottom = size.height - pad.bottom - 4;
    final blocked = <(double, double)>[
      for (final h in holes) (h.top - 4 - _gap, h.bottom + 4 + _gap),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    final bands = <(double, double)>[];
    var from = top;
    for (final (start, end) in blocked) {
      if (start > from) bands.add((from, math.min(start, bottom)));
      from = math.max(from, end);
    }
    if (bottom > from) bands.add((from, bottom));
    return <(double, double)>[
      for (final b in bands)
        if (b.$2 > b.$1) b,
    ];
  }

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    var tallest = 0.0;
    for (final (start, end) in _bands(size)) {
      tallest = math.max(tallest, end - start);
    }
    return BoxConstraints(
      maxWidth: math.max(0, size.width - 24),
      maxHeight: holes.isEmpty ? size.height : math.max(tallest, 120),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size child) {
    final x = (size.width - child.width) / 2;
    final bottom = size.height - pad.bottom - 4;
    if (holes.isEmpty) {
      return Offset(x, math.max(pad.top + 4, bottom - 28 - child.height));
    }
    var lit = holes.first;
    for (final hole in holes.skip(1)) {
      lit = lit.expandToInclude(hole);
    }
    final bands = _bands(size);
    // The bands outside the lit part: above it, then below it.
    final over = bands.where((b) => b.$2 <= lit.top).toList();
    final under = bands.where((b) => b.$1 >= lit.bottom).toList();
    final tries = <(double, double, bool)>[
      // (start, end, true when the card hugs the band's bottom)
      if (size.height - lit.bottom >= lit.top) ...<(double, double, bool)>[
        if (under.isNotEmpty) (under.first.$1, under.first.$2, false),
        if (over.isNotEmpty) (over.last.$1, over.last.$2, true),
      ] else ...<(double, double, bool)>[
        if (over.isNotEmpty) (over.last.$1, over.last.$2, true),
        if (under.isNotEmpty) (under.first.$1, under.first.$2, false),
      ],
      for (final b
          in bands.toList()
            ..sort((a, b) => (b.$2 - b.$1).compareTo(a.$2 - a.$1)))
        (b.$1, b.$2, false),
    ];
    for (final (start, end, low) in tries) {
      if (end - start + 0.5 >= child.height) {
        return Offset(x, low ? end - child.height : start);
      }
    }
    return Offset(x, math.max(pad.top + 4, bottom - 8 - child.height));
  }

  @override
  bool shouldRelayout(_CardSpot old) =>
      old.pad != pad || !_same(old.holes, holes);
}

bool _same(List<Rect> a, List<Rect> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

class _Scrim extends CustomPainter {
  _Scrim(this.holes, this.glow);

  final List<Rect> holes;

  /// 0 at rest; up to 1 while a missed tap is answered: the outline
  /// swells and turns gold.
  final double glow;

  @override
  void paint(Canvas canvas, Size size) {
    var lit = Path();
    for (final hole in holes) {
      lit = Path.combine(
        PathOperation.union,
        lit,
        Path()..addRRect(
          RRect.fromRectAndRadius(
            hole.inflate(3 + 3 * glow),
            const Radius.circular(6),
          ),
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
          ..strokeWidth = 2.5 + 3 * glow
          ..color = Color.lerp(Colors.white, const Color(0xFFFFC83D), glow)!,
      );
  }

  @override
  bool shouldRepaint(_Scrim old) =>
      old.glow != glow || !_same(old.holes, holes);
}
