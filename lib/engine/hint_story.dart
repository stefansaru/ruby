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
import 'glossary.dart' show techniqueTerm;
import 'hint_support.dart';
import 'lang/base.dart' show barredLine;
import 'lang/marks.dart' show stripLinks;
import 'logic_solver.dart';
import 'model.dart';
import 'session.dart';
import 'wording.dart';
import 'wrong_square.dart';

export 'wrong_square.dart' show WrongReason;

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

/// One step of a walk: a sentence, the marks it takes away, and what the
/// grid lights with it.
class WalkStep {
  const WalkStep({
    required String text,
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
    this.premise,
    this.term,
    this.group = const <int>[],
    this.count,
    this.chainOf,
    this.chain = const <int>[],
    this.chainCut = false,
  }) : marked = text;

  /// This step with [spot] ringed.
  WalkStep withSpot(int? spot) => WalkStep(
    text: marked,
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
    premise: premise,
    term: term,
    group: group,
    count: count,
    chainOf: chainOf,
    chain: chain,
    chainCut: chainCut,
  );

  /// This step saying [text] instead (GEN-068: the squares it takes named).
  WalkStep withText(String text) => WalkStep(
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
    premise: premise,
    term: term,
    group: group,
    count: count,
    chainOf: chainOf,
    chain: chain,
    chainCut: chainCut,
  );

  /// The sentence, with `**bold**` marks and its links to the glossary
  /// (`[[area|area]]`, marks.dart): what the hint bar shows, cut by
  /// `spansOf` (owner, 2026-12-02: "area" in a hint opens its card).
  final String marked;

  /// The sentence, with `**bold**` marks only.
  String get text => stripLinks(marked);
  final WalkCause cause;

  /// The squares still possible for the person before this step.
  final Set<int> before;

  /// The squares of [before] this step rules out.
  final Set<int> removed;

  /// What the step leaves: the marks on the grid.
  Set<int> get left => before.difference(removed);

  /// The statement or rule the step cites: an index into the case's
  /// clues, `silentRule` or `noTouchRule`; null when it cites none.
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

  /// What a counting step rests on, said after its statement: "Only
  /// **Frosty** can still be on a **log**." (owner, 2026-12-09, R12 a);
  /// null when there is nothing to say. Part of [marked] once the walk is
  /// told.
  final String? premise;

  /// The glossary's id of the way of thinking this step is, which its
  /// label names and opens (owner, 2026-12-11, batch 9: "a label per hint
  /// step"): `tech_counting` and so on ([techniqueTerm]). Null for a step
  /// that is not the solver's, and for the person's own statements, which
  /// need no name.
  final String? term;

  /// For a step of people who fill some lines between them
  /// ([Technique.subset]): the people, the hinted one first when they are
  /// in it. Their marks are drawn in their own colour (batch 9, "the
  /// shared rows' people's marks in their own colour").
  final List<int> group;

  /// For a counting step about one area: how many are certainly there
  /// and how many the statement names, shown on the area's tab ("2 of 2";
  /// batch 9). Null otherwise.
  final StepCount? count;

  /// For a dead end in which somebody is left with no square: who
  /// ([chainOf]) and the squares the supposition takes from them, in the
  /// order the solver found them, six at most ([chainCut] when there were
  /// more; batch 9, "the dead end's chain").
  final int? chainOf;
  final List<int> chain;
  final bool chainCut;
}

/// The count a counting step shows on the tab of [area]: [have] people
/// are there for certain (placed, or with no square left elsewhere, as
/// the walk has shown them) of the [need] its statement or rule names.
class StepCount {
  const StepCount(this.area, this.have, this.need);
  final int area;
  final int have;
  final int need;

  @override
  bool operator ==(Object other) =>
      other is StepCount &&
      other.area == area &&
      other.have == have &&
      other.need == need;

  @override
  int get hashCode => Object.hash(area, have, need);
}

