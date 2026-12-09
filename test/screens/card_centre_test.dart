// A person's card under the grid is centred (owner, 2026-12-05, problems 91
// and 94, ruling "Centre all + 10%"; APP-UX-029): the head on its drawn
// shape, the name and statements on the head, the words 10% larger, each
// line on its mark.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/piece.dart';
import 'package:ruby/widgets/shape_centre.dart';

/// A 16 x 16 picture with one opaque box [box] on a clear ground.
Future<ui.Image> _drawn(Rect box) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(box, Paint()..color = const Color(0xFF8899AA));
  return recorder.endRecording().toImage(16, 16);
}

void main() {
  testWidgets('APP-UX-029 the shape of a picture is measured once: the middle '
      'of its opaque box, as shares of the picture', (tester) async {
    await tester.runAsync(() async {
      // Rows 2 to 9 opaque: the shape's middle is at 6 of 16, high.
      final high = await _drawn(const Rect.fromLTRB(4, 2, 12, 10));
      expect(ShapeCentres.of(high), isNull);
      final first = ShapeCentres.measure(high);
      expect(identical(first, ShapeCentres.measure(high)), isTrue);
      await first;
      expect(ShapeCentres.of(high), const Offset(0.5, 6 / 16));
    });
  });

  test('APP-UX-029 a head is moved so that its shape is in the middle of its '
      'box; a letter, a head cut out of a figure or turned, is not', () async {
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(
      const Rect.fromLTWH(0, 0, 4, 4),
      Paint()..color = const Color(0xFF000000),
    );
    final image = await recorder.endRecording().toImage(4, 4);
    const radius = 30.0;
    // A shape centred low (0.56 down) is moved up by 0.06 of the tile.
    final shift = shapeShift(
      Piece.head(image, null),
      radius,
      const Offset(0.5, 0.56),
    );
    expect(shift.dx, closeTo(0, 1e-9));
    expect(shift.dy, closeTo(-0.06 * 2 * radius, 1e-9));
    // A thing is drawn inside its tile: moved by its own share.
    expect(
      shapeShift(Piece.thing(image), radius, const Offset(0.6, 0.5)).dx,
      closeTo(-0.1 * 2 * radius * thingShare, 1e-9),
    );
    for (final piece in <Piece>[
      const Piece.letter(),
      Piece.head(image, const Rect.fromLTWH(0, 0, 2, 2)),
      Piece.head(image, null, turns: 1),
    ]) {
      expect(shapeShift(piece, radius, const Offset(0.5, 0.56)), Offset.zero);
    }
    expect(shapeShift(Piece.head(image, null), radius, null), Offset.zero);
  });

  testWidgets('APP-UX-029 each line stands centred on its mark: the mark '
      'and the first line of the words share one middle', (tester) async {
    for (final size in <double>[12, 15.4, 24]) {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DefaultTextStyle(
              style: TextStyle(fontSize: size, color: Colors.black),
              child: const MarkedLine(
                mark: SizedBox.square(
                  key: ValueKey<String>('mark'),
                  dimension: 20,
                ),
                child: Text('one line', key: ValueKey<String>('words')),
              ),
            ),
          ),
        ),
      );
      final mark = tester.getRect(find.byKey(const ValueKey<String>('mark')));
      final words = tester.getRect(find.byKey(const ValueKey<String>('words')));
      expect(words.center.dy, closeTo(mark.center.dy, 0.5), reason: '$size');
    }
  });

  testWidgets('APP-UX-029 on a card the words are 10% larger than the body '
      'text, the name and statements centred on the head, and the head drawn '
      'at its measured centre', (tester) async {
    Progress.init(MemoryStore());
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final image = await tester.runAsync(
      () => _drawn(const Rect.fromLTRB(4, 2, 12, 10)),
    );
    final pack = casePacks['easy']!;
    final c = parseCase(pack.first);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: CaseScreen(pack: pack, index: 0),
      ),
    );
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.byType(CaseScreen)));
    expect(cardTextFactor, 1.1);
    expect(
      cardBodySize(tester.element(find.byType(CaseScreen))),
      closeTo(theme.textTheme.bodyMedium!.fontSize! * 1.1, 1e-9),
    );
    for (var p = 0; p < c.people.length; p++) {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      final piece = find.descendant(of: card, matching: find.byType(PieceView));
      // The block of words, right of the head; its first line is the name.
      final block = find.descendant(
        of: find.descendant(of: card, matching: find.byType(Expanded)),
        matching: find.byType(Column),
      );
      final name = tester.widget<Text>(
        find.descendant(of: block.first, matching: find.byType(Text)).first,
      );
      expect(
        name.style!.fontSize,
        closeTo(theme.textTheme.titleSmall!.fontSize! * 1.1, 1e-9),
      );
      // The block centred on the head (or the head on it); with the
      // lightbulb under the head (N3, 2026-12-09), on the head and its
      // bulb together.
      final column = find
          .ancestor(of: piece, matching: find.byType(Column))
          .first;
      final head = tester.getRect(column);
      final words = tester.getRect(block.first);
      expect(words.center.dy, closeTo(head.center.dy, 0.5), reason: '$p');
      expect(tester.getRect(piece).left, closeTo(head.left, 0.5));
    }
    // A head whose centre is known is drawn there: the card hands it on.
    ShapeCentres.put(image!, const Offset(0.5, 6 / 16));
    await tester.pumpWidget(
      Center(
        child: CardPiece(
          piece: Piece.head(image, null),
          colour: Colors.black,
          letter: 'B',
          size: 68,
          standing: Standing.waiting,
        ),
      ),
    );
    expect(
      tester.widget<PieceView>(find.byType(PieceView)).shapeCentre,
      const Offset(0.5, 6 / 16),
    );
  });
}
