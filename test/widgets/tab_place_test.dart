// Where an area's name is written on the grid (APP-UX-008): since
// 2026-12-09 (owner, N5 and N6, on input/8a and input/8b) under the area's
// top wall at its top left, over objects if need be; on its bottom wall
// only when the area is one square wide with an object on its top square;
// never mid-area; down the area's column when it does not fit across, cut
// only when it fits neither way; off a head when someone stands under it
// (R45).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import 'tab_fixtures.dart';

void main() {
  tearDown(() => setLanguage(Language.enGb));

  for (final language in <Language>[Language.ro, Language.enGb]) {
    testWidgets('APP-UX-008 problem 124 in ${language.name}: the Garage and '
        'the Kitchen at their top left; the Hall, one square wide under a '
        'shelf, on its bottom wall (2026-12-09)', (tester) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem124);
      final g = phoneGeometry(c, 0);
      final garage = tabOf(c, g, 'Garage');
      expect(tabKind(garage), 'flat');
      expect(garage.bottom, isFalse);
      expect(garage.at, g.rectOf(0, 0).topLeft);
      // "Bucătărie" set narrower on its one square under the top wall:
      // not mid-area (its second row until 2026-12-09).
      final kitchen = tabOf(c, g, 'Kitchen');
      expect(tabKind(kitchen), 'flat', reason: kitchen.name);
      expect(kitchen.bottom, isFalse);
      expect(kitchen.at, g.rectOf(0, 2).topLeft);
      expect(kitchen.box.right, lessThanOrEqualTo(g.rectOf(0, 2).right + 0.01));
      final hall = tabOf(c, g, 'Hall');
      expect(tabKind(hall), 'flat');
      expect(hall.bottom, isTrue);
      expect(hall.at, g.rectOf(2, 3).bottomLeft);
      expect(hall.box.right, lessThanOrEqualTo(g.rectOf(2, 3).right + 0.01));
    });

    testWidgets('APP-UX-008 problem 125 in ${language.name}: the Balcony over '
        'its steps at its top left; the Roofs and the Attic at their top '
        'left, down their column when they do not fit across', (tester) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem125);
      final g = phoneGeometry(c, 0);
      final balcony = tabOf(c, g, 'Balcony');
      expect(balcony.at, g.rectOf(0, 0).topLeft);
      final roofs = tabOf(c, g, 'Roofs');
      final attic = tabOf(c, g, 'Attic');
      expect(roofs.at, g.rectOf(2, 1).topLeft);
      expect(attic.at, g.rectOf(1, 3).topLeft);
      for (final t in <AreaTab>[roofs, attic]) {
        expect(t.bottom, isFalse, reason: t.name);
        expect(tabKind(t), isNot('cut'), reason: t.name);
      }
      if (language == Language.ro) {
        // "Acoperișuri" does not fit one square across, even narrower
        // (cut to "Acoperiș..." on problem 125): down its column.
        expect(tabKind(roofs), 'vertical');
        expect(roofs.box.bottom, lessThanOrEqualTo(g.rectOf(3, 1).bottom));
      } else {
        expect(tabKind(roofs), 'flat');
        expect(tabKind(attic), 'flat');
      }
      // A tap on the Roofs' tab finds it where it is drawn.
      expect(areaTabAt(c, g, tinyFace, roofs.box.center), roofs.area);
    });

    testWidgets('APP-UX-008 input/5 in ${language.name}: the name of the '
        'Playground at its top left, under its one square of top wall, never '
        'mid-area (2026-12-09)', (tester) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem5);
      final g = phoneGeometry(c, 0);
      final playground = tabOf(c, g, 'Playground');
      expect(tabKind(playground), isNot('cut'));
      expect(playground.bottom, isFalse);
      expect(playground.at, g.rectOf(1, 3).topLeft);
      expect(tabOf(c, g, 'Lawn').at, g.rectOf(0, 0).topLeft);
      expect(tabOf(c, g, 'Cafe').at, g.rectOf(2, 0).topLeft);
    });
  }

  testWidgets('APP-UX-008 a long name runs down its column, reading from the '
      'top; on a bottom wall it stands on it; cut only when it fits neither '
      'way (2026-12-09, N6)', (tester) async {
    await loadGameFonts(tester);
    // The Hall: one square wide, a shelf on its top square.
    final c = parseCase(
      problem124.replaceAll('area H Hall', 'area H Downstairs Cloakroom Hall'),
    );
    final big = GridGeometry(c.grids.first, const Size(395, 395));
    AreaTab hallOn(GridGeometry g) => areaTabs(
      c,
      g,
      tinyFace,
    ).firstWhere((AreaTab t) => t.name.startsWith('Downstairs'));
    final hall = hallOn(big);
    expect(tabKind(hall), 'vertical');
    expect(hall.box.left, closeTo(big.rectOf(0, 3).left, 0.01));
    expect(hall.box.bottom, closeTo(big.rectOf(2, 3).bottom, 0.01));
    expect(hall.box.top, greaterThanOrEqualTo(big.rectOf(0, 3).top - 0.01));
    expect(hall.box.width, closeTo(hall.height, 0.01));
    final small = GridGeometry(c.grids.first, const Size(100, 100));
    expect(tabKind(hallOn(small)), 'cut');
    // Without the shelf: from the top down.
    final open = parseCase(
      problem124
          .replaceAll('area H Hall', 'area H Downstairs Cloakroom Hall')
          .replaceAll('Hs.', 'H..'),
    );
    final down = areaTabs(
      open,
      big,
      tinyFace,
    ).firstWhere((AreaTab t) => t.name.startsWith('Downstairs'));
    expect(tabKind(down), 'vertical');
    expect(down.at, big.rectOf(0, 3).topLeft);
  });

  testWidgets('APP-UX-008 R45: a tab over a head moves to the bottom wall, '
      'and a tap finds it there', (tester) async {
    await loadGameFonts(tester);
    // In input/5 as it is, the Cafe's name hangs from the wall under the
    // Lawn's lowest row, (2, 0): the Lawn's name stays over the head
    // rather than stand on that wall (owner, 2026-12-10, TODO 297: no two
    // tags side by side; until then it moved there).
    final crowded = parseCase(problem5);
    final cg = phoneGeometry(crowded, 0);
    final lawnTab = tabOf(crowded, cg, 'Lawn');
    expect(lawnTab.at, cg.rectOf(0, 0).topLeft);
    final cpos = List<int>.filled(crowded.people.length, -1);
    cpos[0] = crowded.grids[0].cellAt[0][0];
    final stayed = areaTabs(
      crowded,
      cg,
      tinyFace,
      pos: cpos,
    ).firstWhere((AreaTab t) => t.area == lawnTab.area);
    expect(stayed.bottom, isFalse);
    expect(stayed.at, cg.rectOf(0, 0).topLeft);
    // With the Lawn one square longer, (2, 0), the Cafe's name hangs from
    // (2, 1) and the wall under (2, 0) is free: the Lawn's name goes to
    // its bottom wall, the left of its lowest row.
    final c = parseCase(problem5.replaceFirst('A.. A.. E..', 'D.. A.. E..'));
    final g = phoneGeometry(c, 0);
    final lawn = tabOf(c, g, 'Lawn');
    expect(lawn.at, g.rectOf(0, 0).topLeft);
    final pos = List<int>.filled(c.people.length, -1);
    pos[0] = c.grids[0].cellAt[0][0];
    final moved = areaTabs(
      c,
      g,
      tinyFace,
      pos: pos,
    ).firstWhere((AreaTab t) => t.area == lawn.area);
    expect(moved.bottom, isTrue);
    expect(moved.at, g.rectOf(2, 0).bottomLeft);
    expect(areaTabAt(c, g, tinyFace, moved.box.center, pos: pos), lawn.area);
  });

  testWidgets('APP-UX-008 every pack case in English and Romanian: the names '
      'flat, down their column and cut, counted; none mid-area', (
    tester,
  ) async {
    await loadGameFonts(tester);
    for (final language in <Language>[Language.enGb, Language.ro]) {
      final counts = sweepTabs(language);
      // ignore: avoid_print
      print('${language.name}: $counts');
      final all = counts['flat']! + counts['vertical']! + counts['cut']!;
      expect(counts['flat']! / all, greaterThan(0.9), reason: '$counts');
      // A name is cut only when it fits neither across nor down: 2026-12-09
      // en-GB 0, ro 12 (8 before, on any row of the area) over 1800 cases;
      // ro 31 over the 3600 of the evening of 2026-12-09.
      expect(counts['cut'], lessThanOrEqualTo(32), reason: '$counts');
    }
    // Never mid-area: every tab on a square under the area's top wall, or
    // standing on its bottom wall.
    setLanguage(Language.ro);
    for (final mode in Mode.values) {
      for (final text in packsFor(mode)['normal']!) {
        final c = parseCase(text);
        for (var gi = 0; gi < c.grids.length; gi++) {
          final g = phoneGeometry(c, gi);
          final grid = c.grids[gi];
          bool mine(int r, int k, int area) =>
              r >= 0 &&
              r < grid.rows &&
              grid.cellAt[r][k] >= 0 &&
              c.cells[grid.cellAt[r][k]].area == area;
          for (final t in areaTabs(c, g, tinyFace)) {
            final box = t.box;
            final top = c.cells[g.cellAt(box.topLeft + const Offset(1, 1))];
            final low = c.cells[g.cellAt(box.bottomLeft + const Offset(1, -1))];
            // Hanging from the top wall of its first square, or standing on
            // the bottom wall of its last.
            final hangs =
                (box.top - g.rectOf(top.row, top.col).top).abs() < 0.5 &&
                !mine(top.row - 1, top.col, t.area);
            final stands =
                (box.bottom - g.rectOf(low.row, low.col).bottom).abs() < 0.5 &&
                !mine(low.row + 1, low.col, t.area);
            expect(hangs || stands, isTrue, reason: '${c.id} ${t.name}');
          }
        }
      }
    }
  });
}
