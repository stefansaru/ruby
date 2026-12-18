/// The borders planner (docs/Borders.md): which border stands on each edge
/// between two squares of different areas of one grid, on whose side, and
/// what door or window is in it. Pure Dart, no Flutter: the painter
/// (`border_paint.dart`) lays the pieces it names; the tests read it.
///
/// *Why:* the owner, 2026-12-12: "let's think of ways to draw borders
/// without using the black lines"; the rulings R1 to R6 of the same day
/// (docs/Borders.md, top); built 2026-12-13.
///
/// The rules (docs/Borders.md 1 and 3):
///
/// - Every edge between two areas gets a decision. On the grid's outline
///   and beside a missing square a room has its outer wall (owner,
///   2026-12-13, R6 amended); nothing is drawn there for the outdoors (R6,
///   [BorderKind.outer]).
/// - A room owns its walls ([BorderKind.wall]): against anything but a room
///   the whole wall stands inside it, the top wall a cap and a see-through
///   face hanging into the room ([WallPart.face]), the bottom wall a low lip
///   ([WallPart.lip]), the side walls a cap ([WallPart.side]). Between two
///   rooms the cap is on the line, the face in the lower room; between two
///   buildings the cap is split in the two materials.
/// - A train car's shell is the station's ([BorderKind.car], GEN-100); a
///   room beside a car keeps its own wall.
/// - Between two outdoor or half-open areas: a low edge ([BorderKind.low],
///   at most 16 px tall) on its owner's side, a soft blend of the two
///   grounds on the lower or wetter side ([BorderKind.blend], R1), or, on
///   one ground, the second area a shade apart ([BorderKind.shade]; owner,
///   2026-12-12, Q3 "b Slightly different shade").
/// - An open door is a gap in its wall, a closed door is drawn in it, a
///   window is an opening with a sill (R2; owner, Q2 "b Opening with a
///   sill"; no sunlight on the floor since 2026-12-13).
library;

import '../data/borders.dart';
import '../data/christmas.dart' show floorOf;
import '../engine/model.dart';

/// What stands on an edge.
enum BorderKind {
  /// The grid's outline or the side of a missing square, beside the
  /// outdoors: nothing (R6; a room has its wall there, [wall]).
  outer,

  /// A room's tall wall.
  wall,

  /// A train car's shell or the coupler between two cars, drawn by the
  /// station (GEN-100).
  car,

  /// A low edge: a fence, hedge, kerb, rail (a strip of
  /// `assets/art/borders/`).
  low,

  /// A soft blend of the two grounds (R1).
  blend,

  /// Two areas on one ground: no line; one of them a shade apart (Q3).
  shade,
}

/// Which part of a room's wall.
enum WallPart {
  /// The top wall of the room below the line: a cap and a see-through face
  /// hanging into it over the floor of the area behind (R2, R4).
  face,

  /// The bottom wall of the room above the line: a solid low lip inside it.
  lip,

  /// A wall down the board: a cap.
  side,
}

/// How a soft blend looks.
enum BlendStyle {
  /// The giver's ground spills over the line in a ragged fringe (grass over
  /// sand, path or soil).
  fringe,

  /// A bank of the land and a line of foam on the water.
  shore,

  /// A raised lip of snow and its blue shadow on the ice.
  bank,
}

/// How tall a low edge may stand, in art pixels at 64 a square (docs/
/// Borders.md 1: so that it hides no head).
const int lowEdgeMost = 16;

/// The decision on one edge.
class EdgeBorder {
  const EdgeBorder({
    required this.cell,
    required this.side,
    required this.other,
    required this.kind,
    this.owner = -1,
    this.part,
    this.material,
    this.material2,
    this.strip,
    this.blend,
    this.opening,
    this.inside = false,
  });

  /// The square on one side of the edge (the north or west one between two
  /// squares; the square inside for the outline) and the side of it the
  /// edge is on.
  final int cell;
  final Side side;

