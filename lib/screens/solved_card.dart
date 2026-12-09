import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../engine/tier.dart';
import '../engine/wording.dart';
import '../services/random_case.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/clue_text.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';

/// The card of a solved case: the stamp, who it was, a lesson's tips
/// (they scroll, and the button stays in view; owner, 2026-12-02: one card
/// at the end), and one button the width of the card: "Next case" or
/// "Next lesson", or for a case made on request "Generate another". After
/// the last lesson: "That was the last lesson." and "Back to the cases"
/// (owner, 2026-12-03, the tutorial audit B7).
///
/// The button is always seen (owner, 2026-12-08: "Compact card, button
/// always seen"; APP-UX-033): given a bounded height, the card keeps its
/// button at its bottom and lets the sentence (and the tips) scroll above
/// it. In landscape, or when the room is short ([compact], [shortRoom]),
/// the card is compact: less padding and no paw prints of the cats; in
/// landscape no stamp at all (owner, 2026-12-09, N2), and upright on a
/// short room the rosette and the stamp at three quarters of their size
/// (three fifths on a narrower card) in one short row beside the sentence
/// (under it when the card is too narrow for both, [besideWidth],
/// [besideSmallWidth]). From 2026-12-08 to 2026-12-09 the landscape card
/// had that short row too.
///
/// Taken out of `case_screen.dart` on 2026-12-03 (the file passed 2000
/// lines); it draws what the case screen gives it.
class SolvedCard extends StatelessWidget {
  const SolvedCard({
    required this.cardKey,
    required this.text,
    required this.tipsScroll,
    required this.nextLabel,
    this.sentenceScroll,
    this.compact = false,
    this.tips = const <(String, String)>[],
    this.tipIds = const <String>[],
    this.onTerm,
    this.onNext,
    this.onAnother,
    this.making,
    this.endLine,
    this.onBack,
    this.backLabel,
    super.key,
  });

  /// The key of the card, which the screen measures.
  final GlobalKey cardKey;

  /// Who it was.
  final String text;

  /// The sentence, when it must scroll in a short card; null: a
  /// controller of the card's own is not kept, and the sentence is not
  /// cut (as before 2026-12-08).
  final ScrollController? sentenceScroll;

  /// The compact card whatever the screen. It is compact in landscape
  /// (APP-UX-033) and when its height is bounded below [shortRoom].
  final bool compact;

  /// The most height the case screen gives a solved case's card, [under]
  /// being the room under the grid (beside it in landscape): 42% of the
  /// screen, or 60% of [under] when that is more (a small phone); in
  /// landscape three quarters of [under], so that the compact card, its
  /// sentence and its button fit on a phone on its side (owner,
  /// 2026-12-08: "Compact card, button always seen"; APP-UX-033).
  static double room(BuildContext context, double under) => math
      .max(
        MediaQuery.sizeOf(context).height * 0.42,
        under * (barOnSide(context) ? 0.75 : 0.6),
      )
      .clamp(0.0, under);

  /// Below this height the card is compact whatever the screen: the full
  /// card with a sentence of two lines takes about this much.
  static const double shortRoom = 250;

  /// The least width of the card's content for the sentence to stand
  /// beside the compact stamp at [compactStamp]: the stamp's 96 and the
  /// rosette's 33 pixels, a gap of 10, and 120 for the sentence (three
  /// words a line or so). 914x411 has 287.
  static const double besideWidth = 259;

  /// The same with the stamp at [smallStamp]: 77 and 27 pixels, the gap
  /// and 110 for the sentence. 780x360 has 234; 640x360 has 177, where
  /// the sentence goes under the stamp.
  static const double besideSmallWidth = 224;

  /// The stamp's share of its size on the compact card, and on a compact
  /// card too narrow for that beside the sentence.
  static const double compactStamp = 0.75;
  static const double smallStamp = 0.6;

  /// A lesson's tips, (title, text), and the ids of their keys.
  final List<(String, String)> tips;
  final List<String> tipIds;
  final ScrollController tipsScroll;
  final ValueChanged<String>? onTerm;

