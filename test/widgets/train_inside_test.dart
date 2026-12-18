// The owner's input/train_inside.png (2026-12-13), on the board of easy-055
// (a train across the station): the objects inside a car are drawn over
// its shell's rim, and a street lamp stands with its base about the middle
// of its square, its post rising into the square above (over the column
// numbers in row 1).

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/audited_cases.dart';
import '../support/fonts.dart';

const Size _box = Size(400, 400);
final GlobalKey _boundary = GlobalKey();

/// easy-055 as the pack had it before the packs were made again on
/// 2026-12-18 (kept, as the owner looked at its train).
String train() => auditedText('easy-055');

Future<(int, ByteData)> shot(WidgetTester tester, CaseDef c) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: _boundary,
            child: SizedBox.fromSize(
              size: _box,
              child: CaseGrid(
                key: UniqueKey(),
                session: CaseSession(c),
                gridIndex: 0,
                mode: Mode.detective,
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  late (int, ByteData) out;
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage();
    out = (image.width, (await image.toByteData())!);
  });
  return out;
}

int at((int, ByteData) px, Offset p) =>
    px.$2.getUint32((p.dy.floor() * px.$1 + p.dx.floor()) * 4);

bool reddish(int rgba) {
  final r = rgba >> 24 & 0xFF;
  final g = rgba >> 16 & 0xFF;
  final b = rgba >> 8 & 0xFF;
  return r > g + 50 && r > b + 50;
}

void main() {
  testWidgets(
    'APP-UX-046 APP-UX-043 the objects inside a car are drawn over its '
    "shell's rim (owner, 2026-12-13: \"chairs appear behind the train "
    'outer shell")',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      // The game's fonts: the area's name in its pixel face, not the test's
      // solid boxes over the rim.
      await loadGameFonts(tester);
      final text = train();
      final c = parseCase(text);
      // The same board without the seats and table of the 2nd Class.
      final bare = parseCase(
        text
            .replaceFirst('Cy1 Cy1', 'C.. C..')
            .replaceFirst('kind y sit seat pair table\n', '')
            .replaceFirst('clue D is beside y\n', ''),
      );
      final g = GridGeometry(c.grids.first, _box);
      final now = await shot(tester, c);
      final without = await shot(tester, bare);
      // Down the right seat (row 2, column 4, past the area's name): where
      // the empty car shows its red rim, the seat shows instead.
      final square = g.rectOf(1, 3);
      final x = square.left + square.width * 0.55;
      final rim = <double>[
        for (var y = square.top; y < square.top + square.height * 0.3; y++)
          if (reddish(at(without, Offset(x, y)))) y,
      ];
      expect(rim, isNotEmpty);
      final covered = rim.where(
        (y) => at(now, Offset(x, y)) != at(without, Offset(x, y)),
      );
      expect(covered.length, greaterThan(rim.length * 0.8));
    },
  );

  testWidgets('APP-UX-043 a street lamp stands about the middle of its square '
      'and rises over the column numbers in row 1 (owner, 2026-12-13)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    expect(kindLift['street lamp'], postLift);
    expect(postLift, closeTo(0.4, 0.05));
    final text = train();
    final c = parseCase(text);
    // Without the lamp of row 1, column 1.
    final bare = parseCase(
      text.replaceFirst('Ej. E.. E.. E.. A..', 'E.. E.. E.. E.. A..'),
    );
    final g = GridGeometry(c.grids.first, _box);
    final now = await shot(tester, c);
    final without = await shot(tester, bare);
    final square = g.rectOf(0, 0);
    // Above the grid's top edge, over the column numbers: the lamp's head.
    final above = Offset(square.center.dx, square.top - square.height * 0.2);
    expect(at(now, above), isNot(at(without, above)));
  });
}
