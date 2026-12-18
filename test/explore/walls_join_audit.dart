// An audit of the joins of walls across and walls down the board (owner,
// 2026-12-18): every pack's boards, the walls alone on a clear canvas, and
// at every end of a wall down the board where a wall across meets it, the
// pixels of the corner (the side wall's width, the wall across's height)
// that no wall covers. Not a gate (no _test suffix). Run alone:
//   flutter test test/explore/walls_join_audit.dart
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_ground.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/border_plan.dart';
import 'package:ruby/widgets/grid_geometry.dart';

const Size _box = Size(480, 480);
const double _scale = 4;

void main() {
  testWidgets('walls join audit', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final kinds = <String, int>{};
    final examples = <String, List<String>>{};
    final texts = <String>[
      for (final p in casePacks.values) ...p.take(60),
      ...catPackCases.take(150),
      ...christmasPackCases.take(150),
    ];
    for (final t in texts) {
      final c = parseCase(t);
      final g = GridGeometry(c.grids.first, _box);
      final paint = BorderPainter(c, 0, g, art, BoardGround(c, 0, g, art));
      final w = (g.size.width + 2 * g.cell) * _scale;
      final h = (g.size.height + 2 * g.cell) * _scale;
      final rec = ui.PictureRecorder();
      final canvas = Canvas(rec)
        ..scale(_scale)
        ..translate(g.cell, g.cell);
      final lines = paint.byLine();
      for (final l in lines.keys.toList()..sort()) {
        for (final d in lines[l]!) {
          d(canvas);
        }
      }
      final data = (await tester.runAsync(() async {
        final img = await rec.endRecording().toImage(w.ceil(), h.ceil());
        return (await img.toByteData())!;
      }))!;
      int alpha(double x, double y) {
        final px = ((x + g.cell) * _scale).floor();
        final py = ((y + g.cell) * _scale).floor();
        final ww = w.ceil();
        if (px < 0 || py < 0 || px >= ww || py >= h.ceil()) return 255;
        return data.getUint8((py * ww + px) * 4 + 3);
      }

      final across = <(int, int), List<EdgeBorder>>{};
      for (final e in paint.plan.edges) {
        if (e.kind != BorderKind.wall || !e.across) continue;
        final x = c.cells[e.cell];
        final line = e.side == Side.south ? x.row + 1 : x.row;
        for (final col in <int>[x.col, x.col + 1]) {
          (across[(line, col)] ??= <EdgeBorder>[]).add(e);
        }
      }
      for (final e in paint.plan.edges) {
        if (e.kind != BorderKind.wall || e.part != WallPart.side) continue;
        final sr = paint.sideRect(e);
        if (sr == null) continue;
        final x = c.cells[e.cell];
        final col = e.side == Side.west ? x.col : x.col + 1;
        for (final (line, end) in <(int, String)>[
          (x.row, 'top'),
          (x.row + 1, 'bottom'),
        ]) {
          for (final a in across[(line, col)] ?? const <EdgeBorder>[]) {
            final span = paint.acrossSpan(a);
            if (span == null) continue;
            var holes = 0;
            var hx0 = 1e9, hy0 = 1e9, hx1 = -1e9, hy1 = -1e9;
            for (var yy = span.$1 + 0.3; yy < span.$2 - 0.3; yy += 0.25) {
              for (var xx = sr.left + 0.3; xx < sr.right - 0.3; xx += 0.25) {
                if (alpha(xx, yy) < 250) {
                  holes++;
                  if (xx < hx0) hx0 = xx;
                  if (yy < hy0) hy0 = yy;
                  if (xx > hx1) hx1 = xx;
                  if (yy > hy1) hy1 = yy;
                }
              }
            }
            final ax = c.cells[a.cell];
            final aCol = ax.col;
            final where = aCol == col ? 'right' : 'left';
            final kind =
                '$end ${a.part!.name}${a.onOutline ? '/edge' : ''}'
                '${a.inside ? '/out' : '/in'} $where '
                '${e.onOutline ? 'edgeSide' : 'side'} '
                '${holes > 0 ? 'HOLE' : 'ok'}';
            kinds[kind] = (kinds[kind] ?? 0) + 1;
            final ex = examples[kind] ??= <String>[];
            if (ex.length < 3) {
              final pp = g.cell / borderArt;
              String f(double v) => (v / pp).toStringAsFixed(1);
              ex.add(
                '${c.id} r${x.row + 1}c${x.col + 1} ${e.side.name}'
                '${holes > 0 ? ' side ${f(sr.left)}..${f(sr.right)} x ${f(sr.top)}..${f(sr.bottom)} span ${f(span.$1)}..${f(span.$2)} holes ${f(hx0)}..${f(hx1)} x ${f(hy0)}..${f(hy1)}' : ''}',
              );
            }
          }
        }
      }
    }
    for (final k in kinds.keys.toList()..sort()) {
      // ignore: avoid_print
      print('${kinds[k]}\t$k\t${examples[k]}');
    }
  });
}
