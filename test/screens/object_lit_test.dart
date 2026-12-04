// The object whose card is up is ringed on the grid (APP-UX-004; owner,
// 2026-12-04, input/problem67: "the respective squares with the object
// should be highlighted").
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

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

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

  testWidgets('APP-UX-004 while an object card is up its objects are ringed '
      'on the grid, and the rings go with the card', (tester) async {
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
    // A word of a statement opens the card, as a tap on it does.
    final words = tester
        .widgetList<ClueText>(find.byType(ClueText))
        .where((ClueText t) => t.onTerm != null);
    words.first.onTerm!(id);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(_grid(tester).marks!.objects, objectSquares(c, id));
    expect(_grid(tester).marks!.left, isEmpty);
    // Put away: nothing is ringed.
    Navigator.of(tester.element(find.byType(BottomSheet))).pop();
    await tester.pumpAndSettle();
    expect(_grid(tester).marks, isNull);
    // A term's card rings nothing.
    words.first.onTerm!('beside');
    await tester.pumpAndSettle();
    expect(_grid(tester).marks, isNull);
    expect(tester.takeException(), isNull);
  });
}
