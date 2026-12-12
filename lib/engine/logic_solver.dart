/// The logic solver: solves a case the way a person does, one named
/// technique at a time, and records every step. It grades difficulty (the
/// hardest technique a case needs) and supplies the explained hints.
///
/// The techniques are listed in docs/Techniques.md, easiest first. The
/// solver always uses the easiest technique that makes progress, so the
/// recorded path is the gentlest one it knows.
library;

import 'atoms.dart';
import 'clue.dart';
import 'model.dart';

enum Technique {
  /// A clue about one person removes the squares it rules out.
  clue(1),

  /// A person has one square left: place them, block their row and column.
  single(1),

  /// A row or column that must hold someone has one person who can be there.
  lastInLine(2),

  /// A row or column that must hold someone has one free square left:
  /// someone stands there, even before it is known who, so nobody else is
  /// in that square's row or column (owner, 2026-12-02).
  oneFreeSquare(2),

  /// Every square left for a person lines up with a square: nobody else
  /// can be on it.
  intersection(3),

  /// A clue linking two people: a square is out when the other person has
  /// no square that goes with it.
  pair(3),

  /// Two or three people share as many rows (or columns): nobody else can
  /// be in those lines.
  subset(4),

  /// Counting people in an area or on an object, including the rule that
  /// the silent piece's area holds exactly two.
  counting(5),

  /// Suppose a person is on a square and follow it to a contradiction.
  whatIf(8),

  /// One statement is false: test each statement as the lie.
  liarSplit(10);

  const Technique(this.weight);
  final int weight;
}

class LogicStep {
  LogicStep(
    this.technique, {
    this.person,
    this.clue,
    this.placed,
    this.line,
    this.square,
    this.removed = const <(int, int)>[],
    this.group = const <int>[],
    this.lines = const <(int, bool, int)>[],
    this.deadEnd,
  }) {
    // What the sentence of a step and the walk of a hint read: a
    // placement names who and where, a line names its line.
    if (technique == Technique.single && (person == null || placed == null)) {
      throw ArgumentError('a placement step names its person and square');
    }
    if (technique == Technique.lastInLine && line == null) {
      throw ArgumentError('a step about a line names the line');
    }
    if (technique == Technique.oneFreeSquare &&
        (line == null || square == null)) {
      throw ArgumentError('a step about a free square names line and square');
    }
  }
  final Technique technique;

  /// The person the step is about, when there is one.
  final int? person;

  /// Index into [CaseDef.clues]; [silentRule] or [noTouchRule] for the
  /// two rules that are not clues.
  final int? clue;

  /// The square the person is placed on, for [Technique.single].
  final int? placed;

  /// (grid, isRow, index) of the row or column the step is about, for
  /// [Technique.lastInLine] and [Technique.oneFreeSquare]; for [Technique.intersection], the one line
  /// every square left for [person] is in, when there is one (null when
  /// they only cross: then the step is about the squares it rules out).
  final (int, bool, int)? line;

  /// For [Technique.oneFreeSquare]: the one free square of [line], which
  /// somebody stands on (nobody is placed by the step: it is not known
  /// who).
  final int? square;

  /// (person, square) pairs ruled out by this step.
  final List<(int, int)> removed;

  /// For [Technique.subset]: the people who share the lines, [person]
  /// first (2026-12-01: the hint shows them all, APP-GAM-006).
  final List<int> group;

  /// For [Technique.subset]: the rows and columns the group fills, which
  /// nobody else can be in. For [Technique.oneFreeSquare]: the one line
  /// across [line] through [square], which the step empties for everybody
  /// not on [square].
  final List<(int, bool, int)> lines;

  /// For [Technique.whatIf] as a hint tells it: what goes wrong with
  /// [person] on the square ruled out (2026-12-02, GEN-052). The solver
  /// leaves it null.
  final DeadEnd? deadEnd;

  /// The squares this step rules out for anybody, each once, in order.
  List<int> get squaresOut =>
      (<int>{for (final (int _, int x) in removed) x}.toList()..sort());
}

class LogicResult {
  LogicResult({
    required this.solved,
    required this.contradiction,
    required this.steps,
    required this.pos,
    this.lie,
  });

  /// Everyone is placed and the placement obeys every rule and clue.
  final bool solved;

