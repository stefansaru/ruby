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
