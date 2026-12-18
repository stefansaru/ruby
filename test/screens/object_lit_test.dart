// The object whose card is up is lit on the grid (APP-UX-004; owner,
// 2026-12-04, input/problem67: "the respective squares with the object
// should be highlighted"), seen through the grey behind the card with no
// border (input/problem72: "Highlight not with red but with being seen
// through the grayed area ... please remove the red border").
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/grid_words.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/clue_text.dart';
import 'package:ruby/widgets/spotlight.dart';
import 'package:ruby/widgets/term_picture.dart';
import 'package:ruby/widgets/zoom_view.dart';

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

  testWidgets('APP-UX-004 zoomed in, the holes sit on the objects, cut to '
      'the window the grid is seen through (owner, 2026-12-05, problem 107: '
      '"When i zoomed in and longpressed the barrel, the highlighted area '
      'appears misplaced")', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // An object with a square in the grid's top-left third: still in sight
    // at twice the size about the window's corner. The first Normal case
    // that has one (the packs change; the first case until 2026-12-10).
    bool topLeftObject(CaseDef c) => c.cells.any(
      (Cell x) =>
          x.kind >= 0 &&
          x.grid == 0 &&
          x.row < c.grids[0].rows / 3 &&
          x.col < c.grids[0].cols / 3,
    );
    final text = casePacks['normal']!.firstWhere(
      (String t) => topLeftObject(parseCase(t)),
    );
    final c = parseCase(text);
    final grid = c.grids[0];
    final kind = c.kinds.firstWhere(
      (ObjectKind k) => c.cells.any(
        (Cell x) =>
            x.kind >= 0 &&
            identical(c.kinds[x.kind], k) &&
            x.grid == 0 &&
            x.row < grid.rows / 3 &&
            x.col < grid.cols / 3,
      ),
    );
    final id = objectLinkOf(kind);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    final gridFinder = find.byKey(const ValueKey<String>('grid-0'));
    // Unzoomed, where the grid is laid out and how large.
    final size = tester.getSize(gridFinder);
    // Twice the size, about the window's top-left corner, as two fingers
    // would leave it.
    tester
        .state<ZoomViewState>(find.byType(ZoomView))
        .controller
        .value = Matrix4.identity()
      ..scaleByDouble(2, 2, 1, 1);
    await tester.pump();
    final words = tester
        .widgetList<ClueText>(find.byType(ClueText))
        .where((ClueText t) => t.onTerm != null);
    words.first.onTerm!(id);
    await tester.pumpAndSettle();
    final spot = tester.widget<ObjectSpotlight>(_spotlight);
    final origin = tester.getTopLeft(find.byType(CaseScreen));
    final window = tester.getRect(find.byType(ZoomView));
    // The grid's corner on the screen, zoomed: the test's own reading.
    final corner = tester.getTopLeft(gridFinder);
    final geometry = GridGeometry(c.grids[0], size, numbers: true);
    final want = <Rect>[
      for (final cell in objectSquares(c, id))
        if (c.cells[cell].grid == 0)
          () {
            final local = geometry.rectOf(c.cells[cell].row, c.cells[cell].col);
            return Rect.fromLTWH(
              corner.dx + 2 * local.left,
              corner.dy + 2 * local.top,
              2 * local.width,
              2 * local.height,
            );
          }(),
    ].where((Rect r) => r.overlaps(window)).map(window.intersect).toList();
    expect(want, isNotEmpty);
    final got = <Rect>[for (final r in spot.holes()) r.shift(origin)];
    expect(got, hasLength(want.length));
    for (final (int i, Rect r) in want.indexed) {
      expect(got[i].topLeft, within(distance: 0.01, from: r.topLeft));
      expect(got[i].bottomRight, within(distance: 0.01, from: r.bottomRight));
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-004 a long press on a door or a window lights it while '
      'its card is up (owner, 2026-12-13, 12.jpeg): one hole along its '
      'side, as long as its opening', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    // A case with a window on a square with no object.
    late String text;
    late CaseDef c;
    late int cell;
    Opening? window;
    for (final t in casePacks['easy']!) {
      final d = parseCase(t);
      for (final o in d.openings) {
        if (o.isDoor || d.cells[o.cell].kind >= 0 || d.grids.length > 1) {
          continue;
        }
        if (openingOfLongPress(d, o.cell) != o) continue;
        (text, c, cell, window) = (t, d, o.cell, o);
        break;
      }
      if (window != null) break;
    }
    expect(window, isNotNull);
    expect(openingLinkAt(c, cell), 'window');
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    expect(_spotlight, findsNothing);
    _grid(tester).onLongPressCell!(cell);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    final spot = tester.widget<ObjectSpotlight>(_spotlight);
    expect(spot.lit, isEmpty);
    final holes = spot.holes();
    expect(holes, hasLength(1));
    final side = gridOnScreen(tester, c, 0).$1.cell;
    final across = window!.side == Side.north || window.side == Side.south;
    final long = across ? holes.single.width : holes.single.height;
    final deep = across ? holes.single.height : holes.single.width;
    expect(long, closeTo(side * 24 / 64, 0.5));
    expect(deep, closeTo(side / 3, 0.5));
    Navigator.of(tester.element(find.byType(BottomSheet))).pop();
    await tester.pumpAndSettle();
    expect(_spotlight, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-004 a grid word of a statement (column N) lights its '
      'squares and its card shows only its text; from the Glossary the card '
      'keeps its small grid (owner, 2026-12-14)', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final texts = <String>[...casePacks['easy']!, ...casePacks['normal']!];
    late String text;
    late CaseDef c;
    late Clue clue;
    var p = -1;
    for (final t in texts) {
      final d = parseCase(t);
      final k = d.clues.indexWhere((Clue k) => k is Is && k.test is InCol);
      if (k < 0) continue;
      text = t;
      c = d;
      clue = d.clues[k];
      p = clue.subject!;
      break;
    }
    expect(p, greaterThanOrEqualTo(0));
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    final card = tester.widget<PersonCard>(
      find.byWidgetPredicate((Widget w) => w is PersonCard && w.p == p),
    );
    card.onStatementTerm!('rowcol', clue);
    await tester.pumpAndSettle();
    final spot = tester.widget<ObjectSpotlight>(_spotlight);
    final col = (clue as Is).test as InCol;
    expect(spot.lit, <int>{
      for (final x in c.cells)
        if (x.col == col.col) x.index,
    });
    final shown = tester.widget<TermCard>(find.byType(TermCard));
    expect(shown.picture, isFalse);
    expect(find.byType(TermPictureView), findsNothing);
    // The same card from the Glossary: its picture.
    expect(TermCard(termOf('rowcol')).picture, isTrue);
  });

  testWidgets('APP-UX-004 the word "window" of "in front of a window" lights '
      'every window and the squares in front of each, "door" every door and '
      'its squares; the card gone, nothing (owner, 2026-12-18)', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final door in <bool>[false, true]) {
      final id = door ? 'door' : 'window';
      late String text;
      late CaseDef c;
      Clue? clue;
      for (final t in <String>[
        ...casePacks['easy']!,
        ...casePacks['normal']!,
      ]) {
        final d = parseCase(t);
        if (d.grids.length > 1) continue;
        final k = d.clues.indexWhere(
          (Clue k) =>
              k is Is && k.test is FrontOf && (k.test as FrontOf).door == door,
        );
        if (k < 0) continue;
        (text, c, clue) = (t, d, d.clues[k]);
        break;
      }
      expect(clue, isNotNull, reason: id);
      final want = openingWordLit(c, clue!, id);
      expect(want.openings, isNotEmpty);
      expect(want.squares, isNotEmpty);
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey<String>(id),
          home: CaseScreen(pack: <String>[text], index: 0),
        ),
      );
      await tester.pumpAndSettle();
      final card = tester.widget<PersonCard>(
        find.byWidgetPredicate(
          (Widget w) => w is PersonCard && w.p == clue!.subject,
        ),
      );
      card.onStatementTerm!(id, clue);
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsOneWidget);
      final spot = tester.widget<ObjectSpotlight>(_spotlight);
      expect(spot.lit, want.squares, reason: id);
      // A hole per square and one along each opening.
      expect(
        spot.holes(),
        hasLength(want.squares.length + want.openings.length),
        reason: id,
      );
      expect(find.text(termOf(id).title), findsWidgets);
      Navigator.of(tester.element(find.byType(BottomSheet))).pop();
      await tester.pumpAndSettle();
      expect(_spotlight, findsNothing);
    }
    expect(tester.takeException(), isNull);
  });
}
