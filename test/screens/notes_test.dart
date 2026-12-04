// The player's own crosses on the case screen (APP-GAM-017): a long press
// on an empty square crosses it and a second takes the cross away; a tap
// still places at once; a piece put on a crossed square takes it; Start
// again clears them; the grid draws them in the board's black.
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/taps.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-017 a long press crosses an empty square and a second '
      'uncrosses it; taps stay instant; a placement takes the square; Start '
      'again clears', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final text = casePacks['tutorial']!.firstWhere(
      (String t) => parseCase(t).grids.length == 1,
    );
    final c = parseCase(text);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    CaseSession session() => tester
        .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
        .session;
    final answer = c.solution!;
    // A square of bare floor nobody is meant to stand on, and a person
    // whose square is bare floor (a chair takes a cross as well since the
    // owner's "Only blocking objects", 2026-12-04; the sit case is tested
    // below).
    final spare = c.cells
        .map((Cell x) => x.index)
        .firstWhere(
          (int x) =>
              c.canOccupy(x) && c.cells[x].kind < 0 && !answer.contains(x),
        );
    final first = List<int>.generate(
      answer.length,
      (int p) => p,
    ).firstWhere((int p) => c.cells[answer[p]].kind < 0);
    final mine = answer[first];

    await tester.longPressAt(squareCentre(tester, c, spare));
    await tester.pumpAndSettle();
    expect(session().notes, <int>{spare});
    // Drawn: lines in the board's black, as wide as the game's own crosses
    // (owner, 2026-12-03, problem 50: "look like the game's other X's"),
    // 5 % of a square.
    final grid = find.descendant(
      of: find.byKey(const ValueKey<String>('grid-0')),
      matching: find.byType(CustomPaint),
    );
    final shown = tester.widget<CaseGrid>(
      find.byKey(const ValueKey<String>('grid-0')),
    );
    final cell = GridGeometry(
      c.grids[0],
      tester.getSize(find.byKey(const ValueKey<String>('grid-0'))),
      numbers: shown.numbers,
    ).cell;
    expect(
      grid,
      paints..something(
        (Symbol method, List<dynamic> arguments) =>
            method == #drawLine &&
            (arguments[2] as Paint).color.toARGB32() == boardInk.toARGB32() &&
            ((arguments[2] as Paint).strokeWidth - cell * 0.05).abs() < 0.01,
      ),
    );
    await tester.longPressAt(squareCentre(tester, c, spare));
    await tester.pumpAndSettle();
    expect(session().notes, isEmpty);

    // A tap places at once: one frame, no wait for a long press.
    await tester.longPressAt(squareCentre(tester, c, mine));
    await tester.pumpAndSettle();
    expect(session().notes, <int>{mine});
    session().select(first);
    await tester.tapAt(squareCentre(tester, c, mine));
    await tester.pump();
    expect(session().pos[first], mine);
    expect(session().notes, isEmpty);
    // A square with a piece takes no cross.
    await tester.longPressAt(squareCentre(tester, c, mine));
    await tester.pumpAndSettle();
    expect(session().notes, isEmpty);

    // Start again clears them, at once (APP-GAM-005, 2026-12-02).
    await tester.longPressAt(squareCentre(tester, c, spare));
    await tester.pumpAndSettle();
    expect(session().notes, isNotEmpty);
    await tester.tap(find.byTooltip('Start again'));
    await tester.pumpAndSettle();
    expect(session().notes, isEmpty);
    expect(session().empty, isTrue);
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-004 a square of an object that blocks opens the card of that '
      'object; one a person can be on and bare floor open none (owner, '
      '2026-12-04: "Long press opens the card", "Only blocking objects")', () {
    var sit = 0;
    var block = 0;
    for (final text in casePacks['normal']!.take(20)) {
      final c = parseCase(text);
      for (final x in c.cells) {
        final id = objectLinkAt(c, x.index);
        if (x.kind < 0 || c.kinds[x.kind].canOccupy) {
          expect(id, isNull);
          if (x.kind >= 0) sit++;
          continue;
        }
        expect(id, objectLinkOf(c.kinds[x.kind]));
        expect(objectSquares(c, id!), contains(x.index));
        block++;
      }
    }
    expect(sit, greaterThan(0));
    expect(block, greaterThan(0));
  });

  for (final sits in <bool>[true, false]) {
    testWidgets('APP-UX-004 APP-GAM-017 a long press on an object '
        '${sits ? 'a person can be on crosses it as before, with no card' : 'that blocks opens its card with its kind ringed, puts no cross, and a drag from it paints nothing'}; '
        'a tap still only does what it did (owner, 2026-12-04: "Long press '
        'opens the card", "Only blocking objects")', (tester) async {
      tester.view.physicalSize = const Size(411, 914);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final text = casePacks['normal']!.firstWhere((String t) {
        final c = parseCase(t);
        return c.grids.length == 1 &&
            c.cells.any(
              (Cell x) =>
                  x.kind >= 0 &&
                  c.kinds[x.kind].canOccupy == sits &&
                  !c.solution!.contains(x.index),
            );
      });
      final c = parseCase(text);
      final object = c.cells.firstWhere(
        (Cell x) =>
            x.kind >= 0 &&
            c.kinds[x.kind].canOccupy == sits &&
            !c.solution!.contains(x.index),
      );
      final id = objectLinkOf(c.kinds[object.kind]);
      await tester.pumpWidget(
        MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
      );
      await tester.pumpAndSettle();
      CaseGrid grid() =>
          tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));
      final from = squareCentre(tester, c, object.index);

      if (sits) {
        // A chair, a bed, a towel: the long press crosses it, no card.
        await tester.longPressAt(from);
        await tester.pumpAndSettle();
        expect(find.byType(ObjectCard), findsNothing);
        expect(grid().session.notes, <int>{object.index});
        expect(grid().marks, isNull);
        expect(tester.takeException(), isNull);
        return;
      }

      // Held and dragged along the row: the card opens, nothing is crossed.
      final gesture = await tester.startGesture(from);
      await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
      final cell = gridOnScreen(tester, c, 0).$1.cell;
      for (var i = 1; i <= 3; i++) {
        await gesture.moveTo(from + Offset(cell * i * (i.isOdd ? 1 : -1), 0));
        await tester.pump();
      }
      await gesture.up();
      await tester.pumpAndSettle();
      expect(find.byType(ObjectCard), findsOneWidget);
      expect(grid().session.notes, isEmpty);
      expect(grid().session.stroke, isNull);
      expect(grid().marks!.objects, objectSquares(c, id));
      expect(grid().marks!.objects, contains(object.index));
      Navigator.of(tester.element(find.byType(BottomSheet))).pop();
      await tester.pumpAndSettle();
      expect(grid().marks, isNull);

      // A tap is unchanged: the notice and no card.
      await tester.tapAt(from);
      await tester.pump();
      expect(find.byType(ObjectCard), findsNothing);
      expect(find.text('Nobody can stand there.'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
