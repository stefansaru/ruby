/// A hint told as a walk on the game's own grid: the squares where one
/// person could still be, and the reasons that take them away one at a
/// time until one square is left (owner, 2026-12-01; APP-GAM-006). Pure
/// Dart; the grid only draws the marks this reports and the bar only says
/// its sentences.
///
/// Nothing here decides a square. A mark is taken away either by a
/// statement's own truth test on that square ([CellTest.test]) or by a
/// step of the logic solver (GEN-026), replayed.
library;

import 'atoms.dart';
import 'clue.dart';
import 'logic_solver.dart';
import 'model.dart';
import 'session.dart';
import 'wording.dart';

/// Where a step of a walk has its reason from.
enum WalkCause {
  /// Words only: what a liar case rests on, the closing lines.
  words,

  /// A statement of the person's own that speaks of a square by itself.
  ownStatement,

  /// The rows and columns of the people already placed.
  taken,

  /// A step of the logic solver.
  solver,

  /// The solver's steps did not leave one square (rare: a liar case seen
  /// from some boards, one walk in a shipped case, TODO 133): the rest is
  /// taken away without a reason.
  fallback,
}

/// What a hint about a wrong placement gives as the reason.
enum WrongReason {
  /// A statement of the person's own is not true on the square.
  statement,

  /// Somebody placed right is in the same row or column, or touches.
  clash,

  /// The square fits their own statements; the steps of the walk rule
  /// it out.
  walk,
}

/// One step of a walk: a sentence, the marks it takes away, and what the
/// grid lights with it.
class WalkStep {
  const WalkStep({
    required this.text,
    required this.cause,
    this.before = const <int>{},
    this.removed = const <int>{},
    this.clue,
    this.lines = const <(int, bool, int)>[],
    this.objects = const <int>{},
    this.others = const <int, Set<int>>{},
    this.gone = const <int, Set<int>>{},
    this.squares = const <int>{},
    this.areas = const <int>{},
    this.spot,
    this.technique,
  });

  /// This step with [spot] ringed.
  WalkStep withSpot(int? spot) => WalkStep(
    text: text,
    cause: cause,
    before: before,
    removed: removed,
    clue: clue,
    lines: lines,
    objects: objects,
    others: others,
    gone: gone,
    squares: squares,
    areas: areas,
    spot: spot,
    technique: technique,
  );

  /// The sentence, with `**bold**` marks.
  final String text;
  final WalkCause cause;

  /// The squares still possible for the person before this step.
  final Set<int> before;

  /// The squares of [before] this step rules out.
  final Set<int> removed;

  /// What the step leaves: the marks on the grid.
  Set<int> get left => before.difference(removed);

  /// The statement or rule the step cites: an index into the case's
  /// clues, `victimRule` or `noTouchRule`; null when it cites none.
  final int? clue;

  /// (grid, isRow, index) of the rows and columns the step is about.
  final List<(int, bool, int)> lines;

  /// The squares of the objects the statement names.
  final Set<int> objects;

  /// The other people the step rests on, each with the squares still
  /// possible for them.
  final Map<int, Set<int>> others;

  /// The squares of other people this step takes away, by person: one
  /// step per statement takes away everything it rules out, for everyone
  /// at once, each mark with its letter (owner, 2026-12-01, problems 24
  /// and 25).
  final Map<int, Set<int>> gone;

  /// Squares the sentence speaks of that are neither a whole line nor an
  /// object: the square of a placed person, the squares a crossing rules
  /// out, the square a dead end rules out. Lit like a line (owner,
  /// 2026-12-01, problem 26: "highlight it").
  final Set<int> squares;

  /// The areas the sentence speaks of, by index: lit.
  final Set<int> areas;

  /// A square to ring: the wrong square a hint is about.
  final int? spot;

  /// The technique of the solver's step this step tells; null for one
  /// that is not a step of the solver.
  final Technique? technique;
}