  /// The square across, or -1 on the outline.
  final int other;

  final BorderKind kind;

  /// The square on whose side the border stands, or -1 when it stands on
  /// the line (an inner wall's cap, a party wall).
  final int owner;

  /// For a wall: which part.
  final WallPart? part;

  /// For a wall: its material (the prefix of its pieces), the owner's; on
  /// the line, the west or north room's.
  final String? material;

  /// For a party wall on the line: the other room's material (the east or
  /// south half of the cap).
  final String? material2;

  /// For a low edge: its strip (`assets/art/borders/<strip>_row`, `_col`).
  final String? strip;

  /// For a blend: its look; the giver is the square across from [owner].
  final BlendStyle? blend;

  /// The door or window in this edge, if any.
  final Opening? opening;

  /// For a wall against anything but a room: the whole wall inside its
  /// room (the cap does not reach over the line).
  final bool inside;

  /// The square across from [owner] (for a blend: whose ground spills).
  int get giver => owner == cell ? other : cell;

  /// Whether the edge runs across the board (a north or south side).
  bool get across => side == Side.north || side == Side.south;

  /// Whether the edge is on the grid's outline (or beside a missing square).
  bool get onOutline => other < 0;

  /// An open door: a gap in the wall, nothing drawn (R2).
  bool get isGap => opening != null && opening!.isDoor && !opening!.closed;
}

/// The plan of one grid: a decision for every edge of its squares.
class BorderPlan {
  BorderPlan._(this.edges, this.shaded, this.classes);

  /// Every edge of the grid's squares once: between two squares of
  /// different areas, and on the outline.
  final List<EdgeBorder> edges;

  /// The areas (by index) drawn a shade apart from a neighbour on the same
  /// ground (Q3).
  final Set<int> shaded;

  /// The class of each area of the case, by index.
  final List<AreaClass> classes;

  static final Expando<Map<int, BorderPlan>> _made =
      Expando<Map<int, BorderPlan>>();

  /// The plan of grid [gridIndex] of [c], made on the first ask and kept
  /// with the case. The windows of [hidden] (a window seat's own, drawn
  /// with the seat; the same on every ask for one case) are left out.
  static BorderPlan of(
    CaseDef c,
    int gridIndex, {
    Set<(int, Side)> hidden = const <(int, Side)>{},
  }) => (_made[c] ??= <int, BorderPlan>{})[gridIndex] ??= make(
    c,
    gridIndex,
    hidden: hidden,
  );

