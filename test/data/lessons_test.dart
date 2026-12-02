import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';

void main() {
  test('APP-GAM-008 every lesson is sound: one solution, solved by logic, and its steps '
      'fit the case', () {
    expect(lessons, hasLength(15));
    for (var i = 0; i < lessons.length; i++) {
      expect(lessonProblems(lessons[i]), isEmpty, reason: 'lesson ${i + 1}');
    }
  });

  // Owner, 2026-12-02: "teach in the tutorials, also the topics" of two
  // pages of another book (input/problem38, problem39): the ideas only, on
  // boards of our own. Each new lesson is built so that its idea is needed:
  // the logic solver cannot finish it with every technique below it, and
  // its path uses the technique.
  LogicResult solved(int lesson, [Technique max = Technique.liarSplit]) =>
      solveLogic(parseCase(lessons[lesson - 1].text), max: max);

  test('APP-GAM-008 lesson 14 needs two who fill two columns (subset), '
      'and then a row only one can reach (last in line)', () {
    expect(solved(14, Technique.pair).solved, isFalse);
    final r = solved(14, Technique.subset);
    expect(r.solved, isTrue);
    expect(r.hardest, Technique.subset);
    final at = r.steps.indexWhere((s) => s.technique == Technique.subset);
    final c = parseCase(lessons[13].text);
    final subset = r.steps[at];
    // Ada and Hugo, in columns 1 and 2 (grid 0, columns, 0 and 1).
    expect(subset.group.map((p) => c.people[p].name), <String>['Ada', 'Hugo']);
    expect(subset.lines.toSet(), <(int, bool, int)>{(0, false, 0), (0, false, 1)});
    // Right after it, Ada is the last who can be in row 4.
    final next = r.steps[at + 1];
    expect(next.technique, Technique.lastInLine);
    expect(c.people[next.person!].name, 'Ada');
    expect(next.line, (0, true, 3));
  });

  test('APP-GAM-008 lesson 15 needs crossing squares (intersection): the '
      'two corners of the chairs and the corner the sofas line up with', () {
    expect(solved(15, Technique.lastInLine).solved, isFalse);
    final r = solved(15, Technique.intersection);
    expect(r.solved, isTrue);
    expect(r.hardest, Technique.intersection);
    final c = parseCase(lessons[14].text);
    String name(int x) {
      final cell = c.cells[x];
      return '${String.fromCharCode(65 + cell.col)}${cell.row + 1}';
    }

    final crossing = <String, Set<String>>{
      for (final s in r.steps)
        if (s.technique == Technique.intersection)
          c.people[s.person!].name: <String>{
            for (final (_, x) in s.removed) name(x),
          },
    };
    // No square of these lies in one line: they only cross.
    expect(
      r.steps
          .where((s) => s.technique == Technique.intersection)
          .every((s) => s.line == null),
      isTrue,
    );
    // Alma's two chairs rule out the other two corners for Otto (the
    // corner) and Viktor; Leo's three sofa squares rule out the corner of
    // row 1 and column 5.
    expect(crossing['Alma'], <String>{'A5', 'B2'});
    expect(crossing['Leo'], <String>{'E1'});
  });

  test('lesson ids are lesson-01 onwards and nothing else uses the prefix', () {
    for (var i = 0; i < lessons.length; i++) {
      final c = parseCase(lessons[i].text);
      expect(c.id, 'lesson-${'${i + 1}'.padLeft(2, '0')}');
      expect(isLessonId(c.id), isTrue);
    }
    expect(isLessonId('tutorial-001'), isFalse);
  });

  test(
    'a lesson is told with the cast of its mode and has the same answer',
    () {
      for (final lesson in lessons) {
        final plain = lessonCase(lesson, Mode.detective);
        expect(
          lessonCase(lesson, Mode.cat).people.first.name,
          plain.people.first.name,
        );
        // A lesson is about the first find of its mode, whatever its number.
        expect(findOf(plain).key, 'victim');
        expect(findOf(plain, Mode.cat).key, 'mouse');
      }
      final shown = lessonsFor(Mode.christmas);
      expect(
        shown,
        hasLength(lessons.where((Lesson l) => l.atChristmas).length),
      );
      expect(shown.length, lessThan(lessons.length));
      expect(lessonsFor(Mode.cat), hasLength(lessons.length));
      for (final lesson in shown) {
        final c = lessonCase(lesson, Mode.christmas);
        final plain = parseCase(lesson.text);
        expect(c.lost, isNotNull);
        expect(c.people[c.victim].id, lostId);
        expect(c.people.first.name, 'Santa');
        expect(c.solution, plain.solution);
        expect(solveExact(c), hasLength(1));
        // No statement in a Christmas lesson speaks of men, women or hats.
        for (final clue in plain.clues) {
          final said = describeClue(plain, clue);
          expect(said, isNot(contains(' man')), reason: said);
          expect(said, isNot(contains('woman')), reason: said);
          expect(said, isNot(contains('hat')), reason: said);
        }
      }
    },
  );

  test('the words of a step follow the story', () {
    final lesson = lessons.first;
    final c = lessonCase(lesson, Mode.detective);
    const raw = '{TheV} and {V}: {A} is {culprit}, one {one} of the {ones}.';
    expect(
      lessonText(raw, c),
      'The victim and the victim: Anna is the murderer, one person of the '
      'people.',
    );
    expect(
      lessonText(raw, c, Mode.cat),
      'The mouse and the mouse: Anna is the cat that found the mouse, one cat '
      'of the cats.',
    );
    final x = lessonCase(lesson, Mode.christmas);
    expect(
      lessonText(raw, x, Mode.christmas),
      // Friends at Christmas (owner, 2026-12-01; until then "person").
      'The present and the present: Santa is the one who found the '
      'present, one friend of the friends.',
    );
    for (final l in lessons) {
      for (final mode in Mode.values) {
        if (mode == Mode.christmas && !l.atChristmas) continue;
        final told = lessonCase(l, mode);
        for (final step in l.steps) {
          final text = lessonText('${step.title} ${step.text}', told, mode);
          expect(text, isNot(contains('{')));
          expect(text, isNot(contains('Vera')), reason: text);
        }
      }
    }
  });

  test('APP-GAM-008 a lesson ends where it is solved: only tips follow the '
      'move that solves it, and the solved card shows them (owner, '
      '2026-12-02)', () {
    for (var i = 0; i < lessons.length; i++) {
      final l = lessons[i];
      expect(l.walk.length + l.tips.length, l.steps.length);
      expect(l.walk.any((LessonStep s) => s.tip), isFalse);
      // No step of the walkthrough says what the solved card says.
      expect(
        l.walk.map((LessonStep s) => s.title),
        isNot(contains('Solved')),
        reason: 'lesson ${i + 1}',
      );
    }
    final good = lessons.first;
    Lesson with_(List<LessonStep> steps) =>
        Lesson(teaches: 'x', text: good.text, steps: steps);
    final walk = good.walk;
    const tip = LessonStep.tip('A tip', 'Read every word again.');
    expect(lessonProblems(with_(<LessonStep>[...walk, tip, tip])), isEmpty);
    // A tip while the case is still open.
    expect(
      lessonProblems(with_(<LessonStep>[tip, ...walk])).join(' '),
      contains('a tip before the case is solved'),
    );
    // A step after a tip.
    expect(
      lessonProblems(
        with_(<LessonStep>[...walk, tip, const LessonStep.say('More', 'x')]),
      ).join(' '),
      contains('a step after a tip'),
    );
    // A step after the move that solved the case.
    expect(
      lessonProblems(
        with_(<LessonStep>[...walk, const LessonStep.say('Solved', 'x')]),
      ).join(' '),
      contains('a step after the case is solved'),
    );
  });

  test('a lesson that is not sound is caught', () {
    final good = lessons.first;
    Lesson with_(List<LessonStep> steps) =>
        Lesson(teaches: 'x', text: good.text, steps: steps);
    expect(
      lessonProblems(
        with_(const <LessonStep>[
          LessonStep.place('Wrong', 'Not where Anna was.', 'A', 'A1'),
        ]),
      ),
      isNotEmpty,
    );
    expect(
      lessonProblems(
        with_(const <LessonStep>[
          LessonStep.say('Who', 'Nobody is called {Z}.'),
        ]),
      ),
      isNotEmpty,
    );
    expect(
      lessonProblems(
        with_(const <LessonStep>[
          LessonStep.say('Where', 'No such area.', spot: Spot.area('Attic')),
        ]),
      ),
      isNotEmpty,
    );
    expect(
      lessonProblems(
        with_(const <LessonStep>[
          LessonStep.lift('Lift', 'Nobody stands there yet.', 'A'),
        ]),
      ),
      isNotEmpty,
    );
    expect(
      lessonProblems(
        Lesson(
          teaches: 'x',
          text: good.text.replaceFirst('clue B is row 1\n', ''),
          steps: good.steps,
        ),
      ),
      isNotEmpty,
    );
  });
}