/// A whole hint: whose marks are on the grid and the steps, in order.
class HintWalk {
  const HintWalk({
    required this.person,
    required this.cell,
    required this.wrong,
    required this.start,
    required this.steps,
    this.reason,
    this.closing = '',
  });

  final int person;

  /// Where the person belongs; for a wrong placement, where they stand.
  final int cell;

  /// The hint is about a wrong placement.
  final bool wrong;

  /// What kind of reason a wrong placement is given; null otherwise.
  final WrongReason? reason;

  /// Every square the person could be on before any reason: the squares
  /// that can hold someone and are not taken.
  final Set<int> start;

  /// Never empty. The last step of a walk that is not about a wrong
  /// placement leaves exactly [cell].
  final List<WalkStep> steps;

  /// Said with the last step: "One square is left for **Cora**." Empty
  /// for a wrong placement, whose last step is the instruction itself.
  final String closing;

  /// True when the solver's steps did not leave one square and the last
  /// step took the rest away without a reason.
  bool get fallback => steps.any((WalkStep s) => s.cause == WalkCause.fallback);
}

/// The walk of [hint], asked for with the people standing as in [pos].
HintWalk hintWalk(
  CaseDef c,
  List<int> pos,
  Hint hint, {
  Mode mode = Mode.detective,
}) {
  c.checkPlacement(pos, partial: true);
  RangeError.checkValidIndex(hint.person, c.people, 'hint.person');
  RangeError.checkValidIndex(hint.cell, c.cells, 'hint.cell');
  final answer = c.solution;
  // The people the reasoning may build on: those placed right. (Without a
  // certified solution nothing can be called wrong.)
  final fixed = <int, int>{
    for (var q = 0; q < pos.length; q++)
      if (pos[q] >= 0 && (answer == null || answer[q] == pos[q])) q: pos[q],
  };
  if (!hint.wrong) {
    return _Walk(
      c,
      fixed,
      hint.person,
      mode,
      hint.lie,
    ).tell(hint.steps, cell: hint.cell);
  }
  return _wrong(c, fixed, hint, mode);
}

HintWalk _wrong(CaseDef c, Map<int, int> fixed, Hint hint, Mode mode) {
  final p = hint.person;
  final at = hint.cell;
  final off = WalkStep(
    text: words.hintTakeOff(c, p, mode),
    cause: WalkCause.words,
    spot: at,
  );
  HintWalk told(WrongReason reason, List<WalkStep> steps, [Set<int>? start]) =>
      HintWalk(
        person: p,
        cell: at,
        wrong: true,
        reason: reason,
        start: start ?? const <int>{},
        steps: <WalkStep>[...steps, off],
      );

  // (a) A statement of theirs that is not true on this square. Not in a
  // liar case: there a statement that fails may be the lie.
  if (!c.liar) {
    for (var i = 0; i < c.clues.length; i++) {
      final clue = c.clues[i];
      if (clue.subject != p || !_breaks(c, clue, p, at, fixed)) continue;
      return told(WrongReason.statement, <WalkStep>[
        WalkStep(
          text: words.hintWrongStatement(c, p, i, mode),
          cause: WalkCause.ownStatement,
          clue: i,
          spot: at,
          objects: clue is Is ? _objects(c, clue.test) : const <int>{},
          lines: clue is Is ? _linesOf(c, clue.test, at) : const [],
        ),
      ]);
    }
  }

  // (b) Somebody placed right takes the row or the column, or touches.
  for (final MapEntry<int, int>(key: q, value: there) in fixed.entries) {
    final clash = c.clashOf(at, there);
    if (clash == null) continue;
    final x = c.cells[there];
    return told(WrongReason.clash, <WalkStep>[
      WalkStep(
        text: words.hintWrongClash(c, p, q, clash, mode),
        cause: WalkCause.taken,
        clue: clash == Clash.touch ? noTouchRule : null,
        spot: at,
        lines: <(int, bool, int)>[
          if (clash == Clash.row) (x.grid, true, x.row),
          if (clash == Clash.column) (x.grid, false, x.col),
        ],
      ),
    ]);
  }

  // (c) The square fits what they said. Take them off in thought and walk
  // from the board that is left, until a step rules this square out.
  final solving = solveLogic(c, fixed: fixed);
  final steps = solving.steps;
  var until = steps.length;
  for (var i = 0; i < steps.length; i++) {
    if (steps[i].removed.contains((p, at))) {
      until = i + 1;
      break;
    }
  }
  final walk = _Walk(
    c,
    fixed,
    p,
    mode,
    solving.lie,
  ).tell(steps.sublist(0, until), stopAt: at);
  // The solver could not rule the square out from this board (a liar
  // case it cannot go on from): nothing is claimed, only the instruction
  // is given.
  if (walk.steps.isEmpty || walk.steps.last.left.contains(at)) {
    return told(WrongReason.walk, const <WalkStep>[]);
  }
  return told(WrongReason.walk, <WalkStep>[
    for (final s in walk.steps) s.withSpot(at),
    WalkStep(
      text: words.hintNotAmong(c, p, mode),
      cause: WalkCause.words,
      before: walk.steps.isEmpty ? walk.start : walk.steps.last.left,
      spot: at,
    ),
  ], walk.start);
}

