import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_clues.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';
import 'package:ruby/gen/gen_render.dart';
import 'package:ruby/gen/gen_scene.dart' show distinctTitles, titleReadings;
import 'package:ruby/lessons/lessons.dart';

void main() {
  test('there is a pack for every tier and a slot for every case', () {
    expect(casePacks.keys, <String>[for (final t in Tier.values) t.name]);
    for (final tier in Tier.values) {
      expect(
        casePacks[tier.name],
        hasLength(campaign(tier).length),
        reason: tier.name,
      );
    }
  });

  // Every pack of every mode as one set (docs audit, 2026-12-03: until then
  // only the Detective slots were checked).
  test('GEN-028 slot ids, seeds and shipped titles are unique across the '
      'Detective, Christmas and Cats packs, and every level visits every '
      'place of its mode', () {
    final slots = <GenConfig>[
      for (final t in Tier.values) ...campaign(t),
      ...christmasCampaign(),
      ...catCampaign(),
    ];
    // Two hundred a level since 2026-12-09 (a hundred before).
    expect(slots, hasLength(3600));
    final ids = <String>{};
    final seeds = <int>{};
    for (final cfg in slots) {
      expect(ids.add(cfg.id), isTrue, reason: 'id ${cfg.id} twice');
      expect(seeds.add(cfg.seed), isTrue, reason: 'seed of ${cfg.id} twice');
    }
    final shipped = <String>[
      for (final t in Tier.values) ...casePacks[t.name]!,
      ...christmasPackCases,
      ...catPackCases,
    ];
    expect(shipped, hasLength(slots.length));
    final caseIds = <String>{};
    final titles = <String>{};
    for (final text in shipped) {
      final h = readHeader(text);
      expect(caseIds.add(h.id), isTrue, reason: 'case ${h.id} twice');
      expect(titles.add(h.title), isTrue, reason: 'title "${h.title}" twice');
    }
    // The shipped ids: every slot that is made, and the books' cases in the
    // slots they took (GEN-085, 2026-12-09).
    final laidOut = <PackEntry>[
      for (final t in Tier.values) ...layOut(campaign(t), frozenFor(t.name)),
      ...layOut(christmasCampaign(), frozenFor(christmasPack)),
      ...layOut(catCampaign(), frozenFor(catPack)),
    ];
    expect(caseIds, <String>{
      for (final e in laidOut) e.slot?.id ?? e.frozen!.id,
    });
    final places = <String, Set<String>>{
      christmasPack: <String>{for (final s in christmasSettings) s.id},
      catPack: <String>{for (final s in catSettings) s.id},
      '': <String>{for (final s in settings) s.id},
    };
    for (final t in Tier.values.skip(1)) {
      for (final (mode, level) in <(String, List<GenConfig>)>[
        ('', campaign(t)),
        (christmasPack, christmasCampaign().where((c) => c.tier == t).toList()),
        (catPack, catCampaign().where((c) => c.tier == t).toList()),
      ]) {
        // A Christmas level visits every place with room for the cast of
        // at least one of its slots: the Snow Train is open to seven of the
        // cast since problem 105 (owner, 2026-12-05: no reindeer in the
        // train), too few for the grids of Very hard (GEN-071).
        final want = mode == christmasPack
            ? <String>{
                for (final s in christmasSettings)
                  if (level.any(
                    (GenConfig c) => christmasCastRoom(s) >= c.people - 1,
                  ))
                    s.id,
              }
            : places[mode];
        expect(
          <String>{for (final cfg in level) cfg.setting},
          want,
          reason: '${mode.isEmpty ? 'detective' : mode} ${t.name}',
        );
      }
    }
  });

  // The Cats pack (GEN-061), level by level, held to the same check.
  final catSlots = catCampaign();
  test('GEN-061 there is a Cats case for every slot, stored as written', () {
    // The cat book's cases stand among the slots (GEN-085, 2026-12-09):
    // a slot a book case took is not made.
    final entries = layOut(catSlots, frozenFor(catPack));
    expect(catPackCases, hasLength(entries.length));
    for (var i = 0; i < catPackCases.length; i++) {
      final slot = entries[i].slot;
      if (slot == null) {
        expect(catPackCases[i], entries[i].frozen!.text);
        continue;
      }
      final c = parseCase(catPackCases[i]);
      expect(c.id, slot.id);
      expect(c.setting, slot.setting);
      expect(c.people.length, slot.people);
      expect(writeCase(c), catPackCases[i]);
    }
  });
  for (final tier in Tier.values) {
    test(
      'GEN-061 GEN-062 GEN-063 GEN-065 every Cats ${tier.name} case passes the '
      'honest check',
      () {
        final pack = catPacks[tier.name]!;
        expect(pack, hasLength(200));
        for (var i = 0; i < pack.length; i++) {
          expect(
            checkShipped(pack[i], tier),
            isNull,
            reason: 'cat ${tier.name} #${i + 1}',
          );
        }
      },
    );
  }

  for (final tier in Tier.values) {
    final pack = casePacks[tier.name]!;

    test('APP-QAL-002 GEN-010 GEN-013 GEN-014 GEN-015 GEN-019 GEN-020 GEN-025 GEN-044 GEN-045 GEN-046 GEN-048 GEN-049 GEN-050 GEN-051 GEN-053 GEN-054 GEN-055 GEN-056 GEN-057 GEN-065 '
        'every ${tier.name} case passes the honest check', () {
      for (var i = 0; i < pack.length; i++) {
        expect(
          checkShipped(pack[i], tier),
          isNull,
          reason: '${tier.name} #${i + 1}',
        );
      }
    });

    test('GEN-009 every ${tier.name} case is stored exactly as written', () {
      // The Detective book's cases of this level stand among the slots
      // (GEN-085, 2026-12-09), as frozen, byte for byte.
      final entries = layOut(campaign(tier), frozenFor(tier.name));
      expect(pack, hasLength(entries.length));
      final titles = <String>{};
      for (var i = 0; i < pack.length; i++) {
        final c = parseCase(pack[i]);
        final slot = entries[i].slot;
        if (slot == null) {
          expect(pack[i], entries[i].frozen!.text, reason: c.id);
        } else {
          expect(c.id, slot.id);
          expect(c.setting, slot.setting);
          expect(c.liar, slot.liar);
          expect(c.noTouch, slot.noTouch);
          expect(c.people.length, slot.people);
          expect(writeCase(c), pack[i]);
        }
        expect(titles.add(c.title), isTrue, reason: 'title used twice');
      }
    });

    test(
      'GEN-024 APP-UX-003 every ${tier.name} clue reads as a full sentence',
      () {
        final compass = RegExp(r'\b(north|south|east|west)\b');
        for (final text in pack) {
          final c = parseCase(text);
          for (final clue in c.clues) {
            final s = describeClue(c, clue);
            expect(s, endsWith('.'));
            expect(s, isNot(contains('null')));
            expect(s, isNot(contains('  ')));
            // A grid may be named so ("North Park"); a statement never
            // points that way.
            var said = s.toLowerCase();
            for (final g in c.grids) {
              said = said.replaceAll(g.label.toLowerCase(), '');
            }
            expect(said, isNot(matches(compass)));
          }
          // A case is about a thing, in its turn (GEN-059).
          expect(describeSilent(c), contains('person is in its area'));
        }
      },
    );

    test('GEN-021 no ${tier.name} statement mentions the silent piece', () {
      for (final text in pack) {
        final c = parseCase(text);
        for (final clue in c.clues) {
          if (clue is Rel) expect(clue.other, isNot(c.silent));
          if (clue is AloneWith) expect(clue.others, isNot(contains(c.silent)));
        }
      }
    });
  }

  test('GEN-047 GEN-049 nobody on an object is said to be beside, see or have '
      'in their line one of its kind, in any pack or lesson, and no liar '
      'says so', () {
    var statements = 0;
    var liars = 0;
    var beside = 0;
    final texts = <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
      for (final Lesson lesson in lessons) lesson.text,
    ];
    for (final text in texts) {
      final c = parseCase(text);
      final at = c.solution!;
      if (c.liar) liars++;
      for (final clue in <Clue>[...c.clues, ...c.extras]) {
        statements++;
        if (clue is Is && clue.test is BesideKind) beside++;
        // Someone who is on a hay bale and "was beside a hay bale": true
        // only through a second bale, which reads as the same one
        // (input/problem20). Until 2026-12-01 the packs held 43 such.
        expect(
          besideOwnKind(c, at, clue),
          isFalse,
          reason: '${c.id}: ${describeClue(c, clue)}',
        );
      }
    }
    // The packs are full of "beside", and hold liar cases (2400 cases:
    // 1200 Detective and 1200 Christmas since 2026-12-09).
    expect(texts.length, 2400 + lessons.length);
    expect(statements, greaterThan(10000));
    expect(beside, greaterThan(500));
    expect(liars, greaterThan(0));
  });

  test('GEN-050 every diving board of every pack and lesson has one end on '
      "its area's edge and the other over the water", () {
    var boards = 0;
    var mirrored = 0;
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
      for (final Lesson lesson in lessons) lesson.text,
    ]) {
      final c = parseCase(text);
      expect(looseMount(c), isNull, reason: c.id);
      for (final group in objectsOf(c)) {
        final kind = c.kinds[c.cells[group.first].kind].name;
        if (!mountedKinds.contains(kind)) continue;
        boards++;
        final end = mountEndOf(c, group);
        expect(end, isNotNull, reason: '${c.id} $kind');
        if (end == 1) mirrored++;
      }
    }
    // The hotel's pool asks for a board, a mattress or a ring: the packs
    // hold boards, and some of them are fixed at their bottom or right end.
    expect(boards, greaterThan(5));
    expect(mirrored, greaterThan(0));
  });

  test('GEN-051 every pier of every pack and lesson shares a wall with '
      'water', () {
    var piers = 0;
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
      for (final Lesson lesson in lessons) lesson.text,
    ]) {
      final c = parseCase(text);
      expect(dryPier(c), isNull, reason: c.id);
      if (c.areas.any((AreaDef a) => pierRooms.contains(a.name))) piers++;
    }
    // Before the rule (2026-12-02) 24 of the 47 cases with a Pier had it
    // away from the Sea; the Beach still has its Pier in every level.
    expect(piers, greaterThan(20));
  });

  test('GEN-015 each tier needs its own techniques and no harder ones', () {
    for (final tier in Tier.values) {
      for (final text in casePacks[tier.name]!) {
        final c = parseCase(text);
        final hardest = solveLogic(c).hardest;
        expect(tier.accepts(hardest), isTrue, reason: c.id);
        // Without its hardest technique the case is not solved.
        if (hardest.index > Technique.single.index) {
          final below = Technique.values[hardest.index - 1];
          expect(solveLogic(c, max: below).solved, isFalse, reason: c.id);
        }
      }
    }
  });

  test('GEN-026 a hint is available from any correct partial placement', () {
    for (final tier in Tier.values) {
      final c = parseCase(casePacks[tier.name]!.first);
      final answer = c.solution!;
      for (var placed = 0; placed < c.people.length; placed++) {
        final fixed = <int, int>{for (var p = 0; p < placed; p++) p: answer[p]};
        final r = solveLogic(c, fixed: fixed);
        expect(r.solved, isTrue, reason: '${c.id} with $placed placed');
        expect(r.pos, answer);
      }
    }
  });

  test('GEN-033 no two titles of the game read the same in any language: '
      'the lessons and every case of the three modes', () {
    // Owner, 2026-12-03 (problem 61): "no two level names may be the same
    // anywhere in the game", every mode and level; the books stay apart.
    final seen = <String, String>{};
    final twice = <String>[];
    for (final text in <String>[
      for (final l in lessons) l.text,
      for (final p in casePacks.values) ...p,
      ...christmasPackCases,
      ...catPackCases,
    ]) {
      final c = parseCase(text);
      for (final r in titleReadings(<CaseDef>[c])) {
        final other = seen[r];
        if (other != null) twice.add('${c.id} and $other: $r');
        seen[r] = c.id;
      }
    }
    expect(twice, isEmpty);
  });

  test('GEN-022 pack files carry the generated header', () {
    for (final tier in Tier.values) {
      final file = File('lib/data/${packFileName(tier)}');
      final text = file.readAsStringSync();
      expect(text, startsWith('// GENERATED by '));
      expect(text, contains('do not edit by hand'));
      expect(text, contains('const List<String> ${packVariable(tier)} ='));
    }
  });

  test('GEN-022 regenerating a pack reproduces the file byte for byte', () {
    // The two cheapest packs; `generate_cases.dart --dry-run` covers all.
    // The titles as the build makes them differ across the mode
    // (`distinctTitles`, GEN-033): the levels before take theirs first.
    // As `tool/generate_cases.dart` does it: the lessons' and the frozen
    // books' titles taken first (GEN-085), the book cases in their slots.
    final taken = titleReadings(<CaseDef>[
      for (final l in lessons) parseCase(l.text),
      for (final e in bookEditions)
        for (final c in e.cases) parseCase(c.text),
    ]);
    for (final tier in <Tier>[Tier.tutorial, Tier.easy]) {
      final entries = layOut(campaign(tier), frozenFor(tier.name));
      final slots = <GenConfig>[
        for (final e in entries)
          if (e.slot != null) e.slot!,
      ];
      final cases = distinctTitles(<CaseDef>[
        for (final cfg in slots) generateCase(cfg).result!,
      ], taken);
      final written = <GenConfig, String>{
        for (var i = 0; i < slots.length; i++) slots[i]: writeCase(cases[i]),
      };
      final onDisk = File('lib/data/${packFileName(tier)}')
          .readAsStringSync()
          .replaceAll('\r\n', '\n');
      expect(
        renderLaidOutPack(tier.name, entries, written),
        onDisk,
        reason: tier.name,
      );
    }
  });

  test('every case uses a known setting and only its areas and objects', () {
    for (final tier in Tier.values) {
      for (final text in casePacks[tier.name]!) {
        final c = parseCase(text);
        final setting = settings.firstWhere(
          (SettingDef s) => s.id == c.setting,
        );
        final areaNames = <String>{for (final a in setting.areas) a.name};
        for (final a in c.areas) {
          expect(areaNames, contains(a.name), reason: c.id);
        }
        for (final k in c.kinds) {
          final spec = setting.kinds.firstWhere(
            (KindSpec s) => s.code == k.code,
          );
          expect(spec.name, k.name);
          expect(spec.sit, k.canOccupy);
        }
      }
    }
  });
}
