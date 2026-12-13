/// The light on a grid (APP-UX-037; owner, 2026-12-10, noon: "The outside
/// areas should be lit normally, but the indoor rooms should be shaded",
/// and "thin grayed rectangles under and to the right of the walls
/// separating areas"; ruled that afternoon "15% dim, shadows indoors
/// only", raised to 35% at dusk, and in the evening set in three levels:
/// "The exterior lighting should cast a light at A level", the balconies
/// "at 'B' level", the rooms indoors at C, "8, 16, 24 perhaps"). Pure: it
/// says how deep each square's shade is, where a wall casts its shadow and
/// where a light stands; `CaseGrid`'s painter draws it.
///
/// Whether a room is indoors or half open is place data (`AreaSpec.indoor`,
/// `halfOpenRooms`), which the engine never reads (GEN-023) and the case
/// text does not carry: it changes no rule, only the look, so the view
/// looks it up here by the case's setting and the room's name. A place the
/// data does not know draws nothing; a room it does not know is open air.
/// [paintShade] draws it, called by the painter between the objects and
/// what a hint lights (APP-UX-008).
library;

import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/christmas.dart' show findSetting;
import '../data/layout.dart' show StationLayout;
import '../data/settings.dart'
    show WindowWall, halfOpenRooms, lightKinds, windowSeatKinds;
import '../engine/model.dart';
import '../engine/objects.dart';
import 'facing.dart' show windowSeatWall;

/// How deep a square's shade is: a black layer [dim] opaque over it, and
/// the darkness of the shadow a wall casts on it ([shadow], fading across
/// [shadowShare] of a square; none in the open, where a border is no wall).
/// The owner's levels of 2026-12-10, evening: "8, 16, 24 perhaps" drawn
/// first, then on the pictures "let's try 8 / 20 / 32" (before them one
/// level of 35%, chosen from three strengths drawn side by side, and 15%
/// at first). The shadow is one and a half times the dim. A lesson dims by
/// about half what it does not light, so every level stays under that.
enum Shade {
  /// The open air: a garden, a street, a lake, a roof.
  open(0.08, 0),

  /// Half open to the sky ([halfOpenRooms]): a balcony, a porch, a
  /// courtyard, a glass house.
  half(0.20, 0.30),

  /// A room indoors (`AreaSpec.indoor`).
  indoor(0.32, 0.48);

  const Shade(this.dim, this.shadow);
  final double dim;
  final double shadow;
}

/// The width of a wall's shadow, in squares. Light from the top left, the
/// convention of the heads and the objects, whose shadows fall down and
/// right: the shadow lies under a wall above and right of a wall on the
/// left.
const double shadowShare = 0.07;

/// How far a light reaches, in squares from the middle of its object: a
/// lamp under a roof [lightReach], a street lamp in the open by day
/// [streetReach] ("a little bit of light assuming it's not yet night",
/// ruled half a lamp), and the day through a window [dayReach], from the
/// middle of the window's wall, further than a lamp (owner, 2026-12-10,
/// evening: "window light dive further in the room than light emitting
/// objects is a good idea").
const double lightReach = 1.6;
const double streetReach = 0.8;
const double dayReach = 2.5;

/// What a light lifts the shade to: a lamp or a window brings its circle
/// to the open air's level and no further (owner, 2026-12-10, evening:
/// "The light from the outside should not make things brighter on the
/// inside, just to bring them as bright as they were on the outside";
/// lamps ruled "To A" too). A street lamp in the open lifts its small
/// circle clear. The warm cream glow laid over a lamp's circle says it is a
/// lamp ([lightGlow] opaque at the middle under a roof, [streetGlow] in
/// the open); daylight has none.
const double lightGlow = 0.30;

/// How much of a lamp's reach and glow a light on a table top has (a
/// lantern, a candle: owner, 2026-12-12), the agent's: a small flame.
const double topLightShare = 0.6;
const double streetGlow = 0.20;
const int lampGlowColour = 0xFFFFE6A8;

/// The light of one case: the shade of every area, the squares under a
/// roof, the wall shadows on them, the lights among its objects and the
/// windows that let the day in.
class GridLight {
  GridLight._(
    this.levels,
    this.indoor,
    this.shadows,
    this.lights,
    this.daylight,
    this.through,
  );

