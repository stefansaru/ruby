// The owner's phone review of the Detective redraw (2026-12-11; TODO.md,
// "The phone review of the Detective redraw and the new board";
// docs/features/BoardLife.md, section 9): calm waves on the water that never
// blink, the train's cars bobbing while the platform stays still,
// the floors painted by code as one texture across each area, the
// waterfall's frames, and a top on a blank table.
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/floor_paint.dart';
import 'package:ruby/widgets/life_frames.dart';
import 'package:ruby/widgets/station_paint.dart' show carHeadShare;

const Size _box = Size(360, 360);

Future<ui.Image> _drawing(int w, int h, Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(
    Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
    Paint()..color = colour,
  );
  return recorder.endRecording().toImage(w, h);
}

Future<Map<String, ui.Image>> _images(
  WidgetTester tester,
  Map<String, (int, int)> sizes,
) async {
  final out = <String, ui.Image>{};
  await tester.runAsync(() async {
    var n = 0;
    for (final MapEntry(key: key, value: (w, h)) in sizes.entries) {
      out[key] = await _drawing(w, h, Color(0xFF102030 + 0x111111 * n++));
    }
  });
  return out;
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

/// Where [image] is drawn, in the order of the calls.
List<Rect> _drawnAt(List<(Symbol, List<dynamic>)> calls, ui.Image image) =>
    <Rect>[
      for (final (method, args) in calls)
        if (method == #drawImageRect && identical(args.first, image))
          args[2] as Rect,
    ];

Future<void> _pump(
  WidgetTester tester,
  CaseSession s, {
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
            life: life,
          ),
        ),
      ),
    ),
  ),
);

/// A pond beside a garden, on the park.
const String _pond = '''
case test-pond-waves
title The Pond
setting park
area G Lawn
area P Pond
kind b block bush
grid Park 3 3
Gb. G.. G..
P.. P.. P..
P.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:2:2 D=1:3:1
''';

/// A station of two cars two squares wide (the Engine and 1st Class) on a
/// track down the second and third columns, a platform each side (GEN-100).
const String _train = '''
case test-train-bob
title The Train
setting train
area E Engine
area F 1st Class
area P Platform 1
area Q Platform 2
kind h block train nose
kind p sit driver seat
kind c sit train seat
kind j block street lamp
grid Front 4 4
P.. Eha Eha Q..
P.. Ep. E.. Q..
P.. Fc. F.. Q..
P.. F.. F.. Qj.
person A Anna f
person B Ben m
person C Cora f
silent D Dan m
solution A=1:3:2 B=1:2:4 C=1:1:1 D=1:4:3
''';

