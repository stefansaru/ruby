import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/model.dart';
import 'area_tabs.dart';
import 'case_grid.dart' show GridGeometry, GridMarks;
import 'piece.dart' show standingGreen;

/// Writes [text] centred on [centre], [size] high, in [color]: the grid's
/// own letters (the painter of `CaseGrid` hands its writer in).
typedef MarkWriter = void Function(
  Canvas canvas,
  String text,
  Offset centre,
  double size,
  Color color,
);

/// The marks of a hint on grid [gridIndex] of [c]: a small disc with the
/// person's letter on every square still possible, black while there are
/// several and green when one is left; a faint struck disc where the step
/// took one away; and the squares of somebody else the step rests on, as
/// small pale discs in a corner (in their own colour when they are of a
/// group that fills some lines, [GridMarks.tinted]; owner, 2026-12-11,
/// batch 9). Smaller than a placed piece and without a badge, so that
/// nobody takes a mark for a piece. [t] is the pulse of the one mark left,
/// from 0 to 1.
///
/// Taken out of `case_grid.dart` on 2026-12-12 (the file neared 2000
/// lines); it draws what it is given.
void paintHintMarks(
  Canvas canvas,
  GridMarks marks, {
  required CaseDef c,
  required int gridIndex,
  required GridGeometry g,
  required double t,
  required MarkWriter write,
  List<Rect> tabs = const <Rect>[],
}) {
  final cell = g.cell;
  Offset centreOf(int index) {
    final x = c.cells[index];
    return g.rectOf(x.row, x.col).center;
  }

  // Not on the square of the wrong piece a hint is about: the piece
  // itself stands there.
  bool here(int index) =>
      c.cells[index].grid == gridIndex && index != marks.spot;

  for (final index in marks.removed) {
    if (!here(index)) continue;
    final at = centreOf(index);
    final r = cell * 0.17;
    canvas.drawCircle(at, r, Paint()..color = const Color(0x8CFFFFFF));
    write(canvas, marks.letter, at, r * 1.25, const Color(0x99000000));
    canvas
      ..drawCircle(
        at,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = cell * 0.02
          ..color = const Color(0x99000000),
      )
      ..drawLine(
        at + Offset(-r * 1.25, r * 1.25),
        at + Offset(r * 1.25, -r * 1.25),
        Paint()
          ..strokeWidth = cell * 0.045
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xE6C5221F),
      );
  }
  // Somebody else's marks, left and taken away, in the lower right
  // corner (the tabs with the area names hang from the top and the
  // left): side by side, four to a row, so that a statement that rules
  // out several people shows each letter (owner, 2026-12-01).
  final small = <int, List<(String, bool)>>{};
  void put(Map<String, Set<int>> byLetter, bool struck) {
    byLetter.forEach((String letter, Set<int> squares) {
      for (final index in squares) {
        if (here(index)) {
          (small[index] ??= <(String, bool)>[]).add((letter, struck));
        }
      }
    });
  }

  put(marks.others, false);
  put(marks.gone, true);
  small.forEach((int index, List<(String, bool)> some) {
    final x = c.cells[index];
    final square = g.rectOf(x.row, x.col);
    // One alone as before; several a little smaller, to fit four.
    final r = cell * (some.length == 1 ? 0.13 : 0.11);
    final spots = smallMarkSpots(square, some.length, r, tabs);
    for (var k = 0; k < some.length; k++) {
      final (letter, struck) = some[k];
      final at = spots[k];
      // A group's people in their own colour, so that the people and
      // the lines they fill read as one block (batch 9).
      final tint = struck ? null : marks.tinted[letter];
      final ink = struck ? const Color(0x99000000) : const Color(0xDD000000);
      canvas
        ..drawCircle(
          at,
          r,
          Paint()
            ..color =
                tint ??
                (struck ? const Color(0x8CFFFFFF) : const Color(0xF2FFFFFF)),
        )
        ..drawCircle(
          at,
          r,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = cell * 0.025
            ..color = ink,
        );
      write(canvas, letter, at, r * 1.3, tint == null ? ink : Colors.white);
      if (struck) {
        canvas.drawLine(
          at + Offset(-r * 1.2, r * 1.2),
          at + Offset(r * 1.2, -r * 1.2),
          Paint()
            ..strokeWidth = cell * 0.035
            ..strokeCap = StrokeCap.round
            ..color = const Color(0xE6C5221F),
        );
      }
    }
  });
  final one = marks.left.length == 1;
  // The one mark left swells and settles a few times, then stands.
  final wave = one ? 0.5 - 0.5 * math.cos(t * 6 * math.pi) : 0.0;
  for (final index in marks.left) {
    if (!here(index)) continue;
    final at = centreOf(index);
    final r = cell * (one ? 0.25 + 0.035 * wave : 0.2);
    canvas
      ..drawCircle(at, r + cell * 0.03, Paint()..color = Colors.white)
      ..drawCircle(
        at,
        r,
        Paint()..color = one ? standingGreen : const Color(0xFF111111),
      );
    write(canvas, marks.letter, at, r * 1.3, Colors.white);
  }
}

