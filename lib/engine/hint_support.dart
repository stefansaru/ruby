/// What each step of the logic solver rests on: for every square a step
/// rules out, the squares ruled out before it that the reason needs
/// (2026-12-02, GEN-052). A hint walk tells a step only after the steps
/// that ruled out what it rests on, so that nothing is used before it is
/// shown. Pure Dart.
///
/// A ruled-out square is a pair (person, square), kept as one number,
/// [Supports.key]. A pair the board already shows (a person placed, the
/// row and column of somebody placed) rests on nothing and is never
/// needed.
library;

import 'atoms.dart';
import 'clue.dart';
import 'logic_solver.dart';
import 'model.dart';

class Supports {
  /// The supports of the solver's [steps], run with [clues] (the false
  /// statement of a liar case already turned round) from the people in
  /// [fixed].
  Supports(this.c, this.clues, this.fixed, this.steps)
    : n = c.people.length,
      atoms = Atoms(c, clues) {
    initial = <Set<int>>[
      for (var q = 0; q < n; q++)
        if (fixed.containsKey(q))
          <int>{fixed[q]!}
        else
          <int>{
            for (var x = 0; x < c.cells.length; x++)
              if (c.canOccupy(x)) x,
          },
    ];
    final cand = <Set<int>>[for (final s in initial) Set<int>.of(s)];
    for (var i = 0; i < steps.length; i++) {
      _before.add(<Set<int>>[for (final s in cand) Set<int>.of(s)]);
      final removed = steps[i].removed;
      for (var j = 0; j < removed.length; j++) {
        final (q, x) = removed[j];
        _where[key(q, x)] = (i, j);
        cand[q].remove(x);
      }
    }
  }

  final CaseDef c;
  final List<Clue> clues;
  final Map<int, int> fixed;
  final List<LogicStep> steps;
  final int n;
  final Atoms atoms;

  /// Every square each person could be on before any step.
  late final List<Set<int>> initial;

  final List<List<Set<int>>> _before = <List<Set<int>>>[];
  final Map<int, (int, int)> _where = <int, (int, int)>{};
  final Map<int, List<Set<int>>> _cache = <int, List<Set<int>>>{};

  int key(int q, int x) => q * c.cells.length + x;
  int personOf(int k) => k ~/ c.cells.length;
  int squareOf(int k) => k % c.cells.length;

  /// The step that ruled pair [k] out, or null when none did.
  int? stepOf(int k) => _where[k]?.$1;

  /// True when the board shows pair [k] without any step: the person is
  /// placed, or the square is in the row or column of somebody placed.
  bool free(int k) {
    final q = personOf(k);
    final x = squareOf(k);
    return fixed.containsKey(q) ||
        fixed.values.any((int f) => c.conflict(f, x));
  }

  /// The pairs pair [k] rests on: empty for a statement about one
  /// square; null when no step ruled [k] out.
  Set<int>? of(int k) {
    final w = _where[k];
    if (w == null) return null;
    return (_cache[w.$1] ??= _compute(w.$1))[w.$2];
  }

  bool _inLine((int, bool, int) line, int x) {
    final cell = c.cells[x];
    return cell.grid == line.$1 && (line.$2 ? cell.row : cell.col) == line.$3;
  }

  List<Set<int>> _compute(int i) {
    final s = steps[i];
    final state = <Set<int>>[for (final x in _before[i]) Set<int>.of(x)];
    // The pairs ruled out before (and, as the step goes, earlier in the
    // same step) that [want] picks.
    Set<int> absent(bool Function(int q, int y) want) => <int>{
      for (var q = 0; q < n; q++)
        for (final y in initial[q])
          if (!state[q].contains(y) && want(q, y) && !free(key(q, y)))
            key(q, y),
    };
    final out = <Set<int>>[];
    void each(Set<int> Function((int, int) r) support) {
      for (final r in s.removed) {
        out.add(support(r));
        state[r.$1].remove(r.$2);
      }
    }

    switch (s.technique) {
      case Technique.clue:
      case Technique.liarSplit:
        each((_) => const <int>{});
      case Technique.single:
        final a = s.person!;
        final sup = absent((int q, int _) => q == a);
        each((_) => sup);
      case Technique.lastInLine:
        final line = s.line!;
        final h = s.person!;
        final sup = absent((int q, int y) => q != h && _inLine(line, y));
        each((_) => sup);
      case Technique.oneFreeSquare:
        // Everybody ruled out of every other square of the line
        // (2026-12-02): then the free square is somebody's.
        final line = s.line!;
        final x = s.square!;
        final sup = absent((int _, int y) => y != x && _inLine(line, y));
        each((_) => sup);
      case Technique.intersection:
        final a = s.person!;
        each((r) => absent((int q, int y) => q == a && !c.conflict(r.$2, y)));
      case Technique.subset:
        final rows = <(int, bool, int)>[
          for (final l in s.lines)
            if (l.$2) l,
        ];
        final cols = <(int, bool, int)>[
          for (final l in s.lines)
            if (!l.$2) l,
        ];
        each((r) {
          final ls = rows.any((l) => _inLine(l, r.$2)) ? rows : cols;
          return absent(
            (int q, int y) =>
                s.group.contains(q) && !ls.any((l) => _inLine(l, y)),
          );
        });
      case Technique.pair:
        final got = _pair(s, state, absent);
        if (got != null) return got;
        each((_) => absent((int _, int _) => true));
      case Technique.counting:
        final got = _counting(s, state, absent);
        if (got != null) return got;
        each((_) => absent((int _, int _) => true));
      case Technique.whatIf:
        each((r) => _deadEnd(r, state, absent));
    }
    return out;
  }