  /// The plan, made afresh.
  static BorderPlan make(
    CaseDef c,
    int gridIndex, {
    Set<(int, Side)> hidden = const <(int, Side)>{},
  }) {
    final classes = <AreaClass>[
      for (final a in c.areas) areaClassOf(c.setting, a.name),
    ];
    final floors = <String?>[
      for (final a in c.areas) floorOf(a.name, c.setting),
    ];
    String building(int area) =>
        buildingOf(c.setting, c.areas[area].name, classes[area]);
    Opening? openingOf(int cell, Side side) {
      final o = c.openingAt(cell, side);
      if (o == null) return null;
      if (!o.isDoor && hidden.contains((o.cell, o.side))) return null;
      return o;
    }

    final edges = <EdgeBorder>[];
    final sameGround = <(int, int)>{};
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      for (final side in Side.values) {
        final n = c.neighbor(x.index, side);
        if (n < 0) {
          final k = classes[x.area];
          // A room at the board's edge has its outer wall there, as its
          // other outer walls (owner, 2026-12-13, on the walls build r2:
          // "There should be walls on the edges of the grid", rooms only);
          // the outdoors stays open to the edge (R6).
          final room = k.isRoom && k != AreaClass.car;
          edges.add(
            EdgeBorder(
              cell: x.index,
              side: side,
              other: -1,
              kind: room ? BorderKind.wall : BorderKind.outer,
              owner: room ? x.index : -1,
              part: !room
                  ? null
                  : switch (side) {
                      Side.north => WallPart.face,
                      Side.south => WallPart.lip,
                      Side.east || Side.west => WallPart.side,
                    },
              material: room ? wallMaterial(k) : null,
              inside: room,
              opening: openingOf(x.index, side),
            ),
          );
          continue;
        }
        // Each inner edge once, from its north or west square.
        if (side != Side.east && side != Side.south) continue;
        final y = c.cells[n];
        if (y.area == x.area) continue;
        final edge = decide(
          x.index,
          side,
          n,
          classes[x.area],
          classes[y.area],
          floors[x.area],
          floors[y.area],
          sameBuilding: building(x.area) == building(y.area),
          opening: openingOf(x.index, side),
          summitA: c.areas[x.area].name == summitArea,
          summitB: c.areas[y.area].name == summitArea,
        );
        // Still a shade apart behind a bush line on one grass ground.
        if (edge.kind == BorderKind.shade ||
            edge.kind == BorderKind.low &&
                floors[x.area] != null &&
                floors[x.area] == floors[y.area]) {
          sameGround.add((
            x.area < y.area ? x.area : y.area,
            x.area < y.area ? y.area : x.area,
          ));
        }
        edges.add(edge);
      }
    }
    return BorderPlan._(edges, shadeApart(sameGround), classes);
  }

  /// The decision on the edge on [side] (east or south) of square [a],
  /// with square [b] across: their classes [ka], [kb] and floors [fa],
  /// [fb] (docs/Borders.md 3).
  static EdgeBorder decide(
    int a,
    Side side,
    int b,
    AreaClass ka,
    AreaClass kb,
    String? fa,
    String? fb, {
    bool sameBuilding = false,
    Opening? opening,
    bool summitA = false,
    bool summitB = false,
  }) {
    final across = side == Side.south;
    EdgeBorder make(
      BorderKind kind, {
      int owner = -1,
      WallPart? part,
      String? material,
      String? material2,
      String? strip,
      BlendStyle? blend,
      bool inside = false,
    }) => EdgeBorder(
      cell: a,
      side: side,
      other: b,
      kind: kind,
      owner: owner,
      part: part,
      material: material,
      material2: material2,
      strip: strip,
      blend: blend,
      opening: opening,
      inside: inside,
    );

    if (ka == AreaClass.car || kb == AreaClass.car) {
      final other = ka == AreaClass.car ? kb : ka;
      if (!other.isRoom || other == AreaClass.car) {
        return make(BorderKind.car);
      }
      // A room of the station's building against a car: its own wall,
      // inside it, the car's shell in front (owner, 2026-12-13, 14.jpeg:
      // "the separator walls between Baggage Room and Platform 1, and
      // Parcels Office and Platform 2 are not visible"; until then the car
      // drew that edge alone and the room had no wall there).
      final room = ka == AreaClass.car ? b : a;
      return make(
        BorderKind.wall,
        owner: room,
        part: !across
            ? WallPart.side
            : (room == b ? WallPart.face : WallPart.lip),
        material: wallMaterial(other),
        inside: true,
      );
    }
    if (ka.isRoom || kb.isRoom) {
      final ma = wallMaterial(ka);
      final mb = wallMaterial(kb);
      if (ka.isRoom && kb.isRoom) {
        // Two rooms: the cap on the line; across the board the face hangs
        // into the lower room (b, the south one).
        return make(
          BorderKind.wall,
          owner: across ? b : -1,
          part: across ? WallPart.face : WallPart.side,
          material: across ? mb : ma,
          material2: sameBuilding ? null : (across ? ma : mb),
        );
      }
      final room = ka.isRoom ? a : b;
      final material = ka.isRoom ? ma : mb;
      return make(
        BorderKind.wall,
        owner: room,
        part: !across
            ? WallPart.side
            : (room == b ? WallPart.face : WallPart.lip),
        material: material,
        inside: true,
      );
    }
    // The Summit of a ski resort against the other snow areas (the Piste,
    // the Car Park): a rope on small orange posts, as the Piste's poles
    // (owner, 2026-12-14, input/ski_chairs_summit.png).
    if (summitA != summitB) {
      return make(
        BorderKind.low,
        owner: summitA ? a : b,
        strip: 'marker_poles',
      );
    }
    // Two areas on one grass ground (the Campsite and the Field, a Lawn
    // and a Garden): the low bush line parts them, as round the Woods,
    // the second still a shade apart (owner, 2026-12-13 23:35,
    // input/grass_bushline.png: "Between adjacent grassy areas we should use
    // the grassy bush"; open, only a shade apart, until then).
    if (fa != null && fa == fb && grassFloors.contains(fa)) {
      return make(BorderKind.low, owner: a, strip: 'bush_line');
    }
    if (fa != null && fa == fb) {
      return make(BorderKind.shade);
    }
    final rule = outdoorRule(ka, kb, fa, fb);
    final owner = rule.ownerIsFirst ? a : b;
    if (rule.strip != null) {
      return make(BorderKind.low, owner: owner, strip: rule.strip);
    }
    return make(BorderKind.blend, owner: owner, blend: rule.blend);
  }

  /// The areas to draw a shade apart so that no two neighbours on one
  /// ground ([pairs], each (lower index, higher index)) look the same: two
  /// colours, given in the order of the areas (the first of each group
  /// plain).
  static Set<int> shadeApart(Set<(int, int)> pairs) {
    final next = <int, Set<int>>{};
    for (final (p, q) in pairs) {
      (next[p] ??= <int>{}).add(q);
      (next[q] ??= <int>{}).add(p);
    }
    final colour = <int, bool>{};
    final order = next.keys.toList()..sort();
    for (final start in order) {
      if (colour.containsKey(start)) continue;
      colour[start] = false;
      final queue = <int>[start];
      while (queue.isNotEmpty) {
        final p = queue.removeAt(0);
        for (final q in (next[p]!.toList()..sort())) {
          if (colour.containsKey(q)) continue;
          colour[q] = !colour[p]!;
          queue.add(q);
        }
      }
    }
    return <int>{
      for (final MapEntry(key: area, value: shaded) in colour.entries)
        if (shaded) area,
    };
  }
}

