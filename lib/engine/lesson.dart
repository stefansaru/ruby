/// A tutorial lesson: one hand-written case and the walkthrough that leads
/// the player through it (docs/features/Tutorial.md). Pure Dart; the screen
/// only draws what a step says and reports what the player did.
library;

import 'case_text.dart';
import 'exact_solver.dart';
import 'hint_story.dart';
import 'lang/lang.dart';
import 'lesson_people.dart';
import 'logic_solver.dart';
import 'model.dart';
import 'session.dart';
import 'story.dart';

export 'lesson_people.dart';

/// What a step lights up while everything else is dimmed.
enum SpotKind {
  /// A whole grid.
  grid,

  /// Some squares, in the notation of the lesson's data ("B2": a letter
  /// for the column, a number for the row; no player reads it).
  squares,

  /// Every square of the area with this name.
  area,

  /// Every square of a row (by its number) or a column (by its letter in
  /// the notation of the lesson's data: "C" is column 3).
  row,
  column,

  /// The list of cards, one card, or the "+" on a card.
  cards,
  card,
  more,

  /// The buttons in the bar.
  hint,
  restart,

  /// The card with a hint or a notice. (The card of a solved case was a
  /// spot too until 2026-12-02; a lesson's end is its own now: one card.)
  message,

  /// The rule lines above the statements ("1 column stays empty.", behind a
  /// lightbulb since 2026-12-05),
  /// and the statements about everyone, above the cards (owner, 2026-12-03,
  /// problems 43 and 45: a step that speaks of them lights them).
  rules,
  general,
}

class Spot {
  const Spot.grid([this.grid = 0])
    : kind = SpotKind.grid,
      squares = const <String>[],
      name = '';
  const Spot.squares(this.squares)
    : kind = SpotKind.squares,
      name = '',
      grid = 0;
  const Spot.area(this.name)
    : kind = SpotKind.area,
      squares = const <String>[],
      grid = 0;

  /// [name] is the row's number: "2".
  const Spot.row(this.name, [this.grid = 0])
    : kind = SpotKind.row,
      squares = const <String>[];

  /// [name] is the column's letter: "C".
  const Spot.column(this.name, [this.grid = 0])
    : kind = SpotKind.column,
      squares = const <String>[];
  const Spot.cards()
    : kind = SpotKind.cards,
      squares = const <String>[],
      name = '',
      grid = 0;

  /// [name] is the person's letter in the everyday telling ("A", "V").
  const Spot.card(this.name)
    : kind = SpotKind.card,
      squares = const <String>[],
      grid = 0;
  const Spot.more(this.name)
    : kind = SpotKind.more,
      squares = const <String>[],
      grid = 0;
  const Spot.hint()
    : kind = SpotKind.hint,
      squares = const <String>[],
      name = '',
      grid = 0;
  const Spot.restart()
    : kind = SpotKind.restart,
      squares = const <String>[],
      name = '',
      grid = 0;
  const Spot.message()
    : kind = SpotKind.message,
      squares = const <String>[],
      name = '',
      grid = 0;
  const Spot.rules()
    : kind = SpotKind.rules,
      squares = const <String>[],
      name = '',
      grid = 0;
  const Spot.general()
    : kind = SpotKind.general,
      squares = const <String>[],
      name = '',
      grid = 0;

  final SpotKind kind;
  final List<String> squares;
  final String name;

  /// Which grid a whole-grid, row or column spot is on, from 0.
  final int grid;
}

/// What moves a step on.
enum Act {
  /// The player reads and taps Next.
  next,

  /// The player puts [LessonStep.person] on [LessonStep.square].
  place,

  /// The player taps [LessonStep.person] on the grid to lift them off.
  lift,

  /// The player taps the card of [LessonStep.person].
  select,

  /// The player taps the hint button, the start-again button, or the "+"
  /// on the card of [LessonStep.person].
  hint,
  restart,
  more,

