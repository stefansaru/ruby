/// One person's card under the grid, and one line of a checklist: moved
/// out of `case_screen.dart` (2026-12-04, its 2000-line cap) as they were.
library;

import 'package:flutter/material.dart';

import '../engine/glossary.dart';
import '../engine/model.dart';
import '../engine/session.dart';
import '../engine/wording.dart';
import '../services/progress.dart';
import '../theme/faces.dart';
import '../theme/palette.dart';
import '../widgets/art.dart';
import '../widgets/clue_text.dart';
import '../widgets/piece.dart';
import '../widgets/ui_art.dart';
import 'case_screen.dart' show cardPieceSize;

/// One line of a checklist: a tick when the placements fit the
/// statement, a cross when they contradict it, an empty ring until then.
///
/// The words of a statement that the glossary explains are links to their
/// page ([spans], with [onTerm]); [onTerm] is null while a lesson's
/// walkthrough leads: there a tap on a card must be the tap the step waits
/// for.
class StatementLine extends StatelessWidget {
  const StatementLine(
    this.text,
    this.mark, {
    this.spans,
    this.onTerm,
    super.key,
  });

  final String text;
  final ClueMark mark;
  final List<ClueSpan>? spans;
  final ValueChanged<String>? onTerm;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 1, right: 6),
          // The drawn marks of the art when there are any (`UiArt.markMet`
          // ...), at 20 pixels, where the empty ring still reads on pale
          // paper; else the icons of before, at 18.
          child: UiIcon(
            switch (mark) {
              ClueMark.met => UiArt.markMet,
              ClueMark.broken => UiArt.markBroken,
              ClueMark.open => UiArt.markOpen,
            },
            imageKey: ValueKey<String>('mark-${mark.name}'),
            size: 20,
            fallbackSize: 18,
            fallback: switch (mark) {
              ClueMark.met => Icons.check_circle,
              ClueMark.broken => Icons.cancel,
              ClueMark.open => Icons.radio_button_unchecked,
            },
            color: switch (mark) {
              ClueMark.met => Colors.green,
              ClueMark.broken => Colors.red,
              ClueMark.open => Colors.black38,
            },
            semanticLabel: switch (mark) {
              ClueMark.met => words.fitsMark,
              ClueMark.broken => words.doesNotFitMark,
              ClueMark.open => null,
            },
          ),
        ),
        Expanded(
          child: spans == null
              ? ClueText(text, onTerm: onTerm)
              : ClueText.linked(spans!, onTerm: onTerm),
        ),
      ],
    ),
  );
}

/// One rule of the case above the statements: the game's lightbulb, small,
/// on the left at the height of the first line, then the rule as a plain
/// sentence (owner, 2026-12-05, problem 86: "We should have a lightbulb
/// before the rule text, to the left of it"; APP-UX-027). The bulb takes
/// the place and size of a statement's mark, so rules and statements start
/// their words on one edge.
class RuleLine extends StatelessWidget {
  const RuleLine(this.text, {super.key});

  final String text;

  /// The key of the bulb's drawing, so a test can find it.
  static const Key bulbKey = ValueKey<String>('rule-bulb');

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(top: 1, right: 6),
          child: UiIcon(
            UiArt.hint,
            imageKey: bulbKey,
            size: 20,
            fallbackSize: 18,
            fallback: Icons.lightbulb_outline,
          ),
        ),
        Expanded(child: ClueText(text)),
      ],
    ),
  );
}

/// The card of person [p]: their piece, name, square and statements, the
/// lightbulb for one more ([onMore]); a tap selects them ([onSelect]).
class PersonCard extends StatelessWidget {
  const PersonCard({
    required this.c,
    required this.session,
    required this.p,
    required this.mode,
    required this.cardKey,
    required this.moreKey,
    required this.shown,
    required this.onSelect,
    required this.onMore,
    required this.onTerm,
    super.key,
  });

  final CaseDef c;
  final CaseSession session;
  final int p;
  final Mode mode;

  /// The keys a lesson's step measures: the card and its lightbulb.
  final GlobalKey cardKey;
  final GlobalKey moreKey;

  /// How many of the person's extra statements are open.
  final int shown;
  final VoidCallback onSelect;
  final VoidCallback onMore;
  final ValueChanged<String>? onTerm;