  factory GridLight.of(CaseDef c) {
    final levels = shadeLevels(c);
    Shade? levelOf(int cell) => cell < 0 ? null : levels[c.cells[cell].area];
    final indoor = <int>{
      for (final x in c.cells)
        if ((levels[x.area] ?? Shade.open) != Shade.open) x.index,
    };
    final shadows = <(int, Side)>[
      for (final i in indoor)
        for (final side in const <Side>[Side.north, Side.west])
          if (c.isWall(i, side)) (i, side),
    ];
    final lights = <List<int>>[
      if (levels.isNotEmpty)
        for (final group in objectsOf(c))
          if (lightKinds.contains(c.kinds[c.cells[group.first].kind].name))
            group,
    ];
    // The window seats and the wall each one's window is in: the seat
    // lights its room from that wall, and a window line on the same wall
    // (the generator writes one so that the seat counts as a window in a
    // clue, GEN-080) is the same window, not a second one.
    final seats = <(List<int>, Side)>[];
    for (final group in objectsOf(c)) {
      if (!windowSeatKinds.contains(c.kinds[c.cells[group.first].kind].name)) {
        continue;
      }
      final side = switch (windowSeatWall(c, group)) {
        WindowWall.top => Side.north,
        WindowWall.left => Side.west,
        WindowWall.right => Side.east,
        null => null,
      };
      if (side != null && levelOf(group.first) != Shade.open) {
        seats.add((group, side));
      }
    }
    bool onSeat(int cell, Side side) =>
        seats.any((seat) => seat.$2 == side && seat.$1.contains(cell));
    // A window lights the darker of its two sides from the brighter: a
    // room from the garden or the grid's edge, a kitchen from its balcony.
    final daylight = <(List<int>, Side)>[];
    for (final o in c.openings) {
      if (o.isDoor) continue;
      final n = c.neighbor(o.cell, o.side);
      final back = Side.values[(o.side.index + 2) % 4];
      final here = levelOf(o.cell) ?? Shade.open;
      final there = levelOf(n) ?? Shade.open;
      if (here.index > there.index) {
        if (!onSeat(o.cell, o.side)) daylight.add((<int>[o.cell], o.side));
      } else if (there.index > here.index) {
        if (!onSeat(n, back)) daylight.add((<int>[n], back));
      }
    }
    daylight.addAll(seats);
    daylight.addAll(engineDaylight(c, levels));
    // An open door joins the rooms on its two sides for the light; a closed
    // one does not (GEN-097).
    final through = <int, Set<int>>{
      for (var a = 0; a < c.areas.length; a++) a: <int>{a},
    };
    for (final o in c.openings) {
      if (!o.isDoor || o.closed) continue;
      final n = c.neighbor(o.cell, o.side);
      if (n < 0) continue;
      final a = c.cells[o.cell].area;
      final b = c.cells[n].area;
      through[a]!.add(b);
      through[b]!.add(a);
    }
    return GridLight._(levels, indoor, shadows, lights, daylight, through);
  }

  /// The daylight of a station's engine (GEN-103; owner, 2026-12-13,
  /// 14.jpeg: "the engine room lit as if by two front and two side windows
  /// (not drawn)"): a window on the front of each square of its nose line,
  /// heading away from its cab, and one on the outer side of each square of
  /// its cab line, all lifting it to the open air's level as a lamp does.
  /// Empty for a place with no station, or an engine in the open.
  static List<(List<int>, Side)> engineDaylight(
    CaseDef c,
    Map<int, Shade> levels,
  ) {
    final layout = findSetting(c.setting)?.layout;
    if (layout is! StationLayout) return const <(List<int>, Side)>[];
    final engine = c.areas.indexWhere((a) => a.name == layout.engine);
    if (engine < 0 || (levels[engine] ?? Shade.open) == Shade.open) {
      return const <(List<int>, Side)>[];
    }
    bool isNose(Cell x) => x.kind >= 0 && c.kinds[x.kind].name == layout.nose;
    final mine = <Cell>[
      for (final x in c.cells)
        if (x.area == engine) x,
    ];
    final nose = mine.where(isNose).toList();
    final cab = mine.where((Cell x) => !isNose(x)).toList();
    if (nose.isEmpty || cab.isEmpty) return const <(List<int>, Side)>[];
    final n = nose.first;
    final k = cab.first;
    final front = n.row < k.row
        ? Side.north
        : n.row > k.row
        ? Side.south
        : n.col < k.col
        ? Side.west
        : Side.east;
    final across = front == Side.north || front == Side.south
        ? const <Side>[Side.west, Side.east]
        : const <Side>[Side.north, Side.south];
    return <(List<int>, Side)>[
      for (final x in nose) (<int>[x.index], front),
      for (final x in cab)
        for (final side in across)
          if (c.neighbor(x.index, side) < 0 ||
              c.cells[c.neighbor(x.index, side)].area != engine)
            (<int>[x.index], side),
    ];
  }

