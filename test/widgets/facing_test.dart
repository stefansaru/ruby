import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/main.dart';
import 'package:ruby/widgets/anchors.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/facing.dart';

import '../support/audited_cases.dart';

/// The owner's book page (`input/problem36.png`, 2026-12-02), rebuilt by
/// hand: the Sleeper down the left with a bed on row 3, First Class across
/// the top and right with a suitcase and a sofa at column 5, rows 1 and 2,
/// Second Class bottom left with a seat at column 2, row 4, and the
/// Dining Car with a table.
const String bookPage = '''
case book-cat-17
title The Second Whistle
setting train
area A Sleeper
area B First Class
area C Second Class
area D Dining Car
kind f sit two-seat sofa
kind b sit bed
kind c sit train seat
kind l block suitcase
kind t block small table
grid Train 5 5
A.. Bl. B.. B.. Bf1
A.. A.. B.. B.. Bf1
A.. Ab2 Ab2 B.. B..
C.. Cc. D.. B.. B..
C.. C.. D.. Dt. D..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
victim V Viola f
clue C is on b
solution A=1:1:1 B=1:2:4 C=1:3:2 D=1:4:3 V=1:5:5
''';

/// A Sleeper of 5 by 3 with [rows] given: to place a bed or a seat.
String sleeper(List<String> rows, [String more = '']) =>
    '''
case book-cat-18
title The Quiet Berth
setting train
area A Sleeper
area B First Class
$more
kind b sit bed
kind c sit train seat
kind f sit two-seat sofa
kind e block kitchen corner counter
kind l block suitcase
grid Train 5 5
${rows.join('\n')}
person A Anna f
person B Ben m
person C Cora f
person D Dan m
victim V Viola f
clue D is in B
solution A=1:1:3 B=1:2:2 C=1:3:1 D=1:4:4 V=1:5:5
''';

/// The first Cats pack case with a window seat on its first grid that
/// [keep] takes (GEN-080).
String windowCase(bool Function(CaseDef c, List<int> group) keep) =>
    catPackCases.firstWhere((String t) {
      final c = parseCase(t);
      return objectsOf(c).any(
        (List<int> g) =>
            c.cells[g.first].grid == 0 && windowSeatOf(c, g) && keep(c, g),
      );
    });

/// The owner's couch (`input/problem114.jpeg`, 2026-12-07), rebuilt by
/// hand: a sofa down column 4, rows 3 and 4, of a Cats home four wide;
/// on row 3 the Hall's border on its left and the grid's edge on its
/// right, on row 4 the Living Room's three squares on its left.
const String couchEdge = '''
case cat-couch-01
title The Couch by the Edge
setting home_cat
area A Garden
area B Hall
area C Living Room
kind e sit tree
kind d sit two-seat sofa
grid Home 4 4
Ae. A.. B.. B..
A.. C.. B.. B..
C.. C.. B.. Cd1
C.. C.. C.. Cd1
person A Anna f
person B Bea f
person C Cora f
silent V Viola f
clue C is on d
solution A=1:2:1 B=1:3:3 C=1:4:4 V=1:1:2
''';

List<int> groupOf(CaseDef c, String name) => objectsOf(c)
    .firstWhere((List<int> g) => c.kinds[c.cells[g.first].kind].name == name);

/// The kind a drawing's name is of: `wide/long_sofa_v2` is a long sofa,
/// `objects/train_seat_2` a seat; an area drawing ([areaDrawings]),
/// `wide/wardrobe_backroom_v1`, is of its kind, a wardrobe.
String kindOfDrawing(String drawing) {
  final file = drawing.split('/').last;
  final bare = file.replaceFirst(RegExp(r'_([hv]\d|2)$'), '');
  for (final MapEntry(key: kind, value: styles) in areaDrawings.entries) {
    for (final style in styles.values) {
      if (bare == '${artName(kind)}_$style') return kind;
    }
  }
  return bare.replaceAll('_', ' ');
}

