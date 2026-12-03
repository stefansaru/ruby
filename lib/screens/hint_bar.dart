import 'package:flutter/material.dart';

import '../engine/hint_story.dart';
import '../engine/model.dart';
import '../engine/wording.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/case_grid.dart';
import '../widgets/clue_text.dart';
import '../widgets/ui_art.dart';

/// The bar of a hint on the grid, laid out as the owner asked
/// (2026-12-01, problem 27):
///
///     Step n of m
///     the sentence of the step      [Last step] [Close]
///     [<- Previous] [-> Next]
///
/// Previous is there but off on the first step; Next is not there on the
/// last. With the last step of a hint that leaves one square it also
/// says so; the player taps that square themselves.
///
/// Taken out of `case_screen.dart` on 2026-12-03 (the file passed 2000
/// lines); it draws what the case screen gives it.
class HintBar extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final open = walk;
    final now = open.steps[at];
    final last = at + 1 == open.steps.length;
    final theme = Theme.of(context);
    // A pinned note of the art (APP-UX-012), else the card of before;
    // the mode's ornaments on its top corners (APP-UX-015).
    return CornerOrnaments(
      left: OrnamentSpot.noteLeft,
      right: OrnamentSpot.noteRight,
      builder: (context, room) => NineSlice(
        UiArt.panelHint,
        key: barKey,
        padding: const EdgeInsets.fromLTRB(2, 8, 4, 2),
        extra: EdgeInsets.only(top: room),
        margin: const EdgeInsets.symmetric(vertical: 4),
        fallback: (context, child) =>
            Card(color: theme.colorScheme.secondaryContainer, child: child),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 4, 6),
          child: Column(
            key: const ValueKey<String>('hint-bar'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  words.hintStepOf(at + 1, open.steps.length),
                  key: const ValueKey<String>('hint-count'),
                  style: theme.textTheme.labelMedium,
                ),
              ),
              _scrollsIf(
                roomy,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4, right: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            ClueText(
                              now.marked,
                              onTerm: onTerm,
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
                      ),
                    ),
                    // A long hint can be cut short: straight to what it
                    // leaves. Not in a lesson, which walks step by step.
                    if (!inLesson && open.steps.length - at > 3)
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 104),
                        child: TextButton(
                          key: const ValueKey<String>('hint-last'),
                          onPressed: onLast,
                          child: Text(
                            words.hintLastButton,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    IconButton(
                      key: const ValueKey<String>('hint-close'),
                      tooltip: words.closeButton,
                      icon: const UiIcon(
                        UiArt.close,
                        fallback: Icons.close,
                        size: 28,
                      ),
                      onPressed: onClose,
                    ),
                  ],
                ),
              ),
              // A Wrap: on a narrow phone, or in a language with long
              // words, Next goes under Previous instead of out of the card.
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: <Widget>[
                    PixelButton(
                      key: const ValueKey<String>('hint-previous'),
                      onPressed: at == 0 || inLesson ? null : onPrevious,
                      label: words.hintPreviousButton,
                      icon: UiArt.back,
                      fallbackIcon: Icons.arrow_back,
                      tonal: true,
                    ),
                    if (!last)
                      PixelButton(
                        key: const ValueKey<String>('hint-next'),
                        onPressed: onNext,
                        label: words.walkNext,
                        icon: UiArt.next,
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

  /// [child] in a share of what is left that scrolls when [scrolls], else
  /// as it is (in a bar that scrolls as a whole).
  static Widget _scrollsIf(bool scrolls, Widget child) =>
      scrolls ? Flexible(child: SingleChildScrollView(child: child)) : child;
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
        letter(q): squares,
    },
    gone: <String, Set<int>>{
      for (final MapEntry<int, Set<int>>(key: q, value: squares)
          in at.gone.entries)
        letter(q): squares,
    },
    squares: at.squares,
    areas: at.areas,
    spot: at.spot,
  );
}