/// True when [clue], said by [p], cannot be true with [p] on [at] and the
/// people of [fixed] where they are: a piece of it about [p]'s square
/// fails, or a piece between [p] and one of them does.
bool _breaks(CaseDef c, Clue clue, int p, int at, Map<int, int> fixed) {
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

/// Builds the steps of one walk.
class _Walk {
  _Walk(this.c, this.fixed, this.p, this.mode, this.lie)
    : marks = <int>{
        for (var x = 0; x < c.cells.length; x++)
          if (c.canOccupy(x) && !fixed.containsValue(x)) x,
      };

  final CaseDef c;

  /// The people the walk builds on, person to square. [p] is not one.
  final Map<int, int> fixed;
  final int p;
  final Mode mode;

  /// In a liar case, the index of the false statement.
  final int? lie;

  /// The squares still possible for [p].
  final Set<int> marks;
  final List<WalkStep> out = <WalkStep>[];

  /// Adds a step that takes [gone] away. One that takes nothing away is
  /// not told, unless it must be ([always]: words a walk rests on, or a
  /// step that narrows somebody else a later step rests on). True when
  /// the step is told.
  bool _add(
    String text,
    WalkCause cause,
    Set<int> gone, {
    int? clue,
    List<(int, bool, int)> lines = const <(int, bool, int)>[],
    Set<int> objects = const <int>{},
    Map<int, Set<int>> others = const <int, Set<int>>{},
    Map<int, Set<int>> othersGone = const <int, Set<int>>{},
    Set<int> squares = const <int>{},
    Set<int> areas = const <int>{},
    Technique? technique,
    bool always = false,
  }) {
    final removed = gone.intersection(marks);
    if (removed.isEmpty && !always) return false;
    out.add(
      WalkStep(
        text: text,
        cause: cause,
        before: Set<int>.of(marks),
        removed: removed,
        clue: clue,
        lines: lines,
        objects: objects,
        others: others,
        gone: othersGone,
        squares: squares,
        areas: areas,
        technique: technique,
      ),
    );
    marks.removeAll(removed);
    return true;
  }

  /// The walk from the solver's [steps]. With [cell] it ends when only
  /// that square is left; with [stopAt] it ends with the step that takes
  /// that square away.
  HintWalk tell(List<LogicStep> steps, {int? cell, int? stopAt}) {
    final start = Set<int>.of(marks);
    bool done() => stopAt != null && !marks.contains(stopAt);

    // In a liar case everything rests on which statement is false.
    if (lie != null) {
      _add(
        '${describeStep(c, LogicStep(Technique.liarSplit), mode: mode)} '
        '${describeStep(
          c,
          LogicStep(Technique.clue, clue: lie),
          mode: mode,
          lie: lie,
        )}',
        WalkCause.words,
        const <int>{},
        clue: lie,
        always: true,
      );
    }

    // The solver's steps a told statement of the person's own already
    // shows: it takes away the squares of everybody else it rules out in
    // the same step (owner, 2026-12-01: one step per statement).
    final folded = <int>{};

    // 1. Their own statements about a square, in the order of their card.
    final clues = List<Clue>.of(c.clues);
    final false_ = lie;
    if (false_ != null) clues[false_] = negate(clues[false_]);
    // Not in a liar case whose lie the solver has not found: any of
    // their statements may be the false one, and proves nothing.
    final trusted = !c.liar || false_ != null;
    for (final a in Atoms(c, clues, rules: false).unary) {
      if (done() || !trusted) break;
      if (a.person != p || c.clues[a.clue].subject != p) continue;
      // What the same statement rules out for the others, as the solver
      // took it away.
      final same = <int>[
        for (var i = 0; i < steps.length; i++)
          if (steps[i].technique == Technique.clue &&
              steps[i].clue == a.clue &&
              !folded.contains(i))
            i,
      ];
      final told = _add(
        describeStep(
          c,
          LogicStep(Technique.clue, person: p, clue: a.clue),
          mode: mode,
          lie: lie,
        ),
        WalkCause.ownStatement,
        <int>{
          for (final x in marks)
            if (!a.test.test(c, x)) x,
        },
        clue: a.clue,
        objects: _objects(c, a.test),
        lines: _linesOf(c, a.test, null),
        areas: _areasOf(a.test),
        othersGone: _gone(<LogicStep>[for (final i in same) steps[i]]),
      );
      if (told) folded.addAll(same);
    }

    // 2. The rows and columns of the people already placed.
    if (!done()) {
      _add(words.hintTaken(c, p, mode), WalkCause.taken, <int>{
        for (final x in marks)
          if (fixed.values.any((int y) => c.conflict(x, y))) x,
      });
    }

    // 3. Whatever else the solver needed. Which of its steps to tell,
    // last to first: those that ruled out a square of the person, and
    // before a step that rests on someone else, those about that someone.
    final focus = <int, Set<int>>{};
    final needed = <int>{p};
    // A row or column only one person can still be in rests on everybody
    // else having left it: the step that took each one's last square in
    // it is told too (owner, 2026-12-01, problem 29: "Row 1 must hold
    // someone, and only Bea can still be there" was said without the step
    // that took the victim out of row 1).
    final leftLine = <int, Set<int>>{};
    for (var i = steps.length - 1; i >= 0; i--) {
      final s = steps[i];
      if (s.technique == Technique.single && fixed.containsKey(s.person)) {
        continue;
      }
      final touched = <int>{
        for (final (int q, int _) in s.removed)
          if (needed.contains(q)) q,
        ...?leftLine[i],
      };
      if (touched.isEmpty) continue;
      focus[i] = touched;
      needed.addAll(_restsOn(c, s));
      final line = s.line;
      if (s.technique == Technique.lastInLine && line != null) {
        for (var q = 0; q < c.people.length; q++) {
          if (q == s.person || fixed.containsKey(q)) continue;
          for (var j = i - 1; j >= 0; j--) {
            final t = steps[j];
            if (t.technique == Technique.single &&
                fixed.containsKey(t.person)) {
              continue;
            }
            if (t.removed.any(
              ((int, int) r) => r.$1 == q && _inLine(c, line, r.$2),
            )) {
              (leftLine[j] ??= <int>{}).add(q);
              break;
            }
          }
        }
      }
    }
    // The squares still possible for everyone, as the solver began.
    final cand = <Set<int>>[
      for (var q = 0; q < c.people.length; q++)
        <int>{
          if (fixed.containsKey(q))
            fixed[q]!
          else
            for (var x = 0; x < c.cells.length; x++)
              if (c.canOccupy(x)) x,
        },
    ];
    var i = 0;
    while (i < steps.length && !done()) {
      // One statement's steps in a row are one step: the solver takes a
      // statement person by person, the player reads it once.
      var j = i + 1;
      if (steps[i].technique == Technique.clue) {
        while (j < steps.length &&
            steps[j].technique == Technique.clue &&
            steps[j].clue == steps[i].clue) {
          j++;
        }
      }
      final run = <LogicStep>[
        for (var k = i; k < j; k++)
          if (!folded.contains(k)) steps[k],
      ];
      final touched = <int>{
        for (var k = i; k < j; k++)
          if (!folded.contains(k)) ...?focus[k],
      };
      for (var k = i; k < j; k++) {
        for (final (int q, int x) in steps[k].removed) {
          cand[q].remove(x);
        }
      }
      i = j;
      if (touched.isEmpty) continue;
      final s = run.first;
      final index = s.clue;
      final test = index != null && index >= 0 ? _testOf(c.clues[index]) : null;
      // The others shown: those the step narrows, and those it rests on.
      final shown = <int>{...touched, for (final t in run) ..._restsOn(c, t)}
        ..remove(p)
        ..removeWhere(fixed.containsKey);
      final person = s.person;
      final placed = s.placed;
      final placedAt = placed == null ? null : c.cells[placed];
      _add(
        describeStep(c, s, mode: mode, lie: lie),
        WalkCause.solver,
        <int>{
          for (final t in run)
            for (final (int q, int x) in t.removed)
              if (q == p) x,
        },
        clue: index,
        lines: <(int, bool, int)>[
          ?s.line,
          ...s.lines,
          if (placedAt != null) ...<(int, bool, int)>[
            (placedAt.grid, true, placedAt.row),
            (placedAt.grid, false, placedAt.col),
          ],
          if (test != null) ..._linesOf(c, test, null),
        ],
        objects: test == null ? const <int>{} : _objects(c, test),
        squares: <int>{
          ?placed,
          if ((s.technique == Technique.intersection && s.line == null) ||
              s.technique == Technique.whatIf)
            ...s.squaresOut,
        },
        areas: <int>{
          if (test != null) ..._areasOf(test),
          // "That area": the one area left for the person the count is
          // about (the victim, or someone who was alone).
          if (s.technique == Technique.counting &&
              person != null &&
              cand[person].isNotEmpty &&
              cand[person].every(
                (int x) => c.cells[x].area == c.cells[cand[person].first].area,
              ))
            c.cells[cand[person].first].area,
        },
        others: <int, Set<int>>{for (final q in shown) q: Set<int>.of(cand[q])},
        othersGone: switch (s.technique) {
          // A placement and a full line are lit; their marks would bury
          // the grid.
          Technique.single ||
          Technique.lastInLine ||
          Technique.subset ||
          Technique.liarSplit => const <int, Set<int>>{},
          _ => _gone(run),
        },
        technique: s.technique,
        always: touched.any((int q) => q != p),
      );
    }

    if (cell != null) {
      assert(marks.contains(cell), 'a walk never rules out the answer');
      marks.add(cell);
      if (marks.length > 1) {
        _add(
          words.hintOnlyLeft(c, p, mode),
          WalkCause.fallback,
          marks.difference(<int>{cell}),
        );
      }
      // Somebody whose square is the only one free: say so.
      if (out.isEmpty) {
        _add(
          words.hintOnlyLeft(c, p, mode),
          WalkCause.words,
          const <int>{},
          always: true,
        );
      }
    }
    return HintWalk(
      person: p,
      cell: cell ?? stopAt!,
      wrong: false,
      start: start,
      steps: _oncePerSentence(out),
      closing: cell == null ? '' : words.hintOneLeft(c, p, mode),
    );
  }

  /// The squares of people other than [p], and not placed, that [run]
  /// takes away.
  Map<int, Set<int>> _gone(List<LogicStep> run) {
    final gone = <int, Set<int>>{};
    for (final s in run) {
      for (final (int q, int x) in s.removed) {
        if (q == p || fixed.containsKey(q)) continue;
        (gone[q] ??= <int>{}).add(x);
      }
    }
    return gone;
  }
}

