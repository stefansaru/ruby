/// The exact solver: finds every placement that obeys the rules and clues.
/// It answers one question for the generator and the tests: does this case
/// have exactly one solution? It does not explain anything; the logic solver
/// (logic_solver.dart) does that.
///
/// How it searches. People are placed one at a time, the person with the
/// fewest squares left first, squares lowest first; after each placement
/// the squares it rules out are taken from everyone else. Beside those sets
/// the search carries a second, smaller set of squares per person (the
/// "shadow"), kept by stronger reasoning: singles, rows and columns that
/// must be filled, two-person pieces checked both ways, counts, the silent
/// piece's rule and "more in A than in B". A square that left the shadow cannot be
/// part of any solution below the current node, so it is skipped.
///
/// Proposed on 2026-11-27 (`output/optimize/REPORT.md`), in the engine since
/// 2026-12-03 (GEN-067), when a dry run with it gave all eight packs byte
/// for byte. A [SearchBudget] bounds the work by a count of squares tried.
///
/// *Why two sets (2026-11-27):* the first set alone decides who is placed
/// next and in which order squares are tried, exactly as before the shadow
/// existed. Skipped branches hold no solution, so the solutions come out in
/// the same order and a `limit` cuts at the same one. The generator draws
/// its statements from the solutions found, so the shipped packs did not
/// change when the shadow was added; a change that lets the shadow decide
/// the order would change them.
///
/// The generator asks about the same scene hundreds of times with slightly
/// different clue lists. What a clue means square by square does not change
/// between those calls, so it is worked out once per scene and clue object.
///
/// The sets are lists of 32-bit words, so the code also runs on the web,
/// and plain lists, because the engine imports nothing but itself (GEN-023).
library;

import 'atoms.dart';
import 'clue.dart';
import 'model.dart';

/// How much searching a caller allows (2026-12-03, GEN-067): at most
/// [limit] squares tried, over every call it is handed to. A count of
/// squares, never a clock, so the same case gives up at the same point on
/// every machine and a pack built with it rebuilds byte for byte.
class SearchBudget {
  SearchBudget(this.limit) {
    if (limit < 1) {
      throw ArgumentError.value(limit, 'limit', 'must be at least 1');
    }
  }

  /// The most squares the searches may try in all.
  final int limit;

  /// The squares tried so far.
  int used = 0;

  /// The searches ran out: what they found may be short of what there is,
  /// so a caller must not read it as an answer.
  bool get spent => used > limit;
}

/// Up to [limit] distinct solutions of [c]. A case is valid when the result
/// has exactly one entry with `limit: 2`. With a [budget] the search stops
/// once the budget is [SearchBudget.spent]; the caller checks it.
List<List<int>> solveExact(CaseDef c, {int limit = 2, SearchBudget? budget}) {
  if (limit < 1) {
    throw ArgumentError.value(limit, 'limit', 'must be at least 1');
  }
  if (c.people.length <= _plainUpTo || !_fitsWords(c)) {
    return solveExactPlain(c, limit: limit, budget: budget);
  }
  return solveExactTables(c, limit: limit, budget: budget);
}

/// The search with the shadow and the scene's tables, whatever the size of
/// [c] ([solveExact] chooses it from eight people up); for the tests that
/// hold it to [solveExactPlain]. [c] must fit the 32-bit sets: at most 30
/// people, areas, and rows and columns that must be filled.
List<List<int>> solveExactTables(
  CaseDef c, {
  int limit = 2,
  SearchBudget? budget,
}) {
  if (limit < 1) {
    throw ArgumentError.value(limit, 'limit', 'must be at least 1');
  }
  if (!_fitsWords(c)) {
    throw ArgumentError.value(c.id, 'c', 'too large for the 32-bit sets');
  }
  final found = <List<int>>[];
  final scene = _sceneOf(c);
  if (!c.liar) {
    _Search(c, scene, c.clues, limit, found, budget).run();
    return found;
  }
  // One liar: try each statement as the false one. A placement breaks
  // exactly one statement under exactly one of these hypotheses, so the
  // hypotheses never produce the same solution twice.
  for (final lie in c.statements) {
    final clues = List<Clue>.of(c.clues);
    clues[lie] = negate(clues[lie]);
    _Search(c, scene, clues, limit, found, budget).run();
    if (found.length >= limit || (budget?.spent ?? false)) break;
  }
  return found;
}

