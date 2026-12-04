// Where a square of a case is on the screen, for a test that taps it.
//
// Asked of `GridGeometry`, the one class that knows (APP-UX-010): a test
// that worked a square out with a constant of its own would go on passing
// after the margin of the grid changed, tapping somewhere else.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/case_grid.dart';

/// The geometry of grid [g] of the case on screen, and where its box is.
(GridGeometry, Rect) gridOnScreen(WidgetTester tester, CaseDef c, int g) {
  final finder = find.byKey(ValueKey<String>('grid-$g'));
  final box = tester.getRect(finder);
  final shown = tester.widget<CaseGrid>(finder);
  return (GridGeometry(c.grids[g], box.size, numbers: shown.numbers), box);
}

/// The middle of square [cell] on the screen.
Offset squareCentre(WidgetTester tester, CaseDef c, int cell) {
  final x = c.cells[cell];
  final (geometry, box) = gridOnScreen(tester, c, x.grid);
  return box.topLeft + geometry.rectOf(x.row, x.col).center;
}

/// Taps square [cell] and pumps one frame.
Future<void> tapSquare(WidgetTester tester, CaseDef c, int cell) async {
  await tester.tapAt(squareCentre(tester, c, cell));
  await tester.pump();
}

/// The X button of the case bar (APP-GAM-017, 2026-12-04).
final Finder xButton = find.byKey(const ValueKey<String>('x-mode'));

/// Whether X mode is on, as the X button shows it.
bool xModeOn(WidgetTester tester) =>
    tester.widget<IconButton>(xButton).isSelected ?? false;

/// Turns X mode [on] or off with the X button, if it is not already.
Future<void> setXMode(WidgetTester tester, {required bool on}) async {
  if (xModeOn(tester) == on) return;
  await tester.tap(xButton);
  await tester.pumpAndSettle();
}

/// In X mode: puts a finger on [from], drags it over [over] one square at a
/// time at once (no press held first) and lifts it: a stroke of crosses.
Future<void> dragCrosses(
  WidgetTester tester,
  CaseDef c,
  int from,
  List<int> over,
) async {
  final finger = await tester.startGesture(squareCentre(tester, c, from));
  await tester.pump();
  for (final cell in over) {
    await finger.moveTo(squareCentre(tester, c, cell));
    await tester.pump();
  }
  await finger.up();
  await tester.pumpAndSettle();
}
