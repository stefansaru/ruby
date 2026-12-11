// The owner's rulings of 2026-12-11 on the board: no two areas of water
// side by side (GEN-096), and a natural space (a cave) with no door and no
// window, lit by its candle (GEN-087, GEN-088, GEN-091 as amended).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_layout.dart';
import 'package:ruby/gen/gen_scene.dart';

/// `easy-108` as it was shipped before the rulings (owner, 2026-12-11: "In
/// case 108 Easy the cave should have no door and no window"; its Lake lay
/// beside its Stream).
const String easy108 = '''
case easy-108
title The Magic Diamond Ring in the Cave
setting forest
area A Path
area B Lake
area C Pines
area D Cave
area E Clearing
area F Stream
kind l sit log
kind b sit boat
kind e block pine tree
kind v block big rock
kind k block small rock
kind z sit plank bridge
grid Forest 6 6
Ce. C.. Fz. Al. E.. E..
C.. C.. F.. Al. Ek. E..
C.. C.. Fz. A.. E.. E..
B.. Bb1 F.. A.. E.. Ek.
B.. Bb1 F.. A.. D.. D..
B.. B.. F.. A.. Dv2 Dv2
open Forest 5 5 W door
open Forest 5 5 N window
open Forest 6 6 S window
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
silent V Vince m
clue A is on l
clue B is beside z
clue C is col 6
clue C is in D
clue D is beside b
clue D is col 1
clue E is in E
extra E is col 5
solution A=1:1:4 B=1:2:3 C=1:5:6 D=1:4:1 E=1:3:5 V=1:6:2
''';

/// Every case of every pack, the books' among them (GEN-085).
Iterable<CaseDef> generated() sync* {
  for (final pack in <Iterable<String>>[
    ...casePacks.values,
    catPackCases,
    christmasPackCases,
  ]) {
    for (final text in pack) {
      yield parseCase(text);
    }
  }
}

/// The places with two areas of water: each lays a stream (GEN-094).
const List<String> wetPlaces = <String>[
  'forest',
  'park',
  'farm',
  'farm_cat',
  'stable',
  'winterpark',
];

void main() {
  test('GEN-096 waterBesideWater names a lake beside a stream, and no pack '
      'case has two areas of water side by side', () {
    expect(waterBesideWater(parseCase(easy108)), contains('beside the'));
    var wet = 0;
    for (final c in generated()) {
      expect(waterBesideWater(c), isNull, reason: c.id);
      if (c.areas.where((a) => waterRooms.contains(a.name)).length >= 2) wet++;
    }
    // Cases with a stream and a pond or a lake, apart.
    expect(wet, greaterThan(50));
  });

  test('GEN-096 a scene of every place with two areas of water keeps them '
      'apart, and the stream is still laid', () {
    var streams = 0;
    var both = 0;
    for (final place in wetPlaces) {
      final christmas = findSetting(place)!.christmas;
      for (var seed = 0; seed < 30; seed++) {
        final c = drawScene(
          GenConfig(
            id: 'test-${seed + 1}',
            tier: Tier.hard,
            setting: place,
            grids: <(int, int)>[(7, 7)],
            seed: seed,
            lost: christmas ? 'star' : null,
          ),
          Random(seed),
        );
        if (c == null) continue;
        expect(waterBesideWater(c), isNull, reason: '$place seed $seed');
        final water = c.areas.where((a) => waterRooms.contains(a.name));
        if (water.any((a) => a.name.contains('Stream'))) streams++;
        if (water.length >= 2) both++;
      }
    }
    expect(streams, greaterThan(40));
    expect(both, greaterThan(10));
  });

  test('GEN-096 layoutHouseWithStream puts the stream on no line beside a '
      'pond: it moves the pond away, or lays no stream', () {
    final park = findSetting('park')!;
    final plan = park.layout as House;
    final stream = park.areas.firstWhere((s) => s.name == plan.stream);
    var laid = 0;
    var withPond = 0;
    for (var seed = 0; seed < 200; seed++) {
      final rnd = Random(seed);
      final pool = <AreaSpec>[
        for (final s in park.areas)
          if (s != stream) s,
      ]..shuffle(rnd);
      // The pond among the areas drawn.
      final at = pool.indexWhere((s) => s.name == 'Pond');
      pool.insert(0, pool.removeAt(at));
      final areaOf = List<List<int>>.generate(
        7,
        (_) => List<int>.filled(7, -1),
      );
      final specs = layoutHouseWithStream(
        plan: plan,
        stream: stream,
        areaOf: areaOf,
        has: List<List<bool>>.generate(7, (_) => List<bool>.filled(7, true)),
        pool: pool,
        wanted: 5,
        first: 0,
        rnd: rnd,
      );
      if (specs == null) continue;
      laid++;
      final pond = specs.indexWhere((s) => s.name == 'Pond');
      if (pond < 0) continue;
      withPond++;
      final water = specs.length - 1;
      for (var r = 0; r < 7; r++) {
        for (var k = 0; k < 7; k++) {
          if (areaOf[r][k] != pond) continue;
          for (final (dr, dk) in steps) {
            final rr = r + dr;
            final kk = k + dk;
            if (rr < 0 || kk < 0 || rr >= 7 || kk >= 7) continue;
            expect(areaOf[rr][kk], isNot(water), reason: 'seed $seed');
          }
        }
      }
    }
    expect(laid, greaterThan(50));
    expect(withPond, greaterThan(20));
  });

  test('GEN-091 GEN-087 a natural space has no door and no window: the '
      'check names one, doorFits refuses one, and no pack case has one', () {
    expect(naturalOpening(parseCase(easy108)), isNotNull);
    const cave = AreaSpec('Cave', 'k');
    const cabin = AreaSpec('Cabin', 'c');
    const path = AreaSpec('Path', 'l', indoor: false);
    expect(doorFits(cave, path), isFalse);
    expect(doorFits(cabin, cave), isFalse);
    expect(doorFits(cabin, path), isTrue);
    var caves = 0;
    for (final c in generated()) {
      expect(naturalOpening(c), isNull, reason: c.id);
      if (c.areas.any((a) => naturalRooms.contains(a.name))) caves++;
    }
    expect(caves, greaterThan(20));
  });

  test('GEN-088 a natural space holds its light wherever it lies, when a '
      'square was free for it', () {
    var caves = 0;
    var lit = 0;
    for (final c in generated()) {
      for (var a = 0; a < c.areas.length; a++) {
        if (!naturalRooms.contains(c.areas[a].name)) continue;
        caves++;
        final mine = c.cells.where((Cell x) => x.area == a);
        if (mine.any(
          (Cell x) => x.kind >= 0 && lightKinds.contains(c.kinds[x.kind].name),
        )) {
          lit++;
          continue;
        }
        // The light is laid after the must kinds: without it, the room was
        // full at its turn.
        expect(
          mine.where((Cell x) => x.kind < 0),
          isEmpty,
          reason:
              '${c.id}: the ${c.areas[a].name} has an empty square and '
              'no light',
        );
      }
    }
    expect(caves, greaterThan(20));
    expect(lit, greaterThan(caves ~/ 2));
  });
}
