// What a player reads in a lesson names squares, rows and columns by
// numbers, through the wording (APP-GAM-014); and no English sentence of
// the game calls a square anything but a square.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';

void main() {
  setUp(() => setLanguage(Language.enGb));

  test('APP-GAM-014 {sq:...} is the name of that square in the language in '
      'use, on one grid and on two', () {
    final one = parseCase(lessons.first.text);
    expect(
      lessonText('{A} is on **{sq:B2}**.', one),
      'Anna is on **column 2, row 2**.',
    );
    expect(lessonText('Tap {sq:D1}.', one), 'Tap column 4, row 1.');
    // A square the case does not have is left as written, for the check
    // of the lessons to find.
    expect(lessonText('Tap {sq:Z9}.', one), 'Tap {sq:Z9}.');
    expect(lessonText('Tap {sq}.', one), 'Tap {sq}.');
    final two = lessons
        .map((Lesson l) => parseCase(l.text))
        .firstWhere((CaseDef c) => c.grids.length == 2);
    final second = two.grids[1].label;
    expect(
      lessonText('{sq:2:C2} and {sq:1:A1}', two),
      'column 3, row 2 ($second) and column 1, row 1 (${two.grids[0].label})',
    );
    // The key is the one a step's own data holds.
    expect(
      words.square(two, lessonSquare(two, '2:C2')),
      'column 3, row 2 ($second)',
    );
  });

  test('APP-GAM-014 no step of any lesson, in any story, shows a square or '
      'a column by a letter, and every placeholder is filled', () {
    // "B2", "column C": the notation of the lesson data, never of a text.
    final lettered = RegExp(r'\b[A-L]\d{1,2}\b|\b[Cc]olumns? [A-L]\b');
    var steps = 0;
    var named = 0;
    for (final lesson in lessons) {
      for (final mode in Mode.values) {
        if (mode == Mode.christmas && !lesson.atChristmas) continue;
        final c = lessonCase(lesson, mode);
        for (final step in lesson.steps) {
          for (final raw in <String>[step.title, step.text]) {
            final text = lessonText(raw, c, mode);
            steps++;
            expect(text, isNot(contains('{')), reason: text);
            expect(lettered.hasMatch(text), isFalse, reason: text);
            if (raw.contains('{sq:')) {
              named++;
              expect(text, contains(RegExp(r'column \d+, row \d+')));
            }
          }
        }
      }
    }
    expect(steps, greaterThan(600));
    expect(named, greaterThan(10));
  });

  test('APP-GAM-014 a step that names a square names one the step lights '
      'or asks for', () {
    final key = RegExp(r'\{sq:([0-9A-Z:]+)\}');
    for (final lesson in lessons) {
      final c = parseCase(lesson.text);
      for (final step in lesson.steps) {
        final squares = <int>{
          for (final m in key.allMatches('${step.title} ${step.text}'))
            lessonSquare(c, m.group(1)!),
        };
        if (squares.isEmpty) continue;
        expect(squares.contains(-1), isFalse, reason: step.text);
        final lit = <int>{
          if (step.act == Act.place) lessonSquare(c, step.square),
          if (step.spot != null) ...?spotSquares(c, step.spot!),
        };
        expect(lit.containsAll(squares), isTrue, reason: step.text);
      }
    }
  });

  test('APP-GAM-014 English calls a square a square: no sentence of the '
      'catalogue, the glossary or the lessons says tile, cell or spot', () {
    final other = RegExp(r'\b(tiles?|cells?|spots?)\b', caseSensitive: false);
    final texts = <String>[
      for (final language in <Language>[Language.enGb, Language.enUs]) ...[
        for (final saying in catalogue()) saying.say(wordingOf(language)),
        for (final term in glossary)
          for (final mode in Mode.values) ...<String>[
            wordingOf(language).termTitle(term.id),
            wordingOf(language).termText(term.id, mode),
          ],
        for (final lesson in lessons) ...<String>[
          wordingOf(language).lessonString(lesson.teaches),
          for (final step in lesson.steps) ...<String>[
            wordingOf(language).lessonString(step.title),
            wordingOf(language).lessonString(step.text),
          ],
        ],
      ],
    ];
    expect(texts.length, greaterThan(2000));
    for (final text in texts) {
      expect(other.hasMatch(text), isFalse, reason: text);
    }
    expect(
      texts.where((String t) => t.contains('square')).length,
      greaterThan(50),
    );
  });
}