  /// The clues and placements cannot all be true.
  final bool contradiction;
  final List<LogicStep> steps;

  /// Person to square where decided, otherwise -1.
  final List<int> pos;

  /// In a solved liar case, the index of the false statement. The steps
  /// after the liar split used its opposite: a step whose [LogicStep.clue]
  /// is this index is about the statement being false.
  final int? lie;

  int get score =>
      steps.fold(0, (int sum, LogicStep s) => sum + s.technique.weight);

  Technique get hardest => steps.fold(
    Technique.clue,
    (Technique t, LogicStep s) => s.technique.index > t.index ? s.technique : t,
  );
}

/// Solves [c] by technique. [fixed] holds squares already decided (the
/// player's placements, for a hint). [max] caps the techniques allowed.
LogicResult solveLogic(
  CaseDef c, {
  Technique max = Technique.liarSplit,
  Map<int, int> fixed = const <int, int>{},
}) {
  // A placement the caller hands in is checked here, once: the solver
  // trusts every square it holds.
  fixed.forEach((int p, int x) {
    if (p < 0 || p >= c.people.length) {
      throw ArgumentError.value(p, 'fixed', 'no such person in ${c.id}');
    }
    if (x < 0 || x >= c.cells.length || !c.canOccupy(x)) {
      throw ArgumentError.value(
        x,
        'fixed[$p]',
        'not a square of ${c.id} a person can stand on',
      );
    }
  });
  if (!c.liar) {
    return _Solver(c, c.clues, max, fixed).run();
  }
  final open = List<int>.filled(c.people.length, -1);
  if (max.index < Technique.liarSplit.index) {
    return LogicResult(
      solved: false,
      contradiction: false,
      steps: <LogicStep>[],
      pos: open,
    );
  }
  // One liar: assume each statement in turn is the lie. The case is solved
  // by logic when every assumption but one runs into a contradiction and
  // that one solves.
  LogicResult? winner;
  int? winnerLie;
  final steps = <LogicStep>[];
  for (final lie in liarCandidates(c, fixed)) {
    final clues = List<Clue>.of(c.clues);
    clues[lie] = negate(clues[lie]);
    final r = _Solver(c, clues, Technique.whatIf, fixed).run();
    steps.add(
      LogicStep(Technique.liarSplit, person: c.clues[lie].subject, clue: lie),
    );
    if (r.contradiction) continue;
    if (!r.solved || winner != null) {
      return LogicResult(
        solved: false,
        contradiction: false,
        steps: steps,
        pos: open,
      );
    }
    winner = r;
    winnerLie = lie;
  }
  if (winner == null) {
    return LogicResult(
      solved: false,
      contradiction: true,
      steps: steps,
      pos: open,
    );
  }
  return LogicResult(
    solved: true,
    contradiction: false,
    steps: <LogicStep>[...steps, ...winner.steps],
    pos: winner.pos,
    lie: winnerLie,
  );
}

/// The statements of the liar case [c] that may be its lie, with the
/// people of [fixed] where they stand (owner, 2026-12-11, night, batch 1,
/// TODO 133: "the liar split uses the people placed"). A statement their
/// squares break is the lie: when there is one, it is the only one tried.
/// A statement their squares make true is not the lie: it is not tried.
/// With nobody placed, every statement, so the packs, solved from the
/// empty board (GEN-014), are what they were. Before, the split tried
/// every statement from every board, and from some boards an assumption
/// neither solved nor ran into a contradiction: the hint then had no
/// steps to tell ("Only this square is left for **Vixen**.").
List<int> liarCandidates(CaseDef c, Map<int, int> fixed) {
  final all = c.statements;
  if (fixed.isEmpty) return all;
  final broken = <int>[
    for (final i in all)
      if (brokenBy(c, c.clues[i], fixed)) i,
  ];
  if (broken.isNotEmpty) return broken;
  return <int>[
    for (final i in all)
      if (!brokenBy(c, negate(c.clues[i]), fixed)) i,
  ];
}