  /// "Next case" or "Next lesson"; no button when [onNext] is null.
  final String nextLabel;
  final VoidCallback? onNext;

  /// "Generate another", for a case made on request; null for none.
  final VoidCallback? onAnother;

  /// The tier a case is being made for, or null.
  final Tier? making;

  /// The line under the tips of the last lesson ("That was the last
  /// lesson."), and its button "Back to the cases"; null for none.
  final String? endLine;
  final VoidCallback? onBack;

  /// The label of [onBack]'s button: "Back to the cases" when not given;
  /// "Back" for a book case (APP-UX-035).
  final String? backLabel;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _build);

  Widget _build(BuildContext context, BoxConstraints box) {
    final busy = making != null;
    final end = endLine;
    // Bounded: the button is pinned at the card's bottom and what is above
    // it scrolls (owner, 2026-12-08). Unbounded (in a page that scrolls
    // whole): everything at its height, as before.
    final bounded = box.maxHeight.isFinite && sentenceScroll != null;
    final short =
        compact || barOnSide(context) || (bounded && box.maxHeight < shortRoom);
    // The cats' paw prints lie in the card: beside the stamp and under the
    // button (owner, 2026-12-03, problem 63); the other modes' ornaments on
    // its top corners (APP-UX-015). The compact card has no room for the
    // paw prints: they would take 36 pixels from the sentence.
    final inCard = ModeLook.of(context).solvedInCard;
    final paws = inCard && !short;
    final pad = short ? 10.0 : 14.0;
    // The width of the card's content: the panel's 6 and the padding.
    final inner = box.maxWidth - 2 * 6 - 2 * pad;
    final roomy = inner >= besideWidth;
    // Beside the sentence only the drawn stamp: without the art it is a
    // title as wide as its words.
    final drawn = Art.loaded.value?.ui_(UiArt.stamp) != null;
    // No stamp in landscape: it took too much of the column (owner,
    // 2026-12-09, N2: "in landscape mode we should not show the 'CASE
    // SOLVED' stamp because it occupies too much space"; APP-UX-033).
    final stamped = !barOnSide(context);
    final beside = stamped && short && drawn && inner >= besideSmallWidth;
    final stamp = SolvedStamp(
      words.caseSolved,
      scale: !short
          ? 1
          : beside && !roomy
          ? smallStamp
          : compactStamp,
    );
    Widget sentence({required bool cut}) => !cut
        ? ClueText(text, onTerm: onTerm)
        : TipsBox(
            key: const ValueKey<String>('solved-sentence'),
            scroll: sentenceScroll!,
            cueKey: 'solved-sentence-more',
            child: ClueText(text, onTerm: onTerm),
          );
    // The stamp and the sentence; [cut] when the sentence scrolls in the
    // room it is given.
    Widget head({required bool cut}) {
      if (beside) {
        return Row(
          key: const ValueKey<String>('solved-head-row'),
          children: <Widget>[
            stamp,
            const SizedBox(width: 10),
            Expanded(child: sentence(cut: cut)),
          ],
        );
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (!stamped)
            const SizedBox.shrink()
          else if (paws)
            Row(
              children: <Widget>[
                stamp,
                const Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: CardOrnament(OrnamentSpot.solvedLeft),
                    ),
                  ),
                ),
              ],
            )
          else
            stamp,
          if (stamped) const SizedBox(height: 4),
          // The area it names opens its card (owner, 2026-12-07, problem
          // 111: "Everywhere tappable").
          if (cut)
            Flexible(child: sentence(cut: true))
          else
            sentence(cut: false),
        ],
      );
    }

    final hasTips = tips.isNotEmpty;
    final top = <Widget>[
      if (!bounded)
        head(cut: false)
      else if (!hasTips)
        // Nothing but the sentence above the button: it takes what is left
        // and scrolls in it.
        Flexible(child: head(cut: true))
      else if (beside)
        // With tips under it, the short row takes at most a third.
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: box.maxHeight / 3),
          child: head(cut: true),
        )
      else
        head(cut: false),
      // A lesson's tips, in the card that ends it, above "Next
      // lesson" (owner, 2026-12-02: one card at the end).
      // They scroll, if they must, and the button stays in view.
      if (hasTips)
        Flexible(
          child: TipsBox(
            scroll: tipsScroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (var i = 0; i < tips.length; i++)
                  Padding(
                    key: ValueKey<String>('solved-tip-${tipIds[i]}'),
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          tips[i].$1,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        ClueText(tips[i].$2, onTerm: onTerm),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      if (end != null)
        Padding(
          padding: EdgeInsets.only(top: short ? 6 : 10),
          child: Text(
            end,
            key: const ValueKey<String>('solved-last-lesson'),
            style: boldOf(Theme.of(context).textTheme.bodyLarge),
          ),
        ),
    ];
    Widget card(BuildContext context, double room) => NineSlice(
      UiArt.panelSolved,
      key: cardKey,
      padding: const EdgeInsets.all(6),
      extra: EdgeInsets.only(top: room),
      margin: const EdgeInsets.symmetric(vertical: 4),
      fallback: (context, child) => Card(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: child,
      ),
      child: Padding(
        padding: EdgeInsets.all(pad),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ...top,
            SizedBox(height: short ? 6 : 8),
            // One button the width of the card: "Next case", or for a case
            // made on request "Generate another". No "Back to the list":
            // the back arrow of the bar does that (owner, 2026-12-01,
            // problem 31; APP-UX-012), but after the last lesson, which
            // has no next one (owner, 2026-12-03, B7).
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (onNext != null)
                  PixelButton(
                    key: const ValueKey<String>('solved-next'),
                    icon: UiArt.next,
                    label: nextLabel,
                    onPressed: onNext,
                  ),
                if (onBack != null)
                  PixelButton(
                    key: const ValueKey<String>('solved-back'),
                    icon: UiArt.back,
                    fallbackIcon: Icons.arrow_back,
                    label: backLabel ?? words.backToCases,
                    onPressed: onBack,
                  ),
                // A case made on request has no next one: it offers
                // another like it instead.
                if (onAnother != null)
                  PixelButton(
                    key: const ValueKey<String>('solved-another'),
                    onPressed: busy ? null : onAnother,
                    leading: busy
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : null,
                    icon: UiArt.dice,
                    fallbackIcon: Icons.casino_outlined,
                    label: !busy
                        ? words.randomAnother
                        : making == Tier.huge
                        ? randomMakingLong
                        : randomMaking,
                  ),
                if (busy)
                  Center(
                    child: TextButton(
                      key: const ValueKey<String>('solved-another-cancel'),
                      onPressed: RandomCases.cancel,
                      child: Text(randomCancel),
                    ),
                  ),
              ],
            ),
            if (paws)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: CardOrnament(OrnamentSpot.solvedRight),
                ),
              ),
          ],
        ),
      ),
    );
    if (inCard) return card(context, 0);
    return CornerOrnaments(
      left: OrnamentSpot.solvedLeft,
      right: OrnamentSpot.solvedRight,
      builder: card,
    );
  }
}