void main() {
  test('APP-UX-038 the waves on the water never blink: from one moment to '
      'the next each moves, grows or fades a little, and a still board shows '
      'them at rest', () {
    const area = FloorArea(0, 32, 96, 64, 12345);
    expect(wavesOf(area, 6, null), wavesOf(area, 6, null));
    expect(wavesOf(area, 6, null), hasLength(waveCount(6)));
    const dt = 0.04;
    var moved = false;
    for (var t = 0.0; t < 60; t += dt) {
      for (var i = 0; i < waveCount(6); i++) {
        final a = waveAt(area, 6, i, t);
        final b = waveAt(area, 6, i, t + dt);
        if (a == null || b == null) {
          // Born or gone: only ever small and faint.
          final w = a ?? b;
          if (w != null) expect(w.alpha, lessThan(0.25));
          continue;
        }
        expect((b.alpha - a.alpha).abs(), lessThan(0.12));
        expect((b.x - a.x).abs(), lessThan(0.3));
        expect((b.y - a.y).abs(), lessThan(0.05));
        if (b.x != a.x) moved = true;
      }
    }
    expect(moved, isTrue);
  });

  testWidgets('APP-UX-038 the water floor is painted, not a blinking '
      'drawing, and its waves move between two moments', (tester) async {
    final images = await _images(tester, <String, (int, int)>{
      'floors/water': (32, 32),
      'floors/grass': (32, 32),
    });
    final art = Art(images);
    Art.loaded.value = art;
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_pond);
    final s = CaseSession(c);
    expect(art.framesOf(images['floors/water']!), isNull);
    List<Rect> crests(List<(Symbol, List<dynamic>)> calls) => <Rect>[
      for (final (method, args) in calls)
        if (method == #drawRect &&
            (args[1] as Paint).color.toARGB32() & 0xFFFFFF == 0xAEE6F5)
          args.first as Rect,
    ];
    await _pump(tester, s, life: ValueNotifier<double>(3));
    final at3 = _calls(tester);
    await _pump(tester, s, life: ValueNotifier<double>(3.1));
    final later = crests(_calls(tester));
    final before = crests(at3);
    // Up to two waves a square of water, some resting unseen.
    expect(before.length, inInclusiveRange(4, 12));
    expect(later.length, inInclusiveRange(4, 12));
    expect(later, isNot(before), reason: 'they move');
    // The water's drawing is never laid: its floor is painted.
    expect(_drawnAt(at3, images['floors/water']!), isEmpty);
  });

  test('APP-UX-038 the cars of a train standing at its station bob (owner, '
      '2026-12-12): straight up and down, a device pixel at most, slower than '
      'a float, each car a little out of step; still, they do not', () {
    final c = parseCase(_train);
    final cars = trainCars(c, 0);
    expect(cars, hasLength(2));
    final engine = c.areas.indexWhere((a) => a.name == 'Engine');
    final first = c.areas.indexWhere((a) => a.name == '1st Class');
    expect(cars[engine], 0, reason: 'from the top, the engine first');
    expect(cars[first], 1);
    expect(trainBobOf(c, 0, null), isEmpty, reason: 'still');
    var apart = false;
    var moved = false;
    for (var t = 0.0; t < 8; t += 0.05) {
      final bob = trainBobOf(c, 0, t, dpr: 2);
      expect(bob.keys.toSet(), <int>{engine, first});
      for (final o in bob.values) {
        expect(o.dx, 0);
        expect(o.dy.abs(), lessThanOrEqualTo(0.5), reason: 'one of 2 dpr');
        // Whole device pixels.
        expect((o.dy * 2).roundToDouble(), o.dy * 2);
        if (o.dy != 0) moved = true;
      }
      if (bob[engine] != bob[first]) apart = true;
      // A step of a device pixel at most between two frames.
      expect(
        (trainBobAt(0, t + 0.05) - trainBobAt(0, t)).abs(),
        lessThanOrEqualTo(1),
      );
    }
    expect(moved, isTrue);
    expect(apart, isTrue, reason: 'a little out of step');
    expect(trainBobAt(0, null), 0);
    expect(trainBobPeriod, greaterThan(bobPeriod));
    expect(trainCars(parseCase(_pond), 0), isEmpty);
    // The quick step since 2026-12-12: pigeons visit its platforms
    // (critters.dart); the slow one of 100 ms for its bob alone before.
    expect(lifeStep(c, Mode.detective), const Duration(milliseconds: 40));
  });

  testWidgets('APP-UX-038 a person inside a car of a station is drawn a '
      'little smaller, under its shell, and bobs with the car; one on the '
      'platform does neither (GEN-100)', (tester) async {
    final images = await _images(tester, <String, (int, int)>{
      'people_heads/anna': (48, 48),
      'people_heads/cora': (48, 48),
      'objects/train_seat': (32, 32),
      'objects/driver_seat': (32, 32),
      'wide/train_nose_n': (64, 32),
      'objects/street_lamp': (32, 32),
    });
    Art.loaded.value = Art(images);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_train);
    final s = CaseSession(c)
      ..place(0, c.solution![0])
      ..place(2, c.solution![2]);
    await _pump(tester, s);
    final still = _calls(tester);
    // When the 1st Class, the second car from the top, is lifted.
    const t = 1.4;
    expect(trainBobAt(1, t), 1);
    await _pump(tester, s, life: ValueNotifier<double>(t));
    final alive = _calls(tester);
    final anna = images['people_heads/anna']!;
    final cora = images['people_heads/cora']!;
    final inCar = _drawnAt(still, anna).last;
    final outside = _drawnAt(still, cora).last;
    expect(
      inCar.width / outside.width,
      closeTo(carHeadShare / headShare, 1e-6),
    );
    final dpr = tester.view.devicePixelRatio;
    final lifted = _drawnAt(alive, anna).last;
    expect(lifted.left, closeTo(inCar.left, 1e-6));
    expect(lifted.width, closeTo(inCar.width, 1e-6));
    expect(lifted.top, closeTo(inCar.top - 1 / dpr, 1e-6));
    expect(_drawnAt(alive, cora).last, outside);
    // The nose is drawn heading up, away from its cab below, across both
    // squares of the engine's front line.
    final nose = _drawnAt(still, images['wide/train_nose_n']!);
    expect(nose, isNotEmpty);
    expect(nose.single.width, closeTo(2 * nose.single.height, 1e-6));
  });

  test('APP-UX-038 a painted floor runs on across its area without a repeat '
      'at the square size, and is the same for the same case', () {
    // The water is plain: its texture is its waves (above).
    for (final floor in codeFloors.difference(<String>{'water'})) {
      const area = FloorArea(0, 0, 96, 96, 777);
      List<int> block(int col, int row) => <int>[
        for (var y = 0; y < 32; y++)
          for (var x = 0; x < 32; x++)
            floorPixel(floor, col * 32 + x, row * 32 + y, area),
      ];
      final first = block(0, 0);
      expect(first.toSet().length, greaterThan(1), reason: '$floor: a texture');
      expect(first.toSet().length, lessThanOrEqualTo(8), reason: floor);
      expect(block(1, 0), isNot(first), reason: '$floor across');
      expect(block(0, 1), isNot(first), reason: '$floor down');
      expect(block(1, 1), isNot(first), reason: '$floor diagonal');
      expect(block(0, 0), first, reason: '$floor: the same twice');
    }
    final c = parseCase(_pond);
    final again = parseCase(_pond);
    final other = parseCase(_pond.replaceFirst('test-pond-waves', 'other'));
    expect(floorAreas(c, 0)[0]!.seed, floorAreas(again, 0)[0]!.seed);
    expect(floorAreas(c, 0)[0]!.seed, isNot(floorAreas(other, 0)[0]!.seed));
    // The area's box, in art pixels: the Pond is rows 2 and 3.
    final pond = floorAreas(c, 0)[1]!;
    expect((pond.left, pond.top, pond.width, pond.height), (0, 32, 96, 64));
    // The organic floors keep a drawing, mirrored by column and by row.
    expect(codeFloors.intersection(stitchedFloors), isEmpty);
    expect(stitchFlips(5, 2, 3), stitchFlips(5, 2, 3));
    expect(
      <bool>{for (var k = 0; k < 16; k++) stitchFlips(5, 0, k).$1},
      <bool>{true, false},
    );
    expect(stitchFlips(5, 0, 3).$1, stitchFlips(5, 7, 3).$1, reason: 'by col');
  });

  testWidgets('APP-UX-038 the painted floors are one picture per case, '
      'laid once over the board', (tester) async {
    final images = await _images(tester, <String, (int, int)>{
      'floors/water': (32, 32),
    });
    Art.loaded.value = Art(images);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(_pond);
    final made = PaintedFloors.of(c, 0);
    expect(identical(PaintedFloors.of(c, 0), made), isTrue, reason: 'kept');
    expect(made.image!.width, 96);
    await _pump(tester, CaseSession(c));
    expect(_drawnAt(_calls(tester), made.image!), hasLength(1));
  });

  test('APP-UX-038 the waterfall falls by its own water pixels: a lit streak '
      'moves down a quarter of its period a frame, the rocks never change', () {
    // A drawing 4 wide and 48 high: water in column 1, rock in column 2.
    const w = 4;
    const h = 48;
    final rgba = Uint8List(w * h * 4);
    for (var y = 0; y < h; y++) {
      rgba.setAll((y * w + 1) * 4, <int>[0xAF, 0xCF, 0xDB, 0xFF]);
      rgba.setAll((y * w + 2) * 4, <int>[0x48, 0x4F, 0x52, 0xFF]);
    }
    final frames = fallFrames(rgba, w)!;
    expect(frames, hasLength(fallCount));
    bool lit(Uint8List f, int y) => f[(y * w + 1) * 4] == 0xDF;
    for (final f in frames) {
      for (var y = 0; y < h; y++) {
        expect(f.sublist((y * w + 2) * 4, (y * w + 3) * 4), <int>[
          0x48,
          0x4F,
          0x52,
          0xFF,
        ]);
      }
    }
    // The streak in frame 1 is frame 0's, lower down.
    final step = <int>[
      for (var y = 0; y < h; y++)
        if (lit(frames[0], y)) y,
    ];
    final next = <int>[
      for (var y = 0; y < h; y++)
        if (lit(frames[1], y)) y,
    ];
    expect(step, isNotEmpty);
    expect(next.first, greaterThan(step.first));
    expect(
      fallFrames(Uint8List.fromList(<int>[0x48, 0x4F, 0x52, 255]), 1),
      isNull,
    );
    expect(isFallingWater(0xA8, 0xCC, 0xDA), isTrue);
    expect(isFallingWater(0xFC, 0xF6, 0xE3), isFalse, reason: 'the foam');
  });

  testWidgets('APP-UX-038 the waterfall plays its drawn frames when they '
      'exist, else the frames made from its water', (tester) async {
    const text = '''
case test-falls
title The Falls
setting park
area G Lawn
area P Pond
kind 2 block waterfall
grid Park 3 3
G.. G.. G..
P2. P.. P..
P.. P.. P..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:2:2 D=1:3:1
''';
    final c = parseCase(text);
    expect(lifeStep(c, Mode.detective), const Duration(milliseconds: 40));
    final images = await _images(tester, <String, (int, int)>{
      'objects/waterfall': (32, 32),
      'objects/waterfall_f1': (32, 32),
      'objects/waterfall_f2': (32, 32),
      'objects/waterfall_f3': (32, 32),
      'made_1': (32, 32),
      'made_2': (32, 32),
    });
    final base = images['objects/waterfall']!;
    final made = <ui.Image>[base, images['made_1']!, images['made_2']!];
    // Code-made frames only.
    Art.loaded.value = Art(
      <String, ui.Image>{'objects/waterfall': base},
      frames: <ui.Image, List<ui.Image>>{base: made},
    );
    await _pump(tester, CaseSession(c), life: ValueNotifier<double>(0.2));
    expect(_drawnAt(_calls(tester), made[1]), isNotEmpty, reason: '150 ms');
    // Drawn frames win.
    Art.loaded.value = Art(
      images,
      frames: <ui.Image, List<ui.Image>>{base: made},
    );
    await _pump(tester, CaseSession(c), life: ValueNotifier<double>(0.2));
    final calls = _calls(tester);
    expect(_drawnAt(calls, images['objects/waterfall_f2']!), isNotEmpty);
    expect(_drawnAt(calls, made[1]), isEmpty);
    // Still: the drawing as it is.
    await _pump(tester, CaseSession(c));
    expect(_drawnAt(_calls(tester), base), isNotEmpty);
    Art.loaded.value = null;
  });

  testWidgets('APP-UX-038 a table with a blank drawing gets the top of its '
      'room; one without keeps its own drawing', (tester) async {
    const text = '''
case test-tops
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
    final images = await _images(tester, <String, (int, int)>{
      'objects/small_table': (32, 32),
      'objects/small_table_blank': (32, 32),
      'wide/long_table': (64, 32),
      'wide/long_table_h1_blank': (64, 32),
      'tops/teapot': (32, 32),
      'tops/bread_basket': (32, 32),
    });
    // The tops' things 16 pixels wide: narrower than the tables' faces (a
    // top wider than its face is drawn smaller since the emulator audit of
    // 2026-12-12, board_audit_test.dart).
    Art.loaded.value = Art(
      images,
      figureBoxes: <ui.Image, Rect>{
        for (final name in <String>['teapot', 'bread_basket'])
          images['tops/$name']!: const Rect.fromLTRB(0.25, 0.75, 0.75, 1),
      },
    );
    addTearDown(() => Art.loaded.value = null);
    await _pump(tester, CaseSession(c));
    var calls = _calls(tester);
    // The Kitchen's tops in turn: the teapot first, the bread basket next.
    expect(_drawnAt(calls, images['objects/small_table_blank']!), hasLength(1));
    expect(_drawnAt(calls, images['objects/small_table']!), isEmpty);
    expect(_drawnAt(calls, images['wide/long_table_h1_blank']!), hasLength(1));
    final tops = <Rect>[
      ..._drawnAt(calls, images['tops/teapot']!),
      ..._drawnAt(calls, images['tops/bread_basket']!),
    ];
    // One on the small table, one a square on the long table.
    expect(tops, hasLength(3));
    final g = GridGeometry(c.grids.first, _box, numbers: false);
    for (final r in tops) {
      // A top on the art grid (32 wide): one square, at the board's art
      // pixel (the second phone review of 2026-12-11).
      expect(r.width, closeTo(g.cell, g.cell / gridArt));
    }
    // The table's top lies on the table's square.
    final square = g.rectOf(0, 1);
    final teapot = _drawnAt(calls, images['tops/teapot']!).first;
    expect(square.inflate(g.cell / 2).contains(teapot.center), isTrue);
    // The long table stands down column 1: its tops are on its squares,
    // upright.
    final long = g.rectOf(1, 0).expandToInclude(g.rectOf(2, 0));
    final bread = _drawnAt(calls, images['tops/bread_basket']!).single;
    expect(long.inflate(g.cell / 2).contains(bread.center), isTrue);
    expect(bread.width, closeTo(bread.height, 1e-6));

    // No top drawn: the tables keep their own drawings.
    Art.loaded.value = Art(<String, ui.Image>{
      for (final e in images.entries)
        if (!e.key.startsWith('tops/')) e.key: e.value,
    });
    await _pump(tester, CaseSession(c));
    calls = _calls(tester);
    expect(_drawnAt(calls, images['objects/small_table']!), hasLength(1));
    expect(_drawnAt(calls, images['objects/small_table_blank']!), isEmpty);
  });
}
