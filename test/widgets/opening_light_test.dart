// The light of a door or window (a long press on it, a tap on "door" or
// "window" in a statement) covers exactly the opening as the board draws it
// (APP-UX-082; owner, 2026-12-18, build 689: "slightly offset lower than
// the door/window").
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_ground.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/opening_light.dart';
import 'package:ruby/widgets/station_paint.dart';

/// The first [n] cases of each place of [pack].
Iterable<String> _byPlace(List<String> pack, int n) sync* {
  final seen = <String, int>{};
  for (final t in pack) {
    final place = RegExp(
      r'^setting (\S+)',
      multiLine: true,
    ).firstMatch(t)?.group(1);
    if (place == null) continue;
    final k = seen[place] = (seen[place] ?? 0) + 1;
    if (k <= n) yield t;
  }
}

bool _same(Rect a, Rect b) =>
    (a.left - b.left).abs() < 0.01 &&
    (a.top - b.top).abs() < 0.01 &&
    (a.right - b.right).abs() < 0.01 &&
    (a.bottom - b.bottom).abs() < 0.01;

void main() {
  setUp(() => drawnBorders = true);
  tearDown(() => drawnBorders = true);

  testWidgets('APP-UX-082 the light of every door and window covers exactly '
      'the opening as drawn: top walls, bottom walls, walls down the board, '
      'car windows, in every pack', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    const box = Size(360, 360);
    final seen = <String, int>{};
    for (final t in <String>[
      for (final p in casePacks.values) ..._byPlace(p, 3),
      ..._byPlace(catPackCases, 4),
      ..._byPlace(christmasPackCases, 4),
    ]) {
      final c = parseCase(t);
      for (var gi = 0; gi < c.grids.length; gi++) {
        final g = GridGeometry(c.grids[gi], box);
        final walls = BorderPainter(c, gi, g, art, BoardGround(c, gi, g, art))
          ..drawnOpenings = <Opening, Rect>{};
        final station = StationPlan.of(c, gi)
          ?..drawnWindows = <Opening, Rect>{};
        final canvas = Canvas(ui.PictureRecorder());
        final lines = walls.byLine();
        for (final l in lines.keys.toList()..sort()) {
          for (final draw in lines[l]!) {
            draw(canvas);
          }
        }
        station?.paintShells(canvas, g.rectOf, g.cell);
        for (final o in c.openings) {
          final x = c.cells[o.cell];
          if (x.grid != gi) continue;
          final drawn = walls.drawnOpenings![o] ?? station?.drawnWindows![o];
          final where =
              '${c.id} r${x.row + 1}c${x.col + 1} ${o.side.name} '
              '${o.isDoor ? 'door' : 'window'}';
          if (drawn == null) {
            // Not in a wall the borders lay nor on a car (a window on the
            // board's bottom edge, which has no wall since 2026-12-18; one
            // on the outline of the outdoors): its band across the line.
            final spot = openingSpot(
              g.rectOf(x.row, x.col),
              o.side,
              door: o.isDoor,
            );
            expect(openingLight(c, gi, g, o, art: art), spot, reason: where);
            continue;
          }
          final lit = openingLight(c, gi, g, o, art: art);
          expect(
            _same(lit, drawn),
            isTrue,
            reason: '$where: lit $lit, drawn $drawn',
          );
          final e = walls.plan.edges.where((e) => identical(e.opening, o));
          final kind = station?.drawnWindows![o] != null
              ? 'car'
              : e.isEmpty
              ? '?'
              : e.first.part!.name;
          seen[kind] = (seen[kind] ?? 0) + 1;
        }
      }
    }
    // Every kind of wall seen with its openings, the cars too.
    expect(seen['face'] ?? 0, greaterThan(100), reason: '$seen');
    expect(seen['lip'] ?? 0, greaterThan(10), reason: '$seen');
    expect(seen['side'] ?? 0, greaterThan(100), reason: '$seen');
    expect(seen['car'] ?? 0, greaterThan(5), reason: '$seen');
  });
}
