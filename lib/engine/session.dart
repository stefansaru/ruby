/// One play-through of a case: where the player has put people so far,
/// who is selected, what a tap does, which placements clash, how each
/// statement stands, whether the case is solved, and what a hint would
/// say. Pure Dart; the screen only draws what this reports.
library;

import 'atoms.dart';
import 'clue.dart';
import 'logic_solver.dart';
import 'model.dart';
import 'story.dart' show Mode;
import 'wording.dart' show markedSolved;
import 'wrong_square.dart' show placedRight;

/// What the placements so far say about one statement: nothing yet, it
/// fits, or it cannot be true as things stand.
enum ClueMark { open, met, broken }

/// What a tap on a square did.
enum TapOutcome {
  /// The selected person now stands on the square.
  placed,

  /// The person standing there was lifted off and is now selected.
  lifted,

  /// The square cannot hold a person; nothing changed.
  refused,

  /// The case is solved; the board no longer changes.
  ignored,
}

/// What to tell a player who asks for help.
class Hint {
  const Hint(
    this.person,
    this.cell, {
    required this.wrong,
    this.because = const <LogicStep>[],
    this.steps = const <LogicStep>[],
    this.lie,
  });
  final int person;
  final int cell;

  /// The solver's steps that ruled out squares for [person], in order:
  /// why only [cell] is left. Empty for a wrong placement.
  final List<LogicStep> because;

  /// Every step the solver took before it could place [person], in
  /// order: [because] and the steps about other people those rest on.
  /// The walk of a hint is told from these (hint_story.dart).
  final List<LogicStep> steps;

  /// True: the person is on [cell] and was not there. False: the person
  /// can now be worked out and belongs on [cell].
  final bool wrong;

  /// In a liar case, the index of the false statement the steps rest on
  /// ([LogicResult.lie]).
  final int? lie;
}

/// The board as it was before one action of the player's: where everyone
/// stood, the player's crosses and who was selected ([CaseSession.undo]).
class _Board {
  _Board(CaseSession s)
    : pos = List<int>.of(s.pos),
      notes = Set<int>.of(s._notes),
      selected = s._selected;
  _Board._of(this.pos, this.notes, this.selected);
  final List<int> pos;
  final Set<int> notes;
  final int selected;

  bool sameAs(CaseSession s) =>
      _sameList(pos, s.pos) &&
      notes.length == s._notes.length &&
      notes.containsAll(s._notes);

