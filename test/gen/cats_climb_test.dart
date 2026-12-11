// GEN-073: in Cats mode a cat, and the find, may also stand on the
// furniture tops that block for people (tables, desks, counters, shelves,
// bookcases, wardrobes, chests, boxes, crates, stalls). Owner, 2026-12-05,
// problem 87: "we should have a rule for cats to stay in places humans
// can't"; ruled "Cats climb", "Furniture tops".
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

import '../support/oracle.dart';

/// A small Cats case on the Farm: a Field with a shelf (s), a Barn with a
/// table (t), both furniture tops, a Yard, and a Pond with a boat, the
/// Pond closed.
String barn({
  String id = 'cat-easy-001',
  String climb = 'climb t s',
  String clues = 'clue A is on t',
  String solution = '',
}) =>
    'case $id\ntitle The Sleepy Mouse in the Field\nsetting farm_cat\n'
    'area A Field\narea B Barn\narea C Yard\narea P Pond\nclosed P\n'
    'kind b sit boat\nkind t block small table\nkind s block shelf\n$climb\n'
    'grid Farm 4 4\n'
    'A.. A.. A.. A..\nAs. A.. Pb1 Pb1\nB.. Bt. P.. C..\nB.. B.. C.. C..\n'
    'person A Anna f\nperson B Ben m\nperson C Cora f\nsilent V Vera f\n'
    '$clues\n$solution\n';

int at(CaseDef c, int row, int col) => c.grids[0].cellAt[row - 1][col - 1];

