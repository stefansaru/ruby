// A tap on a room's name on the grid says who a rule of the case keeps out
// of it (owner, 2026-12-05, "Tap a room's name"; APP-UX-026, GEN-071); the
// name of a room no rule speaks of keeps the tap of the square under it.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/taps.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-026 GEN-071 a tap on the name of a barred room shows '
      'its lines and places nobody; a tap on the name of another room is a '
      'tap on the square under it, as before', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.christmas);
    addTearDown(() => Progress.setMode(Mode.detective));

    // The first one-grid Christmas case with a barred room and a free one.
    const pack = christmasPackCases;
    var index = -1;
    for (var i = 0; i < pack.length && index < 0; i++) {
      final c = parseCase(pack[i]);
      if (c.grids.length != 1 || c.barred.isEmpty || c.liar) continue;
      final barred = <int>{for (final b in c.barred) ...b.areas};
      if (barred.length < c.areas.length) index = i;
    }
    expect(index, greaterThanOrEqualTo(0));
    final c = parseCase(pack[index]);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();

    final grid = find.byKey(const ValueKey<String>('grid-0'));
    final (geometry, box) = gridOnScreen(tester, c, 0);
    final tabs = areaTabs(c, geometry, tinyFace);
    final barredTab = tabs.firstWhere(
      (AreaTab t) => barredHereLines(c, t.area, Mode.christmas).isNotEmpty,
    );
    final freeTab = tabs.firstWhere((AreaTab t) {
      if (barredHereLines(c, t.area, Mode.christmas).isNotEmpty) return false;
      final under = geometry.cellAt(t.box.center);
      return under >= 0 && c.canOccupy(under);
    });
    CaseGrid shown() => tester.widget<CaseGrid>(grid);
    String? note() {
      final f = find.byKey(const ValueKey<String>('message'));
      if (f.evaluate().isEmpty) return null;
      return tester
          .widget<RichText>(
            find.descendant(of: f, matching: find.byType(RichText)).first,
          )
          .text
          .toPlainText();
    }

    // Somebody chosen, so that a tap on a square would place them.
    final p = c.people.indexWhere((Person x) => !x.isSilent);
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await tester.pump();
    await tester.ensureVisible(grid);
    await tester.pumpAndSettle();
    expect(shown().session.selected, p);
    expect(note(), isNull);

    // The barred room's name: its lines, and nobody placed.
    final before = List<int>.of(shown().session.pos);
    await tester.tapAt(box.topLeft + barredTab.box.center);
    await tester.pumpAndSettle();
    final lines = barredHereLines(c, barredTab.area, Mode.christmas);
    expect(lines, isNotEmpty);
    for (final line in lines) {
      expect(<String>[
        'No reindeer can be here.',
        'Frosty cannot be here.',
      ], contains(line));
    }
    expect(note(), lines.join('\n'));
    expect(shown().session.pos, before);

    // Another room's name: the square under it, as before.
    final under = geometry.cellAt(freeTab.box.center);
    await tester.tapAt(box.topLeft + freeTab.box.center);
    await tester.pumpAndSettle();
    expect(shown().session.pos[p], under);
  });
}
