// The owner's rulings of 2026-12-09 on the case screen (N2, N3, R05, R09,
// R20, R45, R46): the solved card's stamp, the cards' lightbulb and head
// line, the landscape columns, the notice beside a hint, the X button, the
// tags over a lesson's dim. Pictures: `round9_shots_test.dart`.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_layout.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart' show nbsp;
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/saved_boards.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

void _screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
}

Future<CaseDef> _open(WidgetTester tester, List<String> pack, int i) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: themeFor(lookFor(Progress.mode.value, Art.loaded.value)),
      home: CaseScreen(pack: pack, index: i),
    ),
  );
  await tester.pumpAndSettle();
  return _grid(tester).session.c;
}

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

const Size _upright = Size(412, 915);
const Size _side = Size(915, 412);

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() => Progress.setMode(Mode.detective));

  testWidgets("APP-UX-033 R09 in landscape the grids' column is as wide as "
      'the grids, the cards have the rest; upright as before', (tester) async {
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    final pack = packsFor(Mode.detective)['normal']!;
    _screen(tester, _side);
    final c = await _open(tester, pack, 0);
    final grid = tester.getRect(find.byKey(const ValueKey<String>('grid-0')));
    final card = tester.getRect(
      find.byKey(ValueKey<String>('person-${c.people.first.id}')),
    );
    // The cards start just past the grid: its padding, the list's.
    expect(card.left - grid.right, inInclusiveRange(0, 40));
    expect(card.width, greaterThan(_side.width * 0.4));
    expect(
      landscapeGridsWidth(c, const Size(800, 400), numbers: true),
      lessThan(800 * 0.6),
    );
    // Never more than three fifths.
    expect(
      landscapeGridsWidth(c, const Size(500, 2000), numbers: true),
      500 * 0.6,
    );
  });

  testWidgets('APP-UX-033 R05 in landscape no notice beside an open hint; '
      'upright it stays', (tester) async {
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    final pack = packsFor(Mode.detective)['normal']!;
    final i = pack.indexWhere((String s) {
      final c = parseCase(s);
      return c.grids.length == 1 && c.cells.any((x) => !c.canOccupy(x.index));
    });
    for (final size in <Size>[_side, _upright]) {
      _screen(tester, size);
      final c = await _open(tester, pack, i);
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      // A blocked square: the notice "Nobody can stand there.".
      final blocked = c.cells.firstWhere((x) => !c.canOccupy(x.index)).index;
      await tapSquare(tester, c, blocked);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey<String>('hint-bar')), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('message')),
        size == _side ? findsNothing : findsOneWidget,
        reason: '$size',
      );
    }
  });

  testWidgets('APP-UX-033 N2 no "Case solved" stamp in landscape; upright it '
      'is there', (tester) async {
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final pack = packsFor(Mode.detective)['easy']!;
    for (final size in <Size>[_side, _upright]) {
      _screen(tester, size);
      // The same case from an empty board each time (APP-GAM-012).
      SavedBoards.init(MemoryStore());
      final c = await _open(tester, pack, 0);
      final session = _grid(tester).session;
      final last = c.people.length - 1;
      for (var p = 0; p < last; p++) {
        session.place(p, c.solution![p]);
      }
      session.select(last);
      await tapSquare(tester, c, c.solution![last]);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey<String>('solved-next')), findsOneWidget);
      expect(
        find.byType(SolvedStamp),
        size == _side ? findsNothing : findsOneWidget,
        reason: '$size',
      );
    }
  });

  testWidgets("APP-UX-029 N3 R46 the card's lightbulb under the head, upright "
      'and on the side; the head line never broken in its square', (
    tester,
  ) async {
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    final pack = packsFor(Mode.detective)['normal']!;
    for (final size in <Size>[_upright, _side]) {
      _screen(tester, size);
      // The same case from an empty board each time (APP-GAM-012).
      SavedBoards.init(MemoryStore());
      final c = await _open(tester, pack, 0);
      // Someone with a statement to ask for: their card has the bulb.
      final p = Iterable<int>.generate(c.people.length).firstWhere(
        (int q) =>
            !c.people[q].isSilent &&
            _grid(tester).session.extrasOf(q).isNotEmpty,
      );
      final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      final bulb = find.descendant(
        of: card,
        matching: find.byTooltip(words.moreButton),
      );
      expect(bulb, findsOneWidget, reason: '$size');
      final box = tester.getRect(card);
      final at = tester.getRect(bulb);
      // In the head's column on the left, under the 68-pixel head.
      expect(at.right, lessThan(box.left + 12 + cardPieceSize + 12));
      expect(at.top, greaterThan(box.top + cardPieceSize / 2));
      // The words reach the card's right side.
      final words_ = find.descendant(of: card, matching: find.byType(RichText));
      var right = 0.0;
      for (final e in words_.evaluate()) {
        final r = tester.getRect(find.byWidget(e.widget));
        if (r.right > right) right = r.right;
      }
      expect(right, greaterThan(box.right - 40), reason: '$size');
      // Placed: "· column 1, row 1" with no-break spaces.
      final session = _grid(tester).session;
      session.select(p);
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
      final head = find.descendant(
        of: find.byKey(ValueKey<String>('person-${c.people[p].id}')),
        matching: find.textContaining('·'),
      );
      expect(head, findsOneWidget);
      final text = tester.widget<Text>(head).data!;
      final square = words.square(c, c.solution![p]);
      expect(text, contains('$nbsp$nbsp·'));
      expect(text, contains(square.replaceAll(' ', nbsp)));
      expect(text, isNot(contains(' ·')));
    }
  });

  testWidgets('APP-GAM-017 R20 the X button shows the pressed panel while X '
      'mode is on, and keeps its size', (tester) async {
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    _screen(tester, _upright);
    await _open(tester, packsFor(Mode.detective)['easy']!, 0);
    final pressed = find.byKey(const ValueKey<String>('x-mode-pressed'));
    final off = tester.getSize(xButton);
    expect(pressed, findsNothing);
    await setXMode(tester, on: true);
    expect(pressed, findsOneWidget);
    expect(tester.getSize(xButton), off);
    expect(
      find.descendant(of: pressed, matching: find.byType(CustomPaint)),
      findsWidgets,
    );
    await setXMode(tester, on: false);
    expect(pressed, findsNothing);
  });

  testWidgets('APP-UX-008 R45 in a lesson the tags lie over the dim and the '
      'lit outline: one clear box per area', (tester) async {
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    _screen(tester, _upright);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen.lesson(lessons: lessonsFor(Mode.detective), index: 2),
      ),
    );
    await tester.pumpAndSettle();
    final c = _grid(tester).session.c;
    final overlay = tester.widget<WalkthroughOverlay>(
      find.byType(WalkthroughOverlay),
    );
    expect(overlay.tags, hasLength(c.areas.length));
    final grid = tester.getRect(find.byKey(const ValueKey<String>('grid-0')));
    for (final tag in overlay.tags) {
      expect(grid.inflate(1).contains(tag.topLeft), isTrue);
    }
  });
}
