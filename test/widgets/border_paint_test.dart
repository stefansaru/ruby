// The painter of the borders (docs/Borders.md, APP-UX-043), read off the
// pixels of two boards: a Cats house (walls, R4, an object over the wall at
// its back, heads on top, a room's wall on the outline and nothing there
// for the outdoors) and an open-air board
// (the shore on the water, a picket fence under 16 px). The old look stays
// behind the switch.
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_ground.dart';
import 'package:ruby/widgets/border_paint.dart';
import 'package:ruby/widgets/border_plan.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A Cats house: the Hall over the Living Room (an inner plaster wall, an
/// open door at column 2, a closed one at column 5), a sofa at the top of
/// the Living Room, the Garden below it (the lip). [sofa] false: without.
String house({bool sofa = true}) =>
    '''
case test-border-house
setting home_cat
area A Garden
area B Hall
area E Living Room
kind h block hedge
${sofa ? 'kind d sit two-seat sofa\n' : ''}grid Home 4 6
B.. B.. B.. B.. B.. B..
E.. E.. ${sofa ? 'Ed1 Ed1' : 'E.. E..'} E.. E..
E.. E.. E.. E.. E.. E..
A.. A.. A.. A.. Ah2 Ah2
open Home 1 2 S door
open Home 1 5 S door closed
person A Adam m
person B Bea f
person C Carl m
silent V Viola f
clue A is in B
clue B is in E
clue C is in A
solution A=1:1:1 B=1:3:2 C=1:4:3 V=1:2:6
''';

/// The Park by its pond: grass above water, the street beside the grass.
const String park = '''
case test-border-park
setting park
area A Lawn
area B Pond
area C Path
grid Park 4 4
A.. A.. A.. C..
A.. A.. A.. C..
B.. B.. B.. C..
B.. B.. B.. C..
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in C
solution A=1:1:1 B=1:3:4 V=1:2:2
''';

const Size _box = Size(360, 360);
final GlobalKey _boundary = GlobalKey();

Future<(int, ByteData)> shot(
  WidgetTester tester,
  CaseDef c, {
  bool borders = true,
  bool placed = false,
}) async {
  drawnBorders = borders;
  final s = CaseSession(c);
  if (placed) s.place(0, c.solution![0]);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: _boundary,
            child: SizedBox.fromSize(
              size: _box,
              child: CaseGrid(
                key: UniqueKey(),
                session: s,
                gridIndex: 0,
                mode: Mode.cat,
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  late (int, ByteData) out;
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage();
    out = (image.width, (await image.toByteData())!);
  });
  return out;
}

int at((int, ByteData) px, Offset p) =>
    px.$2.getUint32((p.dy.floor() * px.$1 + p.dx.floor()) * 4);

/// The colour's blue.
int blue(int rgba) => rgba >> 8 & 0xFF;

/// The colour's brightness, 0 to 765.
int light(int rgba) =>
    (rgba >> 24 & 0xFF) + (rgba >> 16 & 0xFF) + (rgba >> 8 & 0xFF);

