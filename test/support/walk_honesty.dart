// GEN-052: every step of a hint walk follows from the board, the rules,
// the one statement or rule it cites, and what earlier steps of the same
// walk have shown. Checked apart from the code that builds the walk
// (lib/engine/hint_story.dart, hint_support.dart): each step is
// re-derived here from what the walk has shown so far. Taken from the
// campaign sweep's leap check (test/explore/campaign/sweep.dart,
// 2026-12-02), strict: the marks a step shows for somebody else count only
// as far as earlier steps took squares away; and dead ends are checked
// too, by asking the solver on what was shown.
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

final RegExp _bold = RegExp(r'\*\*(.+?)\*\*');

int _personOf(CaseDef c, Mode mode, String word) {
  final w = word.toLowerCase();
  for (var p = 0; p < c.people.length; p++) {
    if (pieceTitle(c, p, mode).toLowerCase() == w) return p;
  }
  return -1;
}

bool _inLine(CaseDef c, (int, bool, int) l, int x) {
  final cell = c.cells[x];
  return cell.grid == l.$1 && (l.$2 ? cell.row : cell.col) == l.$3;
}

/// The leaps of [walk], asked for on [pos]: one line per step that uses
/// something not shown before it. Empty when the walk is honest.
List<String> walkLeaps(
  CaseDef c,
  List<int> pos,
  Hint h,
  HintWalk walk,
  Mode mode,
) {
  final n = c.people.length;
  final leaps = <String>[];
  final placed = <int, int>{
    for (var q = 0; q < n; q++)
      if (pos[q] >= 0 && pos[q] == c.solution![q]) q: pos[q],
  };
  final k = <Set<int>>[
    for (var q = 0; q < n; q++)
      if (placed.containsKey(q))
        <int>{placed[q]!}
      else
        <int>{
          for (var x = 0; x < c.cells.length; x++)
            if (c.canOccupy(x) &&
                !placed.containsValue(x) &&
                !placed.values.any((int y) => c.clash(x, y)))
              x,
        },
  ];
  final lie =
      h.lie ??
      walk.steps
          .where((WalkStep s) => s.cause == WalkCause.words && s.clue != null)
          .firstOrNull
          ?.clue;
  final clues = <Clue>[
    for (var i = 0; i < c.clues.length; i++)
      if (i == lie) negate(c.clues[i]) else c.clues[i],
  ];
  for (var i = 0; i < walk.steps.length; i++) {
    final s = walk.steps[i];
    var about = -1;
    for (final m in _bold.allMatches(s.text)) {
      about = _personOf(c, mode, m.group(1)!);
      if (about >= 0) break;
    }
    if (s.cause == WalkCause.solver || s.cause == WalkCause.ownStatement) {
      final kk = <Set<int>>[for (final x in k) Set<int>.of(x)];
      kk[h.person] = kk[h.person].intersection(s.before);
      final why = _justify(
        c,
        s,
        kk,
        h.person,
        about,
        clues,
        placed.keys.toSet(),
      );
      if (why != null) {
        leaps.add(
          '${c.id} step ${i + 1}/${walk.steps.length} '
          '"${s.text}": $why',
        );
      }
    }
    // The marks shown for others leave out nothing the walk has not
    // taken away.
    s.others.forEach((int q, Set<int> xs) {
      if (!xs.containsAll(k[q])) {
        leaps.add(
          '${c.id} step ${i + 1}: marks for ${c.people[q].name} '
          'leave out squares the walk never took away',
        );
      }
    });
    k[h.person].removeAll(s.removed);
    s.gone.forEach((int q, Set<int> xs) => k[q].removeAll(xs));
    _implied(c, s, k, about, placed.keys.toSet());
  }
  return leaps;
}

