// The case screen follows the session's choice of who is next (owner,
// 2026-12-12; APP-GAM-019): after a placement on its square, the person
// with one square left on the board is selected, and the list shows them.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../engine/fixtures.dart';
import '../support/taps.dart';

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-019 a tap that leaves one square on the board selects '
      'the person waiting for it (owner, 2026-12-12)', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: const <String>[starterCase], index: 0),
      ),
    );
    await tester.pumpAndSettle();
    final c = parseCase(starterCase);
    final session = _grid(tester).session;
    // The player's crosses leave Cora's square and Ben's.
    for (final x in session.boardOpenSquares.toList()) {
      if (x != at(c, 3, 1) && x != at(c, 1, 4)) session.toggleNote(x);
    }
    // Cora chosen on her card, then put on her square.
    await tester.tap(find.byKey(const ValueKey<String>('person-C')));
    await tester.pump();
    expect(session.selected, 2);
    await tapSquare(tester, c, at(c, 3, 1));
    expect(session.pos[2], at(c, 3, 1));
    expect(session.oneSquareLeft, 0);
    expect(_grid(tester).session.selected, 0);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
