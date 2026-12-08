// Where an area's name is written on the grid (APP-UX-008): since
// 2026-12-08 (owner, input/5, "prefer empty squares", and "under the area's
// own wall" the same night) the whole name at its full width on the first
// empty run under the area's top wall, top to bottom and left to right,
// else the first empty run, else one over objects; failing that the rule of
// 2026-12-07 (problems 124 and 125, "Whole name, flat, best spot"): set
// narrower on the top rows, the bottom rows, the other rows; turned up the
// left wall, or cut, only when no flat spot holds it.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import 'tab_fixtures.dart';

void main() {
  tearDown(() => setLanguage(Language.enGb));

  for (final language in <Language>[Language.ro, Language.enGb]) {
    testWidgets('APP-UX-008 problem 124 in ${language.name}: the Garage at its '
        'top left; the Kitchen and the Hall whole, on squares with no '
        'object (2026-12-08)', (tester) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem124);
      final g = phoneGeometry(c, 0);
      final garage = tabOf(c, g, 'Garage');
      expect(tabKind(garage), 'flat');
      expect(garage.bottom, isFalse);
      expect(garage.at, g.rectOf(0, 0).topLeft);
      final kitchen = tabOf(c, g, 'Kitchen');
      expect(tabKind(kitchen), 'flat', reason: kitchen.name);
      expect(kitchen.narrow, 100, reason: kitchen.name);
      expect(kitchen.bottom, isFalse);
      if (language == Language.ro) {
        // "Bucătărie" wants two squares at its full width: not the one
        // under the top wall (set narrower there until 2026-12-08), but
        // the Kitchen's second row.
        expect(kitchen.at, g.rectOf(1, 1).topLeft);
      } else {
        // "Kitchen" holds whole on the one square under the top wall, and
        // the tab stays on it, short of the Hall's wall.
        expect(kitchen.at, g.rectOf(0, 2).topLeft);
        expect(kitchen.box.right, lessThanOrEqualTo(g.rectOf(0, 2).right));
      }
      // The Hall's top square holds the shelf: the first bare one below.
      final hall = tabOf(c, g, 'Hall');
      expect(tabKind(hall), 'flat');
      expect(hall.at, g.rectOf(1, 3).topLeft);
      // Never past the grid's edge.
      expect(hall.box.right, lessThanOrEqualTo(g.rectOf(1, 3).right));
    });

    testWidgets('APP-UX-008 problem 125 in ${language.name}: the Roofs and '
        'the Attic whole and flat, at the top of their first bare squares', (
      tester,
    ) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem125);
      final g = phoneGeometry(c, 0);
      final roofs = tabOf(c, g, 'Roofs');
      expect(tabKind(roofs), 'flat', reason: roofs.name);
      expect(roofs.bottom, isFalse);
      final attic = tabOf(c, g, 'Attic');
      expect(tabKind(attic), 'flat', reason: attic.name);
      if (language == Language.ro) {
        // "Acoperișuri" wants two squares: the bottom row's two, at their
        // top (standing on the bottom wall from 2026-12-07 to 2026-12-08).
        expect(roofs.at, g.rectOf(3, 0).topLeft);
        expect(attic.at, g.rectOf(2, 2).topLeft);
      } else {
        // "Roofs" holds on the one square under the top wall.
        expect(roofs.at, g.rectOf(2, 1).topLeft);
        expect(attic.at, g.rectOf(1, 3).topLeft);
      }
      // The Balcony's top row: the first square clear of the steps.
      final balcony = tabOf(c, g, 'Balcony');
      expect(balcony.at, g.rectOf(0, 1).topLeft);
      // A tap on the Roofs' tab finds it where it is drawn.
      expect(areaTabAt(c, g, tinyFace, roofs.box.center), roofs.area);
    });

    testWidgets('APP-UX-008 input/5 in ${language.name}: the name of the '
        'Playground whole on its third row, not squeezed into its one square '
        'under the top wall (owner, 2026-12-08, "prefer empty squares")', (
      tester,
    ) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem5);
      final g = phoneGeometry(c, 0);
      final playground = tabOf(c, g, 'Playground');
      expect(tabKind(playground), 'flat');
      expect(playground.narrow, 100);
      expect(playground.bottom, isFalse);
      // Under the Rose Garden's wall, not mid-area (owner, 2026-12-08,
      // night: an empty run under the area's own wall first).
      expect(playground.at, g.rectOf(2, 4).topLeft);
      expect(tabOf(c, g, 'Lawn').at, g.rectOf(0, 0).topLeft);
      expect(tabOf(c, g, 'Cafe').at, g.rectOf(2, 0).topLeft);
    });
  }

  testWidgets('APP-UX-008 a name that holds on no flat spot is turned up its '
      'left wall, and cut only when that does not hold it either', (
    tester,
  ) async {
    await loadGameFonts(tester);
    // A column one square wide: no row holds a long name flat.
    final c = parseCase(
      problem124.replaceAll('area H Hall', 'area H Downstairs Cloakroom Hall'),
    );
    final big = GridGeometry(c.grids.first, const Size(395, 395));
    final hall = areaTabs(
      c,
      big,
      tinyFace,
    ).firstWhere((AreaTab t) => t.name.startsWith('Downstairs'));
    expect(tabKind(hall), 'vertical');
    expect(
      (hall.at - Offset(big.rectOf(0, 3).left, big.rectOf(2, 3).bottom))
          .distance,
      lessThan(0.01),
    );
    final small = GridGeometry(c.grids.first, const Size(150, 150));
    final cut = areaTabs(
      c,
      small,
      tinyFace,
    ).firstWhere((AreaTab t) => t.name.startsWith('Downstairs'));
    expect(tabKind(cut), 'cut');
  });

  testWidgets('APP-UX-008 every pack case in English and Romanian: the names '
      'flat, turned and cut, counted (before 2026-12-07, en-GB 8962 / 595 / '
      '32, ro 8839 / 702 / 48; 2026-12-08 en-GB 9502 / 87 / 0, ro 9463 / 118 '
      '/ 8, as before that day)', (tester) async {
    await loadGameFonts(tester);
    for (final language in <Language>[Language.enGb, Language.ro]) {
      final counts = sweepTabs(language);
      // ignore: avoid_print
      print('${language.name}: $counts');
      final all = counts['flat']! + counts['vertical']! + counts['cut']!;
      expect(counts['flat']! / all, greaterThan(0.97), reason: '$counts');
      expect(counts['cut'], lessThanOrEqualTo(32), reason: '$counts');
      // Since 2026-12-08 a whole name goes on the top of its squares; only
      // a name set narrower may stand on a bottom wall (187 en-GB and 209
      // ro before).
      expect(counts['bottom'], lessThanOrEqualTo(10), reason: '$counts');
    }
  });
}
