// The review file for an AI reviewer (Gemini, ChatGPT) of 2026-12-01:
// lib/services/translation.dart, written out by
// `dart run tool/write_review.dart ai` (docs/features/Translation.md).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/services/translation.dart';

void main() {
  group('the AI review file', () {
    test("a file of one language: the owner's note, the instructions, "
        'then every section of that language in order', () {
      final es = aiReviewFile(
        <Language>[Language.es],
        terminology: <Language, String>{
          Language.es: '| English | Spanish |\n|---|---|\n| square | casilla |',
        },
      );
      expect(es, startsWith('# Translation review for an AI: Spanish (es)'));
      expect(es, contains('> **For the owner, not for the AI.**'));
      expect(es, contains('`review_all_languages.md`'));
      expect(es, isNot(contains('**Romanian:**')));
      // The instructions ask for the one table format and the verdicts.
      expect(
        es,
        contains(
          '| Key or English source | Current | Corrected '
          '| Why |',
        ),
      );
      expect(es, contains('**ready** / **needs fixes** / **poor**'));
      expect(es, contains('### Terminology changes'));
      expect(es, contains('STOPPED FOR LENGTH'));
      // The Christmas cast is named so that it is not translated.
      expect(es, contains('Santa, Mrs Claus, Tinsel'));
      var at = 0;
      for (final heading in <String>[
        '# Spanish (es)',
        '## es 1. Terminology',
        '| square | casilla |',
        '## es 2. Forms most worth a native eye',
        '## es 3. The words of the screens',
        '## es 4. Names',
        '## es 5. Statements from the shipped cases',
        '## es 6. Hints and the lines of a case',
        '### Wrong placements',
        '## es 7. The glossary',
        '## es 8. Lessons 1, 2, 9 in full',
        '### lesson-09',
        '### What the brackets become',
      ]) {
        final i = es.indexOf(heading, at);
        expect(i, greaterThan(at), reason: heading);
        at = i;
      }
      // Pairs and table rows give the English and the Spanish.
      expect(es, contains('\n  es: '));
      expect(es, contains('| Key | EN | es |'));
    });

    test('a terminology written as plain text keeps its layout', () {
      final fr = aiReviewSection(
        Language.fr,
        terminology: '  square            case',
      );
      expect(fr, contains('```text\n  square            case\n```'));
      expect(aiReviewSection(Language.fr), contains('(Not supplied.)'));
    });

    test('Portugal is shown only where it differs from Brazil, with both', () {
      final pt = aiReviewSection(Language.ptPt);
      expect(pt, contains('only where Portugal differs from Brazil'));
      expect(pt, contains('\n  pt-BR: '));
      expect(pt, contains('\n  pt-PT: '));
      expect(pt, contains('| EN | pt-BR | pt-PT |'));
      // Every pair it shows differs.
      final pairs = RegExp(r'\n  pt-BR: (.*)\n  pt-PT: (.*)\n').allMatches(pt);
      expect(pairs, isNotEmpty);
      for (final m in pairs) {
        expect(m.group(1), isNot(m.group(2)));
      }
    });

    test('the file of all languages has them once each, in the order '
        'asked for, with Romanian first', () {
      final all = aiReviewFile(<Language>[Language.ro, Language.pl]);
      expect(all, startsWith('# Translation review for an AI: all languages'));
      expect(all, contains('**Romanian:**'));
      expect('# Instructions for the reviewer'.allMatches(all).length, 1);
      expect(
        all.indexOf('\n# Romanian (ro)'),
        lessThan(all.indexOf('\n# Polish (pl)')),
      );
      expect(all, contains('Known open points'));
      expect(aiReviewLanguages.first, Language.ro);
      expect(aiReviewLanguages, hasLength(6));
    });

    test('every statement kind has a sample, and those that count people '
        'are told with the cats and the mouse and at Christmas', () {
      final samples = aiStatementSamples();
      final kinds = <String>{
        for (final s in catalogue())
          if (s.group == 'statement') s.kind,
      };
      expect(
        samples.map(((String, String, Object, Object, Object) s) => s.$1),
        containsAll(kinds),
      );
      final counted = samples
          .where(
            ((String, String, Object, Object, Object) s) =>
                s.$1 == 'others in the area: everyone',
          )
          .map(((String, String, Object, Object, Object) s) => s.$2)
          .toSet();
      expect(counted, containsAll(<String>['cats, the mouse', 'Christmas']));
    });

    test('the lessons given in full are lessons', () {
      final ids = lessonLines().map((LessonLine l) => l.lessonId).toSet();
      expect(ids, containsAll(aiReviewLessons));
    });
  });
}
