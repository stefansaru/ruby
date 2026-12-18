// THE z-order of the board (docs/Borders.md 12; owner, 2026-12-13), read
// pair by pair off the calls of the grid's painter on real cases: floors,
// grid lines, back walls, objects, front walls, critters, highlights and
// crosses, heads, and the tabs of the area names. The pixel tests of the
// walls against the objects are border_paint_test's and wall_order_test's.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart' show Weather, WeatherPlan;
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/border_plan.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/floor_paint.dart';
import 'package:ruby/widgets/grid_light.dart' show Shade;
import 'package:ruby/widgets/piece.dart' show standingGreen, standingRed;
import 'package:ruby/widgets/ski_lift_paint.dart' show LiftLine, cableInk;
import 'package:ruby/widgets/ui_art.dart' show UiArt;

import '../support/audited_cases.dart';

const Size _box = Size(420, 420);

typedef Call = (Symbol, List<dynamic>);

List<Call> _calls(WidgetTester tester) {
  final calls = <Call>[];
  expect(
    find.descendant(
      of: find.byKey(const ValueKey<String>('grid')),
      matching: find.byType(CustomPaint),
    ),
    paints..everything((Symbol method, List<dynamic> args) {
      calls.add((method, method == #drawParagraph ? <dynamic>[] : args));
      return true;
    }),
  );
  return calls;
}

Future<void> _pump(
  WidgetTester tester,
  CaseSession s,
  Mode mode, {
  GridMarks? marks,
  ValueListenable<double>? life,
}) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: SizedBox.fromSize(
        size: _box,
        child: Align(
          alignment: Alignment.topLeft,
          child: CaseGrid(
            key: const ValueKey<String>('grid'),
            session: s,
            gridIndex: 0,
            mode: mode,
            marks: marks,
            life: life,
            onTapCell: (_) {},
          ),
        ),
      ),
    ),
  ),
);

/// The calls that draw one of [images].
List<int> _drawing(List<Call> calls, Set<ui.Image> images) => <int>[
  for (var i = 0; i < calls.length; i++)
    if (calls[i].$1 == #drawImageRect &&
        images.any((ui.Image m) => identical(m, calls[i].$2.first)))
      i,
];

/// The calls that draw an object's drawing (`objects/...`, a wide or long
/// one, a table's top).
List<int> _objects(List<Call> calls, Art art) => <int>[
  for (var i = 0; i < calls.length; i++)
    if (calls[i].$1 == #drawImageRect &&
        <String>['objects/', 'wide/', 'long/', 'tops/'].any(
          (String prefix) =>
              art.keyOf(calls[i].$2.first as Object)?.startsWith(prefix) ??
              false,
        ))
      i,
];

/// The rectangle each call of [calls] draws into, on the board: its own
/// rectangle under the canvas's transform at that call (following save,
/// saveLayer, restore, translate, scale and transform). Null for a call
/// that is not a drawImageRect.
List<Rect?> _onBoard(List<Call> calls) {
  final stack = <Matrix4>[Matrix4.identity()];
  final out = <Rect?>[];
  for (final (method, args) in calls) {
    Rect? rect;
    switch (method) {
      case #save || #saveLayer:
        stack.add(stack.last.clone());
      case #restore:
        if (stack.length > 1) stack.removeLast();
      case #translate:
        stack.last.translateByDouble(
          (args[0] as num).toDouble(),
          (args[1] as num).toDouble(),
          0,
          1,
        );
      case #scale:
        final sx = (args[0] as num).toDouble();
        final sy = args.length > 1 && args[1] != null
            ? (args[1] as num).toDouble()
            : sx;
        stack.last.scaleByDouble(sx, sy, 1, 1);
      case #transform:
        stack.last.multiply(Matrix4.fromFloat64List(args[0] as Float64List));
      case #drawImageRect:
        rect = MatrixUtils.transformRect(stack.last, args[2] as Rect);
    }
    out.add(rect);
  }
  return out;
}

/// The calls matching [test].
List<int> _where(List<Call> calls, bool Function(Call call) test) => <int>[
  for (var i = 0; i < calls.length; i++)
    if (test(calls[i])) i,
];

