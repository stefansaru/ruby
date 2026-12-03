// Added by the coverage audit of 2026-12-01 (docs/testing/Coverage.md): the
// branches of the engine no other test reached. Each test pins down what the
// branch is for, not only that it runs.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/todo.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wording.dart' as wording;
import 'package:ruby/lessons/lessons.dart';

/// A language that is not written yet, as a translator starts one.
class _NotWritten extends WordingTodo {
  const _NotWritten();

  @override
  Language get language => Language.ro;
}

void main() {
  tearDown(dropTestWordings);

  group('the lesson checker', () {
    // Lesson 1: Anna on the chair B2, Ben D1, Cora C4, Vera A3; a table
    // blocks B4.
    final good = lessons.first;
    List<String> problems(List<LessonStep> steps, {String? text}) =>
        lessonProblems(
          Lesson(teaches: 'x', text: text ?? good.text, steps: steps),
        );
    const placeAll = <LessonStep>[
      LessonStep.place('A', 'Anna.', 'A', 'B2'),
      LessonStep.place('B', 'Ben.', 'B', 'D1'),
      LessonStep.place('C', 'Cora.', 'C', 'C4'),
      LessonStep.place('V', 'Vera.', 'V', 'A3'),
    ];

    test('a text that does not parse is reported as the parser says', () {
      final out = problems(const <LessonStep>[], text: 'case lesson-99');
      expect(out, hasLength(1));
      expect(out.single, startsWith('Case'));
    });

    test('a lesson without a certified solution is refused at once', () {
      final text = good.text.replaceFirst(RegExp(r'solution [^\n]*\n'), '');
      expect(text, isNot(contains('solution')));
      expect(problems(placeAll, text: text), <String>['no certified solution']);
    });

    test('an empty title and an empty text are each a problem', () {
      final out = problems(const <LessonStep>[
        LessonStep.say('', 'Some words.'),
        LessonStep.say('Title', ''),
      ]);
      expect(out, contains(contains('the title is empty or longer than 40')));
      expect(out, contains(contains('words (1 to 45)')));
    });

    test('a step about somebody the case does not have', () {
      expect(
        problems(const <LessonStep>[LessonStep.place('P', 'x.', 'Z', 'A1')]),
        contains(contains('no person Z')),
      );
    });

    test('a hint asked for when everyone is placed has nothing to show', () {
      expect(
        problems(const <LessonStep>[
          ...placeAll,
          LessonStep.hint('Hint', 'Ask.'),
        ]),
        contains(contains('there is nothing to hint at')),
      );
    });

    test('a placement on a square the grid does not have, a blocked one, '
        'and a second placement of the same person', () {
      expect(
        problems(const <LessonStep>[LessonStep.place('P', 'x.', 'A', 'Z9')]),
        contains(contains('no square Z9')),
      );
      expect(
        problems(const <LessonStep>[LessonStep.place('P', 'x.', 'A', 'B4')]),
        contains(contains('B4 cannot take a person now')),
      );
      expect(
        problems(const <LessonStep>[
          LessonStep.place('P', 'x.', 'A', 'B2'),
          LessonStep.place('P', 'x.', 'A', 'D3'),
        ]),
        contains(contains('A is already placed')),
      );
    });

    test('a mistake made on purpose must be lifted before the end', () {
      final out = problems(const <LessonStep>[
        LessonStep.place('W', 'x.', 'A', 'A1', wrong: true),
      ]);
      expect(out, contains('the steps end with Anna on a wrong square'));
      // Lifted, the same mistake is sound.
      expect(
        problems(const <LessonStep>[
          LessonStep.place('W', 'x.', 'A', 'A1', wrong: true),
          LessonStep.lift('L', 'x.', 'A'),
        ]),
        isEmpty,
      );
    });

    test('the spots that light a control, not squares, light no square', () {
      final c = parseCase(good.text);
      final who = 'A'.toUpperCase();
      final spots = <Spot>[
        Spot.more(who),
        // ignore: prefer_const_constructors
        Spot.hint(),
        // ignore: prefer_const_constructors
        Spot.restart(),
        // ignore: prefer_const_constructors
        Spot.message(),
      ];
      expect(
        <SpotKind>[for (final s in spots) s.kind],
        <SpotKind>[
          SpotKind.more,
          SpotKind.hint,
          SpotKind.restart,
          SpotKind.message,
        ],
      );
      for (final s in spots) {
        expect(spotSquares(c, s), isEmpty, reason: '${s.kind}');
      }
      // The "+" of somebody the case does not have lights nothing at all.
      expect(spotSquares(c, Spot.more('Z'.toUpperCase())), isNull);
    });

    test('the rule lines and the statements about everyone are lit only '
        'where the case shows them', () {
      // ignore: prefer_const_constructors
      final rules = Spot.rules();
      // ignore: prefer_const_constructors
      final general = Spot.general();
      expect(rules.kind, SpotKind.rules);
      expect(general.kind, SpotKind.general);
      final byKey = {
        for (final l in lessons) l.text.split('\n').first: parseCase(l.text),
      };
      // Lesson 4: four rows and five columns, a rule line; nobody's
      // statements. Lesson 9: statements about everyone, a square grid.
      final four = byKey['case lesson-04']!;
      final nine = byKey['case lesson-09']!;
      expect(spotSquares(four, rules), isEmpty);
      expect(spotSquares(four, general), isNull);
      expect(spotSquares(nine, rules), isNull);
      expect(spotSquares(nine, general), isEmpty);
    });
  });

  group('the glossary pictures refuse a scene that is written wrong', () {
    const oneArea = '''
area K Kitchen
grid Home 4 4
K.. K.. K.. K..
K.. K.. K.. K..
K.. K.. K.. K..
K.. K.. K.. K..''';
    const two = 'person A Anna f\nvictim V Vera f';
    const three = 'person A Anna f\nperson B Ben m\nvictim V Vera f';

    test('a place for somebody who is not in the scene', () {
      expect(
        () => TermPicture.of(
          const Term(
            'rowcol',
            scene: '$oneArea\n$two\nclue A is col 3',
            places: 'X=A1',
          ),
        ),
        throwsArgumentError,
      );
    });

    test('a place on a square the scene does not have', () {
      expect(
        () => TermPicture.of(
          const Term(
            'rowcol',
            scene: '$oneArea\n$two\nclue A is col 3',
            places: 'V=Z9',
          ),
        ),
        throwsArgumentError,
      );
    });

    test('a statement about company needs everybody else placed', () {
      expect(
        () => TermPicture.of(
          const Term(
            'rowcol',
            scene: '$oneArea\n$three\nclue A alone',
            places: 'B=A1',
          ),
        ),
        throwsA(
          isA<ArgumentError>().having(
            (ArgumentError e) => '${e.message}',
            'message',
            contains('must place everyone but the speaker'),
          ),
        ),
      );
      // With everyone placed the same scene has a picture.
      final ok = TermPicture.of(
        const Term(
          'rowcol',
          scene: '$oneArea\n$three\nclue A alone',
          places: 'B=A1 V=B2',
        ),
      )!;
      expect(ok.placed, hasLength(2));
    });

    test('a term without a scene has no picture', () {
      expect(TermPicture.of(const Term('rowcol')), isNull);
    });
  });

  test('plain spans are the marked sentence cut at its bold marks', () {
    final spans = plainSpans('Anna was **beside** a tree.');
    expect(
      <String>[for (final s in spans) s.text],
      <String>['Anna was ', 'beside', ' a tree.'],
    );
    expect(<bool>[for (final s in spans) s.bold], <bool>[false, true, false]);
    expect(spans.every((ClueSpan s) => s.term == null), isTrue);
  });

  test('an extra statement must have a speaker', () {
    final text = lessons.first.text.replaceFirst(
      'solution',
      'extra * count 1 on c\nsolution',
    );
    expect(
      () => parseCase(text),
      throwsA(
        isA<CaseFormatException>().having(
          (CaseFormatException e) => e.message,
          'message',
          'an extra statement needs a speaker',
        ),
      ),
    );
  });

  test('the menu words follow the language in use', () {
    for (final language in availableLanguages) {
      final w = wordingOf(language);
      withWording(w, () {
        expect(wording.menuLabel, w.menuLabel);
        expect(wording.headsLabel, w.headsLabel);
        expect(wording.lettersLabel, w.lettersLabel);
        expect(wording.randomMaking, w.randomMaking);
        for (final mode in Mode.values) {
          expect(wording.modeLabel(mode), w.modeLabel(mode));
        }
      });
    }
    expect(wording.menuLabel, isNotEmpty);
    expect(wording.headsLabel, isNot(wording.lettersLabel));
  });

  test('a language that is not written yet is not offered and says '
      'which member is missing', () {
    // ignore: prefer_const_constructors
    final todo = _NotWritten();
    expect(todo.ready, isFalse);
    expect(
      () => todo.menuLabel,
      throwsA(
        isA<UnimplementedError>().having(
          (UnimplementedError e) => '${e.message}',
          'message',
          contains('ro is not written yet'),
        ),
      ),
    );
  });
}