  /// The player asks for the next step of the hint on the grid: the lamp
  /// again, or Next in the hint's bar. The step before it opened the hint.
  hintNext,
}

class LessonStep {
  /// Something to read. [spot] is lit; nothing can be tapped but Next.
  const LessonStep.say(this.title, this.text, {this.spot})
    : act = Act.next,
      person = '',
      square = '',
      wrong = false,
      tip = false;

  /// Something to read once the lesson is solved: not a step of the
  /// walkthrough but a line of the solved card, above "Next lesson"
  /// (owner, 2026-12-02: one card at the end; APP-GAM-008). Tips come
  /// after every step, and the step before them solves the case.
  const LessonStep.tip(this.title, this.text)
    : act = Act.next,
      spot = null,
      person = '',
      square = '',
      wrong = false,
      tip = true;

  /// The player places [person] on [square]. [wrong] marks a placement
  /// that is a mistake on purpose, to show what a mistake looks like; a
  /// later step lifts it.
  const LessonStep.place(
    this.title,
    this.text,
    this.person,
    this.square, {
    this.wrong = false,
  }) : act = Act.place,
       spot = null,
       tip = false;
  const LessonStep.lift(this.title, this.text, this.person)
    : act = Act.lift,
      spot = null,
      square = '',
      wrong = false,
      tip = false;
  const LessonStep.select(this.title, this.text, this.person)
    : act = Act.select,
      spot = null,
      square = '',
      wrong = false,
      tip = false;
  const LessonStep.hint(this.title, this.text)
    : act = Act.hint,
      spot = null,
      person = '',
      square = '',
      wrong = false,
      tip = false;
  const LessonStep.hintNext(this.title, this.text)
    : act = Act.hintNext,
      spot = null,
      person = '',
      square = '',
      wrong = false,
      tip = false;
  const LessonStep.restart(this.title, this.text)
    : act = Act.restart,
      spot = null,
      person = '',
      square = '',
      wrong = false,
      tip = false;
  const LessonStep.more(this.title, this.text, this.person)
    : act = Act.more,
      spot = null,
      square = '',
      wrong = false,
      tip = false;

  final String title;

  /// May hold `**bold**` and the placeholders of [lessonText].
  final String text;
  final Act act;
  final Spot? spot;

  /// The person's letter in the everyday telling: "A" is the first
  /// suspect, "V" the silent piece.
  final String person;
  final String square;
  final bool wrong;

  /// A line of the solved card, not a step of the walkthrough
  /// ([LessonStep.tip]).
  final bool tip;
}

class Lesson {
  const Lesson({
    required this.teaches,
    required this.text,
    required this.steps,
    this.atChristmas = true,
  });

  /// One line for the list: what the lesson is about.
  final String teaches;

  /// The case, in the text format, told with everyday people.
  final String text;

  /// The steps of the walkthrough, then the tips of the solved card.
  final List<LessonStep> steps;

  /// The steps the walkthrough leads through, in order: [steps] without
  /// the tips.
  List<LessonStep> get walk => <LessonStep>[
    for (final s in steps)
      if (!s.tip) s,
  ];

  /// What the solved card says under the solution, in order.
  List<LessonStep> get tips => <LessonStep>[
    for (final s in steps)
      if (s.tip) s,
  ];

  /// False for a lesson about men, women, hats or glasses: the Christmas
  /// cast has none of them in a statement (GEN-042).
  final bool atChristmas;
}

