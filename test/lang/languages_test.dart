// The checks every language must pass, written once. A language is tested
// as soon as it is offered (`Wording.ready`), or while it is being written
// when RUBY_LANG names it:
//
//     RUBY_LANG=fr flutter test test/lang
//
// What they prove (APP-L10N-001, APP-L10N-002): everything the game can
// say is said in that language without a gap; the marks are right; every
// name has its entry; no lesson line is missing or stale; no two titles
// of a pack read the same.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/title_words.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wording.dart'
    show
        describeRules,
        describeSilent,
        describeSolved,
        markedSolved,
        pieceTitle;
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/services/translation.dart';

import '../support/languages.dart';

/// What is wrong with a finished line, or null: something unfilled, a
/// mark left open.
String? fault(String line) {
  if (line.trim().isEmpty) return 'empty';
  if (line.contains('{') || line.contains('}')) return 'a placeholder';
  if (RegExp(r'\bnull\b').hasMatch(line)) return '"null"';
  if ('**'.allMatches(line).length.isOdd) return 'an open ** mark';
  final plain = stripLinks(line);
  if (plain.contains('[[') || plain.contains(']]')) {
    return 'a broken link mark';
  }
  if (line.contains('****')) return 'an empty bold';
  return null;
}

/// True for a link to a glossary term, not to an object or an area.
bool _isTerm(String id) =>
    !id.startsWith(objectLink) &&
    !id.startsWith(areaLink) &&
    !id.startsWith(waterLink);

/// Every area the sentence [line] of [clue] names is a link to that area,
/// and it links no other (owner, 2026-12-07, problem 111: "Everywhere
/// tappable"), inside the bold it had before: "the **[[area:2|Kitchen]]**".
void _expectAreaLinks(Clue clue, String line, String reason) {
  expect(
    <String>{
      for (final id in linksOf(line))
        if (id.startsWith(areaLink)) id,
    },
    <String>{for (final a in areasOfClue(clue)) areaLinkOf(a)},
    reason: reason,
  );
  expect(
    '[[$areaLink'.allMatches(line).length,
    '**[[$areaLink'.allMatches(line).length,
    reason: reason,
  );
}

/// The English names [c] uses that [w] says differently, as patterns that
/// find them standing alone in a sentence.
///
/// A key that is also how this language says another name of the case is
/// left out, and so is one the language lists in `sameAsEnglish` (an
/// English word that is also a word of its own, like the French "car"): in American English the British "Ground Floor" is the "First
/// Floor", and a case has both.
List<(String, RegExp)> foreignNames(Wording w, CaseDef c) {
  final names = <(NameKind, String)>[
    for (final a in c.areas) (NameKind.area, a.name),
    for (final k in c.kinds) (NameKind.object, k.name),
    for (final g in c.grids) (NameKind.grid, g.label),
  ];
  // An area is said as its place says it.
  String name(NameKind kind, String key) =>
      w.name(kind, key, place: kind == NameKind.area ? c.setting : null);
  final said = <String>{
    for (final (NameKind kind, String key) in names) name(kind, key),
  };
  return <(String, RegExp)>[
    for (final (NameKind kind, String key) in names)
      // A key that is a word of a name said ("plant" of English "potted
      // plant", 2026-12-03) is no English left over.
      if (name(kind, key) != key &&
          !said.any(
            RegExp(
              '(?<![\\p{L}])${RegExp.escape(key)}(?![\\p{L}])',
              unicode: true,
            ).hasMatch,
          ) &&
          !w.sameAsEnglish.contains(key))
        (
          key,
          RegExp(
            '(?<![\\p{L}])${RegExp.escape(key)}(?![\\p{L}])',
            unicode: true,
          ),
        ),
  ];
}