/// The tips of a solved lesson in the room the card leaves them (owner,
/// 2026-12-03, the tutorial audit A4: "the tip fits or scrolls with a
/// clear cue, never cut half a line"). When they do not fit, the box is
/// made as high as the last whole line that fits, and under it an arrow
/// points down while more is below; a tap on the arrow scrolls on. The
/// scrollbar stays shown.
class TipsBox extends StatefulWidget {
  const TipsBox({
    required this.scroll,
    required this.child,
    this.cueKey = 'solved-tips-more',
    super.key,
  });

  final ScrollController scroll;
  final Widget child;

  /// The key of the arrow: 'solved-tips-more' under a lesson's tips,
  /// 'solved-sentence-more' under the sentence of a short card.
  final String cueKey;

  /// The height of the row of the arrow under the box.
  static const double cueHeight = 26;

  @override
  State<TipsBox> createState() => _TipsBoxState();
}

class _TipsBoxState extends State<TipsBox> {
  final GlobalKey content = GlobalKey();

  /// The height the box is cut to, at a line's bottom, for the room
  /// [forRoom]; null while everything fits.
  double? fitted;
  double? forRoom;

  /// More is below what is seen.
  bool more = false;

  @override
  void initState() {
    super.initState();
    widget.scroll.addListener(_moved);
  }

