// The board as the style guide draws it (owner, 2026-12-11; docs/ArtStyle.md
// sections 1, 9, 10 and 11; APP-UX-038): the objects row by row and every
// head after them, a drawing on the art grid of 32 laid as it is and rising
// into the square above, the shadows shaped from the drawings and lit by the
// room's lights, the reflections on ice and water, the weather outdoors and
// seeded, and nothing moving with the Motion switch off.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/case_motion.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/grid_light.dart';
import 'package:ruby/widgets/life_frames.dart';
import 'package:ruby/widgets/ski_lift_paint.dart' show cableInk;

const Size _box = Size(360, 360);

/// A plain drawing [w] by [h], opaque in [solid] (art pixels), clear
/// elsewhere.
Future<ui.Image> _drawing(int w, int h, Rect solid, Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(solid, Paint()..color = colour);
  return recorder.endRecording().toImage(w, h);
}

/// Art of plain drawings on the art grid: a tree of 32 x 42 (a rise of 10),
/// a small table and a floor lamp of 32 x 32, an ice sculpture, a boat, the
/// heads of Anna, Ben and Cora (48 x 48), the floors and the creatures.
Future<Art> _art(WidgetTester tester) async {
  final images = <String, ui.Image>{};
  await tester.runAsync(() async {
    const block = Rect.fromLTWH(10, 8, 12, 24);
    images['objects/tree'] = await _drawing(
      32,
      42,
      const Rect.fromLTWH(4, 0, 24, 42),
      const Color(0xFF2C7A34),
    );
    images['objects/small_table'] = await _drawing(
      32,
      32,
      block,
      const Color(0xFF7C3F26),
    );
    images['objects/floor_lamp'] = await _drawing(
      32,
      32,
      const Rect.fromLTWH(14, 4, 4, 28),
      const Color(0xFFF5C94A),
    );
    images['objects/ice_sculpture'] = await _drawing(
      32,
      32,
      block,
      const Color(0xFFAEE6F5),
    );
    images['objects/boat'] = await _drawing(
      32,
      32,
      const Rect.fromLTWH(4, 16, 24, 10),
      const Color(0xFF7C3F26),
    );
    // The ski lift (GEN-103): a pylon of 64 a square rising 10, a chair.
    images['objects/pylon'] = await _drawing(
      64,
      74,
      const Rect.fromLTWH(10, 0, 44, 72),
      const Color(0xFF2C5A34),
    );
    images['objects/ski_chair'] = await _drawing(
      64,
      64,
      const Rect.fromLTWH(17, 1, 30, 62),
      const Color(0xFFC0282D),
    );
    for (final name in <String>['anna', 'ben', 'cora', 'dan']) {
      images['people_heads/$name'] = await _drawing(
        48,
        48,
        const Rect.fromLTWH(4, 2, 40, 44),
        const Color(0xFFE3A77D),
      );
    }
    for (final floor in <String>['grass', 'tile', 'ice', 'water', 'wood']) {
      images['floors/$floor'] = await _drawing(
        32,
        32,
        const Rect.fromLTWH(0, 0, 32, 32),
        const Color(0xFF9AA865),
      );
    }
    for (final c in Critter.values) {
      for (var n = 0; n < c.frames; n++) {
        images[c.drawing(n)] = await _drawing(
          32,
          32,
          const Rect.fromLTWH(12, 24, 8, 8),
          const Color(0xFF63301F),
        );
      }
    }
  });
  return Art(images);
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

Future<void> _pump(
  WidgetTester tester,
  CaseSession s, {
  Mode mode = Mode.detective,
  ValueListenable<double>? life,
}) => tester.pumpWidget(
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
            mode: mode,
            life: life,
          ),
        ),
      ),
    ),
  ),
);

