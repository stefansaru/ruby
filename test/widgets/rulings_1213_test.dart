// The owner's small rulings of 2026-12-13 (TODO.md, the disputed three of
// output/scratch/more75 and the 44 minor faults): the window seat's pane
// kept inside the wall, the board's own window drawn there (B-12 option B);
// the train seats facing each other in turn (B-19 option B); no decor on the
// Sledge Hill; the vanity unit's mirror turned to the nearer wall.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_decor.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/facing.dart';

/// A cat home with a window seat standing at the right edge of the Living
/// Room, column 3, rows 1 and 2; its window on that wall when [window].
String _seatCase({required bool window}) =>
    '''
case test-seat-window
setting home_cat
area A Living Room
area B Hall
kind w sit window seat
grid Downstairs 4 3
A.. A.. Aw1
A.. A.. Aw1
B.. B.. B..
B.. B.. B..
${window ? 'open Downstairs 1 3 E window\nopen Downstairs 2 3 E window' : ''}
person A Anna f
silent V Victor m
solution A=1:1:1 V=1:2:2
''';

/// A Second Class of one row with [row] (`c` a train seat).
CaseDef _carriage(String row) => parseCase('''
case test-seats
setting train
area A Second Class
area B Dining Car
kind c sit train seat
grid Train 2 ${row.split(' ').length}
$row
${List<String>.filled(row.split(' ').length, 'B..').join(' ')}
person A Anna f
silent V Victor m
''');

List<int> _groupAt(CaseDef c, int row, int col) => objectsOf(c)
    .firstWhere((List<int> g) => g.contains(c.grids.first.cellAt[row][col]));

const Size _box = Size(300, 400);
final GlobalKey _boundary = GlobalKey();

Future<ByteData> _render(WidgetTester tester, CaseDef c) async {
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
  late ByteData out;
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage();
    out = (await image.toByteData())!;
  });
  return out;
}

void main() {
  testWidgets('APP-UX-016 the window seat is laid onto its wall, its own pane '
      "cut at the wall line's inner edge (owner, 2026-12-13, B-12 option B)", (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final c = parseCase(_seatCase(window: true));
    const wall = 0.09;
    final g = GridGeometry(c.grids.first, const Size(300, 400), numbers: false);
    final objects = BoardObjects(c, g, art, wallShare: wall, dpr: 3);
    final seat = _groupAt(c, 0, 2);
    final l = objects.layout(seat)!;
    final squares = g.rectOf(0, 2).expandToInclude(g.rectOf(1, 2));
    final shown = l.clip!.getBounds();
    // Nothing of it past the wall line's inner edge: its pane is gone.
    expect(shown.right, closeTo(squares.right - wall * g.cell / 2, 0.01));
    expect(shown.left, closeTo(squares.left, 0.01));
    // The couch still moved onto the wall (its drawing past its squares).
    expect(l.box.right, greaterThan(squares.right));
  });

  testWidgets("APP-UX-016 the wall of a window seat carries the board's own "
      'window, as every other window (owner, 2026-12-13, B-12 option B)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final with_ = await _render(tester, parseCase(_seatCase(window: true)));
    final without = await _render(tester, parseCase(_seatCase(window: false)));
    // The two boards differ only by the windows on the seat's wall.
    var differ = 0;
    for (var i = 0; i < with_.lengthInBytes; i += 4) {
      if (with_.getUint32(i) != without.getUint32(i)) differ++;
    }
    expect(differ, greaterThan(200));
  });

  test('APP-UX-016 the train seats face each other in turn along a row of '
      'their carriage, all with the first drawing (owner, 2026-12-13, B-19 '
      'option B)', () {
    expect(facingPairKinds, contains('train seat'));
    final c = _carriage('Ac. A.. Ac. Ac. Ac.');
    final backs = <Back?>[
      for (final k in <int>[0, 2, 3, 4]) pairFacing(c, _groupAt(c, 0, k)),
    ];
    expect(backs, <Back>[Back.left, Back.right, Back.left, Back.right]);
    // Both drawings have their back at the left: the second and the fourth
    // are mirrored, the others not, whatever the nearer wall says.
    expect(drawnBacks['objects/train_seat'], Back.left);
    expect(drawnBacks['objects/train_seat_2'], Back.left);
    final mirrored = <bool>[
      for (final k in <int>[0, 2, 3, 4])
        mirrorBack(c, _groupAt(c, 0, k), 'objects/train_seat'),
    ];
    expect(mirrored, <bool>[false, true, false, true]);
    // One drawing: the seat and its mirror, never the green second.
    final variants = variantsOf(c);
    for (final k in <int>[0, 2, 3, 4]) {
      expect(variants[_groupAt(c, 0, k).first], 0);
    }
    // Any other kind is not paired, nor a seat alone in its row: that one
    // turns to the nearer wall.
    expect(pairFacing(c, <int>[]), isNull);
    final lone = _carriage('Ac. A.. A.. A.. A..');
    expect(pairFacing(lone, _groupAt(lone, 0, 0)), isNull);
  });

  test('APP-UX-016 every pack case: the train seats of a row face each other '
      'in turn', () {
    var pairs = 0;
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
    ]) {
      if (!text.contains('train seat')) continue;
      final c = parseCase(text);
      final byRow = <String, List<(int, Back?)>>{};
      for (final group in objectsOf(c)) {
        final x = c.cells[group.first];
        if (c.kinds[x.kind].name != 'train seat') continue;
        (byRow['${x.grid} ${x.area} ${x.row}'] ??= <(int, Back?)>[]).add((
          x.col,
          pairFacing(c, group),
        ));
      }
      for (final seats in byRow.values) {
        if (seats.length < 2) continue;
        seats.sort(((int, Back?) a, (int, Back?) b) => a.$1 - b.$1);
        for (final (i, (_, back)) in seats.indexed) {
          expect(back, i.isEven ? Back.left : Back.right, reason: c.id);
          if (i > 0) pairs++;
        }
      }
    }
    expect(pairs, greaterThan(0));
  });

  test('APP-UX-038 no decor on the Sledge Hill (owner, 2026-12-13: its snow '
      'mounds could read as the "snow pile" kind)', () {
    expect(decorHillAreas.containsKey('Sledge Hill'), isFalse);
    expect(decorShows.containsKey('snow'), isFalse);
    var seen = 0;
    for (final text in christmasPackCases) {
      if (!text.contains(' Sledge Hill\n')) continue;
      final c = parseCase(text);
      seen++;
      for (var g = 0; g < c.grids.length; g++) {
        expect(decorHills(c, g), isEmpty, reason: c.id);
      }
    }
    expect(seen, greaterThan(0));
  });

  test('APP-UX-016 the redrawn standing vanity unit turns its mirror to the '
      'nearer wall (owner, 2026-12-13, the disputed 44)', () {
    expect(backedKinds, contains('vanity unit'));
    expect(drawnBacks['wide/vanity_unit_v1'], Back.left);
  });
}
