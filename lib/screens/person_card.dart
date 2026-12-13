/// One person's card under the grid, and one line of a checklist: moved
/// out of `case_screen.dart` (2026-12-04, its 2000-line cap) as they were.
library;

import 'package:flutter/material.dart';

import '../engine/clue.dart';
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
import '../widgets/shape_centre.dart';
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
  Widget build(BuildContext context) => MarkedLine(
    // The drawn marks of the art when there are any (`UiArt.markMet`
    // ...), at 20 pixels, where the empty ring still reads on pale
    // paper; else the icons of before, at 18.
    mark: UiIcon(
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
    child: spans == null
        ? ClueText(text, onTerm: onTerm)
        : ClueText.linked(spans!, onTerm: onTerm),
  );
}

/// A line of a list behind a small mark (a statement's tick, cross or
/// ring, a rule's lightbulb, the cross of a wrong square): the mark in a
/// box of [markSide] on the left, centred on the middle of the text's
/// first line, whichever of the two is the taller (owner, 2026-12-05,
/// problem 94: "Text in the panels should be slightly bigger and aligned
/// with the circle"; APP-UX-029). Until then both were set at the top,
/// and the text sat low beside its circle.
class MarkedLine extends StatelessWidget {
  const MarkedLine({required this.mark, required this.child, super.key});

  final Widget mark;
  final Widget child;

  /// The side of the box of the mark, in logical pixels.
  static const double markSide = 20;

  /// The gap between the mark and the words.
  static const double gap = 6;

  @override
  Widget build(BuildContext context) {
    final line = lineHeightOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(
              top: line > markSide ? (line - markSide) / 2 : 0,
              right: gap,
            ),
            child: SizedBox.square(
              dimension: markSide,
              child: Center(child: mark),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: line < markSide ? (markSide - line) / 2 : 0,
              ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}

/// The height of one line of the text style in use at [context], scaled
/// as the text is.
double lineHeightOf(BuildContext context) {
  final painter = TextPainter(
    text: TextSpan(text: 'Hg', style: DefaultTextStyle.of(context).style),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
  )..layout();
  final height = painter.height;
  painter.dispose();
  return height;
}

/// The no-break space: a line is never broken at it.
const String nbsp = ' ';

/// [text] with every space a no-break space: one word for the line
/// breaker ("column 1, row 1" on a card's head, R46).
String unbroken(String text) => text.replaceAll(' ', nbsp);

/// How much larger the words on a person's card are than the body text
/// of the screen (owner, 2026-12-05, problem 94, ruling "Centre all +
/// 10%"; APP-UX-029).
const double cardTextFactor = 1.1;

/// One rule of the case above the statements: the game's lightbulb, small,
/// on the left at the height of the first line, then the rule as a plain
/// sentence (owner, 2026-12-05, problem 86: "We should have a lightbulb
/// before the rule text, to the left of it"; APP-UX-027). The bulb takes
/// the place and size of a statement's mark, so rules and statements start
/// their words on one edge.
class RuleLine extends StatelessWidget {
  const RuleLine(this.text, {this.onTerm, super.key});

  final String text;

  /// Called with the id of an area or object the line names when its words
  /// are tapped (owner, 2026-12-07, problem 111); null: they are only bold
  /// (a lesson's walkthrough).
  final ValueChanged<String>? onTerm;

  /// The key of the bulb's drawing, so a test can find it.
  static const Key bulbKey = ValueKey<String>('rule-bulb');

  @override
  Widget build(BuildContext context) => MarkedLine(
    mark: const UiIcon(
      UiArt.hint,
      imageKey: bulbKey,
      size: 20,
      fallbackSize: 18,
      fallback: Icons.lightbulb_outline,
    ),
    child: ClueText(text, onTerm: onTerm),
  );
}

/// The size of the words of a card: the body text's, [cardTextFactor]
/// larger.
double cardBodySize(BuildContext context) =>
    (Theme.of(context).textTheme.bodyMedium?.fontSize ?? 14) * cardTextFactor;

TextStyle? _larger(TextStyle? style) {
  final size = style?.fontSize;
  return size == null
      ? style
      : style!.copyWith(fontSize: size * cardTextFactor);
}

/// The piece on a card, its drawn shape in the middle of its box: the
/// centre of the shape of a head is measured once per picture
/// ([ShapeCentres]), and until it is known the picture is drawn centred
/// (owner, 2026-12-05, problem 91; APP-UX-029).
class CardPiece extends StatefulWidget {
  const CardPiece({
    required this.piece,
    required this.colour,
    required this.letter,
    required this.size,
    required this.standing,
    super.key,
  });

  final Piece piece;
  final Color colour;
  final String letter;
  final double size;
  final Standing standing;

  @override
  State<CardPiece> createState() => _CardPieceState();
}

class _CardPieceState extends State<CardPiece> {
  @override
  Widget build(BuildContext context) {
    final image = widget.piece.image;
    Offset? centre;
    if (image != null) {
      centre = ShapeCentres.of(image);
      if (centre == null) {
        ShapeCentres.measure(image).then((_) {
          if (mounted) setState(() {});
        });
      }
    }
    return PieceView(
      piece: widget.piece,
      colour: widget.colour,
      letter: widget.letter,
      size: widget.size,
      standing: widget.standing,
      shapeCentre: centre,
    );
  }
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
    this.onLongPress,
    this.onStatementTerm,
    super.key,
  });

