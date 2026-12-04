// The motions of phase 2 (owner, 2026-12-04, night; APP-UX-020): the board
// drawn "From the nearest edge", the placement bounce (and the shake of a
// wrong piece), the solved celebration. Frames at 360x780 are written when
// RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/anim_1204 flutter test test/screens/board_motion_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_theme.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();
final String? _dir = Platform.environment['RUBY_SHOTS'];

class _Heard implements SoundPlayer {
  final List<String> paths = <String>[];

  @override
  Future<void> play(String path, {double volume = 1}) async => paths.add(path);

  int count(String name) => paths.where((String p) => p.contains(name)).length;
}

/// A small case of [mode] on one grid.
(List<String>, CaseDef) _case(Mode mode) {
  for (final text in packsFor(mode)['easy']!) {
    final c = parseCase(text);
    if (c.grids.length == 1 && c.grids.first.cols <= 6 && !c.liar) {
      return (<String>[text], c);
    }
  }
  throw StateError('no such case');
}

Future<void> _save(WidgetTester tester, String name) async {
  final dir = _dir;
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// Opens the case of [pack] at 360x780; pumps no frame after the first.
Future<void> _open(
  WidgetTester tester,
  List<String> pack,
  Mode mode, {
  bool still = false,
  bool art = false,
}) async {
  tester.view.physicalSize = const Size(360, 780) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  if (art) {
    await tester.runAsync(Art.load);
    if (_dir != null) await loadGameFonts(tester);
    addTearDown(() => Art.loaded.value = null);
  }
  Progress.setMode(mode);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: themeFor(lookFor(mode, Art.loaded.value)),
        builder: (BuildContext context, Widget? child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: still),
          child: child!,
        ),
        home: CaseScreen(pack: pack, index: 0),
      ),
    ),
  );
}

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

/// Chooses [p]'s card, then taps [cell].
Future<void> _place(WidgetTester tester, CaseDef c, int p, int cell) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pump();
  await tapSquare(tester, c, cell);
}

