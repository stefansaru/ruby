// On a case with two grids of one shape, the grids stand edge to edge and
// the row numbers between them are shown once (owner, 2026-12-02;
// APP-UX-010).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-010 two grids of one shape meet, and only the left one '
      'numbers the rows between them; with the numbers off, nothing is '
      'joined', (tester) async {
    late List<String> pack;
    var index = -1;
    for (final p in casePacks.values) {
      index = p.indexWhere((String t) {
        final c = parseCase(t);
        return c.grids.length == 2 &&
            c.grids[0].rows == c.grids[1].rows &&
            c.grids[0].cols == c.grids[1].cols;
      });
      if (index >= 0) {
        pack = p;
        break;
      }
    }
    expect(index, greaterThanOrEqualTo(0), reason: 'a pack has such a case');
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();
    CaseGrid grid(int g) =>
        tester.widget<CaseGrid>(find.byKey(ValueKey<String>('grid-$g')));
    Rect box(int g) => tester.getRect(find.byKey(ValueKey<String>('grid-$g')));
    expect(grid(0).joined, Side.east);
    expect(grid(1).joined, Side.west);
    expect(box(0).right, closeTo(box(1).left, 0.5));

    // The numbers off: no margin, no numbers, nothing to share.
    Progress.setGridNumbers(value: false);
    await tester.pumpAndSettle();
    expect(grid(0).joined, isNull);
    expect(grid(1).joined, isNull);
  });
}
