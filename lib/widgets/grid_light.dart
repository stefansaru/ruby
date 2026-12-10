/// The light on a grid (APP-UX-037; owner, 2026-12-10, noon: "The outside
/// areas should be lit normally, but the indoor rooms should be shaded",
/// and "thin grayed rectangles under and to the right of the walls
/// separating areas"; ruled that afternoon: "15% dim, shadows indoors
/// only"). Pure: it says which squares lie indoors, where a wall casts its
/// shadow and where a light stands; `CaseGrid`'s painter draws it.
///
/// Whether a room is indoors is place data (`AreaSpec.indoor`), which the
/// engine never reads (GEN-023) and the case text does not carry: it
/// changes no rule, only the look, so the view looks it up here by the
/// case's setting and the room's name. A room the data does not know, or a
/// place it does not know, is lit as the outdoors: nothing is drawn on it.
/// [paintShade] draws it, called by the painter between the objects and
/// what a hint lights (APP-UX-008).
library;

import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/christmas.dart' show findSetting;
import '../data/settings.dart' show WindowWall, windowSeatKinds;
import '../engine/model.dart';
import '../engine/objects.dart';
import 'facing.dart' show windowSeatWall;

/// How much of the light an indoor square loses: a black layer this
/// opaque. The owner chose 35% from three strengths drawn side by side
/// (2026-12-10, late afternoon: at the 15% first asked for, "i can't see
/// or tell what difference" it makes; a grid that is all indoors is dimmed
/// evenly and the eye adapts, so only the contrast of the strips and the
/// lights shows). A lesson dims by about half what it does not light, so
/// the dim stays well under that.
const double indoorDim = 0.35;

/// The width of a wall's shadow, in squares, and how dark it is at the
/// wall (it fades to nothing across its width). Light from the top left,
/// the convention of the heads and the objects, whose shadows fall down
/// and right: the shadow lies under a wall above and right of a wall on
/// the left.
const double shadowShare = 0.07;
const double shadowDepth = 0.52;

/// How far a light reaches, in squares from the middle of its object, and
/// how warm it is at the middle (a cream disc this opaque over the lifted
/// dim, fading to nothing at its reach). The strips and the glow were
/// raised with the dim (28% and 22% before).
const double lightReach = 1.6;
const double lightGlow = 0.42;

/// The kinds of object that give light, by the name the case text gives
/// them, when they stand indoors: a street lamp or a lantern outdoors by
/// day lights nothing, and must not glow into a room through its wall
/// (seen on the city's lamps, 2026-12-10). A proposal of 2026-12-10 the
/// owner can change: the places have no candle or chandelier yet.
const Set<String> lightKinds = <String>{
  'lamp',
  'lantern',
  'fireplace',
  'stove',
};

/// How warm a lamp's glow is, and how pale the daylight's: the colours of
/// the discs over the lifted dim, each [lightGlow] opaque at the middle.
const int lampGlowColour = 0xFFFFE6A8;
const int dayGlowColour = 0xFFF2F8FF;

/// The light of one case: the squares indoors, the wall shadows on them,
/// the lights among its objects and the windows that let the day in.
class GridLight {
  GridLight._(
    this.indoor,
    this.shadows,
    this.lights,
    this.daylight,
    this.through,
  );

