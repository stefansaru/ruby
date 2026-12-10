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
import '../engine/model.dart';
import '../engine/objects.dart';

/// How much of the light an indoor square loses: a black layer this
/// opaque. Mild on purpose: a lesson dims by about half what it does not
/// light, and a hint's struck marks are faint; a strong dim would read as
/// "ruled out". The owner's figure (2026-12-10).
const double indoorDim = 0.15;

/// The width of a wall's shadow, in squares, and how dark it is at the
/// wall (it fades to nothing across its width). Light from the top left,
/// the convention of the heads and the objects, whose shadows fall down
/// and right: the shadow lies under a wall above and right of a wall on
/// the left.
const double shadowShare = 0.07;
const double shadowDepth = 0.28;

/// How far a light reaches, in squares from the middle of its object, and
/// how warm it is at the middle (a cream disc this opaque over the lifted
/// dim, fading to nothing at its reach).
const double lightReach = 1.6;
const double lightGlow = 0.22;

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

/// The light of one case: the squares indoors, the wall shadows on them
/// and the lights among its objects.
class GridLight {
  GridLight._(this.indoor, this.shadows, this.lights);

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
    return GridLight._(indoor, shadows, lights);
  }

  /// The squares (by index) that lie in a room indoors.
  final Set<int> indoor;

  /// Every wall shadow: the indoor square it falls on, and the side of that
  /// square the wall is on ([Side.north]: the shadow lies along its top;
  /// [Side.west]: along its left). The grid's outline is a wall too.
  final List<(int, Side)> shadows;

  /// The squares of every light indoors, one list per object.
  final List<List<int>> lights;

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
/// 2026-12-10: "the indoor rooms should be shaded", "15% dim, shadows
/// indoors only"): every square indoors under a dark layer ([indoorDim]),
/// lifted round each light in a disc that fades out at [lightReach]; a warm
/// glow over the lifted part; then a shadow strip along the top of an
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
  final indoors = Path();
  final squares = <Rect>[];
  for (final i in light.indoor) {
    final x = c.cells[i];
    if (x.grid != gridIndex) continue;
    final r = rectOf(x.row, x.col);
    indoors.addRect(r);
    squares.add(r);
  }
  if (squares.isEmpty) return;
  final lamps = <(Offset, double)>[];
  for (final group in light.lights) {
    var box = Rect.zero;
    for (final i in group) {
      final x = c.cells[i];
      if (x.grid != gridIndex) continue;
      final r = rectOf(x.row, x.col);
      box = box.isEmpty ? r : box.expandToInclude(r);
    }
    if (!box.isEmpty) lamps.add((box.center, cell * lightReach));
  }
  // The dim, square by square (a tab is a path: nothing else is), in a
  // layer of its own so that a light can take it away.
  canvas.saveLayer(board, Paint());
  final dim = Paint()..color = const Color.fromRGBO(0, 0, 0, indoorDim);
  for (final r in squares) {
    canvas.drawRect(r, dim);
  }
  for (final (centre, reach) in lamps) {
    canvas.drawCircle(
      centre,
      reach,
      Paint()
        ..blendMode = BlendMode.dstOut
        ..shader = ui.Gradient.radial(centre, reach, const <Color>[
          Color(0xFFFFFFFF),
          Color(0x00FFFFFF),
        ]),
    );
  }
  canvas.restore();
  // The glow of the lights, warm, on the squares indoors only.
  if (lamps.isNotEmpty) {
    canvas
      ..save()
      ..clipPath(indoors);
    for (final (centre, reach) in lamps) {
      canvas.drawCircle(
        centre,
        reach,
        Paint()
          ..shader = ui.Gradient.radial(centre, reach, <Color>[
            const Color(0xFFFFE6A8).withValues(alpha: lightGlow),
            const Color(0x00FFE6A8),
          ]),
      );
    }
    canvas.restore();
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
