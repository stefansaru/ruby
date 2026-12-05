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
    this.most,
  });

  /// The area, by index in the case.
  final int area;

  /// Its name, in the language in use.
  final String name;
  final String face;
  final double font;

  /// Where the tab meets the wall: its top left, or, when [turned], its
  /// bottom left, the tab then running up the left wall.
  final Offset at;
  final bool turned;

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

/// The tabs of the area names on grid [g] of [c], written in [face]: each
/// hangs from its area's longest stretch of top wall, or from its longest
/// stretch of left wall when that gives the name more room. An area on
/// another grid has none here.
List<AreaTab> areaTabs(CaseDef c, GridGeometry g, String face) {
  final grid = g.grid;
  final cell = g.cell;
  final font = tabFontOf(g);
  final tabs = <AreaTab>[];
  for (var a = 0; a < c.areas.length; a++) {
    bool mine(int r, int k) =>
        r >= 0 &&
        k >= 0 &&
        r < grid.rows &&
        k < grid.cols &&
        grid.cellAt[r][k] >= 0 &&
        c.cells[grid.cellAt[r][k]].area == a;
    // (row, column, length) of the longest run along a wall.
    var across = (0, 0, 0);
    var down = (0, 0, 0);
    for (var r = 0; r < grid.rows; r++) {
      var run = 0;
      for (var k = 0; k < grid.cols; k++) {
        run = mine(r, k) && !mine(r - 1, k) ? run + 1 : 0;
        if (run > across.$3) across = (r, k - run + 1, run);
      }
    }
    for (var k = 0; k < grid.cols; k++) {
      var run = 0;
      for (var r = 0; r < grid.rows; r++) {
        run = mine(r, k) && !mine(r, k - 1) ? run + 1 : 0;
        if (run > down.$3) down = (r - run + 1, k, run);
      }
    }
    if (across.$3 == 0) continue; // The area is on another grid.
    final name = words.name(NameKind.area, c.areas[a].name, place: c.setting);
    var painter = tabName(name, face, font, 100);
    // The name sits on a tab that hangs from the wall: as wide as the
    // name at the wall, cut slanted at its far end. Its size follows the
    // name's, as it did at a sixth of a square.
    final height = font / 0.17 * 0.2;
    final pad = font / 0.17 * 0.07;
    final slant = height * 0.7;
    // The room for the name on a stretch of [squares]: its squares less
    // the padding (the slanted end may reach a little past them).
    double room(int squares) => squares * cell - 2 * pad;
    // Turn the name only when it does not fit across and fits better down.
    final turned = painter.width > room(across.$3) && down.$3 > across.$3;
    final space = room(turned ? down.$3 : across.$3);
    // A name too long for its wall is first set narrower (the face has
    // a width of its own for that), and only then cut.
    var narrow = 100.0;
    double? most;
    if (painter.width > space) {
      narrow = (100 * space / painter.width).clamp(60.0, 100.0);
      painter.dispose();
      painter = tabName(name, face, font, narrow);
    }
    if (painter.width > space) {
      most = math.max(space, font);
      painter.dispose();
      painter = tabName(name, face, font, narrow, most: most);
    }
    final width = painter.width + 2 * pad;
    painter.dispose();
    final Offset at;
    if (turned) {
      final top = g.rectOf(down.$1, down.$2);
      at = Offset(top.left, top.top + down.$3 * cell);
    } else {
      at = g.rectOf(across.$1, across.$2).topLeft;
    }
    tabs.add(
      AreaTab(
        area: a,
        name: name,
        face: face,
        font: font,
        at: at,
        turned: turned,
        width: width,
        height: height,
        pad: pad,
        slant: slant,
        narrow: narrow,
        most: most,
      ),
    );
  }
  return tabs;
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