/// Up to this many people the plain search is quicker: building the
/// tables of a scene costs more than they save on a small grid. Measured on
/// 2026-12-03, one pack at a time: the Normal pack in 6.0 s with the plain
/// search up to seven people and 9.4 s without, Easy 2.8 s and 4.3 s;
/// from eight people the tables win (eight by eight, 1.9 s against 16.9 s
/// over the statements of the Hard and Expert cases). Both find the same
/// solutions in the same order, so which one runs changes no case.
const int _plainUpTo = 7;

/// Whether [c]'s people, areas and filled lines each fit one bit of a
/// 32-bit word, as the sets of the search below need (on the web too).
bool _fitsWords(CaseDef c) {
  var lines = 0;
  if (c.isFull) {
    for (final g in c.grids) {
      if (g.rows <= g.cols) lines += g.rows;
      if (g.cols <= g.rows) lines += g.cols;
    }
  }
  return c.people.length <= 30 && c.areas.length <= 30 && lines <= 30;
}

final Expando<_Scene> _scenes = Expando<_Scene>('exact solver tables');

_Scene _sceneOf(CaseDef c) {
  final have = _scenes[c.cells];
  if (have != null &&
      identical(have.c.openings, c.openings) &&
      identical(have.c.kinds, c.kinds) &&
      identical(have.c.grids, c.grids) &&
      identical(have.c.people, c.people) &&
      identical(have.c.barred, c.barred)) {
    return have;
  }
  return _scenes[c.cells] = _Scene(c);
}

/// What does not depend on the clue list: the squares, and the meaning of
/// each clue object seen so far, square by square.
class _Scene {
  _Scene(this.c)
    : n = c.people.length,
      cells = c.cells.length,
      w = (c.cells.length + 31) >> 5 {
    occupiable = _where(c.canOccupy);
    areaMask = List<List<int>>.generate(
      c.areas.length,
      (int a) => _where((int x) => c.cells[x].area == a),
    );
    free = List<List<int>?>.filled(cells, null);
    // Rows and columns that must hold someone: as in the logic solver.
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final d = c.grids[g];
        if (d.rows <= d.cols) {
          for (var r = 0; r < d.rows; r++) {
            lineMask.add(
              _where((int x) => c.cells[x].grid == g && c.cells[x].row == r),
            );
          }
        }
        if (d.cols <= d.rows) {
          for (var k = 0; k < d.cols; k++) {
            lineMask.add(
              _where((int x) => c.cells[x].grid == g && c.cells[x].col == k),
            );
          }
        }
      }
    }
  }

  final CaseDef c;
  final int n;
  final int cells;
  final int w;
  late final List<int> occupiable;
  late final List<List<int>> areaMask;
  final List<List<int>> lineMask = <List<int>>[];

  /// For square x, a bit per entry of [lineMask] that holds it.
  late final List<int> linesOf = <int>[
    for (var x = 0; x < cells; x++)
      () {
        var out = 0;
        for (var l = 0; l < lineMask.length; l++) {
          if (lineMask[l][x >> 5] & (1 << (x & 31)) != 0) out |= 1 << l;
        }
        return out;
      }(),
  ];

  /// For square x, the squares someone else may stand on when a person stands
  /// on x (placement rule only).
  late final List<List<int>?> free;

  /// The squares passing the test of a one-person piece, by clue and person.
  final Map<Object, Map<int, List<int>>> unary =
      Map<Object, Map<int, List<int>>>.identity();

  /// Rows of a two-person piece, by clue and (p, q, direction).
  final Map<Object, Map<int, List<List<int>?>>> binary =
      Map<Object, Map<int, List<List<int>?>>>.identity();

  static final Object noTouchKey = Object();

  /// The key of the masks of the rules that keep people out of areas
  /// (GEN-071), one per piece of a rule: a mask is kept per person, and the
  /// rule's index is the same for the case wherever it is asked. Since the
  /// vehicles (2026-12-05) a rule gives a person several pieces (out of its
  /// rooms, off each vehicle), told apart by their order, the same in every
  /// `Atoms` of the case; one key per rule let the second piece read the
  /// first one's mask, and the solver missed the vehicles.
  final Map<(int, int), Object> barredKeys = <(int, int), Object>{};

  List<int> _where(bool Function(int x) test) {
    final m = List<int>.filled(w, 0);
    for (var x = 0; x < cells; x++) {
      if (test(x)) m[x >> 5] |= 1 << (x & 31);
    }
    return m;
  }

  List<int> freeOf(int x) =>
      free[x] ??= _where((int y) => c.canOccupy(y) && !c.conflict(x, y));

  List<int> testMask(Object key, int person, CellTest test) =>
      (unary[key] ??= <int, List<int>>{})[person] ??= _where(
        (int x) => test.test(c, x),
      );

  /// The squares of the other person that go with [x], for the piece [b]
  /// of the clue object [key]. [forward]: x is b.p's square.
  List<int> relation(Object key, BinaryAtom b, bool forward, int x) {
    final rows =
        (binary[key] ??= <int, List<List<int>?>>{})[(b.p * n + b.q) * 2 +
            (forward ? 1 : 0)] ??= List<List<int>?>.filled(
          cells,
          null,
        );
    return rows[x] ??= forward
        ? _where((int y) => b.ok(x, y))
        : _where((int y) => b.ok(y, x));
  }
}

