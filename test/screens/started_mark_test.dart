// A case left half done shows in its list "a pulsating hourglass over a
// question mark" in the place of the found icon; a solved case keeps the
// found icon (owner, 2026-12-13; APP-GAM-012). Under reduced motion the
// mark stands still.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/screens/app_theme.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/recent.dart';
import 'package:ruby/services/saved_boards.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/taps.dart';

final Finder mark = find.byKey(const ValueKey<String>('started-mark'));
final Finder lastMark = find.byKey(const ValueKey<String>('last-mark'));

double scaleOf(WidgetTester tester) => tester
    .widget<Transform>(
      find.descendant(of: mark, matching: find.byType(Transform)).first,
    )
    .transform
    .entry(0, 0);

Future<void> pumpList(WidgetTester tester, {bool still = false}) async {
  tester.view.physicalSize = const Size(411, 914);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: themeFor(),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still),
        child: child!,
      ),
      home: const ModeListScreen(mode: Mode.detective),
    ),
  );
  // No pumpAndSettle: the mark pulses for ever.
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-012 a started case shows the pulsing hourglass mark in '
      'its row; a solved one its find; one never opened nothing', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    Progress.setMode(Mode.detective);
    final pack = packsFor(Mode.detective)['easy']!;
    final started = readHeader(pack[0]);
    final solved = readHeader(pack[1]);
    final both = readHeader(pack[2]);
    for (final id in <String>[started.id, both.id]) {
      SavedBoards.write(
        SavedBoards.keyOf(mode: Mode.detective, id: id),
        'board',
      );
    }
    Progress.markSolved(solved.id);
    Progress.markSolved(both.id);
    await pumpList(tester);
    Finder inRow(String id, Finder f) =>
        find.descendant(of: find.byKey(ValueKey<String>(id)), matching: f);
    expect(inRow(started.id, mark), findsOneWidget);
    expect(mark, findsOneWidget, reason: 'only the started, unsolved case');
    final icon = tester.widget<UiIcon>(inRow(started.id, find.byType(UiIcon)));
    expect(icon.name, UiArt.markStarted);
    expect(Art.loaded.value!.ui_(UiArt.markStarted), isNotNull);
    // A solved case keeps its find, even with a board kept.
    expect(
      inRow(
        both.id,
        find.byWidgetPredicate((w) => '${w.key}'.contains('found-')),
      ),
      findsOneWidget,
    );
    // It pulses: its size changes over a breath.
    final sizes = <double>{};
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
      sizes.add(double.parse(scaleOf(tester).toStringAsFixed(3)));
    }
    expect(sizes.length, greaterThan(2));
    expect(sizes.every((s) => s >= 0.879 && s <= 1.001), isTrue);
    // Forgotten (solved or started again): the mark goes.
    SavedBoards.clear(SavedBoards.keyOf(mode: Mode.detective, id: started.id));
    await tester.pump();
    expect(mark, findsNothing);
  });

  testWidgets('APP-GAM-012 under reduced motion the mark stands still at its '
      'full size', (tester) async {
    Progress.setMode(Mode.detective);
    final pack = packsFor(Mode.detective)['easy']!;
    SavedBoards.write(
      SavedBoards.keyOf(mode: Mode.detective, id: readHeader(pack[0]).id),
      'board',
    );
    await pumpList(tester, still: true);
    expect(mark, findsOneWidget);
    final sizes = <double>{};
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 250));
      sizes.add(scaleOf(tester));
    }
    expect(sizes, <double>{1});
  });

  testWidgets('APP-GAM-012 back from a case left half done, its row shows the '
      'magnifying glass over the question mark at once (owner, 2026-12-15: '
      '"the most recent played game should show" it; 2026-12-16)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    Progress.setMode(Mode.detective);
    final pack = packsFor(Mode.detective)['easy']!;
    final c = parseCase(pack[0]);
    await pumpList(tester);
    await tester.tap(find.byKey(ValueKey<String>(c.id)));
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    // One person on a free square, then back.
    final free = c.cells.firstWhere((Cell x) => c.canOccupy(x.index));
    await tapSquare(tester, c, free.index);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pageBack();
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(
      SavedBoards.has(SavedBoards.keyOf(mode: Mode.detective, id: c.id)),
      isTrue,
      reason: 'the board was kept',
    );
    expect(
      find.descendant(
        of: find.byKey(ValueKey<String>(c.id)),
        matching: lastMark,
      ),
      findsOneWidget,
    );
    final icon = tester.widget<UiIcon>(
      find.descendant(of: lastMark, matching: find.byType(UiIcon)),
    );
    expect(icon.name, UiArt.markLast);
    expect(Art.loaded.value!.ui_(UiArt.markLast), isNotNull);
  });

  testWidgets('APP-GAM-012 only the case played last shows the pulsing '
      'magnifying glass; other cases left half done keep the hourglass '
      '(owner, 2026-12-16: "only the last played")', (tester) async {
    Progress.setMode(Mode.detective);
    final pack = packsFor(Mode.detective)['easy']!;
    final older = parseCase(pack[0]);
    final newer = parseCase(pack[1]);
    for (final c in <CaseDef>[older, newer]) {
      SavedBoards.write(
        SavedBoards.keyOf(mode: Mode.detective, id: c.id),
        'board',
      );
      Recent.note(c, pack[0], Mode.detective);
    }
    await pumpList(tester);
    Finder inRow(String id, Finder f) =>
        find.descendant(of: find.byKey(ValueKey<String>(id)), matching: f);
    expect(inRow(newer.id, lastMark), findsOneWidget);
    expect(inRow(older.id, mark), findsOneWidget);
    expect(lastMark, findsOneWidget);
    // It pulses as the hourglass does.
    final sizes = <double>{};
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
      sizes.add(
        tester
            .widget<Transform>(
              find
                  .descendant(of: lastMark, matching: find.byType(Transform))
                  .first,
            )
            .transform
            .entry(0, 0),
      );
    }
    expect(sizes.length, greaterThan(2));
    // The older one played again: the glass moves to it.
    Recent.note(older, pack[0], Mode.detective);
    await tester.pump();
    expect(inRow(older.id, lastMark), findsOneWidget);
    expect(inRow(newer.id, mark), findsOneWidget);
    // Solved, the last case shows its find, and no glass is left.
    Progress.markSolved(older.id);
    await tester.pump();
    expect(lastMark, findsNothing);
  });

  testWidgets('APP-UX-042 a case opened and left without a move is not '
      'played: Recent stays as it was and the glass stays on the case played '
      'last; a first move puts it first and moves the glass (owner, '
      '2026-12-16, audit F1: "Only after a move")', (tester) async {
    Progress.setMode(Mode.detective);
    final pack = packsFor(Mode.detective)['easy']!;
    final before = parseCase(pack[0]);
    final other = parseCase(pack[1]);
    SavedBoards.write(
      SavedBoards.keyOf(mode: Mode.detective, id: before.id),
      'board',
    );
    Recent.note(before, pack[0], Mode.detective);
    await pumpList(tester);
    Finder inRow(String id, Finder f) =>
        find.descendant(of: find.byKey(ValueKey<String>(id)), matching: f);
    Future<void> wait([int tenths = 20]) async {
      for (var i = 0; i < tenths; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    // Opened, looked at, left.
    await tester.tap(find.byKey(ValueKey<String>(other.id)));
    await wait(30);
    await tester.pageBack();
    await wait();
    expect(Recent.cases.value.map((RecentCase r) => r.id), <String>[before.id]);
    expect(inRow(before.id, lastMark), findsOneWidget);
    // Opened again, one person placed, left.
    await tester.tap(find.byKey(ValueKey<String>(other.id)));
    await wait(30);
    final free = other.cells.firstWhere((Cell x) => other.canOccupy(x.index));
    await tapSquare(tester, other, free.index);
    await wait(10);
    expect(Recent.cases.value.first.id, other.id, reason: 'at the move');
    await tester.pageBack();
    await wait();
    expect(Recent.cases.value.map((RecentCase r) => r.id), <String>[
      other.id,
      before.id,
    ]);
    expect(inRow(other.id, lastMark), findsOneWidget);
    expect(inRow(before.id, mark), findsOneWidget);
  });
}
