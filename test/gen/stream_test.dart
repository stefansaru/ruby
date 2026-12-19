// The stream of the open-air places (GEN-094, 2026-12-11): one square wide,
// a whole row or column, crossed by two plank bridges with land on two
// opposite sides; the rooms indoors on one side of it.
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

/// Every case of every pack, the books' among them (GEN-085, 2026-12-11).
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

/// The stream's area of [c], or -1.
int streamOf(CaseDef c) => c.areas.indexWhere(
  (AreaDef a) => a.name == 'Stream' || a.name == 'Frozen Stream',
);

/// What [c] of the stream grid needs to hold: one line from edge to edge,
/// two bridges on it with land across, none beside another; null when it
/// does, else why not.
String? streamFault(CaseDef c) {
  final w = streamOf(c);
  if (w < 0) return null;
  final mine = c.cells.where((Cell x) => x.area == w).toList();
  final grid = c.grids[mine.first.grid];
  final rows = mine.map((Cell x) => x.row).toSet();
  final cols = mine.map((Cell x) => x.col).toSet();
  final asRow = rows.length == 1;
  if (!asRow && cols.length != 1) return 'not one line';
  if (mine.length != (asRow ? grid.cols : grid.rows)) return 'not edge to edge';
  final line = asRow ? rows.single : cols.single;
  if (line == 0 || line == (asRow ? grid.rows : grid.cols) - 1) {
    return 'on the outline';
  }
  final bridges = mine
      .where(
        (Cell x) =>
            x.kind >= 0 && plankBridgeKinds.contains(c.kinds[x.kind].name),
      )
      .toList();
  if (bridges.length != kindsPerRoom) return '${bridges.length} bridges';
  // Nothing else on the water but a waterfall, one at most (GEN-109,
  // owner, 2026-12-19: "Anywhere on the stream").
  final others = mine.where((Cell x) => x.kind >= 0 && !bridges.contains(x));
  if (others.any((Cell x) => c.kinds[x.kind].name != 'waterfall') ||
      others.length > 1) {
    return 'something else on the water';
  }
  final setting = findSetting(c.setting)!;
  bool land(int r, int k) {
    if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
    final at = grid.cellAt[r][k];
    if (at < 0) return false;
    final spec = setting.areas.firstWhere(
      (AreaSpec s) => s.name == c.areas[c.cells[at].area].name,
    );
    return !spec.indoor && !waterRooms.contains(spec.name);
  }

  for (final b in bridges) {
    if (!plankSpans(b.row, b.col, land)) return 'a bridge with no banks';
  }
  if ((bridges[0].row - bridges[1].row).abs() +
          (bridges[0].col - bridges[1].col).abs() ==
      1) {
    return 'two bridges side by side';
  }
  return null;
}

void main() {
  test('GEN-094 every pack case with a stream: one line from edge to edge, '
      'off the outline, two plank bridges across with land on both banks, '
      'nothing else on the water but a waterfall (GEN-109), every room '
      'indoors on one side', () {
    var streams = 0;
    final places = <String>{};
    for (final c in generated()) {
      final w = streamOf(c);
      if (w < 0) {
        // A plank bridge stands only in a stream.
        expect(
          c.kinds.any((k) => plankBridgeKinds.contains(k.name)) &&
              c.cells.any(
                (x) =>
                    x.kind >= 0 &&
                    plankBridgeKinds.contains(c.kinds[x.kind].name),
              ),
          isFalse,
          reason: c.id,
        );
        continue;
      }
      streams++;
      places.add(c.setting);
      expect(streamFault(c), isNull, reason: c.id);
      expect(looseBridge(c), isNull, reason: c.id);
      // The rooms indoors of the stream's grid all lie on one side.
      final cells = c.cells.where((x) => x.area == w).toList();
      final g = cells.first.grid;
      final asRow = cells.map((x) => x.row).toSet().length == 1;
      final line = asRow ? cells.first.row : cells.first.col;
      final setting = findSetting(c.setting)!;
      final sides = <bool>{
        for (final x in c.cells)
          if (x.grid == g &&
              setting.areas
                  .firstWhere((s) => s.name == c.areas[x.area].name)
                  .indoor)
            (asRow ? x.row : x.col) < line,
      };
      expect(sides.length, lessThan(2), reason: '${c.id}: rooms on both sides');
    }
    expect(streams, greaterThan(100));
    expect(
      places,
      containsAll(<String>['park', 'forest', 'farm', 'farm_cat', 'winterpark']),
    );
  });

  test('GEN-094 the Park lays its stream on every grid of six or more, and '
      'none on a smaller one', () {
    for (final size in <int>[5, 6, 9]) {
      for (var seed = 0; seed < 40; seed++) {
        final scene = drawScene(
          GenConfig(
            id: 'test-001',
            tier: Tier.hard,
            setting: 'park',
            grids: <(int, int)>[(size, size)],
            seed: seed,
          ),
          Random(seed),
        );
        if (scene == null) continue;
        expect(
          streamOf(scene) >= 0,
          size >= streamGridMin,
          reason: 'park $size seed $seed',
        );
        expect(streamFault(scene), isNull, reason: 'park $size seed $seed');
      }
    }
  });

  test('GEN-094 a plank bridge stands where land lies on two opposite sides '
      'of it, and nowhere else', () {
    bool landAt(Set<(int, int)> land, int r, int k) => land.contains((r, k));
    expect(plankSpans(1, 1, (r, k) => landAt({(0, 1), (2, 1)}, r, k)), isTrue);
    expect(plankSpans(1, 1, (r, k) => landAt({(1, 0), (1, 2)}, r, k)), isTrue);
    expect(plankSpans(1, 1, (r, k) => landAt({(0, 1), (1, 2)}, r, k)), isFalse);
    expect(plankSpans(1, 1, (r, k) => landAt({(0, 1)}, r, k)), isFalse);
  });
}
