import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/hint_story.dart';
import '../engine/model.dart';
import '../engine/session.dart';
import '../engine/wording.dart';
import '../theme/mode_look.dart';
import '../theme/palette.dart' show personColor;
import '../widgets/art.dart';
import '../widgets/case_grid.dart';
import '../widgets/clue_text.dart';
import '../widgets/ui_art.dart';
import 'solved_card.dart' show TipsBox;

/// The bar of a hint on the grid, laid out as the owner asked
/// (2026-12-01, problem 27; Close in the corner 2026-12-04):
///
///     Step n of m                                [Close]
///     the sentence of the step
///     [<- Previous] [-> Next] [Last step]
///
/// Previous is there but off on the first step; Next is not there on the
/// last. In a lesson (Previous always off) the last step has no row of
/// buttons at all (2026-12-04). With the last step of a hint that leaves one square it also
/// says so; the player taps that square themselves.
///
/// The note grows with its sentence up to the share the case screen gives
/// it; beyond that the sentence is cut at its last whole line and an arrow
/// under it says that more is below, as the tips of a solved lesson do
/// ([TipsBox]; coordinator, 2026-12-04, on the longer sentences of
/// GEN-068: the sentence was cut in the middle of a line with no cue, and
/// "Last step" stood in the middle of the text). "Last step" is in the row
/// of the buttons.
///
/// Taken out of `case_screen.dart` on 2026-12-03 (the file passed 2000
/// lines); it draws what the case screen gives it.
class HintBar extends StatefulWidget {
  const HintBar({
    required this.walk,
    required this.at,
    required this.barKey,
    required this.onPrevious,
    required this.onNext,
    required this.onLast,
    required this.onClose,
    this.roomy = true,
    this.inLesson = false,
    this.onTerm,
    super.key,
  });

  /// The most an open hint ([hint]) or a notice alone takes of the cards'
  /// column, [under] high. Upright 0.34 of the screen's height for a hint
  /// and 0.3 for a notice (as since 2026-12-01).
  /// In landscape three quarters of the column, as the solved card
  /// (APP-UX-033), and never less than 300 pixels while the column has
  /// them. *Why* (campaign of 2026-12-08, F01): at a third, its sentence
  /// was cut to no line at 841 by 673 in Italian, and Next was below the
  /// edge at 915 by 412 and 882 by 344.
  static double room(BuildContext context, double under, {bool hint = true}) {
    final size = MediaQuery.sizeOf(context);
    if (!hint || size.width <= size.height) {
      return (size.height * (hint ? 0.34 : 0.3)).clamp(0.0, under);
    }
    return math.max(under * 0.75, 300.0).clamp(0.0, under);
  }

  /// Below this height the bar scrolls as a whole ([roomy] false). In
  /// landscape 260: the count, Close, Previous, Next, "Last step" on its
  /// own row, the arrow and the corner ornaments take about 230, and a
  /// bar given less overflowed (the fuzz test at 780 by 360, a hint and
  /// a notice sharing the room) or showed no line of its sentence.
  /// Upright 200, as since 2026-12-01.
  static double roomyLeast(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return size.width > size.height ? 260 : 200;
  }

  /// The open hint and the step of it shown.
  final HintWalk walk;
  final int at;

  /// The key of the note, which a lesson's step measures.
  final GlobalKey barKey;

  /// False: the bar scrolls as a whole (a low screen, a lesson's page).
  final bool roomy;

  /// A lesson's walkthrough leads: no "Last step", Previous off.
  final bool inLesson;

  /// A word of the glossary tapped; null while a lesson leads.
  final ValueChanged<String>? onTerm;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onLast;
  final VoidCallback onClose;

  @override
  State<HintBar> createState() => _HintBarState();
}

class _HintBarState extends State<HintBar> {
  /// The scroll of the sentence of the step shown: a new one per step, so
  /// that every step starts at its first line.
  ScrollController scroll = ScrollController();

