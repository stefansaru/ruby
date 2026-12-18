// A tall drawing in row 1 rises whole over the board's top edge and over
// the column numbers, and the case screen leaves room above the grid for
// what rises past the numbers' margin (owner, 2026-12-13 morning: "The tall
// objects on the top row shouldn't be cut at the top of the border"; "draw
// them as they are overlapping the top part on top of the column numbers").

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/border_paint.dart' show borderArt, outerWallArt;
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/grid_headroom.dart';

import '../support/audited_cases.dart';

/// The first object of [c] whose squares include row 1 and whose kind is
/// [kind].
List<int> _groupOf(CaseDef c, String kind) => objectsOf(c).firstWhere(
  (List<int> group) =>
      c.kinds[c.cells[group.first].kind].name == kind &&
      group.any((int i) => c.cells[i].row == 0),
);

void main() {
  // The examples since the owner's tall drawings were redrawn low (r9,
  // 2026-12-13 evening: the sofa and the wardrobes rise at most a quarter
  // square now): the tractor of Very easy 77 and the bed of Easy 70, kept.
  testWidgets('a tall drawing in row 1 rises whole over the top edge, its '
      'rise not cut (the tractor of Very easy 77, the bed of Easy 70)', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    for (final (c, kind) in <(CaseDef, String)>[
      // Kept as they were before the packs were made again on 2026-12-18.
      (auditedCase('tutorial-077'), 'tractor'),
      (auditedCase('easy-070'), 'bed'),
    ]) {
      final g = GridGeometry(c.grids.first, const Size(400, 400));
      final objects = BoardObjects(c, g, art, wallShare: boardWallShare);
      final l = objects.layout(_groupOf(c, kind))!;
      final edge = g.rectOf(0, 0).top - g.cell * boardWallShare / 2;
      expect(l.box.top, lessThan(edge), reason: '${c.id} $kind rises');
      // The clip lets the whole drawing show, its top pixel row too.
      final top = Offset(l.box.center.dx, l.box.top + 0.5);
      expect(l.clip!.contains(top), isTrue, reason: '${c.id} $kind cut');
    }
    // The bed rises past the numbers' margin: room is needed.
    final easy70 = auditedCase('easy-070');
    expect(headroomOf(easy70, art), greaterThan(0));
    expect(headroomOf(easy70, null), 0);
    // Lesson 1's sofa, low since r9, needs no more than the bed.
    final sofa = headroomOf(lessonCase(lessons.first, Mode.detective), art);
    expect(sofa, lessThanOrEqualTo(headroomOf(easy70, art)));
  });

  testWidgets('APP-UX-078 the screen leaves room above the grid for the '
      "board's top wall, which stands wholly above the grid", (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    // Lesson 1: a room along the grid's top edge.
    final c = lessonCase(lessons.first, Mode.detective);
    final rise = outerWallArt / borderArt - GridGeometry.edgeOf(c.grids.first);
    expect(rise, greaterThan(0));
    expect(headroomOf(c, art), greaterThanOrEqualTo(rise - 1e-9));
  });

  testWidgets('the screen leaves room above the grid for the rise, so that '
      'the drawing stays inside the box the board is given', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final c = parseCase(casePacks['easy']![69]);
    final share = headroomOf(c, art);
    const box = Size(400, 420);
    await tester.pumpWidget(
      MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox.fromSize(
            key: const ValueKey<String>('box'),
            size: box,
            child: GridHeadroom(
              grid: c.grids.first,
              share: share,
              child: Align(
                alignment: Alignment.topCenter,
                child: CaseGrid(
                  key: const ValueKey<String>('grid'),
                  session: CaseSession(c),
                  gridIndex: 0,
                  mode: Mode.detective,
                  onTapCell: (_) {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final outer = tester.getRect(find.byKey(const ValueKey<String>('box')));
    final grid = tester.getRect(find.byKey(const ValueKey<String>('grid')));
    final g = GridGeometry(c.grids.first, grid.size);
    expect(grid.top - outer.top, greaterThan(0));
    // The tallest drawing's top, where the board lays it, is in the box.
    final objects = BoardObjects(c, g, art, wallShare: boardWallShare);
    var highest = double.infinity;
    for (final group in objectsOf(c)) {
      final l = objects.layout(group);
      if (l != null && l.box.top < highest) highest = l.box.top;
    }
    expect(grid.top + highest, greaterThanOrEqualTo(outer.top - 1));
    expect(grid.bottom, lessThanOrEqualTo(outer.bottom + 0.5));
  });

  testWidgets('an object round a corner is drawn whole, over the floor of '
      'the inner square of its L (owner, 2026-12-13 morning: "The corner '
      'object should be drawn on top of the square from row 2 col 5")', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final kinds = <String>{};
    for (final text in <String>[...casePacks['easy']!, ...catPackCases]) {
      final c = parseCase(text);
      if (c.grids.length != 1) continue;
      final g = GridGeometry(c.grids.first, const Size(400, 400));
      final objects = BoardObjects(c, g, art, wallShare: boardWallShare);
      for (final group in objectsOf(c)) {
        if (group.length != 3) continue;
        final rows = {for (final i in group) c.cells[i].row};
        final cols = {for (final i in group) c.cells[i].col};
        if (rows.length != 2 || cols.length != 2) continue;
        final kind = c.kinds[c.cells[group.first].kind].name;
        if (!kinds.add(kind)) continue;
        final l = objects.layout(group);
        if (l == null) continue;
        // The square of the 2 by 2 that is not the object's.
        final (r, k) = <(int, int)>[
          for (final r in rows)
            for (final k in cols)
              if (!group.any(
                (int i) => c.cells[i].row == r && c.cells[i].col == k,
              ))
                (r, k),
        ].single;
        expect(
          l.clip!.contains(g.rectOf(r, k).center),
          isTrue,
          reason: '${c.id} $kind',
        );
      }
    }
    expect(kinds, isNotEmpty);
  });
}