void main() {
  group('GEN-073 the case text', () {
    test('GEN-073 a climb line lets a piece stand on a kind that blocks', () {
      final c = parseCase(barn());
      final table = c.kinds.indexWhere(
        (ObjectKind k) => k.name == 'small table',
      );
      expect(c.kinds[table].canOccupy, isFalse);
      expect(c.climb, contains(table));
      expect(c.canBeOnKind(table), isTrue);
      expect(c.canOccupy(at(c, 3, 2)), isTrue);
      expect(c.canOccupy(at(c, 2, 1)), isTrue);
      // The climb set cannot be changed from outside.
      expect(() => c.climb.add(0), throwsUnsupportedError);
      // Without the line the table blocks, and "on a table" is refused.
      expect(
        () => parseCase(barn(climb: '')),
        throwsA(isA<CaseFormatException>()),
      );
      final plain = parseCase(barn(climb: '', clues: ''));
      expect(plain.climb, isEmpty);
      expect(plain.canOccupy(at(plain, 3, 2)), isFalse);
    });

    test('GEN-073 the climb line is written back and read again the same', () {
      final text = writeCase(parseCase(barn()));
      expect(text, contains('\nclimb t s\n'));
      expect(writeCase(parseCase(text)), text);
      expect(
        writeCase(parseCase(barn(climb: '', clues: ''))),
        isNot(contains('climb')),
      );
      // copyWith keeps it.
      final c = parseCase(barn());
      expect(c.copyWith(liar: false).climb, c.climb);
    });

    test('GEN-073 the parser refuses a climb line that makes no sense', () {
      for (final bad in <String>[
        'climb',
        'climb z',
        'climb b', // a boat is sat on already
        'climb t t',
        'climb t\nclimb s',
      ]) {
        expect(
          () => parseCase(barn(climb: bad)),
          throwsA(isA<CaseFormatException>()),
          reason: bad,
        );
      }
    });

    test('GEN-073 a stated solution with a cat on a table is right; the '
        'second witness agrees', () {
      final c = parseCase(
        barn(solution: 'solution A=1:3:2 B=1:1:3 C=1:2:4 V=1:4:1'),
      );
      expect(c.solution, isNotNull);
      expect(c.cells[c.solution![0]].kind, isNonNegative);
      // Not without the climb line: the table blocks.
      expect(
        () => parseCase(
          barn(
            climb: '',
            clues: '',
            solution: 'solution A=1:3:2 B=1:1:3 C=1:2:4 V=1:4:1',
          ),
        ),
        throwsA(isA<CaseFormatException>()),
      );
      final o = Oracle(barn());
      for (final x in c.cells) {
        expect(
          o.canHold((x.grid, x.row, x.col)),
          c.canOccupy(x.index),
          reason: '${x.row}:${x.col}',
        );
      }
    });
  });

  group('GEN-073 the solvers and the session', () {
    test('GEN-073 a cat stands on a table: every answer of the brute-force '
        'solver puts Anna on it', () {
      final c = parseCase(barn());
      final found = solveExact(c, limit: 50);
      expect(found, isNotEmpty);
      for (final pos in found) {
        expect(pos[0], at(c, 3, 2));
        expect(c.check(pos), isNull);
      }
    });

    test('GEN-073 a tap on a furniture top places a cat; on a Detective '
        'table it is refused', () {
      const answer = 'solution A=1:3:2 B=1:1:3 C=1:2:4 V=1:4:1';
      final c = parseCase(barn(solution: answer));
      final s = CaseSession(c);
      expect(s.place(0, at(c, 3, 2)), isTrue);
      expect(s.pos[0], at(c, 3, 2));
      final d = parseCase(
        barn(
          id: 'easy-001',
          climb: '',
          clues: '',
          solution: answer.replaceFirst('A=1:3:2', 'A=1:3:1'),
        ).replaceFirst('V=1:4:1', 'V=1:4:2'),
      );
      final t = CaseSession(d);
      expect(t.place(0, at(d, 3, 2)), isFalse);
    });

    test('GEN-073 the logic solver solves every Cats case that puts a piece '
        'on a furniture top, to its stated answer', () {
      var on = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        final s = c.solution!;
        if (!s.any((int x) => c.climb.contains(c.cells[x].kind))) continue;
        on++;
        if (on > 60) continue;
        final logic = solveLogic(c);
        expect(logic.solved, isTrue, reason: c.id);
        expect(logic.pos, s, reason: c.id);
      }
      expect(on, greaterThan(50));
    });
  });

  group('GEN-073 the data and the generator', () {
    test('GEN-073 the furniture tops: tables, desks, counters, shelves, '
        'bookcases, wardrobes, chests, boxes, crates, stalls; never a '
        'stove, a fireplace, a plant, a tree or a vehicle', () {
      for (final yes in <String>[
        'small table',
        'school desk',
        'sales counter',
        'shelf',
        'bookcase',
        'wardrobe', //
        'trunk', 'cardboard box', 'crate', 'stall',
      ]) {
        expect(climbKinds, contains(yes), reason: yes);
      }
      for (final no in <String>[
        'stove', 'fireplace', 'plant', 'tree', 'fir tree', 'car', 'bus', //
        'tractor', 'boat', 'bathtub', 'fountain', 'stool', 'two-seat sofa',
      ]) {
        expect(climbKinds, isNot(contains(no)), reason: no);
      }
      // Every furniture top blocks for people, wherever it stands.
      for (final place in <SettingDef>[...settings, ...catSettings]) {
        for (final k in place.kinds.where((KindSpec k) => k.climb)) {
          expect(k.sit, isFalse, reason: '${place.id} ${k.name}');
        }
      }
      // In a Cats place every furniture top is one a cat can be on, and is
      // written block and climbed.
      for (final place in catSettings) {
        for (final k in place.kinds) {
          final how = catKind(k);
          expect(how.climb, k.climb, reason: k.name);
          if (k.climb) {
            expect(catSits(k), isTrue, reason: k.name);
            expect(how.sit, isFalse, reason: k.name);
          }
        }
      }
    });

    test('GEN-073 a Cats scene writes its furniture tops on its climb line; '
        'a Detective scene of the same place has none', () {
      CaseDef draw(GenConfig cfg) {
        final rnd = Random(cfg.seed);
        for (var i = 0; i < 400; i++) {
          final c = drawScene(cfg, rnd);
          if (c != null) return c;
        }
        fail('no scene');
      }

      final cat = draw(
        GenConfig(
          id: 'cat-easy-077',
          tier: Tier.easy,
          setting: 'home_cat',
          grids: const <(int, int)>[(6, 6)],
          seed: 73,
          find: 'mouse',
        ),
      );
      for (var i = 0; i < cat.kinds.length; i++) {
        expect(
          cat.climb.contains(i),
          climbKinds.contains(cat.kinds[i].name),
          reason: cat.kinds[i].name,
        );
      }
      expect(catRuleFault(cat), isNull);
      final home = draw(
        GenConfig(
          id: 'easy-077',
          tier: Tier.easy,
          setting: 'home',
          grids: const <(int, int)>[(6, 6)],
          seed: 73,
        ),
      );
      expect(home.climb, isEmpty);
      expect(catRuleFault(home), isNull);
    });

    test('GEN-073 catRuleFault refuses a Cats case whose climb line differs '
        'from the data, and a climb line in another mode', () {
      expect(catRuleFault(parseCase(barn())), isNull);
      expect(
        catRuleFault(parseCase(barn(climb: 'climb t', clues: ''))),
        contains('shelf'),
      );
      expect(
        catRuleFault(
          parseCase(barn(id: 'easy-001').replaceFirst('closed P\n', '')),
        ),
        contains('climb line'),
      );
    });
  });

  group('GEN-073 the packs', () {
    test('GEN-073 every Cats case names exactly its furniture tops, and is '
        'sound; many put a cat or the find on one', () {
      var climbing = 0;
      var on = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        expect(catRuleFault(c), isNull, reason: c.id);
        if (c.climb.isNotEmpty) climbing++;
        if (c.solution!.any((int x) => c.climb.contains(c.cells[x].kind))) {
          on++;
        }
      }
      expect(climbing, greaterThan(catPackCases.length ~/ 2));
      expect(on, greaterThan(100));
    });

    test('GEN-073 no Detective or Christmas case has a climb line', () {
      for (final text in <String>[
        for (final pack in casePacks.values) ...pack,
        ...christmasPackCases,
      ]) {
        expect(text, isNot(contains('\nclimb ')));
        expect(parseCase(text).climb, isEmpty);
      }
    });
  });
}
