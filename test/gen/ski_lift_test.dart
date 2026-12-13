// The ski resort of concept C (GEN-103; owner, 2026-12-13): the pylons in a
// line from the Car Park to the Summit, a ski chair between each two, the
// Piste along the lift from the Summit down; the pylons and chairs nowhere
// else.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// Scenes of the ski resort drawn for grids of [shape], one per seed that
/// draws one.
List<CaseDef> scenes(List<(int, int)> shape, {int seeds = 40}) {
  final out = <CaseDef>[];
  for (var seed = 1; seed <= seeds; seed++) {
    final cfg = GenConfig(
      id: 'ski-test-$seed',
      tier: Tier.normal,
      setting: 'ski',
      grids: shape,
      seed: seed,
      lost: lostThings.first,
    );
    final rnd = Random(seed);
    for (var draw = 0; draw < 200; draw++) {
      final s = drawScene(cfg, rnd);
      if (s != null) {
        out.add(s);
        break;
      }
    }
  }
  return out;
}

/// The squares of [c] that hold a lift's kind ([Resort.liftKinds]).
List<Cell> liftCells(CaseDef c) {
  final plan = findSetting(c.setting)!.layout as Resort;
  return <Cell>[
    for (final x in c.cells)
      if (x.kind >= 0 && plan.liftKinds.contains(c.kinds[x.kind].name)) x,
  ];
}

void main() {
  final plan = findSetting('ski')!.layout;

  test('GEN-103 the ski resort is laid out as a resort', () {
    expect(plan, isA<Resort>());
    final ski = findSetting('ski')!;
    final names = ski.areas.map((AreaSpec a) => a.name).toSet();
    expect(names, containsAll(<String>['Summit', 'Car Park', 'Piste']));
    expect(names, isNot(contains('Ski Lift')));
    expect(names, isNot(contains('Slope')));
    expect(ski.kinds.map((KindSpec k) => k.name), isNot(contains('ski lift')));
    final pylon = ski.kinds.firstWhere((KindSpec k) => k.name == 'pylon');
    final chair = ski.kinds.firstWhere((KindSpec k) => k.name == 'ski chair');
    expect(pylon.sit, isFalse, reason: 'nobody can be on a pylon');
    expect(chair.sit, isTrue, reason: 'people can be on a ski chair');
    expect(floorOf('Piste', 'ski'), 'piste');
    expect(floorOf('Car Park', 'ski'), 'snowy_asphalt');
  });

  for (final shape in <List<(int, int)>>[
    <(int, int)>[(4, 4)],
    <(int, int)>[(6, 6)],
    <(int, int)>[(7, 7)],
    <(int, int)>[(6, 8)],
    <(int, int)>[(12, 12)],
    <(int, int)>[(4, 4), (4, 4)],
  ]) {
    test('GEN-103 the generator places the pylons in line on $shape', () {
      final drawn = scenes(shape);
      expect(drawn, isNotEmpty);
      for (final c in drawn) {
        expect(brokenLift(c), isNull, reason: c.id);
        final lift = liftCells(c);
        final pylons = lift.where((Cell x) => c.kinds[x.kind].name == 'pylon');
        expect(pylons.length, greaterThanOrEqualTo(2), reason: c.id);
        // All on the Summit's grid, one column or one row.
        expect(lift.map((Cell x) => x.grid).toSet(), hasLength(1));
        final inCol = lift.map((Cell x) => x.col).toSet().length == 1;
        final inRow = lift.map((Cell x) => x.row).toSet().length == 1;
        expect(inCol || inRow, isTrue, reason: c.id);
        // The Piste, where drawn, runs along the lift from the Summit.
        final piste = c.areas.indexWhere((AreaDef a) => a.name == 'Piste');
        if (piste >= 0 && c.cells.any((Cell x) => x.area == piste)) {
          final summit = c.areas.indexWhere((AreaDef a) => a.name == 'Summit');
          final top = lift.firstWhere((Cell x) => x.area == summit);
          final below = lift.where(
            (Cell x) => (x.row - top.row).abs() + (x.col - top.col).abs() == 1,
          );
          expect(below.single.area, piste, reason: c.id);
        }
      }
    });
  }

  test('GEN-103 ski chairs stand only on the lift line, between pylons', () {
    for (final c in scenes(<(int, int)>[(8, 8)])) {
      final lift = liftCells(c);
      for (final x in lift.where(
        (Cell x) => c.kinds[x.kind].name == 'ski chair',
      )) {
        final sides = <Cell>[
          for (final y in lift)
            if ((y.row - x.row).abs() + (y.col - x.col).abs() == 1) y,
        ];
        expect(sides, hasLength(2), reason: '${c.id} ${c.cellLabel(x.index)}');
        expect(
          sides.every((Cell y) => c.kinds[y.kind].name == 'pylon'),
          isTrue,
          reason: '${c.id} ${c.cellLabel(x.index)}',
        );
      }
    }
  });

  test('GEN-103 brokenLift finds a chair off the line', () {
    final c = scenes(<(int, int)>[(6, 6)], seeds: 3).first;
    expect(brokenLift(c), isNull);
    final chair = c.kinds.indexWhere((ObjectKind k) => k.name == 'ski chair');
    final lift = liftCells(c).map((Cell x) => x.index).toSet();
    final off = c.cells.firstWhere(
      (Cell x) => x.kind < 0 && !lift.contains(x.index),
    );
    final moved = CaseDef(
      id: c.id,
      setting: c.setting,
      grids: c.grids,
      areas: c.areas,
      kinds: c.kinds,
      cells: <Cell>[
        for (final x in c.cells)
          x.index == off.index
              ? Cell(
                  index: x.index,
                  grid: x.grid,
                  row: x.row,
                  col: x.col,
                  area: x.area,
                  kind: chair,
                  instance: x.instance,
                )
              : x,
      ],
      openings: c.openings,
      people: c.people,
      clues: c.clues,
      lost: c.lost,
    );
    expect(brokenLift(moved), isNotNull);
  });

  test('GEN-103 every ski case of the packs keeps its lift', () {
    var seen = 0;
    for (final text in christmasPackCases) {
      final c = parseCase(text);
      if (c.setting != 'ski') continue;
      seen++;
      expect(brokenLift(c), isNull, reason: c.id);
    }
    expect(seen, greaterThan(0));
  });
}