void _implied(
  CaseDef c,
  WalkStep s,
  List<Set<int>> k,
  int about,
  Set<int> placed,
) {
  final n = c.people.length;
  switch (s.technique) {
    case Technique.single:
      if (about < 0 || s.squares.isEmpty) return;
      final x = s.squares.first;
      k[about] = <int>{x};
      for (var q = 0; q < n; q++) {
        if (q != about) k[q].removeWhere((int y) => y == x || c.conflict(x, y));
      }
    case Technique.lastInLine:
      if (about < 0 || s.lines.isEmpty) return;
      k[about].removeWhere((int x) => !_inLine(c, s.lines.first, x));
    case Technique.oneFreeSquare:
      // Somebody stands on the free square: its row and column are empty
      // for everybody else, whoever that is.
      if (s.squares.length != 1) return;
      final x = s.squares.first;
      for (var q = 0; q < n; q++) {
        k[q].removeWhere((int y) => y != x && c.conflict(x, y));
      }
    case Technique.subset:
      final g = _group(c, s, k, placed);
      if (g == null) return;
      for (var q = 0; q < n; q++) {
        if (g.contains(q)) continue;
        k[q].removeWhere(
          (int x) => s.lines.any(((int, bool, int) l) => _inLine(c, l, x)),
        );
      }
    default:
  }
}

/// The group of a subset step: the people not placed whose squares all
/// lie in its lines of one kind, as many as those lines. (Somebody with one
/// square left who is not placed, such as the silent piece waiting to be placed
/// last, counts; the sweep's first check left them out.)
Set<int>? _group(CaseDef c, WalkStep s, List<Set<int>> k, Set<int> placed) {
  for (final rows in <bool>[true, false]) {
    final lines = [
      for (final l in s.lines)
        if (l.$2 == rows) l,
    ];
    if (lines.isEmpty) continue;
    final g = <int>{
      for (var q = 0; q < c.people.length; q++)
        if (!placed.contains(q) &&
            k[q].isNotEmpty &&
            k[q].every(
              (int x) => lines.any(((int, bool, int) l) => _inLine(c, l, x)),
            ))
          q,
    };
    if (g.length == lines.length) return g;
  }
  return null;
}

bool? _witness(
  CaseDef c,
  List<Set<int>> k,
  int q,
  int x,
  bool Function(List<int>) ok,
) {
  final n = c.people.length;
  final pos = List<int>.filled(n, -1)..[q] = x;
  final order = <int>[
    for (var p = 0; p < n; p++)
      if (p != q) p,
  ]..sort((int a, int b) => k[a].length.compareTo(k[b].length));
  var left = 200000;
  var gaveUp = false;
  bool go(int d) {
    if (left-- <= 0) {
      gaveUp = true;
      return false;
    }
    if (d == order.length) return ok(pos);
    final p = order[d];
    next:
    for (final y in k[p]) {
      for (var r = 0; r < n; r++) {
        if (pos[r] >= 0 && (pos[r] == y || c.clash(pos[r], y))) continue next;
      }
      pos[p] = y;
      if (go(d + 1)) return true;
      pos[p] = -1;
      if (gaveUp) return false;
    }
    return false;
  }

  if (!k[q].contains(x)) return false;
  final found = go(0);
  if (found) return true;
  return gaveUp ? null : false;
}