/// Where the [n] small discs of radius [r] of somebody else's marks lie in
/// [square]: side by side, four to a row, from its lower right corner.
/// Where a disc would touch a tab of [tabs] (an area's name; owner,
/// 2026-12-13 evening, more83/b_hint_chips.png: "the hint letter labels
/// never cover an area name"), the block moves: up the square from the
/// right, then from the left, four to a row, then two, then one; the
/// first place that touches no tab.
List<Offset> smallMarkSpots(Rect square, int n, double r, List<Rect> tabs) {
  final cell = square.width;
  final dx = cell * 0.225;
  final dy = cell * 0.24;
  // The block of [per] to a row whose lower right disc is at [corner],
  // the rows going up.
  List<Offset> block(Offset corner, int per) => <Offset>[
    for (var k = 0; k < n; k++)
      corner - Offset(dx * (k % per), dy * (k ~/ per)),
  ];
  bool clear(List<Offset> spots) => spots.every(
    (Offset at) =>
        square.deflate(r * 0.5).contains(at) &&
        tabs.every(
          (Rect t) => !t.overlaps(Rect.fromCircle(center: at, radius: r + 1)),
        ),
  );
  final first = block(square.bottomRight - Offset(cell * 0.2, cell * 0.2), 4);
  if (tabs.isEmpty || clear(first)) return first;
  for (final per in <int>[4, 2, 1]) {
    if (per < 4 && n <= per) continue;
    final cols = math.min(n, per);
    final rows = (n + per - 1) ~/ per;
    final wide = dx * (cols - 1);
    final tall = dy * (rows - 1);
    // The lower right disc's centre: from the bottom up, right then left.
    for (var y = square.bottom - r - 2; y - tall >= square.top + r; y -= 2) {
      for (final x in <double>[
        square.right - cell * 0.2,
        square.left + r + 2 + wide,
      ]) {
        final spots = block(Offset(x, y), per);
        if (clear(spots)) return spots;
      }
    }
  }
  return first;
}

/// The count of a hint's counting step on the tab of its area ("2 of 2";
/// owner, 2026-12-11, batch 9, as proposed in docs/features/Hints.md): a
/// small badge just past the tab's slanted end, along the same wall, in the
/// tab's own face. Drawn in the tab's frame (the caller has moved and
/// turned the canvas to it). Green when the count is met, red when more are
/// there than it names, dark while fewer are.
void paintTabCount(
  Canvas canvas,
  AreaTab tab,
  String text,
  int have,
  int need,
) {
  final painter = tabName(text, tab.face, tab.font, 100);
  final w = painter.width + tab.pad * 2;
  const top = 0.0;
  final box = RRect.fromRectAndRadius(
    Rect.fromLTWH(tab.width + tab.slant + 2, top, w, tab.height),
    Radius.circular(tab.height / 3),
  );
  canvas
    ..drawRRect(
      box,
      Paint()
        ..color = have == need
            ? standingGreen
            : (have > need ? const Color(0xFFC5221F) : const Color(0xE6202020)),
    )
    ..drawRRect(
      box,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white,
    );
  painter
    ..paint(
      canvas,
      Offset(box.left + tab.pad, top + (tab.height - painter.height) / 2),
    )
    ..dispose();
}
