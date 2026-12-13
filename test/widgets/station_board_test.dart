// The board review of 2026-12-12 on the stations (GEN-100,
// docs/ArtStyle.md 9 and 20): a tall thing is drawn whole (since 2026-12-13),
// and the Engine's name keeps off its nose.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/layout.dart';
import 'package:ruby/data/settings.dart' show trainNoseKind;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/art.dart';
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

  testWidgets('a tall thing is drawn whole at its size wherever it stands: '
      'in row 1 over the numbers, over the rails, an object or a car (owner, '
      '2026-12-13 morning: "draw them as they are"; until then shrunk where '
      'it might not rise)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    var checked = 0;
    var topRow = 0;
    for (final c in cases) {
      for (var gi = 0; gi < c.grids.length; gi++) {
        // Squares of 64: one art pixel of PixelLab's grid a pixel.
        final grid = c.grids[gi];
        final g = GridGeometry(
          grid,
          Size(grid.cols * 64.0, grid.rows * 64.0),
          numbers: false,
        );
        final objects = BoardObjects(c, g, art, wallShare: 0.09);
        for (final x in c.cells.where((Cell x) => x.grid == gi)) {
          if (x.kind < 0) continue;
          if (!risingKinds.contains(c.kinds[x.kind].name)) continue;
          final group = objects.groups[x.index]!;
          if (group.length != 1) continue;
          final l = objects.layout(group);
          if (l == null) continue;
          final grid = artGridOf(l.image.width, l.image.height, 1, 1);
          if (grid == null) continue;
          checked++;
          if (x.row == 0) topRow++;
          final p = artPixelOf(g.cell, 1, grid.$1);
          final why = '${c.id} r${x.row + 1}c${x.col + 1}';
          expect(l.box.height, closeTo(l.image.height * p, 1), reason: why);
          expect(l.box.width, closeTo(l.image.width * p, 1), reason: why);
        }
      }
    }
    expect(checked, greaterThan(100));
    expect(topRow, greaterThan(5));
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
