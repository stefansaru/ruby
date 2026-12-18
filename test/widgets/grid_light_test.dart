// The light on a grid: the rooms indoors in shade, the shadows of their
// walls and the lamps that lift the shade (APP-UX-037; owner, 2026-12-10:
// "15% dim, shadows indoors only").
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart' show lightKinds;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/widgets/board_life.dart' show fireKinds;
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
kind c sit stool
kind l block street lamp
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

Future<void> _pump(WidgetTester tester, CaseDef c, {bool lit = true}) async {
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
            lit: lit,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

/// The Forest with a campfire in the Cave and one in the open Clearing.
const String _fires = '''
case test-fires
title The Fires
setting forest
area V Cave
area C Clearing
kind x block campfire
kind l sit log
grid Forest 3 3
Vx. V.. Cx.
V.. Vl. C..
V.. C.. C..
person A Anna f
person B Ben m
silent D Dan m
solution A=1:1:2 B=1:2:3 D=1:3:1
''';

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

  test('APP-UX-037 the squares under a roof are the rooms indoors and half '
      'open; none in the Garden (no wall casts a shadow on them, owner, '
      '2026-12-13)', () {
    final c = board();
    final light = GridLight.of(c);
    expect(light.indoor, contains(at(c, 1, 1)));
    expect(light.indoor, contains(at(c, 3, 1)));
    for (final x in c.cells) {
      if (c.areas[x.area].name != 'Garden') continue;
      expect(light.indoor, isNot(contains(x.index)));
    }
  });

  test('APP-UX-037 a lamp indoors and a lantern outdoors are lights (the '
      'painter tells them apart by their shade); a stool is not', () {
    final c = parseCase(_lit);
    final light = GridLight.of(c);
    expect(light.lights, hasLength(2));
    // A list compares by identity: as text.
    expect(light.lights.map((g) => g.join(' ')), contains('${at(c, 1, 2)}'));
    final lantern = light.lights.firstWhere((g) => g.first != at(c, 1, 2));
    expect(c.areas[c.cells[lantern.first].area].name, 'Garden');
    expect(light.levels[c.cells[lantern.first].area], Shade.open);
    expect(light.levels[c.cells[at(c, 1, 2)].area], Shade.indoor);
    expect(lightKinds, contains('lantern'));
    // The lit Christmas tree (owner, 2026-12-10, evening).
    expect(lightKinds, contains('fir tree'));
    expect(lightKinds, isNot(contains('stool')));
  });

  test('APP-UX-037 a campfire is a light everywhere, in the Cave and in the '
      'open, and its light flickers (owner, 2026-12-18, "Everywhere")', () {
    final c = parseCase(_fires);
    final light = GridLight.of(c);
    expect(lightKinds, contains('campfire'));
    expect(fireKinds, contains('campfire'));
    expect(light.lights.map((g) => g.join(' ')), <String>[
      '${at(c, 1, 1)}',
      '${at(c, 1, 3)}',
    ]);
    expect(light.levels[c.cells[at(c, 1, 1)].area], Shade.indoor);
    expect(light.levels[c.cells[at(c, 1, 3)].area], Shade.open);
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

  test('APP-UX-037 GEN-080 the window line the generator writes on a window '
      "seat's wall is the seat's own window: the day comes in once", () {
    final c = parseCase(_lit);
    final lines = parseCase(
      _lit.replaceFirst(
        'person ',
        'open Home 3 1 W window\nopen Home 4 1 W window\nperson ',
      ),
    );
    expect(lines.openings, hasLength(c.openings.length + 2));
    String seen(CaseDef x) => <String>[
      for (final (squares, side) in GridLight.of(x).daylight)
        '${squares.join(' ')} $side',
    ].join('; ');
    expect(seen(lines), seen(c));
  });

  test(
    'APP-UX-058 APP-UX-037 a light stops at the walls of its room and goes on '
    'through a door: the Kitchen and the Hall share a door, the Garden '
    'has only a window onto the Kitchen',
    () {
      final c = parseCase(_lit);
      final light = GridLight.of(c);
      int area(String name) =>
          c.areas.indexWhere((AreaDef a) => a.name == name);
      expect(light.through[area('Kitchen')], <int>{
        area('Kitchen'),
        area('Hall'),
      });
      expect(light.through[area('Hall')], <int>{area('Hall'), area('Kitchen')});
      expect(light.through[area('Garden')], <int>{area('Garden')});
    },
  );

  test('APP-UX-037 a place the data does not know is all outdoors: nothing '
      'is drawn', () {
    final c = parseCase(starterCase.replaceFirst('setting home', 'setting x'));
    expect(GridLight.of(c).isEmpty, isTrue);
  });

  testWidgets('APP-UX-037 the painter shades every square by its level (24% '
      'indoors, 8% in the open), lifts the shade round each light to the '
      "open air's level, room by room, and shades under the walls", (
    tester,
  ) async {
    final c = parseCase(_lit);
    await _pump(tester, c);
    final calls = _calls(tester);
    final light = GridLight.of(c);
    Iterable<(Symbol, List<Object?>)> dimsAt(double a) => calls.where(
      (call) =>
          call.$1 == #drawRect &&
          (call.$2[1] as Paint).shader == null &&
          (call.$2[1] as Paint).color.a > a - 0.01 &&
          (call.$2[1] as Paint).color.a < a + 0.01,
    );
    // One black square at 24% on every square indoors, at 8% on every
    // square of the Garden.
    expect(dimsAt(Shade.indoor.dim), hasLength(light.indoor.length));
    expect(
      dimsAt(Shade.open.dim),
      hasLength(c.cells.length - light.indoor.length),
    );
    // Every light and every window takes part of the shade away in a disc
    // cut out of the layer: a lamp only in its own area (owner, 2026-12-14,
    // R26-13); a window in its room and the ones behind its doors whose
    // shade is deeper than what it lifts to.
    var expected = light.lights.length;
    for (final (group, _) in light.daylight) {
      final area = c.cells[group.first].area;
      expected += light.through[area]!
          .where((a) => light.levels[a] != Shade.open)
          .length;
    }
    final lifts = calls.where(
      (call) =>
          call.$1 == #drawCircle &&
          (call.$2[2] as Paint).blendMode == BlendMode.dstOut,
    );
    expect(lifts, hasLength(expected));
    expect(expected, greaterThan(light.lights.length));
    final square = tester.getSize(find.byType(CaseGrid)).width / 5;
    for (final lift in lifts) {
      // A fifth of the width is near a square (the numbers' margin, the
      // grid's four columns): a street lamp reaches 0.8 squares, a lamp
      // 1.6, a window 2.5, the window seat 3.
      expect(
        lift.$2[1] as double,
        inInclusiveRange(0.7 * square, 3.5 * square),
      );
    }
    // The glows: the lamp's and the lantern's, warm; daylight has none.
    final glows = calls.where(
      (call) =>
          call.$1 == #drawCircle &&
          (call.$2[2] as Paint).blendMode != BlendMode.dstOut &&
          (call.$2[2] as Paint).shader != null,
    );
    expect(glows, hasLength(light.lights.length));
    // Each lift and each glow inside a clip to its room (the walls stop
    // the light): one clipPath before every disc.
    final clips = calls.where((call) => call.$1 == #clipPath).length;
    expect(clips, greaterThanOrEqualTo(expected + light.lights.length));
    // No wall casts a shadow (owner, 2026-12-13: "Walls cast NO shadows at
    // all"): no shaded strip anywhere.
    final strips = calls.where(
      (call) => call.$1 == #drawRect && (call.$2[1] as Paint).shader != null,
    );
    expect(strips, isEmpty);
  });

  testWidgets('APP-UX-037 a grid drawn unlit (the books\' "Try ideas here" '
      'grid, owner 2026-12-18) has no shade, no lift and no glow', (
    tester,
  ) async {
    final c = parseCase(_lit);
    await _pump(tester, c, lit: false);
    final calls = _calls(tester);
    final light = GridLight.of(c);
    expect(light.lights, isNotEmpty);
    expect(
      calls.where(
        (call) =>
            call.$1 == #drawRect &&
            (call.$2[1] as Paint).shader == null &&
            (call.$2[1] as Paint).color.a > Shade.indoor.dim - 0.01 &&
            (call.$2[1] as Paint).color.a < Shade.indoor.dim + 0.01,
      ),
      isEmpty,
    );
    expect(
      calls.where(
        (call) =>
            call.$1 == #drawCircle &&
            ((call.$2[2] as Paint).blendMode == BlendMode.dstOut ||
                (call.$2[2] as Paint).shader != null),
      ),
      isEmpty,
    );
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

  test('GEN-104 a station engine is lit as by two front and two side windows, '
      'none drawn (owner, 2026-12-13, 14.jpeg)', () {
    final c = parseCase(
      casePacks['easy']!.firstWhere((t) => t.startsWith('case easy-043\n')),
    );
    final engine = c.areas.indexWhere((a) => a.name == 'Engine');
    expect(
      c.openings.where((o) => !o.isDoor && c.cells[o.cell].area == engine),
      isEmpty,
    );
    final light = GridLight.of(c);
    final lit = GridLight.engineDaylight(c, light.levels);
    expect(lit, hasLength(4));
    expect(lit.where((w) => w.$2 == Side.north), hasLength(2));
    expect(lit.where((w) => w.$2 == Side.west), hasLength(1));
    expect(lit.where((w) => w.$2 == Side.east), hasLength(1));
    for (final (squares, _) in lit) {
      expect(c.cells[squares.single].area, engine);
      expect(light.daylight.map((d) => d.$1.single), contains(squares.single));
    }
  });
}
