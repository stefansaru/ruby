// The object whose card is up is lit on the grid (APP-UX-004; owner,
// 2026-12-04, input/problem67: "the respective squares with the object
// should be highlighted"), seen through the grey behind the card with no
// border (input/problem72: "Highlight not with red but with being seen
// through the grayed area ... please remove the red border").
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/clue_text.dart';
import 'package:ruby/widgets/spotlight.dart';

import '../support/taps.dart';

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

final Finder _spotlight = find.byKey(
  const ValueKey<String>('object-spotlight'),
);

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-004 the squares of an object are every square of every '
      'object of its kind; none for a term or a kind the case lacks', () {
    final c = parseCase(casePacks['normal']!.first);
    final kind = c.kinds[c.cells.firstWhere((Cell x) => x.kind >= 0).kind];
    final want = <int>{
      for (final x in c.cells)
        if (x.kind >= 0 && c.kinds[x.kind].name == kind.name) x.index,
    };
    expect(want, isNotEmpty);
    expect(objectSquares(c, objectLinkOf(kind)), want);
    expect(objectSquares(c, 'beside'), isEmpty);
    expect(objectSquares(c, '${objectLink}sit:no such thing'), isEmpty);
  });

  testWidgets('APP-UX-004 while an object card is up its objects are seen '
      'through the grey, with no ring; the grey and its holes go with the '
      'card', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final text = casePacks['normal']!.first;
    final c = parseCase(text);
    final kind = c.kinds.firstWhere(
      (ObjectKind k) =>
          c.cells.any((Cell x) => x.kind >= 0 && identical(c.kinds[x.kind], k)),
    );
    final id = objectLinkOf(kind);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    expect(_grid(tester).marks, isNull);
    expect(_spotlight, findsNothing);
    // A word of a statement opens the card, as a tap on it does.
    final words = tester
        .widgetList<ClueText>(find.byType(ClueText))
        .where((ClueText t) => t.onTerm != null);
    words.first.onTerm!(id);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // On its way up: the grey comes with the sheet, on its clock.
    final spot = tester.widget<ObjectSpotlight>(_spotlight);
    expect(spot.shown.value, greaterThan(0));
    expect(spot.shown.value, lessThan(1));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(spot.shown.value, 1);
    // No ring: nothing is marked on the grid.
    expect(_grid(tester).marks, isNull);
    // The sheet's own barrier is clear: the only grey is the spotlight's.
    expect(
      tester
          .widgetList<ModalBarrier>(find.byType(ModalBarrier))
          .where((ModalBarrier b) => b.color != null && b.color!.a > 0),
      isEmpty,
    );
    // One hole per lit square, exactly over it.
    final lit = objectSquares(c, id);
    expect(spot.lit, lit);
    final holes = spot.holes();
    expect(holes, hasLength(lit.length));
    final origin = tester.getTopLeft(find.byType(CaseScreen));
    for (final (int i, int cell) in lit.toList().indexed) {
      expect(
        holes[i].center + origin,
        within(distance: 0.01, from: squareCentre(tester, c, cell)),
      );
      expect(holes[i].width, closeTo(gridOnScreen(tester, c, 0).$1.cell, 0.01));
    }
    // Put away: the grey goes with the card.
    Navigator.of(tester.element(find.byType(BottomSheet))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(spot.shown.value, lessThan(1));
    await tester.pumpAndSettle();
    expect(_spotlight, findsNothing);
    expect(_grid(tester).marks, isNull);
    // A term's card lights nothing, and keeps the usual grey barrier.
    words.first.onTerm!('beside');
    await tester.pumpAndSettle();
    expect(_spotlight, findsNothing);
    expect(_grid(tester).marks, isNull);
    expect(tester.takeException(), isNull);
  });
}
