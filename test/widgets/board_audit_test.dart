// The emulator audit of build 309ad73 (2026-12-12, TODO.md, "The emulator
// audit of build 309ad73"; docs/features/BoardLife.md, section 12): the X of
// a wrong piece over a counter's front, a name drawn faint over a head it
// cannot leave, the tops of a table on its own squares, no wider than its
// face and out of a name's box, the snails only on free squares and on a hard
// floor only in a shower, the sparrow's flight, the flame's frames and light.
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
import 'package:ruby/widgets/piece.dart';

const Size _box = Size(360, 360);

Future<ui.Image> _drawing(int w, int h, Rect solid) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(solid, Paint()..color = const Color(0xFFD99A5B));
  return recorder.endRecording().toImage(w, h);
}

List<(Symbol, List<dynamic>)> _calls(WidgetTester tester) {
  final calls = <(Symbol, List<dynamic>)>[];
  expect(
    find.byKey(const ValueKey<String>('grid')),
    paints..everything((Symbol method, List<dynamic> args) {
      calls.add((method, method == #drawParagraph ? <dynamic>[] : args));
      return true;
    }),
  );
  return calls;
}

Future<void> _pump(WidgetTester tester, CaseSession s) => tester.pumpWidget(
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
            onTapCell: (_) {},
            numbers: false,
          ),
        ),
      ),
    ),
  ),
);

/// A bar: a bar counter across the middle row, a lawn below.
const String _bar = '''
case test-audit-bar
title The Bar
setting hotel
area B Bar
area G Garden
kind c block bar counter
grid Hotel 3 3
B.. B.. B..
Bc1 Bc1 B..
G.. G.. G..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:1 B=1:3:2 D=1:2:3
''';

/// A lawn of one square beside a pond: a name with nowhere else to go.
const String _row = '''
case test-audit-row
title The Row
setting park
area G Lawn
area P Pond
grid Park 3 3
G.. P.. P..
P.. P.. P..
P.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:1 B=1:2:2 D=1:3:3
''';

/// A park: a bush on the lawn, a bush on the gravel path.
const String _park = '''
case test-audit-park
title The Park
setting park
area G Lawn
area W Path
kind b block bush
grid Park 3 3
Gb. G.. G..
G.. G.. G..
W.. Wb. W..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:3:1 D=1:2:2
''';

/// A kitchen with a small table on the first square.
const String _kitchen = '''
case test-audit-kitchen
title The Kitchen
setting home
area K Kitchen
area H Hall
kind t block small table
grid Home 3 3
Kt. K.. K..
H.. H.. H..
H.. H.. H..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:2 B=1:2:1 D=1:3:3
''';

