import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/main.dart';
import 'package:ruby/widgets/anchors.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

/// The owner's case of `input/problem33.jpeg` with rows 2 to 4 given.
String hotel(String row2, String row3, String row4) =>
    '''
case tutorial-010
title The Missing Room Key
setting hotel
area A Pool
area B Attic
area C Suite
kind v sit diving board
kind b sit bed
grid Hotel 4 4
Bb2 B.. B.. B..
$row2
$row3
$row4
person A Anna f
person B Ben m
person C Cora f
victim V Victor m
clue C is on b
solution A=1:1:2 B=1:2:4 C=1:4:1 V=1:3:3
''';

List<int> groupOf(CaseDef c, String name) => objectsOf(c)
    .firstWhere((List<int> g) => c.kinds[c.cells[g.first].kind].name == name);

bool mirrored(String row2, String row3, String row4) {
  final c = parseCase(hotel(row2, row3, row4));
  return mirrorAlong(c, groupOf(c, 'diving board'));
}

void main() {
  test("GEN-050 the owner's diving board at column 4, rows 3 and 4, the "
      "pool above and the grid's edge below, is mirrored: its plate drawn "
      'at row 4', () {
    final c = parseCase(
      hotel('Bb2 B.. A.. A..', 'C.. C.. A.. Av1', 'Cb3 Cb3 C.. Av1'),
    );
    expect(mirrorAlong(c, groupOf(c, 'diving board')), isTrue);
    // The beds are fixed to nothing, and one square is never mirrored.
    for (final g in objectsOf(c)) {
      if (c.kinds[c.cells[g.first].kind].name == 'bed') {
        expect(mirrorAlong(c, g), isFalse);
      }
    }
    expect(mirrorAlong(c, <int>[0]), isFalse);
    expect(mirrorAlong(c, <int>[c.cells.length - 1, 0]), isFalse);
  });

  test('GEN-050 a board fixed at its top or left end is drawn as it is, '
      'one fixed at its right end is mirrored, one with both ends on the '
      'edge is drawn as it is', () {
    // Column 4, rows 2 and 3: the Attic above, the pool below.
    expect(
      mirrored('Bb2 B.. A.. Av1', 'C.. C.. A.. Av1', 'Cb3 Cb3 C.. A..'),
      isFalse,
    );
    // Row 3, columns 3 and 4: the pool on the left, the edge on the right.
    expect(
      mirrored('Bb2 B.. A.. A..', 'C.. A.. Av1 Av1', 'Cb3 Cb3 C.. A..'),
      isTrue,
    );
    // Row 3, columns 2 and 3: the Suite on the left, the pool on the right.
    expect(
      mirrored('Bb2 B.. A.. A..', 'C.. Av1 Av1 A..', 'Cb3 Cb3 C.. A..'),
      isFalse,
    );
    // Row 4, columns 3 and 4: the Suite on the left, the edge on the
    // right; the generator never lays it so (GEN-050).
    expect(
      mirrored('Bb2 B.. A.. A..', 'C.. A.. A.. A..', 'Cb3 Cb3 Av1 Av1'),
      isFalse,
    );
  });

  // The grid drawn with the art: the owner's board, one fixed at its top,
  // one at its right end and one at its left end. Saved as PNGs only when
  // RUBY_SHOTS names a folder (`anchors_<name>.png`), for a look by eye.
  testWidgets('GEN-050 the grid draws the boards mirrored where their plate '
      'is at the bottom or right', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final dir = Platform.environment['RUBY_SHOTS'];
    final boundary = GlobalKey();
    final cases = <String, String>{
      'owner': hotel('Bb2 B.. A.. A..', 'C.. C.. A.. Av1', 'Cb3 Cb3 C.. Av1'),
      'top': hotel('Bb2 B.. A.. Av1', 'C.. C.. A.. Av1', 'Cb3 Cb3 C.. A..'),
      'right': hotel('Bb2 B.. A.. A..', 'C.. A.. Av1 Av1', 'Cb3 Cb3 C.. A..'),
      'left': hotel('Bb2 B.. A.. A..', 'C.. Av1 Av1 A..', 'Cb3 Cb3 C.. A..'),
    };
    for (final e in cases.entries) {
      await tester.pumpWidget(
        RepaintBoundary(
          key: boundary,
          child: MaterialApp(
            key: ValueKey<String>(e.key),
            theme: themeFor(),
            home: Scaffold(
              body: Center(
                child: CaseGrid(
                  session: CaseSession(parseCase(e.value)),
                  gridIndex: 0,
                  onTapCell: (int _) {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: e.key);
      if (dir == null) continue;
      await tester.runAsync(() async {
        final box =
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await box.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/anchors_${e.key}.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