void main() {
  test("APP-UX-016 the owner's book page: the sofa at column 5, the bed on "
      'row 3 and the seat at column 2 all turn their backs to the wall on '
      'their right, and are mirrored', () {
    final c = parseCase(bookPage);
    final sofa = groupOf(c, 'two-seat sofa');
    final bed = groupOf(c, 'bed');
    final seat = groupOf(c, 'train seat');
    // The sofa: the grid's edge on its right, First Class on its left.
    expect(nearerWall(c, sofa), Back.right);
    expect(mirrorBack(c, sofa, 'wide/two-seat_sofa_v1'), isTrue);
    expect(mirrorBack(c, sofa, 'wide/two-seat_sofa_v2'), isTrue);
    // The bed: First Class's wall beyond column 3, the Sleeper's column 1
    // before column 2. Its headboard is drawn on the left.
    expect(nearerWall(c, bed), Back.right);
    expect(mirrorBack(c, bed, 'wide/bed_h1'), isTrue);
    expect(mirrorBack(c, bed, 'wide/bed_h2'), isTrue);
    // The seat: the Dining Car beyond column 2, column 1 of Second Class
    // on its left. Both seat drawings have their back at the left (looked
    // at on 2026-12-13): both are mirrored. Alone in its row it is not
    // paired with another (`pairFacing`, B-19 option B).
    expect(nearerWall(c, seat), Back.right);
    expect(pairFacing(c, seat), isNull);
    expect(mirrorBack(c, seat, 'objects/train_seat'), isTrue);
    expect(mirrorBack(c, seat, 'objects/train_seat_2'), isTrue);
    // Nothing else on the page has a back.
    expect(nearerWall(c, groupOf(c, 'suitcase')), isNull);
    expect(nearerWall(c, groupOf(c, 'small table')), isNull);
  });

  test('APP-UX-016 a back goes to the nearer wall; in the middle, round a '
      'corner, or drawn from the front, the drawing stays as it is', () {
    // A seat at column 1: the grid's edge on its left.
    var c = parseCase(
      sleeper(<String>[
        'Ac. A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    expect(nearerWall(c, groupOf(c, 'train seat')), Back.left);
    expect(
      mirrorBack(c, groupOf(c, 'train seat'), 'objects/train_seat'),
      isFalse,
    );
    // Both seat drawings have their back at the left (2026-12-13).
    expect(
      mirrorBack(c, groupOf(c, 'train seat'), 'objects/train_seat_2'),
      isFalse,
    );
    // A seat between two area borders, as near each (Second Class on its
    // left, First Class on its right): drawn as it is.
    c = parseCase(
      sleeper(<String>[
        'C.. A.. A.. B.. B..',
        'C.. A.. A.. B.. B..',
        'C.. Ac. B.. B.. B..',
        'C.. A.. A.. B.. Bl.',
        'C.. A.. A.. B.. B..',
      ], 'area C Second Class'),
    );
    expect(nearerWall(c, groupOf(c, 'train seat')), isNull);
    expect(
      mirrorBack(c, groupOf(c, 'train seat'), 'objects/train_seat'),
      isFalse,
    );
    expect(
      mirrorBack(c, groupOf(c, 'train seat'), 'objects/train_seat_2'),
      isFalse,
    );
    // A bed lying down at column 3, the Sleeper's wall on its right: the
    // drawing of a bed down is a front view, which no mirror turns.
    c = parseCase(
      sleeper(<String>[
        'A.. A.. Ab1 B.. B..',
        'A.. A.. Ab1 B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    final bed = groupOf(c, 'bed');
    expect(nearerWall(c, bed), Back.right);
    expect(mirrorBack(c, bed, 'wide/bed_v1'), isFalse);
    // An object over two rows takes each side's nearest row: a sofa down
    // column 2 has Second Class right beside it on row 1 (and a square of
    // the Sleeper on row 2), and one square of the Sleeper on its right on
    // both rows.
    c = parseCase(
      sleeper(<String>[
        'C.. Af1 A.. B.. B..',
        'A.. Af1 A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ], 'area C Second Class'),
    );
    expect(nearerWall(c, groupOf(c, 'two-seat sofa')), Back.left);
    // A kitchen corner counter (no back) and a square of no object: nothing.
    c = parseCase(
      sleeper(<String>[
        'Ae1 Ae1 A.. B.. B..',
        'Ae1 A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    expect(nearerWall(c, groupOf(c, 'kitchen corner counter')), isNull);
    expect(nearerWall(c, <int>[]), isNull);
    expect(nearerWall(c, <int>[c.cells.length - 1]), isNull);
  });

  test('APP-UX-016 a tie goes to the grid edge over an area border; two '
      'borders or two edges stay as drawn (problem 114)', () {
    // The owner's couch, and the same on a train: a sofa down the last
    // column, an area border on its left on one row and the grid's edge
    // on its right on both.
    expect(
      nearerWall(
        parseCase(couchEdge),
        groupOf(parseCase(couchEdge), 'two-seat sofa'),
      ),
      Back.right,
    );
    var c = parseCase(
      sleeper(<String>[
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. A.. Bf1',
        'A.. A.. A.. B.. Bf1',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    final sofa = groupOf(c, 'two-seat sofa');
    expect(nearerWall(c, sofa), Back.right);
    expect(mirrorBack(c, sofa, 'wide/two-seat_sofa_v1'), isTrue);
    // The same on the left: the grid's edge at column 1, a border at 2.
    c = parseCase(
      sleeper(<String>[
        'Cf1 A.. A.. B.. B..',
        'Cf1 C.. A.. B.. B..',
        'C.. C.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ], 'area C Second Class'),
    );
    expect(nearerWall(c, groupOf(c, 'two-seat sofa')), Back.left);
    // A seat one square from each wall: the grid's edge on the left, the
    // Sleeper's border on the right; the edge wins.
    c = parseCase(
      sleeper(<String>[
        'A.. Ac. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    expect(nearerWall(c, groupOf(c, 'train seat')), Back.left);
    // Two edges in a tie: a seat in the middle of a row of five squares
    // of Second Class, the grid's edge two squares away on both sides.
    // (Two borders in a tie: the test above.)
    c = parseCase(
      sleeper(<String>[
        'C.. C.. Cc. C.. C..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ], 'area C Second Class'),
    );
    expect(nearerWall(c, groupOf(c, 'train seat')), isNull);
  });

  test('GEN-080 a standing window seat turns its window to the outer wall, '
      'not the nearer one; lying across it is drawn as it is', () {
    // The Living Room (A) top left, the Garden outdoors (C) at its right,
    // the Hall (B) indoors below.
    CaseDef home(List<String> rows) => parseCase('''
case test-001
title The Window
setting home_cat
area A Living Room
area B Hall
area C Garden
kind w sit window seat
grid Downstairs 5 5
${rows.join('\n')}
person A Anna f
silent V Victor m
''');
    // Standing beside the Garden: its wall is at the right, mirrored.
    final right = home(<String>[
      'A.. A.. Aw1 C.. C..',
      'A.. A.. Aw1 C.. C..',
      'A.. A.. A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    final r = groupOf(right, 'window seat');
    expect(windowSeatFacing(right, r), Back.right);
    expect(mirrorBack(right, r, 'wide/window_seat_v1'), isTrue);
    expect(mirrorBack(right, r, 'wide/window_seat_v2'), isTrue);
    // At the grid's left edge: drawn as it is.
    final left = home(<String>[
      'Aw1 A.. A.. C.. C..',
      'Aw1 A.. A.. C.. C..',
      'A.. A.. A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    final l = groupOf(left, 'window seat');
    expect(windowSeatFacing(left, l), Back.left);
    expect(mirrorBack(left, l, 'wide/window_seat_v1'), isFalse);
    // A window seat is not backed: the nearer wall never turns it.
    expect(nearerWall(left, l), isNull);
    // Lying across under the top edge: the window is at the top.
    final across = home(<String>[
      'A.. Aw1 Aw1 C.. C..',
      'A.. A.. A.. C.. C..',
      'A.. A.. A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    final a = groupOf(across, 'window seat');
    expect(windowSeatFacing(across, a), isNull);
    expect(mirrorBack(across, a, 'wide/window_seat_h1'), isFalse);
    expect(windowSeatOf(across, a), isTrue);
    expect(windowSeatOf(across, <int>[]), isFalse);
    expect(windowSeatFacing(across, <int>[]), isNull);
    expect(windowSeatOf(across, <int>[0]), isFalse);
  });

  test('APP-UX-016 a window seat is moved onto its wall: its window covers '
      'the wall line, its outer edge on the outer edge of the line', () {
    CaseDef home(List<String> rows) => parseCase('''
case test-001
title The Window
setting home_cat
area A Living Room
area B Hall
area C Garden
kind w sit window seat
kind s sit two-seat sofa
grid Downstairs 5 5
${rows.join('\n')}
person A Anna f
silent V Victor m
''');
    const wall = 0.09;
    // The couch's back (pixel 21 of 80 standing, 24 lying) of a drawing
    // 0.95 deep, centred with 0.025 of floor each side, less half the wall
    // line: it then touches the line's inner edge (owner, 2026-12-06: "the
    // couch itself must be touching the wall").
    const by = 0.025 + 0.95 * 21 / 80 - wall / 2;
    const byAcross = 0.025 + 0.95 * 24 / 80 - wall / 2;
    final right = home(<String>[
      'A.. A.. Aw1 C.. C..',
      'A.. A.. Aw1 C.. C..',
      'As1 As1 A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    final r = groupOf(right, 'window seat');
    for (final d in <String>['wide/window_seat_v1', 'wide/window_seat_v2']) {
      final s = windowSeatShift(right, r, d, wall)!;
      expect(s.wall, WindowWall.right);
      expect(s.by, closeTo(by, 1e-9));
      // The whole window reaches past the squares' edge: from the couch's
      // back at the line's inner edge out to its first pixel.
      expect(s.reach, closeTo(0.95 * 20 / 80 - wall / 2, 1e-9));
    }
    // The couch's back then lies on the wall line's inner edge.
    expect(
      (1 - longDepth) / 2 + longDepth * 21 / windowDrawingDepth - by,
      closeTo(wall / 2, 1e-9),
    );
    // Not a window seat, or a drawing with no band: not moved.
    expect(
      windowSeatShift(
        right,
        groupOf(right, 'two-seat sofa'),
        'wide/two-seat_sofa_h1',
        wall,
      ),
      isNull,
    );
    expect(windowSeatShift(right, r, 'wide/window_seat', wall), isNull);
    final left = home(<String>[
      'Aw1 A.. A.. C.. C..',
      'Aw1 A.. A.. C.. C..',
      'A.. A.. A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    expect(
      windowSeatShift(
        left,
        groupOf(left, 'window seat'),
        'wide/window_seat_v1',
        wall,
      )!.wall,
      WindowWall.left,
    );
    final across = home(<String>[
      'A.. Aw1 Aw1 C.. C..',
      'A.. A.. A.. C.. C..',
      'A.. A.. A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    final a = windowSeatShift(
      across,
      groupOf(across, 'window seat'),
      'wide/window_seat_h2',
      wall,
    )!;
    expect(a.wall, WindowWall.top);
    expect(a.by, closeTo(byAcross, 1e-9));
    expect(a.reach, closeTo(0.95 * 23 / 80 - wall / 2, 1e-9));
    // In the middle of the room, no outer wall (a hand-written case):
    // drawn where it is.
    final inside = home(<String>[
      'A.. A.. A.. C.. C..',
      'A.. Aw1 Aw1 C.. C..',
      'A.. A.. A.. C.. C..',
      'B.. B.. B.. B.. B..',
      'B.. B.. B.. B.. B..',
    ]);
    expect(windowSeatWall(inside, groupOf(inside, 'window seat')), isNull);
    expect(
      windowSeatShift(
        inside,
        groupOf(inside, 'window seat'),
        'wide/window_seat_h1',
        wall,
      ),
      isNull,
    );
  });

  testWidgets('APP-UX-016 the window bands match the drawings: nothing before '
      'the first pixel, the window in it', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    for (final e in windowBands.entries) {
      final standing = e.key.contains('_v');
      final image = art.long(
        'window seat',
        standing ? Lie.v : Lie.h,
        e.key.endsWith('2') ? 1 : 0,
      )!;
      expect(image.name, e.key);
      final data = (await tester.runAsync(image.image.toByteData))!;
      final w = image.image.width;
      int alpha(int along, int deep) => standing
          ? data.getUint8((along * w + deep) * 4 + 3)
          : data.getUint8((deep * w + along) * 4 + 3);
      final length = standing ? image.image.height : w;
      expect(standing ? w : image.image.height, windowDrawingDepth);
      bool any(int deep) =>
          <int>[for (var i = 0; i < length; i++) alpha(i, deep)]
              .any((int a) => a > 0);
      expect(any(e.value.$1 - 1), isFalse, reason: e.key);
      expect(any(e.value.$1), isTrue, reason: e.key);
    }
  });

  test('APP-UX-016 every drawing named in the table exists and is of a '
      'kind with a back; every such kind has one; none is also mounted, and '
      'each is a kind of some place', () {
    final kinds = <String>{
      for (final s in <SettingDef>[
        ...settings,
        ...christmasSettings,
        ...moreSettings,
      ])
        for (final k in s.kinds) k.name,
    };
    for (final drawing in drawnBacks.keys) {
      expect(
        File('assets/art/$drawing.png').existsSync(),
        isTrue,
        reason: drawing,
      );
      expect(
        backedKinds.union(windowSeatKinds),
        contains(kindOfDrawing(drawing)),
        reason: drawing,
      );
    }
    final named = <String>{for (final d in drawnBacks.keys) kindOfDrawing(d)};
    // A window seat turns to its outer wall (GEN-080), not to the nearer
    // wall: it is in the table but not backed.
    expect(named, backedKinds.union(windowSeatKinds));
    expect(backedKinds.intersection(windowSeatKinds), isEmpty);
    expect(backedKinds.intersection(mountedKinds), isEmpty);
    expect(kinds.containsAll(backedKinds), isTrue);
    expect(
      const KindSpec('x', 'bed', sit: true, shape: Shape.two).backed,
      isTrue,
    );
    expect(const KindSpec('x', 'armchair', sit: true).backed, isFalse);
    // A one-square drawing of a backed kind that is drawn but not in the
    // table would face at random: there is none.
    for (final kind in backedKinds) {
      final name = artName(kind);
      for (final file in <String>['objects/$name', 'objects/${name}_2']) {
        if (File('assets/art/$file.png').existsSync()) {
          expect(drawnBacks.keys, contains(file), reason: file);
        }
      }
    }
  });

  test('APP-UX-016 the back-room cupboard of Cats Easy 178 faces into the '
      'Laundry, and every area drawing of a backed kind is in the table as '
      "the kind's own drawings are", () {
    // Owner, 2026-12-16 (more99/compare_wardrobe_cat-easy-178.png): "the
    // wardrobe in the top right corner is facing the wrong way". It stands
    // down column 6 against the right wall; its doors are drawn at the
    // right, so it is mirrored to show them to the room.
    // Kept as it was before the packs were made again on 2026-12-18.
    final c = auditedCase('cat-easy-178');
    final wardrobe = groupOf(c, 'wardrobe');
    expect(c.areas[c.cells[wardrobe.first].area].name, 'Laundry');
    expect(areaStyleOf('wardrobe', 'Laundry'), 'backroom');
    expect(nearerWall(c, wardrobe), Back.right);
    for (final d in <String>[
      'wide/wardrobe_backroom_v1',
      'wide/wardrobe_backroom_v2',
      'wide/wardrobe_v1',
      'wide/wardrobe_v2',
    ]) {
      expect(mirrorBack(c, wardrobe, d), isTrue, reason: d);
    }
    // The larder shelves standing, open to the right, turn the same way.
    expect(drawnBacks['wide/larder_shelves_v1'], Back.left);
    expect(drawnBacks['wide/larder_shelves_v2'], Back.left);
    for (final MapEntry(key: kind, value: styles) in areaDrawings.entries) {
      if (!backedKinds.contains(kind)) continue;
      for (final style in styles.values.toSet()) {
        for (final way in <String>['h', 'v']) {
          for (final n in <int>[1, 2]) {
            final own = 'wide/${artName(kind)}_$way$n';
            final area = 'wide/${artName(kind)}_${style}_$way$n';
            if (!File('assets/art/$area.png').existsSync()) continue;
            expect(drawnBacks[area], drawnBacks[own], reason: area);
          }
        }
      }
    }
  });

  test('APP-UX-016 every pack case: no object of a kind without a back is '
      'ever turned, and the backed objects that turn are counted', () {
    var backed = 0;
    var near = 0;
    var flips = 0;
    final byKind = <String, int>{};
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
    ]) {
      final c = parseCase(text);
      final variants = variantsOf(c);
      for (final group in objectsOf(c)) {
        final kind = c.kinds[c.cells[group.first].kind].name;
        final wall = nearerWall(c, group);
        if (!backedKinds.contains(kind)) {
          expect(wall, isNull, reason: '${c.id} $kind');
          continue;
        }
        // A diving board is not backed: the two mirrors never meet.
        expect(mirrorAlong(c, group), isFalse);
        backed++;
        if (wall != null) near++;
        // The drawing the grid shows (as `Art.object` and `Art.long`
        // choose it): every backed kind has two of each way it can lie,
        // or a one-square kind one or two.
        final cells = <(int, int)>[
          for (final x in group) (c.cells[x].row, c.cells[x].col),
        ];
        final odd = variants[group.first]!.isOdd;
        final name = artName(kind);
        final drawing = group.length == 1
            ? (odd && File('assets/art/objects/${name}_2.png').existsSync()
                  ? 'objects/${name}_2'
                  : 'objects/$name')
            : 'wide/${name}_${lieOf(cells).name}${odd ? 2 : 1}';
        if (mirrorBack(c, group, drawing)) {
          flips++;
          byKind[kind] = (byKind[kind] ?? 0) + 1;
        }
      }
    }
    // ignore: avoid_print
    print(
      'APP-UX-016 sweep: $backed backed objects, $near with a nearer wall, '
      '$flips mirrored as drawn; $byKind',
    );
    expect(backed, greaterThan(0));
    expect(flips, greaterThan(0));
  });

  // The grid drawn with the art: the owner's page and three pack cases.
  // Saved as PNGs only when RUBY_SHOTS names a folder (`facing_<name>.png`).
  testWidgets("APP-UX-016 the grid draws the owner's page and pack cases "
      'with their backs to the walls', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final dir = Platform.environment['RUBY_SHOTS'];
    final boundary = GlobalKey();
    String pick(List<String> pack, String kind) => pack.firstWhere(
      (String t) => t.contains(' $kind\n') && t.contains('grid '),
    );
    final cases = <String, String>{
      'owner': bookPage,
      // Problem 114 (2026-12-07): the couch at the grid's edge in a tie.
      'couch_edge': couchEdge,
      'bed': pick(casePacks['normal']!, 'bed'),
      'two-seat sofa': pick(casePacks['hard']!, 'long sofa'),
      // No chair since 2026-12-11: the stool in its place has no back.
      // APP-UX-013: the long bench drawn 0.45 of a square deep (2026-12-06).
      'long_bench': pick(casePacks['normal']!, 'long bench'),
      // GEN-080: a Cats case with a window seat standing on an outer wall
      // at its right (drawn mirrored), and one with a seat lying across.
      'window_right': windowCase(
        (CaseDef c, List<int> g) => windowSeatFacing(c, g) == Back.right,
      ),
      'window_across': windowCase((CaseDef c, List<int> g) {
        final rows = <int>{for (final x in g) c.cells[x].row};
        return rows.length == 1;
      }),
    };
    for (final e in cases.entries) {
      await tester.pumpWidget(
        RepaintBoundary(
          key: boundary,
          child: MaterialApp(
            key: ValueKey<String>(e.key),
            theme: themeFor(),
            home: Scaffold(
              body: Center(
                child: CaseGrid(
                  session: CaseSession(parseCase(e.value)),
                  gridIndex: 0,
                  onTapCell: (int _) {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: e.key);
      if (dir == null) continue;
      await tester.runAsync(() async {
        final box =
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await box.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/facing_${e.key}.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
        File('$dir/facing_${e.key}.txt').writeAsStringSync(e.value);
      });
    }
  });
}