/// The most squares of a dead end's chain drawn (batch 9: "up to six").
const int chainAtMost = 6;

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
  // The people the reasoning may build on: those placed right.
  final fixed = placedRight(c, pos);
  if (!hint.wrong) {
    final lie = hint.lie;
    var steps = hint.steps;
    if (lie != null) {
      // The false statement held back: told at the last step (R10 b).
      final last = solveLieLast(c, lie, fixed: fixed);
      if (last != null && last.pos[hint.person] == hint.cell) {
        steps = _upTo(last.steps, hint.person);
      }
    }
    return _Walk(c, fixed, hint.person, mode, lie).tell(steps, cell: hint.cell);
  }
  return _wrong(c, fixed, hint, mode);
}

/// [steps] up to the one that places [person].
List<LogicStep> _upTo(List<LogicStep> steps, int person) {
  for (var i = 0; i < steps.length; i++) {
    if (steps[i].technique == Technique.single && steps[i].person == person) {
      return steps.sublist(0, i);
    }
  }
  return steps;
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

  // (a) A statement of theirs that is not true on this square, else (b)
  // somebody placed right in the way: the reason the card says too
  // (wrong_square.dart).
  final why = wrongWhy(c, fixed, p, at);
  switch (why.reason) {
    case WrongReason.statement:
      final i = why.clue!;
      final clue = c.clues[i];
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
    case WrongReason.clash:
      final q = why.other!;
      final clash = why.clash!;
      final x = c.cells[fixed[q]!];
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
    case WrongReason.walk:
      break;
  }

  // (c) The square fits what they said. Take them off in thought and walk
  // from the board that is left, until a step rules this square out.
  final solving = solveLogic(c, fixed: fixed);
  var steps = solving.steps;
  final lie = solving.lie;
  if (lie != null) {
    // The false statement held back: told last (R10 b).
    steps = solveLieLast(c, lie, fixed: fixed)?.steps ?? steps;
  }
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
    // The card said only "Wrong square.": the hint says first that none of
    // the person's own statements is broken (owner, 2026-12-09, R11 a).
    // The find makes no statements: nothing to say of it.
    if (p != c.silent)
      WalkStep(
        text: words.hintBreaksNone(c, p, mode),
        cause: WalkCause.words,
        before: walk.start,
        spot: at,
      ),
    for (final s in walk.steps) s.withSpot(at),
    WalkStep(
      text: words.hintNotAmong(c, p, mode),
      cause: WalkCause.words,
      before: walk.steps.isEmpty ? walk.start : walk.steps.last.left,
      spot: at,
    ),
  ], walk.start);
}

/// Builds the steps of one walk.
class _Walk {
  _Walk(this.c, this.fixed, this.p, this.mode, this.lie)
    : marks = <int>{
        for (var x = 0; x < c.cells.length; x++)
          if (c.canOccupy(x) && !fixed.containsValue(x)) x,
      },
      seen = <Set<int>>[
        for (var q = 0; q < c.people.length; q++)
          if (fixed.containsKey(q))
            <int>{fixed[q]!}
          else
            <int>{
              for (var x = 0; x < c.cells.length; x++)
                if (c.canOccupy(x) &&
                    !fixed.values.any((int f) => c.conflict(f, x)))
                  x,
            },
      ];

  final CaseDef c;

  /// The people the walk builds on, person to square. [p] is not one.
  final Map<int, int> fixed;
  final int p;
  final Mode mode;

  /// In a liar case, the index of the false statement.
  final int? lie;

  /// The squares still possible for [p].
  final Set<int> marks;

  /// What the walk has shown of everybody else: the squares the board
  /// leaves them, less those a step took away (GEN-052). [p]'s are
  /// [marks].
  final List<Set<int>> seen;

  /// The (person, square) pairs the walk has shown ruled out, as
  /// [Supports.key] numbers.
  final Set<int> told = <int>{};
  final List<WalkStep> out = <WalkStep>[];

  int _key(int q, int x) => q * c.cells.length + x;

