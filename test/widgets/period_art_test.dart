// The art per period (owner, 2026-12-11, by multiple choice; docs/Art.md
// 12.65): a folder per period, `assets/art/<period>/objects/car.png` wins
// over the shared `assets/art/objects/car.png` for a place of that period,
// and what no period changes is drawn once, in the shared folders.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/periods.dart';
import 'package:ruby/data/vintage.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/term_picture.dart';
import 'package:ruby/widgets/border_paint.dart';

/// A small case of [setting] with two stools and a window.
String _case(String setting) =>
    '''
case test-period-$setting
title The Period
setting $setting
area K Kitchen
area G Garden
kind c sit stool
grid Home 3 3
Kc. K.. G..
K.. K.. G..
K.. Kc. G..
open Home 1 1 N window
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:3 B=1:2:2 D=1:3:1
''';

/// A drawing of one colour, two pixels square.
Future<ui.Image> _solid(Color colour) {
  final recorder = ui.PictureRecorder();
  Canvas(recorder)
      .drawRect(const Rect.fromLTWH(0, 0, 2, 2), Paint()..color = colour);
  return recorder.endRecording().toImage(2, 2);
}

/// Every image the grid's painter draws.
List<ui.Image> _drawn(WidgetTester tester) {
  final out = <ui.Image>[];
  expect(
    find.descendant(
      of: find.byType(CaseGrid),
      matching: find.byType(CustomPaint),
    ),
    paints..everything((Symbol method, List<dynamic> args) {
      if (method == #drawImageRect || method == #drawImage) {
        out.add(args.first as ui.Image);
      }
      return true;
    }),
  );
  return out;
}