/// True when [clue] cannot hold with the people of [fixed] where they
/// stand: a piece of it about them alone fails (a square of one of them,
/// a pair of them, or a count over people all of them placed).
bool brokenBy(CaseDef c, Clue clue, Map<int, int> fixed) {
  final a = Atoms(c, <Clue>[clue], rules: false);
  for (final x in a.unary) {
    final at = fixed[x.person];
    if (at != null && !x.test.test(c, at)) return true;
  }
  for (final x in a.binary) {
    final at = fixed[x.p];
    final other = fixed[x.q];
    if (at != null && other != null && !x.ok(at, other)) return true;
  }
  for (final x in a.counts) {
    if (!x.people.every(fixed.containsKey)) continue;
    final n = x.people.where((int q) => x.test.test(c, fixed[q]!)).length;
    if (n != x.n) return true;
  }
  return false;
}

/// The liar case [c], whose false statement is [lie], solved again for a
/// hint with the false statement held back (owner, 2026-12-09, R10 b: the
/// liar is named at the last step): first every step the other statements
/// and the rules give, then, from where those stop, the steps that rest on
/// [lie] being false. Null when that does not solve it (then the hint keeps
/// [solveLogic]'s order).
LogicResult? solveLieLast(
  CaseDef c,
  int lie, {
  Map<int, int> fixed = const <int, int>{},
}) {
  final clues = List<Clue>.of(c.clues);
  clues[lie] = negate(clues[lie]);
  final s = _Solver(c, clues, Technique.whatIf, fixed);
  final a = s.atoms;
  final unary = <UnaryAtom>[
    for (final x in a.unary)
      if (x.clue == lie) x,
  ];
  final binary = <BinaryAtom>[
    for (final x in a.binary)
      if (x.clue == lie) x,
  ];
  final counts = <CountAtom>[
    for (final x in a.counts)
      if (x.clue == lie) x,
  ];
  final others = <OthersAtom>[
    for (final x in a.others)
      if (x.clue == lie) x,
  ];
  final generic = <GenericAtom>[
    for (final x in a.generic)
      if (x.clue == lie) x,
  ];
  a.unary.removeWhere((UnaryAtom x) => x.clue == lie);
  a.binary.removeWhere((BinaryAtom x) => x.clue == lie);
  a.counts.removeWhere((CountAtom x) => x.clue == lie);
  a.others.removeWhere((OthersAtom x) => x.clue == lie);
  a.generic.removeWhere((GenericAtom x) => x.clue == lie);
  try {
    s._propagate(Technique.whatIf);
    a.unary.addAll(unary);
    a.binary.addAll(binary);
    a.counts.addAll(counts);
    a.others.addAll(others);
    a.generic.addAll(generic);
    s._propagate(Technique.whatIf);
  } on _Stop {
    return null;
  }
  final pos = <int>[
    for (final x in s.cand)
      if (x.length == 1) x.first else -1,
  ];
  if (pos.contains(-1) || !s._obeys(pos)) return null;
  return LogicResult(
    solved: true,
    contradiction: false,
    steps: s.steps,
    pos: pos,
    lie: lie,
  );
}

/// What a contradiction is (2026-12-02, GEN-052: a dead end in a hint
/// names it).
enum DeadEndKind {
  /// [DeadEnd.person] has no square left.
  noSquare,

  /// [DeadEnd.line] must hold someone and nobody can be there.
  noOne,

  /// [DeadEnd.group] can only be in fewer rows or columns than they are.
  tooFew,

  /// Statement or rule [DeadEnd.clue] counts more or fewer than it says.
  count,
}

/// A contradiction the solver ran into.
class DeadEnd {
  const DeadEnd(
    this.kind, {
    this.person,
    this.line,
    this.group = const <int>[],
    this.clue,
    this.chain = const <int>[],
  });
  final DeadEndKind kind;
  final int? person;
  final (int, bool, int)? line;
  final List<int> group;
  final int? clue;

  /// For [DeadEndKind.noSquare] as [deadEnd] reports it: the squares
  /// [person] had that the supposition took away, in the order the solver
  /// took them (the squares of the last step, which emptied them, by
  /// number). The hint draws them (owner, 2026-12-11, batch 9, "the dead
  /// end's chain"; GEN-052). Empty otherwise.
  final List<int> chain;
}

class _Stop implements Exception {
  _Stop(this.why);
  final DeadEnd why;
}