  void _show(int q, int x) {
    told.add(_key(q, x));
    if (q != p) seen[q].remove(x);
  }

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
    String? premise,
    String? term,
    List<int> group = const <int>[],
    StepCount? count,
    int? chainOf,
    List<int> chain = const <int>[],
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
        premise: premise,
        term: term,
        group: group,
        count: count,
        chainOf: chainOf,
        chain: chain.length > chainAtMost
            ? chain.sublist(0, chainAtMost)
            : chain,
        chainCut: chain.length > chainAtMost,
      ),
    );
    for (final x in removed) {
      _show(p, x);
    }
    othersGone.forEach((int q, Set<int> xs) {
      for (final x in xs) {
        _show(q, x);
      }
    });
    marks.removeAll(removed);
    return true;
  }

  /// The walk from the solver's [steps]. With [cell] it ends when only
  /// that square is left; with [stopAt] it ends with the step that takes
  /// that square away, and tells only what that square rests on.
  HintWalk tell(List<LogicStep> steps, {int? cell, int? stopAt}) {
    final start = Set<int>.of(marks);
    bool done() => stopAt != null && !marks.contains(stopAt);

    // In a liar case the false statement is named last (owner,
    // 2026-12-09, R10 b; at the first step until then): the walk first
    // tells what needs no lie ([solveLieLast] holds it back), then says
    // which statement must be false, with the first step that rests on it,
    // or, when none does, as the last step of the walk.
    final liarSays = lie == null
        ? ''
        : markedStep(c, LogicStep(Technique.liarSplit), mode: mode);
    var named = false;

    // The solver's steps a told statement of the person's own already
    // shows: it takes away the squares of everybody else it rules out in
    // the same step (owner, 2026-12-01: one step per statement).
    final folded = <int>{};

    final clues = List<Clue>.of(c.clues);
    final false_ = lie;
    if (false_ != null) clues[false_] = negate(clues[false_]);
    // Not in a liar case whose lie the solver has not found: any of
    // their statements may be the false one, and proves nothing.
    final trusted = !c.liar || false_ != null;

    // 1. Their own statements about a square, in the order of their card,
    // and 2. the rows and columns of the people already placed. Not in
    // the walk of a wrong placement, which tells only what rules its
    // square out (2026-12-02, GEN-052).
    if (stopAt == null) {
      final own = <UnaryAtom>[
        for (final a in Atoms(c, clues, rules: false).unary)
          if (trusted &&
              a.person == p &&
              c.clues[a.clue].subject == p &&
              // Their false statement waits for the solver's steps (R10 b).
              a.clue != lie)
            a,
      ];
      // The squares each statement takes, and those the taken rows and
      // columns take. A statement whose squares the taken lines and the
      // other told statements take anyway is not told (owner, 2026-12-10,
      // TODO 305: "the minimum steps necessary"): "He was on the edge of
      // the grid", taking one square that a placed person's row takes
      // too, read as a step for nothing. Decided in the order of the
      // card, each against the taken lines, the statements kept before it
      // and every statement after it, so that together the kept ones
      // take what all of them took. What such a statement rules out for
      // the others is told by the solver's own step when a later step
      // needs it, so nothing is lost; 666 of 121,243 steps went.
      Set<int> takes(UnaryAtom a) => <int>{
        for (final x in marks)
          if (!a.test.test(c, x)) x,
      };
      final taken = <int>{
        for (final x in marks)
          if (fixed.values.any((int y) => c.conflict(x, y))) x,
      };
      final takesOf = <UnaryAtom, Set<int>>{for (final a in own) a: takes(a)};
      final skipped = <UnaryAtom>{};
      for (var i = 0; i < own.length; i++) {
        final cover = <int>{...taken};
        for (var j = 0; j < own.length; j++) {
          if (j != i && !skipped.contains(own[j])) {
            cover.addAll(takesOf[own[j]]!);
          }
        }
        if (cover.containsAll(takesOf[own[i]]!)) skipped.add(own[i]);
      }
      for (final a in own) {
        if (skipped.contains(a)) continue;
        // What the same statement rules out for the others, as the
        // solver took it away.
        final same = <int>[
          for (var i = 0; i < steps.length; i++)
            if (steps[i].technique == Technique.clue &&
                steps[i].clue == a.clue &&
                !folded.contains(i))
              i,
        ];
        final said = _add(
          markedStep(
            c,
            LogicStep(Technique.clue, person: p, clue: a.clue),
            mode: mode,
            lie: lie,
          ),
          WalkCause.ownStatement,
          takes(a),
          clue: a.clue,
          objects: _objects(c, a.test),
          lines: _linesOf(c, a.test, null),
          areas: _areasOf(a.test),
          othersGone: _gone(<LogicStep>[for (final i in same) steps[i]]),
        );
        if (said) folded.addAll(same);
      }
      _add(words.hintTaken(c, p, mode), WalkCause.taken, <int>{
        for (final x in marks)
          if (fixed.values.any((int y) => c.conflict(x, y))) x,
      });
    }

    // 3. Whatever else the solver needed (GEN-052): the steps that rule
    // out the person's squares left, and before each, the steps that
    // ruled out what it rests on, and so on back; nothing else.
    final sup = Supports(c, clues, fixed, steps);
    bool known(int k) => told.contains(k) || sup.free(k);
    final needed = <int>{};
    final work = <int>[
      if (stopAt != null)
        _key(p, stopAt)
      else if (cell != null)
        for (final x in marks)
          if (x != cell) _key(p, x),
    ];
    while (work.isNotEmpty) {
      final k = work.removeLast();
      if (known(k) || !needed.add(k)) continue;
      work.addAll(sup.of(k) ?? const <int>{});
    }

    // The steps as the player reads them: one statement's steps in a
    // row are one (the solver takes a statement person by person).
    final units = <(int, int)>[];
    for (var i = 0; i < steps.length;) {
      var j = i + 1;
      if (steps[i].technique == Technique.clue) {
        while (j < steps.length &&
            steps[j].technique == Technique.clue &&
            steps[j].clue == steps[i].clue) {
          j++;
        }
      }
      units.add((i, j));
      i = j;
    }
    List<int> pairsOf(int u) => <int>[
      for (var k = units[u].$1; k < units[u].$2; k++)
        if (!folded.contains(k))
          for (final (int q, int x) in steps[k].removed) _key(q, x),
    ];
    final toTell = <int>[
      for (var u = 0; u < units.length; u++)
        if (pairsOf(u).any(needed.contains)) u,
    ];
    // A statement told again later is told once, at the later place,
    // when nothing told in between rests on what it showed the first
    // time (2026-12-02, TODO 186).
    int? sentence(int u) {
      final s = steps[units[u].$1];
      final i = s.clue;
      return i != null &&
              (s.technique == Technique.clue ||
                  s.technique == Technique.pair ||
                  s.technique == Technique.counting)
          ? i
          : null;
    }

    final carry = <int, List<int>>{};
    final merged = <int>{};
    for (var a = 0; a < toTell.length; a++) {
      final u = toTell[a];
      final key = sentence(u);
      if (key == null) continue;
      var b = a + 1;
      while (b < toTell.length && sentence(toTell[b]) != key) {
        b++;
      }
      if (b == toTell.length) continue;
      final mine = <int>{
        ...?carry[u],
        for (final k in pairsOf(u))
          if (needed.contains(k)) k,
      };
      var free = true;
      for (var w = a + 1; w < b && free; w++) {
        for (final k in <int>[...?carry[toTell[w]], ...pairsOf(toTell[w])]) {
          if (!needed.contains(k)) continue;
          if ((sup.of(k) ?? const <int>{}).any(mine.contains)) {
            free = false;
            break;
          }
        }
      }
      if (!free) continue;
      (carry[toTell[b]] ??= <int>[]).insertAll(0, mine);
      merged.add(u);
    }

    // And the other way (owner, 2026-12-09, R13 a: consecutive uses of one
    // statement are one step): a statement used again later is told with
    // its earlier use when what the later use takes away rests on nothing
    // told in between. Only into a use whose reason covers it (a count
    // covers a pair, a pair a plain statement), so the step stays honest
    // (GEN-052). christmas-expert-039 told Mrs Claus's statement three
    // times in one hint.
    int rank(int u) => switch (steps[units[u].$1].technique) {
      Technique.clue => 0,
      Technique.pair => 1,
      _ => 2,
    };
    final pulled = <int, List<int>>{};
    for (var b = 0; b < toTell.length; b++) {
      final ub = toTell[b];
      final key = sentence(ub);
      if (key == null || merged.contains(ub)) continue;
      var a = b - 1;
      while (a >= 0 &&
          (merged.contains(toTell[a]) || sentence(toTell[a]) != key)) {
        a--;
      }
      if (a < 0) continue;
      final ua = toTell[a];
      if (rank(ub) > rank(ua)) continue;
      final between = <int>{
        for (var w = a + 1; w < b; w++)
          if (!merged.contains(toTell[w])) ...<int>[
            ...?carry[toTell[w]],
            ...pairsOf(toTell[w]),
            ...?pulled[toTell[w]],
          ],
      };
      final mine = <int>[...?carry[ub], ...pairsOf(ub), ...?pulled[ub]];
      final rests = mine.any(
        (int k) =>
            needed.contains(k) &&
            (sup.of(k) ?? const <int>{}).any(between.contains),
      );
      if (rests) continue;
      (pulled[ua] ??= <int>[]).addAll(mine);
      merged.add(ub);
    }

    for (final u in toTell) {
      if (done()) break;
      if (merged.contains(u)) continue;
      final (i0, j0) = units[u];
      final run = <LogicStep>[
        for (var k = i0; k < j0; k++)
          if (!folded.contains(k)) steps[k],
      ];
      if (run.isEmpty) continue;
      final s = run.first;
      // What this step shows: what is needed, and whatever else it rules
      // out that follows from what has been shown.
      final shown = <int>[];
      final rests = <int>{};
      for (final k in <int>[...?carry[u], ...pairsOf(u), ...?pulled[u]]) {
        if (known(k)) continue;
        final on = sup.of(k) ?? const <int>{};
        if (!needed.contains(k) && !on.every(known)) continue;
        shown.add(k);
        rests.addAll(on);
        told.add(k);
      }
      // Taken back: [_add] shows them, with the marks as they were.
      told.removeAll(shown);
      if (shown.isEmpty) continue;
      final pairs = <(int, int)>[
        for (final k in shown) (k ~/ c.cells.length, k % c.cells.length),
      ];
      final index = s.clue;
      final test = index != null && index >= 0 ? _testOf(c.clues[index]) : null;
      final person = s.person;
      final placed = s.placed;
      final placedAt = placed == null ? null : c.cells[placed];
      // The others shown: those the step rests on, and those it is about.
      final others = <int>{
        for (final k in rests) k ~/ c.cells.length,
        if (s.technique == Technique.single ||
            s.technique == Technique.lastInLine ||
            s.technique == Technique.intersection ||
            s.technique == Technique.whatIf)
          ?person,
        ...s.group,
      }..removeWhere((int q) => q == p || fixed.containsKey(q));
      // A dead end names what goes wrong, from what has been shown.
      final dead = s.technique == Technique.whatIf
          ? deadEnd(
              c,
              clues,
              <Set<int>>[
                for (var q = 0; q < c.people.length; q++)
                  if (q == p) marks else seen[q],
              ],
              pairs.first.$1,
              pairs.first.$2,
            )
          : null;
      if (dead != null) {
        others.addAll(<int>[?dead.person, ...dead.group]);
        others.removeWhere((int q) => q == p || fixed.containsKey(q));
      }
      final told_ = LogicStep(
        s.technique,
        person: person,
        clue: index,
        placed: placed,
        line: s.line ?? dead?.line,
        square: s.square,
        removed: pairs,
        group: s.group,
        lines: s.lines,
        deadEnd: dead,
      );
      final othersGone = <int, Set<int>>{};
      for (final (q, x) in pairs) {
        if (q != p) (othersGone[q] ??= <int>{}).add(x);
      }
      final view = <int, Set<int>>{
        for (final q in others) q: Set<int>.of(seen[q]),
      };
      // "That area": the one area left for the person the count is about
      // (the silent piece, or someone who was alone), as shown.
      final mine = person == null ? null : seen[person];
      var said = markedStep(c, told_, mode: mode, lie: lie);
      if (lie != null && index == lie && !named) {
        // The first step that rests on the false statement says which it
        // is (R10 b).
        said = '$liarSays $said';
        named = true;
      }
      final lit = <int>{
        if (index != null && index >= 0) ..._clueAreas(c.clues[index]),
        // A rule of the case lights the rooms its line names: the barred
        // ones, or the open ones when it says "only in" (GEN-071, owner
        // 2026-12-06, TODO 250 d: "Hint lights the rooms").
        if (index != null && barredOfIndex(index) >= 0)
          ...barredLine(c, c.barred[barredOfIndex(index)]).areas,
        if (s.technique == Technique.counting &&
            person != null &&
            mine != null &&
            person != p &&
            mine.isNotEmpty &&
            mine.every((int x) => c.cells[x].area == c.cells[mine.first].area))
          c.cells[mine.first].area,
        if (s.technique == Technique.counting &&
            person == p &&
            marks.isNotEmpty &&
            marks.every(
              (int x) => c.cells[x].area == c.cells[marks.first].area,
            ))
          c.cells[marks.first].area,
      };
      _add(
        said,
        WalkCause.solver,
        <int>{
          for (final (q, x) in pairs)
            if (q == p) x,
          // A placement takes its row and its column by itself (GEN-052,
          // 1 and 3): every mark of the person there goes, as the step's
          // sentence says ("so row 4 and column 3 are taken"), not only
          // those the solver still had for them. In the walk of a wrong
          // piece the person's own statements are not told, so the solver
          // had fewer squares for them than the marks show, and marks
          // stood in a row the step had just called taken (exploratory
          // campaign A, 2026-12-08: 134 of the 147 such walks of the
          // Detective packs).
          if (placed != null && person != p)
            for (final x in marks)
              if (c.conflict(x, placed)) x,
        },
        clue: index ?? dead?.clue,
        lines: <(int, bool, int)>[
          ?told_.line,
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
          ?s.square,
          if ((s.technique == Technique.intersection && s.line == null) ||
              s.technique == Technique.whatIf)
            ...told_.squaresOut,
        },
        areas: lit,
        others: view,
        othersGone: switch (s.technique) {
          // A placement and a full line are lit; their marks would bury
          // the grid. What they take away is shown all the same.
          Technique.single ||
          Technique.lastInLine ||
          Technique.subset ||
          Technique.liarSplit => const <int, Set<int>>{},
          // A free square names nobody: what it takes away from the others
          // is marked (2026-12-02).
          _ => othersGone,
        },
        technique: s.technique,
        premise: _premise(told_, pairs),
        // Not on the person's own statements: they need no name.
        term:
            s.technique == Technique.clue &&
                index != null &&
                index >= 0 &&
                c.clues[index].subject == p
            ? null
            : techniqueTerm(s.technique),
        group: s.technique == Technique.subset
            ? <int>[if (s.group.contains(p)) p, ...s.group.where((q) => q != p)]
            : const <int>[],
        count: s.technique == Technique.counting ? _count(index, lit) : null,
        chainOf: dead?.chain.isEmpty ?? true ? null : dead!.person,
        chain: dead?.chain ?? const <int>[],
        always: true,
      );
      for (final (q, x) in pairs) {
        _show(q, x);
      }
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
      // No step rested on the false statement: the walk still ends by
      // saying which it is (R10 b).
      if (false_ != null && !named) {
        _add(
          '$liarSays ${markedStep(
            c,
            LogicStep(Technique.clue, clue: false_),
            mode: mode,
            lie: false_,
          )}',
          WalkCause.words,
          const <int>{},
          clue: false_,
          areas: _clueAreas(c.clues[false_]),
          term: techniqueTerm(Technique.liarSplit),
          always: true,
        );
      }
    }
    return HintWalk(
      person: p,
      cell: cell ?? stopAt!,
      wrong: false,
      start: start,
      steps: <WalkStep>[for (final s in oncePerSentence(out)) _explain(s)],
      closing: cell == null ? '' : words.hintOneLeft(c, p, mode),
    );
  }

  /// [s] with the squares it takes from [p] named and said why, when it
  /// cites a statement about others, and with a square on an object of
  /// the kind a "beside" statement speaks of said to be on it (GEN-068,
  /// owner 2026-12-04, problem 69: "i do not understand how anna is
  /// supposed to be there based only from the hints"). Added after the
  /// steps are told, so that two steps of one statement are still one.
  WalkStep _explain(WalkStep s) {
    // A counting step's premise comes first, then the squares (R12 a).
    final premise = s.premise;
    final withPremise = premise == null
        ? s
        : s.withText('${s.marked} $premise');
    final told = _explainSquares(withPremise);
    return told;
  }

  WalkStep _explainSquares(WalkStep s) {
    final i = s.clue;
    if (i == null || i < 0 || i == lie) return s;
    if (s.cause != WalkCause.solver && s.cause != WalkCause.ownStatement) {
      return s;
    }
    final clue = c.clues[i];
    if (clue is Negated) return s;
    final test = _testOf(clue);
    if (test == null) return s;
    final extra = <String>[];
    // The statement's own sentence is the reason for a statement about the
    // person's own square; one about others needs the square said.
    if (s.cause == WalkCause.solver &&
        clue is! Is &&
        s.removed.isNotEmpty &&
        s.removed.length <= _namedAtMost) {
      for (final x in s.removed.toList()..sort()) {
        extra.add(words.hintSquareOut(c, p, x, test, test.test(c, x), mode));
      }
    }
    final kind = _besideOf(test);
    if (kind != null) {
      final beside = BesideKind(kind);
      final on = <int>[
        for (final x in s.before.toList()..sort())
          if (c.cells[x].kind == kind && !beside.test(c, x)) x,
      ];
      if (on.isNotEmpty && on.length <= _onAtMost) {
        for (final x in on) {
          extra.add(words.hintOnNotBeside(c, x, kind, mode));
        }
      }
    }
    if (extra.isEmpty) return s;
    return s.withText('${s.marked} ${extra.join(' ')}');
  }

  /// The count a counting step citing [index] shows on the one area it
  /// lights ([lit]), as the walk has shown everybody before the step
  /// (batch 9, owner 2026-12-11: "2 of 2" on the area's tab): the people
  /// the statement or rule counts who can be nowhere else, over the number
  /// it names. For the find's rule (the find and exactly one person), "with
  /// exactly N others" and "alone with", and a count of an area; null for
  /// anything else, and when the step lights no area or several.
  StepCount? _count(int? index, Set<int> lit) {
    if (index == null || lit.length != 1) return null;
    final area = lit.first;
    bool Function(int q) counts;
    int need;
    if (index == silentRule) {
      counts = (int q) => q != c.silent;
      need = 1;
    } else if (index >= 0) {
      switch (c.clues[index]) {
        case Others(:final subject, :final who, :final count):
          counts = (int q) => q != subject && who.matches(c.people[q]);
          need = count;
        case AloneWith(:final subject, :final others):
          counts = (int q) => q != subject;
          need = others.length;
        case Count(:final InArea test, :final count)
            when test.areas.length == 1 && test.areas.first == area:
          counts = (int q) => true;
          need = count;
        default:
          return null;
      }
    } else {
      return null;
    }
    var have = 0;
    for (var q = 0; q < c.people.length; q++) {
      if (!counts(q)) continue;
      final shown = q == p ? marks : seen[q];
      if (shown.isNotEmpty && shown.every((int x) => c.cells[x].area == area)) {
        have++;
      }
    }
    return StepCount(area, have, need);
  }

  /// What counting step [s], which takes [pairs] away, rests on, when it
  /// is that only [p] and as many others as the count needs can still be
  /// on the kind it counts: "Only **Frosty** can still be on a **log**."
  /// (owner, 2026-12-09, R12 a, GEN-068: "Counting the stocking, exactly
  /// 1 was on a log." went straight to "Column 2, row 8 has no log, so
  /// Frosty cannot be there."). Read from what the walk has shown so far;
  /// null for any other step.
  String? _premise(LogicStep s, List<(int, int)> pairs) {
    final i = s.clue;
    if (s.technique != Technique.counting || i == null || i < 0) return null;
    final clue = c.clues[i];
    if (clue is! Count) return null;
    final test = clue.test;
    if (test is! OnKind) return null;
    final mine = <int>[
      for (final (q, x) in pairs)
        if (q == p) x,
    ];
    if (mine.isEmpty || mine.any((int x) => test.test(c, x))) return null;
    final can = <int>[
      for (var q = 0; q < c.people.length; q++)
        if ((q == p ? marks : seen[q]).any((int x) => test.test(c, x))) q,
    ];
    if (can.length != clue.count || !can.contains(p)) return null;
    return words.hintOnlyCanBeOn(c, can, test.kind, mode);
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
/// away is put together. Public for its test: since consecutive uses of a
/// statement are merged before (R13 a, 2026-12-09) the walks of the packs
/// rarely reach it.
List<WalkStep> oncePerSentence(List<WalkStep> steps) {
  final out = <WalkStep>[];
  for (final s in steps) {
    // Two group steps stay two: each rests on its own group (GEN-052).
    if (out.isEmpty ||
        out.last.text != s.text ||
        s.technique == Technique.subset) {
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
        text: a.marked,
        cause: a.cause,
        before: a.before,
        removed: <int>{...a.removed, ...s.removed},
        clue: a.clue,
        lines: <(int, bool, int)>{...a.lines, ...s.lines}.toList(),
        objects: <int>{...a.objects, ...s.objects},
        // The marks of others as they were before the first of the two
        // (GEN-052: never fewer than the walk has shown).
        others: <int, Set<int>>{
          for (final e in s.others.entries)
            e.key: <int>{...e.value, ...?a.gone[e.key]},
          ...a.others,
        },
        gone: gone,
        squares: <int>{...a.squares, ...s.squares},
        areas: <int>{...a.areas, ...s.areas},
        spot: a.spot ?? s.spot,
        technique: a.technique,
        premise: a.premise ?? s.premise,
        term: a.term ?? s.term,
        group: a.group.isEmpty ? s.group : a.group,
        count: a.count ?? s.count,
        chainOf: a.chainOf ?? s.chainOf,
        chain: a.chainOf != null ? a.chain : s.chain,
        chainCut: a.chainOf != null ? a.chainCut : s.chainCut,
      ),
    );
  }
  return out;
}

/// The most squares a step names one by one (GEN-068): beyond that the
/// struck marks say it better than a list.
const _namedAtMost = 3;

/// The most squares on an object a step says are not beside it (GEN-068).
const _onAtMost = 2;

/// The kind a test says "beside" of (plain, not "on exactly n sides").
int? _besideOf(CellTest test) => switch (test) {
  Not(:final CellTest inner) => _besideOf(inner),
  BesideKind(:final int kind, exactly: null) => kind,
  _ => null,
};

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

/// The areas a statement names: lit with a step that cites it (2026-12-02,
/// TODO 186: More people were in the Bridge than in the Cabin and the
/// false statement of a liar case lit nothing).
Set<int> _clueAreas(Clue clue) => switch (clue) {
  More(:final int more, :final int fewer) => <int>{more, fewer},
  Negated(:final Clue inner) => _clueAreas(inner),
  _ => switch (_testOf(clue)) {
    final CellTest test => _areasOf(test),
    null => const <int>{},
  },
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
