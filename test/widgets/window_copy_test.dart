// The object seen through a window is drawn as the board draws it (owner,
// 2026-12-16, "fix before bravo"): ridden or not (a seesaw tilts under its
// rider) and moved as the board moves it (a train car's bob, a float's
// lift), so the pane never differs from the board by a pixel or a tilt.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart' show seesawKind;
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart' show boardWallShare;
import 'package:ruby/widgets/case_grid_openings.dart';
import 'package:ruby/widgets/grid_geometry.dart';

const Size _box = Size(420, 420);

Future<Uint8List> _pixels(void Function(Canvas canvas) paint) async {
  final recorder = ui.PictureRecorder();
  paint(Canvas(recorder));
  final image = await recorder.endRecording().toImage(
    _box.width.toInt(),
    _box.height.toInt(),
  );
  final data = await image.toByteData();
  return data!.buffer.asUint8List();
}

void main() {
  testWidgets('APP-UX-065 APP-UX-075 APP-UX-043 the window copy draws the object behind as the '
      'board does: ridden, with its bob and lift', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    // A case with a seesaw: its drawing differs ridden and not.
    final text = <String>[for (final p in casePacks.values) ...p]
        .firstWhere((String t) => t.contains(seesawKind));
    final c = parseCase(text);
    final g = GridGeometry(c.grids.first, _box);
    final things = BoardObjects(c, g, art, wallShare: boardWallShare);
    final square = c.cells
        .firstWhere(
          (Cell x) => x.kind >= 0 && c.kinds[x.kind].name == seesawKind,
        )
        .index;
    final group = things.groups[square]!;
    const by = Offset(3, -5);
    const t = 1.3;

    await tester.runAsync(() async {
      // The board's own drawing: ridden, moved by [by].
      final board = await _pixels((Canvas canvas) {
        final layout = things.layout(group, t: t, ridden: true)!;
        canvas
          ..save()
          ..translate(by.dx, by.dy);
        things.paintLayout(canvas, layout);
        canvas.restore();
      });
      final pane = await _pixels(
        (Canvas canvas) => paintOnSquare(
          canvas,
          square,
          things,
          const [],
          t,
          (int i) => g.rectOf(c.cells[i].row, c.cells[i].col),
          g.cell,
          ridden: (List<int> o) => o.any(group.contains),
          shift: (List<int> o) => by,
        ),
      );
      expect(pane, board, reason: 'the pane is the board, pixel for pixel');
      // Before the fix: unridden and unshifted, which differs.
      final before = await _pixels(
        (Canvas canvas) => paintOnSquare(
          canvas,
          square,
          things,
          const [],
          t,
          (int i) => g.rectOf(c.cells[i].row, c.cells[i].col),
          g.cell,
        ),
      );
      expect(before, isNot(board), reason: 'the test can tell them apart');
    });
  });
}
