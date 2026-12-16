// Where an area's name is written on the grid (APP-UX-008): since
// 2026-12-09 (owner, N5 and N6, on input/8a and input/8b) under the area's
// top wall at its top left, over objects if need be; on its bottom wall
// only when the area is one square wide with an object on its top square;
// never mid-area; down the area's column when it does not fit across, cut
// only when it fits neither way; off a head when someone stands under it
// (R45).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/settings.dart' show trainNoseKind;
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
      // "Kitchen" whole on its one square under the top wall; "Bucătărie"
      // does not hold there whole, so it stands whole on the Kitchen's
      // bottom wall, (2, 1) and (2, 2) over the Garage (owner, 2026-12-10,
      // TODO 312; set narrower on the top square from 2026-12-09 until
      // then, and on its second row before that).
      final kitchen = tabOf(c, g, 'Kitchen');
      expect(tabKind(kitchen), 'flat', reason: kitchen.name);
      expect(kitchen.narrow, 100, reason: kitchen.name);
      if (language == Language.ro) {
        expect(kitchen.bottom, isTrue);
        expect(kitchen.at, standingAt(c, g, kitchen, 2, 1));
        expect(
          kitchen.box.right,
          lessThanOrEqualTo(g.rectOf(2, 2).right + 0.01),
        );
      } else {
        expect(kitchen.bottom, isFalse);
        expect(kitchen.at, g.rectOf(0, 2).topLeft);
        expect(
          kitchen.box.right,
          lessThanOrEqualTo(g.rectOf(0, 2).right + 0.01),
        );
      }
      final hall = tabOf(c, g, 'Hall');
      expect(tabKind(hall), 'flat');
      expect(hall.bottom, isTrue);
      expect(hall.at, standingAt(c, g, hall, 2, 3));
      expect(hall.box.right, lessThanOrEqualTo(g.rectOf(2, 3).right + 0.01));
    });

    testWidgets('APP-UX-008 problem 125 in ${language.name}: the Balcony over '
        'its steps at its top left; the Attic at its top left; the Roofs, '
        'whose top row is one square, at full width on their bottom wall at '
        'its left (owner, 2026-12-10, TODO 312; until then squeezed onto the '
        'top square in English and down the column in Romanian)', (
      tester,
    ) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem125);
      final g = phoneGeometry(c, 0);
      final balcony = tabOf(c, g, 'Balcony');
      expect(balcony.at, g.rectOf(0, 0).topLeft);
      final roofs = tabOf(c, g, 'Roofs');
      final attic = tabOf(c, g, 'Attic');
      for (final t in <AreaTab>[roofs, attic]) {
        expect(tabKind(t), 'flat', reason: t.name);
        expect(t.narrow, 100, reason: t.name);
      }
      if (language == Language.ro) {
        // "Acoperișuri" and "Mansardă" hold whole on the two squares of
        // their areas' bottom rows, not on the one top square.
        expect(roofs.bottom, isTrue);
        expect(roofs.at, standingAt(c, g, roofs, 3, 0));
        expect(roofs.box.right, lessThanOrEqualTo(g.rectOf(3, 1).right + 0.01));
        expect(attic.bottom, isTrue);
        expect(attic.at, standingAt(c, g, attic, 3, 2));
      } else {
        // "Roofs" and "Attic" hold whole on their one top square.
        expect(roofs.bottom, isFalse);
        expect(roofs.at, g.rectOf(2, 1).topLeft);
        expect(attic.bottom, isFalse);
        expect(attic.at, g.rectOf(1, 3).topLeft);
      }
      // A tap on the Roofs' tab finds it where it is drawn.
      expect(areaTabAt(c, g, tinyFace, roofs.box.center), roofs.area);
    });

    testWidgets('APP-UX-008 input/5 in ${language.name}: the name of the '
        "Playground at the face's full width on its bottom wall, at its "
        'left, its one square of top wall being too short for it; never '
        'mid-area (2026-12-09; the bottom wall since 2026-12-10, TODO 312, '
        'when it was squeezed onto the top square)', (tester) async {
      await loadGameFonts(tester);
      setLanguage(language);
      final c = parseCase(problem5);
      final g = phoneGeometry(c, 0);
      final playground = tabOf(c, g, 'Playground');
      expect(tabKind(playground), isNot('cut'));
      expect(playground.narrow, 100);
      expect(playground.bottom, isTrue);
      expect(playground.at, standingAt(c, g, playground, 5, 2));
      expect(tabOf(c, g, 'Lawn').at, g.rectOf(0, 0).topLeft);
      expect(tabOf(c, g, 'Cafe').at, g.rectOf(2, 0).topLeft);
    });
  }

  testWidgets('APP-UX-008 a long name runs down its column, reading from the '
      'top; on a bottom wall it stands on top of the wall, and where the '
      "wall's height leaves the column too short it hangs from the column's "
      'top instead; cut only when it fits neither way (2026-12-09, N6; the '
      'wall, 2026-12-16, audit F6)', (tester) async {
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
    // Three squares hold the name, but not above the Hall's bottom wall on
    // the board's edge: it hangs from the top of the column, over the
    // shelf.
    final hall = hallOn(big);
    expect(tabKind(hall), 'vertical');
    expect(footAt(c, big, 2, 3), greaterThan(0));
    expect(hall.box.left, closeTo(big.rectOf(0, 3).left, 0.01));
    expect(hall.box.top, closeTo(big.rectOf(0, 3).top, 0.01));
    expect(hall.box.bottom, lessThanOrEqualTo(big.rectOf(2, 3).bottom));
    expect(hall.box.width, closeTo(hall.height, 0.01));
    // A shorter name stands up the column on top of the wall.
    final short = parseCase(
      problem124.replaceAll('area H Hall', 'area H Long Back Cloakroom'),
    );
    final sg = GridGeometry(short.grids.first, const Size(395, 395));
    final up = areaTabs(
      short,
      sg,
      tinyFace,
    ).firstWhere((AreaTab t) => t.name.startsWith('Long'));
    expect(tabKind(up), 'vertical');
    expect(
      up.box.bottom,
      closeTo(sg.rectOf(2, 3).bottom - footAt(short, sg, 2, 3), 0.01),
    );
    expect(up.box.top, greaterThanOrEqualTo(sg.rectOf(0, 3).top - 0.01));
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

  testWidgets('APP-UX-008 TODO 335: a name is never set narrower than 80% '
      'of the face; "Roof Terrace", one square wide under its sunbed, runs '
      'up its column instead of being squeezed, and is cut only when the '
      'column is too short too (owner, 2026-12-10: "the Roof Terrace label '
      'appears stretched"; 60% until then)', (tester) async {
    await loadGameFonts(tester);
    final c = parseCase(roofTerrace);
    final name = words.name(NameKind.area, 'Roof Terrace', place: c.setting);
    // The board of the owner's picture, 9 by 9 at 360 pixels: a square of
    // about 38. Found here as the first size, from the phone's down, at
    // which the name holds on the one square at 60% of the face but not at
    // 80%: where the old rule squeezed it onto the square.
    GridGeometry? squeezedOn;
    for (var side = boardWidth; side >= 120 && squeezedOn == null; side -= 5) {
      final g = GridGeometry(c.grids.first, Size(side, side));
      final roof = tabOf(c, g, 'Roof Terrace');
      final room = g.cell - 2 * roof.pad;
      final at60 = tabName(name, tinyFace, roof.font, 60);
      final at80 = tabName(name, tinyFace, roof.font, 80);
      if (at60.width <= room && at80.width > room) squeezedOn = g;
      at60.dispose();
      at80.dispose();
    }
    expect(squeezedOn, isNotNull, reason: 'no size squeezes the name');
    final g = squeezedOn!;
    final roof = tabOf(c, g, 'Roof Terrace');
    // Rule 2 offers the bottom wall of the one square; at 80% the name does
    // not hold there, so it goes on to rule 4: up the column from that
    // wall, whole, at the face's full width.
    expect(tabKind(roof), 'vertical');
    expect(roof.narrow, 100);
    expect(roof.most, isNull);
    expect(roof.box.left, closeTo(g.rectOf(0, 4).left, 0.01));
    expect(
      roof.box.bottom,
      closeTo(g.rectOf(2, 4).bottom - footAt(c, g, 2, 4), 0.01),
    );
    expect(roof.box.top, greaterThanOrEqualTo(g.rectOf(0, 4).top - 0.01));
    // The rest of the board as before: the other names whole and flat.
    for (final t in areaTabs(c, g, tinyFace)) {
      expect(t.narrow, greaterThanOrEqualTo(tabLeastWidth), reason: t.name);
      if (t.area != roof.area) expect(tabKind(t), 'flat', reason: t.name);
    }
    // A board too small for the column too: cut with an ellipsis, still
    // never narrower than 80%.
    final tiny = GridGeometry(c.grids.first, const Size(60, 60));
    final cut = tabOf(c, tiny, 'Roof Terrace');
    expect(tabKind(cut), 'cut');
    expect(cut.narrow, greaterThanOrEqualTo(tabLeastWidth));
    expect(cut.most, isNotNull);
    // Whatever the size, no name of the board under 80%.
    for (var side = 60.0; side <= boardWidth; side += 7) {
      final gg = GridGeometry(c.grids.first, Size(side, side));
      for (final t in areaTabs(c, gg, tinyFace)) {
        expect(
          t.narrow,
          greaterThanOrEqualTo(tabLeastWidth),
          reason: '${t.name} at $side',
        );
      }
    }
  });

  testWidgets('APP-UX-008 R45: a tab over a head moves to the bottom wall, '
      'and a tap finds it there', (tester) async {
    await loadGameFonts(tester);
    // In input/5 as it is, the Cafe's name hangs from the wall under the
    // Lawn's lowest row, (2, 0): the Lawn's name does not stand on that
    // wall (owner, 2026-12-10, TODO 297: no two tags side by side; until
    // then it moved there); it goes to the free corner at the bottom right,
    // on the wall under (1, 1) (rule 6, owner 2026-12-13; it stayed over
    // the head until then).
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
    expect(stayed.bottom, isTrue);
    expect(stayed.box.right, closeTo(cg.rectOf(1, 1).right, 0.01));
    expect(
      stayed.box.bottom,
      closeTo(cg.rectOf(1, 1).bottom - footAt(crowded, cg, 1, 1), 0.01),
    );
    expect(stayed.box.overlaps(cg.rectOf(0, 0).deflate(1)), isFalse);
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
    expect(moved.at, standingAt(c, g, moved, 2, 0));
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
      // Never narrower than 80% of the face (TODO 335, 2026-12-10).
      expect(counts['least'], greaterThanOrEqualTo(80), reason: '$counts');
    }
    // Never mid-area: every tab on a square under the area's top wall, or
    // standing on its bottom wall. An engine's nose counts as no square of
    // its area, as for the tab itself (`areaTabs`): the name keeps to the
    // cab, under the nose's drawing (two squares wide since 2026-12-12).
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
              c.cells[grid.cellAt[r][k]].area == area &&
              !(c.cells[grid.cellAt[r][k]].kind >= 0 &&
                  c.kinds[c.cells[grid.cellAt[r][k]].kind].name ==
                      trainNoseKind);
          for (final t in areaTabs(c, g, tinyFace)) {
            final box = t.box;
            final top = c.cells[g.cellAt(box.topLeft + const Offset(1, 1))];
            final low = c.cells[g.cellAt(box.bottomLeft + const Offset(1, -1))];
            // Hanging from the top wall of its first square, or standing on
            // the bottom wall of its last.
            final hangs =
                (box.top - g.rectOf(top.row, top.col).top).abs() < 0.5 &&
                !mine(top.row - 1, top.col, t.area);
            // On top of the wall there, if any (F6, 2026-12-16).
            final stands =
                (box.bottom -
                            g.rectOf(low.row, low.col).bottom +
                            footAt(c, g, low.row, low.col, gi: gi))
                        .abs() <
                    0.5 &&
                !mine(low.row + 1, low.col, t.area);
            expect(hangs || stands, isTrue, reason: '${c.id} ${t.name}');
          }
        }
      }
    }
  });
}