  static bool _sameList(List<int> a, List<int> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// A board and its undo history, as [CaseSession.snapshot] took them.
class SessionSnapshot {
  SessionSnapshot._(this._board, this._history);
  final _Board _board;
  final List<_Board> _history;

  /// Where everyone stood: person to square, -1 when not placed.
  List<int> get pos => List<int>.unmodifiable(_board.pos);
}

class CaseSession {
  /// Throws an [ArgumentError] for a case without a certified solution of
  /// one square per person: a played case always has one, and [solved],
  /// [misplaced] and [hint] read it. (Until 2026-12-01 an assert, which a
  /// release build drops.)
  CaseSession(this.c) : pos = List<int>.filled(c.people.length, -1) {
    final answer = c.solution;
    if (answer == null) {
      throw ArgumentError.value(c.id, 'c', 'has no certified solution');
    }
    c.checkPlacement(answer);
  }

  final CaseDef c;

  /// Person to square, -1 while not placed.
  final List<int> pos;

  /// The person the next tap on an empty square places.
  int get selected => _selected;
  int _selected = 0;

  // The pieces of each statement, made once: [markOf] runs on every frame.
  final Map<Clue, Atoms> _pieces = Map<Clue, Atoms>.identity();

  // The last hint and the placements it was worked out for.
  Hint? _hint;
  String? _hintFor;

  /// The person standing on [cell], or -1.
  int personAt(int cell) => cell < 0 ? -1 : pos.indexOf(cell);

  void select(int person) {
    RangeError.checkValidIndex(person, pos, 'person');
    _selected = person;
  }

  /// The next person to place: suspects in order, the silent piece last
  /// (GEN-031). -1 when everyone is placed.
  int get nextWaiting {
    for (var p = 0; p < pos.length; p++) {
      if (p != c.silent && pos[p] < 0) return p;
    }
    return pos[c.silent] < 0 ? c.silent : -1;
  }

  /// A tap on [cell]. A person standing there is lifted and selected,
  /// whoever was selected: nobody is ever replaced by a tap. Otherwise
  /// the selected person is put there; when that is their square the
  /// next waiting person is selected, and when it is not the selection
  /// stays on them, so that the player sees the mistake where they made
  /// it (owner, 2026-12-01; APP-GAM-015). Once the case is solved taps
  /// change nothing.
  TapOutcome tap(int cell) => _action(() => _tap(cell));

  TapOutcome _tap(int cell) {
    if (complete && solved) return TapOutcome.ignored;
    final there = personAt(cell);
    if (there >= 0) {
      remove(there);
      _selected = there;
      return TapOutcome.lifted;
    }
    if (!place(_selected, cell)) return TapOutcome.refused;
    if (misplaced(_selected)) return TapOutcome.placed;
    final forced = oneSquareLeft;
    final next = forced >= 0 ? forced : nextWaiting;
    if (next >= 0) _selected = next;
    return TapOutcome.placed;
  }

  /// The squares the board itself leaves open to a piece not yet placed
  /// (APP-GAM-019): a square someone can be on, with nobody on it, not
  /// crossed by the player ([notes]), and in no row or column of anybody
  /// placed (nor, in a no-touch case, touching them: the board crosses
  /// those too). Read from the board alone: never the statements, the
  /// rules of the case or the solution, so it gives nothing away.
  Set<int> get boardOpenSquares {
    final placed = <int>[
      for (final at in pos)
        if (at >= 0) at,
    ];
    return <int>{
      for (var x = 0; x < c.cells.length; x++)
        if (c.canOccupy(x) &&
            !placed.contains(x) &&
            !_notes.contains(x) &&
            !placed.any((int y) => c.clash(x, y)))
          x,
    };
  }

  /// The person a placement moves the selection to because only one
  /// square is left for them (owner, 2026-12-12, APP-GAM-019: "After a
  /// placement, when another person has only one square left, counted
  /// only from what the board shows ... the game moves to that person
  /// next"): the first person in the list's order who is not placed, when
  /// the board leaves exactly one square open ([boardOpenSquares]); -1
  /// when it leaves none or several, or nobody waits. The board offers the
  /// same squares to everyone waiting, so a person has one square left
  /// exactly when the board has one.
  int get oneSquareLeft {
    final waiting = pos.indexOf(-1);
    if (waiting < 0) return -1;
    return boardOpenSquares.length == 1 ? waiting : -1;
  }

  /// Puts [person] on [cell]. Refused (returns false) when the square
  /// cannot hold a person or someone else is standing on it: nobody is
  /// ever pushed off by a placement. Clashes with other people are
  /// allowed and reported by [conflicts], so the player can see a mistake
  /// instead of being stopped by it.
  bool place(int person, int cell) {
    RangeError.checkValidIndex(person, pos, 'person');
    return _action(() {
      if (cell < 0 || cell >= c.cells.length || !c.canOccupy(cell)) {
        return false;
      }
      final there = personAt(cell);
      if (there >= 0 && there != person) return false;
      pos[person] = cell;
      // A cross of the player's never stops a placement: the piece takes
      // the square, and the cross goes (and comes back with an undo).
      _notes.remove(cell);
      return true;
    });
  }

  // The undo history (owner, 2026-12-02: "should have an undo button for
  // this kind of situation, or when adding different characters and you
  // want to undo"; APP-GAM-005). One board per action of the player's,
  // the one from before it; no limit within a case. A board is a few
  // dozen numbers, so a whole copy is kept rather than a recipe to undo.
  final List<_Board> _history = <_Board>[];

  // How deep inside an action the session is: an action made of others
  // (a tap that lifts and places, a stroke of crosses) is one step.
  int _depth = 0;

  // The board before the stroke of crosses under way, or null.
  _Board? _strokeFrom;

  /// Runs [act] as one action of the player's: when it changes the board,
  /// the board from before it goes on the history. Inside another action
  /// or a stroke it is part of that one.
  T _action<T>(T Function() act) {
    if (_depth > 0 || _strokeFrom != null) return act();
    final before = _Board(this);
    _depth++;
    try {
      return act();
    } finally {
      _depth--;
      if (!before.sameAs(this)) _history.add(before);
    }
  }

  /// True when there is an action to undo. Never once the case is solved:
  /// the board no longer changes then, as with a tap (Start again still
  /// clears it, and that can be undone).
  bool get canUndo => _history.isNotEmpty && !(complete && solved);

  /// Takes back the last action of the player's: a placement, a lift, a
  /// cross put on or taken off, a whole stroke of crosses, or Start again.
  /// The board, the crosses and the selection are as they were before it.
  /// False when there is nothing to undo ([canUndo]).
  bool undo() {
    endNotes();
    if (!canUndo) return false;
    final back = _history.removeLast();
    pos.setAll(0, back.pos);
    _notes
      ..clear()
      ..addAll(back.notes);
    _selected = back.selected;
    return true;
  }

  /// The squares the player has crossed out with a long press: their own
  /// note that nobody goes there (owner, 2026-12-01; APP-GAM-017). Only a
  /// note: no rule reads it, it never blocks a placement, and the game's
  /// own crosses ([crossedOut]) are worked out apart from it.
  Set<int> get notes => Set<int>.unmodifiable(_notes);
  final Set<int> _notes = <int>{};

  /// A long press on [cell]: crosses it, or takes the player's cross
  /// away. Only an empty square that takes a cross ([CaseDef.takesCross])
  /// can be crossed: one a person could stand on, or the water of a Cats
  /// case (owner, 2026-12-07, problem 120, "X on water too"); anything
  /// else is ignored (returns false). Once the case is solved nothing
  /// changes, as with a tap.
  bool toggleNote(int cell) => _action(() {
    if (complete && solved) return false;
    if (_notes.remove(cell)) return true;
    return _cross(cell);
  });

  /// Crosses [cell] when it takes a cross: empty, and a square a person
  /// could stand on or the water of a Cats case ([CaseDef.takesCross]).
  bool _cross(int cell) {
    if (cell < 0 || cell >= c.cells.length || !c.takesCross(cell)) {
      return false;
    }
    if (personAt(cell) >= 0) return false;
    return _notes.add(cell);
  }

  /// What the stroke of crosses under way does to each square it passes:
  /// crosses it (true), takes its cross away (false), or null when no
  /// stroke is under way.
  bool? get stroke => _strokeFrom == null ? null : _strokeCrosses;
  bool _strokeCrosses = true;

  /// A press held on [cell] starts a stroke of crosses (owner, 2026-12-02:
  /// "press and hold for 'X' marking, you can drag to add 'x's";
  /// APP-GAM-017). On a square without the player's cross it crosses it,
  /// and every empty square the finger then passes is crossed; on a square
  /// with one it takes it away, and the stroke takes away every cross it
  /// passes. The whole stroke is one action for [undo].
  ///
  /// False, and no stroke, when the case is solved or [cell] takes no
  /// cross (a piece stands there, or nobody can).
  bool startNotes(int cell) {
    endNotes();
    if (complete && solved) return false;
    final before = _Board(this);
    if (_notes.remove(cell)) {
      _strokeCrosses = false;
    } else if (_cross(cell)) {
      _strokeCrosses = true;
    } else {
      return false;
    }
    _strokeFrom = before;
    return true;
  }

  /// The finger of a stroke passed over [cell]: crossed or uncrossed as
  /// the stroke began ([startNotes]). True when the square changed; false
  /// when it already was so, takes no cross, or no stroke is under way.
  bool strokeNote(int cell) {
    if (_strokeFrom == null) return false;
    return _strokeCrosses ? _cross(cell) : _notes.remove(cell);
  }

  /// The finger came up: the stroke is over, and goes on the history as
  /// one action. Nothing when no stroke is under way.
  void endNotes() {
    final from = _strokeFrom;
    if (from == null) return;
    _strokeFrom = null;
    if (!from.sameAs(this)) _history.add(from);
  }

  /// Lifts [person] off the board; nothing changes when they are not on it.
  void remove(int person) {
    RangeError.checkValidIndex(person, pos, 'person');
    _action(() => pos[person] = -1);
  }

  /// The board now, with its undo history: what [restore] puts back. A
  /// lesson keeps one per step, so that its Previous button shows the step
  /// before as it was (owner, 2026-12-03; APP-GAM-008).
  SessionSnapshot snapshot() {
    endNotes();
    return SessionSnapshot._(_Board(this), List<_Board>.of(_history));
  }

  /// Puts back the board, the crosses, the selection and the undo history
  /// of [snapshot]. The snapshot must be of this session's case.
  void restore(SessionSnapshot snapshot) {
    endNotes();
    final board = snapshot._board;
    pos.setAll(0, board.pos);
    _notes
      ..clear()
      ..addAll(board.notes);
    _selected = board.selected;
    _history
      ..clear()
      ..addAll(snapshot._history);
  }

  /// How many boards of the undo history [toSaved] keeps, the latest:
  /// enough to go back a good way after coming back to a case, and a
  /// saved case stays a few kilobytes at most (2026-12-13, TODO 81).
  static const int savedHistory = 50;

  /// The board as text to keep on the device while the case is left
  /// half done (owner, 2026-12-12, bravo; APP-GAM-012): where everyone
  /// stands, the player's crosses, who is selected, and the last
  /// [savedHistory] boards of the undo history. [fingerprint] names the
  /// case it was made on ([caseFingerprint]); [resume] refuses the text on
  /// any other. A stroke of crosses under way is kept as if it had ended,
  /// and is not ended by this.
  ///
  /// The text: `1|fingerprint|board|board...`, the board now first, then
  /// the history oldest first; a board is `pos;crosses;selected`, numbers
  /// joined by commas.
  String toSaved(String fingerprint) {
    String board(List<int> at, Iterable<int> crosses, int selected) =>
        '${at.join(',')};${(crosses.toList()..sort()).join(',')};$selected';
    final history = <_Board>[
      ..._history,
      if (_strokeFrom case final _Board from when !from.sameAs(this)) from,
    ];
    final kept = history.length > savedHistory
        ? history.sublist(history.length - savedHistory)
        : history;
    return <String>[
      '$_savedVersion',
      fingerprint,
      board(pos, _notes, _selected),
      for (final b in kept) board(b.pos, b.notes, b.selected),
    ].join('|');
  }

  static const int _savedVersion = 1;

  /// Puts back the board [saved] holds ([toSaved]) and returns true; or
  /// returns false and changes nothing when there is nothing to put back:
  /// no text, text of another version or of another case ([fingerprint]
  /// differs: the packs were made again since), or anything that does
  /// not fit this case (a square nobody can stand on, two people on one
  /// square, a cross where none can go, a person who is not there, a
  /// solved board). It never throws, whatever the text.
  bool resume(String? saved, String fingerprint) {
    if (saved == null) return false;
    final parts = saved.split('|');
    if (parts.length < 3 ||
        parts[0] != '$_savedVersion' ||
        parts[1] != fingerprint) {
      return false;
    }
    final boards = <_Board>[];
    for (final text in parts.skip(2)) {
      final b = _readBoard(text);
      if (b == null) return false;
      boards.add(b);
    }
    final now = boards.first;
    if (_sameAnswer(now.pos)) return false;
    endNotes();
    pos.setAll(0, now.pos);
    _notes
      ..clear()
      ..addAll(now.notes);
    _selected = now.selected;
    _history
      ..clear()
      ..addAll(boards.skip(1));
    return true;
  }

  bool _sameAnswer(List<int> at) {
    final answer = c.solution!;
    for (var p = 0; p < at.length; p++) {
      if (at[p] != answer[p]) return false;
    }
    return true;
  }

  /// One board of [toSaved]'s text, or null when it does not fit the case.
  _Board? _readBoard(String text) {
    final fields = text.split(';');
    if (fields.length != 3) return null;
    List<int>? numbers(String s) {
      if (s.isEmpty) return <int>[];
      final out = <int>[];
      for (final n in s.split(',')) {
        final v = int.tryParse(n);
        if (v == null) return null;
        out.add(v);
      }
      return out;
    }

    final at = numbers(fields[0]);
    final crosses = numbers(fields[1]);
    final selected = int.tryParse(fields[2]);
    if (at == null || crosses == null || selected == null) return null;
    if (at.length != pos.length || selected < 0 || selected >= pos.length) {
      return null;
    }
    final taken = <int>{};
    for (final x in at) {
      if (x == -1) continue;
      if (x < 0 || x >= c.cells.length || !c.canOccupy(x) || !taken.add(x)) {
        return null;
      }
    }
    final crossed = <int>{};
    for (final x in crosses) {
      if (x < 0 ||
          x >= c.cells.length ||
          !c.takesCross(x) ||
          taken.contains(x) ||
          !crossed.add(x)) {
        return null;
      }
    }
    return _Board._of(at, crossed, selected);
  }

  /// Back to an empty board, the first suspect selected, and none of the
  /// player's crosses ([notes]). It is one action, and [undo] brings the
  /// board back (owner, 2026-12-02).
  void clear() {
    endNotes();
    _action(() {
      pos.fillRange(0, pos.length, -1);
      _notes.clear();
      _selected = nextWaiting;
    });
  }

  /// The extra statements of [person], in the order they are revealed.
  List<Clue> extrasOf(int person) => <Clue>[
    for (final Clue x in c.extras)
      if (x.subject == person) x,
  ];

  /// What [person]'s card shows: their statements, then the first [shown]
  /// of their extras. Empty for the silent piece, which says nothing.
  List<Clue> statementsOf(int person, {int shown = 0}) => <Clue>[
    for (final Clue x in c.clues)
      if (x.subject == person) x,
    ...extrasOf(person).take(shown < 0 ? 0 : shown),
  ];

  /// True when [person] is placed and not on their square of the
  /// certified solution. Their card then says "Incorrectly placed" and is
  /// not dimmed like a card that is done (owner, 2026-12-01).
  bool misplaced(int person) {
    RangeError.checkValidIndex(person, pos, 'person');
    return pos[person] >= 0 && c.solution![person] != pos[person];
  }

  /// True when [person] stands on a square that every statement on their
  /// card allows (each has its tick, none is still open) and that is
  /// still not their square. The card then says so: all ticks and a wrong
  /// square looked like "done" (owner, 2026-12-01). [shown] is how many of
  /// their extra statements are open.
  bool fitsButMisplaced(int person, {int shown = 0}) {
    final at = pos[person];
    if (at < 0 || person == c.silent || c.solution![person] == at) {
      return false;
    }
    final mine = statementsOf(person, shown: shown);
    return mine.isNotEmpty && mine.every((Clue x) => markOf(x) == ClueMark.met);
  }

  /// How [clue] stands against the placements so far (GEN-036).
  ///
  /// - Open while its speaker is not placed, and while someone it names
  ///   (the other one of "above Cora", the company of "alone with Ben")
  ///   is not placed: it cannot be judged without them.
  /// - Broken as soon as the people placed contradict it whoever else
  ///   comes: a cross is final while those people stay.
  /// - Met when it holds among the people placed, the others left out
  ///   (owner, 2026-12-01: "Tick this kind of checks considering only the
  ///   characters placed on the grid. A tick can turn into a cross
  ///   later"). "She was the only person beside a chair" is ticked while
  ///   nobody else placed is beside a chair. A general statement (no
  ///   speaker) is ticked only once someone it speaks of is placed.
  /// - On a full board: [Clue.holds].
  ClueMark markOf(Clue clue) {
    final speaker = clue.subject;
    if (speaker != null && pos[speaker] < 0) return ClueMark.open;
    if (complete) {
      return clue.holds(c, pos) ? ClueMark.met : ClueMark.broken;
    }
    final pieces = _pieces.putIfAbsent(
      clue,
      () => Atoms(c, <Clue>[clue], rules: false),
    );
    for (final a in pieces.unary) {
      if (pos[a.person] >= 0 && !a.test.test(c, pos[a.person])) {
        return ClueMark.broken;
      }
    }
    for (final a in pieces.binary) {
      if (pos[a.p] >= 0 && pos[a.q] >= 0 && !a.ok(pos[a.p], pos[a.q])) {
        return ClueMark.broken;
      }
    }
    // A count is broken when it is already passed, or can no longer be
    // reached with everybody still waiting.
    for (final a in pieces.counts) {
      final (so, most) = _between(a.people, (int x) => a.test.test(c, x));
      if (so > a.n || most < a.n) return ClueMark.broken;
    }
    for (final a in pieces.others) {
      final area = c.cells[pos[a.subject]].area;
      final (so, most) = _between(a.people, (int x) => c.cells[x].area == area);
      if (so > a.n || most < a.n) return ClueMark.broken;
    }
    if (clue case More(:final more, :final fewer)) {
      final (_, mostInMore) = _between(<int>[
        for (var p = 0; p < pos.length; p++) p,
      ], (int x) => c.cells[x].area == more);
      if (mostInMore <= _placedIn(fewer)) return ClueMark.broken;
    }
    return _holdsAmongPlaced(clue) ? ClueMark.met : ClueMark.open;
  }

  bool _placed(int p) => pos[p] >= 0;

  /// Of [people], how many placed stand on a square passing [test], and
  /// how many could at most once everybody waiting is placed.
  (int, int) _between(List<int> people, bool Function(int) test) {
    var so = 0;
    var waiting = 0;
    for (final p in people) {
      if (!_placed(p)) {
        waiting++;
      } else if (test(pos[p])) {
        so++;
      }
    }
    return (so, so + waiting);
  }

  int _placedIn(int area) =>
      pos.where((int x) => x >= 0 && c.cells[x].area == area).length;

  /// True when [clue], which no placed person contradicts, holds among
  /// the people placed: everyone it names is placed, and a count it makes
  /// of the placed people is reached.
  bool _holdsAmongPlaced(Clue clue) => switch (clue) {
    // Only the speaker, or the speaker against everyone placed.
    Is() || Alone() || OnlyOne() || AllOthers() => true,
    Rel(:final other) => _placed(other),
    AloneWith(:final others) => others.every(_placed),
    Others(:final subject, :final who, :final count) =>
      _between(<int>[
            for (var p = 0; p < pos.length; p++)
              if (p != subject && who.matches(c.people[p])) p,
          ], (int x) => c.cells[x].area == c.cells[pos[subject]].area).$1 ==
          count,
    Count(:final test, :final count) =>
      pos.any((int x) => x >= 0) &&
          pos.where((int x) => x >= 0 && test.test(c, x)).length == count,
    Group(:final who) => <int>[
      for (var p = 0; p < pos.length; p++)
        if (who.matches(c.people[p])) p,
    ].any(_placed),
    // Never stored in a case (a liar's statement is shown as said); only
    // the denial of a relation is judged before the board is full.
    Negated(:final inner) => inner is Rel && _placed(inner.other),
    More(:final more, :final fewer) => _placedIn(more) > _placedIn(fewer),
  };

  /// TRANSITION (2026-12-02): the old name of [silentMark]; removed when no
  /// file outside lib/engine reads it.
  ClueMark get victimMark => silentMark;

  /// How the rule "exactly one person is in the silent piece's area"
  /// stands: like a statement, judged among the people placed (GEN-036):
  /// met while exactly one placed person shares its area, broken once two
  /// do, and on a full board when nobody does.
  ClueMark get silentMark {
    final v = c.silent;
    if (pos[v] < 0) return ClueMark.open;
    final area = c.cells[pos[v]].area;
    var company = 0;
    for (var p = 0; p < pos.length; p++) {
      if (p != v && pos[p] >= 0 && c.cells[pos[p]].area == area) company++;
    }
    if (company > 1) return ClueMark.broken;
    if (company == 1) return ClueMark.met;
    return complete ? ClueMark.broken : ClueMark.open;
  }

  /// Everyone who shares a row or column with someone else, or touches
  /// someone in a no-touch case.
  Set<int> get conflicts {
    final out = <int>{};
    for (var p = 0; p < pos.length; p++) {
      if (pos[p] < 0) continue;
      for (var q = 0; q < p; q++) {
        if (pos[q] < 0) continue;
        if (c.clash(pos[p], pos[q])) {
          out
            ..add(p)
            ..add(q);
        }
      }
    }
    return out;
  }

  /// The empty squares nobody can be put on any more: those in the row or
  /// column of someone placed on their own square (and, in a no-touch
  /// case, those touching them). The view marks them with a cross. The
  /// water of a Cats case is crossed like any other square of a taken row
  /// or column ([CaseDef.takesCross]; owner, 2026-12-07, problem 120: "The
  /// x's should be shown normally because they help you to narrow down the
  /// missing thing", ruled "X on water too"); from 2026-12-05 (problem 97)
  /// until then it never was.
  ///
  /// Someone on a wrong square crosses nothing out: their row and column
  /// are in fact free, and a cross there would mislead. It gives nothing
  /// away, since a wrong piece is shown red at once (APP-GAM-015,
  /// 2026-12-01).
  Set<int> get crossedOut {
    final right = <int>[
      for (var p = 0; p < pos.length; p++)
        if (pos[p] >= 0 && !misplaced(p)) pos[p],
    ];
    return <int>{
      for (var x = 0; x < c.cells.length; x++)
        if (c.takesCross(x) &&
            !pos.contains(x) &&
            right.any((int y) => c.clash(x, y)))
          x,
    };
  }

  bool get complete => !pos.contains(-1);

  /// True when nobody is on the board: Start again has nothing to take
  /// off, so it does not ask first (APP-GAM-005).
  bool get empty => pos.every((int at) => at < 0);

  /// The one piece that is not placed yet when everybody else is, and is
  /// on their own square: the piece the last square is for. Normally the
  /// silent one (the ruby, the mouse, what is lost), which goes last,
  /// but the rule is general. -1 when two or more wait, when nobody
  /// waits, or when anybody on the board is on a wrong square.
  int get lastPiece {
    var left = -1;
    for (var p = 0; p < pos.length; p++) {
      if (pos[p] < 0) {
        if (left >= 0) return -1;
        left = p;
      } else if (misplaced(p)) {
        return -1;
      }
    }
    return left;
  }

  /// The square the magnifying glass may be shown over (owner,
  /// 2026-12-01; APP-GAM-016): the only square left for [lastPiece], or
  /// -1 when there is no such piece or more than one square is still
  /// open to it.
  ///
  /// "Left" is what the board itself shows: a square that can hold
  /// somebody, is free and is not crossed out. Only when exactly one such
  /// square remains, and it is the piece's square of the certified
  /// solution, is it named: the glass points at what the player can
  /// already see, and never gives a square away.
  int get lastSquare {
    final piece = lastPiece;
    if (piece < 0) return -1;
    final crossed = crossedOut;
    var only = -1;
    for (var x = 0; x < c.cells.length; x++) {
      if (!c.canOccupy(x) || pos.contains(x) || crossed.contains(x)) continue;
      if (only >= 0) return -1;
      only = x;
    }
    return only == c.solution![piece] ? only : -1;
  }

  /// Everyone is where the certified solution puts them. A shipped case
  /// has one solution, so this is the same as "obeys every clue".
  bool get solved {
    final answer = c.solution!;
    for (var p = 0; p < pos.length; p++) {
      if (pos[p] != answer[p]) return false;
    }
    return true;
  }

  /// The line of the solved card in [mode], with its links ("**Anna**
  /// found the ruby in the **Kitchen**."): the board as the player left it,
  /// which is the certified solution; null while the case is not solved.
  /// The session says it and the card draws it (TODO 156; owner,
  /// 2026-12-11, night, batch 10: "move both decisions into the engine";
  /// until then the case screen read the case's solution itself).
  String? solvedLine(Mode mode) =>
      complete && solved ? markedSolved(c, pos, mode) : null;

  /// The answer of the certified solution: who found the silent
  /// piece.
  int get answer => c.answerIn(c.solution!);

  /// TRANSITION (2026-12-02): the old name of [answer]; removed when no
  /// file outside lib/engine reads it.
  int get murderer => answer;

  /// A wrong placement if there is one, otherwise the next person the
  /// logic solver can place from here, with the steps that explain it.
  /// The silent piece comes last (GEN-031). Null when the case is solved.
  ///
  /// The answer is worked out once per board: asking again without
  /// moving anyone returns the same hint without solving again.
  Hint? hint() {
    final board = pos.join(',');
    if (_hintFor != board) {
      _hint = _workOutHint();
      _hintFor = board;
    }
    return _hint;
  }

  /// Every square [person] can still be on, read from the board as it
  /// stands: the people placed right, the rows and columns they take, the
  /// person's own statements and the case's rules ([openSquares]; owner,
  /// 2026-12-11, batch 9: a long press on a person's card). The person's
  /// own piece, placed or not, is not counted. Nothing is followed further:
  /// it is the first picture of a hint, for anyone, on request.
  Set<int> openSquaresOf(int person) =>
      openSquares(c, placedRight(c, pos), person);

  Hint? _workOutHint() {
    final answer = c.solution!;
    for (var p = 0; p < pos.length; p++) {
      if (pos[p] >= 0 && pos[p] != answer[p]) {
        return Hint(p, pos[p], wrong: true);
      }
    }
    if (complete) return null;
    // Everything placed is right, so the solver may build on it.
    final fixed = <int, int>{
      for (var p = 0; p < pos.length; p++)
        if (pos[p] >= 0) p: pos[p],
    };
    final solving = solveLogic(c, fixed: fixed);
    final steps = solving.steps;
    for (var i = 0; i < steps.length; i++) {
      final step = steps[i];
      final p = step.person;
      final square = step.placed;
      if (step.technique != Technique.single ||
          p == null ||
          square == null ||
          pos[p] >= 0) {
        continue;
      }
      return Hint(
        p,
        // The solver's own square, not a look-up of the stored answer.
        square,
        wrong: false,
        lie: solving.lie,
        steps: steps.sublist(0, i),
        because: <LogicStep>[
          for (final LogicStep s in steps.sublist(0, i))
            if (s.removed.any(((int, int) r) => r.$1 == p)) s,
        ],
      );
    }
    // The solver cannot go on from here. That never happens from the empty
    // board of a shipped case (GEN-014), and did from some boards of a
    // liar case until the split used the people placed (TODO 133,
    // `liarCandidates`; none of the packs of 2026-12-11): name the next
    // person from the stated answer so the player is never left without
    // help.
    final p = nextWaiting;
    return Hint(p, answer[p], wrong: false);
  }
}

/// A short name of the case text [text] for a saved board
/// ([CaseSession.toSaved]): the same text gives the same name on every
/// run and every device, and a case made again with any change gives
/// another, so that a board saved on the old case is never put on the new
/// one (APP-GAM-012). FNV-1a of 32 bits over the UTF-16 code units, in
/// hexadecimal.
String caseFingerprint(String text) {
  var h = 0x811c9dc5;
  for (final unit in text.codeUnits) {
    h = ((h ^ unit) * 0x01000193) & 0xffffffff;
  }
  return h.toRadixString(16).padLeft(8, '0');
}