void main() {
  tearDown(dropTestWordings);

  test('the list of languages is whole, and each file is its language', () {
    expect(wordings.keys, Language.values);
    for (final l in Language.values) {
      expect(wordings[l]!.language, l);
    }
    // The two Englishes are always there.
    expect(
      availableLanguages,
      containsAll(<Language>[Language.enGb, Language.enUs]),
    );
  });

  for (final language in languagesToTest()) {
    final code = language.code;

    test(
      'APP-L10N-001 [$code] says everything in the catalogue: nothing throws, nothing '
      'is left unfilled, and a statement links its terms and its '
      'objects',
      () {
        final w = speak(language);
        final sayings = catalogue();
        expect(sayings.length, greaterThan(2500));
        for (final s in sayings) {
          final where = '$code ${s.group} / ${s.kind} / ${s.form}';
          final String line;
          try {
            line = s.say(w);
          } on Object catch (e) {
            fail('$where: $e');
          }
          // The books' page range keeps the renderer's "{from}" and "{to}"
          // (owner, 2026-12-08; test/lang/book_words_test.dart checks both).
          // The book code's line keeps "{code}" (2026-12-09); the stuck
          // tip "{page}" and the copyright page's lines "{year}"
          // (2026-12-10, TODO 296 and 298).
          var printed = line;
          for (final mark in switch (s.kind) {
            'bookLine pagesRange' => const <String>['{from}', '{to}'],
            'bookLine appCode' => const <String>['{code}'],
            'bookLine stuckApp' => const <String>['{page}'],
            'bookLine firstEdition' ||
            'bookLine rights' => const <String>['{year}'],
            _ => const <String>[],
          }) {
            printed = printed.replaceAll(mark, '');
          }
          expect(fault(printed), isNull, reason: '$where: "$line"');
          final clue = s.clue;
          if (clue == null) {
            // A card or a hint links only words of the glossary ("its
            // area", owner 2026-12-02) and the objects of the statements
            // it quotes.
            for (final id in linksOf(line)) {
              // A hint saying a barred rule links its areas (problem 111),
              // the cats' water line its water (problem 121).
              if (!_isTerm(id)) {
                continue;
              }
              expect(
                glossary.map((Term t) => t.id),
                contains(id),
                reason: '$where: "$line"',
              );
            }
            continue;
          }
          final c = s.c!;
          final links = linksOf(line);
          final terms = links.where(_isTerm);
          expect(
            terms.toSet(),
            termsOfClue(clue, c).toSet(),
            reason: '$where: "$line"',
          );
          expect(terms.length, terms.toSet().length, reason: '$where: "$line"');
          final objects = <String>{
            for (final k in objectsOfClue(clue)) objectLinkOf(c.kinds[k]),
          };
          expect(
            objects,
            containsAll(<String>{
              ...links.where((String id) => id.startsWith(objectLink)),
            }),
            reason: '$where: "$line"',
          );
          _expectAreaLinks(clue, line, '$where: "$line"');
        }
      },
    );

    test('[$code] every statement, card and line of every shipped case and '
        'lesson is said, linked, and free of English names', () {
      final w = speak(language);
      var seen = 0;
      for (final (CaseDef c, Mode mode) in shippedTellings()) {
        final foreign = foreignNames(w, c);
        void check(String line, String what) {
          final where = '$code ${c.id} ${mode.name} $what';
          expect(fault(line), isNull, reason: '$where: "$line"');
          for (final (String key, RegExp pattern) in foreign) {
            expect(
              pattern.hasMatch(plainText(line)),
              isFalse,
              reason: '$where: "$line" still says "$key"',
            );
          }
          seen++;
        }

        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          final line = w.clue(c, clue, mode);
          check(line, 'statement');
          final links = linksOf(line);
          final terms = links.where(_isTerm);
          expect(
            terms.toSet(),
            termsOfClue(clue, c).toSet(),
            reason: '$code ${c.id}: "$line"',
          );
          _expectAreaLinks(clue, line, '$code ${c.id}: "$line"');
          final objects = <String>{
            for (final k in objectsOfClue(clue)) objectLinkOf(c.kinds[k]),
          };
          expect(
            objects,
            containsAll(<String>{
              ...links.where((String id) => id.startsWith(objectLink)),
            }),
            reason: '$code ${c.id}: "$line"',
          );
        }
        check(describeSilent(c, mode), 'card of the silent one');
        check(describeSolved(c, c.solution!, mode), 'solved line');
        // The area it names opens its card (problem 111), and only that.
        expect(linksOf(markedSolved(c, c.solution!, mode)), <String>[
          areaLinkOf(c.cells[c.solution![c.silent]].area),
        ], reason: '$code ${c.id} ${mode.name} solved line');
        expect(
          stripLinks(markedSolved(c, c.solution!, mode)),
          describeSolved(c, c.solution!, mode),
        );
        for (final rule in describeRules(c)) {
          check(rule, 'rule');
        }
        for (var p = 0; p < c.people.length; p++) {
          check(
            '${pieceTitle(c, p, mode)}'
                '${w.traitsNote(c.people[p].traits)}',
            'card title',
          );
          check(w.personName(c.people[p]), 'name');
          // The letter on the grid is the first letter of the name, but
          // for Santa and Mrs Claus, who have their local names and keep
          // S and M (owner, 2026-12-03: "Moș Crăciun" on the card, S on
          // the disc).
          if (!c.people[p].isLost &&
              !<String>{'Santa', 'Mrs Claus'}.contains(c.people[p].name)) {
            expect(
              w.personName(c.people[p])[0],
              c.people[p].name[0],
              reason: '$code ${c.id}: ${c.people[p].name}',
            );
          }
        }
        check(w.caseTitle(c.id, c.title), 'title');
        check(w.square(c, 0), 'square');
      }
      expect(seen, greaterThan(20000));
    });

    test('[$code] the hints of a sample of cases are said from start to '
        'end', () {
      speak(language);
      final sample = <(CaseDef, Mode)>[];
      var n = 0;
      for (final (CaseDef c, Mode mode) in shippedTellings()) {
        if (n++ % 60 == 0) sample.add((c, mode));
      }
      expect(sample.length, greaterThan(20));
      for (final (CaseDef c, Mode mode) in sample) {
        final s = CaseSession(c);
        var guard = 0;
        while (!s.complete && guard++ < 40) {
          final h = s.hint();
          if (h == null) break;
          final walk = hintWalk(c, s.pos, h, mode: mode);
          // And what a hint says of the same person on a wrong square.
          final astray = CaseSession(c)..pos.setAll(0, s.pos);
          final other = c.cells.indexWhere(
            (Cell x) =>
                c.canOccupy(x.index) &&
                x.index != h.cell &&
                !astray.pos.contains(x.index),
          );
          astray.place(h.person, other);
          final wrong = hintWalk(c, astray.pos, astray.hint()!, mode: mode);
          for (final line in <String>[
            walk.closing,
            for (final p in walk.steps) p.text,
            for (final p in wrong.steps) p.text,
          ]) {
            if (line.isEmpty) continue;
            expect(fault(line), isNull, reason: '$code ${c.id}: "$line"');
          }
          if (s.pos[h.person] >= 0) s.remove(h.person);
          s.place(h.person, h.cell);
        }
      }
    });

    test(
      'APP-L10N-003 [$code] has an entry for every name: objects, areas, places, '
      'grids, looks, finds, lost things and title words',
      () {
        final w = speak(language);
        final keys = nameKeys();
        expect(keys.length, greaterThan(500));
        final missing = <String>[];
        for (final (NameKind kind, String key) in keys) {
          if (!w.knows(kind, key)) {
            missing.add('${kind.name} "$key"');
            continue;
          }
          expect(fault(w.name(kind, key)), isNull, reason: '$code $kind $key');
          final forms = w.forms(kind, key);
          expect(forms, isNotEmpty, reason: '$code $kind $key');
          forms.forEach((String label, String form) {
            expect(fault(form), isNull, reason: '$code $kind $key $label');
          });
        }
        expect(missing, isEmpty, reason: '$code has no entry for these');
      },
    );

    test(
      'APP-L10N-003 [$code] every area of every place has its name and its forms as '
      'that place says them, and a Cabin is a hut in the forest and a '
      'room on the ship',
      () {
        final w = speak(language);
        var pairs = 0;
        for (final s in allSettings) {
          for (final a in s.areas) {
            final where = '$code ${s.id} "${a.name}"';
            final said = w.name(NameKind.area, a.name, place: s.id);
            expect(fault(said), isNull, reason: where);
            final forms = w.forms(NameKind.area, a.name, place: s.id);
            expect(forms, isNotEmpty, reason: where);
            forms.forEach((String label, String form) {
              expect(fault(form), isNull, reason: '$where $label');
            });
            pairs++;
          }
        }
        expect(pairs, greaterThan(150));
        // A place nobody knows gets the general word, and so does no place.
        expect(
          w.name(NameKind.area, 'Kitchen', place: 'nowhere'),
          w.name(NameKind.area, 'Kitchen'),
        );
        // The statement and the tab say the same word, the place's own.
        String cabin(String place) =>
            w.name(NameKind.area, 'Cabin', place: place);
        for (final place in <String>['forest', 'ship']) {
          final c = parseCase(
            'case test-cabin\ntitle The Curious Armchair\nsetting $place\n'
            'area C Cabin\narea D Deck\ngrid G 2 2\nC.. C..\nD.. D..\n'
            'person A Anna f\nsilent V Vera f',
          );
          final line = plainText(
            w.clue(c, const Is(0, InArea(<int>{0})), Mode.detective),
          );
          expect(
            line.toLowerCase(),
            contains(cabin(place).toLowerCase().substring(0, 3)),
            reason: '$code $place: "$line" and the tab "${cabin(place)}"',
          );
        }
        if (isEnglish(language)) {
          expect(cabin('forest'), cabin('ship'));
        } else {
          expect(
            cabin('forest'),
            isNot(cabin('ship')),
            reason: '$code says one word for a hut and for a room of a ship',
          );
        }
      },
    );

    // APP-L10N-003. A name that reads as in English is either a word of
    // this language too ("sofa", "Bank", "Dunes"), and then the language
    // says so in `sameAsEnglish`, or it was forgotten.
    test(
      'APP-L10N-003 [$code] no object, area, place or grid is named as in English, but '
      'the names the language lists as its own words too',
      () {
        if (isEnglish(language)) return;
        final w = speak(language);
        final same = <String>[];
        void check(NameKind kind, String key, {String? place}) {
          final english = wordingOf(Language.enGb).name(kind, key);
          final said = w.name(kind, key, place: place);
          if (said.toLowerCase() != english.toLowerCase()) return;
          if (w.sameAsEnglish.contains(key) ||
              w.sameAsEnglish.contains(english) ||
              w.sameAsEnglish.contains(said)) {
            return;
          }
          same.add('${kind.name} "$key"${place == null ? '' : ' ($place)'}');
        }

        for (final (NameKind kind, String key) in nameKeys()) {
          if (kind == NameKind.object ||
              kind == NameKind.area ||
              kind == NameKind.place ||
              kind == NameKind.grid) {
            check(kind, key);
          }
        }
        for (final s in allSettings) {
          for (final a in s.areas) {
            check(NameKind.area, a.name, place: s.id);
          }
        }
        expect(
          same.toSet(),
          isEmpty,
          reason:
              '$code says these as English does and does not list them in '
              'sameAsEnglish',
        );
      },
    );

    test('[$code] a list is sorted by the alphabet of the language: a '
        'letter with a mark stands with its letter, not after z', () {
      final w = speak(language);
      int order(String a, String b) => w.sortKey(a).compareTo(w.sortKey(b));
      expect(order('Árbol', 'Vitrina'), lessThan(0));
      expect(order('étagère', 'fauteuil'), lessThan(0));
      expect(order('Łóżko', 'Miska'), lessThan(0));
      expect(order('șemineu', 'tablou'), lessThan(0));
      expect(order('abc', 'ABD'), lessThan(0));
      // No name of an object or an area is sorted by a letter outside a
      // to z: that is what put "Árbol" after "Vitrina".
      for (final (NameKind kind, String key) in nameKeys()) {
        if (kind != NameKind.object && kind != NameKind.area) continue;
        final said = w.name(kind, key);
        final first = w.sortKey(said).codeUnitAt(0);
        expect(first, lessThan(128), reason: '$code: "$said"');
      }
    });

    test('[$code] every lesson line has its text, none is stale, and every '
        'step reads whole in every story', () {
      final w = speak(language);
      final sources = <String>{};
      for (final lesson in lessons) {
        final head = readHeader(lesson.text);
        final lines = <String>[
          head.title,
          lesson.teaches,
          for (final step in lesson.steps) ...<String>[step.title, step.text],
        ];
        sources.addAll(lines);
        for (final line in lines) {
          final said = w.lessonString(line, head.id);
          expect(said.trim(), isNotEmpty, reason: '$code ${head.id}: "$line"');
          // A line of names and numbers only ("{A}") is in no language.
          final wordless = !line
              .replaceAll(RegExp(r'\{[^}]*\}'), '')
              .contains(RegExp(r'\p{L}', unicode: true));
          if (!isEnglish(language) &&
              !wordless &&
              !w.sameAsEnglish.contains(said)) {
            expect(
              said,
              isNot(line),
              reason: '$code ${head.id} is not translated: "$line"',
            );
          }
        }
        for (final mode in Mode.values) {
          if (mode == Mode.christmas && !lesson.atChristmas) continue;
          final c = lessonCase(lesson, mode);
          expect(fault(w.caseTitle(c.id, c.title)), isNull);
          expect(fault(lessonText(lesson.teaches, c, mode)), isNull);
          for (final step in lesson.steps) {
            final title = lessonText(step.title, c, mode);
            final text = lessonText(step.text, c, mode);
            final where = '$code ${c.id} ${mode.name} "${step.title}"';
            expect(fault(title), isNull, reason: '$where: "$title"');
            expect(fault(text), isNull, reason: '$where: "$text"');
            // A step is read over a dimmed screen: it stays short. A
            // translation may run a little longer than its English.
            expect(
              title.length,
              lessThanOrEqualTo(lessonTitleMax + 15),
              reason: '$where: "$title"',
            );
            expect(
              text.trim().split(RegExp(r'\s+')).length,
              lessThanOrEqualTo(lessonWordsMax + 15),
              reason: '$where: "$text"',
            );
          }
        }
      }
      // Stale: a text kept for a line the lessons no longer have.
      for (final key in w.lessonSources) {
        final line = key.contains('|') && key.startsWith('lesson-')
            ? key.substring(key.indexOf('|') + 1)
            : key;
        expect(
          sources,
          contains(line),
          reason: '$code has a text for a line that is gone: "$key"',
        );
      }
    });

    test('[$code] no two titles of a pack read the same, and no title word '
        'stands for two', () {
      final w = speak(language);
      // Each mode's cases (GEN-033 as amended on 2026-12-03: a title
      // names its find and an area, and comes once in its mode).
      final packs = <String, List<String>>{
        'detective': <String>[for (final p in casePacks.values) ...p],
        'christmas': christmasPackCases,
        'cat': catPackCases,
      };
      packs.forEach((String pack, List<String> texts) {
        final seen = <String, String>{};
        for (final text in texts) {
          final head = readHeader(text);
          final said = w.caseTitle(head.id, head.title);
          expect(fault(said), isNull, reason: '$code ${head.id}');
          final before = seen[said];
          expect(
            before,
            isNull,
            reason:
                '$code $pack: "$before" and "${head.title}" both '
                'read "$said"',
          );
          seen[said] = head.title;
        }
      });
      // A title names its place by its noun (GEN-033), in every language.
      void distinct(NameKind kind, Iterable<String> keys, {String? place}) {
        final seen = <String, String>{};
        for (final key in keys.toSet()) {
          final said = w.name(kind, key, place: place);
          expect(
            seen[said],
            isNull,
            reason: '$code: "${seen[said]}" and "$key" both read "$said"',
          );
          seen[said] = key;
        }
      }

      distinct(NameKind.titleNoun, <String>[
        for (final s in allSettings) ...s.titles,
        for (final l in lostThings) lostTitleNoun(l),
      ]);
      distinct(NameKind.titleAdjective, titleAdjectives);
      distinct(NameKind.titleAdjective, christmasTitleAdjectives);
      // Two objects, two areas or two grids of one place keep two names.
      for (final s in allSettings) {
        distinct(NameKind.object, <String>[for (final k in s.kinds) k.name]);
        distinct(NameKind.area, <String>[
          for (final a in s.areas) a.name,
        ], place: s.id);
        distinct(NameKind.grid, s.gridNames);
      }
    });

    test('[$code] every term of the glossary has a title and a text in '
        'every story, and its picture a sentence that links it', () {
      final w = speak(language);
      for (final term in glossary) {
        expect(fault(w.termTitle(term.id)), isNull, reason: term.id);
        for (final mode in Mode.values) {
          expect(
            fault(w.termText(term.id, mode)),
            isNull,
            reason: '$code ${term.id} ${mode.name}',
          );
        }
        final picture = TermPicture.of(term);
        if (picture == null) continue;
        expect(
          picture.linked().where((ClueSpan s) => s.term == term.id),
          hasLength(1),
          reason: '$code ${term.id}: ${picture.example()}',
        );
      }
    });
  }
}
