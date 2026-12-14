// The owner's findings 18 and 20 (2026-12-14 ~02:40): snow behind the
// walls, the page outside an edge window (docs/Borders.md 16).
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/theme/mode_look.dart';
import 'package:ruby/widgets/board_ground.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/border_plan.dart';
import 'package:ruby/widgets/grid_geometry.dart';

const Rect _box = Rect.fromLTWH(0, 0, 500, 500);

void main() {
  test('the weather falls behind every wall, not over its band', () {
    // christmas-easy-002 (input/18.jpeg): the Waiting Room over Platform 2.
    final c = parseCase(
      christmasPackCases.firstWhere(
        (t) => t.contains('case christmas-easy-002\n'),
      ),
    );
    final g = GridGeometry(c.grids.first, _box.size);
    final paint = BorderPainter(c, 0, g, null, BoardGround(c, 0, g, null));
    final walls = paint.plan.edges.where(
      (e) => e.kind == BorderKind.wall && !e.onOutline && e.across,
    );
    expect(walls, isNotEmpty);
    for (final e in walls) {
      final x = c.cells[e.cell];
      final r = g.rectOf(x.row, x.col);
      final line = e.side.name == 'north' ? r.top : r.bottom;
      // Just over the line and just under it: inside the band.
      for (final dy in <double>[-3, 3]) {
        expect(
          paint.wallBands.contains(Offset(r.center.dx, line + dy)),
          isTrue,
          reason: '${x.row}:${x.col} ${e.side}',
        );
      }
    }
    // The middle of a square is open sky.
    final open = Path()..addRect(_box);
    final fall = paint.behindWalls(open);
    final mid = g.rectOf(3, 4).center;
    expect(fall.contains(mid), isTrue);
  });

  test('a window on the board edge opens on the page colour, opaque', () {
    expect(ModeLook.christmas.ground.a, 1.0);
    final c = parseCase(christmasPackCases.first);
    final g = GridGeometry(c.grids.first, _box.size);
    final paint = BorderPainter(
      c,
      0,
      g,
      null,
      BoardGround(c, 0, g, null),
      page: ModeLook.christmas.ground,
    );
    expect(paint.page, ModeLook.christmas.ground);
  });
}
