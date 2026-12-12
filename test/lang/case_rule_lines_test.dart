// The rule lines of a case name the case's own areas and objects (owner,
// 2026-12-05, problem 102, approved): the reindeer and Frosty (GEN-071,
// "Shorter list"; with the seats of problems 105 and 106) and the cats'
// climbing line (GEN-073, "List, or 'all but'"). The pack cases are picked
// by what they hold, not by id: the packs are made again often.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart'
    show areaLinkOf, areaOfLink, areaSquares, objectLinkOf, waterLink;
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/en/en_statements.dart'
    show enBareAreas, enPlural;
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/story.dart';

/// A small Christmas case in the Cabin: the Parlour (A), the Snowy Yard
/// (B, "Yard" in English) and the Kitchen (C), a sleigh in the yard.
String cabin(String barred) =>
    'case christmas-tutorial-001\n'
    'title The Missing Present in the Snowy Yard\n'
    'setting cabin\nlost present\n'
    'area A Parlour\narea B Snowy Yard\narea C Kitchen\n'
    'kind f block fireplace\nkind s sit sleigh\nkind l block lantern\n'
    'kind j block kitchen worktop\n'
    'grid Cabin 4 4\n'
    'B.. A.. A.. C..\nBl. B.. Af. C..\nBs. Bl. C.. C..\nC.. C.. Cj1 Cj1\n'
    'person B Blitzen m\nperson J Juniper f\nperson M Mrs_Claus f\n'
    'silent ? Present m\n'
    '$barred\n'
    'clue B is row 2\nclue J is in A\nclue M is beside j\n';

/// A Cats case at home: a stool, a rug, a table, a shelf, a stove, a
/// fireplace. [climb] the kinds cats may sit on although they block.
String home({String climb = 't h', String kinds = ''}) =>
    'case cat-test-001\n'
    'title The Quiet Kitchen\n'
    'setting home\n'
    'area K Kitchen\narea G Garden\n'
    'kind c sit stool\nkind r sit round rug\nkind t block small table\n'
    'kind h block shelf\n$kinds'
    'grid Home 4 4\n'
    'Kc. Kr. Kt. G..\n'
    'Kh. K.. K.. G..\n'
    '${kinds.contains(' stove') ? 'Ko.' : 'K..'} K.. '
    '${kinds.contains(' fireplace') ? 'Kf.' : 'K..'} G..\n'
    'K.. K.. K.. G..\n'
    'person A Anna f\nperson B Ben m\nperson C Cora f\nsilent D Dan m\n'
    'climb $climb\n'
    'clue A is on c\n';