/// At most this many rounds of reasoning per node; it stops sooner when a
/// round changes nothing.
const int _passes = 8;

class _Search {
  _Search(this.c, this.s, this.clues, this.limit, this.found, this.budget)
    : n = c.people.length,
      cells = c.cells.length,
      w = (c.cells.length + 31) >> 5,
      atoms = Atoms(c, clues) {
    pos = List<int>.filled(n, -1);
    pieces = List<List<(BinaryAtom, bool)>>.generate(
      n * n,
      (_) => <(BinaryAtom, bool)>[],
    );
    for (final b in atoms.binary) {
      pieces[b.p * n + b.q].add((b, true));
      pieces[b.q * n + b.p].add((b, false));
    }
    sup = List<List<List<int>?>?>.filled(n * n, null);
    linked = <(int, int)>[
      for (var p = 0; p < n; p++)
        for (var q = 0; q < n; q++)
          if (p != q && pieces[p * n + q].isNotEmpty) (p, q),
    ];
    countMask = <List<int>>[
      for (final a in atoms.counts) s.testMask(clues[a.clue], -1, a.test),
    ];
    for (final g in atoms.generic) {
      final what = g.what;
      if (what is More) {
        more.add((what.more, what.fewer));
      } else if (what is Negated && what.inner is More) {
        final inner = what.inner as More;
        notMore.add((inner.more, inner.fewer));
      }
    }
  }

  final CaseDef c;
  final _Scene s;
  final List<Clue> clues;
  final int limit;
  final List<List<int>> found;
  final SearchBudget? budget;

  /// Stop: enough found, or the budget is spent.
  bool get _stop => found.length >= limit || (budget?.spent ?? false);
  final int n;
  final int cells;
  final int w;
  final Atoms atoms;
  late final List<int> pos;

  /// The pieces between p and q, each with whether p is its first person.
  late final List<List<(BinaryAtom, bool)>> pieces;

  /// At p * n + q, for square x: where q may stand when p stands on x.
  late final List<List<List<int>?>?> sup;
  late final List<(int, int)> linked;
  late final List<List<int>> countMask;
  final List<(int, int)> more = <(int, int)>[];
  final List<(int, int)> notMore = <(int, int)>[];

  Object _key(BinaryAtom b) => b.clue < 0 ? _Scene.noTouchKey : clues[b.clue];

  List<int> _support(int p, int q, int x) {
    final table = sup[p * n + q] ??= List<List<int>?>.filled(cells, null);
    final have = table[x];
    if (have != null) return have;
    final list = pieces[p * n + q];
    if (list.isEmpty) return table[x] = s.freeOf(x);
    final m = List<int>.of(s.freeOf(x));
    for (final (BinaryAtom b, bool forward) in list) {
      final r = s.relation(_key(b), b, forward, x);
      for (var i = 0; i < w; i++) {
        m[i] &= r[i];
      }
    }
    return table[x] = m;
  }