/// [steps] with any two in a row that say the same sentence made one: a
/// sentence is never shown twice in a row (owner, 2026-12-01, problems 24
/// and 25). The later one's view of the others wins; what each takes
/// away is put together.
List<WalkStep> _oncePerSentence(List<WalkStep> steps) {
  final out = <WalkStep>[];
  for (final s in steps) {
    if (out.isEmpty || out.last.text != s.text) {
      out.add(s);
      continue;
    }
    final a = out.removeLast();
    final gone = <int, Set<int>>{
      for (final e in a.gone.entries) e.key: Set<int>.of(e.value),
    };
    s.gone.forEach((int q, Set<int> xs) => (gone[q] ??= <int>{}).addAll(xs));
    out.add(
      WalkStep(
        text: a.text,
        cause: a.cause,
        before: a.before,
        removed: <int>{...a.removed, ...s.removed},
        clue: a.clue,
        lines: <(int, bool, int)>{...a.lines, ...s.lines}.toList(),
        objects: <int>{...a.objects, ...s.objects},
        others: <int, Set<int>>{...a.others, ...s.others},
        gone: gone,
        squares: <int>{...a.squares, ...s.squares},
        areas: <int>{...a.areas, ...s.areas},
        spot: a.spot ?? s.spot,
        technique: a.technique,
      ),
    );
  }
  return out;
}