void main() {
  final en = wordings[Language.enGb]!;
  final ro = wordings[Language.ro]!;

  group('GEN-071 the barred line names the case', () {
    test('GEN-071 the approved shapes, in English and Romanian', () {
      // Two areas barred, one open: the open one is named.
      final only = parseCase(cabin('barred animals B A C'));
      expect(
        stripLinks(en.barredRule(only, only.barred.single, Mode.christmas)),
        'Reindeer stay only in the Yard.',
      );
      expect(
        stripLinks(ro.barredRule(only, only.barred.single, Mode.christmas)),
        'Renii stau doar în curte.',
      );
      // One barred, two open: the barred one is named.
      final few = parseCase(cabin('barred outdoors M A'));
      expect(
        stripLinks(en.barredRule(few, few.barred.single, Mode.christmas)),
        'Mrs Claus never goes in the Parlour.',
      );
      expect(
        stripLinks(ro.barredRule(few, few.barred.single, Mode.christmas)),
        'Doamna Crăciun nu intră în salon.',
      );
      // With the sleigh of the rule.
      final sleigh = parseCase(cabin('barred animals B A C off s'));
      expect(
        stripLinks(en.barredRule(sleigh, sleigh.barred.single, Mode.christmas)),
        'Reindeer stay only in the Yard, never on the sleigh.',
      );
      expect(
        stripLinks(ro.barredRule(sleigh, sleigh.barred.single, Mode.christmas)),
        'Renii stau doar în curte, niciodată pe sanie.',
      );
      final few2 = parseCase(cabin('barred animals B A off s'));
      expect(
        stripLinks(en.barredRule(few2, few2.barred.single, Mode.christmas)),
        // One list (owner, 2026-12-12, the gameplay audit C-21; "Reindeer
        // don't go in the Parlour, never on the sleigh." until then).
        'Reindeer never go in the Parlour or on the sleigh.',
      );
      expect(
        stripLinks(ro.barredRule(few2, few2.barred.single, Mode.christmas)),
        // Its own verb for the object (owner, 2026-12-08, Romanian row 24).
        'Renii nu intră în salon și nu stau niciodată pe sanie.',
      );
      // Off the sleigh only.
      final off = parseCase(cabin('barred animals B off s'));
      expect(
        stripLinks(en.barredRule(off, off.barred.single, Mode.christmas)),
        'Reindeer never go on the sleigh.',
      );
      expect(
        stripLinks(ro.barredRule(off, off.barred.single, Mode.christmas)),
        'Renii nu stau niciodată pe sanie.',
      );
      // A tie names the barred list.
      final tie = parseCase(
        cabin('barred animals B A')
            .replaceFirst('area C Kitchen', 'area C Kitchen\narea D Porch')
            .replaceFirst('C.. C.. Cj1 Cj1', 'D.. C.. Cj1 Cj1'),
      );
      expect(barredLine(tie, tie.barred.single).only, isFalse);
    });

    test('GEN-071 a rule that bars nothing in the case says nothing', () {
      final c = parseCase(cabin('barred animals B A C'));
      final none = c.copyWith(
        barred: const <Barred>[
          Barred(BarredRule.animals, <int>[0], <int>[]),
        ],
      );
      for (final w in wordings.values) {
        expect(w.barredRule(none, none.barred.single, Mode.christmas), '');
        expect(w.rules(none, Mode.christmas), isEmpty);
      }
    });

    test('GEN-071 pack cases: the shorter list, only the areas it names, '
        'and a line in every language', () {
      var only = 0;
      var barred = 0;
      var kinds = 0;
      for (final text in christmasPackCases) {
        final c = parseCase(text);
        for (final b in c.barred) {
          final line = barredLine(c, b);
          if (line.isEmpty) continue;
          final open = c.areas.length - b.areas.length;
          expect(line.only, open < b.areas.length && open > 0, reason: c.id);
          final said = stripLinks(en.barredRule(c, b, Mode.christmas));
          for (var a = 0; a < c.areas.length; a++) {
            final name = en.name(
              NameKind.area,
              c.areas[a].name,
              place: c.setting,
            );
            if (line.areas.contains(a)) {
              // "in the Engine", but "in 1st Class": the train's classes
              // take no article (named in a barred line since the Snow
              // Train casts reindeer again, night of 2026-12-10, GEN-092;
              // "1st Class" and "2nd Class" since the station, GEN-100;
              // "at Platform 1", owner 2026-12-12).
              final article = enBareAreas.contains(c.areas[a].name);
              expect(
                said,
                contains(article ? ' $name' : ' the $name'),
                reason: c.id,
              );
            }
          }
          for (final k in line.kinds) {
            expect(
              said,
              contains('the ${en.name(NameKind.object, c.kinds[k].name)}'),
              reason: c.id,
            );
          }
          if (line.only) {
            only++;
            expect(said, contains(' only '), reason: c.id);
            expect(
              stripLinks(ro.barredRule(c, b, Mode.christmas)),
              contains(' doar '),
              reason: c.id,
            );
          } else if (line.areas.isNotEmpty) {
            barred++;
            // "never goes" / "never go" (owner, 2026-12-12, C-21).
            expect(said, contains(' never go'), reason: c.id);
            expect(
              stripLinks(ro.barredRule(c, b, Mode.christmas)),
              contains(' nu intră '),
              reason: c.id,
            );
          }
          if (line.kinds.isNotEmpty) kinds++;
          for (final w in wordings.values) {
            final l = w.barredRule(c, b, Mode.christmas);
            expect(l, isNotEmpty, reason: '${c.id} ${w.language.name}');
            expect(w.rules(c, Mode.christmas), contains(l));
          }
        }
      }
      expect(only, greaterThan(0));
      expect(barred, greaterThan(0));
      expect(kinds, greaterThan(0));
    });
  });

  group('GEN-073 the cats line names the case', () {
    test('GEN-073 the approved shapes, in English and Romanian', () {
      final every = parseCase(home());
      expect(en.catsClimbLine(every), 'Cats can sit on every object.');
      expect(ro.catsClimbLine(every), 'Pisicile pot sta pe orice obiect.');
      // Each object named is a link to its card (owner, 2026-12-07,
      // problem 111: "Everywhere tappable"); the words are the approved.
      final except = parseCase(home(kinds: 'kind o block stove\n'));
      expect(
        en.catsClimbLine(except),
        'Cats can sit on everything except the '
        '[[obj:block:stove|stove]].',
      );
      expect(
        stripLinks(ro.catsClimbLine(except)),
        'Pisicile pot sta oriunde, în afară de sobă.',
      );
      final list = parseCase(
        home(kinds: 'kind o block stove\nkind f block fireplace\n'),
      );
      expect(
        en.catsClimbLine(list),
        'Cats can also sit on the [[obj:block:small table|small table]] and the '
        '[[obj:block:shelf|shelf]].',
      );
      expect(
        stripLinks(ro.catsClimbLine(list)),
        'Pisicile pot sta și pe masa mică și pe raft.',
      );
      for (final c in <CaseDef>[every, except, list]) {
        expect(en.rules(c, Mode.cat), contains(en.catsClimbLine(c)));
        expect(
          en.rules(c, Mode.detective),
          isNot(contains(en.catsClimbLine(c))),
        );
      }
      // No furniture top, no line.
      final none = parseCase(home().replaceFirst('climb t h\n', ''));
      expect(en.catsClimbLine(none), '');
      expect(ro.catsClimbLine(none), '');
      // The rules card keeps the general line.
      expect(
        en.modeRules(Mode.cat)[1].$1,
        'Cats can also sit on tables, shelves and other furniture.',
      );
    });

    test('GEN-073 pack cases: each form, from what cats may sit on, in '
        'every language', () {
      final seen = <ClimbForm>{};
      for (final text in catPackCases) {
        final c = parseCase(text);
        final line = climbLine(c);
        if (line == null) {
          expect(en.catsClimbLine(c), '');
          continue;
        }
        final (form, kinds) = line;
        seen.add(form);
        final said = stripLinks(en.catsClimbLine(c));
        switch (form) {
          case ClimbForm.every:
            expect(said, 'Cats can sit on every object.');
          case ClimbForm.except:
            expect(c.canBeOnKind(kinds.single), isFalse, reason: c.id);
            expect(said, startsWith('Cats can sit on everything except'));
            expect(ro.catsClimbLine(c), contains(', în afară de '));
          case ClimbForm.list:
            expect(said, startsWith('Cats can also sit '), reason: c.id);
            for (final k in kinds) {
              expect(c.climb, contains(k));
              // In the plural when the case has two or more (problem 127).
              final one = en.name(NameKind.object, c.kinds[k].name);
              expect(
                said,
                contains(objectCount(c, k) > 1 ? enPlural(one) : one),
                reason: c.id,
              );
            }
            expect(ro.catsClimbLine(c), startsWith('Pisicile pot sta și '));
        }
        for (final w in wordings.values) {
          final l = w.catsClimbLine(c);
          expect(l, isNotEmpty, reason: '${c.id} ${w.language.name}');
          expect(w.rules(c, Mode.cat), contains(l));
          // Every object it names opens its card, in every language
          // (problem 111), and nothing else is linked.
          expect(linksOf(l).toSet(), <String>{
            if (form != ClimbForm.every)
              for (final k in kinds) objectLinkOf(c.kinds[k]),
          }, reason: '${c.id} ${w.language.name}: $l');
        }
      }
      expect(seen, contains(ClimbForm.list));
      expect(seen, contains(ClimbForm.every));
      expect(seen, contains(ClimbForm.except));
    });
  });

  group('GEN-070 the water line links the water', () {
    test('GEN-070 pack cases: the rule line says the water rule word for '
        'word, its word for the water a link to the closed area, in every '
        'language (owner, 2026-12-07, problem 111); the link lights only the '
        'water squares, not a raft (problem 121)', () {
      var seen = 0;
      var withObjects = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        final closed = <int>[
          for (var a = 0; a < c.areas.length; a++)
            if (c.areas[a].closed) a,
        ];
        if (closed.isEmpty) continue;
        seen++;
        for (final w in wordings.values) {
          final l = (w as WordingBase).catsWaterLine(c);
          final where = '${c.id} ${w.language.name}: $l';
          expect(w.rules(c, Mode.cat), contains(l), reason: where);
          // The bath line, or the boat or raft line (owner, 2026-12-09,
          // B6 and R16), or the plain rule: [catsWaterPlain].
          expect(stripLinks(l), w.catsWaterPlain(c), reason: where);
          expect(
            <String>[
              w.catsWaterRule,
              w.catsWaterBathRule,
              if (floatOf(c).isNotEmpty) w.catsWaterFloatRule(floatOf(c)),
            ],
            contains(stripLinks(l)),
            reason: where,
          );
          // A water link since problem 121 (owner, 2026-12-07): it opens
          // the area's card and lights only the water. With a bathtub on
          // the grid, the bath's word is a link to its card too (owner,
          // 2026-12-10, TODO 304).
          // The raft, the boat and the canoe a cat may sit on are links
          // to their cards too (owner, 2026-12-10, TODO 313: "make the
          // 'raft' bolded too"), each its own word.
          String kindLink(String name) =>
              objectLinkOf(c.kinds.firstWhere((k) => k.name == name));
          expect(linksOf(l), <String>[
            // Every water of the case in one link (GEN-094: a Pond and
            // its Stream).
            '$waterLink${closed.join(',')}',
            if (hasBath(c)) kindLink(bathKind),
            for (final f in floatOf(c))
              kindLink(
                catFloatKinds.entries.firstWhere((e) => e.value == f).key,
              ),
          ], reason: where);
          for (final f in floatOf(c)) {
            final name = catFloatKinds.entries
                .firstWhere((e) => e.value == f)
                .key;
            expect(
              l,
              contains(link(kindLink(name), w.catsFloatWord(f))),
              reason: where,
            );
          }
          // The tap on the water itself still says the plain rule.
          expect(w.catsWaterRule, isNot(contains('[[')), reason: where);
        }
        // The water it lights: the bare squares of the closed area, never a
        // square with an object on it (a raft, a boat, a footbridge).
        final id = '$waterLink${closed.join(',')}';
        final lit = areaSquares(c, id);
        expect(areaOfLink(id), closed.first);
        expect(lit, <int>{
          for (final x in c.cells)
            if (closed.contains(x.area) && x.kind < 0) x.index,
        }, reason: c.id);
        expect(lit.every(c.isClosed), isTrue, reason: c.id);
        final things = <int>{
          for (final x in c.cells)
            if (closed.contains(x.area) && x.kind >= 0) x.index,
        };
        if (things.isNotEmpty) withObjects++;
        expect(lit.intersection(things), isEmpty, reason: c.id);
        expect(<int>{
          for (final a in closed) ...areaSquares(c, areaLinkOf(a)),
        }, lit.union(things));
      }
      expect(seen, greaterThan(0));
      expect(withObjects, greaterThan(0));
      // No water, or the word not found: the plain rule.
      final dry = parseCase(home());
      for (final w in wordings.values) {
        expect((w as WordingBase).catsWaterLine(dry), w.catsWaterRule);
      }
    });
  });
}