Future<void> _pump(WidgetTester tester, CaseDef c) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 360,
          height: 360,
          child: CaseGrid(
            session: CaseSession(c),
            gridIndex: 0,
            onTapCell: (_) {},
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  // The old look, one dark line on every area border: what these tests
  // read (the borders of docs/Borders.md are border_paint_test's).
  setUp(() => drawnBorders = false);
  tearDown(() => drawnBorders = true);
  tearDown(() => Art.loaded.value = null);

  test('APP-AST-006 every place has a period; the Christmas places are storybook, the '
      'three copies of 2026-12-11 vintage, the others today; no period is '
      'listed for a place that does not exist', () {
    final ids = <String>{for (final s in allSettings) s.id};
    for (final id in ids) {
      expect(placePeriods.containsKey(id), isTrue, reason: id);
    }
    expect(placePeriods.keys.toSet(), ids);
    for (final s in christmasSettings) {
      expect(periodOf(s.id), Period.storybook, reason: s.id);
    }
    // The Steam Train, the Ocean Liner and the Grand Hotel (owner,
    // 2026-12-11, by multiple choice), and no other place.
    final vintage = <String>{for (final s in vintagePlaces) s.id};
    expect(vintage, <String>{'train_vintage', 'ship_vintage', 'hotel_vintage'});
    for (final id in vintage) {
      expect(periodOf(id), Period.vintage, reason: id);
    }
    final christmas = <String>{for (final s in christmasSettings) s.id};
    for (final id in ids.difference(christmas).difference(vintage)) {
      expect(periodOf(id), Period.today, reason: id);
    }
    // A copy is of another period than its base (GEN-095).
    for (final s in vintagePlaces) {
      expect(periodOf(s.base!), isNot(periodOf(s.id)), reason: s.id);
    }
    // A picture with no place of its own has the everyday look.
    expect(periodOf('no_such_place'), Period.today);
  });

  test('APP-AST-006 pubspec.yaml ships every folder of every period', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final p in Period.values) {
      final root = Directory('assets/art/${p.name}');
      expect(root.existsSync(), isTrue, reason: p.name);
      for (final d in root.listSync(recursive: true).whereType<Directory>()) {
        final path = d.path.replaceAll(r'\', '/');
        expect(pubspec, contains('- $path/'), reason: path);
      }
    }
  });

  testWidgets(
    'APP-AST-006 a period drawing wins for a place of its period only; '
    'without one the shared drawing serves',
    (WidgetTester tester) async {
      final (shared, story, vintage, wide, floor, storyFloor) = (await tester
          .runAsync(
            () async => (
              await _solid(const Color(0xFF1050A0)),
              await _solid(const Color(0xFFA01050)),
              await _solid(const Color(0xFF50A010)),
              await _solid(const Color(0xFF7070F0)),
              await _solid(const Color(0xFF30C0C0)),
              await _solid(const Color(0xFFC0C030)),
            ),
          ))!;
      final grass = floorOf('Field', 'camp');
      final parlour = floorOf('Parlour', 'cabin');
      final art = Art(<String, ui.Image>{
        'objects/stool': shared,
        'storybook/objects/stool': story,
        'vintage/objects/car': vintage,
        'wide/bed': wide,
        'floors/$grass': floor,
        'storybook/floors/$grass': storyFloor,
        'floors/$parlour': floor,
        'storybook/floors/$parlour': storyFloor,
        'tops/teapot': shared,
        'storybook/tops/teapot': story,
      });
      // The override wins for its period and not for another.
      expect(art.object('stool', 0, Period.storybook), same(story));
      expect(art.object('stool', 0, Period.today), same(shared));
      expect(art.object('stool', 0, Period.vintage), same(shared));
      // No period asked: the shared drawing only, as before.
      expect(art.object('stool'), same(shared));
      expect(art.object('car'), isNull);
      expect(art.object('car', 0, Period.today), isNull);
      expect(art.object('car', 0, Period.vintage), same(vintage));
      // A drawing no period changes serves every period.
      expect(art.wide('bed', Period.storybook), same(wide));
      expect(
        art.long('bed', Lie.h, 0, period: Period.vintage)?.image,
        same(wide),
      );
      expect(art.top('teapot', Period.storybook), same(story));
      expect(art.top('teapot', Period.today), same(shared));
      // A name keeps its shared form whichever folder its drawing is in.
      expect(art.objectName('stool', 1, Period.storybook), 'objects/stool');
      // A floor follows the place's period.
      expect(art.floor('Field', 'camp'), same(floor));
      expect(art.floor('Parlour', 'cabin'), same(storyFloor));
      expect(art.inPeriod('floors/$grass', Period.storybook), same(storyFloor));
    },
  );

  testWidgets(
    "APP-AST-006 the board draws the drawings of its place's period",
    (WidgetTester tester) async {
      final (shared, story, window) = (await tester.runAsync(
        () async => (
          await _solid(const Color(0xFF1050A0)),
          await _solid(const Color(0xFFA01050)),
          await _solid(const Color(0xFF50A010)),
        ),
      ))!;
      Art.loaded.value = Art(<String, ui.Image>{
        'objects/stool': shared,
        'storybook/objects/stool': story,
        'objects/window': window,
      });
      final everyday = parseCase(_case('home'));
      final christmas = parseCase(_case(christmasSettings.first.id));

      await _pump(tester, everyday);
      var drawn = _drawn(tester);
      expect(drawn, contains(same(shared)));
      expect(drawn, isNot(contains(same(story))));
      // The window has no storybook drawing: the shared one, in both.
      expect(drawn, contains(same(window)));

      await tester.pumpWidget(const SizedBox());
      await _pump(tester, christmas);
      drawn = _drawn(tester);
      expect(drawn, contains(same(story)));
      expect(drawn, isNot(contains(same(shared))));
      expect(drawn, contains(same(window)));

      // The object's card shows what the board shows (the two stools may be
      // one drawing mirrored).
      final art = Art.loaded.value!;
      expect(
        drawingsOfObject(art, 'stool', christmas).map((d) => d.image).toSet(),
        <ui.Image>{story},
      );
      expect(
        drawingsOfObject(art, 'stool', everyday).map((d) => d.image).toSet(),
        <ui.Image>{shared},
      );
    },
  );
}