  @override
  Widget build(BuildContext context) {
    final person = c.people[p];
    final placed = session.pos[p] >= 0;
    final isSelected = p == session.selected;
    final find = findOf(c, mode);
    // A thing has no hat: only somebody shows what they wear.
    final traits = person.traits.isEmpty || !(find.named || !person.isSilent)
        ? ''
        : words.traitsNote(person.traits);
    final where = placed ? '  ·  ${words.square(c, session.pos[p])}' : '';
    final done = placed && !session.misplaced(p);
    // The card is a panel of the art when there is one (APP-UX-012): the
    // pale card, a red frame when selected, grey when its person is on
    // their square; else the Material card of before.
    final panel = isSelected
        ? UiArt.panelCardSelected
        : (done ? UiArt.panelCardDone : UiArt.panelCard);
    final drawn = hasPanel(panel);
    return Opacity(
      key: cardKey,
      // A placed person's card steps back; the ticks stay readable. Not
      // when they are on a wrong square: that card is not done. The drawn
      // card is already grey, so it steps back less.
      opacity: done && !isSelected ? (drawn ? 0.8 : 0.55) : 1,
      child: NineSlice(
        panel,
        key: ValueKey<String>('person-${person.id}'),
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.symmetric(vertical: 3),
        fallback: (context, child) => Card(
          color: done ? Theme.of(context).colorScheme.surfaceDim : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              width: isSelected ? 3 : 1,
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Colors.black26,
            ),
          ),
          child: child,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(drawn ? 4 : 12),
            onTap: onSelect,
            child: Padding(
              // Inside the drawn card's frame, which is wider when selected.
              padding: drawn
                  ? const EdgeInsets.fromLTRB(12, 10, 6, 12)
                  : const EdgeInsets.fromLTRB(10, 8, 4, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ValueListenableBuilder<Art?>(
                    valueListenable: Art.loaded,
                    builder: (context, art, _) {
                      final piece = pieceOf(
                        art,
                        person,
                        mode,
                        find,
                        heads: Progress.heads.value,
                      );
                      return PieceView(
                        piece: piece,
                        // A letter on a card is black, never of a person's
                        // colour (owner, 2026-12-01); a head several people
                        // share keeps its colour to be told apart.
                        colour: piece.image == null
                            ? letterBlack
                            : personColor(p),
                        letter: pieceLetter(person, find),
                        size: cardPieceSize,
                        // Once placed, the card shows what the grid shows:
                        // green or red, and a cross when wrong
                        // (APP-GAM-015).
                        standing: !placed
                            ? Standing.waiting
                            : (session.misplaced(p)
                                  ? Standing.wrong
                                  : Standing.right),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${pieceTitle(c, p, mode)}$traits$where',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        if (person.isSilent)
                          StatementLine(
                            // With its links: "its area" opens the card
                            // of an area (owner, 2026-12-02).
                            words.silentLine(c, mode),
                            session.silentMark,
                            onTerm: onTerm,
                          )
                        else
                          for (final clue in session.statementsOf(
                            p,
                            shown: shown,
                          ))
                            StatementLine(
                              describeClue(c, clue, mode),
                              session.markOf(clue),
                              spans: linkedClue(c, clue, mode),
                              onTerm: onTerm,
                            ),
                        // On a wrong square: said as the last line of the
                        // list, with a cross.
                        if (session.misplaced(p))
                          Padding(
                            key: ValueKey<String>('misplaced-${person.id}'),
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                const Padding(
                                  padding: EdgeInsets.only(top: 1, right: 6),
                                  child: UiIcon(
                                    UiArt.markWrongPlace,
                                    fallback: Icons.cancel,
                                    size: 20,
                                    fallbackSize: 18,
                                    color: Colors.red,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    // One line in every story: "Wrong
                                    // square: " and the hint's first
                                    // reason (owner, 2026-12-02).
                                    noticeWrongSquare(c, session.pos, p, mode),
                                    style: boldOf(
                                      Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (shown < session.extrasOf(p).length)
                    IconButton(
                      key: moreKey,
                      tooltip: words.moreButton,
                      // The lightbulb, as the bar's hint has (owner,
                      // 2026-12-01: "please use the lightbulb instead of
                      // plus sign for the panels"); same action, same words.
                      icon: const UiIcon(
                        UiArt.hint,
                        fallback: Icons.lightbulb_outline,
                        size: 26,
                      ),
                      onPressed: onMore,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
