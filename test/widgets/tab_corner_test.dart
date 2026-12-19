// Rule 6 of where an area's name goes (APP-UX-008; owner, 2026-12-13: "an
// area tab that would cover a head moves to a free corner of its area"):
// the four boards the audit of the walls build r4 found with a tab over a
// head (docs/Borders.md 12), and every solved pack case counted.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/audited_cases.dart';
import '../support/fonts.dart';
import 'tab_fixtures.dart';

/// The heads of [c] solved on grid [gi] of [g], as `CaseGrid` reckons
/// them for a faint tab (the square a little inside).
List<Rect> headsOf(CaseDef c, GridGeometry g, int gi) => <Rect>[
  for (final at in c.solution!)
    if (at >= 0 && c.cells[at].grid == gi)
      g
          .rectOf(c.cells[at].row, c.cells[at].col)
          .deflate(g.cell * (1 - headShare) / 2),
];

/// The tabs of [c] over a head on its solved board, by name.
List<String> overHeads(CaseDef c) => <String>[
  for (var gi = 0; gi < c.grids.length; gi++)
    for (final t in areaTabs(
      c,
      phoneGeometry(c, gi),
      tinyFace,
      pos: c.solution!,
    ))
      if (headsOf(
        c,
        phoneGeometry(c, gi),
        gi,
      ).any((Rect h) => h.overlaps(t.nameBox)))
        t.name,
];