  factory GridLight.of(CaseDef c) {
    final indoorArea = indoorAreas(c);
    final indoor = <int>{
      for (final x in c.cells)
        if (indoorArea.contains(x.area)) x.index,
    };
    final shadows = <(int, Side)>[
      for (final i in indoor)
        for (final side in const <Side>[Side.north, Side.west])
          if (c.isWall(i, side)) (i, side),
    ];
    final lights = <List<int>>[
      for (final group in objectsOf(c))
        if (indoor.contains(group.first) &&
            lightKinds.contains(c.kinds[c.cells[group.first].kind].name))
          group,
    ];
    final daylight = <(List<int>, Side)>[];
    for (final o in c.openings) {
      if (o.isDoor) continue;
      final n = c.neighbor(o.cell, o.side);
      final back = Side.values[(o.side.index + 2) % 4];
      if (indoor.contains(o.cell) && (n < 0 || !indoor.contains(n))) {
        daylight.add((<int>[o.cell], o.side));
      } else if (n >= 0 && indoor.contains(n) && !indoor.contains(o.cell)) {
        daylight.add((<int>[n], back));
      }
    }
    for (final group in objectsOf(c)) {
      if (!indoor.contains(group.first)) continue;
      if (!windowSeatKinds.contains(c.kinds[c.cells[group.first].kind].name)) {
        continue;
      }
      final side = switch (windowSeatWall(c, group)) {
        WindowWall.top => Side.north,
        WindowWall.left => Side.west,
        WindowWall.right => Side.east,
        null => null,
      };
      if (side != null) daylight.add((group, side));
    }
    // A door joins the rooms on its two sides for the light.
    final through = <int, Set<int>>{
      for (var a = 0; a < c.areas.length; a++) a: <int>{a},
    };
    for (final o in c.openings) {
      if (!o.isDoor) continue;
      final n = c.neighbor(o.cell, o.side);
      if (n < 0) continue;
      final a = c.cells[o.cell].area;
      final b = c.cells[n].area;
      through[a]!.add(b);
      through[b]!.add(a);
    }
    return GridLight._(indoor, shadows, lights, daylight, through);
  }

  /// The squares (by index) that lie in a room indoors.
  final Set<int> indoor;

  /// Every wall shadow: the indoor square it falls on, and the side of that
  /// square the wall is on ([Side.north]: the shadow lies along its top;
  /// [Side.west]: along its left). The grid's outline is a wall too.
  final List<(int, Side)> shadows;

  /// The squares of every light indoors, one list per object.
  final List<List<int>> lights;

  /// Every window that lets the day in (owner, 2026-12-10, afternoon:
  /// "windows letting daylight in", and the window seat "should let light
  /// in too"): the squares indoors it lights from, and the side of them
  /// its wall is on. A window drawn in a wall (an `open` line, GEN-023)
  /// counts when one side of the wall is a room indoors and the other the
  /// outdoors or the grid's edge, whichever side the line names it from; a
  /// window between two rooms lets no day in. A window seat's window lies
  /// on its outer wall (GEN-080): both its squares, from that wall.
  final List<(List<int>, Side)> daylight;

  /// The areas a light in each area reaches (owner, 2026-12-10, late
  /// afternoon: "stop the light effect near the wall"; and through a door,
  /// "Yes, through a door"): the area itself, and every area a door in its
  /// wall opens onto. The light of a lamp or a window is clipped to the
  /// squares of these areas, so no wall is lit from the far side.
  final Map<int, Set<int>> through;

  /// True when nothing is to be drawn: no square indoors.
  bool get isEmpty => indoor.isEmpty;
}

/// The areas (by index) of [c] that the place data says are indoors.
Set<int> indoorAreas(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return const <int>{};
  final specs = <String, bool>{
    for (final a in setting.areas) a.name: a.indoor,
    for (final a in setting.awaitedAreas) a.name: a.indoor,
  };
  return <int>{
    for (var a = 0; a < c.areas.length; a++)
      if (specs[c.areas[a].name] ?? false) a,
  };
}

