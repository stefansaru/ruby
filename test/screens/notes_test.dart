// The player's own crosses on the case screen (APP-GAM-017), as the owner
// changed them on 2026-12-04: the X button turns X mode on and off; on, a
// tap crosses an empty square and a second takes the cross away, and every
// cross changed makes the button wobble (never with reduced motion); off,
// a tap places at once; a piece put on a crossed square takes it; Start
// again clears them; X mode goes by itself once the case is solved. A long
// press opens the card of the object on its square, any object, and does
// nothing on a square with no object (APP-UX-004).
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/spotlight.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/taps.dart';

/// The first case of one grid of the easiest pack, and its text.
(String, CaseDef) _oneGrid() {
  final text = casePacks['tutorial']!.firstWhere(
    (String t) => parseCase(t).grids.length == 1,
  );
  return (text, parseCase(text));
}

/// Opens [text] at 400 x 900, with the phone's reduced motion when
/// [still].
Future<void> _open(
  WidgetTester tester,
  String text, {
  bool still = false,
  Size size = const Size(400, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: CaseScreen(pack: <String>[text], index: 0),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

CaseSession _session(WidgetTester tester) => tester
    .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
    .session;

/// How far the X button is turned now.
double _turn(WidgetTester tester) {
  final m = tester
      .widget<Transform>(find.byKey(const ValueKey<String>('x-mode-wobble')))
      .transform;
  return m.entry(1, 0).abs();
}

/// A square of bare floor nobody is meant to stand on.
/// A free square that is not in the solution and has no door or window on
/// any side (a long press there opens the opening's card since 2026-12-18;
/// the packs made again that day put a window by the first such square).
int _spare(CaseDef c) => c.cells
    .map((Cell x) => x.index)
    .firstWhere(
      (int x) =>
          c.canOccupy(x) &&
          c.cells[x].kind < 0 &&
          !c.solution!.contains(x) &&
          !c.openings.any(
            (Opening o) => o.cell == x || c.neighbor(o.cell, o.side) == x,
          ),
    );

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-017 in X mode a tap crosses an empty square and a '
      'second uncrosses it; X mode stays on until turned off; off, a tap '
      'places at once; a placement takes the square; Start again clears '
      '(owner, 2026-12-04)', (tester) async {
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final answer = c.solution!;
    final spare = _spare(c);
    final first = List<int>.generate(
      answer.length,
      (int p) => p,
    ).firstWhere((int p) => c.cells[answer[p]].kind < 0);
    final mine = answer[first];

    expect(xModeOn(tester), isFalse);
    await setXMode(tester, on: true);
    expect(xModeOn(tester), isTrue);
    await tapSquare(tester, c, spare);
    await tester.pumpAndSettle();
    expect(_session(tester).notes, <int>{spare});
    expect(_session(tester).empty, isTrue);
    // Drawn: lines in the board's black, as wide as the game's own crosses
    // (owner, 2026-12-03, problem 50: "look like the game's other X's"),
    // 5 % of a square.
    final grid = find.descendant(
      of: find.byKey(const ValueKey<String>('grid-0')),
      matching: find.byType(CustomPaint),
    );
    final cell = gridOnScreen(tester, c, 0).$1.cell;
    expect(
      grid,
      paints..something(
        (Symbol method, List<dynamic> arguments) =>
            method == #drawLine &&
            (arguments[2] as Paint).color.toARGB32() == boardInk.toARGB32() &&
            ((arguments[2] as Paint).strokeWidth - cell * 0.05).abs() < 0.01,
      ),
    );
    // Still on: a second tap takes it away.
    await tapSquare(tester, c, spare);
    await tester.pumpAndSettle();
    expect(_session(tester).notes, isEmpty);
    expect(xModeOn(tester), isTrue);

    // A cross on a person's square; off, a tap there places at once.
    await tapSquare(tester, c, mine);
    await tester.pumpAndSettle();
    expect(_session(tester).notes, <int>{mine});
    await setXMode(tester, on: false);
    _session(tester).select(first);
    await tester.tapAt(squareCentre(tester, c, mine));
    await tester.pump();
    expect(_session(tester).pos[first], mine);
    expect(_session(tester).notes, isEmpty);
    // A square with a piece takes no cross, and the tap lifts nobody.
    await setXMode(tester, on: true);
    await tapSquare(tester, c, mine);
    await tester.pumpAndSettle();
    expect(_session(tester).notes, isEmpty);
    expect(_session(tester).pos[first], mine);

    // Start again clears them, at once (APP-GAM-005, 2026-12-02).
    await tapSquare(tester, c, spare);
    await tester.pumpAndSettle();
    expect(_session(tester).notes, isNotEmpty);
    await tester.tap(find.byTooltip('Start again'));
    await tester.pumpAndSettle();
    expect(_session(tester).notes, isEmpty);
    expect(_session(tester).empty, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-017 APP-GAM-005 a cross put by a tap in X mode is one '
      'action for Undo', (tester) async {
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final spare = _spare(c);
    await setXMode(tester, on: true);
    await tapSquare(tester, c, spare);
    await tester.pumpAndSettle();
    expect(_session(tester).notes, <int>{spare});
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    expect(_session(tester).notes, isEmpty);
    expect(xModeOn(tester), isTrue);
  });

  for (final still in <bool>[false, true]) {
    testWidgets('APP-GAM-017 APP-UX-020 each cross put or taken away in X '
        'mode makes the X button wobble briefly${still ? ', never with '
                  'reduced motion' : ''} (owner, 2026-12-04: "when drawing '
        'exes, the active button wobbles so that it can be seen")', (
      tester,
    ) async {
      final (text, c) = _oneGrid();
      await _open(tester, text, still: still);
      final spare = _spare(c);
      // Turning it on is no wobble.
      await tester.tap(xButton);
      await tester.pump(XModeButton.wobbleFor ~/ 8);
      expect(_turn(tester), 0);
      await tester.pumpAndSettle();
      await tapSquare(tester, c, spare);
      await tester.pump(XModeButton.wobbleFor ~/ 8);
      expect(_turn(tester), still ? 0 : greaterThan(0.05));
      await tester.pumpAndSettle();
      expect(_turn(tester), 0);
      // A drag wobbles it as well.
      final row = <int>[
        for (final x in c.cells)
          if (x.row == c.cells[spare].row &&
              c.canOccupy(x.index) &&
              x.index != spare)
            x.index,
      ];
      if (row.isNotEmpty) {
        final finger = await tester.startGesture(
          squareCentre(tester, c, spare),
        );
        await tester.pump();
        await finger.moveTo(squareCentre(tester, c, row.first));
        await tester.pump();
        await tester.pump(XModeButton.wobbleFor ~/ 8);
        expect(_turn(tester), still ? 0 : greaterThan(0.05));
        await finger.up();
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('APP-GAM-017 X mode turns off by itself when the case is '
      'solved, and cannot be turned on then', (tester) async {
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final answer = c.solution!;
    // Solved, X mode off: everyone on their square.
    for (var p = 0; p < answer.length; p++) {
      if (answer[p] < 0) continue;
      _session(tester).select(p);
      await tapSquare(tester, c, answer[p]);
    }
    await tester.pumpAndSettle();
    expect(_session(tester).complete && _session(tester).solved, isTrue);
    await tester.tap(xButton);
    await tester.pumpAndSettle();
    expect(xModeOn(tester), isFalse);
    // Start again, X mode on, and Undo brings the solved board back: X
    // mode goes with it.
    await tester.tap(find.byTooltip('Start again'));
    await tester.pumpAndSettle();
    await setXMode(tester, on: true);
    expect(xModeOn(tester), isTrue);
    await tester.tap(find.byKey(const ValueKey<String>('undo')));
    await tester.pumpAndSettle();
    expect(_session(tester).complete && _session(tester).solved, isTrue);
    expect(xModeOn(tester), isFalse);
    expect(tester.takeException(), isNull);
  });

  test('APP-UX-004 every square with an object opens the card of that '
      'object, one a person can be on and one that blocks; bare floor '
      'opens none (owner, 2026-12-04: "when longpressing on any cell of '
      'the grid we should describe what the object in that cell is")', () {
    var sit = 0;
    var block = 0;
    for (final text in casePacks['normal']!.take(20)) {
      final c = parseCase(text);
      for (final x in c.cells) {
        final id = objectLinkAt(c, x.index);
        if (x.kind < 0) {
          expect(id, isNull);
          continue;
        }
        expect(id, objectLinkOf(c.kinds[x.kind]));
        expect(objectSquares(c, id!), contains(x.index));
        c.kinds[x.kind].canOccupy ? sit++ : block++;
      }
    }
    expect(sit, greaterThan(0));
    expect(block, greaterThan(0));
  });

  for (final sits in <bool>[true, false]) {
    testWidgets('APP-UX-004 APP-GAM-017 a long press on an object '
        '${sits ? 'a person can be on' : 'that blocks'} opens its card with '
        'its kind lit and puts no cross, in X mode or not; a drag from it '
        'paints nothing; a tap still only does what it did (owner, '
        '2026-12-04)', (tester) async {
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
      await _open(tester, text, size: const Size(411, 914));
      final from = squareCentre(tester, c, object.index);
      final spot = find.byKey(const ValueKey<String>('object-spotlight'));

      for (final x in <bool>[false, true]) {
        await setXMode(tester, on: x);
        // Held, then dragged along the row: the card opens, nothing is
        // crossed.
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
        expect(_session(tester).notes, isEmpty);
        expect(_session(tester).stroke, isNull);
        // Lit through the grey, with no ring (owner, 2026-12-04, problem
        // 72).
        expect(tester.widget<ObjectSpotlight>(spot).lit, objectSquares(c, id));
        expect(
          tester.widget<ObjectSpotlight>(spot).lit,
          contains(object.index),
        );
        Navigator.of(tester.element(find.byType(BottomSheet))).pop();
        await tester.pumpAndSettle();
        expect(spot, findsNothing);
      }
      await setXMode(tester, on: false);

      // A tap is unchanged: on a stool nothing to place yet is refused or
      // placed as before; on a table the notice. No card either way.
      await tester.tapAt(from);
      await tester.pump();
      expect(find.byType(ObjectCard), findsNothing);
      if (!sits) {
        expect(find.text('Nobody was there.'), findsOneWidget);
      }
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('APP-UX-004 APP-GAM-017 a long press on a square with no object '
      'does nothing: no card and no cross; in X mode it starts a stroke as a '
      'touch does (owner, 2026-12-04: "if not then nothing should happen")', (
    tester,
  ) async {
    final (text, c) = _oneGrid();
    await _open(tester, text);
    final spare = _spare(c);
    await tester.longPressAt(squareCentre(tester, c, spare));
    await tester.pumpAndSettle();
    expect(find.byType(ObjectCard), findsNothing);
    expect(find.byType(BottomSheet), findsNothing);
    expect(_session(tester).notes, isEmpty);
    expect(_session(tester).empty, isTrue);

    await setXMode(tester, on: true);
    await tester.longPressAt(squareCentre(tester, c, spare));
    await tester.pumpAndSettle();
    expect(find.byType(ObjectCard), findsNothing);
    expect(_session(tester).notes, <int>{spare});
    expect(tester.takeException(), isNull);
  });
}