  @override
  void didUpdateWidget(HintBar old) {
    super.didUpdateWidget(old);
    if (old.at != widget.at || !identical(old.walk, widget.walk)) {
      final gone = scroll;
      scroll = ScrollController();
      WidgetsBinding.instance.addPostFrameCallback((_) => gone.dispose());
    }
  }

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final open = widget.walk;
    final at = widget.at;
    final now = open.steps[at];
    final last = at + 1 == open.steps.length;
    final theme = Theme.of(context);
    final sentence = Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ClueText(
            // A dead end's chain longer than the grid shows ends in "..."
            // (owner, 2026-12-11, batch 9: "up to six squares").
            now.chainCut ? '${now.marked} …' : now.marked,
            onTerm: widget.onTerm,
            key: const ValueKey<String>('hint-text'),
          ),
          if (last && open.closing.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: ClueText(
                open.closing,
                key: const ValueKey<String>('hint-closing'),
              ),
            ),
        ],
      ),
    );
    // A pinned note of the art (APP-UX-012), else the card of before;
    // the mode's ornaments on its top corners (APP-UX-015).
    return CornerOrnaments(
      left: OrnamentSpot.noteLeft,
      right: OrnamentSpot.noteRight,
      builder: (context, room) => NineSlice(
        UiArt.panelHint,
        key: widget.barKey,
        padding: const EdgeInsets.fromLTRB(2, 8, 4, 2),
        extra: EdgeInsets.only(top: room),
        margin: const EdgeInsets.symmetric(vertical: 4),
        fallback: (context, child) =>
            Card(color: theme.colorScheme.secondaryContainer, child: child),
        child: Padding(
          // No room above the row of Close: its 48 pixels of touch are taller
          // than the count, and a lesson's page has no pixel to spare.
          padding: const EdgeInsets.fromLTRB(12, 0, 4, 6),
          child: Column(
            key: const ValueKey<String>('hint-bar'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // "Step n of m" with Close in the note's top right corner,
              // on the line of the count (owner, 2026-12-04, problems
              // 69b-d: "move the "x" in the hint subwindow to be on the top
              // right corner"); until then Close stood beside the sentence,
              // lower than the corner. Just left of the mode's ornament in
              // the corner, when one is drawn there (APP-UX-015).
              Padding(
                padding: EdgeInsetsDirectional.only(
                  end: room > 0 ? ModeLook.cornerSize - 4 : 0,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                words.hintStepOf(at + 1, open.steps.length),
                                key: const ValueKey<String>('hint-count'),
                                style: theme.textTheme.labelMedium,
                              ),
                              if (now.term case final String term) ...<Widget>[
                                const SizedBox(width: 10),
                                TechniqueLabel(
                                  term: term,
                                  onTap: widget.onTerm == null
                                      ? null
                                      : () => widget.onTerm!(term),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      key: const ValueKey<String>('hint-close'),
                      tooltip: words.closeButton,
                      // 48 pixels of touch, as every icon button (APP-UX-012).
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
              // The sentence: whole when it fits, else cut at a whole line
              // with the arrow under it (one box per step).
              if (widget.roomy)
                Flexible(
                  child: TipsBox(
                    key: ValueKey<int>(at),
                    scroll: scroll,
                    child: sentence,
                  ),
                )
              else
                sentence,
              // A Wrap: on a narrow phone, or in a language with long
              // words, Next goes under Previous instead of out of the card.
              // Left out on a lesson's last step, where nothing in it can
              // be pressed (Previous is off in a lesson, Next is not there
              // on the last step): 52 pixels of a lesson's page that A1
              // needs on a small phone since Close took its own row
              // (2026-12-04).
              if (!(widget.inLesson && last))
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      PixelButton(
                        key: const ValueKey<String>('hint-previous'),
                        onPressed: at == 0 || widget.inLesson
                            ? null
                            : widget.onPrevious,
                        label: words.hintPreviousButton,
                        icon: UiArt.back,
                        fallbackIcon: Icons.arrow_back,
                        tonal: true,
                      ),
                      if (!last)
                        PixelButton(
                          key: const ValueKey<String>('hint-next'),
                          onPressed: widget.onNext,
                          label: words.walkNext,
                          icon: UiArt.next,
                        ),
                      // A long hint can be cut short: straight to what it
                      // leaves. Not in a lesson, which walks step by step.
                      if (!widget.inLesson && open.steps.length - at > 3)
                        TextButton(
                          key: const ValueKey<String>('hint-last'),
                          onPressed: widget.onLast,
                          child: Text(
                            words.hintLastButton,
                            textAlign: TextAlign.center,
                          ),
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

/// The name of the way of thinking a hint step is, right of "Step n of
/// m": the glossary's title of [term], small, in a thin frame; a tap opens
/// its card ([onTap]; owner, 2026-12-11, batch 9: "a label per hint step"
/// with "a glossary card per technique"). Null [onTap]: shown, not
/// pressable (a lesson's walkthrough leads).
class TechniqueLabel extends StatelessWidget {
  const TechniqueLabel({required this.term, this.onTap, super.key});

  final String term;
  final VoidCallback? onTap;

  /// The key of the label, so a test can find it.
  static const Key labelKey = ValueKey<String>('hint-technique');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        key: labelKey,
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: ink.withValues(alpha: 0.45)),
          ),
          child: Text(
            words.termTitle(term),
            style: theme.textTheme.labelSmall?.copyWith(
              color: ink,
              decoration: onTap == null ? null : TextDecoration.underline,
              decorationStyle: TextDecorationStyle.dotted,
            ),
          ),
        ),
      ),
    );
  }
}

/// A notice, with a button to put it away.
class NoticeCard extends StatelessWidget {
  const NoticeCard(
    this.message, {
    required this.cardKey,
    required this.onClose,
    super.key,
  });

  final String message;

  /// The key of the note, which a lesson's step measures.
  final GlobalKey cardKey;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => CornerOrnaments(
    left: OrnamentSpot.noteLeft,
    right: OrnamentSpot.noteRight,
    builder: (context, room) => NineSlice(
      UiArt.panelHint,
      key: cardKey,
      padding: const EdgeInsets.fromLTRB(2, 8, 4, 2),
      extra: EdgeInsets.only(top: room),
      margin: const EdgeInsets.symmetric(vertical: 4),
      fallback: (context, child) => Card(
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: child,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: ClueText(
                  message,
                  key: const ValueKey<String>('message'),
                ),
              ),
            ),
            IconButton(
              tooltip: words.closeButton,
              icon: const UiIcon(UiArt.close, fallback: Icons.close, size: 24),
              onPressed: onClose,
            ),
          ],
        ),
      ),
    ),
  );
}

