// The magnifying glass over the last square (APP-GAM-016): it pops in
// after five seconds in which nobody touches the screen, only when the
// session names a last square; any touch takes it away, heard as
// magnifier_out; putting the last piece on that square lets it go at once
// (the grid keeps a glass over the find of the solved board), and the
// piece then pulses. Also the two places that take their drawing from the art of
// the screens when there is one (`UiArt`).
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/piece.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/taps.dart';

/// A small case whose people fill its one grid: the board leaves exactly
/// one square for the last piece.
(List<String>, CaseDef) _case() {
  for (final pack in casePacks.values) {
    for (final text in pack) {
      final c = parseCase(text);
      if (c.grids.length != 1 || c.grids.first.cols > 5 || c.liar) continue;
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        if (p != c.silent) s.place(p, c.solution![p]);
      }
      if (s.lastSquare >= 0) return (<String>[text], c);
    }
  }
  throw StateError('no such case');
}

Future<void> _open(
  WidgetTester tester,
  List<String> pack, {
  bool reduced = false,
}) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      builder: (BuildContext context, Widget? child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
        child: child!,
      ),
      home: CaseScreen(pack: pack, index: 0),
    ),
  );
  await tester.pumpAndSettle();
}

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

Future<void> _place(WidgetTester tester, CaseDef c, int p, int cell) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pump();
  await tapSquare(tester, c, cell);
  await tester.pump();
}

/// Everybody but the silent one on their square.
Future<void> _allButLast(WidgetTester tester, CaseDef c) async {
  for (var p = 0; p < c.people.length; p++) {
    if (p != c.silent) await _place(tester, c, p, c.solution![p]);
  }
}

const Duration _second = Duration(seconds: 1);

/// A player that only writes down the effects it is asked for.
class _Heard implements SoundPlayer {
  final List<Sfx> effects = <Sfx>[];

  @override
  Future<void> play(String path, {double volume = 1}) async {
    effects.add(
      Sfx.values.firstWhere((Sfx s) => path == '${Sounds.folder}${s.file}.wav'),
    );
  }
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-GAM-016 the glass pops in over the last square after '
      'five seconds without a touch, not before, and a touch takes it away '
      'and starts the wait again', (tester) async {
    final (pack, c) = _case();
    final last = c.solution![c.silent];
    await _open(tester, pack);
    // Nothing to show while more than one piece waits, however long.
    await tester.pump(const Duration(seconds: 8));
    expect(_grid(tester).glass, -1);

    await _allButLast(tester, c);
    expect(_grid(tester).glass, -1);
    await tester.pump(const Duration(seconds: 4));
    expect(_grid(tester).glass, -1, reason: 'four seconds are not five');
    await tester.pump(const Duration(milliseconds: 1100));
    expect(_grid(tester).glass, last);
    // It pops: from nothing, past its size, to its size.
    final pop = _grid(tester).glassPop!;
    expect(pop.value, lessThan(0.5));
    var most = 0.0;
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      if (pop.value > most) most = pop.value;
    }
    expect(most, greaterThan(1), reason: 'a little overshoot');
    await tester.pumpAndSettle();
    expect(pop.value, 1);