/// Puts [person] on [square], with everybody else's squares as in [cand],
/// and follows every technique up to counting (as a dead end of the
/// solver does). The contradiction it runs into, or null when there is
/// none. Pure: [cand] is not changed. (2026-12-02, GEN-052: a hint walk
/// asks this of what it has shown, to tell a dead end only from that.)
DeadEnd? deadEnd(
  CaseDef c,
  List<Clue> clues,
  List<Set<int>> cand,
  int person,
  int square,
) {
  if (!cand[person].contains(square)) {
    return DeadEnd(DeadEndKind.noSquare, person: person);
  }
  final s = _Solver.from(c, clues, Technique.counting, cand);
  s.cand[person] = <int>{square};
  try {
    s._propagate(Technique.counting);
  } on _Stop catch (e) {
    final why = e.why;
    final q = why.person;
    if (why.kind != DeadEndKind.noSquare || q == null || q == person) {
      return why;
    }
    // The squares [q] lost, in the order of the steps, then those of the
    // step that left none (it was not recorded: it threw).
    final chain = <int>[
      for (final step in s.steps)
        for (final (int r, int x) in step.removed)
          if (r == q && cand[q].contains(x)) x,
    ];
    chain.addAll(
      (cand[q].toList()..sort()).where((int x) => !chain.contains(x)),
    );
    return DeadEnd(DeadEndKind.noSquare, person: q, chain: chain);
  }
  return null;
}

/// The squares [person] can still be on as the board reads at first sight
/// (owner, 2026-12-11, batch 9: a long press on a person's card): every
/// square that can hold someone, less the rows and columns of the people
/// in [fixed] (and the squares next to them in a no-touch case), less the
/// squares the person's own statements and the case's rules about them
/// rule out, each tested square by square. The solver's own pieces
/// ([Atoms]) and its first technique (a statement about one person, the
/// rows and columns of somebody placed), with nothing followed further: a
/// reading of the board, not a step of the answer. In a liar case the
/// person's statements are left out (any of them may be the false one);
/// the case's rules still hold. [person] is never taken as placed.
Set<int> openSquares(CaseDef c, Map<int, int> fixed, int person) {
  RangeError.checkValidIndex(person, c.people, 'person');
  final out = <int>{
    for (var x = 0; x < c.cells.length; x++)
      if (c.canOccupy(x) &&
          !fixed.entries.any(
            (MapEntry<int, int> e) => e.key != person && c.clash(e.value, x),
          ))
        x,
  };
  for (final u in Atoms(c, c.clues).unary) {
    if (u.person != person) continue;
    if (c.liar && u.clue >= 0) continue;
    out.removeWhere((int x) => !u.test.test(c, x));
  }
  return out;
}

class _Solver {
  _Solver(this.c, this.clues, this.max, Map<int, int> fixed)
    : n = c.people.length,
      atoms = Atoms(c, clues) {
    cand = List<Set<int>>.generate(
      n,
      (int p) => fixed.containsKey(p)
          ? <int>{fixed[p]!}
          : <int>{
              for (var x = 0; x < c.cells.length; x++)
                if (c.canOccupy(x)) x,
            },
    );
    done = List<bool>.filled(n, false);
    silentGiven = fixed.containsKey(c.silent);
    fromPlacements = fixed.isNotEmpty;
    _findFullLines();
  }

  /// A solver from squares already narrowed. Nobody waits: the order of
  /// placements is how a hint reads, not what follows.
  _Solver.from(this.c, this.clues, this.max, List<Set<int>> from)
    : n = c.people.length,
      atoms = Atoms(c, clues) {
    cand = <Set<int>>[for (final s in from) Set<int>.of(s)];
    done = List<bool>.filled(n, false);
    silentGiven = true;
    fromPlacements = true;
    _findFullLines();
  }

  final CaseDef c;
  final List<Clue> clues;
  final Technique max;
  final int n;
  final Atoms atoms;
  late List<Set<int>> cand;
  late List<bool> done;

  /// The player has already put the silent piece down.
  late final bool silentGiven;

  /// The run starts from the player's placements, not from the empty
  /// board: a waiting silent piece with one square left may then rule out its
  /// row and column when nothing else moves ([_silentKnown]; TODO 191).
  late final bool fromPlacements;

