// The numbers round the grid and their switch in the menu (APP-UX-010):
// where the squares are with the numbers on and off, that a tap lands on
// the square it is drawn on either way, and that the choice is kept.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart' show nbsp, unbroken;
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/taps.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-010 the switch is on at first, saved and restored', () {
    final store = MemoryStore();
    Progress.init(store);
    expect(Progress.gridNumbers.value, isTrue);
    Progress.setGridNumbers(value: false);
    expect(store.read('grid_numbers'), 'off');
    Progress.init(store);
    expect(Progress.gridNumbers.value, isFalse);
    Progress.setGridNumbers(value: true);
    Progress.init(store);
    expect(Progress.gridNumbers.value, isTrue);
    // Anything unreadable is "on".
    store.write('grid_numbers', '???');
    Progress.init(store);
    expect(Progress.gridNumbers.value, isTrue);
  });

  test('APP-UX-010 the geometry: a narrow margin on four sides with the '
      'numbers, none without, and every point of a square is that square', () {
    final c = parseCase(casePacks['easy']!.first);
    final grid = c.grids.first;
    for (final size in <Size>[
      const Size(344, 344),
      const Size(300, 420),
      const Size(420, 300),
      const Size(700, 700),
    ]) {
      final on = GridGeometry(grid, size);
      final off = GridGeometry(grid, size, numbers: false);
      // A quarter of a square (APP-UX-019), the same on every side.
      expect(on.margin, closeTo(on.cell * on.edge, 0.001));
      expect(on.margin, lessThanOrEqualTo(on.cell * 0.255 + 0.001));
      expect(on.size.width, closeTo(2 * on.margin + grid.cols * on.cell, 0.01));
      expect(
        on.size.height,
        closeTo(2 * on.margin + grid.rows * on.cell, 0.01),
      );
      expect(on.size.width, lessThanOrEqualTo(size.width + 0.01));
      expect(on.size.height, lessThanOrEqualTo(size.height + 0.01));
      // Without numbers the grid starts at the corner and is larger.
      expect(off.margin, 0);
      expect(off.rectOf(0, 0).topLeft, Offset.zero);
      expect(off.cell, greaterThan(on.cell));
      for (final g in <GridGeometry>[on, off]) {
        // A geometry made from its own size is the same geometry: a test
        // or a walkthrough that measures the widget finds the squares.
        final again = GridGeometry(grid, g.size, numbers: g.numbers);
        expect(again.cell, closeTo(g.cell, 0.001));
        for (final x in c.cells) {
          final rect = g.rectOf(x.row, x.col);
          expect(g.cellAt(rect.center), x.index);
          expect(g.cellAt(rect.topLeft + const Offset(0.5, 0.5)), x.index);
          expect(g.cellAt(rect.bottomRight - const Offset(0.5, 0.5)), x.index);
        }
        // The margins are no square, on any side.
        final m = g.margin;
        if (m > 0) {
          expect(g.cellAt(Offset(m / 2, g.size.height / 2)), -1);
          expect(g.cellAt(Offset(g.size.width / 2, m / 2)), -1);
          expect(g.cellAt(Offset(g.size.width - m / 2, g.size.height / 2)), -1);
          expect(g.cellAt(Offset(g.size.width / 2, g.size.height - m / 2)), -1);
        }
      }
    }
  });

  test('APP-UX-010 on a small phone a grid of twelve keeps a margin a '
      'number can be read in', () {
    final c = parseCase(
      casePacks['huge']!.firstWhere((String t) {
        final sizes = readHeader(t).sizes;
        return sizes.length == 1 && sizes.first == (12, 12);
      }),
    );
    final g = GridGeometry(c.grids.first, const Size(304, 304));
    expect(g.margin, GridGeometry.minMargin);
    expect(g.size.width, closeTo(304, 0.01));
    expect(GridGeometry(c.grids.first, g.size).cell, closeTo(g.cell, 0.001));
  });

  testWidgets('APP-UX-010 "Grid numbers" in the menu takes the numbers and '
      'the margin away at once, taps still land on their squares, and the '
      'glossary follows', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pack = casePacks['easy']!;
    // The first Easy case whose top-left square is bare floor one can
    // stand on, in an area at least two squares wide on the top row: the
    // tap low on the very corner then names the square (an object there
    // would open its card instead, and an area's tab that does not fit on
    // one square moves down the area and takes the tap, APP-UX-008; the
    // packs change).
    final index = pack.indexWhere((String text) {
      final c = parseCase(text);
      final first = c.grids.first.cellAt[0][0];
      final next = c.grids.first.cellAt[0][1];
      return first >= 0 &&
          c.canOccupy(first) &&
          c.cells[first].kind < 0 &&
          next >= 0 &&
          c.cells[next].area == c.cells[first].area;
    });
    expect(index, greaterThanOrEqualTo(0));
    final c = parseCase(pack[index]);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();
    final grid = find.byKey(const ValueKey<String>('grid-0'));
    expect(tester.widget<CaseGrid>(grid).numbers, isTrue);
    final wide = tester.getSize(grid);
    final (withNumbers, _) = gridOnScreen(tester, c, 0);
    expect(withNumbers.margin, greaterThan(0));

    Future<void> toggle() async {
      await tester.tap(find.byType(AppMenu));
      await tester.pumpAndSettle();
      await tester.tap(find.text(words.gridNumbersLabel), warnIfMissed: false);
      await tester.pumpAndSettle();
    }

    await toggle();
    expect(Progress.gridNumbers.value, isFalse);
    expect(tester.widget<CaseGrid>(grid).numbers, isFalse);
    final (bare, box) = gridOnScreen(tester, c, 0);
    expect(bare.margin, 0);
    // The squares are larger: the grid uses the room the margin had.
    expect(bare.cell, greaterThan(withNumbers.cell));
    expect(tester.getSize(grid).width, closeTo(wide.width, 0.01));
    // The very corner of the widget is the first square now.
    final first = c.grids.first.cellAt[0][0];
    if (c.canOccupy(first)) {
      // Low in the corner square: its top band may hold the first area's
      // name, and a tap there opens the area's card (APP-UX-026). Away from
      // its edges too, where a window or a door of the outline may stand
      // (every room has its windows since 2026-12-10, GEN-087).
      final low = box.topLeft + Offset(bare.cell / 2, bare.cell * 0.7);
      await tester.tapAt(low);
      await tester.pumpAndSettle();
      expect(
        find.textContaining('$nbsp$nbsp·  ${unbroken('column 1, row 1')}'),
        findsOneWidget,
      );
      await tester.tapAt(low);
      await tester.pumpAndSettle();
    }
    // Everybody placed by taps on their squares: the case is solved.
    for (var p = 0; p < c.people.length; p++) {
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }
    expect(find.byType(SolvedCard), findsOneWidget);

    // The glossary's pictures have no numbers either, but for the one
    // that explains them.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    await tester.tap(find.text(words.glossaryLabel));
    await tester.pumpAndSettle();
    final pictures = tester
        .widgetList<TermPictureView>(find.byType(TermPictureView))
        .toList();
    expect(pictures, isNotEmpty);
    expect(pictures.first.picture.c.id, isNotEmpty);
    expect(pictures.first.numbers, isTrue, reason: 'Row and column');
    for (final picture in pictures.skip(1)) {
      expect(picture.numbers, isFalse);
    }
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();

    await toggle();
    expect(Progress.gridNumbers.value, isTrue);
    expect(tester.widget<CaseGrid>(grid).numbers, isTrue);
    expect(tester.takeException(), isNull);
  });
}