void main() {
  late _Heard heard;

  setUp(() async {
    Progress.init(MemoryStore());
    heard = _Heard();
    Sounds.player = heard;
    await Sounds.load(
      assets: <String>[
        for (final sfx in Sfx.values) '${Sounds.folder}${sfx.file}.wav',
      ],
    );
  });

  tearDown(Sounds.reset);

  test('APP-UX-020 the board is drawn in 1 to 2 s at most: floors and walls '
      'first, then each object from its nearest edge, one after another, '
      'with a tiny bounce', () {
    for (final mode in Mode.values) {
      for (final text in packsFor(
        mode,
      ).values.expand((List<String> p) => p).take(60)) {
        final e = BoardEntrance.of(parseCase(text));
        expect(e.totalMs, lessThanOrEqualTo(BoardEntrance.maxMs));
        expect(e.sweep(BoardEntrance.sweepMs), 1);
        for (var i = 0; i < e.count; i++) {
          expect(e.flight(i, BoardEntrance.sweepMs), 0, reason: 'after floors');
          expect(e.flight(i, e.totalMs), 1);
          expect(e.landsAt(i), lessThan(e.totalMs));
        }
        if (e.count > 1) {
          expect(e.flight(0, 500), greaterThan(e.flight(1, 500)));
        }
      }
    }
    // From the nearest edge, just off the board.
    const board = Rect.fromLTWH(0, 0, 100, 100);
    expect(
      BoardEntrance.away(const Rect.fromLTWH(10, 40, 10, 10), board),
      const Offset(-20, 0),
    );
    expect(
      BoardEntrance.away(const Rect.fromLTWH(85, 40, 10, 10), board),
      const Offset(15, 0),
    );
    expect(
      BoardEntrance.away(const Rect.fromLTWH(40, 2, 10, 10), board),
      const Offset(0, -12),
    );
    expect(
      BoardEntrance.away(const Rect.fromLTWH(40, 80, 10, 10), board),
      const Offset(0, 20),
    );
    // On its way, landed, a tiny squash in between.
    const from = Offset(-50, 0);
    expect(BoardEntrance.at(0, from).$1, from);
    expect(BoardEntrance.at(1, from), (Offset.zero, 1.0));
    final squash = BoardEntrance.at(0.875, from).$2;
    expect(squash, lessThan(1));
    expect(squash, greaterThan(0.85));
    // The sweep: nothing, part, all.
    const size = Size(100, 100);
    expect(sweptPart(size, 1).contains(const Offset(99, 99)), isTrue);
    final half = sweptPart(size, 0.5);
    expect(half.contains(const Offset(10, 10)), isTrue);
    expect(half.contains(const Offset(90, 90)), isFalse);
  });

  test('APP-UX-020 a piece drops in and bounces, a wrong one then shakes; '
      'the stamp slams down', () {
    final start = placeDrop(0);
    expect(start.dy, closeTo(-0.3, 1e-9));
    expect(placeDrop(1).dy, 0);
    expect(placeDrop(0.5).dy, lessThan(0), reason: 'the bounce');
    expect(placeDrop(0.5).dust, inInclusiveRange(0, 1), reason: 'the dust');
    expect(placeDrop(0.1).dust, -1, reason: 'no dust before it lands');
    for (var t = 0.0; t <= 1; t += 0.05) {
      expect(placeDrop(t).dx, 0, reason: 'a right piece does not shake');
    }
    expect(
      <double>[
        for (var t = 0.6; t < 1; t += 0.02) placeDrop(t, wrong: true).dx.abs(),
      ].reduce((double a, double b) => a > b ? a : b),
      greaterThan(0.03),
    );
    expect(placeDrop(1, wrong: true).dx, 0);
    expect(stampSlam(0), 1.8);
    expect(stampSlam(1), 1);
    expect(stampSlam(0.75), lessThan(1), reason: 'past its size as it hits');
    expect(Celebration.total, lessThanOrEqualTo(const Duration(seconds: 2)));
    expect(Celebration.burst(0), -1);
    expect(Celebration.burst(1), -1);
  });

  testWidgets('APP-UX-020 a new board is drawn from the nearest edge with '
      'soft pops, and is done by 2 s; frames with RUBY_SHOTS', (tester) async {
    final (pack, c) = _case(Mode.detective);
    await _open(tester, pack, Mode.detective, art: true);
    final boardIn = _grid(tester).boardIn!;
    final e = BoardEntrance.of(c);
    expect(boardIn.value, lessThan(1));
    await _save(tester, 'board_0_start');
    await tester.pump(const Duration(milliseconds: 150));
    await _save(tester, 'board_1_sweep_150ms');
    await tester.pump(const Duration(milliseconds: 350));
    await _save(tester, 'board_2_500ms');
    await tester.pump(const Duration(milliseconds: 300));
    await _save(tester, 'board_3_800ms');
    await tester.pump(e.total - const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 20));
    expect(boardIn.value, 1);
    await _save(tester, 'board_4_end');
    final pops = heard.count('board_land');
    expect(pops, greaterThan(0));
    expect(pops, lessThanOrEqualTo(e.count));
    expect(e.total, lessThanOrEqualTo(const Duration(seconds: 2)));
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-020 a touch during the drawing finishes it, and the '
      'statement cards work at once', (tester) async {
    final (pack, c) = _case(Mode.detective);
    await _open(tester, pack, Mode.detective);
    await tester.pump(const Duration(milliseconds: 100));
    final boardIn = _grid(tester).boardIn!;
    expect(boardIn.value, lessThan(1));
    final card = find.byKey(ValueKey<String>('person-${c.people[1].id}'));
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await tester.pump();
    expect(boardIn.value, 1);
    expect(_grid(tester).session.selected, 1);
    await tester.pumpAndSettle();
  });

  testWidgets('APP-UX-020 with reduced motion the board is whole on the '
      'first frame and nothing pops', (tester) async {
    final (pack, _) = _case(Mode.detective);
    await _open(tester, pack, Mode.detective, still: true);
    await tester.pump();
    expect(_grid(tester).boardIn!.value, 1);
    await tester.pumpAndSettle();
    expect(heard.count('board_land'), 0);
  });

  testWidgets('APP-UX-020 a placed piece drops and bounces, a wrong one '
      'shakes; frames with RUBY_SHOTS', (tester) async {
    final (pack, c) = _case(Mode.detective);
    await _open(tester, pack, Mode.detective, art: true);
    await tester.pumpAndSettle();
    await _place(tester, c, 0, c.solution![0]);
    await tester.pump(const Duration(milliseconds: 60));
    await _save(tester, 'place_0_drop_60ms');
    await tester.pump(const Duration(milliseconds: 160));
    await _save(tester, 'place_1_dust_220ms');
    expect(_grid(tester).placed, 0);
    await tester.pumpAndSettle();
    // A wrong square for the next person: free, not their own.
    final session = CaseSession(c)..place(0, c.solution![0]);
    final wrong = <int>[
      for (var x = 0; x < c.cells.length; x++)
        if (c.cells[x].grid == 0 &&
            c.canOccupy(x) &&
            x != c.solution![1] &&
            !session.crossedOut.contains(x) &&
            session.personAt(x) < 0)
          x,
    ].first;
    await _place(tester, c, 1, wrong);
    await tester.pump(const Duration(milliseconds: 260));
    await _save(tester, 'place_2_wrong_shake');
    expect(_grid(tester).placed, 1);
    expect(_grid(tester).session.misplaced(1), isTrue);
    await tester.pumpAndSettle();
  });

  for (final mode in Mode.values) {
    testWidgets('APP-UX-020 solved in ${mode.name}: the stamp slams, the '
        'glass arrives and then the celebration bursts from the find with '
        'its sparkle; a touch finishes it; frames with RUBY_SHOTS', (
      tester,
    ) async {
      final (pack, c) = _case(mode);
      await _open(tester, pack, mode, art: true);
      await tester.pumpAndSettle();
      for (var p = 0; p < c.people.length; p++) {
        if (p != c.silent) {
          await _place(tester, c, p, c.solution![p]);
          await tester.pumpAndSettle();
        }
      }
      await _place(tester, c, c.silent, c.solution![c.silent]);
      final celebrate = _grid(tester).celebrate!;
      expect(celebrate.value, lessThan(1));
      await tester.pump(const Duration(milliseconds: 100));
      await _save(tester, 'solved_${mode.name}_0_100ms');
      await tester.pump(const Duration(milliseconds: 950));
      await _save(tester, 'solved_${mode.name}_1_1050ms');
      expect(heard.count('sparkle'), 1);
      await tester.pump(const Duration(milliseconds: 250));
      await _save(tester, 'solved_${mode.name}_2_1300ms');
      expect(celebrate.isAnimating, isTrue);
      await tester.tapAt(const Offset(180, 400));
      await tester.pump();
      expect(celebrate.value, 1);
      await tester.pumpAndSettle();
      await _save(tester, 'solved_${mode.name}_3_end');
      expect(heard.count('sparkle'), 1);
    });
  }
}
