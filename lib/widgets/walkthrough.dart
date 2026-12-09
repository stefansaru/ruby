import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../engine/wording.dart';
import 'clue_text.dart';
import 'ui_art.dart';

/// How long one nudge lasts: the strip's shake and the holes' glow after
/// a tap that missed what a waiting step lights (owner, 2026-12-02).
const Duration walkNudge = Duration(milliseconds: 600);

/// The text of a lesson's step and its buttons, in a strip under the top
/// bar (owner, 2026-12-03: "Top bar instead of card"; APP-GAM-008). It is
/// part of the page, not laid over it: the map and the cards keep their
/// size under it and the page scrolls what the step lights into view.
///
///     Title                                  3 / 13
///     the text of the step
///     [<- Previous] [-> Next]                   [X]
///
/// The buttons are the hint bar's (owner: "the buttons of tutorial mode
/// should be like the ones in the lightbulb hint"). On a step that waits
/// for a move, Next reads "Your move" and is off (owner, problem 42).
class WalkthroughStrip extends StatefulWidget {
  const WalkthroughStrip({
    required this.title,
    required this.text,
    required this.count,
    required this.onNext,
    required this.onPrevious,
    required this.onClose,
    this.last = false,
    this.missed = 0,
    this.compact = false,
    super.key,
  });

  final String title;
  final String text;

  /// "3 / 13".
  final String count;

  /// Null while the step waits for the player's move: the button then
  /// reads "Your move" and is off.
  final VoidCallback? onNext;

  /// Null on the first step.
  final VoidCallback? onPrevious;

  /// The X: closes the walkthrough.
  final VoidCallback onClose;

  /// The last step says Done.
  final bool last;

  /// How many taps have missed so far: each new one shakes the strip.
  final int missed;

  /// The title and the text a little smaller (86%), for a step whose lit
  /// things need the room on a small phone (2026-12-03: the text of a
  /// lesson's step does not scroll at 360 x 780 where it can be helped).
  final bool compact;

  /// How much smaller [compact] draws the words.
  static const double compactScale = 0.86;

  @override
  State<WalkthroughStrip> createState() => WalkthroughStripState();
}

