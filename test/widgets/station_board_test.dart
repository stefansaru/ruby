// The board review of 2026-12-12 on the stations (GEN-100,
// docs/ArtStyle.md 9 and 20): a tall thing rises only where it may, and the
// Engine's name keeps off its nose.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/layout.dart';
import 'package:ruby/data/settings.dart' show trainNoseKind;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/station_paint.dart';

import '../support/fonts.dart';

List<CaseDef> stationCases() => <CaseDef>[
  for (final pack in <Iterable<String>>[
    ...casePacks.values,
    christmasPackCases,
  ])
    for (final text in pack)
      if (findSetting(parseCase(text).setting)?.layout is StationLayout)
        parseCase(text),
];

void main() {
  final cases = stationCases();

  test('a tall thing rises into the square above only where it may: not '
      'past the top edge, over the rails, over an object, or into a car', () {
    var checked = 0;
    var rising = 0;
    for (final c in cases) {
      for (var gi = 0; gi < c.grids.length; gi++) {
        final grid = c.grids[gi];
        final g = GridGeometry(grid, const Size(600, 600), numbers: false);
        final objects = BoardObjects(c, g, null, wallShare: 0.09);
        final cars = StationPlan.of(c, gi)?.carCells ?? const <int>{};
        for (final x in c.cells.where((Cell x) => x.grid == gi)) {
          if (x.kind < 0) continue;
          if (!risingKinds.contains(c.kinds[x.kind].name)) continue;
          checked++;
          final may = objects.mayRise(x.index);
          if (may) rising++;
          final why = '${c.id} r${x.row + 1}c${x.col + 1}';
          if (x.row == 0) {
            expect(may, isFalse, reason: '$why: into the numbers');
            continue;
          }
          final above = grid.cellAt[x.row - 1][x.col];
          if (above < 0) {
            expect(may, isFalse, reason: '$why: over the rails');
            continue;
          }
          final y = c.cells[above];
          final intoCar =
              (cars.contains(above) || cars.contains(x.index)) &&
              y.area != x.area;
          // Nor over the wall into another area (the audit's A-09).
          expect(may, y.kind < 0 && !intoCar && y.area == x.area, reason: why);
        }
      }
    }
    expect(checked, greaterThan(100));
    expect(rising, greaterThan(20));
  });

  // In English, where "Engine" holds on the cab's two squares; a name that
  // would be cut there takes the nose's squares too (docs/ArtStyle.md 20).
  testWidgets("the Engine's name keeps off the nose's square", (tester) async {
    await loadGameFonts(tester);
    var engines = 0;
    for (final c in cases) {
      for (var gi = 0; gi < c.grids.length; gi++) {
        final g = GridGeometry(
          c.grids[gi],
          const Size(600, 600),
          numbers: false,
        );
        final noses = c.cells.where(
          (Cell x) =>
              x.grid == gi &&
              x.kind >= 0 &&
              c.kinds[x.kind].name == trainNoseKind,
        );
        if (noses.isEmpty) continue;
        // Two squares across the engine's front line since 2026-12-12.
        expect(noses, hasLength(2), reason: c.id);
        for (final tab in areaTabs(c, g, tinyFace)) {
          if (tab.area != noses.first.area) continue;
          engines++;
          for (final nose in noses) {
            final square = g.rectOf(nose.row, nose.col).deflate(1);
            expect(tab.box.overlaps(square), isFalse, reason: c.id);
          }
        }
      }
    }
    expect(engines, greaterThan(50));
  });
}