  void run() {
    // Squares each person could stand on, from the pieces about them alone.
    final live = List<int>.filled(n * w, 0);
    for (var p = 0; p < n; p++) {
      live.setRange(p * w, p * w + w, s.occupiable);
    }
    // How many pieces of each rule each person has had so far.
    final seen = <(int, int), int>{};
    for (final u in atoms.unary) {
      // A rule's piece (GEN-071) is keyed by its rule and its order among
      // that rule's pieces for the person, a clue's by the clue.
      final Object key;
      if (u.clue < 0) {
        final k = seen.update(
          (u.clue, u.person),
          (int v) => v + 1,
          ifAbsent: () => 0,
        );
        key = s.barredKeys.putIfAbsent((u.clue, k), Object.new);
      } else {
        key = clues[u.clue];
      }
      final m = s.testMask(key, u.person, u.test);
      final base = u.person * w;
      for (var i = 0; i < w; i++) {
        live[base + i] &= m[i];
      }
    }
    final size = List<int>.filled(n, 0);
    for (var p = 0; p < n; p++) {
      size[p] = _count(live, p);
      if (size[p] == 0) return;
    }
    final dom = List<int>.of(live);
    final done = _reason(dom, 0, (1 << n) - 1);
    if (done < 0) return;
    _place(0, live, size, dom, done);
  }

  int _count(List<int> d, int p) {
    var total = 0;
    final base = p * w;
    for (var i = 0; i < w; i++) {
      var v = d[base + i];
      v = v - ((v >> 1) & 0x55555555);
      v = (v & 0x33333333) + ((v >> 2) & 0x33333333);
      v = (v + (v >> 4)) & 0x0F0F0F0F;
      total += ((v * 0x01010101) & 0xFFFFFFFF) >> 24;
    }
    return total;
  }

  /// Everyone is placed: every counting piece and whole clue must hold.
  bool _complete() {
    for (final a in atoms.counts) {
      var yes = 0;
      for (final p in a.people) {
        if (a.test.test(c, pos[p])) yes++;
      }
      if (yes != a.n) return false;
    }
    for (final a in atoms.others) {
      final area = c.cells[pos[a.subject]].area;
      var yes = 0;
      for (final p in a.people) {
        if (c.cells[pos[p]].area == area) yes++;
      }
      if (yes != a.n) return false;
    }
    for (final g in atoms.generic) {
      if (!g.what.holds(c, pos)) return false;
    }
    return true;
  }

  void _place(
    int placed,
    List<int> live,
    List<int> size,
    List<int> dom,
    int done,
  ) {
    if (_stop) return;
    if (placed == n) {
      if (_complete()) found.add(List<int>.of(pos));
      return;
    }
    // The person with the fewest squares left goes next.
    var p = -1;
    for (var q = 0; q < n; q++) {
      if (pos[q] < 0 && (p < 0 || size[q] < size[p])) p = q;
    }
    final base = p * w;
    for (var i = 0; i < w; i++) {
      // In the shadow as well, or no solution below has p there.
      var v = live[base + i] & dom[base + i];
      while (v != 0) {
        final bit = v & -v;
        v ^= bit;
        final x = (i << 5) + bit.bitLength - 1;
        final b = budget;
        if (b != null && ++b.used > b.limit) return;
        pos[p] = x;
        final next = List<int>.filled(n * w, 0);
        final nextSize = List<int>.filled(n, 0);
        final nd = List<int>.filled(n * w, 0);
        var dead = false;
        var dirty = 1 << p;
        for (var q = 0; q < n && !dead; q++) {
          final at = q * w;
          if (q == p) {
            nd[at + i] = bit;
            continue;
          }
          if (pos[q] >= 0) {
            for (var j = 0; j < w; j++) {
              nd[at + j] = dom[at + j];
            }
            continue;
          }
          final m = _support(p, q, x);
          var any = 0;
          var shadow = 0;
          for (var j = 0; j < w; j++) {
            final k = live[at + j] & m[j];
            next[at + j] = k;
            any |= k;
            final have = dom[at + j];
            final e = have & m[j];
            if (e != have) dirty |= 1 << q;
            nd[at + j] = e;
            shadow |= e;
          }
          dead = any == 0 || shadow == 0;
          nextSize[q] = _count(next, q);
        }
        if (!dead) {
          final nextDone = _reason(nd, done | 1 << p, dirty);
          if (nextDone >= 0) _place(placed + 1, next, nextSize, nd, nextDone);
        }
        pos[p] = -1;
        if (_stop) return;
      }
    }
  }

  late final List<int> met = List<int>.filled(n, 0);

