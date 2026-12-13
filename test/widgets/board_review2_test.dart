// The owner's second phone review of 2026-12-11 (TODO.md, "The second phone
// review"; docs/features/BoardLife.md, sections 10 and 11): the waves' lives,
// the shore, the floats' reflections, the bird facing its way, the snails on
// the grass and after rain, the drawn frames of a flame at random, the
// flicker of a flame's light, the tops at their real size on the top of
// their table, the diving board's paved foot, the plank bridge centred, the
// gravel path and the forest floor, the train's smaller sway, the shadows
// that start at the foot of what casts them.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/floor_paint.dart';
import 'package:ruby/widgets/life_frames.dart';

const Size _box = Size(360, 360);

Future<ui.Image> _drawing(int w, int h, Rect solid, Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(solid, Paint()..color = colour);
  return recorder.endRecording().toImage(w, h);
}

List<(Symbol, List<dynamic>)> _calls(WidgetTester tester) {
  final calls = <(Symbol, List<dynamic>)>[];
  expect(
    find.byType(CustomPaint).first,
    paints..everything((Symbol method, List<dynamic> args) {
      calls.add((method, method == #drawParagraph ? <dynamic>[] : args));
      return true;
    }),
  );
  return calls;
}

List<Rect> _drawnAt(List<(Symbol, List<dynamic>)> calls, ui.Image image) =>
    <Rect>[
      for (final (method, args) in calls)
        if (method == #drawImageRect && identical(args.first, image))
          args[2] as Rect,
    ];

Future<void> _pump(WidgetTester tester, CaseSession s, {double? t}) =>
    tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox.fromSize(
            size: _box,
            child: Align(
              alignment: Alignment.topLeft,
              child: CaseGrid(
                session: s,
                gridIndex: 0,
                onTapCell: (_) {},
                numbers: false,
                life: t == null ? null : ValueNotifier<double>(t),
              ),
            ),
          ),
        ),
      ),
    );

/// A park: a lawn over a pond, a path at the bottom.
const String _park = '''
case test-review2-park
title The Park
setting park
area G Lawn
area P Pond
area W Path
kind b block bush
grid Park 3 3
Gb. G.. G..
G.. P.. P..
W.. W.. W..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:3:2 D=1:2:1
''';

