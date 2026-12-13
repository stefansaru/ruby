import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_check.dart';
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
      'then a row only one can reach (last in line), then a row with one '
      'free square (one free square)', () {
    expect(solved(14, Technique.pair).solved, isFalse);
    final r = solved(14, Technique.subset);
    expect(r.solved, isTrue);
    expect(r.hardest, Technique.subset);
    final at = r.steps.indexWhere((s) => s.technique == Technique.subset);
    final c = parseCase(lessons[13].text);
    final subset = r.steps[at];
    // Ada and Hugo, in columns 1 and 2 (grid 0, columns, 0 and 1).
    expect(subset.group.map((p) => c.people[p].name), <String>['Ada', 'Hugo']);
    expect(subset.lines.toSet(), <(int, bool, int)>{
      (0, false, 0),
      (0, false, 1),
    });
    // Right after it, Ada is the last who can be in row 4.
    final next = r.steps[at + 1];
    expect(next.technique, Technique.lastInLine);
    expect(c.people[next.person!].name, 'Ada');
    expect(next.line, (0, true, 3));
    // Then row 2 has one free square, column 5 of it (the step "One free
    // square", 2026-12-02): someone stands there before it is known who,
    // and that leaves Max one square beside a tree.
    final free = r.steps.indexWhere(
      (s) => s.technique == Technique.oneFreeSquare,
    );
    expect(free, greaterThan(at + 1));
    expect(r.steps[free].line, (0, true, 1));
    expect(c.cells[r.steps[free].square!].col, 4);
    expect(
      r.steps
          .sublist(0, free)
          .any(
            (s) =>
                s.technique == Technique.single &&
                c.people[s.person!].name == 'Max',
          ),
      isFalse,
    );
  });

  test('APP-GAM-008 lesson 4 needs its row with one free square: last in '
      'line does not finish it', () {
    expect(solved(4, Technique.lastInLine).solved, isFalse);
    final r = solved(4, Technique.oneFreeSquare);
    expect(r.solved, isTrue);
    expect(r.steps.first.technique, isNot(Technique.oneFreeSquare));
    expect(
      r.steps.firstWhere((s) => s.technique == Technique.oneFreeSquare).line,
      (0, true, 0),
    );
  });

  // Owner, 2026-12-02: the statements of lessons 5, 8, 9 and 11 that the
  // solution never needed were removed or made useful, and the lessons keep
  // the map rules of the packs (GEN-056: at most two of a kind in a room;
  // GEN-057: a grid's name agrees with its rooms); since 2026-12-11 the
  // room rules too (GEN-029, GEN-048).
  test('APP-GAM-008 the solver uses every statement of every lesson, and '
      'every lesson keeps the map rules', () {
    for (var i = 0; i < lessons.length; i++) {
      final c = parseCase(lessons[i].text);
      final r = solveLogic(c);
      final used = <int>{
        for (final s in r.steps)
          if (s.clue != null) s.clue!,
      };
      for (var k = 0; k < c.clues.length; k++) {
        expect(
          used,
          contains(k),
          reason:
              'lesson ${i + 1}: "${describeClue(c, c.clues[k])}" is '
              'never used',
        );
      }
      expect(crowdedKind(c), isNull, reason: 'lesson ${i + 1}');
      expect(misplacedGrid(c), isNull, reason: 'lesson ${i + 1}');
      // Since 2026-12-11, night (owner by multiple choice, batch 2, items
      // 135 and 190: "refurnish the lessons"): the room rules of the packs
      // too, every check of `checkShipped` that reads the map.
      final rooms = <String, String? Function(CaseDef)>{
        'GEN-029 misplacedObject': misplacedObject,
        'misshapenObject': misshapenObject,
        'GEN-048 bareRoom': bareRoom,
        'looseMount': looseMount,
        'looseBack': looseBack,
        'counterBackShown': counterBackShown,
        'staffCounterFault': staffCounterFault,
        'looseWindowSeat': looseWindowSeat,
        'dryPier': dryPier,
        'looseBridge': looseBridge,
        'shutOutdoors': shutOutdoors,
        'smallWater': smallWater,
        'waterBesideWater': waterBesideWater,
        'naturalOpening': naturalOpening,
        'uprightFence': uprightFence,
        'placeOfOtherMode': placeOfOtherMode,
      };
      for (final rule in rooms.entries) {
        expect(rule.value(c), isNull, reason: 'lesson ${i + 1}, ${rule.key}');
      }
    }
  });

  // Owner, 2026-12-02: "Yes, a short step in a lesson": more in one area,
  // taught where the count really decides a square.
  test('APP-GAM-008 lesson 8 needs its "more in one area": it places Alex, '
      'and without it the case has more than one answer', () {
    final text = lessons[7].text;
    final c = parseCase(text);
    final more = c.clues.indexWhere(
      // "**greater**" since 2026-12-08 (owner, the en-US book review).
      (clue) => describeClue(c, clue).contains('**greater**'),
    );
    expect(more, isNonNegative);
    final r = solveLogic(c);
    final at = r.steps.indexWhere((s) => s.clue == more);
    expect(at, isNonNegative);
    final alex = c.people.indexWhere((Person p) => p.name == 'Alex');
    // Alex is placed only after the count.
    expect(
      r.steps
          .sublist(0, at)
          .any((s) => s.technique == Technique.single && s.person == alex),
      isFalse,
    );
    final without = parseCase(
      text
          .replaceFirst('clue * more S Q\n', '')
          .replaceAll(RegExp('solution .*'), ''),
    );
    expect(solveExact(without).length, greaterThan(1));
  });

  test('GEN-059 lesson 9 counts a man who is a suspect, never the silent '
      'piece', () {
    final c = parseCase(lessons[8].text);
    final cora = c.people.indexWhere((Person p) => p.name == 'Cora');
    final dan = c.people.indexWhere((Person p) => p.name == 'Dan');
    final pos = c.solution!;
    expect(c.cells[pos[cora]].area, c.cells[pos[dan]].area);
    expect(c.cells[pos[c.silent]].area, isNot(c.cells[pos[cora]].area));
    expect(
      c.clues
          .where((clue) => clue.subject == cora)
          .map((clue) => describeClue(c, clue)),
      contains('She had exactly **1** other man in her area.'),
    );
  });

  test('APP-GAM-008 lesson 15 needs crossing squares (intersection): the '
      'two corners of the stools and the corner the sofas line up with', () {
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
    // Alma's two stools rule out the other two corners for Otto (the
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
        expect(findOf(plain).key, 'ruby');
        expect(findOf(plain, Mode.cat).key, 'mouse');
      }
      final shown = lessonsFor(Mode.christmas);
      expect(
        shown,
        hasLength(lessons.where((Lesson l) => l.atChristmas).length),
      );
      // Every lesson at Christmas too since 2026-12-11, night (owner by
      // multiple choice, batch 2, item 154: lesson 9 shown at Christmas).
      expect(shown, hasLength(lessons.length));
      expect(lessonsFor(Mode.cat), hasLength(lessons.length));
      for (final lesson in shown) {
        final c = lessonCase(lesson, Mode.christmas);
        final plain = parseCase(lesson.text);
        expect(c.lost, isNotNull);
        expect(c.people[c.silent].id, lostId);
        expect(c.solution, plain.solution);
        expect(solveExact(c), hasLength(1));
        // Each of the cast stands for one of the lesson's own gender and
        // wears what the lesson gives them: a statement that counts men or
        // hats means the same at Christmas.
        for (var p = 0; p < c.people.length; p++) {
          if (c.people[p].isSilent) continue;
          expect(c.people[p].gender, plain.people[p].gender, reason: c.id);
          expect(c.people[p].traits, plain.people[p].traits, reason: c.id);
        }
      }
      // Lesson 9 at Christmas: the two hats, the glasses, the man Cora
      // counts.
      final nine = lessonCase(lessons[8], Mode.christmas);
      expect(nine.people.map((Person p) => p.name).take(4), <String>[
        'Mrs Claus',
        'Santa',
        'Juniper',
        'Tinsel',
      ]);
      expect(nine.people[0].traits, <String>{'hat'});
      expect(nine.people[1].traits, <String>{'glasses'});
      expect(nine.people[3].traits, <String>{'hat'});
    },
  );

  test('GEN-071 a lesson told at Christmas casts nobody a rule would keep '
      'out of a room: no reindeer, no Frosty (owner, 2026-12-05, "Swap '
      'Frosty out")', () {
    final anywhere = <String>{
      for (final m in christmasCast)
        if (m.stays == Stays.anywhere) m.id,
    };
    for (final lesson in lessonsFor(Mode.christmas)) {
      final c = lessonCase(lesson, Mode.christmas);
      expect(c.barred, isEmpty, reason: c.id);
      for (final p in c.people) {
        if (p.isSilent) continue;
        expect(anywhere, contains(p.id), reason: '${c.id}: ${p.name}');
      }
    }
    // Lesson 10: Frosty stood in the Home's upstairs Hall, indoors; Ginger
    // since; the room is the Landing since the night of 2026-12-10 (the
    // Hall went Downstairs, GEN-090).
    final ten = lessonCase(lessons[9], Mode.christmas);
    final e = ten.people.indexWhere((Person p) => p.name == 'Ginger');
    expect(e, 4);
    expect(ten.areas[ten.cells[ten.solution![e]].area].name, 'Landing');
  });

  test('the words of a step follow the story', () {
    final lesson = lessons.first;
    final c = lessonCase(lesson, Mode.detective);
    const raw = '{TheV} and {V}: {A} is {culprit}, one of the {ones}: a {one}.';
    // "one of the {ones}" (owner, 2026-12-08; "one {one} of the {ones}",
    // "one character of the characters", until then).
    expect(
      lessonText(raw, c),
      // "the thief" until 2026-12-07 (owner, problems 109 and 110).
      'The ruby and the ruby: Anna is the one who found the ruby, one of the '
      'people: a person.',
    );
    expect(
      lessonText(raw, c, Mode.cat),
      'The mouse and the mouse: Anna is the cat that found the mouse, one of the '
      'cats: a cat.',
    );
    final x = lessonCase(lesson, Mode.christmas);
    expect(
      lessonText(raw, x, Mode.christmas),
      // Characters at Christmas (owner, 2026-12-08; friends from 2026-12-01,
      // "person" before). Mrs Claus for Anna since 2026-12-11 (the cast by
      // gender, for lesson 9 at Christmas); Santa until then.
      'The present and the present: Mrs Claus is the one who found the '
      'present, one of the characters: a character.',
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

  // Owner, 2026-12-03 (input/problem43, problem45): a step that speaks of
  // the rule line or of the statements about everyone lights them.
  test('APP-GAM-008 the steps about the rule line and about the statements '
      'of nobody light them', () {
    LessonStep titled(int lesson, String title) =>
        lessons[lesson - 1].steps.firstWhere((s) => s.title == title);
    expect(titled(4, 'Above the statements').spot!.kind, SpotKind.rules);
    expect(titled(9, 'Statements about everyone').spot!.kind, SpotKind.general);
    expect(titled(12, 'A rule for this case').spot!.kind, SpotKind.rules);
    expect(titled(13, 'One false statement').spot!.kind, SpotKind.rules);
    // Every step whose words point above the statements lights the rules.
    for (final l in lessons) {
      for (final s in l.walk) {
        if (s.text.contains('above the statements')) {
          expect(s.spot?.kind, SpotKind.rules, reason: s.title);
        }
      }
    }
  });

  // The screen changed under the words (2026-12-01 to 2026-12-03): the "+"
  // is a lightbulb (problem 41), a person is a portrait, not a token or a
  // piece (problem 44), the walkthrough closes with an X, and Start again
  // asks nothing. No English lesson line may name what is gone.
  test('APP-GAM-008 no lesson line names a control or a look that is gone', () {
    final gone = RegExp(
      // "street lamp" is an object of the City (lesson 11 since 2026-12-11),
      // not the lightbulb.
      r'\*\*\+\*\*|"\+"|(?<!street )\blamp\b|\btoken|\bpawn|\bpiece|\bdisc\b|\bring\b|'
      r'\bcircle|\bSkip\b|Clear the board|victim|murder',
      caseSensitive: false,
    );
    for (final l in lessons) {
      for (final line in <String>[
        l.teaches,
        for (final s in l.steps) ...<String>[s.title, s.text],
      ]) {
        expect(gone.hasMatch(line), isFalse, reason: line);
      }
    }
  });

  // Owner, 2026-12-09, R03 a: the lessons' blocking objects block a cat too,
  // so one set of lessons is true in every telling (a table and a shelf
  // blocked in seven lessons until then; a cat sits on them since GEN-073).
  test('APP-GAM-008 every object that blocks in a lesson blocks a cat too, '
      'and no lesson line speaks of a table or a shelf', () {
    for (final l in lessons) {
      final c = parseCase(l.text);
      for (final k in c.kinds) {
        // The bar counter of lessons 8 and 9, which the hotel's Bar must
        // show (GEN-048): a counter where staff stand, blocked for everyone
        // since GEN-099 was retired (owner, 2026-12-13: "Make sure nobody
        // can be placed behind"). No statement and no solution of a lesson
        // touches it, so every telling stays true with a cat kept off it.
        if (k.canOccupy || staffCounterKinds.contains(k.name)) continue;
        expect(
          catCanBeOn[k.name] ?? false,
          isFalse,
          reason: '${c.id} ${k.name}',
        );
      }
      for (final s in l.steps) {
        expect(
          RegExp(r'\b(table|shelf)\b').hasMatch(s.text),
          isFalse,
          reason: s.text,
        );
      }
    }
  });
}