void main() {
  // The old look, one dark line on every area border: what these tests
  // read (the borders of docs/Borders.md are border_paint_test's).
  setUp(() => drawnBorders = false);
  tearDown(() => drawnBorders = true);
  testWidgets('APP-GAM-015 the X of a piece on a wrong square is drawn over '
      'everything, the objects too', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_bar);
    // Ben in the Bar's top row, where he is not: wrong.
    final s = CaseSession(c)..place(1, c.grids.first.cellAt[0][1]);
    await _pump(tester, s);
    final calls = _calls(tester);
    final xs = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawLine &&
            (calls[i].$2[2] as Paint).color.toARGB32() ==
                standingRed.toARGB32())
          i,
    ];
    expect(xs, isNotEmpty);
    final drawings = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawImageRect || calls[i].$1 == #drawPath) i,
    ];
    expect(xs.first, greaterThan(drawings.last));
  });

  testWidgets('APP-UX-008 a name that cannot leave a head is drawn faint over '
      'it; one that does not cover a head is drawn whole', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_row);
    // Anna under "Lawn", one square: no bottom wall and no free corner to
    // go to (rule 6, owner 2026-12-13; a Lawn of a whole row moves to its
    // top right since).
    final s = CaseSession(c)..place(0, c.solution![0]);
    await _pump(tester, s);
    var calls = _calls(tester);
    bool faint(int i) =>
        calls[i].$1 == #saveLayer &&
        ((calls[i].$2[1] as Paint).color.a - tabOverHead).abs() < 0.01;
    final tabs = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawPath) i,
    ];
    expect(tabs, hasLength(2));
    final faintAt = <int>[
      for (var i = 0; i < calls.length; i++)
        if (faint(i)) i,
    ];
    expect(faintAt, hasLength(1), reason: 'only the Lawn over Anna');
    expect(faintAt.single, lessThan(tabs.first));
    // Nobody under it: whole.
    await _pump(tester, CaseSession(c));
    calls = _calls(tester);
    expect(<int>[
      for (var i = 0; i < calls.length; i++)
        if (faint(i)) i,
    ], isEmpty);
  });

  testWidgets('APP-UX-054 APP-UX-079 APP-UX-038 a table takes the first top '
      'that fits its face and stands clear of its squares and of a name; tops '
      "are cut at the table's own squares across, and a row-1 table's top "
      "rises whole over the board's top wall", (tester) async {
    // The table on row 2 of its own room, no wall at its top: there a top
    // rising past its squares counts as hidden.
    final c = parseCase(
      _kitchen
          .replaceAll('\r\n', '\n')
          .replaceFirst(
            'Kt. K.. K..\nH.. H.. H..\nH.. H.. H..',
            'K.. K.. K..\nKt. K.. K..\nH.. H.. H..',
          )
          .replaceFirst('A=1:1:2 B=1:2:1 D=1:3:3', 'A=1:1:2 B=1:3:1 D=1:2:3'),
    );
    final images = <String, ui.Image>{};
    await tester.runAsync(() async {
      // A small table rising 10 above its square, its face rows 16 to 24
      // of 42 (6 to 14 of its square), 22 pixels wide.
      images['objects/small_table_blank'] = await _drawing(
        32,
        42,
        const Rect.fromLTWH(5, 16, 22, 26),
      );
      images['objects/small_table'] = images['objects/small_table_blank']!;
      // Too wide (26), too tall (30), and one that fits (16 by 6).
      images['tops/teapot'] = await _drawing(
        32,
        32,
        const Rect.fromLTWH(3, 22, 26, 10),
      );
      images['tops/bread_basket'] = await _drawing(
        32,
        32,
        const Rect.fromLTWH(10, 2, 12, 30),
      );
      images['tops/fruit_bowl'] = await _drawing(
        32,
        32,
        const Rect.fromLTWH(8, 26, 16, 6),
      );
    });
    final table = images['objects/small_table_blank']!;
    Rect box(String name) => switch (name) {
      'teapot' => const Rect.fromLTRB(3 / 32, 22 / 32, 29 / 32, 1),
      'bread_basket' => const Rect.fromLTRB(10 / 32, 2 / 32, 22 / 32, 1),
      _ => const Rect.fromLTRB(8 / 32, 26 / 32, 24 / 32, 1),
    };
    Art art() => Art(
      images,
      faces: <ui.Image, Rect>{
        table: const Rect.fromLTRB(5 / 32, 16 / 42, 27 / 32, 24 / 42),
      },
      figureBoxes: <ui.Image, Rect>{
        for (final name in <String>['teapot', 'bread_basket', 'fruit_bowl'])
          if (images['tops/$name'] case final ui.Image top) top: box(name),
      },
    );
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    final square = g.rectOf(1, 0);
    Rect seen((ui.Image, Rect) top, String name) {
      final b = box(name);
      final r = top.$2;
      return Rect.fromLTRB(
        r.left + b.left * r.width,
        r.top + b.top * r.height,
        r.left + b.right * r.width,
        r.top + b.bottom * r.height,
      );
    }

    // No name: the fruit bowl, the first that fits and stands clear.
    var objects = BoardObjects(c, g, art(), wallShare: 0.09);
    var laid = objects.layout(objects.order(0).single)!;
    expect(laid.tops, hasLength(1));
    expect(identical(laid.tops.single.$1, images['tops/fruit_bowl']), isTrue);
    expect(seen(laid.tops.single, 'fruit_bowl').top, greaterThan(square.top));
    // A name's box over the top of the square, 7 art pixels deep: the bowl
    // (6 tall, its foot laid at 12.4) steps down out of it, its foot still
    // on the face (rows 6 to 14 of the square).
    const label = Rect.fromLTRB(0, 1, 1, 1 + 7 / 32);
    objects = BoardObjects(
      c,
      g,
      art(),
      wallShare: 0.09,
      labels: const <Rect>[label],
    );
    laid = objects.layout(objects.order(0).single)!;
    final bowl = seen(laid.tops.single, 'fruit_bowl');
    final p = g.cell / gridArt;
    expect(bowl.top, greaterThanOrEqualTo(square.top + 7 * p - 0.5));
    expect(bowl.bottom, lessThanOrEqualTo(square.top + 14 * p + 0.5));

    // Only the tall basket, on a table of row 1 under the board's top wall:
    // drawn, cut at the table's own square across only.
    images
      ..remove('tops/teapot')
      ..remove('tops/fruit_bowl');
    Art.loaded.value = art();
    addTearDown(() => Art.loaded.value = null);
    await _pump(tester, CaseSession(parseCase(_kitchen)));
    final calls = _calls(tester);
    final basket = <int>[
      for (var i = 0; i < calls.length; i++)
        if (calls[i].$1 == #drawImageRect &&
            identical(calls[i].$2.first, images['tops/bread_basket']))
          i,
    ];
    expect(basket, hasLength(1));
    final clip = <Rect>[
      for (var i = basket.single - 1; i >= 0; i--)
        if (calls[i].$1 == #clipPath) (calls[i].$2.first as Path).getBounds(),
    ].first;
    // Over the board's top wall, a square up (owner, 2026-12-18: "Rise
    // over the top wall"; from under it, A-18 of 2026-12-12, until then).
    final first = g.rectOf(0, 0);
    expect(clip.top, closeTo(first.top - g.cell, 0.01));
    expect(clip.bottom, closeTo(first.bottom, 0.01));
    expect(clip.left, closeTo(first.left, 0.01));

    // Under a wall between two areas (the Kitchen's table under the
    // Hall's wall): uncut over it, a square up (owner, 2026-12-16, a card
    // reader cut on a Cafe's counter: "Let it rise over the wall").
    final inner = parseCase(
      _kitchen
          .replaceAll('\r\n', '\n')
          .replaceFirst(
            'Kt. K.. K..\nH.. H.. H..\nH.. H.. H..',
            'H.. H.. H..\nKt. K.. K..\nK.. K.. K..',
          )
          .replaceFirst('A=1:1:2 B=1:2:1 D=1:3:3', 'A=1:1:2 B=1:2:3 D=1:3:1'),
    );
    await _pump(tester, CaseSession(inner));
    final calls2 = _calls(tester);
    final basket2 = calls2.lastIndexWhere(
      (k) =>
          k.$1 == #drawImageRect &&
          identical(k.$2.first, images['tops/bread_basket']),
    );
    expect(basket2, greaterThan(0));
    final clip2 = <Rect>[
      for (var i = basket2 - 1; i >= 0; i--)
        if (calls2[i].$1 == #clipPath) (calls2[i].$2.first as Path).getBounds(),
    ].first;
    final under = g.rectOf(1, 0);
    expect(clip2.top, closeTo(under.top - g.cell, 0.01));
  });

  test('APP-UX-038 a top wider than its face is drawn smaller on whole '
      'device pixels', () {
    // 3 device pixels an art pixel, to two thirds: 2.
    expect(shrunkPixel(1, 3, 0.7), closeTo(2 / 3, 1e-9));
    // Never under one device pixel.
    expect(shrunkPixel(1, 3, 0.1), closeTo(1 / 3, 1e-9));
    expect(shrunkPixel(1, 3, 1.2), 1);
    // Not on whole device pixels: in proportion.
    expect(shrunkPixel(1.1, 1, 0.5), closeTo(0.55, 1e-9));
  });

  test('APP-UX-038 a snail comes only on a free square: never on a plant, '
      'beside it; on a hard floor only in a shower and a moment after', () {
    final c = parseCase(_park);
    final plan = LifePlan.of(c, 0);
    final snails = <int>{
      for (final (spot, _, _) in plan.visits)
        if (spot.kind == Critter.snail) spot.square,
    };
    expect(snails, isNotEmpty);
    for (final s in snails) {
      expect(c.cells[s].kind, lessThan(0), reason: 'square $s is free');
    }
    final path = <int>{
      for (final x in c.cells)
        if (x.area == 1) x.index,
    };
    expect(
      snails.intersection(path),
      isEmpty,
      reason: 'dry: none on the path, by its bush neither',
    );
    // The lawn bush's snail beside it: on its right.
    expect(snails, contains(c.grids.first.cellAt[0][1]));
    const rain = WeatherPlan(Weather.rain, <(double, double)>[(20, 30)]);
    final wet = <(LifeSpot, double, double)>[
      for (final v in LifePlan.of(c, 0, rain).visits)
        if (v.$1.kind == Critter.snail && path.contains(v.$1.square)) v,
    ];
    expect(wet, hasLength(1));
    final (spot, from, to) = wet.single;
    expect(c.cells[spot.square].kind, lessThan(0));
    expect(from, inInclusiveRange(20, 30));
    expect(to, inInclusiveRange(30, 30 + rainSnailStays));
  });

  test('APP-UX-038 a sparrow flies in and off for over a second, a good way, '
      'facing the way it flies, from either side', () {
    final sides = <bool>{};
    for (var square = 0; square < 12; square++) {
      final spot = (kind: Critter.sparrow, square: square, area: 0);
      for (final arriving in <bool>[true, false]) {
        // A step through the flight.
        double at(double u) => arriving ? u : 12 - flightTime + u;
        final a = critterAt(
          spot,
          at(0.2),
          arriving ? 12 - at(0.2) : flightTime - 0.2,
        );
        final b = critterAt(
          spot,
          at(0.3),
          arriving ? 12 - at(0.3) : flightTime - 0.3,
        );
        final moved = b.foot.dx - a.foot.dx;
        expect(moved, isNot(0));
        // The drawing faces right: flying left it is mirrored.
        expect(a.flip, moved < 0, reason: 'square $square');
        expect(a.frame, isNot(0), reason: 'flapping');
        sides.add(moved < 0);
      }
      // A good way off at the start of the flight.
      final start = critterAt(spot, 0, 12);
      expect(start.foot.dy, lessThan(4 - flightReach * 0.9));
    }
    expect(flightTime, greaterThanOrEqualTo(1));
    expect(sides, <bool>{true, false});
  });

  test("APP-UX-038 a flame's frame stays 80 to 240 ms and is always another "
      'frame when it changes; its light wanders between 0.84 and 1.10', () {
    final shown = <int>[
      for (var n = 0; n < 2000; n++) flameFrameAt(7, 3, n * flameTick + 0.001),
    ];
    final stays = <int>[];
    var run = 1;
    for (var i = 1; i < shown.length; i++) {
      if (shown[i] == shown[i - 1]) {
        run++;
      } else {
        stays.add(run);
        run = 1;
      }
    }
    // Ticks of 40 ms: 2 to 6 (never the same frame twice running, so a
    // change always shows).
    expect(stays.skip(1).every((int s) => s >= 2 && s <= 6), isTrue);
    expect(stays.toSet().length, greaterThan(2), reason: 'uneven');
    expect(shown.toSet(), <int>{0, 1, 2});
    expect(flickerAt(7, 1.5), flameFrameAt(7, 3, 1.5));
    expect(flameFrameAt(7, 3, null), 0);
    var low = 2.0;
    var high = 0.0;
    for (var t = 0.0; t < 20; t += 0.01) {
      final a = flameLightAt(3, t);
      expect(a, inInclusiveRange(flameLow, flameHigh));
      low = a < low ? a : low;
      high = a > high ? a : high;
    }
    expect(high - low, greaterThan(0.15), reason: 'stronger than 0.16 wide');
  });
}