  /// The silent piece is placed last (GEN-031): never before every suspect is,
  /// unless the player has already done it.
  bool _silentWaits(int p) {
    if (p != c.silent || silentGiven) return false;
    for (var q = 0; q < n; q++) {
      if (q != p && !done[q]) return true;
    }
    return false;
  }

  /// (grid, isRow, index) of every line that must hold a person.
  final List<(int, bool, int)> fullLines = <(int, bool, int)>[];
  final List<LogicStep> steps = <LogicStep>[];

  /// When the people exactly fill the grids, every row of a grid with as
  /// many people as rows holds someone (and likewise columns).
  void _findFullLines() {
    if (!c.isFull) return;
    for (var g = 0; g < c.grids.length; g++) {
      final d = c.grids[g];
      if (d.rows <= d.cols) {
        for (var r = 0; r < d.rows; r++) {
          fullLines.add((g, true, r));
        }
      }
      if (d.cols <= d.rows) {
        for (var k = 0; k < d.cols; k++) {
          fullLines.add((g, false, k));
        }
      }
    }
  }

  LogicResult run() {
    var contradiction = false;
    try {
      _propagate(max);
    } on _Stop {
      contradiction = true;
    }
    final pos = <int>[
      for (final s in cand)
        if (s.length == 1) s.first else -1,
    ];
    var solved = !contradiction && !pos.contains(-1);
    // A capped run may not have used every clue; the answer still has to
    // obey all of them before it is called solved.
    if (solved && !_obeys(pos)) solved = false;
    return LogicResult(
      solved: solved,
      contradiction: contradiction,
      steps: steps,
      pos: pos,
    );
  }

  bool _obeys(List<int> pos) {
    for (var p = 0; p < n; p++) {
      for (var q = 0; q < p; q++) {
        if (c.clash(pos[p], pos[q])) return false;
      }
    }
    return c.answerIn(pos) >= 0 &&
        clues.every((Clue clue) => clue.holds(c, pos));
  }

  void _propagate(Technique limit) {
    bool allowed(Technique t) => limit.index >= t.index;
    final order = <bool Function()>[
      _single,
      _clues,
      if (allowed(Technique.lastInLine)) _lastInLine,
      if (allowed(Technique.oneFreeSquare)) _oneFreeSquare,
      if (allowed(Technique.intersection)) _intersection,
      if (allowed(Technique.pair)) _pairs,
      if (allowed(Technique.subset)) _subsets,
      if (allowed(Technique.counting)) _counting,
      if (allowed(Technique.counting)) _generic,
      if (fromPlacements && allowed(Technique.intersection)) _silentKnown,
      if (allowed(Technique.whatIf)) _whatIf,
    ];
    var progress = true;
    while (progress) {
      progress = false;
      for (final technique in order) {
        if (technique()) {
          progress = true;
          break;
        }
      }
    }
  }

  /// Removes the squares of [p] failing [keep]; throws when none are left.
  List<(int, int)> _filter(int p, bool Function(int x) keep) {
    final out = <(int, int)>[];
    for (final x in cand[p].toList(growable: false)) {
      if (!keep(x)) {
        cand[p].remove(x);
        out.add((p, x));
      }
    }
    if (cand[p].isEmpty) {
      throw _Stop(DeadEnd(DeadEndKind.noSquare, person: p));
    }
    return out;
  }

  bool _add(
    Technique t,
    List<(int, int)> removed, {
    int? person,
    int? clue,
    int? placed,
    (int, bool, int)? line,
    int? square,
    List<int> group = const <int>[],
    List<(int, bool, int)> lines = const <(int, bool, int)>[],
  }) {
    if (removed.isEmpty && placed == null) return false;
    steps.add(
      LogicStep(
        t,
        person: person,
        clue: clue,
        placed: placed,
        line: line,
        square: square,
        removed: removed,
        group: group,
        lines: lines,
      ),
    );
    return true;
  }

  bool _clues() {
    for (final u in atoms.unary) {
      final out = _filter(u.person, (int x) => u.test.test(c, x));
      if (_add(Technique.clue, out, person: u.person, clue: u.clue)) {
        return true;
      }
    }
    return false;
  }