  /// A pair step: the other person of the statement has no square that
  /// goes with the one ruled out.
  List<Set<int>>? _pair(
    LogicStep s,
    List<Set<int>> start,
    Set<int> Function(bool Function(int, int)) _,
  ) {
    tryAtom:
    for (final b in atoms.binary) {
      if (b.clue != s.clue || b.p != s.person) continue;
      if (!s.removed.every(((int, int) r) => r.$1 == b.p || r.$1 == b.q)) {
        continue;
      }
      final state = <Set<int>>[for (final x in start) Set<int>.of(x)];
      final out = <Set<int>>[];
      for (final (q, x) in s.removed) {
        final other = q == b.p ? b.q : b.p;
        bool fits(int y) =>
            !c.conflict(x, y) && (q == b.p ? b.ok(x, y) : b.ok(y, x));
        if (state[other].any(fits)) continue tryAtom;
        out.add(<int>{
          for (final y in initial[other])
            if (!state[other].contains(y) && fits(y) && !free(key(other, y)))
              key(other, y),
        });
        state[q].remove(x);
      }
      return out;
    }
    return null;
  }

  /// A counting step: a count statement, a statement about company in an
  /// area (and the silent piece's rule), or a statement checked whole.
  List<Set<int>>? _counting(
    LogicStep s,
    List<Set<int>> state,
    Set<int> Function(bool Function(int, int)) absent,
  ) {
    final i = s.clue;
    for (final a in atoms.counts) {
      if (a.clue != i) continue;
      final sup = _exactly(a.people, (int x) => a.test.test(c, x), a.n, state);
      if (sup == null ||
          !s.removed.every(((int, int) r) => a.people.contains(r.$1))) {
        continue;
      }
      return <Set<int>>[for (final _ in s.removed) sup];
    }
    for (final a in atoms.others) {
      if (a.clue != i || a.subject != s.person) continue;
      final got = _others(a, s, state, absent);
      if (got != null) return got;
    }
    for (final g in atoms.generic) {
      if (g.clue != i) continue;
      final out = <Set<int>>[];
      final st = <Set<int>>[for (final x in state) Set<int>.of(x)];
      for (final (q, x) in s.removed) {
        out.add(_hitting(g.what, q, x, st));
        st[q].remove(x);
      }
      return out;
    }
    return null;
  }

  /// Exactly [target] of [people] pass [test] (the solver's `_exactly`):
  /// the pairs that make the count certain, or null when it is not.
  Set<int>? _exactly(
    List<int> people,
    bool Function(int x) test,
    int target,
    List<Set<int>> state,
  ) {
    final sure = <int>[
      for (final p in people)
        if (state[p].every(test)) p,
    ];
    final possible = <int>[
      for (final p in people)
        if (state[p].any(test)) p,
    ];
    Set<int> pairs(Iterable<int> who, bool Function(int y) want) => <int>{
      for (final q in who)
        for (final y in initial[q])
          if (!state[q].contains(y) && want(y) && !free(key(q, y))) key(q, y),
    };
    if (sure.length == target) {
      return pairs(sure, (int y) => !test(y));
    }
    if (possible.length == target) {
      return pairs(<int>[
        for (final p in people)
          if (!possible.contains(p)) p,
      ], test);
    }
    return null;
  }