/// The squares a spot lights, empty for a spot that is not on a grid.
/// Null when the spot names something the case does not have.
List<int>? spotSquares(CaseDef c, Spot spot) {
  if (spot.grid < 0 || spot.grid >= c.grids.length) return null;
  bool Function(Cell) pick;
  switch (spot.kind) {
    case SpotKind.grid:
      pick = (Cell x) => x.grid == spot.grid;
    case SpotKind.squares:
      final cells = <int>[for (final s in spot.squares) lessonSquare(c, s)];
      return cells.contains(-1) || cells.isEmpty ? null : cells;
    case SpotKind.area:
      final area = c.areas.indexWhere((AreaDef a) => a.name == spot.name);
      if (area < 0) return null;
      pick = (Cell x) => x.area == area;
    case SpotKind.row:
      final row = (int.tryParse(spot.name) ?? 0) - 1;
      if (row < 0 || row >= c.grids[spot.grid].rows) return null;
      pick = (Cell x) => x.grid == spot.grid && x.row == row;
    case SpotKind.column:
      final col = spot.name.isEmpty ? -1 : spot.name.codeUnitAt(0) - 65;
      if (col < 0 || col >= c.grids[spot.grid].cols) return null;
      pick = (Cell x) => x.grid == spot.grid && x.col == col;
    case SpotKind.card:
    case SpotKind.more:
      return lessonPerson(c, spot.name) < 0 ? null : const <int>[];
    case SpotKind.cards:
    case SpotKind.hint:
    case SpotKind.restart:
    case SpotKind.message:
      return const <int>[];
    // Lit only when the case shows any: a rule line, a statement of nobody.
    case SpotKind.rules:
      return words.rules(c, Mode.detective).isEmpty ? null : const <int>[];
    case SpotKind.general:
      return c.clues.any((x) => x.subject == null) ? const <int>[] : null;
  }
  return <int>[
    for (final x in c.cells)
      if (pick(x)) x.index,
  ];
}

final RegExp _placeholder = RegExp(r'\{([A-Za-z]+)(?::([A-Za-z0-9_:]+))?\}');

/// A step's words for the case as it is told, in the language in use;
/// and a lesson's "teaches" line, which goes the same way since 2026-12-01
/// (its English has no placeholder, but a translation's "men and women"
/// follows the story through one).
///
/// [raw] is the English source (tool/write_lessons.py); the wording gives
/// its own text for it, then the placeholders are filled. `{A}` is the
/// name of the first suspect, `{B}` of the second; `{V}` is "the ruby",
/// "the mouse" or "the star" (`{TheV}` at the start of a sentence);
/// `{culprit}` is who the case is looking for ("the one who found the
/// ruby", "the cat that found the mouse"; the key keeps its name, its
/// words changed on 2026-12-02, GEN-059, and on 2026-12-07); `{one}`,
/// `{ones}` and
/// `{Ones}` are "person", "people" and "People", or cats. A language whose
/// words change with their place in the sentence asks for a form:
/// `{V:acc}`, `{A:gen}`; what the forms are called is that language's own
/// business (`Wording.lessonWord`). `{sq:D3}` is a square of the case,
/// named as the language names squares ("column 4, row 3"); what follows
/// the colon is the square's key in the lesson's data, as a step's
/// `square` holds it ("2:C2" on the second grid). An unknown placeholder
/// is left as it is, for the check to find.
String lessonText(String raw, CaseDef c, [Mode mode = Mode.detective]) => words
    .lessonString(raw, c.id)
    .replaceAllMapped(
      _placeholder,
      (Match m) =>
          words.lessonWord(m.group(1)!, m.group(2), c, mode) ?? m.group(0)!,
    );

/// The longest a step's title and text may be: one idea per step, read on
/// a phone over a dimmed screen.
const int lessonTitleMax = 40;
const int lessonWordsMax = 45;

