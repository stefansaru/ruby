// The small letter discs of a hint (somebody else's marks) never cover an
// area's name (owner, 2026-12-13 evening, output/scratch/more83/
// b_hint_chips.png: on Detective Hard 7 the F, D and B discs lay under the
// tab "Engine").
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/hint_marks_paint.dart';

import '../support/fonts.dart';

bool _touches(List<Offset> spots, double r, List<Rect> tabs) => spots.any(
  (Offset at) => tabs.any(
    (Rect t) => t.overlaps(Rect.fromCircle(center: at, radius: r + 1)),
  ),
);

void main() {
  test('APP-GAM-006 the discs keep the lower right corner when no tab is '
      'there, and leave it for a tab on the bottom wall', () {
    const square = Rect.fromLTWH(0, 0, 100, 100);
    final plain = smallMarkSpots(square, 3, 11, const <Rect>[]);
    expect(plain.first, const Offset(80, 80));
    // A tab along the bottom wall, as "Engine" on Hard 7.
    const tab = Rect.fromLTWH(0, 78, 90, 22);
    final moved = smallMarkSpots(square, 3, 11, const <Rect>[tab]);
    expect(_touches(moved, 11, const <Rect>[tab]), isFalse);
    expect(moved.first.dy, lessThan(70));
    // A tab on the top wall and one turned down the right: from the left.
    const top = Rect.fromLTWH(0, 0, 100, 22);
    const right = Rect.fromLTWH(78, 0, 22, 100);
    final side = smallMarkSpots(square, 2, 11, const <Rect>[tab, top, right]);
    expect(_touches(side, 11, const <Rect>[tab, top, right]), isFalse);
  });

  testWidgets('APP-GAM-006 on every square of every case of the packs, one '
      'to four discs touch no tab of the area names', (tester) async {
    await loadGameFonts(tester);
    var squares = 0;
    final stuck = <String>[];
    for (final mode in Mode.values) {
      for (final texts in packsFor(mode).values) {
        for (final text in texts) {
          final c = parseCase(text);
          for (var gi = 0; gi < c.grids.length; gi++) {
            final width = c.grids.length > 1 ? 196.0 : 392.0;
            final g = GridGeometry(c.grids[gi], Size(width, width));
            final tabs = <Rect>[
              for (final t in areaTabs(c, g, tinyFace, pos: c.solution!)) t.box,
            ];
            for (final x in c.cells.where((Cell x) => x.grid == gi)) {
              final square = g.rectOf(x.row, x.col);
              squares++;
              for (var n = 1; n <= 4; n++) {
                final r = g.cell * (n == 1 ? 0.13 : 0.11);
                final spots = smallMarkSpots(square, n, r, tabs);
                if (_touches(spots, r, tabs)) {
                  stuck.add('${c.id} ${x.row + 1}:${x.col + 1} n=$n');
                }
              }
            }
          }
        }
      }
    }
    expect(squares, greaterThan(100000));
    expect(
      stuck,
      isEmpty,
      reason: '${stuck.length} ${stuck.take(20).join("\n")}',
    );
  });
}