  /// "Alone", "no other man", "exactly 2 others" and the silent piece's rule:
  /// first the subject's squares where the count cannot be met, then,
  /// when one area is left, the count in that area.
  List<Set<int>>? _others(
    OthersAtom a,
    LogicStep s,
    List<Set<int>> start,
    Set<int> Function(bool Function(int, int)) _,
  ) {
    final state = <Set<int>>[for (final x in start) Set<int>.of(x)];
    final out = <Set<int>>[];
    var k = 0;
    final removed = s.removed;
    // Phase 1: the subject's squares.
    while (k < removed.length && removed[k].$1 == a.subject) {
      final x = removed[k].$2;
      final area = c.cells[x].area;
      bool inArea(int y) => c.cells[y].area == area;
      final sure = <int>[];
      final possible = <int>[];
      for (final p in a.people) {
        final open = <int>[
          for (final y in state[p])
            if (!c.conflict(x, y)) y,
        ];
        if (open.isNotEmpty && open.every(inArea)) sure.add(p);
        if (open.any(inArea)) possible.add(p);
      }
      Set<int> pairs(int q, bool Function(int y) want) => <int>{
        for (final y in initial[q])
          if (!state[q].contains(y) &&
              !c.conflict(x, y) &&
              want(y) &&
              !free(key(q, y)))
            key(q, y),
      };
      List<Set<int>> cheapest(List<int> who, int m, bool Function(int) w) {
        final each = <Set<int>>[for (final q in who) pairs(q, w)]
          ..sort((Set<int> u, Set<int> v) => u.length.compareTo(v.length));
        return each.take(m).toList();
      }

      final List<Set<int>> chosen;
      if (sure.length > a.n) {
        chosen = cheapest(sure, a.n + 1, (int y) => !inArea(y));
      } else if (possible.length < a.n) {
        final none = <int>[
          for (final p in a.people)
            if (!possible.contains(p)) p,
        ];
        chosen = cheapest(none, a.people.length - a.n + 1, inArea);
      } else {
        return null;
      }
      out.add(<int>{for (final u in chosen) ...u});
      state[a.subject].remove(x);
      k++;
    }
    if (k == removed.length) return out;
    // Phase 2: one area left for the subject.
    final areas = <int>{for (final x in state[a.subject]) c.cells[x].area};
    if (areas.length != 1) return null;
    final area = areas.first;
    final confined = <int>{
      for (final y in initial[a.subject])
        if (!state[a.subject].contains(y) &&
            c.cells[y].area != area &&
            !free(key(a.subject, y)))
          key(a.subject, y),
    };
    final sup = _exactly(
      a.people,
      (int y) => c.cells[y].area == area,
      a.n,
      state,
    );
    if (sup == null) return null;
    for (; k < removed.length; k++) {
      if (!a.people.contains(removed[k].$1)) return null;
      out.add(<int>{...confined, ...sup});
    }
    return out;
  }

  /// A statement checked whole: the squares ruled out before that the
  /// proof "no full placement with [q] on [x] keeps [what]" ran into. One
  /// search over what is left; a square it never reached, or reached only
  /// where it clashed with somebody already put down, changes nothing if
  /// shown again, so it is not needed. All of them when the search is too
  /// long.
  Set<int> _hitting(Clue what, int q, int x, List<Set<int>> state) {
    final gone = <int>{
      for (var r = 0; r < n; r++)
        for (final y in initial[r])
          if (!state[r].contains(y) && !free(key(r, y))) key(r, y),
    };
    final met = <int>{};
    final pos = List<int>.filled(n, -1)..[q] = x;
    final order = <int>[
      for (var p = 0; p < n; p++)
        if (p != q) p,
    ]..sort((int a, int b) => state[a].length.compareTo(state[b].length));
    var budget = 200000;
    var stop = false;
    void go(int d) {
      if (stop || budget-- <= 0) {
        stop = true;
        return;
      }
      if (d == order.length) {
        // A placement keeps it: the solver said none does. Be safe.
        if (what.holds(c, pos)) stop = true;
        return;
      }
      final p = order[d];
      next:
      for (final y in initial[p]) {
        for (var r = 0; r < n; r++) {
          if (pos[r] >= 0 && c.conflict(pos[r], y)) continue next;
        }
        if (!state[p].contains(y)) {
          final k = key(p, y);
          if (gone.contains(k)) met.add(k);
          continue;
        }
        pos[p] = y;
        go(d + 1);
        pos[p] = -1;
        if (stop) return;
      }
    }

    go(0);
    return stop ? gone : met;
  }

  /// A dead end: the fewest earlier steps (latest dropped first) whose
  /// squares still make [r] lead to a contradiction.
  Set<int> _deadEnd(
    (int, int) r,
    List<Set<int>> state,
    Set<int> Function(bool Function(int, int)) absent,
  ) {
    final all = absent((int _, int _) => true);
    final groups = <int, Set<int>>{};
    for (final k in all) {
      (groups[stepOf(k) ?? -1] ??= <int>{}).add(k);
    }
    List<Set<int>> with_(Set<int> shown) => <Set<int>>[
      for (var q = 0; q < n; q++)
        <int>{
          ...state[q],
          for (final y in initial[q])
            if (!state[q].contains(y) &&
                !shown.contains(key(q, y)) &&
                !free(key(q, y)))
              y,
        },
    ];
    if (deadEnd(c, clues, state, r.$1, r.$2) == null) return all;
    final keep = Set<int>.of(all);
    final order = groups.keys.toList()..sort((int a, int b) => b - a);
    for (final g in order) {
      final trial = keep.difference(groups[g]!);
      if (deadEnd(c, clues, with_(trial), r.$1, r.$2) != null) {
        keep.removeAll(groups[g]!);
      }
    }
    return keep;
  }
}
