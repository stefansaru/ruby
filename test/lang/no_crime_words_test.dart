// GEN-060: no English the game or a book shows speaks of a crime of
// violence (owner, 2026-12-02: "no murder keyword anywhere"). The words
// are read the way a player reads them: through the wording, case by case,
// mode by mode.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/services/translation.dart' show shippedTellings;

/// The words of GEN-060, whole words in any case. "skeleton" (the museum's
/// dinosaur, owner 2026-12-02) is not one of them.
final RegExp crimeWords = RegExp(
  r'\b(murders?|murdered|murderers?|kills?|killed|killer|victims?|guns?|'
  'weapons?|dead|death|die|died|body|bodies|blood|corpse|crimes?|poison|'
  'knife|stab|shot)'
  r'\b',
  caseSensitive: false,
);

const List<Language> englishes = <Language>[Language.enGb, Language.enUs];

/// The forbidden words in [said], or an empty list.
List<String> crimeIn(String said) => <String>[
  for (final m in crimeWords.allMatches(said)) m.group(0)!,
];

void main() {
  tearDown(() => setLanguage(Language.enGb));

  void scan(List<String> found, String where, String said) {
    final words = crimeIn(said);
    if (words.isNotEmpty) found.add('$where: ${words.join(', ')}: $said');
  }

  test('GEN-060 the scan finds the words and leaves the skeleton alone', () {
    expect(crimeIn('The victim was alone with the murderer.'), hasLength(2));
    expect(crimeIn('One square leads to a dead end.'), <String>['dead']);
    expect(crimeIn('She was beside a dinosaur skeleton.'), isEmpty);
    expect(crimeIn('Nobody else, somebody, everybody.'), isEmpty);
    expect(crimeIn('A screenshot of a gunwale.'), isEmpty);
  });

  test('GEN-060 the catalogue of every sentence shape, the screens and the '
      'glossary', () {
    final found = <String>[];
    for (final language in englishes) {
      final w = wordingOf(language);
      for (final s in catalogue()) {
        scan(
          found,
          '${language.name} ${s.group} ${s.kind} ${s.form}',
          s.say(w),
        );
      }
      for (final mode in Mode.values) {
        for (final line in w.howToPlay(mode)) {
          scan(found, '${language.name} howToPlay ${mode.name}', line);
        }
        for (final term in glossary) {
          scan(
            found,
            '${language.name} glossary ${term.id}',
            w.termTitle(term.id),
          );
          scan(
            found,
            '${language.name} glossary ${term.id} ${mode.name}',
            w.termText(term.id, mode),
          );
        }
      }
    }
    expect(found, isEmpty, reason: found.take(20).join('\n'));
  });

  test('GEN-060 every shipped case and lesson, in every story it is told '
      'in: statements, extras, cards, the solved line, the rules, the title '
      'and the steps of its hints', () {
    final found = <String>[];
    final steps = <String, LogicResult>{};
    for (final (c, mode) in shippedTellings()) {
      final solved = steps.putIfAbsent(c.id, () => solveLogic(c));
      for (final language in englishes) {
        final w = wordingOf(language);
        final where = '${language.name} ${c.id} ${mode.name}';
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          scan(found, where, w.clue(c, clue, mode));
        }
        scan(found, '$where card', w.silentLine(c, mode));
        scan(found, '$where solved', w.solvedLine(c, c.solution!, mode));
        scan(found, '$where title', w.caseTitle(c.id, c.title));
        for (var p = 0; p < c.people.length; p++) {
          scan(found, '$where name', w.pieceTitle(c, p, mode));
        }
        for (final rule in w.rules(c, mode)) {
          scan(found, '$where rule', rule);
        }
        for (final s in solved.steps) {
          scan(found, '$where hint', w.step(c, s, mode, solved.lie));
        }
      }
    }
    expect(found, isEmpty, reason: found.take(20).join('\n'));
  });

  test('GEN-060 the lessons, every line in every telling', () {
    final found = <String>[];
    for (final language in englishes) {
      setLanguage(language);
      for (final mode in Mode.values) {
        for (final lesson in lessonsFor(mode)) {
          final c = lessonCase(lesson, mode);
          final where = '${language.name} ${c.id} ${mode.name}';
          scan(found, where, lessonText(lesson.teaches, c, mode));
          scan(found, where, words.caseTitle(c.id, c.title));
          for (final step in lesson.steps) {
            scan(found, where, lessonText(step.title, c, mode));
            scan(found, where, lessonText(step.text, c, mode));
          }
        }
      }
    }
    expect(found, isEmpty, reason: found.take(20).join('\n'));
  });

  test('GEN-060 the words of the printed books: their own lines in the '
      'wording (since 2026-12-08), and no sentence left in the book maker', () {
    final found = <String>[];
    for (final language in englishes) {
      final w = wordingOf(language);
      for (final s in bookSayings()) {
        scan(found, '${language.name} ${s.kind} ${s.form}', s.say(w));
      }
    }
    expect(found, isEmpty, reason: found.join('\n'));
    // The book maker prints no word of its own (APP-L10N-004): its BOOKS
    // holds colours only.
    final source = File('tool/make_book.py').readAsStringSync();
    final start = source.indexOf('\nBOOKS = {');
    expect(start, greaterThanOrEqualTo(0));
    final books = source.substring(start, source.indexOf('\n}', start + 1));
    final strings = RegExp("'([^']*)'")
        .allMatches(books)
        .map((Match m) => m.group(1)!)
        .where((String s) => s.contains(' '));
    expect(strings, isEmpty);
  });
}