/// The first case of the three modes' packs that [test] accepts.
(Mode, CaseDef) _firstCase(bool Function(CaseDef c) test) {
  for (final (mode, texts) in <(Mode, List<String>)>[
    (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
    (Mode.cat, catPackCases),
    (Mode.christmas, christmasPackCases),
  ]) {
    for (final t in texts) {
      final c = parseCase(t);
      if (test(c)) return (mode, c);
    }
  }
  throw StateError('no case');
}

(Mode, CaseDef) _case(String id) {
  // The cases as they were made on 2026-12-14, before the packs were made
  // again that night (R26), and cat-easy-112 as of 2026-12-18: the test
  // reads their boards, not the packs'.
  // A Windows checkout may give the file CRLF line ends (2026-12-16: the
  // two tests failed in a fresh worktree, falling back to the packs').
  for (final t in File(
    'test/widgets/zorder_cases.txt',
  ).readAsStringSync().replaceAll('\r\n', '\n').split('\n=====\n')) {
    if (t.startsWith('case $id\n')) return (Mode.cat, parseCase(t));
  }
  // The boards the owner looked at before the packs were made again on
  // 2026-12-18 (test/support/audited_cases.txt).
  for (final (prefix, mode) in <(String, Mode)>[
    ('cat-', Mode.cat),
    ('christmas-', Mode.christmas),
    ('', Mode.detective),
  ]) {
    if (!id.startsWith(prefix)) continue;
    try {
      return (mode, auditedCase(id));
    } on StateError {
      break;
    }
  }
  for (final (mode, texts) in <(Mode, List<String>)>[
    (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
    (Mode.cat, catPackCases),
    (Mode.christmas, christmasPackCases),
  ]) {
    for (final t in texts) {
      if (t.startsWith('case $id\n')) return (mode, parseCase(t));
    }
  }
  throw StateError(id);
}

void main() {
  // The layers' order, read with every head on top: the heads in depth
  // order (capped at a quarter) draw the walls and objects in front of a
  // head again inside its layer, which heads_depth_test reads by pixels.
  setUp(() {
    drawnBorders = true;
    headsInDepth = false;
  });
  tearDown(() => headsInDepth = true);

  // The pairs of docs/Borders.md 12.1, one test per requirement (2026-12-18,
  // owner: "One requirement per rule"), all read off cat-tutorial-001.
  void under(Map<String, List<int>> k, String a, String b) =>
      expect(k[a]!.last, lessThan(k[b]!.first), reason: '$a under $b');

  testWidgets('APP-UX-044 the floors under the grid lines', (tester) async {
    final k = await _pairs(tester);
    under(k, 'floors', 'grid lines');
  });

  testWidgets('APP-UX-045 the grid lines under the walls and the objects', (
    tester,
  ) async {
    final k = await _pairs(tester);
    under(k, 'grid lines', 'walls');
    under(k, 'grid lines', 'objects');
  });

  testWidgets('APP-UX-049 a back wall under the objects of its row: the top '
      'faces under the car of row 4, the walls of row 1 under the sofa', (
    tester,
  ) async {
    final k = await _pairs(tester);
    final car = k['car']!.single;
    final sofa = k['sofa']!.single;
    for (final w in k['faces']!) {
      expect(w, lessThan(car), reason: 'a top wall under the car');
    }
    // The board's top wall stands above the grid since 2026-12-18
    // (APP-UX-078): its pieces lie in "row 0" no more.
    expect(k['faces -1'], isNotEmpty);
    for (final w in <int>[
      ...k['faces -1']!,
      ...k['faces 0']!,
      ...k['caps 0']!,
    ]) {
      expect(w, lessThan(sofa), reason: 'a wall of row 1 under it');
    }
  });

  testWidgets('APP-UX-051 every object in front of the walls down the board '
      'of its rows: the sofa of rows 1 and 2 over the walls down both rows, '
      'the car of row 4 over those of row 4 (owner, 2026-12-18, "G, '
      'everywhere")', (tester) async {
    final k = await _pairs(tester);
    expect(k['caps 3'], isNotEmpty);
    expect(k['caps 0'], isNotEmpty);
    expect(k['caps 1'], isNotEmpty);
    for (final w in k['caps 3']!) {
      expect(w, lessThan(k['car']!.single), reason: 'down row 4');
    }
    for (final w in <int>[...k['caps 0']!, ...k['caps 1']!]) {
      expect(w, lessThan(k['sofa']!.single), reason: 'down rows 1 and 2');
    }
  });

  testWidgets('APP-UX-051 a one-row garden bench in front of the side wall '
      "beside it (cat-easy-112, the Square's bench at row 3 column 3 against "
      "the Bank's wall)", (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final (mode, c) = _case('cat-easy-112');
    await _pump(tester, CaseSession(c), mode);
    final calls = _calls(tester);
    final g = GridGeometry(c.grids.first, _box);
    final caps = _drawing(calls, <ui.Image>{
      for (final e in BorderPlan.of(c, 0).edges)
        if (e.material != null)
          if (art.drawing('borders/${e.material}_cap') case final ui.Image i) i,
    });
    final square = g.rectOf(2, 2);
    final rects = _onBoard(calls);
    // The wall down the board on the bench's east side, row 3.
    final beside = <int>[
      for (final w in caps)
        if ((rects[w]!.center.dx - square.right).abs() < g.cell / 4 &&
            rects[w]!.center.dy > square.top &&
            rects[w]!.center.dy < square.bottom)
          w,
    ];
    final bench = _objects(calls, art).where((int o) {
      final r = rects[o]!;
      return art.keyOf(calls[o].$2.first as Object)!.contains('bench') &&
          r.center.dx > square.left &&
          r.center.dx < square.right;
    }).toList();
    expect(beside, isNotEmpty, reason: 'the wall beside the bench');
    expect(bench, hasLength(1));
    for (final w in beside) {
      expect(w, lessThan(bench.single), reason: 'the bench over the wall');
    }
  });

  testWidgets('APP-UX-056 no wall on the bottom edge', (tester) async {
    final k = await _pairs(tester);
    expect(k['edge lips'], isEmpty, reason: "no wall on the board's bottom");
  });

  testWidgets('APP-UX-058 the shade over the objects and walls, under the '
      'heads', (tester) async {
    final k = await _pairs(tester);
    under(k, 'objects', 'shade');
    under(k, 'walls', 'shade');
    under(k, 'shade', 'heads');
  });

  testWidgets("APP-UX-059 a hint's lights over the objects and walls, under "
      'the heads', (tester) async {
    final k = await _pairs(tester);
    under(k, 'objects', 'highlights');
    under(k, 'walls', 'highlights');
    under(k, 'shade', 'highlights');
    under(k, 'highlights', 'heads');
  });

  testWidgets('APP-UX-061 the heads over every object and wall', (
    tester,
  ) async {
    final k = await _pairs(tester);
    under(k, 'objects', 'heads');
    under(k, 'walls', 'heads');
  });

  testWidgets('APP-UX-070 the crosses over the heads, the objects and the '
      'walls', (tester) async {
    final k = await _pairs(tester);
    under(k, 'objects', 'crosses');
    under(k, 'walls', 'crosses');
    under(k, 'heads', 'crosses');
  });

  testWidgets('APP-UX-072 the tabs over the heads and the crosses', (
    tester,
  ) async {
    final k = await _pairs(tester);
    under(k, 'heads', 'tabs');
    under(k, 'crosses', 'tabs');
  });

  testWidgets(
    'APP-UX-053 APP-UX-043 the critters among the objects and the '
    'walls, in depth order, under every head (docs/Borders.md 12, 6; R26-2)',
    (tester) async {
      final (above, below, _) = await _critterOrder(tester, 'cat-tutorial-011');
      expect(above, greaterThan(0), reason: 'an object of its row or above');
      expect(below, greaterThan(0), reason: 'an object of a lower row');
    },
  );

  testWidgets('APP-UX-050 APP-UX-053 a front wall in front of a moving '
      'critter: the bottom wall of the Nap Room inside the board over a '
      'ladybird '
      'of the Garden above it (restored 2026-12-18)', (tester) async {
    // The check lost when the board's bottom wall went (owner, 2026-12-18,
    // "B, no bottom wall"): its front wall was that one. Here the Nap Room
    // stands on row 3 with the Garden round it and below it.
    final (_, _, fronts) = await _critterOrder(
      tester,
      'test-front-critter',
      front: true,
    );
    expect(fronts, greaterThan(0), reason: 'a front wall after the critter');
  });

  testWidgets(
    'APP-UX-069 APP-UX-043 the rain over the objects and the heads, under the '
    'crosses (docs/Borders.md 12.1, items 18 and 19; 2026-12-16)',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final art = Art.loaded.value!;
      // The first Detective case of the packs with rain and an area in the
      // open, read in the middle of its first shower.
      late CaseDef c;
      late WeatherPlan plan;
      for (final t in <String>[for (final p in casePacks.values) ...p]) {
        final x = parseCase(t);
        final w = WeatherPlan.of(x, Mode.detective);
        if (w.kind != Weather.rain) continue;
        if (x.grids.length != 1) continue;
        c = x;
        plan = w;
        break;
      }
      final (from, to) = plan.spells.first;
      final life = ValueNotifier<double>((from + to) / 2);
      expect(plan.fallingAt(life.value), isTrue);
      final s = CaseSession(c);
      s.place(0, c.solution![0]);
      await _pump(tester, s, Mode.detective, life: life);
      final calls = _calls(tester);
      final rain = _where(
        calls,
        (Call k) =>
            k.$1 == #drawRawPoints &&
            (k.$2[2] as Paint).color.toARGB32() == 0xB3AEE6F5,
      );
      final heads = _drawing(calls, <ui.Image>{
        if (pieceOf(
              art,
              c.people[0],
              Mode.detective,
              findOf(c, Mode.detective),
              heads: true,
            ).image
            case final ui.Image i)
          i,
      });
      final crosses = _where(
        calls,
        (Call k) =>
            k.$1 == #drawLine &&
            (k.$2[2] as Paint).color.toARGB32() == 0x99FFFFFF,
      );
      final objects = _objects(calls, art);
      expect(rain, isNotEmpty, reason: c.id);
      expect(heads, isNotEmpty);
      expect(crosses, isNotEmpty);
      expect(objects, isNotEmpty);
      expect(objects.last, lessThan(rain.first), reason: 'objects under rain');
      expect(heads.last, lessThan(rain.first), reason: 'heads under rain');
      expect(rain.last, lessThan(crosses.first), reason: 'rain under crosses');
    },
  );

  testWidgets(
    'APP-UX-064 APP-UX-043 a window shows what stands behind it: the life ring '
    "on the Deck drawn again, unshifted, in the pane of the Hold's wall (owner, "
    '2026-12-14, R26-1)',
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final art = Art.loaded.value!;
      final (mode, c) = _case('tutorial-008');
      await _pump(tester, CaseSession(c), mode);
      final ring = art.drawing('objects/life_ring')!;
      // Once in its square, once through the window below it.
      expect(_drawing(_calls(tester), <ui.Image>{ring}), hasLength(2));
    },
  );

  testWidgets('APP-UX-047 the shadows under every object', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final (mode, c) = _case('cat-tutorial-001');
    await _pump(tester, CaseSession(c), mode);
    final calls = _calls(tester);
    // The one layer of shadows: an image of no drawing, in black.
    final shadows = _where(
      calls,
      (Call k) =>
          k.$1 == #drawImageRect &&
          art.keyOf(k.$2.first as Object) == null &&
          (k.$2[3] as Paint).color.toARGB32() & 0xFFFFFF == 0 &&
          (k.$2[3] as Paint).color.a > 0,
    );
    final objects = _objects(calls, art);
    expect(shadows, hasLength(1));
    expect(objects, isNotEmpty);
    expect(shadows.single, lessThan(objects.first));
  });

  testWidgets('APP-UX-048 the objects row by row: a lower one after a higher '
      'one, every pack case of a sample', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    var pairs = 0;
    for (final id in <String>[
      'cat-tutorial-001',
      'cat-tutorial-011',
      'tutorial-008',
      'book-detective-07-61',
    ]) {
      final (mode, c) = _case(id);
      await _pump(tester, CaseSession(c), mode);
      final calls = _calls(tester);
      final board = _onBoard(calls);
      final g = GridGeometry(c.grids.first, _box);
      final top = g.rectOf(0, 0).top;
      // An object's row: where its foot stands (its drawing's bottom).
      final feet = <int>[
        for (final o in _objects(calls, art))
          if (!art.keyOf(calls[o].$2.first as Object)!.startsWith('tops/'))
            ((board[o]!.bottom - g.cell / 4 - top) / g.cell).floor(),
      ];
      for (var i = 1; i < feet.length; i++) {
        expect(feet[i], greaterThanOrEqualTo(feet[i - 1]), reason: '$id $i');
        pairs++;
      }
    }
    expect(pairs, greaterThan(10));
  });

  testWidgets('APP-UX-055 the smoke right after its object, under the objects '
      'of the rows below and every head', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    // The first Cats case with a chimney, solved.
    final c = catPackCases
        .map(parseCase)
        .firstWhere(
          (CaseDef x) =>
              x.grids.length == 1 && x.kinds.any((k) => k.name == 'chimney'),
        );
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    final life = ValueNotifier<double>(0.5);
    await _pump(tester, s, Mode.cat, life: life);
    final calls = _calls(tester);
    final smoke = _where(
      calls,
      (Call k) =>
          k.$1 == #drawRect &&
          (k.$2[1] as Paint).color.toARGB32() & 0xFFFFFF == 0xC2BCBF,
    );
    expect(smoke, isNotEmpty, reason: c.id);
    final chimney = art.drawing('objects/chimney');
    final objects = _objects(calls, art);
    final heads = _drawing(calls, <ui.Image>{
      for (final p in c.people)
        if (pieceOf(art, p, Mode.cat, findOf(c, Mode.cat), heads: true).image
            case final ui.Image i)
          i,
    });
    // Right after its object: no other object between the chimney and it.
    final before = objects.where((int o) => o < smoke.first).last;
    if (chimney != null) {
      expect(identical(calls[before].$2.first, chimney), isTrue);
    }
    expect(smoke.last, lessThan(heads.first), reason: 'under every head');
  });

  testWidgets("APP-UX-057 the ski lift's cables over the objects, under the "
      'heads', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final (mode, c) = _firstCase(
      (CaseDef x) => x.grids.length == 1 && LiftLine.of(x, 0) != null,
    );
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    await _pump(tester, s, mode);
    final calls = _calls(tester);
    final cables = _where(
      calls,
      (Call k) =>
          k.$1 == #drawLine &&
          (k.$2[2] as Paint).color.toARGB32() == cableInk.toARGB32(),
    );
    final objects = _objects(calls, art);
    final heads = _drawing(calls, <ui.Image>{
      for (final p in c.people)
        if (pieceOf(art, p, mode, findOf(c, mode), heads: true).image
            case final ui.Image i)
          i,
    });
    expect(cables, isNotEmpty, reason: c.id);
    expect(objects.last, lessThan(cables.first), reason: 'over the objects');
    expect(cables.last, lessThan(heads.first), reason: 'under the heads');
  });

  testWidgets("APP-UX-068 a placement's dust over its head", (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final (mode, c) = _case('cat-tutorial-001');
    final s = CaseSession(c)..place(0, c.solution![0]);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox.fromSize(
            size: _box,
            child: Align(
              alignment: Alignment.topLeft,
              child: CaseGrid(
                key: const ValueKey<String>('grid'),
                session: s,
                gridIndex: 0,
                mode: mode,
                placed: 0,
                placedPulse: const AlwaysStoppedAnimation<double>(0.3),
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    final calls = _calls(tester);
    final dust = _where(
      calls,
      (Call k) =>
          k.$1 == #drawRect &&
          (k.$2[1] as Paint).color.toARGB32() & 0xFFFFFF == 0xE9DCC4,
    );
    final head = _drawing(calls, <ui.Image>{
      if (pieceOf(art, c.people[0], mode, findOf(c, mode), heads: true).image
          case final ui.Image i)
        i,
    });
    expect(dust, isNotEmpty);
    expect(head, isNotEmpty);
    expect(head.last, lessThan(dust.first));
  });

  testWidgets('APP-UX-074 while the board is drawn all of it is clipped to '
      'the part the sweep has reached', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final (mode, c) = _case('cat-tutorial-001');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox.fromSize(
            size: _box,
            child: Align(
              alignment: Alignment.topLeft,
              child: CaseGrid(
                key: const ValueKey<String>('grid'),
                session: CaseSession(c),
                gridIndex: 0,
                mode: mode,
                boardIn: const AlwaysStoppedAnimation<double>(0.02),
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    );
    final calls = _calls(tester);
    final clip = _where(calls, (Call k) => k.$1 == #clipPath);
    final drawn = _where(calls, (Call k) => k.$1 == #drawImageRect);
    expect(clip, isNotEmpty);
    expect(drawn, isNotEmpty);
    expect(clip.first, lessThan(drawn.first));
  });

  testWidgets("APP-UX-071 a hint's marks, then the glass, then the "
      'celebration over the heads and crosses, under the tabs and the red X '
      '(2026-12-18)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final (mode, c) = _case('cat-tutorial-001');
    final glass = art.ui_(UiArt.magnifier)!;
    // One mark left: green.
    bool mark(Call k) =>
        k.$1 == #drawCircle &&
        (k.$2[2] as Paint).color.toARGB32() == standingGreen.toARGB32();
    bool cross(Call k) =>
        k.$1 == #drawLine && (k.$2[2] as Paint).color.toARGB32() == 0x99FFFFFF;
    Future<List<Call>> board(CaseSession s, {int idle = -1}) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox.fromSize(
              size: _box,
              child: Align(
                alignment: Alignment.topLeft,
                child: CaseGrid(
                  key: const ValueKey<String>('grid'),
                  session: s,
                  gridIndex: 0,
                  mode: mode,
                  marks: GridMarks(letter: 'A', left: <int>{c.solution![0]}),
                  glass: idle,
                  // The burst just begun (Celebration.burst 0.15).
                  celebrate: const AlwaysStoppedAnimation<double>(0.6),
                  onTapCell: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      return _calls(tester);
    }

    // Solved: the glass over the find, the paw prints round it.
    final solved = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      solved.place(p, c.solution![p]);
    }
    var calls = await board(solved);
    final heads = _drawing(calls, <ui.Image>{
      for (final p in c.people)
        if (pieceOf(art, p, mode, findOf(c, mode), heads: true).image
            case final ui.Image i)
          i,
    });
    final crosses = _where(calls, cross);
    final marks = _where(calls, mark);
    final lens = _drawing(calls, <ui.Image>{glass});
    final paws = _where(
      calls,
      (Call k) =>
          k.$1 == #drawOval &&
          (k.$2[1] as Paint).color.toARGB32() & 0xFFFFFF == 0x7A4A2A,
    );
    final tabs = _where(calls, (Call k) => k.$1 == #drawPath);
    for (final (name, group) in <(String, List<int>)>[
      ('heads', heads),
      ('crosses', crosses),
      ('marks', marks),
      ('glass', lens),
      ('celebration', paws),
      ('tabs', tabs),
    ]) {
      expect(group, isNotEmpty, reason: name);
    }
    expect(heads.last, lessThan(marks.first), reason: 'heads under marks');
    expect(crosses.last, lessThan(marks.first), reason: 'crosses under marks');
    expect(marks.last, lessThan(lens.first), reason: 'marks under the glass');
    expect(lens.last, lessThan(paws.first), reason: 'glass under the burst');
    expect(paws.last, lessThan(tabs.first), reason: 'burst under the tabs');

    // Two pieces on wrong squares, the idle glass on an empty square (a
    // wrong piece under the glass keeps its X under the ring): the red X
    // last.
    final wrong = CaseSession(c)
      ..place(0, c.solution![1])
      ..place(1, c.solution![0]);
    calls = await board(wrong, idle: c.solution![2]);
    final marks2 = _where(calls, mark);
    final lens2 = _drawing(calls, <ui.Image>{glass});
    final tabs2 = _where(calls, (Call k) => k.$1 == #drawPath);
    final x = _where(
      calls,
      (Call k) =>
          k.$1 == #drawLine &&
          (k.$2[2] as Paint).color.toARGB32() == standingRed.toARGB32(),
    );
    expect(marks2, isNotEmpty);
    expect(lens2, isNotEmpty);
    expect(x, isNotEmpty);
    expect(marks2.last, lessThan(lens2.first));
    expect(lens2.last, lessThan(x.first), reason: 'glass under the red X');
    expect(tabs2.last, lessThan(x.first), reason: 'tabs under the red X');
  });

  testWidgets('APP-UX-074 an object in flight covers no head until it has '
      'landed: the street lamp in front of Carl (book-detective-07-61)', (
    tester,
  ) async {
    headsInDepth = true;
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final (mode, c) = _case('book-detective-07-61');
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    // Carl on row 4 col 3, the lamp in front of him on row 5 col 3.
    final carl = c.cells[c.solution![2]];
    expect((carl.row, carl.col), (3, 2));
    final lampAt = c.grids.first.cellAt[4][2];
    final entrance = BoardEntrance.of(c);
    final turn = entrance.order[lampAt]!;
    final carlHead = pieceOf(
      art,
      c.people[2],
      mode,
      findOf(c, mode),
      heads: true,
    ).image!;
    // The lamp's drawing: what is drawn in its square.
    final g = GridGeometry(c.grids.first, _box);
    final square = g.rectOf(4, 2);
    Future<(List<int>, int)> read(double? boardIn) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox.fromSize(
              size: _box,
              child: Align(
                alignment: Alignment.topLeft,
                child: CaseGrid(
                  key: const ValueKey<String>('grid'),
                  session: s,
                  gridIndex: 0,
                  mode: mode,
                  boardIn: boardIn == null
                      ? null
                      : AlwaysStoppedAnimation<double>(boardIn),
                  onTapCell: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      final calls = _calls(tester);
      final rects = _onBoard(calls);
      final lamp = <int>[
        for (final o in _objects(calls, art))
          if (art.keyOf(calls[o].$2.first as Object)!.contains('lamp') &&
              rects[o]!.center.dx > square.left &&
              rects[o]!.center.dx < square.right)
            o,
      ];
      return (lamp, _drawing(calls, <ui.Image>{carlHead}).last);
    }

    // Landed: drawn in its row's turn and again over Carl's head.
    final (landed, head) = await read(null);
    expect(landed.length, greaterThanOrEqualTo(2));
    expect(landed.last, greaterThan(head));
    // Half way down: drawn once, before Carl's head.
    final ms =
        BoardEntrance.sweepMs +
        turn * entrance.stagger +
        BoardEntrance.flightMs / 2;
    expect(entrance.flight(turn, ms), inExclusiveRange(0, 1));
    final (flying, head2) = await read(ms / entrance.totalMs);
    expect(flying, hasLength(1));
    expect(flying.single, lessThan(head2));
  });
}

/// The calls of a board of case [id] read at the first moment a critter
/// shows: how many objects of its row and above are drawn before it, of a
/// lower row after it, and front walls of its row and below after it;
/// with [front], at the first moment one has a front wall below it.
Future<(int, int, int)> _critterOrder(
  WidgetTester tester,
  String id, {
  bool front = false,
}) async {
  await tester.runAsync(Art.load);
  addTearDown(() => Art.loaded.value = null);
  final art = Art.loaded.value!;
  final (mode, c) = _case(id);
  final s = CaseSession(c);
  s.place(0, c.solution![0]);
  final life = ValueNotifier<double>(0);
  var found = false;
  var above = 0;
  var below = 0;
  var fronts = 0;
  for (var t = 0.0; t < 600 && !(found && (!front || fronts > 0)); t += 1.5) {
    life.value = t;
    await _pump(tester, s, mode, life: life);
    final calls = _calls(tester);
    // A critter's soft shadow, two ovals, just before it.
    final ovals = _where(calls, (Call k) => k.$1 == #drawOval);
    if (ovals.isEmpty) continue;
    found = true;
    final objects = _objects(calls, art);
    final heads = _drawing(calls, <ui.Image>{
      if (pieceOf(art, c.people[0], mode, findOf(c, mode), heads: true).image
          case final ui.Image i)
        i,
    });
    final plan = BorderPlan.of(c, 0);
    final walls = _drawing(calls, <ui.Image>{
      for (final e in plan.edges)
        if (e.material != null)
          for (final part in <String>['face', 'cap', 'lip'])
            if (art.drawing('borders/${e.material}_$part')
                case final ui.Image i)
              i,
    });
    expect(objects, isNotEmpty);
    expect(heads, isNotEmpty);
    expect(walls, isNotEmpty);
    // In depth order since 2026-12-14 (R26-2): with the objects and the
    // walls, between the rows, never after the heads.
    expect(ovals.first, greaterThan(objects.first), reason: 't $t');
    expect(ovals.first, greaterThan(walls.first), reason: 't $t');
    expect(ovals.last, lessThan(heads.first), reason: 't $t');
    // Row by row (2026-12-16, the pair the audit of 2026-12-15 found
    // untested): over every object of its own row and the rows above,
    // under every object of a lower row and every front wall of its row
    // and below. A critter's row is where its shadow lies, an object's
    // where its foot stands (its drawing's bottom), a lip's the row whose
    // bottom line it stands on.
    final g = GridGeometry(c.grids.first, _box);
    final top = g.rectOf(0, 0).top;
    int rowAt(double y) => ((y - top) / g.cell).floor();
    final shadow = calls[ovals.first].$2.first as Rect;
    final row = rowAt(shadow.center.dy);
    String? key(int call) => art.keyOf(calls[call].$2.first as Object);
    final standing = objects.where(
      (int o) => !(key(o)?.startsWith('tops/') ?? true),
    );
    final board = _onBoard(calls);
    for (final o in standing) {
      final foot = rowAt(board[o]!.bottom - g.cell / 4);
      if (foot <= row) {
        expect(o, lessThan(ovals.first), reason: 't $t, ${key(o)} above');
        above++;
      } else {
        expect(o, greaterThan(ovals.first), reason: 't $t, ${key(o)} below');
        below++;
      }
    }
    final lips = _drawing(calls, <ui.Image>{
      for (final e in plan.edges)
        if (e.material != null)
          if (art.drawing('borders/${e.material}_lip') case final ui.Image i) i,
    });
    for (final w in lips) {
      // A lip stands on its room's bottom line, a little above it.
      final line = (board[w]!.bottom - top) / g.cell;
      if (line.round() > row) {
        expect(w, greaterThan(ovals.first), reason: 't $t, a front wall');
        fronts++;
      }
    }
  }
  expect(found, isTrue, reason: 'a critter came in ten minutes');
  return (above, below, fronts);
}

/// The calls of cat-tutorial-001 (the house and garage of
/// output/scratch/more80/side_walls.png: the Living Room's sofa against the
/// Bedroom's side wall), solved but one, a square lit, by what they draw:
/// floors, grid lines, faces, caps, lips, walls, objects, heads, highlights,
/// crosses, tabs, shade; the car and the sofa; the faces and caps of a row
/// ('faces 0', 'caps 3'); the lips on the board's bottom edge.
Future<Map<String, List<int>>> _pairs(WidgetTester tester) async {
  await tester.runAsync(Art.load);
  addTearDown(() => Art.loaded.value = null);
  final art = Art.loaded.value!;
  final (mode, c) = _case('cat-tutorial-001');
  final s = CaseSession(c);
  for (var p = 0; p < c.people.length - 1; p++) {
    s.place(p, c.solution![p]);
  }
  final lit = c.cells.firstWhere((Cell x) => x.kind >= 0).index;
  await _pump(
    tester,
    s,
    mode,
    marks: GridMarks(letter: 'A', squares: <int>{lit}),
  );
  final calls = _calls(tester);
  final g = GridGeometry(c.grids.first, _box);
  final plan = BorderPlan.of(c, 0);
  Set<ui.Image> pieces(String part) => <ui.Image>{
    for (final e in plan.edges)
      if (e.material != null)
        if (art.drawing('borders/${e.material}_$part') case final ui.Image i) i,
  };

  final floors = _drawing(calls, <ui.Image>{
    for (final a in c.areas)
      if (art.floor(a.name, c.setting) case final ui.Image i) i,
    if (PaintedFloors.of(c, 0).image case final ui.Image painted) painted,
  });
  final gridLines = _where(
    calls,
    (Call k) =>
        k.$1 == #drawRect &&
        (k.$2[1] as Paint).color.toARGB32() == gridDark.toARGB32(),
  );
  final faces = _drawing(calls, pieces('face'));
  final caps = _drawing(calls, pieces('cap'));
  final lips = _drawing(calls, pieces('lip'));
  final walls = <int>[...faces, ...caps, ...lips]..sort();
  final objects = _objects(calls, art);
  final heads = _drawing(calls, <ui.Image>{
    for (var p = 0; p < c.people.length - 1; p++)
      if (pieceOf(art, c.people[p], mode, findOf(c, mode), heads: true).image
          case final ui.Image i)
        i,
  });
  final highlights = _where(
    calls,
    (Call k) =>
        k.$1 == #drawRect && (k.$2[1] as Paint).color.toARGB32() == 0x55FFD54F,
  );
  final crosses = _where(
    calls,
    (Call k) =>
        k.$1 == #drawLine && (k.$2[2] as Paint).color.toARGB32() == 0x99FFFFFF,
  );
  final tabs = _where(calls, (Call k) => k.$1 == #drawPath);
  // The shade of the rooms (APP-UX-037): a square's black at its room's
  // level (2026-12-16, the pair the audit of 2026-12-15 found untested).
  final dims = <int>{for (final d in Shade.values) (d.dim * 255).round()};
  final shade = _where(calls, (Call k) {
    if (k.$1 != #drawRect) return false;
    final colour = (k.$2[1] as Paint).color.toARGB32();
    return colour & 0xFFFFFF == 0 && dims.contains(colour >> 24 & 0xFF);
  });
  for (final (name, group) in <(String, List<int>)>[
    ('floors', floors),
    ('grid lines', gridLines),
    ('faces', faces),
    ('caps', caps),
    ('objects', objects),
    ('heads', heads),
    ('highlights', highlights),
    ('crosses', crosses),
    ('tabs', tabs),
    ('shade', shade),
  ]) {
    expect(group, isNotEmpty, reason: name);
  }
  String? key(int call) => art.keyOf(calls[call].$2.first as Object);
  final top = g.rectOf(0, 0).top;
  int rowOf(int call) =>
      (((calls[call].$2[2] as Rect).center.dy - top) / g.cell).floor();
  final bottomEdge = g.rectOf(3, 0).bottom;
  return <String, List<int>>{
    'floors': floors,
    'grid lines': gridLines,
    'faces': faces,
    'caps': caps,
    'lips': lips,
    'walls': walls,
    'objects': objects,
    'heads': heads,
    'highlights': highlights,
    'crosses': crosses,
    'tabs': tabs,
    'shade': shade,
    'car': <int>[...objects.where((int o) => key(o)!.contains('car'))],
    'sofa': <int>[...objects.where((int o) => key(o)!.contains('sofa'))],
    for (var r = -1; r < 4; r++) ...<String, List<int>>{
      'faces $r': <int>[...faces.where((int w) => rowOf(w) == r)],
      'caps $r': <int>[...caps.where((int w) => rowOf(w) == r)],
    },
    'edge lips': <int>[
      ...lips.where(
        (int w) =>
            ((calls[w].$2[2] as Rect).bottom - bottomEdge).abs() < g.cell / 4,
      ),
    ],
  };
}