  /// A bit per area [p] can still be in.
  int _areas(List<int> d, int p) {
    var out = 0;
    for (var k = 0; k < s.areaMask.length; k++) {
      if (_meets(d, p, s.areaMask[k])) out |= 1 << k;
    }
    return out;
  }

  /// A bit per person whose shadow changed since the two-person pieces
  /// were last checked against it.
  int _dirty = 0;

  /// -2 when [p] has no square, -1 when several, otherwise the square.
  int _single(List<int> d, int p) {
    var at = -2;
    final base = p * w;
    for (var i = 0; i < w; i++) {
      final v = d[base + i];
      if (v == 0) continue;
      if (at != -2 || v & (v - 1) != 0) return -1;
      at = (i << 5) + v.bitLength - 1;
    }
    return at;
  }

  /// Keeps of [p] only the squares in [m] (or out of it, with [not]).
  /// 0 nothing changed, 1 changed, -1 nothing left.
  int _keep(List<int> d, int p, List<int> m, {bool not = false}) {
    final base = p * w;
    var changed = 0;
    var any = 0;
    for (var i = 0; i < w; i++) {
      final v = d[base + i];
      final k = not ? v & ~m[i] : v & m[i];
      if (k != v) {
        d[base + i] = k;
        changed = 1;
      }
      any |= k;
    }
    if (changed != 0) _dirty |= 1 << p;
    return any == 0 ? -1 : changed;
  }

  bool _meets(List<int> d, int p, List<int> m) {
    final base = p * w;
    for (var i = 0; i < w; i++) {
      if (d[base + i] & m[i] != 0) return true;
    }
    return false;
  }

  bool _within(List<int> d, int p, List<int> m) {
    final base = p * w;
    for (var i = 0; i < w; i++) {
      if (d[base + i] & ~m[i] != 0) return false;
    }
    return true;
  }

  /// Exactly [target] of [people] stand in [m].
  /// 0 nothing changed, 1 changed, -1 impossible.
  int _exactly(List<int> d, List<int> people, List<int> m, int target) {
    var sure = 0;
    var possible = 0;
    for (final p in people) {
      if (_within(d, p, m)) sure++;
      if (_meets(d, p, m)) possible++;
    }
    if (sure > target || possible < target) return -1;
    var changed = 0;
    if (sure == target && possible > sure) {
      for (final p in people) {
        if (_within(d, p, m)) continue;
        final r = _keep(d, p, m, not: true);
        if (r < 0) return -1;
        changed |= r;
      }
    } else if (possible == target && sure < possible) {
      for (final p in people) {
        if (!_meets(d, p, m)) continue;
        final r = _keep(d, p, m);
        if (r < 0) return -1;
        changed |= r;
      }
    }
    return changed;
  }

