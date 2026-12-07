// Where an area's name is written on the grid (owner, 2026-12-07, problems
// 124 and 125, "Whole name, flat, best spot"; APP-UX-008): the whole name
// flat on the area's top rows, else its bottom rows, else its other rows,
// a spot clear of objects first; turned up the left wall, or cut, only
// when no flat spot holds it.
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
    testWidgets('APP-UX-008 problem 124 in ${language.name}: the Garage, an '
        'L, at its top left; the Kitchen and the Hall flat', (tester) async {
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
      // The Kitchen's top row: its one square under the top wall holds the
      // whole name ("Bucătărie" set narrower), and the tab stays on it,
      // short of the Hall's wall.
      expect(kitchen.bottom, isFalse);
      expect(kitchen.at, g.rectOf(0, 2).topLeft);
      expect(kitchen.box.right, lessThanOrEqualTo(g.rectOf(0, 2).right));
      final hall = tabOf(c, g, 'Hall');
      expect(tabKind(hall), 'flat');
      expect(hall.at, g.rectOf(0, 3).topLeft);
      // Never past the grid's edge.
      expect(hall.box.right, lessThanOrEqualTo(g.rectOf(0, 3).right));
    });

    testWidgets('APP-UX-008 problem 125 in ${language.name}: the Roofs flat, '
        'on the bottom of their two squares when the name is long, the '
        'Attic flat', (tester) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem125);
      final g = phoneGeometry(c, 0);
      final roofs = tabOf(c, g, 'Roofs');
      expect(tabKind(roofs), 'flat', reason: roofs.name);
      if (language == Language.ro) {
        // "Acoperișuri" holds on no top row (one square): on the bottom
        // of the bottom row, inside the area, on the grid's edge.
        expect(roofs.bottom, isTrue);
        expect(roofs.at, g.rectOf(3, 0).bottomLeft);
        expect(roofs.box.bottom, g.rectOf(3, 0).bottom);
        expect(roofs.box.top, greaterThan(g.rectOf(3, 0).top));
      } else {
        // "Roofs" holds on the one square under the top wall.
        expect(roofs.bottom, isFalse);
        expect(roofs.at, g.rectOf(2, 1).topLeft);
      }
      final attic = tabOf(c, g, 'Attic');
      expect(tabKind(attic), 'flat', reason: attic.name);
      // The Balcony's top row: the first square clear of the steps.
      final balcony = tabOf(c, g, 'Balcony');
      expect(balcony.at, g.rectOf(0, 1).topLeft);
      // A tap on the Roofs' tab finds it where it is drawn.
      expect(areaTabAt(c, g, tinyFace, roofs.box.center), roofs.area);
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
      '32, ro 8839 / 702 / 48)', (tester) async {
    await loadGameFonts(tester);
    for (final language in <Language>[Language.enGb, Language.ro]) {
      final counts = sweepTabs(language);
      // ignore: avoid_print
      print('${language.name}: $counts');
      final all = counts['flat']! + counts['vertical']! + counts['cut']!;
      expect(counts['flat']! / all, greaterThan(0.97), reason: '$counts');
      expect(counts['cut'], lessThanOrEqualTo(32), reason: '$counts');
    }
  });
}
