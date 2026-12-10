// Titles from the setting (GEN-033), no unused doors or windows (GEN-034),
// extra statements (GEN-035), checklist marks (GEN-036) and cases made on
// request (GEN-037), checked on every shipped case.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart' show doorFits, findSetting;
import 'package:ruby/data/settings.dart' show AreaSpec, OpenAir, waterRooms;
import 'package:ruby/data/title_words.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/openings.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_clues.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/store.dart';

import '../support/explore.dart' show quickHugeSeeds;

Iterable<CaseDef> shipped([int? perTier]) sync* {
  for (final tier in Tier.values) {
    final pack = casePacks[tier.name]!;
    for (final text in perTier == null ? pack : pack.take(perTier)) {
      yield parseCase(text);
    }
  }
}

void main() {
  test('the four packs the owner asked for hold two hundred cases each '
      '(a hundred until 2026-12-09)', () {
    for (final tier in <String>['tutorial', 'easy', 'normal', 'hard']) {
      expect(casePacks[tier], hasLength(200), reason: tier);
    }
  });

  group('titles', () {
    test('GEN-033 every title names the lost thing with an adjective '
        'that fits it and an area that is not its own, and no title comes '
        'twice in the Detective packs', () {
      // Owner, 2026-12-03 (problem46): "make sure they make sense to what
      // is depicted"; then "Keep, but add a place word". Until then a
      // title ended in a word of its setting.
      final titles = <String>{};
      for (final MapEntry(key: tier, value: pack) in casePacks.entries) {
        for (final text in pack) {
          final c = parseCase(text);
          expect(titleFault(c), isNull, reason: c.id);
          final noun = findTitleNoun(findOf(c).name);
          expect(c.title, contains(' $noun in the '), reason: c.id);
          // Never the area the lost thing lies in: no answer given away.
          final own = c.areas[c.cells[c.solution![c.silent]].area].name;
          expect(c.title, isNot(endsWith(' in the $own')), reason: c.id);
          // Nor a room of water ("in the Sea").
          for (final w in waterRooms) {
            expect(c.title, isNot(endsWith(' in the $w')), reason: c.id);
          }
          expect(titles.add(c.title), isTrue, reason: '$tier: ${c.title}');
        }
      }
      final first = parseCase(casePacks['easy']!.first);
      String retitled(String title) => casePacks['easy']!.first.replaceFirst(
        RegExp(r'^title .*$', multiLine: true),
        'title $title',
      );
      final own = first.areas[first.cells[first.solution![first.silent]].area];
      final head = first.title.substring(
        0,
        first.title.lastIndexOf(' in the '),
      );
      expect(
        titleFault(parseCase(retitled('$head in the ${own.name}'))),
        contains('names the area'),
      );
      expect(
        titleFault(parseCase(retitled(head))),
        contains('does not end in one of its areas'),
      );
      final odd = parseCase(
        casePacks['easy']!.first.replaceFirst(
          RegExp(r'^title .*$', multiLine: true),
          'title The Broken Pillow',
        ),
      );
      expect(titleFault(odd), contains('does not name'));
      final sleepy = parseCase(
        casePacks['easy']!.first.replaceFirst(
          RegExp(r'^title .*$', multiLine: true),
          'title The Sleepy ${findTitleNoun(findOf(first).name)} in the '
          '${first.areas.first.name}',
        ),
      );
      expect(titleFault(sleepy), contains('adjective'));
    });
  });

  group('doors and windows', () {
    // A place whose doors are a plan keeps them all (GEN-091, the night of
    // 2026-12-10); GEN-034 binds the places with no plan.
    bool planned(CaseDef c) => findSetting(c.setting)!.layout is! OpenAir;

    test('GEN-034 no door is on a map unless a clue uses it, in a place with '
        'no plan; every window stays', () {
      var withDoors = 0;
      for (final c in shipped()) {
        expect(
          usedOpenings(c, c.clues, keepDoors: planned(c)),
          hasLength(c.openings.length),
          reason: c.id,
        );
        if (!planned(c) && c.openings.any((Opening o) => o.isDoor)) {
          withDoors++;
        }
      }
      // The clue family still exists: some cases do have them.
      expect(withDoors, greaterThan(0));
    });

    test('GEN-034 tutorial and easy cases of a place with no plan have no '
        'door; since 2026-12-10 they have their windows (GEN-087)', () {
      var windows = 0;
      for (final tier in <String>['tutorial', 'easy']) {
        for (final text in casePacks[tier]!) {
          final c = parseCase(text);
          if (!planned(c)) {
            expect(c.openings.where((Opening o) => o.isDoor), isEmpty);
          }
          windows += c.openings.where((Opening o) => !o.isDoor).length;
        }
      }
      expect(windows, greaterThan(0));
    });

    test('GEN-034 a door nobody mentions is not shipped', () {
      // A case of a place with no plan, and in it a wall to the east that
      // a door may stand in (one side a building, GEN-044) with no window
      // in it yet (GEN-087 put one on some walls to the garden).
      late CaseDef c;
      late String text;
      late Cell cell;
      for (final t in casePacks['tutorial']!) {
        c = parseCase(t);
        if (planned(c)) continue;
        final place = findSetting(c.setting)!;
        AreaSpec spec(int a) =>
            place.areas.firstWhere((s) => s.name == c.areas[a].name);
        final found = c.cells.where((Cell x) {
          final east = c.neighbor(x.index, Side.east);
          return east >= 0 &&
              c.cells[east].area != x.area &&
              doorFits(spec(x.area), spec(c.cells[east].area)) &&
              !c.openings.any(
                (Opening o) =>
                    (o.cell == x.index && o.side == Side.east) ||
                    (o.cell == east && o.side == Side.west),
              );
        });
        if (found.isEmpty) continue;
        text = t;
        cell = found.first;
        break;
      }
      final door =
          'open ${c.grids[cell.grid].name} ${cell.row + 1} ${cell.col + 1} '
          'E door\n';
      final withDoor = text.replaceFirst('person ', '${door}person ');
      expect(
        parseCase(withDoor).openings.where((Opening o) => o.isDoor),
        hasLength(1),
      );
      expect(checkShipped(withDoor, Tier.tutorial), contains('in no clue'));
    });
  });

  group('extra statements', () {
    test('GEN-035 extras are true, new, spoken by a suspect, and top each '
        'suspect up to three statements', () {
      var suspects = 0;
      var full = 0;
      for (final c in shipped()) {
        final said = <String>{for (final x in c.clues) clueNotation(c, x)};
        for (final x in c.extras) {
          expect(x.subject, isNotNull, reason: c.id);
          expect(x.subject, isNot(c.silent), reason: c.id);
          expect(x.holds(c, c.solution!), isTrue, reason: c.id);
          expect(said.add(clueNotation(c, x)), isTrue, reason: c.id);
        }
        for (var p = 0; p < c.people.length; p++) {
          if (p == c.silent) continue;
          final needed = c.clues.where((Clue x) => x.subject == p).length;
          final extra = c.extras.where((Clue x) => x.subject == p).length;
          if (extra > 0) {
            expect(
              needed + extra,
              lessThanOrEqualTo(statementsPerSuspect),
              reason: c.id,
            );
          }
          suspects++;
          if (needed + extra >= statementsPerSuspect) full++;
        }
      }
      // Since 2026-12-02 an extra must narrow its speaker's squares and
      // never to one (GEN-062), and no two people say the same (GEN-063):
      // about half the suspects are topped up to three (0.52 in the packs
      // made that night), the rest have no such statement left.
      expect(full / suspects, greaterThan(0.4));
    });

    test('GEN-035 extras never speak of company in the area of the silent '
        'piece', () {
      for (final c in shipped()) {
        final pos = c.solution!;
        final silentArea = c.cells[pos[c.silent]].area;
        for (final x in c.extras) {
          final company =
              x is Alone ||
              x is AloneWith ||
              x is Others ||
              (x is Rel && x.kind == RelKind.sameArea);
          if (company) {
            expect(
              c.cells[pos[x.subject!]].area,
              isNot(silentArea),
              reason: c.id,
            );
          }
        }
      }
    });

    test('GEN-035 the case is the same puzzle without its extras', () {
      for (final c
          in shipped().where((CaseDef c) => c.extras.isNotEmpty).take(48)) {
        final bare = c.copyWith(extras: const <Clue>[]);
        expect(solveExact(bare), <List<int>>[c.solution!], reason: c.id);
        expect(writeCase(c), contains('\nextra '), reason: c.id);
        expect(writeCase(bare), isNot(contains('\nextra ')), reason: c.id);
        expect(writeCase(parseCase(writeCase(c))), writeCase(c));
      }
    });

    test(
      'GEN-035 a false extra, or one without a speaker, cannot be built',
      () {
        final text = casePacks['tutorial']!.first;
        final c = parseCase(text);
        final elsewhere = c.areas.indexWhere(
          (AreaDef a) => a != c.areas[c.cells[c.solution![0]].area],
        );
        final id = c.people[0].id;
        String withLine(String line) =>
            text.replaceFirst('solution ', '$line\nsolution ');
        expect(
          () =>
              parseCase(withLine('extra $id is in ${c.areas[elsewhere].code}')),
          throwsA(isA<CaseFormatException>()),
        );
        expect(
          () => parseCase(withLine('extra * count 0 on ${c.kinds.first.code}')),
          throwsA(isA<CaseFormatException>()),
        );
        expect(
          () => parseCase(withLine('extra ${c.people[c.silent].id} is row 1')),
          throwsA(isA<CaseFormatException>()),
        );
      },
    );
  });

  group('checklist marks', () {
    test('GEN-036 on the finished answer every true statement is ticked', () {
      for (final c in shipped(12)) {
        final s = CaseSession(c);
        for (var p = 0; p < c.people.length; p++) {
          s.place(p, c.solution![p]);
        }
        final marks = <ClueMark>[for (final x in c.clues) s.markOf(x)];
        if (c.liar) {
          expect(
            marks.where((ClueMark m) => m == ClueMark.broken),
            hasLength(1),
            reason: c.id,
          );
        } else {
          expect(marks, everyElement(ClueMark.met), reason: c.id);
        }
        for (final x in c.extras) {
          expect(s.markOf(x), ClueMark.met, reason: c.id);
        }
        expect(s.silentMark, ClueMark.met, reason: c.id);
      }
    });

    test('GEN-036 correct placements never show a cross', () {
      for (final c in shipped(12)) {
        if (c.liar) continue;
        final s = CaseSession(c);
        final all = <Clue>[...c.clues, ...c.extras];
        for (var p = 0; p < c.people.length; p++) {
          for (final x in all) {
            // Correct placements never show a cross.
            expect(s.markOf(x), isNot(ClueMark.broken), reason: c.id);
            // A statement waits for its speaker.
            if (x.subject != null && s.pos[x.subject!] < 0) {
              expect(s.markOf(x), ClueMark.open, reason: c.id);
            }
          }
          expect(s.silentMark, isNot(ClueMark.broken), reason: c.id);
          s.place(p, c.solution![p]);
        }
      }
    });

    test('GEN-036 a placement that contradicts a statement gets a cross', () {
      for (final c in shipped(12)) {
        final s = CaseSession(c);
        for (final x in c.clues.whereType<Is>()) {
          final wrong = c.cells.indexWhere(
            (Cell y) => c.canOccupy(y.index) && !x.test.test(c, y.index),
          );
          if (wrong < 0) continue;
          s
            ..clear()
            ..place(x.subject, wrong);
          expect(s.markOf(x), ClueMark.broken, reason: c.id);
        }
      }
    });

    test('GEN-036 the silent piece with one companion is ticked, with two '
        'crossed at once', () {
      final c = shipped(1).first;
      final s = CaseSession(c);
      final pos = c.solution!;
      final area = c.cells[pos[c.silent]].area;
      final inArea = <int>[
        for (final x in c.cells)
          if (x.area == area && c.canOccupy(x.index)) x.index,
      ];
      if (inArea.length < 3) return;
      s
        ..place(c.silent, inArea[0])
        ..place(0, inArea[1]);
      // Judged among the people placed (owner, 2026-12-01).
      expect(s.silentMark, ClueMark.met);
      s.place(1, inArea[2]);
      expect(s.silentMark, ClueMark.broken);
    });
  });

  group('cases made on request', () {
    test('GEN-037 the same seed gives the same config and case', () {
      for (final tier in Tier.values) {
        final a = randomConfig(tier, 41);
        final b = randomConfig(tier, 41);
        expect(a.id, 'random-${tier.name}-41');
        expect(a.setting, b.setting);
        expect(a.grids, b.grids);
        expect(a.titleIndex, b.titleIndex);
      }
      expect(RandomCases.make(Tier.easy, 41), RandomCases.make(Tier.easy, 41));
      expect(
        RandomCases.make(Tier.easy, 41),
        isNot(RandomCases.make(Tier.easy, 42)),
      );
    });

    test(
      'GEN-037 a random case of every tier is as sound as a shipped one',
      () {
        for (final tier in Tier.values) {
          // Very hard: seeds known to be quick (test/support/explore.dart).
          final seeds = tier == Tier.huge
              ? quickHugeSeeds.take(2)
              : <int>[3, 1234567];
          for (final seed in seeds) {
            final text = RandomCases.make(tier, seed);
            expect(
              checkShipped(text, tier),
              isNull,
              reason: '${tier.name} $seed',
            );
            final c = parseCase(text);
            expect(c.id, startsWith('random-${tier.name}-'));
            // Named after its lost thing, as a shipped case is; it may
            // share a shipped case's title (GEN-033 as amended).
            expect(titleFault(c), isNull, reason: c.title);
          }
        }
      },
    );
  });

  group('what the app remembers', () {
    test('APP-UX-017 solved cases and opened extras survive a restart; the '
        'game opens in no door', () {
      final store = MemoryStore();
      Progress.init(store);
      expect(Progress.solved.value, isEmpty);
      Progress.markSolved('easy-003');
      Progress.markSolved('random-easy-9');
      Progress.setExtrasShown('easy-003', <int>[1, 0, 2]);
      expect(Progress.mode.value.name, 'detective');
      Progress.setMode(Mode.cat);

      Progress.init(store);
      expect(Progress.solved.value, <String>{'easy-003'});
      // The mode is a door, not a setting: the game opens on the main page.
      expect(Progress.mode.value, Mode.detective);
      expect(Progress.extrasShown('easy-003', 4), <int>[1, 0, 2, 0]);
      expect(Progress.extrasShown('easy-004', 2), <int>[0, 0]);
      Progress.init(MemoryStore());
    });
  });
}
