/// What a hint shows on a grid (`GridMarks`): taken out of `case_grid.dart`
/// (2026-12-14, the doors' scenes), which exports it, to keep that file
/// short.
library;

import 'package:flutter/painting.dart' show Color;

/// What a hint shows on a grid at one of its steps (APP-GAM-006): where
/// one person can still be, what the step rules out, and what it speaks
/// of. Made by the screen from a step of the engine's `HintWalk`; the
/// grid draws it and decides nothing.
class GridMarks {
  const GridMarks({
    required this.letter,
    this.left = const <int>{},
    this.removed = const <int>{},
    this.lines = const <(int, bool, int)>[],
    this.objects = const <int>{},
    this.others = const <String, Set<int>>{},
    this.gone = const <String, Set<int>>{},
    this.squares = const <int>{},
    this.areas = const <int>{},
    this.spot,
    this.tinted = const <String, Color>{},
    this.count,
  });

  /// The letter on the marks: the person the hint is about.
  final String letter;

  /// The squares still possible: one mark each, black while there are
  /// several and green when there is one.
  final Set<int> left;

  /// The squares this step takes away: a faint mark struck through.
  final Set<int> removed;

  /// (grid, isRow, index) of the rows and columns lit from end to end.
  final List<(int, bool, int)> lines;

  /// The squares of the objects the step names: ringed.
  final Set<int> objects;

  /// Somebody else the step rests on, by their letter, with the squares
  /// still possible for them: small pale marks in a corner of each.
  final Map<String, Set<int>> others;

  /// Squares of somebody else this step takes away, by their letter: small
  /// struck marks in a corner (owner, 2026-12-01: one step per statement,
  /// everyone it rules out at once, each mark with its letter).
  final Map<String, Set<int>> gone;

  /// Single squares the step speaks of, lit like a line (owner,
  /// 2026-12-01, problem 26: "highlight it").
  final Set<int> squares;

  /// The areas the step speaks of, by index: lit, with their outline.
  final Set<int> areas;

  /// The square of a wrong placement the hint is about: framed.
  final int? spot;

  /// The letters of [others] drawn in their own colour, not pale: the
  /// people of a group that fills some lines (owner, 2026-12-11, batch 9).
  final Map<String, Color> tinted;

  /// A count to show on the tab of an area: the area, the words ("2 of
  /// 2"), how many are there and how many the statement names (batch 9).
  final (int area, String text, int have, int need)? count;
}
