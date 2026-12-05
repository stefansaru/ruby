// Every case is open (owner ruling 2026-12-01, "All open"; APP-GAM-009):
// no case waits for the one before it. Proposed by the requirements audit
// of 2026-12-01.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/motion.dart';

import '../support/doors.dart';

/// The list of cases on screen: the one whose rows are the cases of
/// [pack].
ListView _listOf(WidgetTester tester, List<String> pack) =>
    tester.widgetList<ListView>(find.byType(ListView)).firstWhere((ListView v) {
      final d = v.childrenDelegate;
      return d is SliverChildBuilderDelegate && d.childCount == pack.length;
    });

Future<void> _everyCaseOpens(
  WidgetTester tester,
  Map<String, List<String>> packs,
) async {
  await tester.pumpWidget(const DetectiveSudokuApp());
  await tester.pumpAndSettle();
  await openDoor(tester, Progress.mode.value);
  for (final tier in Tier.values) {
    final pack = packs[tier.name];
    if (pack == null || pack.isEmpty) continue;
    await tester.tap(find.text(tierLabel(tier)).first);
    await tester.pumpAndSettle();
    final list = _listOf(tester, pack);
    final rows = list.childrenDelegate as SliverChildBuilderDelegate;
    final context = tester.element(find.byWidget(list));
    // Every row, built as the list builds it, answers a tap, whatever
    // has been solved (nothing, here).
    for (var i = 0; i < pack.length; i++) {
      // Inside the wrapper that slides it in (APP-UX-020).
      final built = rows.builder(context, i)!;
      final row = (built is SlideInRow ? built.child : built) as ListTile;
      expect(row.enabled, isTrue, reason: '${tier.name} $i');
      expect(row.onTap, isNotNull, reason: '${tier.name} $i');
    }
    // And the last one, which no order of play reaches first, opens.
    // The row by its case: no titles since 2026-12-05 (APP-UX-025).
    final last = find.byKey(ValueKey<String>(readHeader(pack.last).id));
    await tester.scrollUntilVisible(
      last,
      2000,
      scrollable: find.descendant(
        of: find.byWidget(list),
        matching: find.byType(Scrollable),
      ),
    );
    // scrollUntilVisible ends with a jump that is not laid out yet: without
    // this pump the tap lands where the row was, which can be under the
    // "Generate" bar (a real case made in an isolate, a spinner that never
    // settles under the test clock).
    await tester.pumpAndSettle();
    await tester.tap(last);
    await tester.pumpAndSettle();
    final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(screen.index, pack.length - 1, reason: tier.name);
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
    await tester.pumpAndSettle();
  }
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-009 every case of every pack can be opened from the '
      'list', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await _everyCaseOpens(tester, casePacks);
  });

  testWidgets('APP-GAM-009 every case of the Christmas pack can be opened '
      'from the list', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.christmas);
    await _everyCaseOpens(tester, christmasPacks);
  });
}
