/// A card of the glossary or of an object opened over a case, with what
/// it speaks of lit on the board through the grey (APP-UX-004): an
/// object's card every object of its kind, an area's card its squares
/// (owner, 2026-12-07, problem 111), a door's or window's card the opening
/// a long press found (owner, 2026-12-13, 12.jpeg), and a grid word of a
/// statement (`clue`: "column 3", "a corner of the grid", "the edge") the
/// squares it means, its card then only its text (owner, 2026-12-14;
/// `gridWordSquares`); the word "window" or "door" of "in front of a
/// window" every window or door of the case and the squares in front of
/// each (owner, 2026-12-18; `openingWordLit`).
library;

import 'package:flutter/material.dart';

import '../engine/clue.dart';
import '../engine/glossary.dart';
import '../engine/grid_words.dart';
import '../engine/model.dart';
import '../engine/story.dart';
import '../widgets/term_picture.dart';

/// What the board lights while a card is up.
/// The openings: the one a long press found, or every one a statement's
/// "window" or "door" means.
typedef TermLit = ({Set<int> squares, List<Opening> openings});

/// Nothing lit.
const TermLit noTermLit = (squares: <int>{}, openings: <Opening>[]);

/// Opens the card of [id] over case [c]; [light] is told what to light
/// (and, the card gone, nothing) while [alive] says the screen is there.
Future<void> showTermLit(
  BuildContext context,
  CaseDef c,
  String id,
  Mode mode, {
  required bool numbers,
  required AnimationController sheet,
  required void Function(TermLit lit) light,
  required bool Function() alive,
  Opening? opening,
  Clue? clue,
}) async {
  final meant = clue == null ? const <int>{} : gridWordSquares(c, clue, id);
  final front = clue == null ? null : openingWordLit(c, clue, id);
  final lit = <int>{
    ...objectSquares(c, id),
    ...areaSquares(c, id),
    ...meant,
    ...?front?.squares,
  };
  final openings = <Opening>[?opening, ...?front?.openings];
  final any = lit.isNotEmpty || openings.isNotEmpty;
  if (any) light((squares: lit, openings: openings));
  await showTerm(
    context,
    id,
    mode,
    numbers: numbers,
    c: c,
    spotlight: any ? sheet : null,
    picture: meant.isEmpty,
  );
  if (!alive() || !any) return;
  light(noTermLit);
}
