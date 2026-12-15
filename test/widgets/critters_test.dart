// The art install of 2026-12-12 (owner: "not all the animations and
// graphics seems to be in"; docs/features/BoardLife.md, section 14): the
// critters of every place (LifePlan per place, the owner's rules), the
// seesaw's riders, the lights on the table tops, the coffees' rename, the
// drawn water and the drawn scenes' timings.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/data/table_tops.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_ground.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/grid_light.dart';

const Size _box = Size(300, 300);

Future<ui.Image> _drawing(int w, int h, Rect solid, Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(solid, Paint()..color = colour);
  return recorder.endRecording().toImage(w, h);
}

/// The first case of [mode]'s packs in the place [place].
CaseDef _caseIn(Mode mode, String place) {
  final packs = switch (mode) {
    Mode.cat => catPacks,
    Mode.christmas => christmasPacks,
    _ => casePacks,
  };
  return parseCase(
    packs.values
        .expand((List<String> p) => p)
        .firstWhere((String t) => t.contains('\nsetting $place\n')),
  );
}

/// Every critter that visits grid 0 of [c] in [mode].
Set<Critter> _kinds(CaseDef c, Mode mode, [WeatherPlan? weather]) => <Critter>{
  for (final (spot, _, _) in LifePlan.of(c, 0, weather, mode).visits) spot.kind,
};

