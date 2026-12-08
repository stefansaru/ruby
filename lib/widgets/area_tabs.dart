/// The tabs of the area names on a grid: where each hangs and how its name
/// is set, for the grid's painter, which draws them (APP-UX-008), and for
/// its taps, which find them (APP-UX-026). Out of case_grid.dart so that
/// both read one layout.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/model.dart';
import '../engine/wording.dart' show NameKind, words;
import 'case_grid.dart' show GridGeometry, tabFontOf, tabNameEdge;
import 'tab_spot.dart';

/// How far round the tab of an area's name a tap still counts as a tap on
/// it, in logical pixels: the tab is about a quarter of a square tall, less
/// than a fingertip (APP-UX-026).
const double tabTouchSlack = 4;

/// The tab of one area's name on one grid, where the painter draws it and
/// where a tap finds it ([areaTabs]; APP-UX-008, APP-UX-026).
class AreaTab {
  const AreaTab({
    required this.area,
    required this.name,
    required this.face,
    required this.font,
    required this.at,
    required this.turned,
    required this.width,
    required this.height,
    required this.pad,
    required this.slant,
    required this.narrow,
    this.bottom = false,
    this.most,
  });

  /// The area, by index in the case.
  final int area;

  /// Its name, in the language in use.
  final String name;
  final String face;
  final double font;

  /// Where the tab meets the wall: its top left; when [turned], its bottom
  /// left, the tab then running up the left wall; when [bottom], its
  /// bottom left, the tab then standing on the bottom of its squares.
  final Offset at;
  final bool turned;

  /// Set flat on the bottom of its squares, inside the area (since
  /// 2026-12-07): its flat edge on the wall below, its slant at the top.
  final bool bottom;

  /// Along the wall: the name with its padding ([pad] each side), and the
  /// slanted end ([slant]) past it. Across: [height].
  final double width;
  final double height;
  final double pad;
  final double slant;

  /// How wide the face is set, per cent of its own width, and the width
  /// the name is cut to with an ellipsis (null: whole).
  final double narrow;
  final double? most;

  /// The box the tab covers on the grid, its slanted end included.
  Rect get box => turned
      ? Rect.fromLTWH(at.dx, at.dy - (width + slant), height, width + slant)
      : bottom
      ? Rect.fromLTWH(at.dx, at.dy - height, width + slant, height)
      : Rect.fromLTWH(at.dx, at.dy, width + slant, height);

  /// The name as it is written on the tab, laid out; the caller disposes
  /// of it.
  TextPainter written() => tabName(name, face, font, narrow, most: most);
}

/// [name] in [face] at [font], [width] per cent as wide as the face is
/// drawn by default; cut to [most] pixels with an ellipsis when given.
TextPainter tabName(
  String name,
  String face,
  double font,
  double width, {
  double? most,
}) => TextPainter(
  text: TextSpan(
    text: name,
    style: TextStyle(
      fontFamily: face,
      fontSize: font,
      height: 1,
      fontVariations: <FontVariation>[
        FontVariation('wdth', width),
        const FontVariation('wght', 500),
      ],
      // The tab is the colour of the wall; the name stands out on it.
      color: Colors.white,
      // Edged all round in the wall's colour, so that it reads on a tab
      // that lets the floor and any object show through.
      shadows: tabNameEdge,
    ),
  ),
  textDirection: TextDirection.ltr,
  maxLines: 1,
  ellipsis: most == null ? null : '…',
)..layout(maxWidth: most ?? double.infinity);

/// A run of an area's squares in one row: its row, first column and
/// length.
typedef _Run = (int row, int col, int length);