    // Scrolling the cards is a touch: gone, and back five seconds later.
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -40));
    await tester.pump();
    expect(_grid(tester).glass, -1);
    await tester.pump(const Duration(seconds: 4));
    expect(_grid(tester).glass, -1);
    await tester.pump(const Duration(milliseconds: 1100));
    expect(_grid(tester).glass, last);
    await tester.pumpAndSettle();

    // A hint opens: the glass goes and stays away while the hint is open.
    await tester.tap(find.byTooltip('Hint'));
    await tester.pump();
    expect(_grid(tester).glass, -1);
    await tester.pump(const Duration(seconds: 7));
    expect(_grid(tester).glass, -1);
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 5100));
    expect(_grid(tester).glass, last);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-016 the glass the player sends away by acting is '
      'heard going, magnifier_out (owner, 2026-12-03: "Find a use for it"); '
      'the glass of the find is not', (tester) async {
    final heard = _Heard();
    Sounds.player = heard;
    await Sounds.load(
      assets: <String>[
        for (final sfx in Sfx.values) '${Sounds.folder}${sfx.file}.wav',
      ],
    );
    addTearDown(Sounds.reset);
    final (pack, c) = _case();
    final last = c.solution![c.silent];
    await _open(tester, pack);
    await _allButLast(tester, c);
    expect(heard.effects, isNot(contains(Sfx.magnifierOut)));
    await tester.pump(const Duration(milliseconds: 5100));
    await tester.pumpAndSettle();
    expect(_grid(tester).glass, last);
    expect(heard.effects.last, Sfx.magnifierPop);

    // Scrolling the cards: the glass goes, and is heard going, once.
    heard.effects.clear();
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -40));
    await tester.pump();
    expect(_grid(tester).glass, -1);
    expect(heard.effects, <Sfx>[Sfx.magnifierOut]);
    // Nothing to send away: no sound for a touch without the glass.
    heard.effects.clear();
    await tester.drag(find.byType(Scrollable).last, const Offset(0, 40));
    await tester.pump();
    expect(heard.effects, isNot(contains(Sfx.magnifierOut)));

    // The lamp sends it away too.
    await tester.pump(const Duration(milliseconds: 5100));
    await tester.pumpAndSettle();
    expect(_grid(tester).glass, last);
    heard.effects.clear();
    await tester.tap(find.byTooltip('Hint'));
    await tester.pump();
    expect(_grid(tester).glass, -1);
    expect(heard.effects, contains(Sfx.magnifierOut));
    await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
    await tester.pump();

    // The last piece put on the square under the glass: the glass of the
    // wait goes without its sound; the find and the solved case are heard.
    await tester.pump(const Duration(milliseconds: 5100));
    await tester.pumpAndSettle();
    expect(_grid(tester).glass, last);
    heard.effects.clear();
    await tapSquare(tester, c, last);
    await tester.pump();
    expect(_grid(tester).session.solved, isTrue);
    expect(heard.effects, contains(Sfx.targetFound));
    expect(heard.effects, isNot(contains(Sfx.magnifierOut)));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-016 with a mistake on the board the glass does not '
      'appear', (tester) async {
    final (pack, c) = _case();
    final answer = c.solution!;
    await _open(tester, pack);
    // Two suspects on each other's squares, the rest right: one piece
    // waits, but something is wrong.
    for (var p = 0; p < c.people.length; p++) {
      if (p == c.silent) continue;
      await _place(tester, c, p, answer[p < 2 ? 1 - p : p]);
    }
    await tester.pump(const Duration(seconds: 12));
    expect(_grid(tester).glass, -1);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-016 the last piece put on the square under the '
      'glass: the screen lets the glass go without popping it out (the grid '
      'keeps one over the find, problem 46) and the piece pulses slowly, '
      'for a while and not for ever', (tester) async {
    final (pack, c) = _case();
    final last = c.solution![c.silent];
    await _open(tester, pack);
    await _allButLast(tester, c);
    await tester.pump(const Duration(milliseconds: 5100));
    await tester.pumpAndSettle();
    expect(_grid(tester).glass, last);
    expect(_grid(tester).target, -1);

    // The tap goes through the glass to the square: the selected piece,
    // the last one, is placed, and the case is solved.
    await tapSquare(tester, c, last);
    await tester.pump();
    expect(find.byType(SolvedCard), findsOneWidget);
    // No linger and no pop-out (owner, 2026-12-03, problem 46): the
    // waiting glass is gone at once; the grid lays its own over the find
    // of the solved board.
    expect(_grid(tester).glass, -1);
    expect(_grid(tester).session.solved, isTrue);
    // And the found piece pulses: its size goes up and comes back, once
    // in about 1.6 seconds.
    expect(_grid(tester).target, c.silent);
    expect(_grid(tester).steady, isFalse);
    final pulse = _grid(tester).targetPulse!;
    final seen = <double>[];
    for (var i = 0; i < 16; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      seen.add(pulse.value);
    }
    expect(
      seen.reduce((double a, double b) => a > b ? a : b),
      greaterThan(0.8),
    );
    expect(seen.toSet().length, greaterThan(8));
    // It comes to rest by itself: the screen settles.
    await tester.pumpAndSettle();
    expect(_grid(tester).target, c.silent);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-016 solved without waiting for the glass: no glass, '
      'and the last piece pulses all the same; Start again ends it', (
    tester,
  ) async {
    final (pack, c) = _case();
    await _open(tester, pack);
    await _allButLast(tester, c);
    await tapSquare(tester, c, c.solution![c.silent]);
    await tester.pump();
    expect(_grid(tester).glass, -1);
    expect(_grid(tester).target, c.silent);
    await tester.pump(_second);
    await tester.tap(find.byTooltip('Start again'));
    // Start again clears at once (owner, 2026-12-02; APP-GAM-005).
    await tester.pump();
    expect(_grid(tester).target, -1);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 8));
    expect(_grid(tester).glass, -1);
  });

  testWidgets('APP-GAM-016 with animations off the glass simply appears and '
      'goes, and the found piece lies still under the glass of the solved '
      'board: no pulse', (tester) async {
    final (pack, c) = _case();
    final last = c.solution![c.silent];
    await _open(tester, pack, reduced: true);
    await _allButLast(tester, c);
    await tester.pump(const Duration(milliseconds: 5100));
    expect(_grid(tester).glass, last);
    expect(_grid(tester).glassPop!.value, 1, reason: 'at once at full size');
    await tapSquare(tester, c, last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    expect(_grid(tester).glass, -1);
    expect(_grid(tester).target, c.silent);
    expect(_grid(tester).steady, isTrue);
    expect(_grid(tester).targetPulse!.isAnimating, isFalse);
    // The glass of the solved board is over the find (no ring since
    // 2026-12-03; docs audit 2026-12-03, item 3).
    expect(_grid(tester).session.solved, isTrue);
    await tester.pumpAndSettle();
  });

  test('APP-GAM-016 as the glass arrives the find zooms out on the same '
      'clock: from twice its size to 1.2, while the glass grows to its '
      'size (owner, 2026-12-04, problem 68)', () {
    expect(findZoom(0), 2);
    expect(findZoom(1), findMagnified);
    expect(glassArriving(0, glassArriveFrom), glassArriveFrom);
    expect(glassArriving(1, glassArriveFrom), 1);
    expect(glassArriving(0.5, 1), 1, reason: 'already there: it stays');
    // On one clock: the glass only grows while the find only shrinks.
    for (var i = 1; i <= 10; i++) {
      final a = (i - 1) / 10;
      final b = i / 10;
      expect(
        glassArriving(b, glassArriveFrom),
        greaterThan(glassArriving(a, glassArriveFrom)),
      );
      expect(findZoom(b), lessThan(findZoom(a)));
    }
  });

  testWidgets('APP-GAM-016 solved: the glass arrives slowly over the find, '
      'about 1.4 seconds easing out, from a quarter of its size when it was '
      'not there, at its size when it was', (tester) async {
    final (pack, c) = _case();
    final last = c.solution![c.silent];
    await _open(tester, pack);
    await _allButLast(tester, c);
    await tapSquare(tester, c, last);
    await tester.pump();
    expect(_grid(tester).session.solved, isTrue);
    expect(_grid(tester).arriveFrom, glassArriveFrom);
    final arrive = _grid(tester).glassArrive!;
    expect(arrive.value, lessThan(0.05));
    await tester.pump(const Duration(milliseconds: 300));
    final early = arrive.value;
    expect(early, greaterThan(0.2));
    expect(early, lessThan(0.9));
    await tester.pump(const Duration(milliseconds: 700));
    expect(arrive.value, greaterThan(early));
    expect(arrive.value, lessThan(1));
    await tester.pump(const Duration(milliseconds: 500));
    expect(arrive.value, 1);
    await tester.pumpAndSettle();

    // With the idle glass already over the square it stays at its size.
    await tester.tap(find.byTooltip('Start again'));
    await tester.pumpAndSettle();
    await _allButLast(tester, c);
    await tester.pump(const Duration(milliseconds: 5100));
    await tester.pumpAndSettle();
    expect(_grid(tester).glass, last);
    await tapSquare(tester, c, last);
    await tester.pump();
    expect(_grid(tester).arriveFrom, 1);
    expect(_grid(tester).glassArrive!.value, lessThan(0.05));
    await tester.pumpAndSettle();
    expect(_grid(tester).glassArrive!.value, 1);
  });

  testWidgets('APP-GAM-016 with animations off the glass of the solved board '
      'does not arrive: it is there at its size', (tester) async {
    final (pack, c) = _case();
    await _open(tester, pack, reduced: true);
    await _allButLast(tester, c);
    await tapSquare(tester, c, c.solution![c.silent]);
    await tester.pump();
    expect(_grid(tester).session.solved, isTrue);
    expect(_grid(tester).glassArrive!.value, 1);
    await tester.pumpAndSettle();
  });

  testWidgets('APP-GAM-016 no glass while the walkthrough of a lesson '
      'leads', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen.lesson(lessons: lessons, index: 0)),
    );
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 12));
    expect(_grid(tester).glass, -1);
  });

  testWidgets('the art of the screens is used where there is some: the '
      'badge of a placed piece and the marks of a statement are drawings '
      'when the art has them, and what the game draws when it has not', (
    tester,
  ) async {
    addTearDown(() => Art.loaded.value = null);
    final (pack, c) = _case();
    // Without the art: icons before the statements, a badge drawn in code.
    await _open(tester, pack);
    await _place(tester, c, 0, c.solution![0]);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('mark-met')), findsNothing);
    expect(find.byIcon(Icons.check_circle), findsWidgets);
    PieceView piece() => tester.widget<PieceView>(
      find.descendant(
        of: find.byKey(ValueKey<String>('person-${c.people[0].id}')),
        matching: find.byType(PieceView),
      ),
    );
    expect(piece().badge, isNull);

    // With substitute drawings under the names of `UiArt`.
    late ui.Image tick;
    late ui.Image cross;
    late ui.Image open;
    await tester.runAsync(() async {
      Future<ui.Image> plain(Color colour) {
        final recorder = ui.PictureRecorder();
        Canvas(recorder)
            .drawRect(const Rect.fromLTWH(0, 0, 8, 8), Paint()..color = colour);
        return recorder.endRecording().toImage(8, 8);
      }

      tick = await plain(const Color(0xFF00FF00));
      cross = await plain(const Color(0xFFFF0000));
      open = await plain(const Color(0xFF888888));
    });
    Art.loaded.value = Art(<String, ui.Image>{
      'ui/${UiArt.badgeRight}': tick,
      'ui/${UiArt.badgeWrong}': cross,
      'ui/${UiArt.markMet}': tick,
      'ui/${UiArt.markBroken}': cross,
      'ui/${UiArt.markOpen}': open,
    });
    await tester.pumpWidget(const SizedBox());
    // The case would come back with its piece placed (APP-GAM-012): from
    // an empty board again.
    Progress.init(MemoryStore());
    await _open(tester, pack);
    await _place(tester, c, 0, c.solution![0]);
    await tester.pumpAndSettle();
    // No badge at all on a card's piece (owner, 2026-12-03, problem 47: a
    // wrong piece has a small X in its corner, drawn, not a badge image).
    expect(piece().badge, isNull);
    expect(find.byIcon(Icons.check_circle), findsNothing);
    final met = find.byKey(const ValueKey<String>('mark-met'));
    expect(met, findsWidgets);
    expect(tester.widget<RawImage>(met.first).image, same(tick));
    expect(find.byKey(const ValueKey<String>('mark-open')), findsWidgets);
    final grid = find.descendant(
      of: find.byKey(const ValueKey<String>('grid-0')),
      matching: find.byType(CustomPaint),
    );
    bool drawn(ui.Image image) {
      try {
        expect(
          grid,
          paints..something(
            (Symbol method, List<dynamic> arguments) =>
                method == #drawImageRect && identical(arguments.first, image),
          ),
        );
        return true;
      } on TestFailure {
        return false;
      }
    }

    // Right: no badge on the grid.
    expect(drawn(cross), isFalse);
    expect(drawn(tick), isFalse);
    bool redX() {
      try {
        expect(
          grid,
          paints..something(
            (Symbol method, List<dynamic> arguments) =>
                method == #drawLine &&
                (arguments.last as Paint).color.toARGB32() ==
                    standingRed.toARGB32(),
          ),
        );
        return true;
      } on TestFailure {
        return false;
      }
    }

    expect(redX(), isFalse);
    // Lifted and put on a wrong square: the grid draws the small red X in
    // the corner of its tile (`paintWrongX`), never the badge image.
    await tapSquare(tester, c, c.solution![0]);
    await tester.pumpAndSettle();
    final wrong = c.cells
        .map((Cell x) => x.index)
        .firstWhere(
          (int x) =>
              c.canOccupy(x) && x != c.solution![0] && c.cells[x].grid == 0,
        );
    await tapSquare(tester, c, wrong);
    await tester.pumpAndSettle();
    expect(redX(), isTrue);
    expect(drawn(cross), isFalse);
    expect(tester.takeException(), isNull);
  });

  test('the names of the art of the screens are the files the art agent '
      'cuts (docs/Art.md 12.10)', () {
    expect(UiArt.badgeRight, 'mark_badge_tick');
    expect(UiArt.badgeWrong, 'mark_badge_cross');
    expect(UiArt.markMet, 'mark_check_tick');
    expect(UiArt.markBroken, 'mark_check_cross');
    expect(UiArt.markOpen, 'mark_check_open');
    expect(UiArt.magnifier, 'magnifier');
    // The glass: two squares wide, its lens at 0.35 of it, so its corner
    // lies a fifth of a square outside the square it is over.
    expect(UiArt.glassSide * UiArt.glassLens - 0.5, closeTo(0.2, 1e-9));
  });
}