bool _inLine(CaseDef c, (int, bool, int) line, int x) {
  final cell = c.cells[x];
  return cell.grid == line.$1 && (line.$2 ? cell.row : cell.col) == line.$3;
}

/// The people whose squares step [s] reasons from.
Set<int> _restsOn(CaseDef c, LogicStep s) {
  final clue = s.clue;
  final what = clue != null && clue >= 0 ? c.clues[clue] : null;
  return <int>{
    if (s.technique == Technique.intersection ||
        s.technique == Technique.subset ||
        s.technique == Technique.single)
      ?s.person,
    ...s.group,
    if (what is Rel) ...<int>[what.subject, what.other],
  };
}

/// The test about a square a statement makes, when it makes one.
CellTest? _testOf(Clue clue) => switch (clue) {
  Is(:final CellTest test) ||
  OnlyOne(:final CellTest test) ||
  AllOthers(:final CellTest test) ||
  Count(:final CellTest test) ||
  Group(:final CellTest test) => test,
  Negated(:final Clue inner) => _testOf(inner),
  _ => null,
};

/// The areas a test about a square names.
Set<int> _areasOf(CellTest test) => switch (test) {
  InArea(:final Set<int> areas) => areas,
  Not(:final CellTest inner) => _areasOf(inner),
  _ => const <int>{},
};

