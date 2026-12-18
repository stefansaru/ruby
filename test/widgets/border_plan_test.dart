// The borders planner (docs/Borders.md, APP-UX-043): a decision on every
// edge between two areas of every case of the three modes' packs, a room's
// wall on the outline and nothing there for the outdoors (R6 as amended,
// owner 2026-12-13), low edges at most 16 px tall, open doors as gaps,
// every piece a decision names drawn in assets/art/borders/.
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/borders.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/border_paint.dart' show doorKindOf;
import 'package:ruby/widgets/border_plan.dart';

/// The width and height of the PNG [name] of assets/art/borders/, or null.
(int, int)? pieceSize(String name) {
  final f = File('assets/art/borders/$name.png');
  if (!f.existsSync()) return null;
  final b = ByteData.sublistView(f.readAsBytesSync());
  return (b.getUint32(16), b.getUint32(20));
}

/// Every case of the three modes' packs.
final List<CaseDef> everyCase = <String>[
  for (final p in casePacks.values) ...p,
  ...catPackCases,
  ...christmasPackCases,
].map(parseCase).toList();

void main() {
  test('APP-UX-043 every edge of every case of the packs has one decision; '
      'a room walled on the outline, the outdoors open; the pieces exist; '
      'low edges at most 16 px', () {
    final places = <String>{};
    final missing = <String>{};
    var roomEdges = 0;
    var outdoorEdges = 0;
    for (final c in everyCase) {
      places.add(c.setting);
      for (var gi = 0; gi < c.grids.length; gi++) {
        final plan = BorderPlan.make(c, gi);
        final seen = <(int, Side)>{};
        for (final e in plan.edges) {
          expect(seen.add((e.cell, e.side)), isTrue, reason: '${c.id} twice');
          if (e.other < 0) {
            // On the outline a room has its outer wall, inside it; the
            // outdoors nothing (R6 as amended, owner 2026-12-13).
            final k = plan.classes[c.cells[e.cell].area];
            expect(e.onOutline, isTrue);
            if (k.isRoom && k != AreaClass.car) {
              expect(e.kind, BorderKind.wall, reason: c.id);
              expect(e.owner, e.cell, reason: c.id);
              expect(e.inside, isTrue, reason: c.id);
              expect(e.material, wallMaterial(k), reason: c.id);
              expect(e.part, switch (e.side) {
                Side.north => WallPart.face,
                Side.south => WallPart.lip,
                Side.east || Side.west => WallPart.side,
              }, reason: c.id);
              roomEdges++;
            } else {
              expect(e.kind, BorderKind.outer, reason: c.id);
              outdoorEdges++;
            }
            continue;
          }
          final a = c.cells[e.cell].area;
          final b = c.cells[e.other].area;
          expect(a, isNot(b), reason: '${c.id}: an edge inside one area');
          expect(e.kind, isNot(BorderKind.outer), reason: c.id);
          switch (e.kind) {
            case BorderKind.wall:
              expect(e.part, isNotNull);
              final pieces = switch (e.part!) {
                WallPart.face => <String>['face'],
                WallPart.lip => <String>['lip'],
                WallPart.side => <String>['cap'],
              };
              for (final m in <String?>[e.material, e.material2]) {
                if (m == null) continue;
                for (final piece in pieces) {
                  if (pieceSize('${m}_$piece') == null) {
                    missing.add('${m}_$piece');
                  }
                }
                // The place's closed door (owner, 2026-12-13, doors B).
                final door = 'door_${doorKindOf(m)}';
                if (pieceSize(door) != (56, 24)) missing.add(door);
              }
              expect(e.material, isNotNull, reason: c.id);
            case BorderKind.low:
              final row = pieceSize('${e.strip}_row');
              final col = pieceSize('${e.strip}_col');
              expect(row, isNotNull, reason: e.strip);
              expect(col, isNotNull, reason: e.strip);
              expect(row!.$2, lessThanOrEqualTo(lowEdgeMost), reason: e.strip);
              expect(col!.$1, lessThanOrEqualTo(lowEdgeMost), reason: e.strip);
              expect(<int>[e.cell, e.other], contains(e.owner));
            case BorderKind.blend:
              expect(e.blend, isNotNull);
              expect(<int>[e.cell, e.other], contains(e.owner));
            case BorderKind.shade || BorderKind.car:
              break;
            case BorderKind.outer:
              fail('outer between two squares');
          }
        }
        // Every edge between two areas is in the plan.
        for (final x in c.cells.where((Cell x) => x.grid == gi)) {
          for (final side in Side.values) {
            final n = c.neighbor(x.index, side);
            if (n >= 0 && c.cells[n].area == x.area) continue;
            final key = n < 0 || side == Side.east || side == Side.south
                ? (x.index, side)
                : (n, Side.values[(side.index + 2) % 4]);
            expect(seen, contains(key), reason: '${c.id} ${x.index} $side');
          }
        }
      }
    }
    expect(missing, isEmpty);
    expect(places.length, greaterThan(30));
    expect(roomEdges, greaterThan(1000));
    expect(outdoorEdges, greaterThan(1000));
  });

  test('APP-UX-043 every station of the packs walls each pair of its rooms '
      '(owner, 2026-12-13 evening: the Station Cafe and the Waiting Room)', () {
    final pairs = <String>{};
    for (final c in everyCase) {
      if (!c.setting.contains('train') && c.setting != 'wintercity') continue;
      for (var gi = 0; gi < c.grids.length; gi++) {
        final plan = BorderPlan.make(c, gi);
        for (final e in plan.edges) {
          if (e.onOutline) continue;
          final ka = plan.classes[c.cells[e.cell].area];
          final kb = plan.classes[c.cells[e.other].area];
          if (!ka.isRoom || !kb.isRoom) continue;
          if (ka == AreaClass.car || kb == AreaClass.car) continue;
          expect(e.kind, BorderKind.wall, reason: c.id);
          expect(e.material, isNotNull, reason: c.id);
          pairs.add(
            '${c.areas[c.cells[e.cell].area].name}|'
            '${c.areas[c.cells[e.other].area].name}',
          );
        }
      }
    }
    expect(pairs, contains('Station Cafe|Waiting Room'));
    expect(pairs, contains('Waiting Room|Station Cafe'));
  });

  test('APP-UX-043 an open door is a gap in its wall, a closed one is not; '
      'a door or window keeps its place in the plan', () {
    var gaps = 0;
    var closed = 0;
    for (final c in everyCase.take(600)) {
      for (var gi = 0; gi < c.grids.length; gi++) {
        for (final e in BorderPlan.make(c, gi).edges) {
          final o = e.opening;
          if (o == null) continue;
          expect(c.openingAt(e.cell, e.side), same(o));
          if (o.isDoor && !o.closed) {
            expect(e.isGap, isTrue);
            gaps++;
          } else {
            expect(e.isGap, isFalse);
            if (o.closed) closed++;
          }
        }
      }
    }
    expect(gaps, greaterThan(0));
    expect(closed, greaterThan(0));
  });

  test('APP-UX-043 a room owns its walls; between rooms the face hangs into '
      'the lower one; two buildings split the cap', () {
    // A room above the street: its bottom lip, inside it.
    final lip = BorderPlan.decide(
      0,
      Side.south,
      1,
      AreaClass.brick,
      AreaClass.street,
      'wood',
      'cobble',
    );
    expect(lip.kind, BorderKind.wall);
    expect(lip.part, WallPart.lip);
    expect(lip.owner, 0);
    expect(lip.inside, isTrue);
    expect(lip.material, 'brick');
    // The street above a room: the room's top wall, a face in it.
    final face = BorderPlan.decide(
      0,
      Side.south,
      1,
      AreaClass.street,
      AreaClass.log,
      'cobble',
      'wood',
    );
    expect(face.part, WallPart.face);
    expect(face.owner, 1);
    expect(face.material, 'log');
    // Two rooms of one house: the cap on the line, the face below.
    final inner = BorderPlan.decide(
      0,
      Side.south,
      1,
      AreaClass.house,
      AreaClass.house,
      'tile',
      'wood',
      sameBuilding: true,
    );
    expect(inner.part, WallPart.face);
    expect(inner.owner, 1);
    expect(inner.inside, isFalse);
    expect(inner.material2, isNull);
    // Two buildings side by side: a party wall, each half its own.
    final party = BorderPlan.decide(
      0,
      Side.east,
      1,
      AreaClass.brick,
      AreaClass.house,
      'wood',
      'wood',
    );
    expect(party.part, WallPart.side);
    expect(party.owner, -1);
    expect((party.material, party.material2), ('brick', 'house'));
    // A room beside a car keeps its own wall (owner, 2026-12-13, 14.jpeg:
    // the separators of the Cloakroom and the Parcels Office).
    final beside = BorderPlan.decide(
      0,
      Side.south,
      1,
      AreaClass.car,
      AreaClass.stone,
      'carpet',
      'wood',
    );
    expect(beside.kind, BorderKind.wall);
    expect(
      (beside.part, beside.owner, beside.inside),
      (WallPart.face, 1, true),
    );
    expect(beside.material, 'stone');
    // A car against the outdoors, or another car, is the station's.
    expect(
      BorderPlan.decide(
        0,
        Side.east,
        1,
        AreaClass.car,
        AreaClass.platform,
        'wood',
        'concrete',
      ).kind,
      BorderKind.car,
    );
  });

  test('APP-UX-043 outdoors: the water takes the shore, the lower ground the '
      'fringe, a forest its bush line, one ground a shade', () {
    EdgeBorder of(AreaClass a, AreaClass b, String fa, String fb) =>
        BorderPlan.decide(0, Side.south, 1, a, b, fa, fb);
    final shore = of(AreaClass.grass, AreaClass.water, 'grass', 'water');
    expect(
      (shore.kind, shore.blend, shore.owner),
      (BorderKind.blend, BlendStyle.shore, 1),
    );
    final fringe = of(AreaClass.sand, AreaClass.grass, 'sand', 'grass');
    expect(
      (fringe.blend, fringe.owner, fringe.giver),
      (BlendStyle.fringe, 0, 1),
    );
    final bank = of(AreaClass.ice, AreaClass.snow, 'ice', 'snow');
    expect((bank.blend, bank.owner), (BlendStyle.bank, 0));
    final hedge = of(AreaClass.grass, AreaClass.forest, 'grass', 'forest');
    expect(
      (hedge.kind, hedge.strip, hedge.owner),
      (BorderKind.low, 'bush_line', 1),
    );
    final fence = of(AreaClass.street, AreaClass.grass, 'cobble', 'grass');
    expect((fence.strip, fence.owner), ('picket_fence', 1));
    final deck = of(AreaClass.deck, AreaClass.water, 'deck', 'water');
    // No piles anywhere (owner, 2026-12-19): the plain plank, water too.
    expect((deck.strip, deck.owner), ('deck_land_edge', 0));
    final jetty = of(AreaClass.deck, AreaClass.ice, 'deck', 'ice');
    expect((jetty.strip, jetty.owner), ('deck_land_edge', 0));
    expect(
      of(AreaClass.sand, AreaClass.sand, 'sand', 'sand').kind,
      BorderKind.shade,
    );
    // Two areas on one grass ground: the bush line parts them (owner,
    // 2026-12-13 23:35, input/grass_bushline.png).
    for (final floor in grassFloors) {
      final bush = of(AreaClass.grass, AreaClass.grass, floor, floor);
      expect(
        (bush.kind, bush.strip, bush.owner),
        (BorderKind.low, 'bush_line', 0),
      );
    }
  });

  test('APP-UX-043 the Campsite and the Field (easy-021 to easy-093) are '
      'parted by the bush line, the second a shade apart', () {
    var seen = 0;
    for (final text in <String>[for (final p in casePacks.values) ...p]) {
      final c = parseCase(text);
      if (c.setting != 'camp') continue;
      final plan = BorderPlan.of(c, 0);
      for (final e in plan.edges) {
        if (e.other < 0) continue;
        final a = c.areas[c.cells[e.cell].area].name;
        final b = c.areas[c.cells[e.other].area].name;
        if (<String>{a, b}.containsAll(<String>{'Tents', 'Field'})) {
          seen++;
          expect(
            (e.kind, e.strip),
            (BorderKind.low, 'bush_line'),
            reason: c.id,
          );
          expect(
            plan.shaded.contains(c.cells[e.cell].area) !=
                plan.shaded.contains(c.cells[e.other].area),
            isTrue,
            reason: c.id,
          );
        }
      }
    }
    expect(seen, greaterThan(0));
  });

  test('APP-UX-043 neighbours on one ground are shaded apart, two colours', () {
    expect(BorderPlan.shadeApart(<(int, int)>{(0, 1), (1, 2)}), <int>{1});
    expect(BorderPlan.shadeApart(<(int, int)>{(2, 5)}), <int>{5});
    expect(BorderPlan.shadeApart(<(int, int)>{}), isEmpty);
  });

  test('APP-UX-043 the area classes of docs/Borders.md 2', () {
    expect(areaClassOf('city', 'Bank'), AreaClass.brick);
    expect(areaClassOf('home', 'Kitchen'), AreaClass.house);
    expect(areaClassOf('cabin', 'Parlour'), AreaClass.log);
    expect(areaClassOf('beach', 'Cafe'), AreaClass.plank);
    expect(areaClassOf('train', 'Ticket Hall'), AreaClass.stone);
    expect(areaClassOf('train', 'Sleeper'), AreaClass.car);
    expect(areaClassOf('ship', 'Galley'), AreaClass.ship);
    expect(areaClassOf('forest', 'Cave'), AreaClass.cave);
    expect(areaClassOf('flowers', 'Greenhouse'), AreaClass.glass);
    expect(areaClassOf('beach', 'Pier'), AreaClass.deck);
    expect(areaClassOf('farm', 'Yard'), AreaClass.yard);
    expect(areaClassOf('city', 'Square'), AreaClass.square);
    expect(areaClassOf('beach', 'Sea'), AreaClass.water);
    expect(areaClassOf('train', 'Platform 1'), AreaClass.platform);
    expect(areaClassOf('city', 'Street'), AreaClass.street);
    expect(areaClassOf('rooftops', 'Roofs'), AreaClass.roof);
    expect(areaClassOf('stable', 'Pine Wood'), AreaClass.snowForest);
    expect(buildingOf('city', 'Bank', AreaClass.brick), 'city:Bank');
    expect(buildingOf('home', 'Kitchen', AreaClass.house), 'home:house');
    expect(AreaClass.brick.isRoom, isTrue);
    expect(AreaClass.deck.isHalfOpen, isTrue);
    expect(wallMaterial(AreaClass.grass), isNull);
  });

  test('APP-UX-043 the Summit is roped off from the other snow areas with a '
      'rope on small orange posts, on its own side (owner, 2026-12-14)', () {
    var seen = 0;
    for (final c in everyCase) {
      if (!c.areas.any((AreaDef a) => a.name == summitArea)) continue;
      final plan = BorderPlan.of(c, 0);
      for (final e in plan.edges) {
        if (e.other < 0) continue;
        final a = c.areas[c.cells[e.cell].area].name;
        final b = c.areas[c.cells[e.other].area].name;
        if ((a == summitArea) == (b == summitArea)) continue;
        final other = a == summitArea ? b : a;
        if (plan
            .classes[c.areas.indexWhere((AreaDef x) => x.name == other)]
            .isRoom) {
          continue;
        }
        seen++;
        expect((e.kind, e.strip), (BorderKind.low, 'marker_poles'));
        expect(c.areas[c.cells[e.owner].area].name, summitArea);
      }
    }
    expect(seen, greaterThan(0));
    expect(pieceSize('marker_poles_row')!.$2, lessThanOrEqualTo(16));
  });
}