  @override
  void didUpdateWidget(TipsBox old) {
    super.didUpdateWidget(old);
    if (old.scroll != widget.scroll) {
      old.scroll.removeListener(_moved);
      widget.scroll.addListener(_moved);
    }
  }

  @override
  void dispose() {
    widget.scroll.removeListener(_moved);
    super.dispose();
  }

  void _moved() {
    if (!mounted || !widget.scroll.hasClients) return;
    final p = widget.scroll.position;
    final now = p.pixels < p.maxScrollExtent - 0.5;
    if (now != more) setState(() => more = now);
  }

  /// The bottoms of the lines of text of the tips, from the top of their
  /// content.
  List<double> _lineBottoms() {
    final box = content.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return const <double>[];
    final out = <double>[];
    void visit(RenderObject o) {
      if (o is RenderParagraph && o.hasSize) {
        final length = o.text.toPlainText().length;
        for (final line in o.getBoxesForSelection(
          TextSelection(baseOffset: 0, extentOffset: length),
        )) {
          out.add(o.localToGlobal(Offset(0, line.bottom), ancestor: box).dy);
        }
        return;
      }
      o.visitChildren(visit);
    }

    box.visitChildren(visit);
    return out..sort();
  }

  /// Once laid out in [room]: cut the box at the last whole line.
  void _fit(double room) {
    if (!mounted) return;
    final box = content.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    double? cut;
    if (box.size.height > room + 0.5) {
      final limit = room - TipsBox.cueHeight;
      for (final bottom in _lineBottoms()) {
        if (bottom + 2 <= limit) cut = bottom + 2;
      }
      cut = math.max(0, cut ?? limit).toDouble();
    }
    forRoom = room;
    final wasMore = more;
    final p = widget.scroll.hasClients ? widget.scroll.position : null;
    more = cut != null && (p == null || p.pixels < box.size.height - cut - 0.5);
    if (cut != fitted || more != wasMore) setState(() => fitted = cut);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final room = box.maxHeight;
      if (room != forRoom) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _fit(room));
      }
      final cut = room.isFinite ? fitted : null;
      final scroll = Scrollbar(
        controller: widget.scroll,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: widget.scroll,
          child: KeyedSubtree(key: content, child: widget.child),
        ),
      );
      if (cut == null) return scroll;
      // In a room lower than the arrow's row the arrow's row is as low
      // as the room (2026-12-08: a sentence on a short card).
      final cue = math
          .max(0, math.min(TipsBox.cueHeight, room - cut))
          .toDouble();
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(height: cut, child: scroll),
          SizedBox(
            height: cue,
            child: AnimatedOpacity(
              opacity: more ? 1 : 0,
              duration: const Duration(milliseconds: 150),
              child: GestureDetector(
                key: ValueKey<String>(widget.cueKey),
                behavior: HitTestBehavior.opaque,
                onTap: !more
                    ? null
                    : () {
                        final p = widget.scroll.position;
                        final to = (p.pixels + cut - 24).clamp(
                          p.minScrollExtent,
                          p.maxScrollExtent,
                        );
                        if (MediaQuery.disableAnimationsOf(context)) {
                          widget.scroll.jumpTo(to);
                        } else {
                          widget.scroll.animateTo(
                            to,
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOut,
                          );
                        }
                      },
                child: Center(
                  child: RotatedBox(
                    quarterTurns: 1,
                    child: UiIcon(
                      UiArt.next,
                      fallback: Icons.arrow_forward,
                      size: 22,
                      fallbackSize: 22,
                      color: ModeLook.of(context).ink,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}