  final CaseDef c;
  final CaseSession session;
  final int p;

  /// A long press: the squares the person can still be on (owner,
  /// 2026-12-11, batch 9); null while a lesson's walkthrough leads.
  final VoidCallback? onLongPress;
  final Mode mode;

  /// The keys a lesson's step measures: the card and its lightbulb.
  final GlobalKey cardKey;
  final GlobalKey moreKey;

  /// How many of the person's extra statements are open.
  final int shown;
  final VoidCallback onSelect;
  final VoidCallback onMore;
  final ValueChanged<String>? onTerm;

  /// A word of one of the statements tapped, with that statement: a grid
  /// word's card lights the squares it means (`gridWordSquares`). Null:
  /// [onTerm] alone.
  final void Function(String id, Clue clue)? onStatementTerm;

  @override
  Widget build(BuildContext context) {
    final person = c.people[p];
    final placed = session.pos[p] >= 0;
    final isSelected = p == session.selected;
    final find = findOf(c, mode);
    // A thing has no hat: only somebody shows what they wear (the engine
    // says which, `showsLooks`).
    final traits = showsLooks(c, p, mode)
        ? words.traitsNote(person.traits)
        : '';
    // "column 1, row 1" never broken inside, and the "·" never at the
    // start of a line: no-break spaces in the square and before the dot
    // (owner, 2026-12-09, R46; APP-UX-029).
    final where = placed
        ? '$nbsp$nbsp·  ${unbroken(words.square(c, session.pos[p]))}'
        : '';
    final done = placed && !session.misplaced(p);
    // The card is a panel of the art when there is one (APP-UX-012): the
    // pale card, a red frame when selected, grey when its person is on
    // their square; else the Material card of before.
    final panel = isSelected
        ? UiArt.panelCardSelected
        : (done ? UiArt.panelCardDone : UiArt.panelCard);
    final drawn = hasPanel(panel);
    final more = shown < session.extrasOf(p).length;
    final head = ValueListenableBuilder<Art?>(
      valueListenable: Art.loaded,
      builder: (context, art, _) {
        final piece = pieceOf(
          art,
          person,
          mode,
          find,
          heads: Progress.heads.value,
        );
        return CardPiece(
          piece: piece,
          // A letter on a card is black, never of a person's colour (owner,
          // 2026-12-01); a head several people share keeps its colour to be
          // told apart.
          colour: piece.image == null ? letterBlack : personColor(p),
          letter: pieceLetter(person, find),
          size: cardPieceSize,
          // Once placed, the card shows what the grid shows: green or red,
          // and a cross when wrong (APP-GAM-015).
          standing: !placed
              ? Standing.waiting
              : (session.misplaced(p) ? Standing.wrong : Standing.right),
        );
      },
    );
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
            onLongPress: onLongPress,
            child: Padding(
              // Inside the drawn card's frame, which is wider when selected.
              // The right as wide as the left since the lightbulb went
              // under the head (2026-12-09).
              padding: drawn
                  ? const EdgeInsets.fromLTRB(12, 10, 12, 12)
                  : const EdgeInsets.fromLTRB(10, 8, 10, 8),
              // The head and the words centred on each other (owner,
              // 2026-12-05, problem 91: "Cora and Ben are not centered
              // vertically in their panel"; APP-UX-029).
              child: Row(
                children: <Widget>[
                  // The head, and under it the lightbulb for one more
                  // statement: the words get the width it took on the
                  // right (owner, 2026-12-09, N3: "put the light bulb
                  // under the portrait in order to save horizontal space").
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      head,
                      if (more)
                        IconButton(
                          key: moreKey,
                          tooltip: words.moreButton,
                          // The lightbulb, as the bar's hint has (owner,
                          // 2026-12-01: "please use the lightbulb instead
                          // of plus sign for the panels").
                          icon: const UiIcon(
                            UiArt.hint,
                            fallback: Icons.lightbulb_outline,
                            size: 26,
                          ),
                          onPressed: onMore,
                        ),
                    ],
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: TextStyle(fontSize: cardBodySize(context)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${pieceTitle(c, p, mode)}$traits$where',
                            style: _larger(
                              Theme.of(context).textTheme.titleSmall,
                            ),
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
                                onTerm: onTerm == null
                                    ? null
                                    : onStatementTerm == null
                                    ? onTerm
                                    : (String id) => onStatementTerm!(id, clue),
                              ),
                          // On a wrong square: said as the last line of the
                          // list, with a cross.
                          if (session.misplaced(p))
                            MarkedLine(
                              key: ValueKey<String>('misplaced-${person.id}'),
                              mark: const UiIcon(
                                UiArt.markWrongPlace,
                                fallback: Icons.cancel,
                                size: 20,
                                fallbackSize: 18,
                                color: Colors.red,
                              ),
                              child: Text(
                                // One line in every story: "Wrong square: "
                                // and the hint's first reason (owner,
                                // 2026-12-02).
                                noticeWrongSquare(c, session.pos, p, mode),
                                style: boldOf(
                                  _larger(
                                    Theme.of(context).textTheme.bodyMedium,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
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
