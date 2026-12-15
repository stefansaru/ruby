// GEN-070: in Cats mode a cat is only on what a cat can be on (the cat
// table), the water is closed to the cats and the find, every row and
// column keeps two squares a cat can take, and six kinds are said "in".
// Owner, 2026-12-04 (output/cat_rules/proposal_2026-12-04.md, rulings).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart' show wordings;
import 'package:ruby/engine/lang/language.dart';
import 'package:ruby/engine/lang/marks.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

import '../support/oracle.dart';

/// A small Cats case on the Farm: a Field with a tree and a table, a Pond
/// with a boat, the Pond closed, the table a furniture top a cat climbs
/// (GEN-073).
String farm({
  String id = 'cat-easy-001',
  String closed = 'closed P',
  String tree = 'sit',
  String climb = 'climb t',
  String rows =
      'A.. A.. P.. P..\nAe. A.. Pb1 Pb1\nA.. At. P.. A..\nA.. A.. A.. A..',
  String solution = '',
}) =>
    'case $id\ntitle The Sleepy Mouse in the Field\nsetting farm_cat\n'
    'area A Field\narea P Pond\n$closed\n'
    'kind b sit boat\nkind e $tree tree\nkind t block small table\n$climb\n'
    'grid Farm 4 4\n$rows\n'
    'person A Anna f\nperson B Ben m\nperson C Cora f\nsilent V Vera f\n'
    '$solution\n';