/// The tabs of the area names on grid [g] of [c], written in [face]
/// (owner, 2026-12-07, problems 124 and 125, "Whole name, flat, best
/// spot"; APP-UX-008), as amended on 2026-12-08 (input/5, "prefer empty
/// squares", and the same night "under the area's own wall"): first the
/// whole name at its full width, flat at the top of the first run of the
/// area's squares in one row, top to bottom and left to right, that holds
/// no object and has the area's wall above it; else the first that holds
/// no object; else the first over objects ([tabSpot]). Only when no row of the area has room for it, the first
/// spot where the whole name fits flat (set narrower down to 60% of the
/// face's width if need be) on a run of the area's squares in one row,
/// tried in this order (the rule of 2026-12-07 for every name):
///
/// 1. its **top rows**, from the top: runs of squares with the area's wall
///    above them, the tab hanging from that wall;
/// 2. its **bottom rows**, from the bottom: runs of squares with the
///    area's wall below them, the tab standing on that wall inside the
///    area ([AreaTab.bottom]);
/// 3. its **other rows**, from the top: any run of its squares from side
///    wall to side wall, the tab at the top of the squares.
///
/// Within a group of rows, a spot whose squares hold no object comes
/// before one that covers an object, then the top one, then the left one.
/// Only when no flat spot holds the whole name is it turned up the
/// area's longest stretch of left wall (the placement of 2026-12-02);
/// only when that does not hold it either is it cut with an ellipsis,
/// flat on the area's longest run or turned on its left wall, whichever
/// is longer. An area on another grid has none here.
List<AreaTab> areaTabs(CaseDef c, GridGeometry g, String face) {
  final grid = g.grid;
  final cell = g.cell;
  final font = tabFontOf(g);
  // The name sits on a tab that hangs from the wall: as wide as the name
  // at the wall, cut slanted at its far end. Its size follows the name's,
  // as it did at a sixth of a square.
  final height = font / 0.17 * 0.2;
  final pad = font / 0.17 * 0.07;
  final slant = height * 0.7;
  // The room for the name on [squares] squares: their width less the
  // padding (the slanted end may reach a little past them).
  double room(int squares) => squares * cell - 2 * pad;
  final tabs = <AreaTab>[];
  for (var a = 0; a < c.areas.length; a++) {
    bool mine(int r, int k) =>
        r >= 0 &&
        k >= 0 &&
        r < grid.rows &&
        k < grid.cols &&
        grid.cellAt[r][k] >= 0 &&
        c.cells[grid.cellAt[r][k]].area == a;
    bool bare(int r, int k) => c.cells[grid.cellAt[r][k]].kind < 0;
    final down = List<int>.generate(grid.rows, (int r) => r);
    final top = _rowRuns(
      down,
      grid.cols,
      (r, k) => mine(r, k) && !mine(r - 1, k),
    );
    if (top.isEmpty) continue; // The area is on another grid.
    final bottom = _rowRuns(
      down.reversed,
      grid.cols,
      (r, k) => mine(r, k) && !mine(r + 1, k),
    );
    final rows = _rowRuns(down, grid.cols, mine);
    final name = words.name(NameKind.area, c.areas[a].name, place: c.setting);
    final full = tabName(name, face, font, 100);
    final wide = full.width;
    full.dispose();
    // How narrow the whole name is set on [squares] squares, or null when
    // even at 60% of the face's width it does not fit there.
    final fits = <int, double?>{};
    double? fitOn(int squares) => fits.putIfAbsent(squares, () {
      final space = room(squares);
      if (wide <= space) return 100;
      final narrow = (100 * space / wide).clamp(60.0, 100.0);
      final set = tabName(name, face, font, narrow);
      final ok = set.width <= space;
      set.dispose();
      return ok ? narrow : null;
    });
    // As many squares as the name wants at its full width.
    var want = 1;
    while (want < grid.cols && room(want) < wide) {
      want++;
    }
    // Since 2026-12-08 ("prefer empty squares", input/5; "under the area's
    // own wall" the same night): the whole name at its full width on the
    // first empty run under the area's top wall, else the first empty run,
    // else the first over objects ([tabSpot]). Only when no row has room does the order below
    // set it narrower, turn it or cut it.
    final roomy = room(want) >= wide
        ? tabSpot(
            rows: grid.rows,
            cols: grid.cols,
            want: want,
            mine: mine,
            bare: bare,
          )
        : null;
    // The first spot of a group of runs that holds the whole name: a bare
    // one before one over an object.
    (int, int, int)? spotIn(List<_Run> group) {
      (int, int, int)? covered;
      for (final (r, k0, length) in group) {
        final w = math.min(length, want);
        if (fitOn(w) == null) continue;
        for (var k = k0; k + w <= k0 + length; k++) {
          var clear = true;
          for (var i = k; i < k + w && clear; i++) {
            clear = bare(r, i);
          }
          if (clear) return (r, k, w);
          covered ??= (r, k, w);
        }
      }
      return covered;
    }

    // A tab on [squares] squares; [open]: the square past its end is the
    // area's too, so the slanted end may reach into it. Otherwise it stays
    // on its squares, never over a neighbour's wall or the grid's edge.
    AreaTab tab(
      Offset at,
      int squares, {
      required bool open,
      bool turned = false,
      bool low = false,
    }) {
      final space = room(squares);
      var narrow = fitOn(squares);
      double? most;
      if (narrow == null) {
        // Cut: set as narrow as the face allows, then cut to the room.
        narrow = (100 * space / wide).clamp(60.0, 100.0);
        most = math.max(space, font);
      }
      final set = tabName(name, face, font, narrow, most: most);
      final width = set.width + 2 * pad;
      set.dispose();
      return AreaTab(
        area: a,
        name: name,
        face: face,
        font: font,
        at: at,
        turned: turned,
        bottom: low,
        width: width,
        height: height,
        pad: pad,
        slant: open
            ? slant
            : (squares * cell - width).clamp(0.0, slant),
        narrow: narrow,
        most: most,
      );
    }

    if (roomy != null) {
      final (r, k, w) = roomy;
      tabs.add(tab(g.rectOf(r, k).topLeft, w, open: mine(r, k + w)));
      continue;
    }

    // Failing that (as from 2026-12-07 to 2026-12-08 for every name): flat,
    // set narrower if need be, on the top rows, the bottom rows, the other
    // rows.
    AreaTab? flat;
    for (final (group, low) in <(List<_Run>, bool)>[
      (top, false),
      (bottom, true),
      (rows, false),
    ]) {
      final spot = spotIn(group);
      if (spot == null) continue;
      final (r, k, w) = spot;
      final square = g.rectOf(r, k);
      flat = tab(
        low ? square.bottomLeft : square.topLeft,
        w,
        open: mine(r, k + w),
        low: low,
      );
      break;
    }
    if (flat != null) {
      tabs.add(flat);
      continue;
    }
    // Turned: the longest stretch of left wall, the tab running up it.
    var left = (0, 0, 0);
    for (var k = 0; k < grid.cols; k++) {
      var run = 0;
      for (var r = 0; r < grid.rows; r++) {
        run = mine(r, k) && !mine(r, k - 1) ? run + 1 : 0;
        if (run > left.$3) left = (r - run + 1, k, run);
      }
    }
    Offset upFrom((int, int, int) run) {
      final square = g.rectOf(run.$1, run.$2);
      return Offset(square.left, square.top + run.$3 * cell);
    }

    // The longest flat run, the first of the order above among equals.
    var longest = top.first;
    var longestLow = false;
    for (final (group, low) in <(List<_Run>, bool)>[
      (top, false),
      (bottom, true),
      (rows, false),
    ]) {
      for (final run in group) {
        if (run.$3 > longest.$3) {
          longest = run;
          longestLow = low;
        }
      }
    }
    if (fitOn(left.$3) != null || left.$3 > longest.$3) {
      tabs.add(
        tab(
          upFrom(left),
          left.$3,
          open: mine(left.$1 - 1, left.$2),
          turned: true,
        ),
      );
    } else {
      final square = g.rectOf(longest.$1, longest.$2);
      tabs.add(
        tab(
          longestLow ? square.bottomLeft : square.topLeft,
          longest.$3,
          open: mine(longest.$1, longest.$2 + longest.$3),
          low: longestLow,
        ),
      );
    }
  }
  return tabs;
}

/// The runs, row by row in the order of [rows], of the squares of a grid
/// of [cols] columns that pass [ok]: each the longest stretch of such
/// squares side by side.
List<_Run> _rowRuns(
  Iterable<int> rows,
  int cols,
  bool Function(int r, int k) ok,
) {
  final out = <_Run>[];
  for (final r in rows) {
    var run = 0;
    for (var k = 0; k < cols; k++) {
      if (ok(r, k)) {
        run++;
      } else {
        if (run > 0) out.add((r, k - run, run));
        run = 0;
      }
    }
    if (run > 0) out.add((r, cols - run, run));
  }
  return out;
}

/// The area whose name's tab on grid [g] of [c] is under [at] (with
/// [tabTouchSlack] round it), or -1. Where two tabs meet, the nearer.
int areaTabAt(CaseDef c, GridGeometry g, String face, Offset at) {
  var best = -1;
  var bestDistance = double.infinity;
  for (final tab in areaTabs(c, g, face)) {
    final box = tab.box;
    if (!box.inflate(tabTouchSlack).contains(at)) continue;
    final distance = (box.center - at).distance;
    if (distance < bestDistance) {
      best = tab.area;
      bestDistance = distance;
    }
  }
  return best;
}