  bool _single() {
    for (var p = 0; p < n; p++) {
      if (done[p] || cand[p].length != 1 || _silentWaits(p)) continue;
      done[p] = true;
      final x = cand[p].first;
      final out = <(int, int)>[];
      for (var q = 0; q < n; q++) {
        if (q != p) out.addAll(_filter(q, (int y) => !c.conflict(x, y)));
      }
      return _add(Technique.single, out, person: p, placed: x);
    }
    return false;
  }

  bool _inLine((int, bool, int) line, int x) {
    final cell = c.cells[x];
    return cell.grid == line.$1 && (line.$2 ? cell.row : cell.col) == line.$3;
  }

  bool _lastInLine() {
    for (final line in fullLines) {
      var holder = -1;
      var holders = 0;
      for (var p = 0; p < n; p++) {
        if (cand[p].any((int x) => _inLine(line, x))) {
          holder = p;
          holders++;
        }
      }
      if (holders == 0) throw _Stop(DeadEnd(DeadEndKind.noOne, line: line));
      if (holders != 1) continue;
      final out = _filter(holder, (int x) => _inLine(line, x));
      if (_add(Technique.lastInLine, out, person: holder, line: line)) {
        return true;
      }
    }
    return false;
  }

  /// A line that must hold someone with one free square left (a square
  /// somebody can still be on): somebody stands there, so nobody else is
  /// in its row or column. Sound whoever it is, the waiting silent piece too
  /// (GEN-031: nobody is placed by it). (Owner, 2026-12-02: found before
  /// only by "what if".)
  bool _oneFreeSquare() {
    for (final line in fullLines) {
      final free = <int>{
        for (var p = 0; p < n; p++)
          for (final x in cand[p])
            if (_inLine(line, x)) x,
      };
      if (free.isEmpty) throw _Stop(DeadEnd(DeadEndKind.noOne, line: line));
      if (free.length != 1) continue;
      final x = free.first;
      final out = <(int, int)>[];
      for (var q = 0; q < n; q++) {
        out.addAll(_filter(q, (int y) => y == x || !c.conflict(x, y)));
      }
      final cell = c.cells[x];
      if (_add(
        Technique.oneFreeSquare,
        out,
        line: line,
        square: x,
        lines: <(int, bool, int)>[
          if (line.$2)
            (cell.grid, false, cell.col)
          else
            (cell.grid, true, cell.row),
        ],
      )) {
        return true;
      }
    }
    return false;
  }

  bool _intersection() {
    for (var p = 0; p < n; p++) {
      // A waiting silent piece with one square left would be a placement.
      if (done[p] || (cand[p].length == 1 && _silentWaits(p))) continue;
      final out = <(int, int)>[];
      for (var q = 0; q < n; q++) {
        if (q == p) continue;
        out.addAll(
          _filter(q, (int x) => !cand[p].every((int y) => c.conflict(x, y))),
        );
      }
      if (_add(
        Technique.intersection,
        out,
        person: p,
        line: _oneLine(cand[p]),
      )) {
        return true;
      }
    }
    return false;
  }

  /// A waiting silent piece with one square left, on a board that started from
  /// the player's placements: nobody else can be in its row or column.
  /// The silent piece is still not placed (GEN-031), so the step is told as the
  /// squares it rules out ([LogicStep.line] null).
  ///
  /// Why (2026-12-02, TODO 191, GEN-026): with only Finn placed on his
  /// square of hard-006, the facts that come before the silent piece's square
  /// from the empty board were taken by the placement, the silent piece was
  /// left with one square, and that square ruled nothing out: the solver
  /// stopped on a correct board. From the empty board this never runs, so
  /// the packs and their grades are as they were.
  bool _silentKnown() {
    final v = c.silent;
    if (done[v] || cand[v].length != 1 || !_silentWaits(v)) return false;
    final x = cand[v].first;
    final out = <(int, int)>[];
    for (var q = 0; q < n; q++) {
      if (q != v) out.addAll(_filter(q, (int y) => !c.conflict(x, y)));
    }
    return _add(Technique.intersection, out, person: v);
  }

