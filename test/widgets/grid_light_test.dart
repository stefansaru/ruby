// The light on a grid: the rooms indoors in shade, the shadows of their
// walls and the lamps that lift the shade (APP-UX-037; owner, 2026-12-10:
// "15% dim, shadows indoors only").
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/grid_light.dart';

import '../engine/fixtures.dart';

/// The home with a lamp in the Kitchen and a lantern in the Garden.
const String _lit = '''
case test-lit
title The Lamp
setting home
area K Kitchen
area G Garden
area H Hall
kind c sit chair
kind l block lamp
kind n block lantern
kind w sit window seat
grid Home 4 4
K.. Kl. G.. G..
Kc. K.. G.. Gn.
Hw1 H.. G.. G..
Hw1 Hc. G.. G..
open Home 1 3 W window
open Home 2 2 E window
open Home 3 2 N window
open Home 4 2 S door
open Home 3 1 N door
open Home 1 1 N window
person A Anna f
person B Ben m
person C Cora f
silent D Dan m
solution A=1:1:1 B=1:2:3 C=1:4:2 D=1:3:4
''';

/// Every call the grid's painter makes, with its arguments.
List<(Symbol, List<dynamic>)> _calls(WidgetTester tester) {
  final calls = <(Symbol, List<dynamic>)>[];
  expect(
    find.descendant(
      of: find.byType(CaseGrid),
      matching: find.byType(CustomPaint),
    ),
    paints..everything((Symbol method, List<dynamic> args) {
      calls.add((method, method == #drawParagraph ? <dynamic>[] : args));
      return true;
    }),
  );
  return calls;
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
  test('APP-UX-037 the rooms of the home lie indoors, the Garden and a room '
      'the place does not know do not', () {
    final c = parseCase(starterCase);
    final light = GridLight.of(c);
    final names = <String>{
      for (final i in light.indoor) c.areas[c.cells[i].area].name,
    };
    expect(names, <String>{'Kitchen'});
    // The Pond is no room of the home: lit as the outdoors.
    expect(
      c.cells.where((Cell x) => c.areas[x.area].name == 'Pond'),
      isNotEmpty,
    );
  });

  test('APP-UX-037 a shadow lies along the top of an indoor square under a '
      'wall and along the left of one right of a wall, and on no square '
      'outdoors', () {
    final c = board();
    final light = GridLight.of(c);
    for (final (i, side) in light.shadows) {
      expect(light.indoor, contains(i));
      expect(c.isWall(i, side), isTrue);
      expect(side, isIn(<Side>[Side.north, Side.west]));
    }
    // The Kitchen's top row: under the outline, so a shadow on each; its
    // first square right of the outline too.
    expect(light.shadows, contains((at(c, 1, 1), Side.north)));
    expect(light.shadows, contains((at(c, 1, 1), Side.west)));
    expect(light.shadows, contains((at(c, 1, 3), Side.north)));
    // The Kitchen's right wall is the Garden's left: no shadow on the
    // Kitchen's side, none on the Garden's (outdoors).
    expect(light.shadows, isNot(contains((at(c, 1, 3), Side.west))));
    expect(light.shadows, isNot(contains((at(c, 1, 4), Side.west))));
    // The Hall under the Kitchen: a shadow under the wall between them.
    expect(light.shadows, contains((at(c, 3, 1), Side.north)));
    // Inside a room no shadow.
    expect(light.shadows, isNot(contains((at(c, 2, 2), Side.north))));
    expect(light.shadows, isNot(contains((at(c, 2, 2), Side.west))));
    // Nothing on the Garden.
    for (final x in c.cells) {
      if (c.areas[x.area].name != 'Garden') continue;
      expect(light.indoor, isNot(contains(x.index)));
      expect(light.shadows.where((s) => s.$1 == x.index), isEmpty);
    }
  });

  test('APP-UX-037 a lamp indoors is a light; a lantern outdoors and a '
      'chair are not', () {
    final c = parseCase(_lit);
    final light = GridLight.of(c);
    expect(light.lights, <List<int>>[
      <int>[at(c, 1, 2)],
    ]);
    expect(lightKinds, contains('lantern'));
    expect(lightKinds, isNot(contains('chair')));
  });

  test('APP-UX-037 a window lets the day in from the wall between a room and '
      'the outdoors, whichever side names it; not between two rooms, not a '
      'door; the window seat from its outer wall', () {
    final c = parseCase(_lit);
    final light = GridLight.of(c);
    // A list inside a record compares by identity: as text.
    final seen = <(String, Side)>[
      for (final (squares, side) in light.daylight) (squares.join(' '), side),
    ];
    expect(seen, <(String, Side)>[
      // Named from the Garden's side: the Kitchen is lit from its east.
      ('${at(c, 1, 2)}', Side.east),
      // Named from the Kitchen's side.
      ('${at(c, 2, 2)}', Side.east),
      // Not the Hall's window onto the Kitchen, not the door; the window
      // on the outline, and the seat standing against the left outline.
      ('${at(c, 1, 1)}', Side.north),
      ('${at(c, 3, 1)} ${at(c, 4, 1)}', Side.west),
    ]);
  });

  test('APP-UX-037 a light stops at the walls of its room and goes on '
      'through a door: the Kitchen and the Hall share a door, the Garden '
      'has only a window onto the Kitchen', () {
    final c = parseCase(_lit);
    final light = GridLight.of(c);
    int area(String name) => c.areas.indexWhere((AreaDef a) => a.name == name);
    expect(light.through[area('Kitchen')], <int>{
      area('Kitchen'),
      area('Hall'),
    });
    expect(light.through[area('Hall')], <int>{area('Hall'), area('Kitchen')});
    expect(light.through[area('Garden')], <int>{area('Garden')});
  });

  test('APP-UX-037 a place the data does not know is all outdoors: nothing '
      'is drawn', () {
    final c = parseCase(starterCase.replaceFirst('setting home', 'setting x'));
    expect(GridLight.of(c).isEmpty, isTrue);
  });

  testWidgets('APP-UX-037 the painter dims the squares indoors by 35%, lifts '
      'the dim round each light and shades under the walls', (tester) async {
    final c = parseCase(_lit);
    await _pump(tester, c);
    final calls = _calls(tester);
    final light = GridLight.of(c);
    // The dim: one black square at 35% on every square indoors.
    final dims = calls.where(
      (call) =>
          call.$1 == #drawRect &&
          (call.$2[1] as Paint).shader == null &&
          (call.$2[1] as Paint).color.a > indoorDim - 0.01 &&
          (call.$2[1] as Paint).color.a < indoorDim + 0.01,
    );
    expect(dims, hasLength(light.indoor.length));
    // The one light indoors (the lamp; not the Garden's lantern) and the
    // four windows each take the dim away in a disc of 1.6 squares (the
    // seat's half a square more, it spans two), cut out of the dim's layer.
    final lifts = calls.where(
      (call) =>
          call.$1 == #drawCircle &&
          (call.$2[2] as Paint).blendMode == BlendMode.dstOut,
    );
    expect(lifts, hasLength(1 + light.daylight.length));
    final square = tester.getSize(find.byType(CaseGrid)).width / 5;
    for (final lift in lifts) {
      // The grid's margin keeps a square under a fifth of the width.
      expect(lift.$2[1] as double, closeTo(1.85 * square, square * 0.7));
    }
    // The glows: the lamp's warm, the windows' pale.
    final glows = calls.where(
      (call) =>
          call.$1 == #drawCircle &&
          (call.$2[2] as Paint).blendMode != BlendMode.dstOut &&
          (call.$2[2] as Paint).shader != null,
    );
    expect(glows, hasLength(1 + light.daylight.length));
    // Each lift and each glow inside a clip to its room (the walls stop
    // the light): one clipPath before every disc.
    final clips = calls.where((call) => call.$1 == #clipPath).length;
    expect(clips, greaterThanOrEqualTo(2 * (1 + light.daylight.length)));
    // A shadow strip on every shadow of the first grid.
    final strips = calls.where(
      (call) => call.$1 == #drawRect && (call.$2[1] as Paint).shader != null,
    );
    expect(strips, hasLength(light.shadows.length));
  });

  testWidgets('APP-UX-037 a grid with no room indoors is drawn as before: no '
      'dim, no lift, no shadow', (tester) async {
    final c = parseCase(starterCase.replaceFirst('setting home', 'setting x'));
    await _pump(tester, c);
    final calls = _calls(tester);
    expect(calls.where((call) => call.$1 == #saveLayer), isEmpty);
    expect(
      calls.where(
        (call) =>
            call.$1 == #drawCircle &&
            (call.$2[2] as Paint).blendMode == BlendMode.dstOut,
      ),
      isEmpty,
    );
  });
}