  /// Shrinks the shadow [d] in place. [done] has a bit per person whose
  /// single square has been taken away from everyone else. Returns the new
  /// done set, or -1 when some person has no square left.
  int _reason(List<int> d, int done, int dirty) {
    _dirty = dirty;
    for (var pass = 0; pass < _passes; pass++) {
      var changed = false;

      // Singles.
      var again = true;
      while (again) {
        again = false;
        for (var p = 0; p < n; p++) {
          if (done >> p & 1 == 1) continue;
          final x = _single(d, p);
          if (x == -2) return -1;
          if (x < 0) continue;
          done |= 1 << p;
          for (var q = 0; q < n; q++) {
            if (q == p) continue;
            final r = _keep(d, q, _support(p, q, x));
            if (r < 0) return -1;
            if (r > 0) {
              changed = true;
              again = true;
            }
          }
        }
      }

      // A row or column that must be filled and that no settled person
      // stands in.
      if (s.lineMask.isNotEmpty) {
        var open = (1 << s.lineMask.length) - 1;
        for (var p = 0; p < n; p++) {
          if (done >> p & 1 == 1) open &= ~s.linesOf[_single(d, p)];
        }
        for (var l = 0; open != 0; l++, open >>= 1) {
          if (open & 1 == 0) continue;
          final m = s.lineMask[l];
          var holder = -1;
          var holders = 0;
          for (var p = 0; p < n && holders < 2; p++) {
            if (done >> p & 1 == 0 && _meets(d, p, m)) {
              holder = p;
              holders++;
            }
          }
          if (holders == 0) return -1;
          if (holders == 1 && _keep(d, holder, m) > 0) changed = true;
        }
      }

      {
        for (var i = 0; i < atoms.counts.length; i++) {
          final a = atoms.counts[i];
          final r = _exactly(d, a.people, countMask[i], a.n);
          if (r < 0) return -1;
          if (r > 0) changed = true;
        }
        if (atoms.others.isNotEmpty || more.isNotEmpty || notMore.isNotEmpty) {
          // met[p]: a bit per area p can still be in.
          final areas = s.areaMask.length;
          for (var p = 0; p < n; p++) {
            met[p] = _areas(d, p);
          }
          for (final a in atoms.others) {
            final mine = met[a.subject];
            final one = mine & (mine - 1) == 0;
            for (var k = 0; k < areas; k++) {
              final bit = 1 << k;
              if (mine & bit == 0) continue;
              var sure = 0;
              var possible = 0;
              for (final p in a.people) {
                final have = met[p];
                if (have == bit) sure++;
                if (have & bit != 0) possible++;
              }
              final m = s.areaMask[k];
              if (!one) {
                if (sure > a.n || possible < a.n) {
                  if (_keep(d, a.subject, m, not: true) < 0) return -1;
                  met[a.subject] &= ~bit;
                  changed = true;
                }
                continue;
              }
              if (sure > a.n || possible < a.n) return -1;
              if (sure == a.n && possible > sure) {
                for (final p in a.people) {
                  if (met[p] == bit || met[p] & bit == 0) continue;
                  if (_keep(d, p, m, not: true) < 0) return -1;
                  met[p] &= ~bit;
                  changed = true;
                }
              } else if (possible == a.n && sure < possible) {
                for (final p in a.people) {
                  if (met[p] == bit || met[p] & bit == 0) continue;
                  if (_keep(d, p, m) < 0) return -1;
                  met[p] = bit;
                  changed = true;
                }
              }
            }
          }
          for (final (int a, int b) in more) {
            // The most that "people in a minus people in b" can still be.
            final inA = 1 << a;
            final inB = 1 << b;
            var best = 0;
            for (var p = 0; p < n; p++) {
              if (met[p] & inA != 0) {
                best++;
              } else if (met[p] == inB) {
                best--;
              }
            }
            if (best <= 0) return -1;
            if (best == 1) {
              // Everyone has to do their best.
              for (var p = 0; p < n; p++) {
                if (met[p] & inA != 0) {
                  if (met[p] == inA) continue;
                  if (_keep(d, p, s.areaMask[a]) < 0) return -1;
                  met[p] = inA;
                  changed = true;
                } else if (met[p] != inB && met[p] & inB != 0) {
                  if (_keep(d, p, s.areaMask[b], not: true) < 0) return -1;
                  met[p] &= ~inB;
                  changed = true;
                }
              }
            }
          }
          for (final (int a, int b) in notMore) {
            // The least that "people in a minus people in b" can still be.
            var least = 0;
            for (var p = 0; p < n; p++) {
              if (met[p] & (1 << b) != 0) {
                least--;
              } else if (met[p] == 1 << a) {
                least++;
              }
            }
            if (least > 0) return -1;
          }
        }
      }

      // Two-person pieces, both ways: a square stays only while the other
      // person has a square that goes with it.
      {
        final work = _dirty;
        _dirty = 0;
        for (final (int p, int q) in linked) {
          if (work >> q & 1 == 0) continue;
          if (done >> p & 1 == 1 || done >> q & 1 == 1) continue;
          final base = p * w;
          final other = q * w;
          var any = 0;
          for (var i = 0; i < w; i++) {
            var v = d[base + i];
            while (v != 0) {
              final bit = v & -v;
              v ^= bit;
              final x = (i << 5) + bit.bitLength - 1;
              final m = _support(p, q, x);
              var ok = false;
              for (var j = 0; j < w; j++) {
                if (m[j] & d[other + j] != 0) {
                  ok = true;
                  break;
                }
              }
              if (!ok) {
                d[base + i] &= ~bit;
                _dirty |= 1 << p;
                changed = true;
              }
            }
            any |= d[base + i];
          }
          if (any == 0) return -1;
        }
      }

      if (!changed) break;
    }
    return done;
  }
}