int at(CaseDef c, int row, int col) => c.grids[0].cellAt[row - 1][col - 1];

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  group('GEN-070 the case text', () {
    test('GEN-070 a closed area holds no piece on its bare floor, and an '
        'object in it one can be on still does', () {
      final c = parseCase(farm());
      final pond = c.areas.indexWhere((AreaDef a) => a.name == 'Pond');
      expect(c.areas[pond].closed, isTrue);
      expect(c.areas.where((AreaDef a) => a.closed).length, 1);
      expect(c.canOccupy(at(c, 1, 3)), isFalse);
      expect(c.isClosed(at(c, 1, 3)), isTrue);
      // The boat in the Pond.
      expect(c.canOccupy(at(c, 2, 3)), isTrue);
      expect(c.isClosed(at(c, 2, 3)), isFalse);
      // A tree a cat can be on; a table only by the climb line (GEN-073).
      expect(c.canOccupy(at(c, 2, 1)), isTrue);
      expect(c.canOccupy(at(c, 3, 2)), isTrue);
      expect(parseCase(farm(climb: '')).canOccupy(at(c, 3, 2)), isFalse);
      expect(c.isClosed(at(c, 3, 2)), isFalse);
      expect(c.canOccupy(at(c, 1, 1)), isTrue);
    });

    test('GEN-070 the closed line is written back and read again the same', () {
      final c = parseCase(farm());
      final text = writeCase(c);
      expect(text, contains('\nclosed P\n'));
      expect(writeCase(parseCase(text)), text);
      // A case with no closed area writes no such line (the other modes).
      expect(writeCase(parseCase(farm(closed: ''))), isNot(contains('closed')));
    });

    test('GEN-070 the parser refuses a closed line that makes no sense', () {
      for (final bad in <String>['closed', 'closed Z', 'closed P P']) {
        expect(
          () => parseCase(farm(closed: bad)),
          throwsA(isA<CaseFormatException>()),
          reason: bad,
        );
      }
    });

    test('GEN-070 a stated solution with a piece in the water is wrong', () {
      // V in the water at row 1, column 3.
      expect(
        () => parseCase(
          farm(solution: 'solution A=1:2:1 B=1:3:4 C=1:4:2 V=1:1:3'),
        ),
        throwsA(isA<CaseFormatException>()),
      );
    });

    test('GEN-070 the second witness reads the closed line too', () {
      final c = parseCase(farm());
      final o = Oracle(farm());
      for (final x in c.cells) {
        expect(
          o.canHold((x.grid, x.row, x.col)),
          c.canOccupy(x.index),
          reason: '${x.row}:${x.col}',
        );
      }
    });
  });

  group('GEN-070 the cat table', () {
    test('GEN-070 every kind of every Cats place has a row in it', () {
      for (final place in catSettings) {
        for (final kind in place.kinds) {
          expect(catCanBeOn, contains(kind.name), reason: kind.name);
        }
      }
    });

    test('GEN-070 GEN-081 a cat can be on a tree, a bookcase, a boat and, '
        'since 2026-12-07, a statue; not on a trough nor, since 2026-12-08, '
        'a bathtub', () {
      for (final yes in <String>[
        'tree', 'cat tree', 'bookcase', 'cardboard box', 'boat', 'raft', //
        'footbridge', 'stool', 'bed',
        // Since 2026-12-05 (GEN-073 and the vehicles ruling).
        'small table', 'till counter', 'bus',
        // Owner, 2026-12-07, problem 122: "I think they should be able to
        // stand on statues".
        'statue',
        // Owner, 2026-12-09, the cat table: "Cats go in boat but not canoe
        // which doesn't make sense"; the cart like the wagon. ("No canoe"
        // from 2026-12-04 until then.)
        'canoe', 'cart',
      ]) {
        expect(catCanBeOn[yes], isTrue, reason: yes);
      }
      for (final no in <String>[
        'trough', 'duck', 'swim ring', //
        // The cat table of 2026-12-09 keeps these closed.
        'air mattress', 'flower bed', 'planter', 'skylight',
        // Owner, 2026-12-08: nothing holding water (GEN-081).
        'bathtub',
      ]) {
        expect(catCanBeOn[no], isFalse, reason: no);
      }
      // The plank bridge since 2026-12-11 (GEN-094), as the footbridge.
      // The lifeboat, the park bench and the long desk since they were
      // placed on 2026-12-11 (owner, by multiple choice), as the boat, the
      // bench and the desk. Thirteen more with the Steam Train and the
      // Grand Hotel in Cats mode (2026-12-11): the train's seats, berths,
      // sacks, suitcase, luggage rack, pine tree and fallen tree, and four
      // furniture tops. One fewer since 2026-12-11: the chair's row went
      // with the chair (owner: "A stool instead"; the stool keeps its own).
      // 96 since the rope coil on the Ship's Deck (2026-12-15).
      expect(catCanBeOn.values.where((bool b) => b).length, 96);
      // The statue is a cat's seat, not a furniture top: a Cats case writes
      // it `sit`; people keep it blocked.
      final statue = catSettings
          .expand((s) => s.kinds)
          .firstWhere((KindSpec k) => k.name == 'statue');
      expect(catKind(statue), (sit: true, climb: false));
      expect(statue.sit, isFalse);
      expect(
        () => catSits(const KindSpec('?', 'unheard of', sit: true)),
        throwsStateError,
      );
    });
  });

  group('GEN-070 the generator', () {
    CaseDef draw(GenConfig cfg) {
      final rnd = Random(cfg.seed);
      for (var i = 0; i < 400; i++) {
        final c = drawScene(cfg, rnd);
        if (c != null && c.areas.any((AreaDef a) => a.name == 'Pond')) {
          return c;
        }
      }
      fail('no scene with a Pond');
    }

    test('GEN-070 a Cats scene reads the cat table and closes its water', () {
      final cfg = GenConfig(
        id: 'cat-easy-077',
        tier: Tier.easy,
        setting: 'farm_cat',
        grids: const <(int, int)>[(6, 6)],
        seed: 4242,
        find: 'mouse',
      );
      expect(cfg.cats, isTrue);
      final c = draw(cfg);
      for (final a in c.areas) {
        expect(a.closed, waterRooms.contains(a.name), reason: a.name);
      }
      for (var i = 0; i < c.kinds.length; i++) {
        final k = c.kinds[i];
        expect(c.canBeOnKind(i), catCanBeOn[k.name], reason: k.name);
        // A furniture top is written block and climbed (GEN-073).
        expect(
          k.canOccupy,
          catCanBeOn[k.name]! && !climbKinds.contains(k.name),
        );
      }
      expect(narrowLine(c), isNull);
      for (final x in c.solution!) {
        expect(c.isClosed(x), isFalse);
      }
      expect(catRuleFault(c), isNull);
    });

    test("GEN-070 a Detective scene of the same place keeps the people's "
        'table and its water open', () {
      final cfg = GenConfig(
        id: 'easy-077',
        tier: Tier.easy,
        setting: 'farm',
        grids: const <(int, int)>[(6, 6)],
        seed: 4242,
      );
      expect(cfg.cats, isFalse);
      final c = draw(cfg);
      final farmKinds = settings.firstWhere((s) => s.id == 'farm').kinds;
      for (final k in c.kinds) {
        expect(
          k.canOccupy,
          farmKinds.firstWhere((KindSpec s) => s.name == k.name).sit,
        );
      }
      expect(c.areas.any((AreaDef a) => a.closed), isFalse);
      expect(catRuleFault(c), isNull);
    });

    test('GEN-070 narrowLine finds a row or a column with fewer than two '
        'squares a cat can take', () {
      expect(narrowLine(parseCase(farm())), isNull);
      // Row 1 all water.
      final wet = parseCase(
        farm(
          rows: 'P.. P.. P.. P..\nAe. A.. P.. P..\nA.. At. A.. A..\nA.. A.. A.. A..',
        ),
      );
      expect(narrowLine(wet), 'row 1 of Farm');
      // Column 4: water three times, then a table.
      final col = parseCase(
        farm(
          rows:
              'A.. A.. A.. P..\nA.. A.. A.. P..\nA.. A.. A.. P..\n'
              'A.. A.. A.. At.',
        ),
      );
      expect(narrowLine(col), 'column 4 of Farm');
    });

    test('GEN-070 catRuleFault names what breaks the rule of the mode', () {
      expect(catRuleFault(parseCase(farm())), isNull);
      expect(
        catRuleFault(parseCase(farm(tree: 'block'))),
        contains('a cat can be on a tree'),
      );
      expect(catRuleFault(parseCase(farm(closed: ''))), contains('not closed'));
      expect(
        catRuleFault(parseCase(farm(id: 'easy-001'))),
        contains('closed in a detective case'),
      );
      expect(
        catRuleFault(
          parseCase(
            farm(
              rows: 'P.. P.. P.. P..\nAe. A.. P.. P..\nA.. At. A.. A..\nA.. A.. A.. A..',
            ),
          ),
        ),
        contains('fewer than 2 squares'),
      );
      expect(
        catRuleFault(
          parseCase(
            farm().replaceFirst(
              'kind t block small table',
              'kind t block gadget',
            ),
          ),
        ),
        contains('no row for "gadget"'),
      );
      // A lesson or a test's case is not judged.
      expect(
        catRuleFault(parseCase(farm(id: 'lesson-99', tree: 'block'))),
        isNull,
      );
    });
  });

  group('GEN-070 the packs', () {
    test('GEN-070 no cat and no find stands in the water of the Cats pack, '
        'and every case keeps the cat table', () {
      var water = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        expect(catRuleFault(c), isNull, reason: c.id);
        if (c.areas.any((AreaDef a) => a.closed)) water++;
        for (final x in c.solution!) {
          expect(c.isClosed(x), isFalse, reason: c.id);
        }
      }
      // Water is still part of the Cats places: the Beach, the Park, the
      // Farm and the Flower Market.
      expect(water, greaterThan(50));
    });

    test('GEN-070 Detective and Christmas cases close nothing', () {
      for (final text in <String>[
        for (final pack in casePacks.values) ...pack,
        ...christmasPackCases,
      ]) {
        final c = parseCase(text);
        expect(c.areas.any((AreaDef a) => a.closed), isFalse, reason: c.id);
      }
    });
  });

  group('GEN-070 "in" for six kinds', () {
    final c = parseCase(farm());
    final tree = c.kinds.indexWhere((ObjectKind k) => k.name == 'tree');
    final boat = c.kinds.indexWhere((ObjectKind k) => k.name == 'boat');
    final b = c.people.indexWhere((Person p) => p.id == 'B');

    test('GEN-070 a cat was in a tree, and not in it; on a boat', () {
      final en = wordings[Language.enGb]!;
      expect(
        plain(en.clue(c, Is(b, OnKind(tree)), Mode.cat)),
        // The farm has one tree: "the tree" (GEN-074).
        'He was in the tree.',
      );
      expect(
        plain(en.clue(c, Is(b, OnKind(boat)), Mode.cat)),
        'He was on the boat.',
      );
      expect(
        plain(en.clue(c, Is(b, LineHas(tree, row: true)), Mode.cat)),
        'He had the tree in his row, but was not in it.',
      );
    });

    test('GEN-070 every language says "in" a tree its own way', () {
      final said = <Language, String>{
        for (final l in Language.values)
          l: plain(wordings[l]!.clue(c, Is(b, OnKind(tree)), Mode.cat)),
      };
      // One tree: the definite article (GEN-074).
      expect(said[Language.enUs], 'He was in the tree.');
      expect(said[Language.fr], contains('dans l’'));
      expect(said[Language.es], contains(' en el'));
      expect(said[Language.ro], contains('în copac'));
      expect(said[Language.pl], contains('na drzewie'));
      // Denied, and of a line.
      final ro = wordings[Language.ro]!;
      expect(
        plain(ro.clue(c, Is(b, Not(OnKind(tree))), Mode.cat)),
        'Nu era în copac.',
      );
      for (final l in Language.values) {
        final line = plain(
          wordings[l]!.clue(c, Is(b, LineHas(tree, row: true)), Mode.cat),
        );
        expect(line, isNotEmpty);
      }
      expect(
        plain(
          wordings[Language.fr]!.clue(
            c,
            Is(b, LineHas(tree, row: true)),
            Mode.cat,
          ),
        ),
        contains('dedans'),
      );
    });
  });
}