/// The indices of the calls that draw [image].
List<int> _draws(List<(Symbol, List<dynamic>)> calls, ui.Image image) => <int>[
  for (var i = 0; i < calls.length; i++)
    if (calls[i].$1 == #drawImageRect && identical(calls[i].$2.first, image)) i,
];

/// A garden of three by three: a tree at row 3 column 2, Anna in the
/// square above it.
const String _garden = '''
case test-garden
title The Tree
setting home
area K Kitchen
area G Garden
kind t block tree
grid Home 3 3
K.. G.. G..
K.. G.. G..
K.. Gt. G..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:2:2 B=1:1:1 D=1:3:3
''';

/// A kitchen with a window in its left wall, a small table in the middle
/// and, in [lamp], a floor lamp to the table's right, nearer to it than
/// the window.
String _kitchen({bool lamp = false}) =>
    '''
case test-kitchen
title The Table
setting home
area K Kitchen
area H Hall
kind s block small table
kind f block floor lamp
grid Home 3 3
K.. K.. K..
K.. Ks. ${lamp ? 'Kf.' : 'K..'}
H.. H.. H..
open Home 2 1 W window
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:3:2 D=1:2:1
''';

/// The pixels of [image] as straight RGBA.
Future<Uint8List> _pixels(WidgetTester tester, ui.Image image) async {
  final data = await tester.runAsync(
    () => image.toByteData(format: ui.ImageByteFormat.rawStraightRgba),
  );
  return data!.buffer.asUint8List();
}

void main() {
  test('APP-UX-038 a drawing is on the art grid of 32 by its size, with a '
      'rise of at most 10; its art pixel is whole on the device where that '
      'loses at most 15%', () {
    expect(gridRise(32, 32, 1, 1), 0);
    expect(gridRise(32, 42, 1, 1), 10);
    expect(gridRise(32, 43, 1, 1), isNull);
    expect(gridRise(80, 80, 1, 1), isNull, reason: "today's drawings");
    expect(gridRise(64, 42, 2, 1), 10);
    expect(gridRise(32, 74, 1, 2), 10);
    expect(gridRise(64, 64, 2, 2), 0);
    expect(gridRise(160, 80, 2, 1), isNull);
    // 100 logical pixels a square at 3 device pixels each: 9 a pixel.
    expect(artPixelOf(100, 3), 3);
    // 40 at 2.75: 3.44 device pixels an art pixel, 3 keeps 87%.
    expect(artPixelOf(40, 2.75), closeTo(3 / 2.75, 1e-9));
    // 30 at 2.75: 2.58, and 2 would keep only 78%: the exact 32nd.
    expect(artPixelOf(30, 2.75), 30 / 32);
  });

  test('APP-UX-038 a PixelLab drawing is on the grid of 64 by its width over '
      'the squares it is given, rising at most one square; the grid of 32 is '
      'asked first', () {
    // One square of PixelLab: 64 wide, up to a square above.
    expect(artGridOf(64, 64, 1, 1), (64, 0));
    expect(artGridOf(64, 128, 1, 1), (64, 64));
    expect(artGridOf(64, 129, 1, 1), isNull);
    expect(artGridOf(64, 60, 1, 1), isNull, reason: 'shorter than its square');
    // Two squares across on the grid of 64, and down.
    expect(artGridOf(128, 100, 2, 1), (64, 36));
    expect(artGridOf(64, 140, 1, 2), (64, 12));
    // 64 wide over two squares is the grid of 32, never PixelLab's.
    expect(artGridOf(64, 42, 2, 1), (32, 10));
    expect(artGridOf(32, 32, 1, 1), (32, 0));
    // A drawing at 80 a square is on neither.
    expect(artGridOf(80, 80, 1, 1), isNull);
    // The art pixel of the grid of 64: 100 logical at 3 device is 4.69
    // device pixels, the whole 4 keeps 85.3%; at 2.75 a square of 40 is
    // 1.72, the whole 1 keeps 58%: the exact 64th.
    expect(artPixelOf(100, 3, pixelLabArt), closeTo(4 / 3, 1e-9));
    expect(artPixelOf(40, 2.75, pixelLabArt), 40 / 64);
  });

  testWidgets("APP-UX-038 the board's clock tells its seconds only when a new "
      'frame of its life is due, and does not start twice', (tester) async {
    final clock = BoardClock(tester, const Duration(milliseconds: 100));
    var told = 0;
    clock.addListener(() => told++);
    expect(clock.running, isFalse);
    expect(clock.value, 0);
    clock
      ..start()
      ..start();
    expect(clock.running, isTrue);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    await tester.pump(const Duration(milliseconds: 30));
    final early = told;
    await tester.pump(const Duration(milliseconds: 60));
    expect(told, early + 1, reason: 'one frame of 100 ms crossed');
    expect(clock.value, closeTo(0.12, 0.001));
    await tester.pump(const Duration(milliseconds: 20));
    expect(told, early + 1, reason: 'still the same frame');
    clock.dispose();
  });

  testWidgets('APP-UX-038 the objects are drawn row by row and every head '
      'after them: a tall tree rises into the square above, under the head '
      'that stands there', (tester) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_garden);
    final s = CaseSession(c)..place(0, c.solution![0]);
    await _pump(tester, s);
    final calls = _calls(tester);
    final tree = _draws(calls, art.drawing('objects/tree')!);
    final head = _draws(calls, art.drawing('people_heads/anna')!);
    // The tree once on the board, and once more inside the head's layer,
    // taking its lowest quarter out where it rises into it (the heads in
    // depth order, capped, docs/Borders.md 12; heads_depth_test).
    expect(tree, hasLength(2));
    expect(head, hasLength(1));
    expect(head.single, greaterThan(tree.first), reason: 'heads last');
    expect(tree.last, greaterThan(head.single), reason: 'the cover');
    // Laid as it is: a square wide, 42 art pixels tall, standing on its
    // square's bottom and rising 10 pixels into the square above.
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final square = g.rectOf(2, 1);
    final into = calls[tree.first].$2[2] as Rect;
    final dpr = tester.view.devicePixelRatio;
    final p = artPixelOf(g.cell, dpr);
    expect(into.width, closeTo(32 * p, 1e-6));
    expect(into.height, closeTo(42 * p, 1e-6));
    expect(into.top, lessThan(square.top - 9 * p));
  });

  test('APP-UX-038 a shadow leans away from the nearest light of its room; '
      'outdoors or with none, from the top left', () {
    const foot = Offset(48, 60);
    // A window in the left wall: the shadow goes right.
    final (u, k) = shadowWay(foot, const <Offset>[Offset(0, 48)]);
    expect(u.dx, greaterThan(0.9));
    expect(k, 4);
    // A lamp to the right, nearer: left.
    final (v, _) = shadowWay(foot, const <Offset>[
      Offset(0, 48),
      Offset(76, 60),
    ]);
    expect(v.dx, lessThan(-0.9));
    // No light: the sun's way, right and down, pushed 3.
    expect(shadowWay(foot, const <Offset>[]), (sunWay, 3.0));
    // The lights of a kitchen: its window at the middle of its wall.
    final c = parseCase(_kitchen(lamp: true));
    final points = lightPoints(c, GridLight.of(c), 0);
    final kitchen = points[0]!;
    expect(kitchen, contains(const Offset(0, 48)));
    // The floor lamp's shade, (16, -4) from its square's top left.
    expect(kitchen, contains(const Offset(80, 28)));
    // The table's foot is nearer the lamp than the window: away from it.
    final (w, _) = shadowWay(const Offset(48, 64), kitchen);
    expect(w.dx, lessThan(0));
  });

  testWidgets('APP-UX-038 the shadow layer: shaped from the drawing, away '
      'from the window, toward the window when a lamp is nearer on the other '
      'side', (tester) async {
    final art = await _art(tester);
    for (final (lamp, right) in <(bool, bool)>[(false, true), (true, false)]) {
      final c = parseCase(_kitchen(lamp: lamp));
      final cast = BoardCast.of(c, 0, art, GridLight.of(c), 0.09);
      final shadows = cast.shadows!;
      expect(shadows.width, 96);
      final rgba = await _pixels(tester, shadows);
      int alpha(int x, int y) => rgba[(y * 96 + x) * 4 + 3];
      // The table stands in the middle square: pixels 42 to 53 across, 40
      // to 63 down. Its shadow peeks out on the side away from the light.
      var leftOf = 0;
      var rightOf = 0;
      for (var y = 32; y < 64; y++) {
        for (var x = 32; x < 42; x++) {
          if (alpha(x, y) > 0) leftOf++;
        }
        for (var x = 54; x < 64; x++) {
          if (alpha(x, y) > 0) rightOf++;
        }
      }
      expect(right ? rightOf : leftOf, greaterThan(20), reason: 'lamp $lamp');
      expect(right ? leftOf : rightOf, 0, reason: 'lamp $lamp');
      // Never through a wall: nothing outside the kitchen, which is all
      // the grid, and nothing in the top row (flattened onto its foot).
      for (var x = 0; x < 96; x++) {
        expect(alpha(x, 5), 0);
      }
    }
  });

  testWidgets('APP-UX-020 the opening animation: each object comes with its '
      'shadow, in step, never before or after it (owner, 2026-12-13)', (
    tester,
  ) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_kitchen());
    final cast = BoardCast.of(c, 0, art, GridLight.of(c), 0.09);
    // The table, the one object, on the middle square (4 of 3 by 3).
    final shadow = cast.each[4]!;
    expect(cast.each.keys, <int>[4]);
    final e = BoardEntrance.of(c);
    Future<List<(Symbol, List<dynamic>)>> at(double v) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox.fromSize(
              size: _box,
              child: Align(
                alignment: Alignment.topLeft,
                child: CaseGrid(
                  session: CaseSession(c),
                  gridIndex: 0,
                  onTapCell: (_) {},
                  numbers: false,
                  mode: Mode.detective,
                  boardIn: AlwaysStoppedAnimation<double>(v),
                ),
              ),
            ),
          ),
        ),
      );
      return _calls(tester);
    }

    List<int> pictures(List<(Symbol, List<dynamic>)> calls) => <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawPicture && identical(calls[i].$2.first, shadow))
          i,
    ];
    final table = art.drawing('objects/small_table')!;

    // Before the table comes in: neither it nor its shadow.
    var calls = await at(0.3);
    expect(_draws(calls, table), isEmpty);
    expect(pictures(calls), isEmpty);
    expect(_draws(calls, cast.shadows!), isEmpty);

    // On its way: its shadow drawn under it, both moved by the same shift.
    const v = 0.6;
    final flight = e.flight(0, v * e.totalMs);
    expect(flight, inExclusiveRange(0, BoardEntrance.travel));
    calls = await at(v);
    final drawnTable = _draws(calls, table);
    final drawnShadow = pictures(calls);
    expect(drawnTable, hasLength(1));
    expect(drawnShadow, hasLength(1));
    expect(drawnShadow.single, lessThan(drawnTable.single));
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final board = g.rectOf(0, 0).expandToInclude(g.rectOf(2, 2));
    final (shift, _) = BoardEntrance.at(
      flight,
      BoardEntrance.away(g.rectOf(1, 1), board),
    );
    expect(shift, isNot(Offset.zero));
    List<int> moves(int before) => <int>[
      for (var i = 0; i < before; i++)
        if (calls[i].$1 == #translate &&
            ((calls[i].$2[0] as double) - shift.dx).abs() < 1e-6 &&
            ((calls[i].$2[1] as double) - shift.dy).abs() < 1e-6)
          i,
    ];
    final forShadow = moves(drawnShadow.single);
    expect(forShadow, isNotEmpty, reason: 'the shadow flies with the table');
    expect(
      moves(drawnTable.single).where((int i) => i > drawnShadow.single),
      isNotEmpty,
      reason: 'the table by the same shift',
    );

    // Landed: the still board's one layer, no shadow of its own.
    calls = await at(1);
    expect(_draws(calls, cast.shadows!), hasLength(1));
    expect(pictures(calls), isEmpty);
  });

  testWidgets('APP-UX-038 on ice an object has a still reflection and no '
      'shadow, and a head reflects too', (tester) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase('''
case test-ice
title The Rink
setting home
area I Ice Rink
area G Garden
kind i block ice sculpture
grid Home 3 3
I.. Ii. G..
I.. I.. G..
I.. I.. G..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:2:1 B=1:1:3 D=1:3:2
''');
    final cast = BoardCast.of(c, 0, art, GridLight.of(c), 0.09);
    expect(cast.shadows, isNull, reason: 'none on ice');
    final rgba = await _pixels(tester, cast.ice!);
    int alpha(int x, int y) => rgba[(y * 96 + x) * 4 + 3];
    // The sculpture stands at (1, 2), its foot on row 31: the reflection
    // lies just under it, faint, and fades out.
    expect(alpha(48, 32), inInclusiveRange(60, 90));
    expect(alpha(48, 40), lessThan(alpha(48, 32)));
    expect(alpha(48, 20), 0);
    // Anna on the ice: her head is drawn twice, its reflection first.
    final s = CaseSession(c)..place(0, c.solution![0]);
    await _pump(tester, s);
    final calls = _calls(tester);
    expect(_draws(calls, art.drawing('people_heads/anna')!), hasLength(2));
  });

  test('APP-UX-038 the weather is seeded by the case: Christmas snows in '
      'about two cases of three, the others rain or snow in about one of '
      'five, in spells of 6 to 12 s', () {
    CaseDef named(String id) =>
        parseCase(_garden.replaceFirst('test-garden', id));
    var snowy = 0;
    var wet = 0;
    for (var n = 0; n < 300; n++) {
      final c = named('case-$n');
      final xmas = WeatherPlan.of(c, Mode.christmas);
      final plain = WeatherPlan.of(c, Mode.detective);
      if (xmas.kind == Weather.snow) snowy++;
      if (plain.kind != Weather.none) wet++;
      expect(xmas.kind, isNot(Weather.rain));
      // The same case, the same weather.
      expect(WeatherPlan.of(c, Mode.detective).spells, plain.spells);
      for (final (from, to) in plain.spells) {
        expect(to - from, inInclusiveRange(6, 12));
      }
    }
    expect(snowy, inInclusiveRange(170, 230));
    expect(wet, inInclusiveRange(35, 90));
  });

  testWidgets('APP-UX-038 rain falls only on the squares in the open, and '
      'not at all on a still board', (tester) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    // A kitchen beside a garden, on a case whose seed rains.
    String text(String id) =>
        '''
case $id
title The Shower
setting home
area K Kitchen
area G Garden
kind t block tree
grid Home 3 3
K.. G.. G..
K.. G.. G..
K.. Gt. G..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:2:2 B=1:1:1 D=1:3:3
''';
    late CaseDef c;
    late WeatherPlan plan;
    for (var n = 0; ; n++) {
      c = parseCase(text('rain-$n'));
      plan = WeatherPlan.of(c, Mode.detective);
      if (plan.kind == Weather.rain) break;
    }
    expect(openSquares(c, 0), hasLength(6));
    final t = plan.spells.first.$1 + 2;
    expect(plan.fallingAt(t), isTrue);
    final s = CaseSession(c);
    await _pump(tester, s, life: ValueNotifier<double>(t));
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final kitchen = g.rectOf(0, 0).expandToInclude(g.rectOf(2, 0));
    final rain = <Offset>[
      for (final (method, args) in _calls(tester))
        if (method == #drawRawPoints &&
            (args[2] as Paint).color.toARGB32() == 0xB3AEE6F5)
          for (var i = 0; i < (args[1] as Float32List).length; i += 2)
            Offset(
              (args[1] as Float32List)[i],
              (args[1] as Float32List)[i + 1],
            ),
    ];
    // Eight streaks of four pixels a square in the open.
    expect(rain, hasLength(6 * 8 * 4));
    // Each starts in the open; only a pixel of a streak's lean may reach
    // the wall's edge, where the clip of the open squares stops it.
    final p = g.cell / gridArt;
    expect(rain.where((Offset o) => o.dx < kitchen.right - 2 * p), isEmpty);
    // The Motion switch off: the very same board without a drop.
    await _pump(tester, s);
    expect(_calls(tester).where((call) => call.$1 == #drawRawPoints), isEmpty);
  });

  testWidgets('APP-UX-038 the Motion switch off stops everything: no '
      'creature, no bob, no weather; the clock never starts with reduced '
      'motion or in a test', (tester) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase('''
case test-pond
title The Pond
setting home
area G Garden
area P Pond
kind t block tree
kind b sit boat
grid Home 3 3
Gt. G.. G..
G.. Pb. P..
G.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:2:2 D=1:3:1
''');
    final life = LifePlan.of(c, 0);
    expect(life.isEmpty, isFalse, reason: 'a sparrow for the tree');
    final s = CaseSession(c);
    // A moment a creature visits and the boat is up.
    final visit = life.visits.first;
    var t = visit.$2 + 1;
    final boat = c.cells.firstWhere((Cell x) => x.kind >= 0 && x.row == 1);
    while (bobAt(boat.index, t) == 0 && t < visit.$3 - 0.1) {
      t += 0.1;
    }
    await _pump(tester, s, life: ValueNotifier<double>(t));
    final moving = _calls(tester);
    await _pump(tester, s);
    final still = _calls(tester);
    final sprites = <ui.Image>{
      for (final k in Critter.values)
        for (var n = 0; n < k.frames; n++) art.drawing(k.drawing(n))!,
    };
    int count(List<(Symbol, List<dynamic>)> calls) => calls
        .where(
          (call) =>
              call.$1 == #drawImageRect && sprites.contains(call.$2.first),
        )
        .length;
    expect(count(moving), 1);
    expect(count(still), 0);
    Rect boatAt(List<(Symbol, List<dynamic>)> calls) {
      // The last draw of the boat is the boat; any before, its reflection.
      final at = _draws(calls, art.drawing('objects/boat')!).last;
      return calls[at].$2[2] as Rect;
    }

    expect(
      boatAt(moving),
      boatAt(still),
      reason:
          'the same place, moved by '
          'the canvas',
    );
    expect(bobAt(boat.index, null), 0);
    // The clock: never with reduced motion, never while the app has not
    // allowed it (the tests), and running when both say yes.
    final weatherCase = parseCase(_garden);
    for (final (allowed, still, runs) in <(bool, bool, bool)>[
      (false, false, false),
      (true, true, false),
      (true, false, true),
    ]) {
      BoardLife.allowed.value = allowed;
      final motion = CaseMotion(const TestVSync(), weatherCase)
        ..start(still: still, mode: Mode.christmas);
      expect(motion.life != null, runs, reason: '$allowed $still');
      motion.dispose();
    }
    BoardLife.allowed.value = false;
  });

  test('APP-UX-038 a flame flickers by its own pixels, a waterfall falls '
      'by its own, and each state is fixed by the square and the time', () {
    final rgba = Uint8List.fromList(<int>[
      0xF5, 0xC9, 0x4A, 0xFF, // brass light
      0xE8, 0x50, 0x4A, 0xFF, // red light
      0x10, 0x20, 0x30, 0xFF, // the stove's iron
    ]);
    final frames = flameFrames(rgba)!;
    expect(frames, hasLength(3));
    expect(frames[1].sublist(0, 3), <int>[0xE8, 0x50, 0x4A]);
    expect(frames[2].sublist(0, 3), <int>[0xC9, 0x8A, 0x1E]);
    expect(frames[1].sublist(8, 11), <int>[0x10, 0x20, 0x30]);
    expect(flameFrames(Uint8List.fromList(<int>[0, 0, 0, 255])), isNull);
    expect(flickerAt(5, 1.234), flickerAt(5, 1.234));
    expect(flickerAt(5, null), 0);
    expect(breathAt(null), 1);
    expect(breathAt(0.75), closeTo(1.03, 1e-9));
    expect(Art.framesKind('objects/candle_2'), 'flame');
    expect(Art.framesKind('vintage/objects/stove'), 'flame');
    expect(Art.framesKind('objects/waterfall'), 'falls');
    // The water floor blinks no more (owner, 2026-12-11): no frames.
    expect(Art.framesKind('floors/water'), isNull);
    expect(Art.framesKind('objects/chair'), isNull);
  });

  test('APP-UX-038 the floats on the water bob out of step: each its own '
      'pace and phase, seeded by its first square (owner, 2026-12-13)', () {
    final c = parseCase('''
case test-sea
title The Sea
setting beach
area S Sea
area D Sand
kind s sit surfboard
kind m sit air mattress
kind k block small rock
grid Beach 3 3
Ss. Ss. D..
S.. Sm. D..
Sk. S.. D..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:1 B=1:3:3 D=1:2:2
''');
    final groups = objectsOf(c);
    List<int> at(int row, int col) =>
        groups.firstWhere((g) => g.contains(c.grids.first.cellAt[row][col]));
    final board = at(0, 0), mattress = at(1, 1), rock = at(2, 0);
    expect(bobPeriodOf(board.first), isNot(bobPeriodOf(mattress.first)));
    for (final g in <List<int>>[board, mattress]) {
      expect(
        bobPeriodOf(g.first),
        inInclusiveRange(0.8 * bobPeriod, 1.2 * bobPeriod),
      );
    }
    final ups = <(int, int)>[
      for (var t = 0.0; t < 20; t += 0.1)
        (floatBob(c, board, t), floatBob(c, mattress, t)),
    ];
    expect(ups.any((u) => u.$1 != u.$2), isTrue, reason: 'not in step');
    expect(ups.map((u) => u.$1).toSet(), <int>{-1, 0, 1});
    // A rock on the water does not float; still, nothing bobs.
    expect(
      <int>{for (var t = 0.0; t < 5; t += 0.1) floatBob(c, rock, t)},
      <int>{0},
    );
    expect(floatBob(c, board, null), 0);
  });

  testWidgets('APP-UX-038 a head on a float bobs with it, by the same '
      'offset as its float, and is still when the board is', (tester) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase('''
case test-pond
title The Pond
setting home
area G Garden
area P Pond
kind b sit boat
grid Home 3 3
G.. G.. G..
G.. Pb. P..
G.. P.. Pb.
person A Anna f
person B Ben m
silent D Dan m
solution A=1:2:2 B=1:1:3 D=1:3:1
''');
    final boat = c.grids.first.cellAt[1][1];
    final other = c.grids.first.cellAt[2][2];
    final s = CaseSession(c)..place(0, boat);
    final group = objectsOf(c).firstWhere((g) => g.contains(boat));
    // A moment the boat is up and the other boat is not, out of step.
    var t = 0.0;
    while ((floatBob(c, group, t) == 0 || bobAt(other, t) == bobAt(boat, t)) &&
        t < 100) {
      t += 0.05;
    }
    final head = art.drawing('people_heads/anna')!;
    final boatImage = art.drawing('objects/boat')!;
    Rect last(List<(Symbol, List<dynamic>)> calls, ui.Image image) =>
        calls[_draws(calls, image).last].$2[2] as Rect;
    await _pump(tester, s, life: ValueNotifier<double>(t));
    final moving = _calls(tester);
    await _pump(tester, s);
    final still = _calls(tester);
    final rose = last(still, head).top - last(moving, head).top;
    // The boat is moved by the canvas: a translate straight up or down
    // before its last draw, by its bob; the head by the same.
    final drawn = _draws(moving, boatImage).last;
    final ups = <double>[
      for (final call in moving.sublist(0, drawn))
        if (call.$1 == #translate && call.$2[0] == 0) -(call.$2[1] as double),
    ];
    expect(rose, isNot(0));
    expect(
      ups,
      contains(closeTo(rose, 1e-6)),
      reason: 'the head rides with its boat',
    );
    expect(_draws(still, head), isNotEmpty);
  });

  testWidgets('GEN-103 a head on a ski chair bobs with it, the cable is '
      'drawn only between the pylons, and the still board is still', (
    tester,
  ) async {
    final art = await _art(tester);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_ski);
    final chair = c.grids.first.cellAt[1][1];
    final s = CaseSession(c)..place(0, chair);
    final group = objectsOf(c).firstWhere((g) => g.contains(chair));
    var t = 0.0;
    while (floatBob(c, group, t) == 0 && t < 100) {
      t += 0.05;
    }
    expect(floatBob(c, group, t), isNot(0), reason: 'a chair bobs anywhere');
    expect(floatBob(c, group, null), 0, reason: 'still: no bob');
    final head = art.drawing('people_heads/anna')!;
    final chairImage = art.drawing('objects/ski_chair')!;
    Rect last(List<(Symbol, List<dynamic>)> calls, ui.Image image) =>
        calls[_draws(calls, image).last].$2[2] as Rect;
    await _pump(tester, s, life: ValueNotifier<double>(t));
    final moving = _calls(tester);
    await _pump(tester, s);
    final still = _calls(tester);
    final rose = last(still, head).top - last(moving, head).top;
    final drawn = _draws(moving, chairImage).last;
    final ups = <double>[
      for (final call in moving.sublist(0, drawn))
        if (call.$1 == #translate && call.$2[0] == 0) -(call.$2[1] as double),
    ];
    expect(rose, isNot(0));
    expect(ups, contains(closeTo(rose, 1e-6)), reason: 'rides its chair');
    // Two cables, each from the pylon at the top to the pylon at the
    // bottom, either side of the column's middle: nowhere else.
    final lines = <(Offset, Offset)>[
      for (final call in still)
        if (call.$1 == #drawLine &&
            (call.$2[2] as Paint).color.toARGB32() == cableInk.toARGB32())
          (call.$2[0] as Offset, call.$2[1] as Offset),
    ];
    // The board is three squares wide: the column's middle is its middle.
    final width = _box.width;
    expect(lines, hasLength(2));
    final gap = (lines[0].$1.dx - lines[1].$1.dx).abs();
    expect(gap, greaterThan(0));
    for (final (a, b) in lines) {
      expect(a.dx, b.dx, reason: 'down the column');
      expect(b.dy - a.dy, greaterThan(gap * 2), reason: 'pylon to pylon');
    }
    expect(
      (lines[0].$1.dx + lines[1].$1.dx) / 2,
      closeTo(width / 2, 2),
      reason: 'either side of the lift',
    );
  });
}

/// A ski lift of three squares (GEN-103): a pylon in the Summit, a chair on
/// the Piste, a pylon in the Car Park.
const String _ski = '''
case test-ski
setting ski
area S Summit
area P Piste
area C Car Park
kind i block pylon
kind 3 sit ski chair
grid Ski 3 3
S.. Si. S..
S.. P3. P..
S.. Ci. C..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:2:2 B=1:3:1 D=1:1:3
''';