void main() {
  tearDown(() => setLanguage(Language.enGb));

  test('APP-UX-008 rule 6: a tab that would cover a head goes to the first '
      'free corner: the top right, then down a column at a corner', () {
    // A 2x3 area, rows 0 and 1, columns 0 to 2; the name holds on two
    // squares across, or two down.
    bool mine(int r, int k) => r >= 0 && r < 2 && k >= 0 && k < 3;
    TabPlace? place(Set<(int, int)> heads, {bool across = true}) => tabPlace(
      rows: 3,
      cols: 3,
      mine: mine,
      bare: (_, _) => true,
      fits: (int n) => across ? n >= 2 : n >= 3,
      taken: (int r, int k) => heads.contains((r, k)),
    );
    expect(place(<(int, int)>{}), const TabPlace(0, 0, 2));
    // Someone at the top left: the bottom wall at its left (rule 5).
    expect(place(<(int, int)>{(0, 0)}), const TabPlace(1, 0, 2, low: true));
    // Someone at the top left and the bottom left: the top right.
    expect(
      place(<(int, int)>{(0, 0), (1, 0)}),
      const TabPlace(0, 1, 2, right: true),
    );
    // And the bottom right taken too, the top right free still.
    expect(
      place(<(int, int)>{(0, 0), (1, 1), (1, 2)}),
      const TabPlace(0, 1, 2, right: true),
    );
    // Every flat corner and every corner column taken: it stays.
    expect(
      place(<(int, int)>{(0, 0), (0, 2), (1, 1)}),
      const TabPlace(0, 0, 2),
    );
    // The flat corners taken, the right-hand column free: down it.
    expect(
      place(<(int, int)>{(0, 0), (0, 1), (1, 1)}),
      const TabPlace(0, 2, 2, vertical: true, right: true),
    );
  });

  test('APP-UX-008 rule 6: a vertical tab over a head moves to the column at '
      'the right-hand corner; with no corner free it stays', () {
    // A 3x2 area: the name holds on three squares down only.
    bool mine(int r, int k) => r >= 0 && r < 3 && k >= 0 && k < 2;
    TabPlace? place(Set<(int, int)> heads) => tabPlace(
      rows: 3,
      cols: 2,
      mine: mine,
      bare: (_, _) => true,
      fits: (int n) => n >= 3,
      taken: (int r, int k) => heads.contains((r, k)),
    );
    expect(place(<(int, int)>{}), const TabPlace(0, 0, 3, vertical: true));
    expect(
      place(<(int, int)>{(0, 0)}),
      const TabPlace(0, 1, 3, vertical: true, right: true),
    );
    expect(
      place(<(int, int)>{(0, 0), (1, 1)}),
      const TabPlace(0, 0, 3, vertical: true),
    );
  });

  testWidgets('APP-UX-008 rule 6 on the four boards of the audit: Reading '
      'Nook, Playground, Platform 1 and Platform 2 off the heads (owner, '
      '2026-12-13)', (tester) async {
    await loadGameFonts(tester);
    setLanguage(Language.enGb);
    // The tab the audit found over a head on each board.
    final ids = <String, String>{
      'cat-tutorial-011': 'Reading Nook',
      'cat-tutorial-003': 'Playground',
      'tutorial-007': 'Platform 1',
      'christmas-tutorial-010': 'Platform 2',
    };
    // The boards as the audit saw them, kept since the packs were made
    // again on 2026-12-18.
    for (final MapEntry(key: id, value: tab) in ids.entries) {
      expect(overHeads(auditedCase(id)), isNot(contains(tab)), reason: id);
    }
  });

  testWidgets('APP-UX-008 rule 6 over every solved pack case: a tab over a '
      'head only where no corner is free, 278 of 3600 (2104 before)', (
    tester,
  ) async {
    await loadGameFonts(tester);
    setLanguage(Language.enGb);
    var cases = 0;
    final over = <String>[];
    for (final mode in Mode.values) {
      for (final text in packsFor(mode).values.expand((t) => t)) {
        final c = parseCase(text);
        cases++;
        for (final name in overHeads(c)) {
          over.add('${c.id} $name');
        }
      }
    }
    // ignore: avoid_print
    print('$cases cases, ${over.length} tabs over a head');
    // 2026-12-13: 265 tabs, each with no corner free (a station's
    // one-square rooms with someone in them, a column whose every square
    // is taken) or none away from another area's name; 2104 before rule 6.
    // 2026-12-14: 268, the frozen lake's "Pine Point" (owner) a longer tab
    // than the "Island" it was.
    // 2026-12-14 night: 278, the packs made again (R26-3, R26-4, R26-6).
    // 2026-12-16: 266, a tab standing on a wall now on top of it (F6), a
    // name up a column taking a square more rather than reach past it.
    // 2026-12-18: 267, 55 Forest cases made again (the campfire a light,
    // GEN-088).
    expect(over.length, lessThanOrEqualTo(267), reason: '$over');
  });

  testWidgets('APP-UX-008 over every solved pack case, in English and '
      "Romanian: every tab lies on its own area's squares, and one standing "
      'on a bottom wall stands on top of it, never on the wall (owner, '
      '2026-12-16, audit F6: "Cave" over the board\'s bottom stone wall)', (
    tester,
  ) async {
    await loadGameFonts(tester);
    final wrong = <String>[];
    var tabs = 0;
    for (final language in <Language>[Language.enGb, Language.ro]) {
      setLanguage(language);
      for (final mode in Mode.values) {
        for (final text in packsFor(mode).values.expand((t) => t)) {
          final c = parseCase(text);
          for (var gi = 0; gi < c.grids.length; gi++) {
            final g = phoneGeometry(c, gi);
            final grid = c.grids[gi];
            for (final t in areaTabs(c, g, tinyFace, pos: c.solution!)) {
              tabs++;
              final box = t.box.deflate(0.5);
              for (var r = 0; r < grid.rows; r++) {
                for (var k = 0; k < grid.cols; k++) {
                  final square = g.rectOf(r, k);
                  if (!square.overlaps(box)) continue;
                  final at = grid.cellAt[r][k];
                  if (at < 0 || c.cells[at].area != t.area) {
                    wrong.add('${c.id} ${t.name} off its area at ($r, $k)');
                    continue;
                  }
                  // On the wall at the bottom of a square it stands on.
                  final standsHere =
                      (t.bottom || t.upward) &&
                      (box.bottom - square.bottom).abs() < g.cell / 2;
                  if (standsHere &&
                      box.bottom > square.bottom - footAt(c, g, r, k, gi: gi)) {
                    wrong.add('${c.id} ${t.name} on the wall at ($r, $k)');
                  }
                }
              }
            }
          }
        }
      }
    }
    expect(tabs, greaterThan(40000));
    expect(wrong, isEmpty, reason: wrong.take(20).join('\n'));
  });

  testWidgets("APP-UX-008 the audit's case: a name off the heads at its "
      "area's top stands at its bottom left on the board's bottom edge, no "
      'wall there since 2026-12-18 (owner, 2026-12-16, F6, the Cave of '
      'Detective Very easy 3 solved; 2026-12-18, "B, no bottom wall")', (
    tester,
  ) async {
    await loadGameFonts(tester);
    setLanguage(Language.enGb);
    // The first Very easy case of the Detective pack with such a tab: the
    // audit's own case (the third) until the packs were made again on
    // 2026-12-19 (GEN-109, the waterfalls) and it changed.
    late final CaseDef c;
    late final GridGeometry g;
    late final AreaTab cave;
    var found = false;
    for (final text in packsFor(Mode.detective)['tutorial']!) {
      final x = parseCase(text);
      if (x.grids.length != 1) continue;
      final gx = phoneGeometry(x, 0);
      final last = x.grids[0].rows - 1;
      final corner = x.grids[0].cellAt[last][0];
      if (corner < 0) continue;
      for (final t in areaTabs(x, gx, tinyFace, pos: x.solution!)) {
        if (t.bottom &&
            !t.turned &&
            x.cells[corner].area == t.area &&
            t.at == standingAt(x, gx, t, last, 0)) {
          (c, g, cave, found) = (x, gx, t, true);
          break;
        }
      }
      if (found) break;
    }
    expect(found, isTrue);
    expect(cave.bottom, isTrue);
    final last = c.grids[0].rows - 1;
    final foot = footAt(c, g, last, 0);
    expect(foot, 0, reason: "no wall on the board's bottom edge");
    expect(cave.at, standingAt(c, g, cave, last, 0));
    expect(cave.box.bottom, lessThanOrEqualTo(g.rectOf(last, 0).bottom - foot));
    // A tap on the tab's name finds it; the middle of its square stays
    // the square's, though the tab now reaches nearer it.
    final pos = c.solution!;
    final square = g.rectOf(last, 0);
    expect(
      areaTabAt(
        c,
        g,
        tinyFace,
        cave.nameBox.bottomLeft.translate(8, -2),
        pos: pos,
      ),
      cave.area,
    );
    expect(areaTabAt(c, g, tinyFace, square.center, pos: pos), -1);
  });
}
