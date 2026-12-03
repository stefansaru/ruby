// The player's own crosses on the case screen (APP-GAM-017): a long press
// on an empty square crosses it and a second takes the cross away; a tap
// still places at once; a piece put on a crossed square takes it; Start
// again clears them; the grid draws them in the board's black.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/case_grid.dart';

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
    // A square nobody is meant to stand on, and one of the first person's.
    final spare = c.cells
        .map((Cell x) => x.index)
        .firstWhere((int x) => c.canOccupy(x) && !answer.contains(x));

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
    await tester.longPressAt(squareCentre(tester, c, answer[0]));
    await tester.pumpAndSettle();
    expect(session().notes, <int>{answer[0]});
    await tester.tapAt(squareCentre(tester, c, answer[0]));
    await tester.pump();
    expect(session().pos[0], answer[0]);
    expect(session().notes, isEmpty);
    // A square with a piece takes no cross.
    await tester.longPressAt(squareCentre(tester, c, answer[0]));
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
}