void main() {
  // The old look, one dark line on every area border: what these tests
  // read (the borders of docs/Borders.md are border_paint_test's).
  setUp(() => drawnBorders = false);
  tearDown(() => drawnBorders = true);
  test('APP-UX-038 a wave is born small, grows, travels one way a few '
      'pixels and shrinks and fades at the end of its travel, never turning '
      'back; then it is born again elsewhere, the waves out of step', () {
    const area = FloorArea(0, 32, 96, 64, 4242);
    final n = waveCount(6);
    var lives = 0;
    final bothWays = <double>{};
    for (var i = 0; i < n; i++) {
      Wave? last;
      double? way;
      double? start;
      for (var t = 0.0; t < 40; t += 0.04) {
        final w = waveAt(area, 6, i, t);
        if (w == null) {
          if (last != null) {
            // It ended small and faint.
            expect(last.length, lessThan(1.6), reason: 'wave $i at $t');
            expect(last.alpha, lessThan(0.25));
            lives++;
          }
          last = null;
          way = null;
          continue;
        }
        expect(w.alpha, inInclusiveRange(0, 1));
        if (last == null) {
          // Born small and faint.
          if (t > 0) {
            expect(w.length, lessThan(1.6), reason: 'wave $i at $t');
            expect(w.alpha, lessThan(0.25));
          }
          start = w.x + w.length / 2;
        } else {
          final moved = (w.x + w.length / 2) - (last.x + last.length / 2);
          expect(moved.abs(), lessThan(0.15), reason: 'smooth');
          expect((w.length - last.length).abs(), lessThan(0.4));
          if (moved.abs() > 1e-9) {
            final now = moved.sign;
            // Never back the other way within a life.
            if (way != null) expect(now, way, reason: 'wave $i at $t');
            way = now;
            bothWays.add(now);
          }
          expect(
            ((w.x + w.length / 2) - start!).abs(),
            lessThanOrEqualTo(waveTravelMost / 2 + 0.01 + waveTravelMost / 2),
          );
        }
        last = w;
      }
    }
    expect(lives, greaterThan(n), reason: 'born again');
    expect(bothWays, <double>{-1, 1}, reason: 'some go left, some right');
    // At any moment some are seen, not all at the same stage.
    final seen = wavesOf(area, 6, 17.3);
    expect(seen.length, inInclusiveRange(1, n));
    expect(seen.map((Wave w) => w.length).toSet().length, greaterThan(1));
    // Still: every wave at the middle of its life, full.
    expect(wavesOf(area, 6, null), hasLength(n));
  });

  test('APP-UX-038 the water has still streaks, level, and a shore all round '
      'its squares where its area ends', () {
    const area = FloorArea(0, 0, 32, 96, 99);
    final colours = <int>{
      for (var y = 0; y < 96; y++)
        for (var x = 0; x < 32; x++) floorPixel('water', x, y, area),
    };
    expect(colours, <int>{FloorInk.water2, waterMid});
    final c = parseCase(_park);
    final pond = <int>{
      for (final x in c.cells)
        if (x.area == 1) x.index,
    };
    final shore = shoreOf(c, 0, pond, const <int>{});
    // The top and bottom of both pond squares, the lawn on its left and
    // the board's edge on its right.
    expect(shore.rim, hasLength(2 + 2 + 1 + 1));
    expect(shore.inner, isNotEmpty);
  });

  test('APP-UX-038 a sparrow faces the way it flies', () {
    const spot = (kind: Critter.sparrow, square: 0, area: 0);
    // Moving left: mirrored (the drawing faces right); moving right: as
    // drawn. Arriving and leaving alike (the side each visit's own since
    // the emulator audit of 2026-12-12, board_audit_test.dart).
    for (final (double age, double left) in <(double, double)>[
      (0.1, 10.1),
      (10, 0.2),
    ]) {
      final a = critterAt(spot, age, left);
      final b = critterAt(spot, age + 0.1, left - 0.1);
      expect(a.flip, b.foot.dx < a.foot.dx);
    }
  });

  test('APP-UX-038 a snail may come anywhere on the grass outdoors, and on '
      'the path after a shower', () {
    final c = parseCase(_park);
    final plan = LifePlan.of(c, 0);
    final lawn = <int>{
      for (final x in c.cells)
        if (x.area == 0) x.index,
    };
    final snails = <int>{
      for (final (spot, _, _) in plan.visits)
        if (spot.kind == Critter.snail) spot.square,
    };
    // The bush is on square 0; a snail comes on other lawn squares (since
    // the emulator audit of 2026-12-12 never on the bush itself).
    expect(snails.difference(<int>{0}).intersection(lawn), isNotEmpty);
    expect(snails, isNot(contains(0)));
    // A shower: a snail on the path, from during it until after it.
    const rain = WeatherPlan(Weather.rain, <(double, double)>[(20, 30)]);
    final wet = LifePlan.of(c, 0, rain);
    final path = <int>{
      for (final x in c.cells)
        if (x.area == 2) x.index,
    };
    // Its snails: the pigeons and frogs of the park walk the path too
    // since 2026-12-12 (critters.dart).
    final onPath = <(LifeSpot, double, double)>[
      for (final v in wet.visits)
        if (v.$1.kind == Critter.snail && path.contains(v.$1.square)) v,
    ];
    expect(onPath, hasLength(1));
    final (_, from, to) = onPath.single;
    expect(from, inInclusiveRange(20, 30));
    // Gone by the time the path has dried (25 to 40 s after until the
    // emulator audit of 2026-12-12).
    expect(to, inInclusiveRange(30, 30 + rainSnailStays));
    expect(
      LifePlan.of(c, 0).visits.any(
        (v) => v.$1.kind == Critter.snail && path.contains(v.$1.square),
      ),
      isFalse,
      reason: 'dry: none on the path',
    );
  });

  test('APP-UX-038 a flame plays its drawn frames at random and unevenly; a '
      'fountain plays them in order; still, the first', () {
    expect(drawnFrameAt('candle', 5, 3, null), 0);
    final shown = <int>[
      for (var t = 0.0; t < 20; t += 0.04) drawnFrameAt('candle', 5, 3, t),
    ];
    expect(shown.toSet(), <int>{0, 1, 2});
    // How long each frame stays: uneven, 80 to 240 ms since the emulator
    // audit of 2026-12-12 (whole ticks of 40).
    final stays = <int>{};
    var run = 1;
    for (var i = 1; i < shown.length; i++) {
      if (shown[i] == shown[i - 1]) {
        run++;
      } else {
        stays.add(run);
        run = 1;
      }
    }
    expect(stays.length, greaterThan(2), reason: 'uneven');
    // Not a loop: the order is not 0, 1, 2, 0...
    var inOrder = true;
    for (var i = 1; i < shown.length; i++) {
      if (shown[i] != shown[i - 1] && shown[i] != (shown[i - 1] + 1) % 3) {
        inOrder = false;
      }
    }
    expect(inOrder, isFalse);
    expect(drawnFrameAt('fountain', 5, 3, 0.17), 1);
    expect(drawnFrameAt('fountain', 5, 3, 0.33), 2);
    expect(drawnFrameAt('fountain', 5, 3, 0.49), 0);
  });

  test("APP-UX-038 a flame's light flickers gently: between 0.84 and 1.10 of "
      'its steady light (0.9 and 1.06 until the emulator audit of '
      '2026-12-12), gliding, never a jump; steady when still', () {
    expect(flameLightAt(3, null), 1);
    var low = 2.0;
    var high = 0.0;
    for (var t = 0.0; t < 10; t += 0.01) {
      final a = flameLightAt(3, t);
      final b = flameLightAt(3, t + 0.01);
      expect(a, inInclusiveRange(flameLow, flameHigh));
      expect((b - a).abs(), lessThan(0.14), reason: '$t');
      low = a < low ? a : low;
      high = a > high ? a : high;
    }
    expect(high - low, greaterThan(0.08));
    final c = parseCase(_park);
    expect(flamesOf(c, null), isNull);
    expect(flamesOf(c, 1)!(<int>[0]), 1, reason: 'a bush has no flame');
  });

  test('APP-UX-038 a train bobs less than a float: one device pixel at most, '
      'slower (owner, 2026-12-12: "less intense as the boat/duck water '
      'bobbing")', () {
    for (var t = 0.0; t < 10; t += 0.05) {
      expect(trainBobAt(0, t).abs(), lessThanOrEqualTo(trainBobReach));
    }
    expect(trainBobReach, 1);
    expect(trainBobPeriod, greaterThan(bobPeriod));
  });

  test('APP-UX-038 a shadow starts at the foot of what casts it: the foot '
      'stays put, the tip leans and is pushed away', () {
    const foot = 40.0;
    const height = 32.0;
    final m = shadowMatrix(foot, height, sunWay, 3);
    Offset map(double x, double y) =>
        Offset(m[0] * x + m[4] * y + m[12], m[1] * x + m[5] * y + m[13]);
    // A pixel at the foot does not move.
    expect(map(16, foot).dx, closeTo(16, 1e-9));
    expect(map(16, foot).dy, closeTo(foot, 1e-9));
    // The tip: flattened to half, leaning 8 + 3 along the sun's way.
    final tip = map(16, foot - height);
    expect(tip.dx, closeTo(16 + 11 * sunWay.dx, 1e-9));
    expect(tip.dy, closeTo(foot - height / 2 + 3 * sunWay.dy, 1e-9));
  });

  test('APP-UX-038 the top surface of a blank table is found from its own '
      'pixels: the run of rows of its top face', () {
    // 32 x 42: an outline row at 15, the face 16 to 23 (light), the front
    // 24 to 29 (dark wood), legs below.
    const w = 32;
    const h = 42;
    final rgba = Uint8List(w * h * 4);
    void fill(int x0, int y0, int x1, int y1, List<int> c) {
      for (var y = y0; y < y1; y++) {
        for (var x = x0; x < x1; x++) {
          rgba.setAll((y * w + x) * 4, <int>[...c, 255]);
        }
      }
    }

    fill(5, 15, 27, 16, <int>[0x1C, 0x0F, 0x1A]);
    fill(5, 16, 27, 24, <int>[0xD9, 0x9A, 0x5B]);
    fill(5, 24, 27, 30, <int>[0x7C, 0x3F, 0x26]);
    fill(6, 30, 8, 42, <int>[0x7C, 0x3F, 0x26]);
    fill(24, 30, 26, 42, <int>[0x7C, 0x3F, 0x26]);
    final (l, t, r, b) = topFaceOf(rgba, w, h)!;
    expect((t, b), (16, 24));
    expect(l, lessThanOrEqualTo(6));
    expect(r, greaterThanOrEqualTo(26));
    expect(topFaceOf(Uint8List(w * h * 4), w, h), isNull);
    expect(elbowOf('wide/corner_desk_ne1_blank'), (0, 1));
    expect(elbowOf('wide/long_desk_h1_blank'), isNull);
    expect(feetOf(rgba, w)[7], 42);
    expect(feetOf(rgba, w)[10], 30);
    expect(feetOf(rgba, w)[0], -1);
  });

  testWidgets('APP-UX-038 a top on the art grid is laid at one square on the '
      'top face of its table, its foot on it; a long table takes one a '
      'square', (tester) async {
    const text = '''
case test-tops-2
title The Tops
setting home
area K Kitchen
area H Hall
kind t block small table
kind g block long table
grid Home 3 3
K.. Kt. K..
Kg1 K.. K..
Kg1 H.. H..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:1 B=1:3:2 D=1:2:3
''';
    final c = parseCase(text);
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      images['objects/small_table_blank'] = await _drawing(
        32,
        42,
        const Rect.fromLTWH(5, 16, 22, 26),
        const Color(0xFFD99A5B),
      );
      images['wide/long_table_v1_blank'] = await _drawing(
        32,
        74,
        const Rect.fromLTWH(6, 10, 20, 64),
        const Color(0xFFD99A5B),
      );
      images['objects/small_table'] = images['objects/small_table_blank']!;
      images['wide/long_table'] = images['wide/long_table_v1_blank']!;
      for (final name in <String>['teapot', 'bread_basket', 'fruit_bowl']) {
        images['tops/$name'] = await _drawing(
          32,
          32,
          const Rect.fromLTWH(8, 14, 16, 18),
          const Color(0xFF3FA2D6),
        );
      }
    });
    final table = images['objects/small_table_blank']!;
    final long = images['wide/long_table_v1_blank']!;
    final teapot = images['tops/teapot']!;
    Art.loaded.value = Art(
      images,
      faces: <ui.Image, Rect>{
        table: const Rect.fromLTRB(5 / 32, 16 / 42, 27 / 32, 24 / 42),
        long: const Rect.fromLTRB(6 / 32, 10 / 74, 26 / 32, 60 / 74),
      },
      figureBoxes: <ui.Image, Rect>{
        for (final name in <String>['teapot', 'bread_basket', 'fruit_bowl'])
          images['tops/$name']!: const Rect.fromLTRB(
            8 / 32,
            14 / 32,
            24 / 32,
            1,
          ),
      },
    );
    addTearDown(() => Art.loaded.value = null);
    await _pump(tester, CaseSession(c));
    final calls = _calls(tester);
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final p = g.cell / gridArt;
    final on = _drawnAt(calls, teapot);
    expect(on, isNotEmpty);
    // One square, not scaled down.
    for (final r in on) {
      expect(r.width, closeTo(g.cell, p));
    }
    // The small table: its foot on the face, rows 16 to 24 of the
    // drawing, which stands on its square's bottom with a rise of 10.
    final square = g.rectOf(0, 1);
    final small = on.first;
    final foot = small.top + small.height;
    final faceTop = square.bottom - (42 - 16) * p;
    // At its front edge at the lowest (since the emulator audit of
    // 2026-12-12 a top too tall for its square steps down to it), the
    // drawing laid on whole device pixels, a little smaller than the exact
    // 32nd ([artPixelOf]).
    final whole = artPixelOf(g.cell, tester.view.devicePixelRatio);
    expect(
      foot,
      inInclusiveRange(faceTop - 0.01, square.bottom - (42 - 24) * whole + 1),
    );
    expect(small.center.dx, closeTo(square.center.dx, 2 * p));
    // The long table: two tops, one on each of its squares.
    final tops = <Rect>[
      ..._drawnAt(calls, images['tops/teapot']!),
      ..._drawnAt(calls, images['tops/bread_basket']!),
      ..._drawnAt(calls, images['tops/fruit_bowl']!),
    ];
    expect(tops, hasLength(3));
  });

  test("APP-UX-038 a diving board's foot square is paved, the end away "
      'from the middle of its water; the rest of it is over the water', () {
    const text = '''
case test-pool
title The Pool
setting hotel
area P Pool
area L Lobby
kind d block diving board
grid Hotel 3 3
L.. L.. P..
L.. L.. Pd1
L.. L.. Pd1
person A Anna f
person B Ben m
silent D Dan m
solution A=1:3:1 B=1:1:3 D=1:2:2
''';
    final c = parseCase(text);
    final paved = pavedSquares(c, 0);
    // The pool is column 3 (rows 1 to 3), its middle row 2: the board's
    // foot is its row 3 end.
    expect(paved, <int>{c.grids.first.cellAt[2][2]});
    expect(pavingPixel(10, 10, 1, (true, false, false, false)), isNot(0));
    expect(
      pavingPixel(10, 0, 1, (true, false, false, false)),
      FloorInk.taupe0,
      reason: 'the coping on the water side',
    );
  });

  testWidgets('APP-UX-038 a plank bridge on the art grid is centred on its '
      'square', (tester) async {
    const text = '''
case test-planks
title The Stream
setting forest
area G Clearing
area S Stream
area P Path
kind k block plank bridge
grid Forest 3 3
G.. S.. P..
G.. Sk. P..
S.. S.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:3:1 B=1:2:3 D=1:1:2
''';
    final c = parseCase(text);
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      images['objects/plank_bridge_h'] = await _drawing(
        32,
        42,
        const Rect.fromLTWH(1, 26, 30, 15),
        const Color(0xFFC47F45),
      );
    });
    final plank = images['objects/plank_bridge_h']!;
    final art = Art(
      images,
      figureBoxes: <ui.Image, Rect>{
        plank: const Rect.fromLTRB(1 / 32, 26 / 42, 31 / 32, 41 / 42),
      },
    );
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final p = g.cell / gridArt;
    final objects = BoardObjects(c, g, art, wallShare: 0.09);
    final laid = objects.layout(objects.order(0).single)!;
    expect(identical(laid.image, plank), isTrue);
    final at = laid.box;
    final seen = Rect.fromLTRB(
      at.left + at.width / 32,
      at.top + at.height * 26 / 42,
      at.left + at.width * 31 / 32,
      at.top + at.height * 41 / 42,
    );
    final square = g.rectOf(1, 1);
    expect(seen.center.dx, closeTo(square.center.dx, p));
    expect(seen.center.dy, closeTo(square.center.dy, p));
  });

  test('APP-UX-038 the path is gravel and the forest floor moss and needles, '
      'painted by code', () {
    expect(codeFloors, containsAll(<String>['path', 'forest']));
    expect(stitchedFloors.contains('path'), isFalse);
    const area = FloorArea(0, 0, 64, 64, 31);
    final gravel = <int>{
      for (var y = 0; y < 64; y++)
        for (var x = 0; x < 64; x++) floorPixel('path', x, y, area),
    };
    expect(gravel, contains(FloorInk.taupe2));
    expect(gravel, contains(FloorInk.taupe1));
    final forest = <int>{
      for (var y = 0; y < 64; y++)
        for (var x = 0; x < 64; x++) floorPixel('forest', x, y, area),
    };
    // Two steps lighter than first painted (owner, the same evening).
    expect(forest, containsAll(<int>[FloorInk.green2, FloorInk.green3]));
    expect(forest.contains(FloorInk.green1), isFalse);
    // Paving in the built places, gravel in nature.
    expect(pathOf('london'), pavedPath);
    expect(pathOf('school'), pavedPath);
    expect(pathOf('park'), 'path');
    expect(pathOf('farm'), 'path');
    final paving = <int>{
      for (var y = 0; y < 64; y++)
        for (var x = 0; x < 64; x++) floorPixel(pavedPath, x, y, area),
    };
    expect(paving, containsAll(<int>[FloorInk.taupe1, FloorInk.taupe2]));
    expect(paving.length, lessThanOrEqualTo(8));
    expect(
      forest.intersection(<int>{FloorInk.wood2, FloorInk.pine0}),
      isNotEmpty,
      reason: 'needles',
    );
  });

  testWidgets("APP-UX-038 a float's reflection starts at its water line, "
      "not at its box's bottom", (tester) async {
    const text = '''
case test-boat
title The Boat
setting park
area G Lawn
area P Pond
kind b block boat
grid Park 3 3
G.. G.. G..
Pb. P.. P..
P.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:3:1 D=1:2:2
''';
    final c = parseCase(text);
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      images['objects/boat'] = await _drawing(
        32,
        42,
        const Rect.fromLTWH(3, 10, 26, 25),
        const Color(0xFF7C3F26),
      );
    });
    final boat = images['objects/boat']!;
    final art = Art(
      images,
      figureBoxes: <ui.Image, Rect>{
        boat: const Rect.fromLTRB(3 / 32, 10 / 42, 29 / 32, 35 / 42),
      },
    );
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final objects = BoardObjects(c, g, art, wallShare: 0.09);
    final l = objects.layout(objects.order(0).single)!;
    expect(
      objects.footOf(l),
      closeTo(l.box.top + l.box.height * 35 / 42, 1e-9),
    );
    expect(waterReach, greaterThanOrEqualTo(16));
    expect(Art.isMeasured('objects/boat'), isTrue);
    expect(Art.isMeasured('objects/plank_bridge_h'), isTrue);
    expect(Art.isMeasured('tops/teapot'), isTrue);
    expect(Art.isMeasured('objects/chair'), isFalse);
  });

  testWidgets("APP-UX-038 GEN-097 an open door is laid at its drawing's "
      'width over 32 of a square, a whole square for the open door of 32, '
      '0.66 for the closed one of 21; the wall is not drawn across an open '
      'doorway', (tester) async {
    const text = '''
case test-doors
title The Doors
setting home
area K Kitchen
area H Hall
area L Living Room
grid Home 3 3
K.. K.. H..
K.. K.. H..
L.. L.. H..
open Home 1 2 E door
open Home 2 1 S door closed
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:1 B=1:3:3 D=1:2:2
''';
    final c = parseCase(text);
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      images['objects/door'] = await _drawing(
        21,
        21,
        const Rect.fromLTWH(0, 7, 21, 7),
        const Color(0xFF7C3F26),
      );
      images['objects/door_open'] = await _drawing(
        32,
        32,
        const Rect.fromLTWH(5, 12, 22, 19),
        const Color(0xFFC47F45),
      );
    });
    Art.loaded.value = Art(images);
    addTearDown(() => Art.loaded.value = null);
    await _pump(tester, CaseSession(c));
    final calls = _calls(tester);
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final open = _drawnAt(calls, images['objects/door_open']!).single;
    expect(open.width, closeTo(g.cell, 1e-6));
    final shut = _drawnAt(calls, images['objects/door']!).single;
    expect(shut.width, closeTo(g.cell * 21 / 32, 1e-6));
    // The walls: no line crosses the open doorway's middle (the wall
    // between (1,2) and (1,3), running down); the closed door's wall is
    // whole.
    final doorway = g.rectOf(0, 1).centerRight;
    final shutWall = g.rectOf(1, 0).bottomCenter;
    bool crosses(Offset at) => calls.any((call) {
      if (call.$1 != #drawLine) return false;
      final a = call.$2[0] as Offset;
      final b = call.$2[1] as Offset;
      final ab = b - a;
      final t =
          ((at - a).dx * ab.dx + (at - a).dy * ab.dy) /
          (ab.distanceSquared == 0 ? 1 : ab.distanceSquared);
      if (t < 0 || t > 1) return false;
      return ((a + ab * t) - at).distance < 0.5;
    });
    expect(crosses(doorway), isFalse, reason: 'the gap shows');
    expect(crosses(shutWall), isTrue);
  });
}