/// The squares of the objects a statement about a square names.
Set<int> _objects(CaseDef c, CellTest test) {
  final int kind;
  switch (test) {
    case Not(:final CellTest inner):
      return _objects(c, inner);
    case OnKind(kind: final int k):
    case BesideKind(kind: final int k):
    case Sees(kind: final int k):
    case LineHas(kind: final int k):
      kind = k;
    default:
      return const <int>{};
  }
  return <int>{
    for (final x in c.cells)
      if (x.kind == kind) x.index,
  };
}

/// The row or column a statement names, on every grid that has it; with
/// [at], only on the grid of that square.
List<(int, bool, int)> _linesOf(CaseDef c, CellTest test, int? at) {
  final (bool isRow, int index) = switch (test) {
    Not(:final CellTest inner) => switch (inner) {
      InRow(:final int row) => (true, row),
      InCol(:final int col) => (false, col),
      _ => (true, -1),
    },
    InRow(:final int row) => (true, row),
    InCol(:final int col) => (false, col),
    _ => (true, -1),
  };
  if (index < 0) return const <(int, bool, int)>[];
  return <(int, bool, int)>[
    for (var g = 0; g < c.grids.length; g++)
      if ((at == null || c.cells[at].grid == g) &&
          index < (isRow ? c.grids[g].rows : c.grids[g].cols))
        (g, isRow, index),
  ];
}
