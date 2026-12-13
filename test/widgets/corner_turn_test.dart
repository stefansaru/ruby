// Every L-shaped object of the packs is drawn round the corner its squares
// make (owner, 2026-12-13, on easy-111, input/corner_bench_flipped.png:
// "The L shaped bench looks flipped vertically"): the drawing the board
// lays, after its turns and mirrors, leaves empty the quarter of its two by
// two block that its squares leave empty; and the corner bench where its L
// opens upwards is its L opening downwards turned a quarter, its backs on
// the outside of the L (`turnedFromSouth`).
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart' show GridGeometry;

import 'ell_sheet_shots_test.dart' show ellKinds, ellRoom;

/// The quarter of a drawing [w] by [h] with the least drawn in it, inside
/// the box round what is drawn (a counter drawn low in its frame leaves
/// its top margin empty): 0 the top right, 1 the bottom right, 2 the bottom
/// left, 3 the top left ([Lie.turns]).
int emptiest(ByteData px, int w, int h) {
  bool drawn(int x, int y) => px.getUint8((y * w + x) * 4 + 3) >= 32;
  var (x0, y0, x1, y1) = (w, h, 0, 0);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      if (!drawn(x, y)) continue;
      if (x < x0) x0 = x;
      if (y < y0) y0 = y;
      if (x + 1 > x1) x1 = x + 1;
      if (y + 1 > y1) y1 = y + 1;
    }
  }
  final mx = (x0 + x1) / 2;
  final my = (y0 + y1) / 2;
  final count = <int>[0, 0, 0, 0];
  for (var y = y0; y < y1; y++) {
    for (var x = x0; x < x1; x++) {
      if (!drawn(x, y)) continue;
      final right = x >= mx;
      final low = y >= my;
      count[right ? (low ? 1 : 0) : (low ? 2 : 3)]++;
    }
  }
  var least = 0;
  for (var q = 1; q < 4; q++) {
    if (count[q] < count[least]) least = q;
  }
  return least;
}

void main() {
  testWidgets('APP-UX-013 every L kind of the packs is drawn round the '
      'corner of its squares, every way and drawing; the corner bench '
      'opening upwards its downward drawing turned (owner, 2026-12-13)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final seen = <(String, Lie)>{};
    for (final text in <String>[
      for (final p in casePacks.values) ...p,
      ...catPackCases,
      ...christmasPackCases,
    ]) {
      final c = parseCase(text);
      for (final group in objectsOf(c)) {
        if (group.length != 3) continue;
        final way = lieOf(<(int, int)>[
          for (final i in group) (c.cells[i].row, c.cells[i].col),
        ]);
        if (!way.corner) continue;
        seen.add((c.kinds[c.cells[group.first].kind].name, way));
      }
    }
    expect(seen, isNotEmpty);
    final kinds = <String>{for (final (k, _) in seen) k};
    // ignore: avoid_print
    print('L kinds in the packs: $kinds');
    var checked = 0;
    for (final kind in kinds) {
      for (final way in <Lie>[Lie.ne, Lie.se, Lie.sw, Lie.nw]) {
        for (final pick in <int>[0, 1]) {
          final long = art.long(kind, way, pick);
          if (long == null) continue;
          late ByteData px;
          await tester.runAsync(() async {
            px = (await long.image.toByteData(
              format: ui.ImageByteFormat.rawRgba,
            ))!;
          });
          var q = emptiest(px, long.image.width, long.image.height);
          if (long.flipX) q = const <int>[3, 2, 1, 0][q];
          if (long.flipY) q = const <int>[1, 0, 3, 2][q];
          q = (q + long.turns) % 4;
          expect(
            q,
            way.turns,
            reason: '$kind ${way.name} pick $pick: ${long.name}',
          );
          checked++;
          if (turnedFromSouth[kind]?.contains(way) ?? false) {
            expect(long.name, contains(way == Lie.nw ? '_sw' : '_se'));
            expect(long.turns, way == Lie.nw ? 1 : 3);
          }
        }
      }
    }
    expect(checked, greaterThan(kinds.length * 4));
    expect(kinds, contains('corner bench'));
    // The mapping (owner, 2026-12-14, input/corner_sofa_flipped.png): the
    // corner sofa opening to the top left is its downward drawing turned,
    // backs outside; opening to the top right its own drawing.
    expect(turnedFromSouth['corner sofa'], <Lie>{Lie.nw});
    expect(art.long('corner sofa', Lie.nw, 0)!.name, contains('_sw'));
    expect(art.long('corner sofa', Lie.ne, 0)!.name, contains('_ne'));
  });

  testWidgets('APP-UX-013 every L drawing laid unturned covers its squares: '
      'what shows of it reaches the top of its squares and stands on their '
      'foot (owner, 2026-12-14, input/kitchen_L_offset.png)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    var checked = 0;
    // The L kinds, and the snow bank lying and standing (owner,
    // 2026-12-14, input/snowbank_small.png).
    final rooms = <String>[
      for (final (kind, setting, area, sit) in ellKinds)
        ellRoom(kind, setting, area, sit),
      '''
case test-snowbank
setting frozenlake
area A Shore
kind s block snow bank
grid Lake 3 3
As1 As1 A..
A.. A.. As2
A.. A.. As2
person A Adam m
silent V Viola f
clue A is in A
solution A=1:2:1 V=1:3:2
''',
    ];
    for (final room in rooms) {
      final c = parseCase(room);
      final kind = c.id;
      final g = GridGeometry(c.grids.first, const Size(256, 256));
      final objects = BoardObjects(c, g, art, wallShare: 0.09);
      for (final group in objectsOf(c)) {
        final l = objects.layout(group);
        if (l == null || l.turns != 0 || l.flipY) continue;
        final shows = art.figureBox(l.image);
        if (shows == null) continue;
        var cells = g.rectOf(
          c.cells[group.first].row,
          c.cells[group.first].col,
        );
        for (final i in group) {
          cells = cells.expandToInclude(
            g.rectOf(c.cells[i].row, c.cells[i].col),
          );
        }
        final drawn = Rect.fromCenter(
          center: l.centre,
          width: l.size.width,
          height: l.size.height,
        );
        final top = drawn.top + shows.top * drawn.height;
        final foot = drawn.top + shows.bottom * drawn.height;
        final square = g.cell;
        expect(
          top - cells.top,
          lessThanOrEqualTo(square * (BoardObjects.ellTopMost + 1) / 64),
          reason: '$kind ${l.kind}: the top',
        );
        expect(
          (foot - cells.bottom).abs(),
          lessThan(square * 4 / 64),
          reason: '$kind: the foot',
        );
        checked++;
      }
    }
    expect(checked, greaterThan(10));
  });
}