  /// The shade of every area (by index) of a case whose place the data
  /// knows; empty for a place it does not, when nothing is drawn.
  final Map<int, Shade> levels;

  /// The squares (by index) under a roof, whole or half: in a room indoors
  /// or half open. A wall casts its shadow on these.
  final Set<int> indoor;

  /// Every wall shadow: the square under a roof it falls on, and the side
  /// of that square the wall is on ([Side.north]: the shadow lies along its
  /// top; [Side.west]: along its left). The grid's outline is a wall too.
  final List<(int, Side)> shadows;

  /// The squares of every light, one list per object, wherever it stands:
  /// a lamp under a roof, a street lamp in the open.
  final List<List<int>> lights;

  /// Every window that lets the day in (owner, 2026-12-10, afternoon:
  /// "windows letting daylight in", and the window seat "should let light
  /// in too"): the squares it lights, on its darker side, and the side of
  /// them its wall is on. A window drawn in a wall (an `open` line) counts
  /// when its two sides differ in shade: a room against the garden or the
  /// grid's edge, a room against a balcony; a window between two rooms
  /// indoors lets no day in. A window seat's window lies on its outer wall
  /// (GEN-080): both its squares, from that wall, once, whether or not a
  /// window line sits on the same wall.
  final List<(List<int>, Side)> daylight;

  /// The areas a light in each area reaches (owner, 2026-12-10, late
  /// afternoon: "stop the light effect near the wall"; and through a door,
  /// "Yes, through a door"): the area itself, and every area a door in its
  /// wall opens onto. The light of a lamp or a window is clipped to the
  /// squares of these areas, so no wall is lit from the far side.
  final Map<int, Set<int>> through;

  /// True when nothing is to be drawn: a place the data does not know.
  bool get isEmpty => levels.isEmpty;
}

/// The shade of every area (by index) of [c] from the place data: indoors
/// by `AreaSpec.indoor`, half open by name ([halfOpenRooms], which wins:
/// the Greenhouse is indoors for every rule and a glass house to the eye),
/// the open air otherwise. Empty when the data does not know the place.
Map<int, Shade> shadeLevels(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return const <int, Shade>{};
  final indoor = <String, bool>{
    for (final a in setting.areas) a.name: a.indoor,
    for (final a in setting.awaitedAreas) a.name: a.indoor,
  };
  return <int, Shade>{
    for (var a = 0; a < c.areas.length; a++)
      a: halfOpenRooms.contains(c.areas[a].name)
          ? Shade.half
          : (indoor[c.areas[a].name] ?? false)
          ? Shade.indoor
          : Shade.open,
  };
}

