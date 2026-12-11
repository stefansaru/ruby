// A tap on a room's name on the grid opens the room's card and never
// places a piece, in every mode (owner, 2026-12-09, R15); when a rule keeps
// the selected piece out of the room, a note says that one line (R47;
// APP-UX-026, GEN-071). From 2026-12-05 to 2026-12-09 it said every rule's
// line, and the name of a room no rule spoke of was a tap on the square
// under it.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/taps.dart';

String? _note(WidgetTester tester) {
  final f = find.byKey(const ValueKey<String>('message'));
  if (f.evaluate().isEmpty) return null;
  return tester
      .widget<RichText>(
        find.descendant(of: f, matching: find.byType(RichText)).first,
      )
      .text
      .toPlainText();
}

/// Selects person [p] by a tap on their card, and brings the grid back.
Future<void> _select(WidgetTester tester, CaseDef c, int p) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pump();
  await tester.ensureVisible(find.byKey(const ValueKey<String>('grid-0')));
  await tester.pumpAndSettle();
}

/// Taps the tab of [tab] and checks the area's card opened and nobody
/// moved; then puts the card away.
Future<void> _tapTab(WidgetTester tester, CaseDef c, AreaTab tab) async {
  final grid = find.byKey(const ValueKey<String>('grid-0'));
  final (_, box) = gridOnScreen(tester, c, 0);
  final session = tester.widget<CaseGrid>(grid).session;
  final before = List<int>.of(session.pos);
  await tester.tapAt(box.topLeft + tab.box.center);
  await tester.pumpAndSettle();
  expect(
    find.byKey(ValueKey<String>('area-card-${tab.area}')),
    findsOneWidget,
    reason: tab.name,
  );
  expect(session.pos, before, reason: '${tab.name}: nobody placed');
  // The card away: a tap on the grey above it.
  await tester.tapAt(const Offset(200, 60));
  await tester.pumpAndSettle();
  expect(find.byKey(ValueKey<String>('area-card-${tab.area}')), findsNothing);
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() => Progress.setMode(Mode.detective));

  testWidgets('APP-UX-026 GEN-071 R47 a tap on the name of a barred room '
      'opens its card, places nobody, and says only the line that keeps the '
      'selected piece out; nothing for anyone else', (tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.christmas);

    // The first one-grid Christmas case with a barred room and someone the
    // rule does not keep out of it.
    const pack = christmasPackCases;
    var index = -1;
    for (var i = 0; i < pack.length && index < 0; i++) {
      final c = parseCase(pack[i]);
      // A rule that names a room: since the packs made again on 2026-12-11
      // (the stool in place of the chair) the first such case's first rule
      // may name objects only.
      if (c.grids.length != 1 ||
          !c.barred.any((b) => b.areas.isNotEmpty) ||
          c.liar) {
        continue;
      }
      final kept = <int>{for (final b in c.barred) ...b.people};
      if (kept.length < c.people.length - 1) index = i;
    }
    expect(index, greaterThanOrEqualTo(0));
    final c = parseCase(pack[index]);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();

    final (geometry, _) = gridOnScreen(tester, c, 0);
    final rule = c.barred.firstWhere((b) => b.areas.isNotEmpty);
    final barredTab = areaTabs(
      c,
      geometry,
      tinyFace,
    ).firstWhere((AreaTab t) => rule.areas.contains(t.area));
    final lines = barredHereLines(c, barredTab.area, Mode.christmas);
    expect(lines, isNotEmpty);

    // One the rule keeps out: that rule's line only.
    final kept = rule.people.first;
    await _select(tester, c, kept);
    await _tapTab(tester, c, barredTab);
    final said = _note(tester);
    expect(said, isNotNull);
    expect(lines, contains(said));
    expect(said, words.barredHere(c, rule, Mode.christmas));

    // One no rule keeps out of it: no note.
    final free = c.people.indexWhere(
      (Person x) =>
          !x.isSilent &&
          !c.barred.any(
            (b) =>
                b.areas.contains(barredTab.area) &&
                b.people.contains(c.people.indexOf(x)),
          ),
    );
    expect(free, greaterThanOrEqualTo(0));
    await _select(tester, c, free);
    await _tapTab(tester, c, barredTab);
    expect(_note(tester), isNull);
  });

  for (final mode in Mode.values) {
    testWidgets("APP-UX-026 R15 in ${mode.name} a tap on any room's name "
        'opens its card and never places the selected piece', (tester) async {
      tester.view.physicalSize = const Size(411, 914);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Progress.setMode(mode);
      final pack = packsFor(mode)['easy']!;
      final index = pack.indexWhere((String s) {
        final c = parseCase(s);
        return c.grids.length == 1 && !c.liar;
      });
      final c = parseCase(pack[index]);
      await tester.pumpWidget(
        MaterialApp(
          home: CaseScreen(pack: pack, index: index),
        ),
      );
      await tester.pumpAndSettle();
      await _select(tester, c, c.people.indexWhere((x) => !x.isSilent));
      final (geometry, _) = gridOnScreen(tester, c, 0);
      for (final tab in areaTabs(c, geometry, tinyFace)) {
        await _tapTab(tester, c, tab);
      }
    });
  }
}