  /// The row or column all of [squares] are in, or null. (Owner,
  /// 2026-12-01, problem 26: "in one line" was said of squares that only
  /// crossed; the hint now says which line, or which squares.)
  (int, bool, int)? _oneLine(Set<int> squares) {
    final first = c.cells[squares.first];
    final cells = squares.map((int x) => c.cells[x]);
    if (cells.any((Cell x) => x.grid != first.grid)) return null;
    if (cells.every((Cell x) => x.row == first.row)) {
      return (first.grid, true, first.row);
    }
    if (cells.every((Cell x) => x.col == first.col)) {
      return (first.grid, false, first.col);
    }
    return null;
  }

  bool _pairs() {
    for (final b in atoms.binary) {
      final out = <(int, int)>[
        ..._filter(
          b.p,
          (int x) => cand[b.q].any((int y) => !c.conflict(x, y) && b.ok(x, y)),
        ),
        ..._filter(
          b.q,
          (int y) => cand[b.p].any((int x) => !c.conflict(x, y) && b.ok(x, y)),
        ),
      ];
      if (_add(Technique.pair, out, person: b.p, clue: b.clue)) return true;
    }
    return false;
  }

  bool _subsets() {
    final open = <int>[
      for (var p = 0; p < n; p++)
        if (!done[p]) p,
    ];
    bool tryGroup(List<int> group) {
      final grid = c.cells[cand[group.first].first].grid;
      final rows = <int>{};
      final cols = <int>{};
      for (final p in group) {
        for (final x in cand[p]) {
          final cell = c.cells[x];
          if (cell.grid != grid) return false;
          rows.add(cell.row);
          cols.add(cell.col);
        }
      }
      if (rows.length < group.length || cols.length < group.length) {
        throw _Stop(
          DeadEnd(DeadEndKind.tooFew, person: group.first, group: group),
        );
      }
      final out = <(int, int)>[];
      for (var q = 0; q < n; q++) {
        if (group.contains(q)) continue;
        out.addAll(
          _filter(q, (int x) {
            final cell = c.cells[x];
            if (cell.grid != grid) return true;
            if (rows.length == group.length && rows.contains(cell.row)) {
              return false;
            }
            if (cols.length == group.length && cols.contains(cell.col)) {
              return false;
            }
            return true;
          }),
        );
      }
      return _add(
        Technique.subset,
        out,
        person: group.first,
        group: group,
        lines: <(int, bool, int)>[
          if (rows.length == group.length)
            for (final r in rows) (grid, true, r),
          if (cols.length == group.length)
            for (final k in cols) (grid, false, k),
        ],
      );
    }

    for (var i = 0; i < open.length; i++) {
      for (var j = i + 1; j < open.length; j++) {
        if (tryGroup(<int>[open[i], open[j]])) return true;
        for (var k = j + 1; k < open.length; k++) {
          if (tryGroup(<int>[open[i], open[j], open[k]])) return true;
        }
      }
    }
    return false;
  }

  /// Exactly [target] of [people] pass [test]: when enough certainly do,
  /// the rest cannot; when only just enough still can, they all must.
  List<(int, int)> _exactly(
    List<int> people,
    bool Function(int x) test,
    int target,
    int clue,
  ) {
    var sure = 0;
    var possible = 0;
    for (final p in people) {
      if (cand[p].every(test)) sure++;
      if (cand[p].any(test)) possible++;
    }
    if (sure > target || possible < target) {
      throw _Stop(DeadEnd(DeadEndKind.count, clue: clue));
    }
    final out = <(int, int)>[];
    if (sure == target) {
      for (final p in people) {
        if (!cand[p].every(test)) out.addAll(_filter(p, (int x) => !test(x)));
      }
    } else if (possible == target) {
      for (final p in people) {
        if (cand[p].any(test)) out.addAll(_filter(p, test));
      }
    }
    return out;
  }

  bool _counting() {
    for (final a in atoms.counts) {
      final out = _exactly(a.people, (int x) => a.test.test(c, x), a.n, a.clue);
      if (_add(Technique.counting, out, clue: a.clue)) return true;
    }
    for (final a in atoms.others) {
      // An area is out for the subject when the right number of the
      // others can no longer be there.
      final out = _filter(a.subject, (int x) {
        final area = c.cells[x].area;
        bool inArea(int y) => c.cells[y].area == area;
        var sure = 0;
        var possible = 0;
        for (final p in a.people) {
          final free = <int>[
            for (final y in cand[p])
              if (!c.conflict(x, y)) y,
          ];
          if (free.isNotEmpty && free.every(inArea)) sure++;
          if (free.any(inArea)) possible++;
        }
        return sure <= a.n && possible >= a.n;
      });
      final areas = <int>{for (final x in cand[a.subject]) c.cells[x].area};
      if (areas.length == 1) {
        out.addAll(
          _exactly(
            a.people,
            (int y) => c.cells[y].area == areas.first,
            a.n,
            a.clue,
          ),
        );
      }
      if (_add(Technique.counting, out, person: a.subject, clue: a.clue)) {
        return true;
      }
    }
    return false;
  }