/// Draws the light of grid [gridIndex] of [c] on [canvas] (owner,
/// 2026-12-10: "the indoor rooms should be shaded", "shadows indoors
/// only"): every square indoors under a dark layer ([indoorDim]), lifted
/// round each light, and from each window that lets the day in, in a disc
/// that fades out at [lightReach] and stops at the room's walls (through a
/// door it goes on, [GridLight.through]); a warm or pale glow over the
/// lifted part; then a shadow strip along the top of an
/// indoor square under a wall and along the left of one right of a wall.
/// Outdoors nothing changes. [board] bounds the grid, [cell] is a square's
/// side and [rectOf] gives a square's rectangle.
void paintShade(
  Canvas canvas,
  Rect board,
  GridLight light,
  CaseDef c,
  int gridIndex,
  double cell,
  Rect Function(int row, int col) rectOf,
) {
  if (light.isEmpty) return;
  final squares = <Rect>[];
  for (final i in light.indoor) {
    final x = c.cells[i];
    if (x.grid != gridIndex) continue;
    squares.add(rectOf(x.row, x.col));
  }
  if (squares.isEmpty) return;
  // Each source: its middle, its reach, its glow and the area it stands
  // in. A lamp from the middle of its object; the day from the middle of
  // the window's wall, reaching half a square further for each square the
  // window spans.
  final lamps = <(Offset, double, int, int)>[];
  Rect? boxOf(List<int> group) {
    Rect? box;
    for (final i in group) {
      final x = c.cells[i];
      if (x.grid != gridIndex) continue;
      final r = rectOf(x.row, x.col);
      box = box == null ? r : box.expandToInclude(r);
    }
    return box;
  }

  for (final group in light.lights) {
    final box = boxOf(group);
    if (box == null) continue;
    lamps.add((
      box.center,
      cell * lightReach,
      lampGlowColour,
      c.cells[group.first].area,
    ));
  }
  for (final (group, side) in light.daylight) {
    final box = boxOf(group);
    if (box == null) continue;
    final middle = switch (side) {
      Side.north => box.topCenter,
      Side.south => box.bottomCenter,
      Side.west => box.centerLeft,
      Side.east => box.centerRight,
    };
    final along = side == Side.north || side == Side.south
        ? box.width
        : box.height;
    lamps.add((
      middle,
      cell * lightReach + (along - cell) / 2,
      dayGlowColour,
      c.cells[group.first].area,
    ));
  }
  // What a light in an area may reach: its room's squares indoors, and
  // through a door the next room's (owner, 2026-12-10: the light stops at
  // the wall). Outdoors is never dimmed, so it is left out.
  final rooms = <int, Path>{};
  Path roomOf(int area) => rooms.putIfAbsent(area, () {
    final path = Path();
    final reach = light.through[area] ?? <int>{area};
    for (final i in light.indoor) {
      final x = c.cells[i];
      if (x.grid != gridIndex || !reach.contains(x.area)) continue;
      path.addRect(rectOf(x.row, x.col));
    }
    return path;
  });
  // The dim, square by square (a tab is a path: nothing else is), in a
  // layer of its own so that a light can take it away.
  canvas.saveLayer(board, Paint());
  final dim = Paint()..color = const Color.fromRGBO(0, 0, 0, indoorDim);
  for (final r in squares) {
    canvas.drawRect(r, dim);
  }
  for (final (centre, reach, _, area) in lamps) {
    canvas
      ..save()
      ..clipPath(roomOf(area))
      ..drawCircle(
        centre,
        reach,
        Paint()
          ..blendMode = BlendMode.dstOut
          ..shader = ui.Gradient.radial(centre, reach, const <Color>[
            Color(0xFFFFFFFF),
            Color(0x00FFFFFF),
          ]),
      )
      ..restore();
  }
  canvas.restore();
  // The glow of the lights, warm, and of the windows, pale, each in its
  // room and the rooms a door opens onto, indoors only.
  for (final (centre, reach, colour, area) in lamps) {
    canvas
      ..save()
      ..clipPath(roomOf(area))
      ..drawCircle(
        centre,
        reach,
        Paint()
          ..shader = ui.Gradient.radial(centre, reach, <Color>[
            Color(colour).withValues(alpha: lightGlow),
            Color(colour).withValues(alpha: 0),
          ]),
      )
      ..restore();
  }
  // The shadows of the walls, fading away from the wall.
  final width = cell * shadowShare;
  for (final (i, side) in light.shadows) {
    final x = c.cells[i];
    if (x.grid != gridIndex) continue;
    final r = rectOf(x.row, x.col);
    final strip = side == Side.north
        ? Rect.fromLTWH(r.left, r.top, r.width, width)
        : Rect.fromLTWH(r.left, r.top, width, r.height);
    final from = side == Side.north ? strip.topCenter : strip.centerLeft;
    final to = side == Side.north ? strip.bottomCenter : strip.centerRight;
    canvas.drawRect(
      strip,
      Paint()
        ..shader = ui.Gradient.linear(from, to, const <Color>[
          Color.fromRGBO(0, 0, 0, shadowDepth),
          Color(0x00000000),
        ]),
    );
  }
}
