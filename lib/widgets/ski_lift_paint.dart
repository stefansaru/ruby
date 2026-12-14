/// The ski lift of concept C as the board draws it (GEN-103; owner,
/// 2026-12-13, on the options of `output/scratch/more76/ski_resort.png`:
/// "pylons as one-square objects in a line from a Car Park ... to the
/// Summit, the cable drawn by code between them; the chairs hang still at
/// their places, slightly bobbing up and down like the trains"; a new area
/// "Piste" with "groomed stripes, orange edge poles").
///
/// The generator lays the pylons and the chairs (`layoutResort`); the view
/// reads them back from the case and adds what is only decor, never a clue:
/// the two cables between consecutive pylons, each chair hung from one of
/// them (the Piste's orange edge poles until 2026-12-14). docs/features/BoardLife.md 16.
library;

import 'package:flutter/painting.dart';

import '../engine/model.dart';

/// The kind a pylon has, and the kinds that hang from the lift's cable and
/// bob there (`floatBob`, with whoever sits on them).
const String pylonKind = 'pylon';
const Set<String> hangKinds = <String>{'ski chair'};

/// The floor of the Piste (its drawing's stripes run top to bottom).
const String pisteFloor = 'piste';

/// Where the cable leaves a pylon's drawing, in its art pixels (the grid
/// of 64): [cableDrop] below the drawing's top (the pulley wheels' groove,
/// `assets/art/objects/pylon.png`) and [cableSpread] either side of its
/// middle (the two wheels). A chair on a lift down a column hangs from one
/// cable, moved [cableSpread] to that side.
const int cableDrop = 17;
const int cableSpread = 15;

/// How far apart the two cables of a lift along a row are, in art pixels
/// of 64: the far one higher, as the board's 3/4 view shows it.
const int cableGap = 3;

/// The cable's colour: the dark steel of the pylons' outline.
const Color cableInk = Color(0xFF2B2A33);

/// The lift of one grid of a case: its squares from the Summit's end (a
/// pylon first), and whether it runs down a column.
class LiftLine {
  const LiftLine(this.squares, {required this.down});

  /// The squares of the line (cell indices), from the end in the Summit
  /// when there is one, else from the top or the left.
  final List<int> squares;
  final bool down;

  /// The lift on grid [gridIndex] of [c], read from its pylons and chairs:
  /// null when the grid has fewer than two pylons, or they do not stand in
  /// one column or row.
  static LiftLine? of(CaseDef c, int gridIndex) {
    final mine = <Cell>[
      for (final x in c.cells)
        if (x.grid == gridIndex &&
            x.kind >= 0 &&
            (c.kinds[x.kind].name == pylonKind ||
                hangKinds.contains(c.kinds[x.kind].name)))
          x,
    ];
    if (mine.where((Cell x) => c.kinds[x.kind].name == pylonKind).length < 2) {
      return null;
    }
    final down = mine.every((Cell x) => x.col == mine.first.col);
    final across = mine.every((Cell x) => x.row == mine.first.row);
    if (!down && !across) return null;
    int along(Cell x) => down ? x.row : x.col;
    mine.sort((Cell a, Cell b) => along(a).compareTo(along(b)));
    final summitEnd =
        c.areas[mine.last.area].name == 'Summit' &&
        c.areas[mine.first.area].name != 'Summit';
    final ordered = summitEnd ? mine.reversed.toList() : mine;
    return LiftLine(<int>[for (final x in ordered) x.index], down: down);
  }

  /// The pylons of the line, in its order.
  List<int> pylons(CaseDef c) => <int>[
    for (final i in squares)
      if (c.kinds[c.cells[i].kind].name == pylonKind) i,
  ];

  /// The spans the cable is drawn over: each pair of consecutive pylons.
  List<(int, int)> spans(CaseDef c) {
    final p = pylons(c);
    return <(int, int)>[for (var i = 1; i < p.length; i++) (p[i - 1], p[i])];
  }

  /// The side a chair at [square] hangs on, -1 (left) or 1 (right), the
  /// chairs taking turns along the line (up one cable, down the other);
  /// 0 for a square that holds no chair. On a lift along a row both cables
  /// pass over the chair's square and it hangs in its middle: 0.
  int sideOf(CaseDef c, int square) {
    if (!down) return 0;
    var n = 0;
    for (final i in squares) {
      final kind = c.kinds[c.cells[i].kind].name;
      if (!hangKinds.contains(kind)) continue;
      if (i == square) return n.isEven ? 1 : -1;
      n++;
    }
    return 0;
  }
}

/// Paints the two cables of [line] between each pair of its consecutive
/// pylons, from the boxes the pylons' drawings are laid in ([boxOf], null
/// where a pylon has no drawing: no cable to it). Over the floors and the
/// objects, under every head.
void paintLiftCables(
  Canvas canvas,
  CaseDef c,
  LiftLine? line,
  Rect? Function(int square) boxOf,
) {
  if (line == null) return;
  for (final (a, b) in line.spans(c)) {
    final from = boxOf(a);
    final to = boxOf(b);
    if (from == null || to == null) continue;
    final p = from.width / 64;
    final ink = Paint()
      ..color = cableInk
      ..strokeWidth = p
      ..style = PaintingStyle.stroke;
    final y0 = from.top + cableDrop * p;
    final y1 = to.top + cableDrop * p;
    if (line.down) {
      for (final s in const <int>[-1, 1]) {
        final x = from.center.dx + s * cableSpread * p;
        canvas.drawLine(Offset(x, y0), Offset(x, y1), ink);
      }
    } else {
      for (final dy in <double>[-cableGap * p, 0]) {
        canvas.drawLine(
          Offset(from.center.dx, y0 + dy),
          Offset(to.center.dx, y1 + dy),
          ink,
        );
      }
    }
  }
}

/// The Piste had orange edge poles along its sides until 2026-12-14
/// (GEN-103); the owner then took them away (input/19.jpeg: "the Piste
/// needs no orange poles around it now that the Summit has its rope
/// line"). The Summit's rope on posts (`marker_poles`, border_plan.dart)
/// is the one marked edge of the slope.