String? _justify(
  CaseDef c,
  WalkStep s,
  List<Set<int>> k,
  int p,
  int about,
  List<Clue> clues,
  Set<int> placed,
) {
  final pairs = <(int, int)>[
    for (final x in s.removed) (p, x),
    for (final e in s.gone.entries)
      for (final x in e.value) (e.key, x),
  ];
  String label((int, int) r) =>
      '${c.people[r.$1].name} off ${c.cellLabel(r.$2)}';
  String? settle(
    bool Function((int, int) r) follows,
    String Function((int, int)) why,
  ) {
    var open = List<(int, int)>.of(pairs);
    var moved = true;
    while (open.isNotEmpty && moved) {
      moved = false;
      final still = <(int, int)>[];
      for (final r in open) {
        if (follows(r)) {
          k[r.$1].remove(r.$2);
          moved = true;
        } else {
          still.add(r);
        }
      }
      open = still;
    }
    return open.isEmpty ? null : why(open.first);
  }

  Atoms? atoms() {
    final i = s.clue;
    if (i == null) return null;
    if (i == noTouchRule) return Atoms(c, const <Clue>[]);
    // A rule that keeps people out of areas (GEN-071): its own pieces.
    if (barredOfIndex(i) >= 0) {
      return Atoms(c, const <Clue>[])
        ..unary.retainWhere((UnaryAtom u) => u.clue == i);
    }
    return i < 0 ? null : Atoms(c, <Clue>[clues[i]], rules: false);
  }

  bool unaryOut(Atoms a, (int, int) r) =>
      a.unary.any((UnaryAtom u) => u.person == r.$1 && !u.test.test(c, r.$2));

  switch (s.technique) {
    case null:
    case Technique.clue:
      final a = atoms();
      if (a == null) return null;
      return settle(
        (r) => unaryOut(a, r),
        (r) => 'the statement does not rule out ${label(r)}',
      );
    case Technique.single:
      if (about < 0 || s.squares.isEmpty) return 'placement of whom?';
      final x = s.squares.first;
      if (k[about].length != 1 || k[about].first != x) {
        return '${c.people[about].name} still had ${k[about].length} squares '
            'as shown';
      }
      return null;
    case Technique.lastInLine:
      if (s.lines.isEmpty || about < 0) return 'line or person not given';
      final l = s.lines.first;
      final also = <String>[
        for (var q = 0; q < c.people.length; q++)
          if (q != about && k[q].any((int x) => _inLine(c, l, x)))
            c.people[q].name,
      ];
      return also.isEmpty
          ? null
          : 'as shown, ${also.join(', ')} could still be in that line';
    case Technique.oneFreeSquare:
      // As shown, nobody can be on another square of the line, and what
      // the step takes away is in the free square's row or column.
      if (s.lines.isEmpty || s.squares.length != 1) {
        return 'line or square not given';
      }
      final l = s.lines.first;
      final x = s.squares.first;
      if (!_inLine(c, l, x)) return 'the square is not in the line';
      final also = <String>[
        for (var q = 0; q < c.people.length; q++)
          if (k[q].any((int y) => y != x && _inLine(c, l, y))) c.people[q].name,
      ];
      if (also.isNotEmpty) {
        return 'as shown, ${also.join(', ')} could still be on another '
            'square of that line';
      }
      return settle(
        (r) => r.$2 != x && c.conflict(r.$2, x),
        (r) => '${label(r)} is not in line with the free square',
      );
    case Technique.intersection:
      if (about < 0) return 'person not named';
      final mine = k[about];
      return settle(
        (r) => r.$1 != about && mine.every((int y) => c.conflict(r.$2, y)),
        (r) =>
            'as shown, ${c.people[about].name} is not always in line with '
            '${c.cellLabel(r.$2)}',
      );
    case Technique.pair:
      final a = atoms();
      if (a == null) return null;
      return settle((r) {
        if (unaryOut(a, r)) return true;
        for (final b in a.binary) {
          if (b.p == r.$1 &&
              !k[b.q].any((int y) => !c.conflict(r.$2, y) && b.ok(r.$2, y))) {
            return true;
          }
          if (b.q == r.$1 &&
              !k[b.p].any((int y) => !c.conflict(y, r.$2) && b.ok(y, r.$2))) {
            return true;
          }
        }
        return false;
      }, (r) => 'as shown, ${label(r)} still has a partner square');
    case Technique.subset:
      return _group(c, s, k, placed) == null
          ? 'as shown, no group fills exactly the lit lines'
          : null;
    case Technique.counting:
      final i = s.clue;
      bool ok(List<int> pos) {
        if (i == silentRule) return c.answerIn(pos) >= 0;
        if (i == null || i < 0) return true;
        return clues[i].holds(c, pos);
      }

      return settle(
        (r) => _witness(c, k, r.$1, r.$2, ok) != true,
        (r) =>
            'as shown, a full placement with ${label(r)} keeps the rule '
            'or statement cited',
      );
    case Technique.whatIf:
      return settle(
        (r) => deadEnd(c, clues, k, r.$1, r.$2) != null,
        (r) => 'as shown, ${label(r)} is no dead end',
      );
    case Technique.liarSplit:
      return null;
  }
}
