/// Why somebody stands on a wrong square: the first reason a hint about
/// that placement gives (APP-GAM-006), kept apart so that the card of the
/// person can say the same reason in one line (owner, 2026-12-02;
/// APP-GAM-015): "Wrong square: Beth shares row 2 with Anna." Pure Dart.
library;

import 'atoms.dart';
import 'clue.dart';
import 'model.dart';

/// What a hint about a wrong placement gives as the reason.
enum WrongReason {
  /// A statement of the person's own is not true on the square.
  statement,

  /// Somebody placed right is in the same row or column, or touches.
  clash,

  /// The square fits their own statements; the steps of the walk rule
  /// it out. The card has no plain reason to give: "Wrong square."
  walk,
}

/// The first reason for a wrong placement, as data: the wording layer
/// says it in each language (`Wording.wrongSquare`).
class WrongWhy {
  const WrongWhy._(
    this.reason, {
    this.clue,
    this.said,
    this.other,
    this.clash,
    this.line,
  });

  /// No reason in a few words: the walk of a hint is needed.
  const WrongWhy.unsaid() : this._(WrongReason.walk);

  /// Statement [said] of the person, [clue] by its index into the case's
  /// clues, is not true on the square.
  const WrongWhy.statement(int clue, Clue said)
    : this._(WrongReason.statement, clue: clue, said: said);

  /// [other], who is placed right, shares the row or the column (number
  /// [line], from 0), or touches in a no-touch case.
  const WrongWhy.clash(int other, Clash clash, {int? line})
    : this._(WrongReason.clash, other: other, clash: clash, line: line);

  final WrongReason reason;

  /// For [WrongReason.statement]: the index of the statement, and the
  /// statement.
  final int? clue;
  final Clue? said;

  /// For [WrongReason.clash]: who is in the way, and how.
  final int? other;
  final Clash? clash;

  /// For a clash of a row or a column: its number, from 0.
  final int? line;
}

/// The people the reasoning about a wrong placement may build on: those
/// placed right, by person. (Without a certified solution nothing can be
/// called wrong, and everybody placed counts.)
Map<int, int> placedRight(CaseDef c, List<int> pos) {
  final answer = c.solution;
  return <int, int>{
    for (var q = 0; q < pos.length; q++)
      if (pos[q] >= 0 && (answer == null || answer[q] == pos[q])) q: pos[q],
  };
}

/// Why [p] may not stand on [at] with the people of [fixed] where they
/// are: first a statement of theirs that is not true there (never in a
/// liar case, where a statement that fails may be the lie), then
/// somebody of [fixed] in the way; else [WrongWhy.unsaid]. The same
/// order as the hint (`hintWalk`).
WrongWhy wrongWhy(CaseDef c, Map<int, int> fixed, int p, int at) {
  if (!c.liar) {
    for (var i = 0; i < c.clues.length; i++) {
      final clue = c.clues[i];
      if (clue.subject == p && breaks(c, clue, p, at, fixed)) {
        return WrongWhy.statement(i, clue);
      }
    }
  }
  for (final MapEntry<int, int>(key: q, value: there) in fixed.entries) {
    if (q == p) continue;
    final clash = c.clashOf(at, there);
    if (clash == null) continue;
    final x = c.cells[there];
    return WrongWhy.clash(
      q,
      clash,
      line: switch (clash) {
        Clash.row => x.row,
        Clash.column => x.col,
        Clash.touch => null,
      },
    );
  }
  return const WrongWhy.unsaid();
}

/// [wrongWhy] for [person] where the board [pos] has them. Null when they
/// are not placed or stand on their square.
WrongWhy? wrongWhyOf(CaseDef c, List<int> pos, int person) {
  final at = pos[person];
  final answer = c.solution;
  if (at < 0 || answer == null || answer[person] == at) return null;
  return wrongWhy(c, placedRight(c, pos), person, at);
}

/// True when [clue], said by [p], cannot be true with [p] on [at] and the
/// people of [fixed] where they are: a piece of it about [p]'s square
/// fails, or a piece between [p] and one of them does.
bool breaks(CaseDef c, Clue clue, int p, int at, Map<int, int> fixed) {
  final pieces = Atoms(c, <Clue>[clue], rules: false);
  for (final a in pieces.unary) {
    if (a.person == p && !a.test.test(c, at)) return true;
  }
  for (final a in pieces.binary) {
    if (a.p == p && fixed.containsKey(a.q) && !a.ok(at, fixed[a.q]!)) {
      return true;
    }
    if (a.q == p && fixed.containsKey(a.p) && !a.ok(fixed[a.p]!, at)) {
      return true;
    }
  }
  return false;
}