/// Everything wrong with [lesson], empty when it is sound: the case parses,
/// has one solution and is solved by logic; every step names people, squares
/// and areas the case has; the placements follow the solution and can be
/// made on the board as the steps leave it.
List<String> lessonProblems(Lesson lesson) {
  final CaseDef c;
  try {
    c = parseCase(lesson.text);
  } on CaseFormatException catch (e) {
    return <String>['$e'];
  }
  final wrong = <String>[];
  if (!isLessonId(c.id)) wrong.add('the id ${c.id} is not a lesson id');
  final answer = c.solution;
  if (answer == null) return <String>['no certified solution'];
  if (c.silent != c.people.length - 1) {
    wrong.add('the silent piece is not last');
  }
  final found = solveExact(c);
  if (found.length != 1) wrong.add('${found.length} solutions, not one');
  if (!solveLogic(c).solved) wrong.add('not solved by logic');
  if (lesson.steps.isEmpty) wrong.add('no steps');

  final pos = List<int>.filled(c.people.length, -1);
  final extras = <int, int>{};
  // The steps a hint on the grid still has, while one is open.
  var hintSteps = 0;
  // The board was solved by the step before: the walkthrough is over
  // there, and only tips may follow (owner, 2026-12-02: one card at the
  // end).
  var solved = false;
  var tips = false;
  for (var i = 0; i < lesson.steps.length; i++) {
    final step = lesson.steps[i];
    void bad(String what) => wrong.add('step ${i + 1} "${step.title}": $what');
    if (step.tip) {
      tips = true;
      if (!solved) bad('a tip before the case is solved');
    } else if (tips) {
      bad('a step after a tip');
    } else if (solved) {
      bad('a step after the case is solved: the walkthrough ends there');
    }
    if (step.title.isEmpty || step.title.length > lessonTitleMax) {
      bad('the title is empty or longer than $lessonTitleMax');
    }
    final words = step.text.trim().split(RegExp(r'\s+')).length;
    if (step.text.trim().isEmpty || words > lessonWordsMax) {
      bad('$words words (1 to $lessonWordsMax)');
    }
    for (final mode in Mode.values) {
      if (lessonText('${step.title} ${step.text}', c, mode).contains('{')) {
        bad('a placeholder that means nothing');
        break;
      }
    }
    final spot = step.spot;
    if (spot != null && spotSquares(c, spot) == null) {
      bad('lights something the case does not have');
    }
    final p = step.person.isEmpty ? -1 : lessonPerson(c, step.person);
    final needsPerson = switch (step.act) {
      Act.place || Act.lift || Act.select || Act.more => true,
      Act.next || Act.hint || Act.hintNext || Act.restart => false,
    };
    if (needsPerson && p < 0) {
      bad('no person ${step.person}');
      continue;
    }
    switch (step.act) {
      case Act.next:
      case Act.select:
        break;
      case Act.hint:
        final play = CaseSession(c);
        play.pos.setAll(0, pos);
        final hint = play.hint();
        if (hint == null) {
          bad('there is nothing to hint at');
        } else {
          hintSteps = hintWalk(c, pos, hint).steps.length - 1;
        }
      case Act.hintNext:
        if (hintSteps <= 0) bad('the hint has no further step');
        hintSteps--;
      case Act.place:
        final cell = lessonSquare(c, step.square);
        if (cell < 0) {
          bad('no square ${step.square}');
        } else if (!c.canOccupy(cell) || pos.contains(cell)) {
          bad('${step.square} cannot take a person now');
        } else if (pos[p] >= 0) {
          bad('${step.person} is already placed');
        } else if ((cell == answer[p]) == step.wrong) {
          bad(
            step.wrong
                ? 'a mistake on purpose that is no mistake'
                : '${step.square} is not where ${step.person} was',
          );
        } else {
          pos[p] = cell;
        }
        hintSteps = 0;
      case Act.lift:
        if (pos[p] < 0) bad('${step.person} is not placed');
        pos[p] = -1;
        hintSteps = 0;
      case Act.restart:
        hintSteps = 0;
        pos.fillRange(0, pos.length, -1);
      case Act.more:
        final shown = extras[p] = (extras[p] ?? 0) + 1;
        final has = c.extras.where((clue) => clue.subject == p).length;
        if (shown > has) bad('${step.person} has no more extra statements');
    }
    var all = true;
    for (var p = 0; p < pos.length && all; p++) {
      all = pos[p] == answer[p];
    }
    solved = all;
  }
  for (var p = 0; p < pos.length; p++) {
    if (pos[p] >= 0 && pos[p] != answer[p]) {
      wrong.add('the steps end with ${c.people[p].name} on a wrong square');
    }
  }
  return wrong;
}