class WalkthroughStripState extends State<WalkthroughStrip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _nudge = AnimationController(
    vsync: this,
    duration: walkNudge,
  );

  /// The text, when it has to scroll.
  final ScrollController _text = ScrollController();

  /// How tall the text's room is now: what the strip can give up, less a
  /// line, when what a step lights needs the room.
  double get textRoom =>
      _text.hasClients ? _text.position.viewportDimension : 0;

  /// How far the note is pushed sideways now: three swings that die away.
  double get shake {
    final t = _nudge.value;
    return math.sin(t * math.pi * 6) * 8 * (1 - t);
  }

  @override
  void didUpdateWidget(WalkthroughStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.missed != oldWidget.missed &&
        !MediaQuery.disableAnimationsOf(context)) {
      _nudge.forward(from: 0);
    }
    // A new step starts with its text at the top.
    if (widget.title != oldWidget.title || widget.text != oldWidget.text) {
      if (_text.hasClients) _text.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _nudge.dispose();
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final waits = widget.onNext == null;
    final media = MediaQuery.of(context);
    Widget smaller(Widget child) => !widget.compact
        ? child
        : MediaQuery(
            data: media.copyWith(
              textScaler: TextScaler.linear(
                media.textScaler.scale(1) * WalkthroughStrip.compactScale,
              ),
            ),
            child: child,
          );
    return AnimatedBuilder(
      animation: _nudge,
      builder: (context, child) =>
          Transform.translate(offset: Offset(shake, 0), child: child),
      // The pinned note of the hint's bar (APP-UX-012), else a card.
      child: NineSlice(
        UiArt.panelHint,
        key: const ValueKey<String>('walkthrough'),
        padding: const EdgeInsets.fromLTRB(2, 8, 4, 2),
        margin: const EdgeInsets.fromLTRB(8, 4, 8, 2),
        fallback: (context, child) => Card(
          margin: const EdgeInsets.fromLTRB(8, 4, 8, 2),
          color: theme.colorScheme.secondaryContainer,
          child: child,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 2, 4, 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: smaller(
                      Text(widget.title, style: theme.textTheme.titleMedium),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      widget.count,
                      key: const ValueKey<String>('walkthrough-count'),
                      maxLines: 1,
                      softWrap: false,
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              // A long text scrolls inside the strip, which never takes
              // more than its share of the page; the bar shows there is
              // more.
              Flexible(
                child: Scrollbar(
                  controller: _text,
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    controller: _text,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: smaller(ClueText(widget.text)),
                    ),
                  ),
                ),
              ),
              // A Wrap, as in the hint's bar: on a narrow phone, or in a
              // language with long words, Next goes under Previous instead
              // of out of the strip. The X at the end, where Skip was: a
              // row of its own above the text made the strip taller than a
              // small phone can spare (2026-12-03).
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 6,
                        children: <Widget>[
                          PixelButton(
                            key: const ValueKey<String>('walkthrough-previous'),
                            onPressed: widget.onPrevious,
                            label: words.hintPreviousButton,
                            icon: UiArt.back,
                            fallbackIcon: Icons.arrow_back,
                            tonal: true,
                          ),
                          PixelButton(
                            key: const ValueKey<String>('walkthrough-next'),
                            onPressed: widget.onNext,
                            label: waits
                                ? words.walkYourMove
                                : (widget.last
                                      ? words.walkDone
                                      : words.walkNext),
                            icon: UiArt.next,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      key: const ValueKey<String>('walkthrough-close'),
                      tooltip: words.closeButton,
                      icon: const UiIcon(
                        UiArt.close,
                        fallback: Icons.close,
                        size: 28,
                      ),
                      onPressed: widget.onClose,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The dim over the page while a lesson's step leads: everything is
/// dimmed except the [holes], which have a white outline, and the strip
/// ([clear]), which is neither dimmed nor outlined and takes its own taps.
///
/// The idea is amethyst's walkthrough (a scrim with a cut-out). When [open]
/// is true a tap inside the holes reaches the game underneath: the step
/// waits for the player to make the move (owner, 2026-11-26). A tap that
/// misses what a waiting step lights makes the holes glow (and the strip
/// shake); with the device's reduced motion the outline only thickens for
/// a moment.
class WalkthroughOverlay extends StatefulWidget {
  const WalkthroughOverlay({
    required this.holes,
    required this.open,
    this.clear,
    this.tags = const <Rect>[],
    this.missed = 0,
    this.onMiss,
    super.key,
  });

  /// What stays lit, in this widget's own coordinates.
  final List<Rect> holes;

  /// The tabs of the area names on the grids: neither dimmed nor crossed
  /// by the outline of what is lit (owner, 2026-12-09, R45: "tags drawn
  /// above the dim and the lit outline"; APP-UX-008). They take no tap.
  final List<Rect> tags;

  /// The strip of the step, in this widget's coordinates: never dimmed,
  /// and its buttons take their taps.
  final Rect? clear;

  /// True: taps inside the holes go through to the game.
  final bool open;

  /// How many taps have missed so far: each new one makes the holes glow.
  final int missed;

  /// A tap outside the holes while the step waits for a move.
  final VoidCallback? onMiss;

  /// How long one nudge lasts.
  static const Duration nudge = walkNudge;

  @override
  State<WalkthroughOverlay> createState() => WalkthroughOverlayState();
}

class WalkthroughOverlayState extends State<WalkthroughOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _nudge = AnimationController(
    vsync: this,
    duration: WalkthroughOverlay.nudge,
  );

  /// With reduced motion: the outline is thick for a moment, nothing moves.
  bool flash = false;
  Timer? _flashTimer;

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final holes = widget.holes;
    Rect? lit;
    for (final hole in holes) {
      lit = lit == null ? hole : lit.expandToInclude(hole);
    }
    final through = <Rect>[
      if (widget.clear case final Rect clear) clear,
      if (widget.open && lit != null) lit.inflate(4),
    ];
    final miss = widget.open ? widget.onMiss : null;
    return Stack(
      children: <Widget>[
        // What swallows the taps: everything but the strip and, while a
        // step waits, what it lights. A tap there is a miss.
        Positioned.fill(
          child: _PassThrough(
            through,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: miss ?? () {},
              child: const SizedBox.expand(),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _nudge,
              builder: (context, _) => CustomPaint(
                painter: _Scrim(holes, widget.clear, glow, widget.tags),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Lets the taps inside [rects] through to what is under it.
class _PassThrough extends SingleChildRenderObjectWidget {
  const _PassThrough(this.rects, {required super.child});

  final List<Rect> rects;

  @override
  _RenderPassThrough createRenderObject(BuildContext context) =>
      _RenderPassThrough(rects);

  @override
  void updateRenderObject(BuildContext context, _RenderPassThrough render) {
    render.rects = rects;
  }
}

class _RenderPassThrough extends RenderProxyBox {
  _RenderPassThrough(this.rects);

  List<Rect> rects;

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (rects.any((Rect r) => r.contains(position))) return false;
    return super.hitTest(result, position: position);
  }
}

bool _same(List<Rect> a, List<Rect> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

class _Scrim extends CustomPainter {
  _Scrim(this.holes, this.clear, this.glow, this.tags);

  final List<Rect> holes;
  final Rect? clear;
  final List<Rect> tags;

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
    var dim = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      lit,
    );
    if (clear case final Rect strip) {
      dim = Path.combine(PathOperation.difference, dim, Path()..addRect(strip));
    }
    // The tags: above the dim and the outline (R45).
    final names = Path();
    for (final tag in tags) {
      names.addRect(tag);
    }
    if (tags.isNotEmpty) {
      dim = Path.combine(PathOperation.difference, dim, names);
    }
    canvas.drawPath(dim, Paint()..color = const Color(0xA6000000));
    if (holes.isEmpty) return;
    final outline = tags.isEmpty
        ? lit
        : Path.combine(
            PathOperation.difference,
            Path()..addRect((Offset.zero & size).inflate(8)),
            names,
          );
    canvas
      ..save()
      ..clipPath(outline)
      ..drawPath(
        lit,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5 + 3 * glow
          ..color = Color.lerp(Colors.white, const Color(0xFFFFC83D), glow)!,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_Scrim old) =>
      old.glow != glow ||
      old.clear != clear ||
      !_same(old.holes, holes) ||
      !_same(old.tags, tags);
}
