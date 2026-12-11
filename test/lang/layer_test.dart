// The wording layer itself (docs/features/Translation.md): the marks, the
// list of languages, the language setting, American English, and the
// marked language the other tests lean on.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/en/en_gb.dart';
import 'package:ruby/engine/lang/en/en_us.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/todo.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wording.dart' show describeClue, describeSolved;
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../engine/fixtures.dart';
import '../support/marked_wording.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  group('marks', () {
    const marked =
        'She was [[beside|beside]] a **[[obj:block:table|table]]** in '
        '**[[rowcol|row 3]]**; he was **not** in **[[rowcol|row 3]]**.';

    test('a sentence without its links has only bold marks', () {
      expect(
        stripLinks(marked),
        'She was beside a **table** in **row 3**; he was **not** in '
        '**row 3**.',
      );
      expect(
        plainText(marked),
        'She was beside a table in row 3; he was not in row 3.',
      );
      expect(linksOf(marked), <String>[
        'beside',
        'obj:block:table',
        'rowcol',
        'rowcol',
      ]);
    });

    test('a term is linked where it is first said, an object every time', () {
      final once = firstLinks('$marked A **[[obj:block:table|table]]** again.');
      expect(linksOf(once), <String>[
        'beside',
        'obj:block:table',
        'rowcol',
        'obj:block:table',
      ]);
      expect(stripLinks(once), stripLinks('$marked A **table** again.'));
    });

    test('the pieces read as the sentence, a link is bold, and a linked '
        'word that is not bold in the plain sentence still is as a link', () {
      final spans = spansOf(firstLinks(marked));
      expect(spans.map((ClueSpan s) => s.text).join(), plainText(marked));
      final beside = spans.firstWhere((ClueSpan s) => s.term == 'beside');
      expect(beside.text, 'beside');
      expect(beside.bold, isTrue);
      expect(spans.first.text, 'She was ');
      expect(spans.first.bold, isFalse);
      final not = spans.firstWhere((ClueSpan s) => s.text == 'not');
      expect(not.bold, isTrue);
      expect(not.term, isNull);
      expect(
        spans.where((ClueSpan s) => s.term == 'rowcol').single.text,
        'row 3',
      );
    });

    test('a link names its object by its English name and its kind', () {
      expect(objectOfLink('obj:sit:long sofa'), (name: 'long sofa', sit: true));
      expect(objectOfLink('obj:block:small table'), (
        name: 'small table',
        sit: false,
      ));
      expect(objectOfLink('beside'), isNull);
      expect(
        objectLinkOf(const ObjectKind('t', 'small table', canOccupy: false)),
        'obj:block:small table',
      );
    });
  });

  group('languages', () {
    test('the eight of the ruling of 2026-12-01, in the order of their '
        'English names', () {
      expect(Language.values.map((Language l) => l.code), <String>[
        'en-GB',
        'en-US',
        'fr',
        'de',
        'it',
        'pl',
        'pt-BR',
        'pt-PT',
        'ro',
        'es',
      ]);
      final names = <String>[for (final l in Language.values) l.englishName];
      expect(names, <String>[...names]..sort());
      for (final l in Language.values) {
        expect(Language.byCode(l.code), l);
        expect(l.ownName, isNotEmpty);
        // A flag is two regional-indicator letters.
        expect(l.flag.runes, hasLength(2));
        expect(
          l.flag.runes.every((int r) => r >= 0x1F1E6 && r <= 0x1F1FF),
          isTrue,
        );
      }
      expect(Language.byCode('nl'), isNull);
      expect(Language.byCode(null), isNull);
    });

    test('a phone is met in the nearest language', () {
      expect(Language.forLocale('en', 'US'), Language.enUs);
      expect(Language.forLocale('en', 'GB'), Language.enGb);
      expect(Language.forLocale('en', 'AU'), Language.enGb);
      expect(Language.forLocale('en'), Language.enGb);
      expect(Language.forLocale('pt', 'BR'), Language.ptBr);
      expect(Language.forLocale('pt', 'PT'), Language.ptPt);
      expect(Language.forLocale('pt', 'AO'), Language.ptPt);
      expect(Language.forLocale('fr', 'CA'), Language.fr);
      expect(Language.forLocale('es', 'MX'), Language.es);
      expect(Language.forLocale('ro'), Language.ro);
      expect(Language.forLocale('pl'), Language.pl);
      expect(Language.forLocale('it', 'CH'), Language.it);
      expect(Language.forLocale('de', 'AT'), Language.de);
      expect(Language.forLocale('nl', 'NL'), isNull);
    });

    test('APP-L10N-002 only complete languages are offered; a language under way is in '
        'the list and answers nothing', () {
      for (final l in Language.values) {
        expect(
          availableLanguages.contains(l),
          wordings[l]!.ready,
          reason: '$l',
        );
      }
      // A stub is known by being a WordingTodo, not by which member it
      // fails on (2026-12-01): a language being written extends
      // WordingBase with `ready` false and answers what it has.
      for (final l in Language.values) {
        final w = wordings[l]!;
        if (w.ready || w is! WordingTodo) continue;
        expect(() => w.menuLabel, throwsUnimplementedError, reason: l.code);
      }
      // The stub itself, whether or not a language still uses it.
      const stub = _Stub();
      expect(stub.ready, isFalse);
      expect(() => stub.menuLabel, throwsUnimplementedError);
      expect(
        () => stub.packLine('home', '5x5', 5, Mode.cat),
        throwsUnimplementedError,
      );
    });
  });

  group('the language setting', () {
    test('a test reads English (UK), and Progress.init puts it back', () {
      expect(Progress.language.value, Language.enGb);
      expect(words, isA<WordingEnGb>());
      expect(words, isNot(isA<WordingEnUs>()));
      Progress.setLanguage(Language.enUs);
      expect(activeLanguage, Language.enUs);
      Progress.init(MemoryStore());
      expect(activeLanguage, Language.enGb);
      expect(Progress.language.value, Language.enGb);
    });

    test('the chosen language is saved, comes back, and speaks at once', () {
      final store = MemoryStore();
      Progress.init(store);
      final c = parseCase(starterCase);
      final before = describeSolved(c, c.solution!);
      Progress.setLanguage(Language.enUs);
      expect(store.read('language'), 'en-US');
      expect(words.restartButton, 'Start over');
      Progress.init(MemoryStore());
      expect(words.restartButton, 'Start again');
      Progress.init(store);
      expect(Progress.language.value, Language.enUs);
      expect(words.restartButton, 'Start over');
      expect(describeSolved(c, c.solution!), before);
    });

    test('a language that is not offered is refused, saved or chosen', () {
      final missing = Language.values.where(
        (Language l) => !availableLanguages.contains(l),
      );
      for (final l in missing) {
        Progress.setLanguage(l);
        expect(Progress.language.value, Language.enGb);
        Progress.init(MemoryStore()..write('language', l.code));
        expect(Progress.language.value, Language.enGb);
        expect(Progress.startLanguage(l), Language.enUs);
      }
      Progress.init(MemoryStore()..write('language', 'tlh'));
      expect(Progress.language.value, Language.enGb);
    });

    test("a fresh install starts in the phone's language when the game "
        'has it, and in American English otherwise', () {
      expect(Progress.startLanguage(Language.enGb), Language.enGb);
      expect(Progress.startLanguage(Language.enUs), Language.enUs);
      expect(Progress.startLanguage(null), Language.enUs);
      Progress.init(MemoryStore(), fallback: Language.enUs);
      expect(Progress.language.value, Language.enUs);
      // What was chosen wins over the phone.
      Progress.init(
        MemoryStore()..write('language', 'en-GB'),
        fallback: Language.enUs,
      );
      expect(Progress.language.value, Language.enGb);
    });

    test('one wording can be used for a while and the other comes back', () {
      Progress.setLanguage(Language.enUs);
      expect(withWording(english, () => words.restartButton), 'Start again');
      expect(words.restartButton, 'Start over');
    });
  });

  group('English (US)', () {
    const us = WordingEnUs();
    const gb = WordingEnGb();

    test('says an object, an area, a floor, a find and a title its own '
        'way, with "a" or "an" to match', () {
      final c = parseCase('''
case test-us
title The Favourite Torch
setting office
area C Canteen
area P Car Park
kind b block bin
kind a sit armchair
grid Ground_Floor 2 2
C.. Cb.
Cb. C..
grid First_Floor 2 2
P.. Pa.
Pa. P..
person A Anna f
person B Ben m
silent V Vera f''');
      // Two of each: one alone is "the bin" (GEN-074).
      String say(Wording w, Clue clue) =>
          stripLinks(w.clue(c, clue, Mode.detective));
      expect(say(gb, const Is(0, BesideKind(0))), 'She was beside a **bin**.');
      expect(
        say(us, const Is(0, BesideKind(0))),
        'She was beside a **trash can**.',
      );
      expect(say(us, const Is(1, OnKind(1))), 'He was on an **armchair**.');
      expect(
        say(us, const Is(0, InArea(<int>{0, 1}))),
        'She was in the **Cafeteria** or the **Parking Lot**.',
      );
      expect(
        say(gb, const Is(0, InGrid(0))),
        'She was on the **Ground Floor** grid.',
      );
      expect(
        say(us, const Is(0, InGrid(0))),
        'She was on the **First Floor** grid.',
      );
      expect(
        say(us, const Is(0, InGrid(1))),
        'She was on the **Second Floor** grid.',
      );
      expect(us.square(c, 4), 'column 1, row 1 (Second Floor)');
      expect(gb.square(c, 4), 'column 1, row 1 (First Floor)');
      expect(gb.caseTitle(c.id, c.title), 'The Favourite Torch');
      expect(us.caseTitle(c.id, c.title), 'The Favorite Flashlight');
      expect(us.caseTitle(c.id, 'The Cosy Mitten'), 'The Cozy Mitten');
      expect(us.caseTitle(c.id, 'Clue Board'), 'Clue Board');
      // The link still carries the British name: it is the object's key.
      expect(
        linksOf(us.clue(c, const Is(0, BesideKind(0)), Mode.detective)),
        <String>['beside', 'obj:block:bin'],
      );
      expect(us.name(NameKind.find, 'wool'), 'ball of yarn');
      expect(gb.name(NameKind.find, 'wool'), 'ball of wool');
      expect(
        us.personName(
          const Person(id: 'M', name: 'Mrs Claus', gender: Gender.female),
        ),
        'Mrs. Claus',
      );
    });

    test('differs from English (UK) in nothing but what its tables list', () {
      // Every statement of every shipped everyday case whose names are
      // the same in both reads the same in both.
      var same = 0;
      for (final pack in casePacks.values) {
        for (final text in pack.take(20)) {
          final c = parseCase(text);
          final renamed =
              c.kinds.any((ObjectKind k) => usObjects.containsKey(k.name)) ||
              c.areas.any((AreaDef a) => usAreas.containsKey(a.name)) ||
              c.grids.any((GridDef g) => usGrids.containsKey(g.label));
          if (renamed) continue;
          for (final clue in c.clues) {
            expect(
              us.clue(c, clue, Mode.detective),
              gb.clue(c, clue, Mode.detective),
            );
            same++;
          }
        }
      }
      expect(same, greaterThan(300));
    });

    test('its lesson lines are lines the lessons have', () {
      final sources = <String>{
        for (final lesson in lessons) ...<String>[
          readHeader(lesson.text).title,
          lesson.teaches,
          for (final step in lesson.steps) ...<String>[step.title, step.text],
        ],
      };
      expect(usLessons.keys, everyElement(isIn(sources)));
      for (final said in usLessons.values) {
        expect(said, isNot(contains('tick')));
      }
    });
  });

  group('the marked language of the tests', () {
    test('marks every getter the interface has', () {
      final source = File('lib/engine/lang/words.dart').readAsStringSync();
      final getters = <String>[
        for (final Match m in RegExp(
          r'^  String get (\w+);',
          multiLine: true,
        ).allMatches(source))
          m.group(1)!,
      ];
      expect(getters.length, greaterThan(30));
      expect(markedGetters, getters);
    });

    test('marks everything the catalogue says', () {
      const w = MarkedWording();
      for (final s in catalogue()) {
        // What fills a lesson's placeholder stands inside a marked line.
        if (s.group == 'lesson') continue;
        // The books' own words are printed, never on a screen (2026-12-08,
        // APP-L10N-004): the marked language is for the screens.
        if (s.group == 'book') continue;
        for (final line in s.say(w).split('\n')) {
          expect(
            line,
            startsWith(mark),
            reason: '${s.group} / ${s.kind} / ${s.form}',
          );
        }
      }
    });
  });

  test('the catalogue has every kind of statement the shipped cases and '
      'lessons make, and English says each as before', () {
    final kinds = <String>{
      for (final s in catalogue())
        if (s.group == 'statement') s.kind,
    };
    final shipped = <String>{};
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
      for (final lesson in lessons) lesson.text,
    ]) {
      final c = parseCase(text);
      for (final clue in <Clue>[...c.clues, ...c.extras]) {
        shipped.add(kindOf(clue));
      }
    }
    expect(shipped.difference(kinds), isEmpty);
    expect(kinds.length, greaterThan(40));
    // The glossary's terms are all said by some statement of the list.
    final said = <String>{
      for (final s in catalogue())
        if (s.clue != null) ...termsOfClue(s.clue!, s.c),
    };
    for (final term in glossary) {
      if (term.linked) expect(said, contains(term.id));
    }
    // The plain sentence is the marked one without its links.
    final c = parseCase(starterCase);
    // The case has one stool: "the stool" (GEN-074, 2026-12-05).
    expect(describeClue(c, c.clues.first), 'She was on the **stool**.');
    expect(
      words.clue(c, c.clues.first, Mode.detective),
      'She was [[on|on]] the **[[obj:sit:stool|stool]]**.',
    );
  });
}

/// A language nobody has written yet, as todo.dart stands in for one.
class _Stub extends WordingTodo {
  const _Stub();

  @override
  Language get language => Language.fr;
}
