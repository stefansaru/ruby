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
kind f sit sofa
kind b sit bed
kind c sit seat
kind l block suitcase
kind t block table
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
kind c sit seat
kind f sit sofa
kind e block corner counter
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

List<int> groupOf(CaseDef c, String name) => objectsOf(c)
    .firstWhere((List<int> g) => c.kinds[c.cells[g.first].kind].name == name);

/// The kind a drawing's name is of: `wide/long_sofa_v2` is a long sofa,
/// `objects/seat_2` a seat.
String kindOfDrawing(String drawing) {
  final file = drawing.split('/').last;
  final bare = file.replaceFirst(RegExp(r'_([hv]\d|2)$'), '');
  return bare.replaceAll('_', ' ');
}

void main() {
  test("APP-UX-016 the owner's book page: the sofa at column 5, the bed on "
      'row 3 and the seat at column 2 all turn their backs to the wall on '
      'their right, and are mirrored', () {
    final c = parseCase(bookPage);
    final sofa = groupOf(c, 'sofa');
    final bed = groupOf(c, 'bed');
    final seat = groupOf(c, 'seat');
    // The sofa: the grid's edge on its right, First Class on its left.
    expect(nearerWall(c, sofa), Back.right);
    expect(mirrorBack(c, sofa, 'wide/sofa_v1'), isTrue);
    expect(mirrorBack(c, sofa, 'wide/sofa_v2'), isTrue);
    // The bed: First Class's wall beyond column 3, the Sleeper's column 1
    // before column 2. Its headboard is drawn on the left.
    expect(nearerWall(c, bed), Back.right);
    expect(mirrorBack(c, bed, 'wide/bed_h1'), isTrue);
    expect(mirrorBack(c, bed, 'wide/bed_h2'), isTrue);
    // The seat: the Dining Car beyond column 2, column 1 of Second Class
    // on its left. The blue seat has its back on the left, the red one on
    // the right already.
    expect(nearerWall(c, seat), Back.right);
    expect(mirrorBack(c, seat, 'objects/seat'), isTrue);
    expect(mirrorBack(c, seat, 'objects/seat_2'), isFalse);
    // Nothing else on the page has a back.
    expect(nearerWall(c, groupOf(c, 'suitcase')), isNull);
    expect(nearerWall(c, groupOf(c, 'table')), isNull);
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
    expect(nearerWall(c, groupOf(c, 'seat')), Back.left);
    expect(mirrorBack(c, groupOf(c, 'seat'), 'objects/seat'), isFalse);
    expect(mirrorBack(c, groupOf(c, 'seat'), 'objects/seat_2'), isTrue);
    // A seat in the middle of a Sleeper three wide: drawn as it is.
    c = parseCase(
      sleeper(<String>[
        'A.. Ac. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    expect(nearerWall(c, groupOf(c, 'seat')), isNull);
    expect(mirrorBack(c, groupOf(c, 'seat'), 'objects/seat'), isFalse);
    expect(mirrorBack(c, groupOf(c, 'seat'), 'objects/seat_2'), isFalse);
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
    expect(nearerWall(c, groupOf(c, 'sofa')), Back.left);
    // A corner counter (no back) and a square of no object: nothing.
    c = parseCase(
      sleeper(<String>[
        'Ae1 Ae1 A.. B.. B..',
        'Ae1 A.. A.. B.. B..',
        'A.. A.. A.. B.. B..',
        'A.. A.. A.. B.. Bl.',
        'A.. A.. A.. B.. B..',
      ]),
    );
    expect(nearerWall(c, groupOf(c, 'corner counter')), isNull);
    expect(nearerWall(c, <int>[]), isNull);
    expect(nearerWall(c, <int>[c.cells.length - 1]), isNull);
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
      expect(backedKinds, contains(kindOfDrawing(drawing)), reason: drawing);
    }
    final named = <String>{for (final d in drawnBacks.keys) kindOfDrawing(d)};
    expect(named, backedKinds);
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
      'bed': pick(casePacks['normal']!, 'bed'),
      'sofa': pick(casePacks['hard']!, 'long sofa'),
      'chair': pick(casePacks['easy']!, 'chair'),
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