  /// Clues with no technique of their own: a square stays only while some
  /// full placement using it satisfies the clue.
  bool _generic() {
    for (final g in atoms.generic) {
      final out = <(int, int)>[];
      for (var p = 0; p < n; p++) {
        out.addAll(_filter(p, (int x) => _supported(g, p, x)));
      }
      if (_add(Technique.counting, out, clue: g.clue)) return true;
    }
    return false;
  }

  /// For each square, a number for its row and one for its column, unique
  /// over the grids, and how many numbers there are.
  late final (List<int>, List<int>, int) _lineKeys = () {
    var side = 0;
    for (final g in c.grids) {
      if (g.rows > side) side = g.rows;
      if (g.cols > side) side = g.cols;
    }
    return (
      <int>[for (final x in c.cells) x.grid * side + x.row],
      <int>[for (final x in c.cells) x.grid * side + x.col],
      c.grids.length * side,
    );
  }();

  bool _supported(GenericAtom g, int person, int square) {
    for (final w in g.witnesses) {
      if (w[person] != square) continue;
      var live = true;
      for (var q = 0; q < n && live; q++) {
        live = cand[q].contains(w[q]);
      }
      if (live) return true;
    }
    final order = <int>[
      for (var p = 0; p < n; p++)
        if (p != person) p,
    ]..sort((int a, int b) => cand[a].length.compareTo(cand[b].length));
    final pos = List<int>.filled(n, -1);
    pos[person] = square;
    // The rows and columns taken so far, so that a square is checked
    // against them at once instead of against every placed person
    // (2026-12-03: the same squares in the same order, so the same
    // answer and the same budget spent; a "Very hard" pack spent most of
    // its logic time here).
    final lines = _lineKeys;
    final rowTaken = List<bool>.filled(lines.$3, false);
    final colTaken = List<bool>.filled(lines.$3, false);
    rowTaken[lines.$1[square]] = true;
    colTaken[lines.$2[square]] = true;
    var budget = 20000;
    var found = false;
    bool place(int depth) {
      if (budget-- <= 0) return true; // Undecided: keep the square.
      if (depth == order.length) {
        if (!g.what.holds(c, pos)) return false;
        found = true;
        return true;
      }
      final p = order[depth];
      for (final x in cand[p]) {
        final r = lines.$1[x];
        final k = lines.$2[x];
        if (rowTaken[r] || colTaken[k]) continue;
        pos[p] = x;
        rowTaken[r] = true;
        colTaken[k] = true;
        if (place(depth + 1)) return true;
        rowTaken[r] = false;
        colTaken[k] = false;
        pos[p] = -1;
      }
      return false;
    }

    final keep = place(0);
    if (found) g.witnesses.add(List<int>.of(pos));
    return keep;
  }

  bool _whatIf() {
    for (var size = 2; size <= 3; size++) {
      for (var p = 0; p < n; p++) {
        if (cand[p].length != size) continue;
        for (final x in cand[p].toList(growable: false)) {
          final savedCand = cand;
          final savedDone = done;
          final savedSteps = steps.length;
          cand = <Set<int>>[for (final s in savedCand) Set<int>.of(s)];
          cand[p] = <int>{x};
          done = List<bool>.of(savedDone);
          var dead = false;
          try {
            _propagate(Technique.counting);
          } on _Stop {
            dead = true;
          }
          cand = savedCand;
          done = savedDone;
          steps.removeRange(savedSteps, steps.length);
          if (dead) {
            cand[p].remove(x);
            return _add(Technique.whatIf, <(int, int)>[(p, x)], person: p);
          }
        }
      }
    }
    return false;
  }
}