/// The plain search the solver above replaced on 2026-12-03, kept for two
/// jobs: a case too large for the sets of 32 bits ([_fitsWords]: more than
/// 30 people, areas, or rows and columns that must be filled, which no
/// generated case has but a hand-written one may) is searched this way, and
/// the tests hold the two to the same solutions in the same order
/// (GEN-067). People are placed the one with the fewest squares left
/// first, squares lowest first, every two-person piece and the row and
/// column rule taken from the others after each placement.
List<List<int>> solveExactPlain(
  CaseDef c, {
  int limit = 2,
  SearchBudget? budget,
}) {
  if (limit < 1) {
    throw ArgumentError.value(limit, 'limit', 'must be at least 1');
  }
  final found = <List<int>>[];
  if (!c.liar) {
    _plainSearch(c, c.clues, limit, found, budget);
    return found;
  }
  // One liar: try each statement as the false one. A placement breaks
  // exactly one statement under exactly one of these hypotheses, so the
  // hypotheses never produce the same solution twice.
  for (final lie in c.statements) {
    final clues = List<Clue>.of(c.clues);
    clues[lie] = negate(clues[lie]);
    _plainSearch(c, clues, limit, found, budget);
    if (found.length >= limit || (budget?.spent ?? false)) break;
  }
  return found;
}

void _plainSearch(
  CaseDef c,
  List<Clue> clues,
  int limit,
  List<List<int>> found,
  SearchBudget? budget,
) {
  final n = c.people.length;
  final atoms = Atoms(c, clues);

  // Squares each person could stand on, from the pieces about them alone.
  final start = List<List<int>>.generate(n, (int p) {
    final tests = <CellTest>[
      for (final u in atoms.unary)
        if (u.person == p) u.test,
    ];
    return <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.canOccupy(x) && tests.every((CellTest t) => t.test(c, x))) x,
    ];
  });

  // The pieces linking each pair of people, seen from either side.
  final links = List<List<List<Between>>>.generate(
    n,
    (_) => List<List<Between>>.generate(n, (_) => <Between>[]),
  );
  for (final b in atoms.binary) {
    links[b.p][b.q].add(b.ok);
    links[b.q][b.p].add((int y, int x) => b.ok(x, y));
  }

  final pos = List<int>.filled(n, -1);

  /// False as soon as a counting piece can no longer come out right;
  /// with everyone placed, true only when every piece holds.
  bool countsPossible(bool complete) {
    for (final a in atoms.counts) {
      var yes = 0;
      for (final p in a.people) {
        if (pos[p] >= 0 && a.test.test(c, pos[p])) yes++;
      }
      if (yes > a.n || (complete && yes != a.n)) return false;
    }
    for (final a in atoms.others) {
      if (pos[a.subject] < 0) continue;
      final area = c.cells[pos[a.subject]].area;
      var yes = 0;
      for (final p in a.people) {
        if (pos[p] >= 0 && c.cells[pos[p]].area == area) yes++;
      }
      if (yes > a.n || (complete && yes != a.n)) return false;
    }
    if (complete) {
      for (final g in atoms.generic) {
        if (!g.what.holds(c, pos)) return false;
      }
    }
    return true;
  }

  void place(int placed, List<List<int>> live) {
    if (found.length >= limit || (budget?.spent ?? false)) return;
    if (placed == n) {
      if (countsPossible(true)) found.add(List<int>.of(pos));
      return;
    }
    // The person with the fewest squares left goes next.
    var p = -1;
    for (var q = 0; q < n; q++) {
      if (pos[q] < 0 && (p < 0 || live[q].length < live[p].length)) p = q;
    }
    for (final x in live[p]) {
      if (budget != null && ++budget.used > budget.limit) return;
      pos[p] = x;
      if (countsPossible(false)) {
        final next = List<List<int>>.of(live);
        var dead = false;
        for (var q = 0; q < n && !dead; q++) {
          if (pos[q] >= 0) continue;
          final rules = links[p][q];
          next[q] = <int>[
            for (final y in live[q])
              if (!c.conflict(x, y) && rules.every((Between ok) => ok(x, y))) y,
          ];
          dead = next[q].isEmpty;
        }
        if (!dead) place(placed + 1, next);
      }
      pos[p] = -1;
      if (found.length >= limit || (budget?.spent ?? false)) return;
    }
  }

  if (start.every((List<int> s) => s.isNotEmpty)) place(0, start);
}