void main() {
  setUp(CritterStir.reset);

  test("APP-UX-038 every place of the critters' table is a place of the "
      'data, each line names its own areas, and every critter is drawn, '
      'every frame of every motion', () {
    for (final MapEntry(key: place, value: lines) in critterPlaces.entries) {
      final setting = findSetting(place);
      expect(setting, isNotNull, reason: place);
      final areas = <String>{
        for (final a in <AreaSpec>[...setting!.areas, ...setting.awaitedAreas])
          a.name,
      };
      for (final (kind, names, weight) in lines) {
        expect(areas, containsAll(names), reason: '$place ${kind.name}');
        expect(<double>[common, nowAndThen, rare], contains(weight));
      }
    }
    for (final k in Critter.values) {
      for (var n = 0; n < k.frames; n++) {
        expect(
          File('assets/art/${k.drawing(n)}.png').existsSync(),
          isTrue,
          reason: k.drawing(n),
        );
      }
    }
    // Every place of the three packs has critters of its own.
    for (final s in <SettingDef>[
      ...settings,
      ...catPlaces,
      ...christmasSettings,
    ]) {
      expect(critterPlaces.containsKey(s.id), isTrue, reason: s.id);
    }
  });

  test(
    'APP-UX-038 a critter is drawn one and a half times its size in life',
    () {
      expect(Critter.lifeSize, 1.5);
      for (final k in Critter.values) {
        if (k.way == CritterWay.first) {
          expect(k.pixel, 1 / (2 * gridArt));
          continue;
        }
        // Its drawing's visible width on the board, in squares.
        expect(
          k.seen * k.pixel,
          closeTo(1.5 * k.width / 64, 1e-9),
          reason: k.name,
        );
      }
    },
  );

  test('APP-UX-038 each place has its own critters on its board: the crab '
      'on the beach, the hen on the farm, the pigeon in the city, the robin '
      'in the snow, the pigeon on the roofs', () {
    expect(
      _kinds(_caseIn(Mode.detective, 'beach'), Mode.detective),
      anyOf(contains(Critter.crab), contains(Critter.seagull)),
    );
    // Only its own: the place's lines and the four first creatures (the
    // robin on their crowns in the snow).
    for (final (mode, place) in <(Mode, String)>[
      (Mode.detective, 'farm'),
      (Mode.detective, 'forest'),
      (Mode.cat, 'flats'),
      (Mode.christmas, 'stable'),
    ]) {
      final own = <Critter>{
        for (final l in critterLinesOf(place, mode)) l.$1,
        Critter.sparrow,
        Critter.butterfly,
        Critter.bee,
        Critter.snail,
        Critter.robin,
      };
      final kinds = _kinds(_caseIn(mode, place), mode);
      expect(own, containsAll(kinds), reason: place);
      expect(
        kinds.intersection(<Critter>{
          for (final l in critterLinesOf(place, mode)) l.$1,
        }),
        isNotEmpty,
        reason: place,
      );
    }
    expect(
      _kinds(_caseIn(Mode.detective, 'city'), Mode.detective),
      contains(Critter.pigeon),
    );
    // The robin in the first Christmas case whose snowy areas have room.
    final snowy = christmasPacks.values
        .expand((List<String> p) => p)
        .map(parseCase)
        .firstWhere(
          (CaseDef c) => critterLinesOf(c.setting, Mode.christmas).any(
            (CritterLine l) =>
                l.$1 == Critter.robin &&
                critterSquares(c, 0, l.$1, l.$2).isNotEmpty,
          ),
        );
    expect(_kinds(snowy, Mode.christmas), contains(Critter.robin));
    expect(
      _kinds(_caseIn(Mode.cat, 'rooftops'), Mode.cat),
      contains(Critter.pigeon),
    );
  });

  test('APP-UX-038 no mouse, rat, fish or cat critter in a Cats case, the '
      'places Cats shares with Detective too', () {
    for (final line in <CritterLine>[
      for (final place in critterPlaces.keys)
        ...critterLinesOf(place, Mode.cat),
    ]) {
      expect(line.$1.notInCats, isFalse, reason: line.$1.name);
    }
    expect(
      critterLinesOf('beach', Mode.detective).map((l) => l.$1),
      contains(Critter.fish),
    );
    expect(
      critterLinesOf('beach', Mode.cat).map((l) => l.$1),
      isNot(contains(Critter.fish)),
    );
    for (final place in <String>[
      'beach',
      'farm_cat',
      'park',
      'ship',
      'home_cat',
    ]) {
      final kinds = _kinds(_caseIn(Mode.cat, place), Mode.cat);
      expect(kinds.where((Critter k) => k.notInCats), isEmpty, reason: place);
    }
  });

  test(
    'APP-UX-038 critters come now and then: one at a time, one every 20 '
    'to 40 s, gone in a few seconds; a rare one at most once in 3 minutes',
    () {
      final c = _caseIn(Mode.detective, 'park');
      final visits = LifePlan.of(c, 0, null, Mode.detective).visits;
      expect(visits.length, greaterThan(100));
      for (var n = 0; n < visits.length; n++) {
        final (spot, from, to) = visits[n];
        expect(to - from, inInclusiveRange(stayLeast, stayLeast + staySpread));
        if (n > 0) {
          final gap = from - visits[n - 1].$2;
          expect(gap, greaterThanOrEqualTo(comeLeast));
          // A visit skipped for the weather leaves a longer gap; none here.
          expect(gap, lessThanOrEqualTo(comeLeast + comeSpread));
          expect(
            from,
            greaterThanOrEqualTo(visits[n - 1].$3),
            reason: 'one at a time',
          );
        }
      }
      final rares = <double>[
        for (final (spot, from, _) in visits)
          if (critterLinesOf(
            'park',
            Mode.detective,
          ).any((l) => l.$1 == spot.kind && l.$3 == rare))
            from,
      ];
      for (var n = 1; n < rares.length; n++) {
        expect(rares[n] - rares[n - 1], greaterThanOrEqualTo(rareGap));
      }
    },
  );

  test('APP-UX-038 critters hide in the rain (the frog, the hen and the snail '
      'stay out) and only the snowy ones come in the snow', () {
    const rain = WeatherPlan(Weather.rain, <(double, double)>[(0, 7200)]);
    final farm = _caseIn(Mode.detective, 'farm');
    final levels = shadeLevels(farm);
    for (final (spot, _, _) in LifePlan.of(farm, 0, rain).visits) {
      if (levels[farm.cells[spot.square].area] != Shade.open) continue;
      expect(spot.kind.outInRain, isTrue, reason: spot.kind.name);
    }
    const snow = WeatherPlan(Weather.snow, <(double, double)>[(0, 7200)]);
    final stable = _caseIn(Mode.christmas, 'stable');
    final open = shadeLevels(stable);
    for (final (spot, _, _) in LifePlan.of(
      stable,
      0,
      snow,
      Mode.christmas,
    ).visits) {
      if (open[stable.cells[spot.square].area] != Shade.open) continue;
      expect(spot.kind.outInSnow, isTrue, reason: spot.kind.name);
    }
  });

  test('APP-UX-038 a critter keeps to its own squares: free ones of its '
      'areas, water for a swimmer, the bank for the frog', () {
    for (final (mode, place) in <(Mode, String)>[
      (Mode.detective, 'park'),
      (Mode.detective, 'beach'),
      (Mode.detective, 'forest'),
      (Mode.christmas, 'cabin'),
    ]) {
      final c = _caseIn(mode, place);
      for (final (kind, names, _) in critterLinesOf(place, mode)) {
        for (final i in critterSquares(c, 0, kind, names)) {
          final floor = floorOf(c.areas[c.cells[i].area].name, c.setting);
          switch (kind.way) {
            case CritterWay.swimmer || CritterWay.hover || CritterWay.wader:
              expect(floor == 'water' || c.cells[i].kind >= 0, isTrue);
            case CritterWay.leaper:
              expect(floor, isNot('water'));
              expect(c.cells[i].kind, lessThan(0));
            case CritterWay.stayer when kind == Critter.owl:
              expect(c.cells[i].kind, greaterThanOrEqualTo(0));
            default:
              expect(c.cells[i].kind, lessThan(0), reason: '$place $kind');
              expect(names, contains(c.areas[c.cells[i].area].name));
          }
        }
      }
    }
  });

  test('APP-UX-038 a critter never stands where an object is drawn: not on '
      'its squares (a long one spans them all), not on the square just above '
      'it (owner, 2026-12-12: "Bird seems to hover above that bush"), nor on '
      'a person', () async {
    final image = await _drawing(
      4,
      4,
      const Rect.fromLTWH(0, 0, 4, 4),
      Colors.brown,
    );
    // Every case with a hedge (two squares or a corner) and a tree (tall,
    // rising over its square) among their objects, in all three modes.
    final cases = <(CaseDef, Mode)>[
      for (final (mode, packs) in <(Mode, Map<String, List<String>>)>[
        (Mode.detective, casePacks),
        (Mode.cat, catPacks),
        (Mode.christmas, christmasPacks),
      ])
        for (final text in packs.values.expand((List<String> p) => p))
          if (text.contains(' hedge\n') &&
              RegExp(r' (apple |pine )?tree\n').hasMatch(text))
            (parseCase(text), mode),
    ];
    expect(cases.length, greaterThan(20));
    var checked = 0;
    var drawnCount = 0;
    for (final (c, mode) in cases) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final plan = LifePlan.of(c, g, WeatherPlan.of(c, mode), mode);
        for (final (spot, _, _) in plan.visits) {
          final k = spot.kind;
          // Perched by design: the sparrow (the robin on snow) and the
          // owl in a tree's crown, the butterfly and the bee on their
          // flowers, the seal in its ice hole.
          final on = c.cells[spot.square].kind;
          final under = on < 0 ? '' : c.kinds[on].name;
          if ((k.way == CritterWay.first && k != Critter.snail) ||
              crownKinds.contains(under) ||
              under == 'ice hole') {
            continue;
          }
          final x = c.cells[spot.square];
          expect(x.kind, lessThan(0), reason: '${c.id} $k on an object');
          if (x.row + 1 < grid.rows) {
            final below = grid.cellAt[x.row + 1][x.col];
            if (below >= 0 && c.cells[below].kind >= 0) {
              fail(
                '${c.id} $k just above ${c.kinds[c.cells[below].kind].name}',
              );
            }
          }
          checked++;
        }
        // Nor on a person: with the people at their solution's squares, no
        // critter is drawn on one (the board's own rule, case_grid's
        // `_blocked`).
        final people = c.solution!.toSet();
        for (final (_, from, to) in plan.visits.take(30)) {
          final t = (from + to) / 2;
          for (final (_, at, _) in critterFrames(
            plan,
            t,
            (String _) => image,
            (int square, Critter _) => people.contains(square),
          )) {
            expect(people, isNot(contains(at.square)));
            drawnCount++;
          }
        }
      }
    }
    expect(checked, greaterThan(100));
    expect(drawnCount, greaterThan(100));
  });

  test('APP-UX-038 a walking critter has a soft shadow under its feet, a '
      'sitting flier a faint one that fades as it rises, a swimmer none', () {
    const square = Rect.fromLTWH(0, 0, 64, 64);
    final walker = Critter.values.firstWhere(
      (Critter k) => k.way == CritterWay.walker,
    );
    final flier = Critter.values.firstWhere(
      (Critter k) => k.way == CritterWay.flier,
    );
    final swimmer = Critter.values.firstWhere(
      (Critter k) => k.way == CritterWay.swimmer,
    );
    CritterAt at(Critter k, double y) => (
      kind: k,
      square: 0,
      frame: 0,
      foot: Offset(16, y),
      flip: false,
      alpha: 1,
    );
    final (oval, dark) = critterShadow(at(walker, 29), square, 64, 32)!;
    expect(dark, critterShadowAlpha);
    // Under its feet: on its ground line, the middle of the square a little
    // low (R26-2, 2026-12-14), centred on its foot.
    expect(oval.center, const Offset(32, walkerGround * 2));
    expect(oval.height, lessThan(oval.width));
    final (_, faint) = critterShadow(at(flier, 28), square, 64, 32)!;
    expect(faint, lessThan(dark));
    final (high, higher) = critterShadow(at(flier, 22), square, 64, 32)!;
    expect(higher, lessThan(faint));
    // A flier's on its own ground line (28), the walker's at the middle.
    expect(high.center.dy, 56, reason: 'on the ground');
    expect(critterShadow(at(flier, 10), square, 64, 32), isNull);
    expect(critterShadow(at(swimmer, 26), square, 64, 32), isNull);
    // A crawler seen from above (the lizard): its shadow under the middle
    // of its body, not under its tail (owner, 2026-12-14).
    for (final k in seenFromAbove) {
      final shadow = critterShadow(at(k, 29), square, 64, 32, 32);
      if (shadow == null) continue; // a hanging spider casts none
      final (body, _) = shadow;
      final box = critterBox(at(k, 29), square, 64, 32, 32);
      expect(body.center.dy, greaterThan(box.top + box.height * 0.4));
      expect(body.center.dy, lessThan(box.top + box.height * 0.7));
      expect(box.contains(body.center), isTrue, reason: k.name);
    }
  });

  test('APP-UX-038 a placed piece makes a critter scurry off; one never seen '
      'there does not come; a tapped critter hops', () {
    const spot = (kind: Critter.mouse, square: 4, area: 0);
    final calm = critterNow(spot, 2, 3);
    final going = critterNow(spot, 2.2, 2.8, scared: 0.2);
    expect((going.foot - calm.foot).distance, greaterThan(4));
    expect(going.alpha, lessThan(calm.alpha));
    expect(critterNow(spot, 3, 2, scared: scurryTime).alpha, 0);
    final hop = critterNow(spot, 2, 3, tapped: tapTime / 2);
    expect(hop.foot.dy, lessThan(calm.foot.dy - tapHop * 0.9));
    expect(critterNow(spot, 2, 3, tapped: tapTime).foot, calm.foot);
    // A robin flaps (its flying frames).
    const robin = (kind: Critter.robin, square: 4, area: 0);
    final flap = critterNow(robin, 3, 3, tapped: 0.1);
    expect(flap.frame, greaterThanOrEqualTo(Critter.robin.startOf(1)));
    // On the board: seen, then a piece on its square: it goes.
    const plan = LifePlan(<(LifeSpot, double, double)>[(spot, 10, 15)]);
    final stir = CritterStir.of('test', 0);
    var blocked = false;
    final drawn = <String, ui.Image>{};
    ui.Image? draw(String key) => drawn[key];
    expect(
      critterFrames(plan, 11, draw, (_, _) => blocked, stir),
      isEmpty,
      reason: 'not drawn',
    );
    stir.seen.add(0);
    blocked = true;
    critterFrames(plan, 12, draw, (_, _) => blocked, stir);
    expect(stir.scared[0], 12);
    final never = CritterStir.of('test', 1);
    critterFrames(plan, 12, draw, (_, _) => true, never);
    expect(never.scared, isEmpty, reason: 'never seen: it does not come');
  });

  test('APP-UX-038 every critter, each by its way, stays by its square over '
      'a whole visit with frames of its own; a flier comes in from aside and '
      'sits on its spot; a swimmer plays its frames once in order; a leaper '
      'hops off at the end; a dangler drops on its thread and climbs back', () {
    const visit = 6.0;
    for (final k in Critter.values) {
      if (k.way == CritterWay.first) continue;
      final spot = (kind: k, square: 7, area: 0);
      var lastFrame = -1;
      for (var t = 0.0; t <= visit; t += 0.05) {
        final at = critterNow(spot, t, visit - t);
        expect(at.kind, k);
        expect(at.square, 7);
        expect(at.frame, inInclusiveRange(0, k.frames - 1), reason: k.file);
        expect(k.drawing(at.frame), startsWith('life/${k.file}_'));
        expect(at.alpha, inInclusiveRange(0.0, 1.0));
        // Never further than half a square past its square's edge, but a
        // flier while it flies in or off.
        if (k.way != CritterWay.flier) {
          expect(at.foot.dx, inInclusiveRange(-16.0, 48.0), reason: k.file);
          expect(at.foot.dy, inInclusiveRange(-24.0, 48.0), reason: k.file);
        }
        if (k.way == CritterWay.swimmer) {
          expect(at.frame, greaterThanOrEqualTo(lastFrame), reason: k.file);
          lastFrame = at.frame;
        }
      }
      final middle = critterNow(spot, visit / 2, visit / 2);
      switch (k.way) {
        case CritterWay.flier:
          final arriving = critterNow(spot, 0.01, visit - 0.01);
          expect(
            (arriving.foot - middle.foot).distance,
            greaterThan(8),
            reason: '${k.file} flies in',
          );
          expect(middle.foot.dy, 28, reason: '${k.file} sits');
          expect(middle.alpha, 1);
        case CritterWay.leaper:
          final hopping = critterNow(spot, visit - 0.1, 0.1);
          expect(hopping.frame, greaterThanOrEqualTo(k.startOf(1)));
          expect(middle.frame, lessThan(k.startOf(1)), reason: 'croaks');
        case CritterWay.dangler:
          final start = critterNow(spot, 0.01, visit - 0.01);
          final end = critterNow(spot, visit - 0.01, 0.01);
          expect(middle.foot.dy, greaterThan(start.foot.dy), reason: 'down');
          expect(end.foot.dy, closeTo(start.foot.dy, 0.1), reason: 'back up');
        case CritterWay.swimmer:
          expect(lastFrame, k.frames - 1, reason: 'once through');
        default:
          break;
      }
    }
  });

  test("APP-UX-038 the seesaw's riders: the ends rise and fall by "
      'seesaw_ends.json, the other end against it', () {
    final ends = jsonDecode(
      File('sprites/pixellab/anim/seesaw_ends.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    for (final name in <String>['seesaw_lying_v1', 'seesaw_lying_v2']) {
      final e = ends[name] as Map<String, dynamic>;
      expect(e['left_end_lift'], seesawEndLift);
      expect(e['right_end_lift'], <int>[for (final v in seesawEndLift) -v]);
    }
    for (final name in <String>['seesaw_standing_v1', 'seesaw_standing_v2']) {
      expect(
        (ends[name] as Map<String, dynamic>)['far_end_lift'],
        seesawEndLift,
      );
    }
    expect(frameMs['seesaw'], 300);
  });

  testWidgets('APP-UX-038 a seesaw tilts only when someone stands on it, and '
      'its rider rises and falls with its end', (WidgetTester tester) async {
    final c = parseCase('''
case test-seesaw
title The Seesaw
setting park
area L Lawn
area P Playground
kind w block seesaw
grid Park 3 3
L.. L.. L..
Pw1 Pw1 L..
P.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:1 B=1:3:2 D=1:2:3
''');
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      for (final name in <String>[
        '',
        '_f1',
        '_f2',
        '_f3',
        '_f4',
        '_f5',
        '_f6',
        '_f7',
        '_f8',
      ]) {
        images['wide/seesaw_h1$name'] = await _drawing(
          128,
          64,
          const Rect.fromLTWH(4, 30, 120, 20),
          const Color(0xFFC0392B),
        );
      }
    });
    final art = Art(images);
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final objects = BoardObjects(c, g, art, wallShare: 0.09);
    final group = objects.order(0).single;
    final still = images['wide/seesaw_h1']!;
    // f2 shows at 0.6 s (300 ms a frame): the left end down.
    expect(identical(objects.layout(group, t: 0.6)!.image, still), isTrue);
    final ridden = objects.layout(group, t: 0.6, ridden: true)!;
    expect(identical(ridden.image, images['wide/seesaw_h1_f3']), isTrue);
    final left = group.firstWhere((int i) => c.cells[i].col == 0);
    final right = group.firstWhere((int i) => c.cells[i].col == 1);
    expect(objects.seesawLift(ridden, left, 0.6), -5 / pixelLabArt);
    expect(objects.seesawLift(ridden, right, 0.6), 5 / pixelLabArt);
    expect(objects.seesawLift(ridden, left, null), 0);
  });

  testWidgets('APP-UX-038 the lantern and the candles on a table give light '
      "and flicker; their flame and the coffees' steam play their frames", (
    WidgetTester tester,
  ) async {
    expect(lightTops, containsAll(<String>['lantern', 'narrow_candle']));
    expect(animatedTops, contains('narrow_coffees'));
    final c = parseCase('''
case test-cabin
title The Cabin
setting forest
area C Cabin
area G Clearing
kind s block small table
grid Forest 3 3
C.. C.. G..
C.. Cs. G..
C.. C.. G..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:3:2 D=1:2:1
''');
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      images['objects/small_table_blank'] = await _drawing(
        32,
        32,
        const Rect.fromLTWH(4, 12, 24, 18),
        const Color(0xFF7C3F26),
      );
      for (final name in <String>['', '_f1', '_f2', '_f3']) {
        images['tops/lantern$name'] = await _drawing(
          32,
          32,
          const Rect.fromLTWH(13, 16, 6, 10),
          const Color(0xFFF5C94A),
        );
      }
    });
    final art = Art(images);
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final objects = BoardObjects(c, g, art, wallShare: 0.09);
    expect(objects.topLights(0), hasLength(1));
    final group = objects.order(0).single;
    final frames = <ui.Image>{
      for (var t = 0.0; t < 3; t += 0.04)
        objects.layout(group, t: t)!.tops.single.$1,
    };
    expect(frames.length, greaterThan(1));
    expect(frames.contains(images['tops/lantern']), isFalse);
    expect(
      identical(objects.layout(group)!.tops.single.$1, images['tops/lantern']),
      isTrue,
      reason: 'still: the still drawing',
    );
    expect(lifeStep(c, Mode.detective), const Duration(milliseconds: 40));
  });

  test('APP-UX-038 the salt and pepper top is the coffees, everywhere', () {
    expect(narrowTopNames, contains('narrow_coffees'));
    expect(narrowTopNames.any((String n) => n.contains('salt')), isFalse);
    expect(File('assets/art/tops/narrow_coffees.png').existsSync(), isTrue);
    expect(
      File('assets/art/tops/narrow_salt_pepper.png').existsSync(),
      isFalse,
    );
    // The game's code and its drawings' names (the PixelLab sources keep
    // their old ids, sprites/pixellab and sizes.json's "source").
    for (final f in Directory(
      'lib',
    ).listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart')) continue;
      expect(
        f.readAsStringSync().contains('salt_pepper'),
        isFalse,
        reason: f.path,
      );
    }
    for (final f in Directory('assets/art').listSync(recursive: true)) {
      expect(f.path.contains('salt_pepper'), isFalse, reason: f.path);
    }
  });

  test('APP-UX-038 the water is drawn from its nine frames, all in step, and '
      "the drawn scenes play at their kind's pace", () {
    expect(drawnWater, isTrue);
    for (var n = 1; n <= 9; n++) {
      expect(File('assets/art/floors/water_f$n.png').existsSync(), isTrue);
    }
    expect(drawnFrameAt('swing', 3, 8, null), 0);
    expect(drawnFrameAt('swing', 3, 8, 0.19), 1);
    expect(drawnFrameAt('reeds', 3, 8, 0.23), 1);
    // A cow swishes its tail now and then, not round and round.
    final cow = <int>[
      for (var t = 0.0; t < 8; t += 0.05) drawnFrameAt('cow', 3, 8, t),
    ];
    expect(cow.where((int f) => f == 0).length, greaterThan(cow.length ~/ 2));
    expect(cow.toSet().length, greaterThan(4));
  });

  // Owner, 2026-12-13: "critters should not appear in squares which have
  // characters placed in them. At most one critter at a time per grid".
  test(
    'APP-UX-038 at most one critter at a time on a grid: the visits of '
    'every place never meet, in rain too; two at once draw only one',
    () async {
      const rain = WeatherPlan(Weather.rain, <(double, double)>[
        (30, 90),
        (400, 460),
      ]);
      for (final mode in Mode.values) {
        final packs = switch (mode) {
          Mode.cat => catPacks,
          Mode.christmas => christmasPacks,
          _ => casePacks,
        };
        for (final text in packs.values.expand((p) => p).take(60)) {
          final c = parseCase(text);
          for (var g = 0; g < c.grids.length; g++) {
            for (final w in <WeatherPlan?>[null, rain]) {
              final visits = LifePlan.of(c, g, w, mode).visits;
              for (var i = 1; i < visits.length; i++) {
                expect(
                  visits[i].$2,
                  greaterThanOrEqualTo(visits[i - 1].$3),
                  reason: '${c.id} grid $g',
                );
              }
            }
          }
        }
      }
      final image = await _drawing(
        32,
        32,
        const Rect.fromLTWH(0, 0, 32, 32),
        const Color(0xFF000000),
      );
      const a = (kind: Critter.mouse, square: 4, area: 0);
      const b = (kind: Critter.mouse, square: 9, area: 0);
      const both = LifePlan(<(LifeSpot, double, double)>[
        (a, 10, 15),
        (b, 11, 16),
      ]);
      final drawn = critterFrames(both, 12, (_) => image, (_, _) => false);
      expect(drawn, hasLength(1));
      expect(drawn.single.$2.square, 4);
      // The first one's square taken: the second is drawn instead, alone.
      final other = critterFrames(both, 12, (_) => image, (int s, _) => s == 4);
      expect(other.single.$2.square, 9);
    },
  );

  test('APP-UX-038 a critter never comes where a person stands, nor rests '
      'with its foot in a square a person holds; a seen one leaves', () async {
    final image = await _drawing(
      32,
      32,
      const Rect.fromLTWH(0, 0, 32, 32),
      const Color(0xFF000000),
    );
    const owl = (kind: Critter.owl, square: 9, area: 0);
    const plan = LifePlan(<(LifeSpot, double, double)>[(owl, 10, 16)]);
    // Its perch in the square above (row up): square 5 there.
    ({bool skip, Offset? at}) perch(int _, LifeSpot _) =>
        (skip: false, at: const Offset(16, -6));
    int? foot(int square, Offset at) => at.dy < 0 ? 5 : square;
    expect(
      critterFrames(plan, 12, (_) => image, (_, _) => false, null, perch, foot),
      hasLength(1),
    );
    expect(
      critterFrames(
        plan,
        12,
        (_) => image,
        (int s, _) => s == 5,
        null,
        perch,
        foot,
      ),
      isEmpty,
      reason: 'a person on the square its perch lies in',
    );
    expect(
      critterFrames(plan, 12, (_) => image, (int s, _) => s == 9),
      isEmpty,
      reason: 'a person on its own square',
    );
    // Seen, then a person placed there: it scurries off and is gone.
    final stir = CritterStir.of('foot', 0);
    critterFrames(plan, 12, (_) => image, (_, _) => false, stir, perch, foot);
    expect(stir.seen, contains(0));
    critterFrames(
      plan,
      13,
      (_) => image,
      (int s, _) => s == 5,
      stir,
      perch,
      foot,
    );
    expect(stir.scared[0], 13);
    expect(
      critterFrames(
        plan,
        13 + scurryTime + 0.1,
        (_) => image,
        (int s, _) => s == 5,
        stir,
        perch,
        foot,
      ),
      isEmpty,
    );
  });

  test('APP-UX-038 the seagull turns its head slowly while it stops (owner, '
      '2026-12-13: "too fast"): each look frame at least 0.5 s', () {
    expect(Critter.seagull.stopMs, greaterThanOrEqualTo(500));
    expect(Critter.crab.stopMs, 170, reason: 'the others as before');
    const spot = (kind: Critter.seagull, square: 3, area: 0);
    // In the middle of a 6 s visit it stands still, looking.
    final frames = <int>{
      for (var t = 2.0; t < 2.5; t += 0.05) critterNow(spot, t, 6 - t).frame,
    };
    expect(frames.length, lessThanOrEqualTo(2));
    expect(frames.every((f) => f >= Critter.seagull.startOf(1)), isTrue);
  });

  test('every walker faces the way it walks, the ladybird and the rat drawn '
      'facing left (owner, 2026-12-13: "the ladybird walks backwards")', () {
    expect(
      <Critter>{
        for (final k in Critter.values)
          if (k.drawnLeft) k,
      },
      <Critter>{Critter.ladybird, Critter.rat},
    );
    for (final k in Critter.values) {
      if (k.way != CritterWay.walker) continue;
      final both = <bool>{};
      for (var square = 0; square < 40; square++) {
        final spot = (kind: k, square: square, area: 0);
        // Walking in: 0.2 and 0.4 s into a visit of 6 s.
        final a = critterNow(spot, 0.2, 5.8);
        final b = critterNow(spot, 0.4, 5.6);
        final goesLeft = b.foot.dx < a.foot.dx;
        // Mirrored, a drawing facing right faces left, and the other way.
        final facesLeft = a.flip != k.drawnLeft;
        expect(facesLeft, goesLeft, reason: '${k.name} on square $square');
        both.add(goesLeft);
      }
      expect(both, hasLength(2), reason: '${k.name} goes both ways');
    }
  });
}