/// What [open] shows on the grids at its step [step], told in [mode].
GridMarks hintMarks(CaseDef c, HintWalk open, int step, Mode mode) {
  final at = open.steps[step];
  final find = findOf(c, mode);
  String letter(int p) => pieceLetter(c.people[p], find);
  // A dead end's chain: the squares the supposition takes from somebody,
  // struck with their letter, not also pale (owner, 2026-12-11, batch 9).
  final chainOf = at.chainOf;
  final chain = at.chain.toSet();
  final count = at.count;
  return GridMarks(
    letter: letter(open.person),
    left: at.left,
    // The first reason starts from every free square: what it leaves
    // is the picture, and a struck mark on all the others would bury
    // it (owner: "simply show the grid around the boat").
    removed: at.before.length == open.start.length ? const <int>{} : at.removed,
    lines: at.lines,
    objects: at.objects,
    others: <String, Set<int>>{
      for (final MapEntry<int, Set<int>>(key: q, value: squares)
          in at.others.entries)
        letter(q): q == chainOf ? squares.difference(chain) : squares,
    },
    gone: <String, Set<int>>{
      for (final MapEntry<int, Set<int>>(key: q, value: squares)
          in at.gone.entries)
        letter(q): squares,
      if (chainOf != null)
        letter(chainOf): <int>{...?at.gone[chainOf], ...chain},
    },
    squares: at.squares,
    areas: at.areas,
    spot: at.spot,
    // The people of a group that fills some lines, in their own colour.
    tinted: <String, Color>{
      for (final q in at.group)
        if (q != open.person) letter(q): personColor(q),
    },
    count: count == null
        ? null
        : (
            count.area,
            words.hintCount(count.have, count.need),
            count.have,
            count.need,
          ),
  );
}

/// The squares [p] can still be on ([CaseSession.openSquaresOf]), drawn as
/// a hint's first marks: what a long press on their card shows (owner,
/// 2026-12-11, batch 9). Black, or green when one is left.
GridMarks chosenMarks(CaseDef c, CaseSession session, int p, Mode mode) =>
    GridMarks(
      letter: pieceLetter(c.people[p], findOf(c, mode)),
      left: session.openSquaresOf(p),
    );