void main() {
  test('APP-UX-078 every top wall stands wholly above its line, the '
      "board's top wall too; against a train car it hangs from its line", () {
    var edge = 0;
    var inner = 0;
    var car = 0;
    for (final t in <String>[
      for (final p in casePacks.values) ...p.take(40),
      ...catPackCases.take(60),
      ...christmasPackCases.take(60),
    ]) {
      final c = parseCase(t);
      for (var gi = 0; gi < c.grids.length; gi++) {
        final g = GridGeometry(c.grids[gi], _box);
        final paint = BorderPainter(
          c,
          gi,
          g,
          null,
          BoardGround(c, gi, g, null),
        );
        final p = g.cell / borderArt;
        for (final e in paint.plan.edges) {
          if (e.kind != BorderKind.wall || e.part != WallPart.face) continue;
          final span = paint.acrossSpan(e);
          if (span == null) continue;
          final line = g.rectOf(c.cells[e.owner].row, 0).top;
          final rows = e.material == solidAcrossMaterial
              ? lipArt
              : e.inside
              ? outerWallArt
              : innerWallArt;
          expect(span.$2 - span.$1, closeTo(rows * p, 0.01));
          if ((span.$1 - line).abs() < 0.01) {
            // Hanging from its line: only a room's wall against a car's.
            expect(e.onOutline, isFalse, reason: '${c.id} ${e.cell}');
            car++;
            continue;
          }
          expect(span.$2, closeTo(line, 0.01), reason: '${c.id} ${e.cell}');
          if (e.onOutline) {
            edge++;
          } else {
            inner++;
          }
        }
      }
    }
    expect(edge, greaterThan(0), reason: "the board's top wall");
    expect(inner, greaterThan(0), reason: 'a top wall inside the board');
    expect(car, greaterThanOrEqualTo(0));
  });

  setUp(() => drawnBorders = true);
  tearDown(() => drawnBorders = true);

  testWidgets('APP-UX-043 APP-UX-078 a top wall stands above its line; an '
      'open door is a gap; the sofa at the top of its room is drawn over the '
      'wall at its back; a room walled on the outline, the outdoors open; '
      'the old look behind the switch', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(house());
    final g = GridGeometry(c.grids.first, _box);
    final p = g.cell / borderArt;
    final now = await shot(tester, c);
    final old = await shot(tester, c, borders: false);
    final bare = await shot(tester, parseCase(house(sofa: false)));

    // In the face of the wall between the Hall and the Living Room, in the
    // sixth column (nothing there): the wall, not the old floor. It stands
    // wholly above its line, 30% of a square (owner, 2026-12-13,
    // walls_height A; above the line since 2026-12-18, "C"): its cap and
    // face in the Hall; under the line, the Living Room's floor.
    final line1 = g.rectOf(1, 5).top;
    final face = Offset(g.rectOf(1, 5).center.dx, line1 - 4 * p);
    expect(at(now, face), isNot(at(old, face)));
    final cap = Offset(g.rectOf(0, 5).center.dx, line1 - 17 * p);
    expect(at(now, cap), isNot(at(old, cap)));
    final below = Offset(g.rectOf(1, 5).center.dx, line1 + 4 * p);
    expect(at(now, below), at(old, below));
    // The open door at column 2: a plain gap as wide as the opening
    // (doors B), the Living Room's own floor; beside it, the face.
    final gap = Offset(g.rectOf(1, 1).center.dx, g.rectOf(1, 1).top - 4 * p);
    expect(at(now, gap), isNot(at(now, face)));
    final gapEdge = Offset(
      g.rectOf(1, 1).left + 6 * p,
      g.rectOf(1, 1).top - 4 * p,
    );
    // Near the opening's end the floor too: what the board without
    // borders shows there.
    expect(at(now, gapEdge), at(old, gapEdge));
    // The closed door at column 5: the house's panel door fills the
    // opening, not the face.
    final door = Offset(
      g.rectOf(1, 4).left + 8 * p,
      g.rectOf(1, 4).top - 6 * p,
    );
    expect(at(now, door), isNot(at(now, face)));
    // The sofa (columns 3 and 4) is drawn over the face behind it.
    final sofa = Offset(g.rectOf(1, 2).right, g.rectOf(1, 2).top + 30 * p);
    expect(at(now, sofa), isNot(at(bare, sofa)));
    // The old look draws its dark frame on the outline. The borders draw a
    // room's own wall there (owner, 2026-12-13, R6 amended): just inside
    // the grid's left edge in the Living Room, its cap; in the Garden, open to
    // the edge, its ground (R6).
    final edge = Offset(
      g.rectOf(2, 0).left + 3 * p,
      g.rectOf(2, 0).top + 30 * p,
    );
    final floor = edge.translate(9 * p, 0);
    // (Until 2026-12-14 the old look's pixel there was checked dark: it was
    // the Living Room's brown planks, which are the pale ash since the
    // floor styles, the Hall beside it keeping the planks.)
    expect(at(now, edge), isNot(at(old, edge)));
    // The cap, grey plaster, not the room's brown planks a little further
    // in (the floor the old look shows there too).
    expect(at(now, floor), at(old, floor));
    // Bluer than the floor: by 30 on the brown planks, by 15 on the pale ash
    // of the floor styles (2026-12-14).
    expect(blue(at(now, edge)) - blue(at(now, floor)), greaterThan(10));
    final garden = Offset(g.rectOf(3, 0).left + p, g.rectOf(3, 0).center.dy);
    expect(light(at(old, garden)), lessThan(150));
    expect(at(now, garden), isNot(at(old, garden)));
    // The Hall's top wall on the grid's top edge: standing on it, above the
    // grid (45%; owner, 2026-12-18, "C"), the Hall's floor just under it.
    final top = Offset(g.rectOf(0, 5).center.dx, g.rectOf(0, 5).top - 2 * p);
    expect(at(now, top), isNot(at(old, top)));
    final under = Offset(g.rectOf(0, 5).center.dx, g.rectOf(0, 5).top + 4 * p);
    expect(at(now, under), at(old, under));
    // The Garden's lip: inside the Living Room's bottom row, the wall.
    final lip = Offset(
      g.rectOf(2, 4).center.dx + 10 * p,
      g.rectOf(2, 4).bottom - 9 * p,
    );
    expect(at(now, lip), isNot(at(old, lip)));
  });

  testWidgets('APP-UX-043 APP-UX-078 a lip sits centred on its line (owner, '
      '2026-12-13: "the wall at row 4 belongs on the line between rows 3 and '
      '4, overlapping row 3 a little"); an outer top wall stands wholly in '
      'the square above its line (2026-12-18, "C")', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    // The Garden round the Hall: over it (an outer face) and under it (a
    // lip).
    final c = parseCase('''
case test-border-centred
setting home_cat
area A Garden
area B Hall
grid Home 4 4
A.. A.. A.. A..
A.. B.. B.. B..
A.. B.. B.. B..
A.. A.. A.. A..
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in B
solution A=1:1:1 B=1:2:2 V=1:3:3
''');
    final g = GridGeometry(c.grids.first, _box);
    final p = g.cell / borderArt;
    final now = await shot(tester, c);
    final old = await shot(tester, c, borders: false);
    for (final col in <int>[2, 3]) {
      final x = g.rectOf(0, col).center.dx;
      // The Hall's top wall: all of its 29 art pixels in the Garden's
      // square, over the line; under it, the Hall's floor.
      final line = g.rectOf(1, col).top;
      expect(
        at(now, Offset(x, line - 12 * p)),
        isNot(at(old, Offset(x, line - 12 * p))),
      );
      expect(
        at(now, Offset(x, line - 24 * p)),
        isNot(at(old, Offset(x, line - 24 * p))),
      );
      expect(
        at(now, Offset(x, line + 8 * p)),
        at(old, Offset(x, line + 8 * p)),
      );
      expect(
        at(now, Offset(x, line + 24 * p)),
        at(old, Offset(x, line + 24 * p)),
      );
      // The Hall's bottom wall, the lip: 9 art pixels each side of the
      // line, then its shadow, then the Garden.
      final foot = g.rectOf(2, col).bottom;
      expect(
        at(now, Offset(x, foot - 6 * p)),
        isNot(at(old, Offset(x, foot - 6 * p))),
      );
      expect(
        at(now, Offset(x, foot + 6 * p)),
        isNot(at(old, Offset(x, foot + 6 * p))),
      );
      expect(
        at(now, Offset(x, foot - 16 * p)),
        at(old, Offset(x, foot - 16 * p)),
      );
      expect(
        at(now, Offset(x, foot + 16 * p)),
        at(old, Offset(x, foot + 16 * p)),
      );
    }
  });

  testWidgets(
    "APP-UX-050 APP-UX-043 the z-order: a room's bottom wall is drawn in "
    'front of the objects standing against it (owner, 2026-12-13, '
    "input/zorder_bottom.png); the board's bottom edge has no wall, the "
    "objects' foot shows (owner, 2026-12-18)",
    (tester) async {
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      // [edge]: the sofa on the grid's last row (the edge's lip); else on the
      // Living Room's last row over the Garden (an inner lip). [sofa] false:
      // the same board without it.
      String board({required bool edge, required bool sofa}) {
        final last = sofa ? 'E.. Ed1 Ed1 E..' : 'E.. E.. E.. E..';
        return '''
case test-border-front
setting home_cat
${edge ? '' : 'area A Garden\n'}area B Hall
area E Living Room
${sofa ? 'kind d sit two-seat sofa\n' : ''}grid Home ${edge ? 3 : 4} 4
B.. B.. B.. B..
E.. E.. E.. E..
$last
${edge ? '' : 'A.. A.. A.. A..\n'}person A Adam m
person B Bea f
silent V Viola f
clue A is in B
clue B is in E
solution A=1:1:1 B=1:2:2 V=1:3:4
''';
      }

      for (final edge in <bool>[true, false]) {
        final c = parseCase(board(edge: edge, sofa: true));
        final g = GridGeometry(c.grids.first, _box);
        final p = g.cell / borderArt;
        final now = await shot(tester, c);
        final bare = await shot(
          tester,
          parseCase(board(edge: edge, sofa: false)),
        );
        for (final col in <int>[1, 2]) {
          final r = g.rectOf(2, col);
          if (edge) {
            // No wall on the board's bottom edge: the sofa's foot shows.
            var shows = 0;
            for (var y = 2; y < 17; y++) {
              final foot = Offset(r.center.dx, r.bottom - y * p);
              if (at(now, foot) != at(bare, foot)) shows++;
            }
            expect(shows, greaterThan(8), reason: 'col $col');
            continue;
          }
          // Low in the sofa's square, inside the lip: the wall, the same
          // with the sofa as without it (the wall hides the sofa's foot).
          // Every pixel of the lip's own rows down the sofa's middle.
          for (var y = 2; y < 9; y++) {
            for (final dx in <double>[-16, -8, 0, 8, 16]) {
              final foot = Offset(r.center.dx + dx * p, r.bottom - y * p);
              expect(
                at(now, foot),
                at(bare, foot),
                reason: 'edge $edge col $col, $y art px up',
              );
            }
          }
          // Higher up, the sofa shows.
          final seat = Offset(r.center.dx, r.bottom - 28 * p);
          expect(at(now, seat), isNot(at(bare, seat)), reason: 'edge $edge');
        }
      }
    },
  );

  testWidgets('APP-UX-043 a head is drawn over the walls, on the edge too', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    // Adam on the Hall's first square, by the wall below him.
    final c = parseCase(house());
    final g = GridGeometry(c.grids.first, _box);
    final withHead = await shot(tester, c, placed: true);
    final old = await shot(tester, c, borders: false, placed: true);
    final middle = g.rectOf(0, 0).center;
    expect(at(withHead, middle), at(old, middle));
    // The Hall's top wall on the grid's edge (owner, 2026-12-13) stands in
    // his square: his head is over it, the face's band (29 art pixels)
    // unseen where the head is.
    final p = g.cell / borderArt;
    final high = Offset(middle.dx, g.rectOf(0, 0).top + 16 * p);
    expect(at(withHead, high), at(old, high));
  });

  testWidgets('APP-UX-043 outdoors: a shore on the water, a fringe on the '
      'path, no line between', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(park);
    final g = GridGeometry(c.grids.first, _box);
    final p = g.cell / borderArt;
    final now = await shot(tester, c);
    final old = await shot(tester, c, borders: false);
    // Two art pixels into the pond below the lawn: the bank, not water.
    final shore = Offset(g.rectOf(2, 1).center.dx, g.rectOf(2, 1).top + 2 * p);
    expect(at(now, shore), isNot(at(old, shore)));
    // Deep in the pond, nothing changed but the grid line's place.
    final deep = Offset(
      g.rectOf(3, 1).center.dx + 5,
      g.rectOf(3, 1).center.dy + 5,
    );
    expect(at(now, deep), at(old, deep));
  });

  testWidgets('APP-UX-043 the toothed land edge comes up to nothing where it '
      'meets the water, running into the shore (owner, 2026-12-13, '
      'easy-111: "Please check water connections at the corners")', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase(park);
    final g = GridGeometry(c.grids.first, _box);
    final p = g.cell / borderArt;
    final now = await shot(tester, c);
    // Green over red: the grass; red over green: the path.
    int green(int rgba) => (rgba >> 16 & 0xFF) - (rgba >> 24 & 0xFF);
    // The lawn's grass spills over the path (column 4) down the line; at
    // the bottom of row 2 that line meets the pond: there the band is gone.
    final r = g.rectOf(1, 3);
    final mid = Offset(r.left + 2.5 * p, r.center.dy);
    expect(green(at(now, mid)), greaterThan(0), reason: 'the band mid-way');
    final end = Offset(r.left + 2.5 * p, r.bottom - 2.5 * p);
    expect(green(at(now, end)), lessThan(0), reason: 'no band at the water');
  });

  test("APP-UX-043 the walls' heights and the doors (owner, 2026-12-13): "
      'inner 30% of a square, outer 45%; a door kind for every material, a '
      'door as wide as its opening, a window narrower', () {
    expect(innerWallArt / borderArt, closeTo(0.30, 0.01));
    expect(outerWallArt / borderArt, closeTo(0.45, 0.01));
    expect(innerFaceAlpha, 0.5);
    for (final m in <String>[
      'house',
      'brick',
      'stone',
      'log',
      'plank',
      'glass',
      'ship',
      'cave',
      'castle',
      'car',
    ]) {
      expect(doorKindOf(m), isNotNull, reason: m);
    }
    expect(doorTo - doorFrom, greaterThan(50));
    expect(windowTo - windowFrom, lessThan(doorTo - doorFrom));
    final spot = openingSpot(
      const Rect.fromLTWH(0, 0, 64, 64),
      Side.north,
      door: true,
    );
    expect(spot.left, doorFrom.toDouble());
    expect(spot.right, doorTo.toDouble());
    expect(spot.center.dy, 0);
  });

  test('APP-UX-043 the foam breathes 1, 2, 3, 2 art pixels and lies still '
      'on a still board (water edges A)', () {
    expect(foamAt(null), 1);
    const quarter = foamBreath / 4;
    expect(
      <int>[for (var k = 0; k < 4; k++) foamAt(k * quarter + 0.01)],
      <int>[1, 2, 3, 2],
    );
  });

  testWidgets('APP-UX-043 rounded corners where one low edge turns: outer and '
      'inner, the strips cut where the corner takes them (corners C)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    // The Woods of 16.jpeg in small: an L of forest in the grass.
    final c = parseCase('''
case test-border-corners
setting camp
area A Field
area B Woods
grid Camp 4 4
A.. A.. A.. A..
A.. B.. B.. A..
A.. B.. A.. A..
A.. A.. A.. A..
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in B
solution A=1:1:1 B=1:2:2 V=1:3:3
''');
    final g = GridGeometry(c.grids.first, _box);
    final art = Art.loaded.value;
    final paint = BorderPainter(c, 0, g, art, BoardGround(c, 0, g, art));
    final corners = paint.corners;
    expect(corners, isNotEmpty);
    expect(corners.every((k) => k.strip == 'bush_line'), isTrue);
    // The forest's first square (row 2, column 2) turns at its top left:
    // an outer corner there, drawn mirrored both ways.
    expect(
      corners.where(
        (k) => !k.inner && k.row == 1 && k.col == 1 && k.sx == -1 && k.sy == -1,
      ),
      hasLength(1),
    );
    // Round the Field's square at row 3, column 3 the forest turns inward:
    // an inner corner at its top left, as drawn.
    expect(
      corners.where(
        (k) => k.inner && k.row == 2 && k.col == 2 && k.sx == 1 && k.sy == 1,
      ),
      hasLength(1),
    );
    expect(corners.where((k) => k.inner), hasLength(1));
    expect(corners.where((k) => !k.inner), hasLength(5));
    for (final k in corners) {
      final name = '${k.strip}_round_${k.inner ? 'in' : 'out'}';
      expect(File('assets/art/borders/$name.png').existsSync(), isTrue);
    }
  });

  testWidgets('APP-UX-043 a low edge follows its boundary where it steps '
      '(owner, 2026-12-13, cat-easy-019): its line side faces the line '
      'whichever side owns it, the outer corner turns with the ground '
      'beyond, the inner one comes into the corner point', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    // A pier stepping down to the right over the sea, as cat-easy-019's.
    String pier(List<String> rows, String solution) =>
        '''
case test-border-pier
setting beach
area A Sea
area C Pier
grid Beach 3 3
${rows.join('\n')}
person A Adam m
person B Bea f
silent V Viola f
clue A is in C
clue B is in A
solution $solution
''';
    final stepped = parseCase(
      pier(<String>[
        'A.. C.. C..',
        'A.. A.. C..',
        'A.. A.. A..',
      ], 'A=1:1:2 V=1:2:3 B=1:3:1'),
    );
    final g = GridGeometry(stepped.grids.first, _box);
    final p = g.cell / borderArt;
    final art = Art.loaded.value;
    final paint = BorderPainter(
      stepped,
      0,
      g,
      art,
      BoardGround(stepped, 0, g, art),
    );
    // The step: an inner corner at row 1, column 2 (the sea's corner poking
    // into the pier), outer corners at the pier's convex corners.
    expect(
      paint.corners.where((k) => k.inner && k.row == 1 && k.col == 2),
      hasLength(1),
    );
    expect(
      paint.corners.where((k) => !k.inner && k.row == 2 && k.col == 2),
      hasLength(1),
    );
    final now = await shot(tester, stepped);
    // At the outer corner (the pier's square at row 2, column 3, its
    // bottom left), one art pixel in from the corner point: the sea turned
    // in, not the pier's planks poking out past the rounded edge.
    final v = g.rectOf(1, 2).bottomLeft;
    final sliver = at(now, v.translate(1.2 * p, -1.2 * p));
    expect(blue(sliver), greaterThan(sliver >> 24 & 0xFF), reason: 'sea');
    // The inner corner's line side runs into the corner point: just inside
    // the pier diagonally off the sea's corner, the edge (dark wood), and
    // one thickness out along the diagonal past its quarter circle, the
    // pier's planks again.
    final w = g.rectOf(0, 1).bottomRight;
    final mirroredPier = parseCase(
      pier(<String>[
        'C.. C.. A..',
        'C.. A.. A..',
        'A.. A.. A..',
      ], 'A=1:1:2 V=1:2:1 B=1:3:3'),
    );
    final other = await shot(tester, mirroredPier);
    // The same step mirrored left to right draws the same edge mirrored:
    // the line side faces the line on both sides (sampled at art pixel
    // centres across the strip down the board, row 2's middle).
    final line = g.rectOf(1, 2).left;
    final mid = g.rectOf(1, 2).center.dy;
    var same = 0;
    for (var k = 0; k < 16; k++) {
      final a = at(now, Offset(line + (k + 0.5) * p, mid));
      final b = at(other, Offset(g.rectOf(1, 0).right - (k + 0.5) * p, mid));
      if ((light(a) - light(b)).abs() < 30) same++;
    }
    expect(same, greaterThanOrEqualTo(14));
    final inside = at(now, w.translate(2 * p, -2 * p));
    final planks = at(now, w.translate(20 * p, -20 * p));
    expect(inside, isNot(planks));
  });

  testWidgets('APP-UX-043 the shore in soft curves that drift, its corners '
      'rounded: an outer corner of the water and an inner one (owner, '
      '2026-12-13, input/shore_sawtooth.png)', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    // The Park: the pond's top right square (row 3, column 3) has the
    // Lawn above and the Path beside: an outer corner of the water.
    final c = parseCase(park);
    final g = GridGeometry(c.grids.first, _box);
    final p = g.cell / borderArt;
    final art = Art.loaded.value;
    final painter = BorderPainter(c, 0, g, art, BoardGround(c, 0, g, art));
    final shores = painter.plan.edges
        .where((e) => e.kind == BorderKind.blend && e.blend == BlendStyle.shore)
        .toList();
    expect(shores, isNotEmpty);
    for (final e in shores) {
      for (final t in <double?>[null, 0.7, 4.2]) {
        final d = painter.shoreDepths(e, t);
        expect(d.every((v) => v >= 3 && v <= 8), isTrue);
        // No teeth: a pixel at most from the next.
        for (var i = 1; i < d.length; i++) {
          expect((d[i] - d[i - 1]).abs(), lessThanOrEqualTo(1));
        }
      }
      // It drifts.
      expect(painter.shoreDepths(e, 0), isNot(painter.shoreDepths(e, 3)));
    }
    // From square to square along one line the bank runs on.
    final along = shores.where((e) => e.across).toList()
      ..sort((a, b) => a.cell.compareTo(b.cell));
    for (var i = 1; i < along.length; i++) {
      final a = painter.shoreDepths(along[i - 1], null).last;
      final b = painter.shoreDepths(along[i], null).first;
      expect((a - b).abs(), lessThanOrEqualTo(1));
    }
    bool water(int rgba) =>
        blue(rgba) > (rgba >> 24 & 0xFF) && blue(rgba) > (rgba >> 16 & 0xFF);
    final now = await shot(tester, c);
    // Eight art pixels in from the corner on the diagonal: the bank,
    // rounded (radius 20), not water.
    final outer = g.rectOf(2, 2).topRight.translate(-8 * p, 8 * p);
    expect(water(at(now, outer)), isFalse);
    // Deep in that square, water.
    expect(water(at(now, g.rectOf(2, 2).center)), isTrue);

    // An inner corner: the Lawn's square pokes into the pond at the
    // corner of row 2, column 2; the bank turns round it there.
    final inner = parseCase('''
case test-border-shore-corner
setting park
area A Lawn
area B Pond
grid Park 3 3
B.. B.. A..
B.. B.. B..
B.. B.. B..
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in B
solution A=1:1:3 B=1:2:1 V=1:3:2
''');
    final g2 = GridGeometry(inner.grids.first, _box);
    final p2 = g2.cell / borderArt;
    final shot2 = await shot(tester, inner);
    // Two art pixels from the corner on the diagonal (the disc's radius is
    // the bank's depth, 3 or more): the bank; ten in, the water.
    final turn = g2.rectOf(1, 1).topRight.translate(-2 * p2, 2 * p2);
    expect(water(at(shot2, turn)), isFalse);
    final open = g2.rectOf(1, 1).topRight.translate(-12 * p2, 12 * p2);
    expect(water(at(shot2, open)), isTrue);
  });

  testWidgets('APP-UX-043 the wall between two station rooms reads: a pale '
      'line along its top, a dark foot, on the Waiting Room planks too '
      '(owner, 2026-12-13 evening, more83/a_station.png: "the Station Cafe '
      'and the Waiting Room have no wall between them")', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final c = parseCase('''
case test-border-station
setting train
area A Station Cafe
area B Waiting Room
grid Station 3 3
A.. A.. A..
B.. B.. B..
B.. B.. B..
person A Adam m
person B Bea f
silent V Viola f
clue A is in A
clue B is in B
solution A=1:1:1 B=1:2:2 V=1:3:3
''');
    final plan = BorderPlan.make(c, 0);
    final walls = <EdgeBorder>[
      for (final e in plan.edges)
        if (!e.onOutline) e,
    ];
    expect(walls, hasLength(3));
    for (final e in walls) {
      expect(e.kind, BorderKind.wall);
      expect(e.material, solidAcrossMaterial);
    }
    final g = GridGeometry(c.grids.first, _box);
    final p = g.cell / borderArt;
    final px = await shot(tester, c);
    final r = g.rectOf(1, 2);
    // Wholly above its line since 2026-12-18 (APP-UX-078).
    final top = r.top - lipArt * p;
    // The pale line (2 art px under the cap's top), right of the clock's
    // column and of the tab.
    // (The room's shade lies over it, so it is read against the cap.)
    final pale = at(px, Offset(r.center.dx + 20 * p, top + 2 * p));
    final cap = at(px, Offset(r.center.dx + 20 * p, top + 4 * p));
    expect(light(pale), greaterThan(light(cap) + 120));
    // The foot, darker than the planks a little below it.
    final foot = at(px, Offset(r.center.dx + 20 * p, top + lipArt * p - p));
    final planks = at(px, Offset(r.center.dx + 20 * p, top + lipArt * p + p));
    expect(light(foot), lessThan(light(planks) - 60));
  });
  testWidgets('APP-UX-081 walls that meet join into one corner; no door or '
      'window cuts it', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    const scale = 4.0;
    var corners = 0;
    var openings = 0;
    for (final t in <String>[
      for (final p in casePacks.values) ...p.take(25),
      ...catPackCases.take(40),
      ...christmasPackCases.take(40),
    ]) {
      final c = parseCase(t);
      final g = GridGeometry(c.grids.first, _box);
      final paint = BorderPainter(c, 0, g, art, BoardGround(c, 0, g, art));
      // The walls alone, on a clear canvas, in the board's order, a square
      // of room round the grid for the walls standing above it.
      final w = ((g.size.width + 2 * g.cell) * scale).ceil();
      final h = ((g.size.height + 2 * g.cell) * scale).ceil();
      final rec = ui.PictureRecorder();
      final canvas = Canvas(rec)
        ..scale(scale)
        ..translate(g.cell, g.cell);
      final lines = paint.byLine();
      for (final l in lines.keys.toList()..sort()) {
        for (final draw in lines[l]!) {
          draw(canvas);
        }
      }
      final data = (await tester.runAsync(() async {
        final img = await rec.endRecording().toImage(w, h);
        return (await img.toByteData())!;
      }))!;
      int alpha(double x, double y) {
        final px = ((x + g.cell) * scale).floor();
        final py = ((y + g.cell) * scale).floor();
        return data.getUint8((py * w + px) * 4 + 3);
      }

      final across = <(int, int), List<EdgeBorder>>{};
      for (final e in paint.plan.edges) {
        if (e.kind != BorderKind.wall || !e.across) continue;
        final x = c.cells[e.cell];
        final line = e.side == Side.south ? x.row + 1 : x.row;
        for (final col in <int>[x.col, x.col + 1]) {
          (across[(line, col)] ??= <EdgeBorder>[]).add(e);
        }
      }
      for (final e in paint.plan.edges) {
        if (e.kind != BorderKind.wall || e.part != WallPart.side) continue;
        final side = paint.sideRect(e);
        if (side == null) continue;
        final x = c.cells[e.cell];
        final col = e.side == Side.west ? x.col : x.col + 1;
        final opening = paint.sideOpening(e);
        for (final line in <int>[x.row, x.row + 1]) {
          for (final a in across[(line, col)] ?? const <EdgeBorder>[]) {
            final span = paint.acrossSpan(a);
            if (span == null) continue;
            corners++;
            final where = '${c.id} r${x.row + 1}c${x.col + 1} ${e.side.name}';
            if (opening != null) {
              openings++;
              expect(
                opening.$2 <= span.$1 || opening.$1 >= span.$2,
                isTrue,
                reason: '$where: its opening runs into the wall across',
              );
            }
            for (var v = span.$1 + 0.3; v < span.$2 - 0.3; v += 0.5) {
              for (var u = side.left + 0.3; u < side.right - 0.3; u += 0.5) {
                expect(
                  alpha(u, v),
                  greaterThan(249),
                  reason: '$where: the corner open at ($u, $v)',
                );
              }
            }
          }
        }
      }
    }
    expect(corners, greaterThan(500));
    expect(openings, greaterThan(20));
  });
}