/// The ski resort's top area, roped off from the rest (`marker_poles`).
const String summitArea = 'Summit';

/// The grass grounds: two areas on one of them are parted by the low bush
/// line (owner, 2026-12-13 23:35), not left open.
const Set<String> grassFloors = <String>{'grass', 'meadow'};

/// What an outdoor pair gets: a strip on one side, or a blend on one side.
typedef OutdoorRule = ({String? strip, BlendStyle? blend, bool ownerIsFirst});

/// How low or wet a ground is: a blend lies on the lower or wetter side
/// (docs/Borders.md 1: sand under grass, water under any land, path under
/// grass, ice under snow).
int _lowness(AreaClass k) => switch (k) {
  AreaClass.water => 0,
  AreaClass.ice => 1,
  AreaClass.sand => 2,
  AreaClass.soil => 3,
  AreaClass.path || AreaClass.snowPath => 4,
  AreaClass.street || AreaClass.platform => 5,
  AreaClass.meadow => 6,
  AreaClass.grass => 7,
  AreaClass.snow => 7,
  AreaClass.rock => 8,
  AreaClass.forest || AreaClass.snowForest => 9,
  _ => 5,
};

/// The rule of the pair (docs/Borders.md 3) for two areas outdoors or half
/// open, of classes [a] and [b] on different floors [fa], [fb].
OutdoorRule outdoorRule(AreaClass a, AreaClass b, String? fa, String? fb) {
  OutdoorRule strip(String name, AreaClass owner) =>
      (strip: name, blend: null, ownerIsFirst: a == owner);
  OutdoorRule blend(BlendStyle style, AreaClass owner) =>
      (strip: null, blend: style, ownerIsFirst: a == owner);
  bool pair(AreaClass p, AreaClass q) => a == p && b == q || a == q && b == p;
  bool has(AreaClass k) => a == k || b == k;
  AreaClass otherThan(AreaClass k) => a == k ? b : a;
  const forests = <AreaClass>{AreaClass.forest, AreaClass.snowForest};

  // Half open first: each owns its low edge.
  if (has(AreaClass.deck)) {
    final other = otherThan(AreaClass.deck);
    if (other == AreaClass.deck) return strip('ship_rail', b);
    if (other == AreaClass.roof || other == AreaClass.street) {
      return strip('iron_railing', AreaClass.deck);
    }
    // The plank alone on every side, water and ice too: no piles anywhere
    // (owner, 2026-12-19, output/scratch/more122/pier_options.png: "B: no
    // piles anywhere", "no piles nowhere"; the piles showed only along the
    // water and stood on the rail). From 2026-12-13 to 2026-12-19 the piles
    // edged a deck against water or ice (`deck_edge`).
    return strip('deck_land_edge', AreaClass.deck);
  }
  if (has(AreaClass.yard)) {
    final yardSnowy = (a == AreaClass.yard ? fa : fb) == 'snow';
    final yardFarm = (a == AreaClass.yard ? fa : fb) == 'soil';
    return strip(
      yardSnowy
          ? 'snow_fence'
          : yardFarm
          ? 'post_rail_fence'
          : 'brick_yard_wall',
      AreaClass.yard,
    );
  }
  if (has(AreaClass.ice)) {
    final other = otherThan(AreaClass.ice);
    if (other == AreaClass.street || other == AreaClass.square) {
      return strip('rink_boards', AreaClass.ice);
    }
  }
  if (has(AreaClass.square)) {
    final other = otherThan(AreaClass.square);
    if (other == AreaClass.square) return strip('sett_band', b);
    if (other == AreaClass.street) return strip('bollards', AreaClass.square);
    if (other == AreaClass.water) return strip('quay_edge', AreaClass.square);
    return strip('kerb', AreaClass.square);
  }
  if (has(AreaClass.platform)) {
    final other = otherThan(AreaClass.platform);
    if (other == AreaClass.water) {
      return strip('quay_edge', AreaClass.platform);
    }
    return strip('station_railing', AreaClass.platform);
  }
  if (has(AreaClass.roof)) {
    return strip('gutter', AreaClass.roof);
  }
  // Forest edges: a bush line on the forest's side, but at the water.
  if ((forests.contains(a) || forests.contains(b)) && !has(AreaClass.water)) {
    final forest = forests.contains(a) ? a : b;
    final other = otherThan(forest);
    if (!forests.contains(other) && other != AreaClass.ice) {
      return strip(
        forest == AreaClass.snowForest ? 'snowy_bush_line' : 'bush_line',
        forest,
      );
    }
  }
  if (has(AreaClass.street)) {
    final other = otherThan(AreaClass.street);
    if (other == AreaClass.grass ||
        other == AreaClass.soil ||
        other == AreaClass.meadow) {
      return strip('picket_fence', other);
    }
    if (other == AreaClass.path || other == AreaClass.snowPath) {
      return strip('kerb', AreaClass.street);
    }
    if (other == AreaClass.water) return strip('quay_edge', AreaClass.street);
  }
  // The soft edges (R1): the water's shore, the ice's snowy bank, a fringe.
  if (has(AreaClass.water)) {
    return blend(BlendStyle.shore, AreaClass.water);
  }
  if (has(AreaClass.ice)) return blend(BlendStyle.bank, AreaClass.ice);
  final lower = _lowness(a) <= _lowness(b) ? a : b;
  if (pair(AreaClass.snow, AreaClass.snowPath)) {
    return blend(BlendStyle.fringe, AreaClass.snowPath);
  }
  return blend(BlendStyle.fringe, lower);
}