/// Draws the light of grid [gridIndex] of [c] on [canvas]: every square
/// under a dark layer as deep as its area's [Shade], lifted round each
/// light and from each window that lets the day in, in a disc that fades
/// out at the light's reach and stops at the room's walls (through a door
/// it goes on, [GridLight.through]); the lift brings the square to the open
/// air's level, never past it, and a street lamp's small circle in the open
/// clear; a warm glow over a lamp's circle; then a shadow strip along the
/// top of a square under a wall and along the left of one right of a wall,
/// under a roof only. [board] bounds the grid, [cell] is a square's side
/// and [rectOf] gives a square's rectangle.
void paintShade(
  Canvas canvas,
  Rect board,
  GridLight light,
  CaseDef c,
  int gridIndex,
  double cell,
  Rect Function(int row, int col) rectOf, {
  // The lamps' glow breathes by 3% either way while the board lives
  // (docs/ArtStyle.md 11, `breathAt`); 1 still.
  double breath = 1,
  // A flame's light flickers (the second phone review of 2026-12-11:
  // "flicker effect on the light"): its glow and reach by this share of
  // each light's object (`flamesOf`); null, steady.
  double Function(List<int> group)? flame,
  // The light of the tops that give it (a lantern, a candle on a table:
  // owner, 2026-12-12): where each stands, its table's area and its
  // flicker; a smaller light than a lamp's ([topLightShare]).
  List<(Offset, int, double)> tops = const <(Offset, int, double)>[],
}) {
  if (light.isEmpty) return;
  Shade levelOf(int area) => light.levels[area] ?? Shade.open;
  final squares = <(Rect, Shade)>[];
  for (final x in c.cells) {
    if (x.grid != gridIndex) continue;
    squares.add((rectOf(x.row, x.col), levelOf(x.area)));
  }
  if (squares.isEmpty) return;
  // Each source: its middle, its reach, what it lifts the shade to, its
  // glow and the area it stands in. A lamp from the middle of its object;
  // the day from the middle of the window's wall, reaching half a square
  // further for each square the window spans, and lifting to the shade of
  // the brighter side.
  final lamps = <(Offset, double, double, double, int)>[];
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
    final area = c.cells[group.first].area;
    final open = levelOf(area) == Shade.open;
    final f = flame?.call(group) ?? 1;
    lamps.add((
      box.center,
      cell * (open ? streetReach : lightReach) * (1 + (f - 1) / 2),
      open ? 0 : Shade.open.dim,
      (open ? streetGlow : lightGlow) * f,
      area,
    ));
  }
  for (final (centre, area, f) in tops) {
    final open = levelOf(area) == Shade.open;
    lamps.add((
      centre,
      cell *
          (open ? streetReach : lightReach) *
          topLightShare *
          (1 + (f - 1) / 2),
      open ? 0 : Shade.open.dim,
      (open ? streetGlow : lightGlow) * topLightShare * f,
      area,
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
    final beyond = c.neighbor(group.first, side);
    final target = beyond < 0 ? Shade.open : levelOf(c.cells[beyond].area);
    lamps.add((
      middle,
      cell * dayReach + (along - cell) / 2,
      target.dim,
      0,
      c.cells[group.first].area,
    ));
  }
  // What a light may reach: its own room, and through a door the next
  // (owner, 2026-12-10: the light stops at the wall). Each room apart,
  // since the lift depends on the room's shade.
  final rooms = <int, Path>{};
  Path roomOf(int area) => rooms.putIfAbsent(area, () {
    final path = Path();
    for (final x in c.cells) {
      if (x.grid != gridIndex || x.area != area) continue;
      path.addRect(rectOf(x.row, x.col));
    }
    return path;
  });
  // The shade, square by square (a tab is a path: nothing else is), in a
  // layer of its own so that a light can take part of it away.
  canvas.saveLayer(board, Paint());
  for (final (r, level) in squares) {
    canvas.drawRect(r, Paint()..color = Color.fromRGBO(0, 0, 0, level.dim));
  }
  for (final (centre, reach, target, _, area) in lamps) {
    for (final room in light.through[area] ?? <int>{area}) {
      final dim = levelOf(room).dim;
      if (dim <= target) continue;
      // Taking this share of the layer leaves the target's depth.
      final share = 1 - target / dim;
      canvas
        ..save()
        ..clipPath(roomOf(room))
        ..drawCircle(
          centre,
          reach,
          Paint()
            ..blendMode = BlendMode.dstOut
            ..shader = ui.Gradient.radial(centre, reach, <Color>[
              Color.fromRGBO(255, 255, 255, share),
              const Color(0x00FFFFFF),
            ]),
        )
        ..restore();
    }
  }
  canvas.restore();
  // The warm glow of the lamps, each in its room and the rooms a door
  // opens onto.
  for (final (centre, reach, _, glow, area) in lamps) {
    if (glow == 0) continue;
    final path = Path();
    for (final room in light.through[area] ?? <int>{area}) {
      path.addPath(roomOf(room), Offset.zero);
    }
    canvas
      ..save()
      ..clipPath(path)
      ..drawCircle(
        centre,
        reach,
        Paint()
          ..shader = ui.Gradient.radial(centre, reach, <Color>[
            const Color(lampGlowColour).withValues(alpha: glow * breath),
            const Color(lampGlowColour).withValues(alpha: 0),
          ]),
      )
      ..restore();
  }
  // The shadows of the walls, fading away from the wall, as dark as the
  // square's shade asks.
  final width = cell * shadowShare;
  for (final (i, side) in light.shadows) {
    final x = c.cells[i];
    if (x.grid != gridIndex) continue;
    final depth = levelOf(x.area).shadow;
    if (depth == 0) continue;
    final r = rectOf(x.row, x.col);
    final strip = side == Side.north
        ? Rect.fromLTWH(r.left, r.top, r.width, width)
        : Rect.fromLTWH(r.left, r.top, width, r.height);
    final from = side == Side.north ? strip.topCenter : strip.centerLeft;
    final to = side == Side.north ? strip.bottomCenter : strip.centerRight;
    canvas.drawRect(
      strip,
      Paint()
        ..shader = ui.Gradient.linear(from, to, <Color>[
          Color.fromRGBO(0, 0, 0, depth),
          const Color(0x00000000),
        ]),
    );
  }
}
