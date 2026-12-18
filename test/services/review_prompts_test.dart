// The review prompts with context of 2026-12-04: a primer pasted first,
// then one file per language (lib/services/review_prompts.dart, written
// out by `dart run tool/write_review.dart prompts`;
// docs/features/Translation.md, "The review prompts").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/services/review_prompts.dart';

void main() {
  group('the review prompts', () {
    test('the primer explains the game, the rules and the answer, and '
        'names every English picture', () {
      final primer = reviewPrimer();
      expect(primer, startsWith('# Translation review of a phone game'));
      for (final words in <String>[
        'Detective',
        'Cats',
        'Christmas',
        'a child of ten',
        'One meaning per word',
        '`**bold**`',
        '`[[id|word]]`',
        '`{A}`',
        'Never exceed the limit',
        '| Key or English source | Current | Corrected | Why |',
        'I will now send one language at a time',
      ]) {
        expect(primer, contains(words), reason: words);
      }
      for (final (String name, String _) in primerShots) {
        expect(primer, contains('`images/$name`'));
      }
    });

    test('the index gives the order of use and what to attach', () {
      final index = reviewIndex();
      expect(index, contains('`00_context.md`'));
      for (final language in reviewedLanguages) {
        expect(index, contains('`${language.code}.md`'));
        expect(index, contains('`images/${language.code}/01_main_page.png`'));
      }
      expect(reviewedLanguages, isNot(contains(Language.enGb)));
    });

    test('a language file: a short reminder, its pictures, then every '
        'section with the place and the limit of its strings', () {
      final fr = reviewLanguageFile(
        Language.fr,
        terminology: '  square   case',
      );
      expect(fr, startsWith('# French (fr): translation review'));
      expect(fr, contains('> **Reminder:**'));
      expect(fr, contains('`images/fr/02_case_screen.png`'));
      expect(fr, isNot(contains('## The game')));
      var at = 0;
      for (final heading in <String>[
        '## fr 1. Terminology',
        '  square   case',
        '## fr 2. The words of the screens',
        '| Key | Where | Limit | English | Current (fr) |',
        '## fr 3. Names',
        '### Areas, place by place',
        '### The Christmas cast',
        '## fr 4. Statements',
        '**Where (every row):**',
        '### Forms most worth a native eye',
        '## fr 5. The lines of a case',
        '## fr 6. Hints',
        '## fr 7. The glossary',
        '## fr 8. The lessons',
        '### lesson-01',
        '- rows like `lesson-01 title`:',
        '### What the brackets become',
      ]) {
        final i = fr.indexOf(heading, at);
        expect(i, greaterThanOrEqualTo(at), reason: heading);
        at = i;
      }
      // The hint that names the person (owner, 2026-12-04), as worded now.
      expect(
        fr,
        contains('**Anna** was not in a row or column that is already taken.'),
      );
      // A door label with its budget.
      expect(
        fr,
        contains('| modeLabel detective | Main page > a door: its label'),
      );
      expect(fr, contains('about 16 characters'));
    });

    test('English (US) and Portugal show only what differs, Portugal with '
        'the Brazilian text beside it', () {
      final us = reviewLanguageFile(Language.enUs);
      expect(us, contains('Only what English (US) says differently'));
      expect(us, contains('Licenses'));
      expect(us, isNot(contains('| hintButton |')));
      final pt = reviewLanguageFile(Language.ptPt);
      expect(pt, contains('| pt-BR | Current (pt-PT) |'));
    });

    test('an entry about the thing of a case is also said about a real '
        'case, one that reads differently from the fixed one', () {
      final solved = catalogue().firstWhere(
        (Saying s) =>
            s.group == 'case' &&
            s.kind == 'the solved line' &&
            s.form == 'detective, ruby',
      );
      expect(realCaseFor(solved.wants!), isNotNull);
      final example = realExample(solved, english);
      expect(example, isNotNull);
      expect(example, isNot(solved.say(english)));
      expect(example, contains('ruby'));
      // None for an entry about the fixed case's own squares.
      final statement = catalogue().firstWhere(
        (Saying s) => s.group == 'statement',
      );
      expect(realExample(statement, english), isNull);
      expect(
        realCaseFor(const Wants(Mode.christmas, find: 'no such thing')),
        isNull,
      );
    });

    test('a long file is cut into parts at its sections, each with the '
        'head and the terminology table', () {
      const text =
          '# X (xx): head\n\n> reminder\n\n'
          '## xx 1. Terminology\n\nTERMS\n\n'
          '## xx 2. Screens\n\naaaa\n\n'
          '## xx 3. Names\n\nbbbb\n\n'
          '## xx 4. Lessons\n\ncccccccccccccccccccc\n\n'
          '---\n\nEnd of X.';
      final parts = reviewParts(text, 'xx', limit: 60);
      expect(parts.keys, <String>['xx_part1.md', 'xx_part2.md']);
      final first = parts['xx_part1.md']!;
      expect(first, startsWith('# X (xx): head'));
      expect(first, contains('part 1 of 2'));
      expect(first, contains('sections 2, 3 (Screens; Names)'));
      expect(first, contains('TERMS'));
      expect(first, contains('bbbb'));
      expect(first, isNot(contains('cccc')));
      final second = parts['xx_part2.md']!;
      expect(second, contains('section 4 (Lessons)'));
      expect(second, contains('TERMS'));
      expect(second, isNot(contains('End of X.')));
      expect(second, endsWith('verdict and the terminology changes.\n'));
      expect(reviewParts('# no sections', 'xx'), <String, String>{
        'xx.md': '# no sections',
      });
    });

    test("the primer lists the owner's settled rulings of 2026-12-07, each "
        'with its reason', () {
      final primer = reviewPrimer();
      for (final words in <String>[
        '## Settled, not to be fixed',
        'Nothing is stolen in any mode',
        '"People", never "suspects"',
        'LARGE bookcase',
        'Toy Workshop',
        "tab is the room's whole name",
        'IN the bathtub',
        'People can be in it.',
        'Cats may sit on statues',
        '"pe sanie"',
        '"în cafenea"',
        'in the plural when the case has two or more',
        'names only objects the piece could reach',
        '`[[area:N|word]]`',
        '`[[water:N|word]]`',
        '"Grid", never "map"',
        'The list of languages',
        '"Next to" and "beside" are two words',
        'Santa and Mrs Claus',
      ]) {
        expect(primer, contains(words), reason: words);
      }
      final settled = primer.substring(
        primer.indexOf('## Settled'),
        primer.indexOf('## How each language file'),
      );
      for (final line in settled.split('\n')) {
        if (!line.startsWith('- **') || line.contains('flags')) continue;
        expect(line, contains('*Why'), reason: line);
      }
    });

    test('a language file shows the rule lines and object cards of real '
        'cases: the sitting line and the Christmas rules, singular and '
        'plural, the linked water, the bathtub', () {
      final ro = reviewLanguageFile(Language.ro);
      expect(
        ro,
        contains('### Rule lines and object cards, said about shipped cases'),
      );
      for (final key in <String>[
        // The cats' sitting line (GEN-102, 2026-12-12).
        "cats' sitting line, one object, singular; cat-",
        "cats' sitting line, objects, singular; cat-",
        'the water rule, linked; cat-',
        'objects, plural; christmas',
        'object card, getIn; detective; bathtub',
        // Which two vehicles the file shows follows the pack order (the
        // sleigh until the packs of 2026-12-11; its "pe" is checked below).
        'object card, inside2; christmas; ',
        'objectCovers 2, bathtub; detective',
      ]) {
        expect(ro, contains(key), reason: key);
      }
      expect(ro, contains('[[water:'));
      expect(ro, contains('[[area:'));
      expect(ro, contains(r'pe [[obj:sit:sleigh\|sănii]]'));
    });
  });
}
