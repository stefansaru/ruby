/// Where the perching critters land on the objects (owner, 2026-12-13
/// morning, on the phone: "Bird lands on top of square not on top of object
/// itself. Should define bird landing point coordinates on objects. An object
/// can have several bird landing points, for example a tree can allow bird to
/// land in it in several places"). The points are data next to the art,
/// `assets/art/perches.json` (written by `tool/make_perches.py`): by kind,
/// then by drawing (its variants, lies, corners and periods), each point in
/// the drawing's own art pixels from its top left, where the critter's foot
/// is. A critter that lands on an object picks one of that drawing's points
/// and sits exactly there; a kind with no points gets no landing.
/// docs/features/BoardLife.md, section 14.
library;

import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' show Offset;

import '../engine/model.dart';
import 'board_life.dart';
import 'board_objects.dart';

/// The perches of the drawings: by kind (`"tree"`), then by drawing key
/// (`"objects/tree_2"`, `"wide/hedge_ne1"`, `"vintage/objects/tree"`), the
/// points in the drawing's art pixels.
class Perches {
  Perches(Map<String, Map<String, List<Offset>>> byKind) : _byKind = byKind;

  /// No perch anywhere.
  Perches.none() : _byKind = const <String, Map<String, List<Offset>>>{};

  /// Read from the text of `assets/art/perches.json`; anything that does not
  /// read is left out (a kind or a point), never thrown.
  factory Perches.read(String text) {
    final out = <String, Map<String, List<Offset>>>{};
    final data = jsonDecode(text);
    final kinds = data is Map ? data['kinds'] : null;
    if (kinds is! Map) return Perches(out);
    for (final MapEntry(key: kind, value: drawings) in kinds.entries) {
      if (kind is! String || drawings is! Map) continue;
      final byDrawing = <String, List<Offset>>{};
      for (final MapEntry(key: key, value: points) in drawings.entries) {
        if (key is! String || points is! List) continue;
        final list = <Offset>[
          for (final p in points)
            if (p is List && p.length == 2 && p[0] is num && p[1] is num)
              Offset((p[0] as num).toDouble(), (p[1] as num).toDouble()),
        ];
        if (list.isNotEmpty) byDrawing[key] = list;
      }
      if (byDrawing.isNotEmpty) out[kind] = byDrawing;
    }
    return Perches(out);
  }

  final Map<String, Map<String, List<Offset>>> _byKind;

  /// The perches in use: those of the loaded art (`Art.load` sets it), null
  /// before the art is there, when the board keeps its first rule (the
  /// sparrow on a crown, the butterfly and the bee on a flowering plant).
  static Perches? Function() source = () => null;

  /// The kinds with a perch on at least one drawing.
  Iterable<String> get kinds => _byKind.keys;

  /// Whether [kind] has a perch on at least one drawing.
  bool has(String kind) => _byKind.containsKey(kind);

  /// The points of [kind] on its drawing [key]; a period's drawing without
  /// points of its own (`vintage/objects/tree`) takes the shared drawing's.
  /// Empty when there are none.
  List<Offset> of(String kind, String key) {
    final drawings = _byKind[kind];
    if (drawings == null) return const <Offset>[];
    final own = drawings[key];
    if (own != null) return own;
    final slash = key.indexOf('/');
    final shared =
        slash >= 0 && !key.startsWith('objects/') && !key.startsWith('wide/')
        ? drawings[key.substring(slash + 1)]
        : null;
    return shared ?? const <Offset>[];
  }
}

/// The critters that land on an object, when their visit is on an object's
/// square: on one of its perches, or not at all.
const Set<Critter> perchingCritters = <Critter>{
  Critter.sparrow,
  Critter.robin,
  Critter.parrot,
  Critter.owl,
  Critter.butterfly,
  Critter.bee,
};

/// Whether [critter] may come to an object of [kind] by the perches in use
/// ([Perches.source]): a sparrow (and the robin in its place) on any kind
/// with a perch; a butterfly or a bee on a flowering plant with one; the owl
/// on a crown with one. Without the perches loaded, the first rule: the
/// sparrow and the owl on a crown, the butterfly and the bee on a flower.
bool landsOn(Critter critter, String kind) {
  final perches = Perches.source();
  final firstRule = switch (critter) {
    Critter.butterfly || Critter.bee => flowerKinds.contains(kind),
    Critter.owl => crownKinds.contains(kind),
    _ => crownKinds.contains(kind),
  };
  if (perches == null) return firstRule;
  return switch (critter) {
    Critter.butterfly ||
    Critter.bee ||
    Critter.owl => firstRule && perches.has(kind),
    _ => perches.has(kind),
  };
}

/// The board point of the art pixel [px] of the drawing laid as [l] (its
/// turns and flips as `paintLayout` draws them).
Offset perchOnBoard(ObjectLayout l, Offset px) {
  final w = l.image.width.toDouble();
  final h = l.image.height.toDouble();
  var x = ((px.dx + 0.5) / w - 0.5) * l.size.width;
  var y = (px.dy / h - 0.5) * l.size.height;
  if (l.flipX) x = -x;
  if (l.flipY) y = -y;
  final a = l.turns * math.pi / 2;
  final (c, s) = (math.cos(a), math.sin(a));
  return l.centre + Offset(x * c - y * s, x * s + y * c);
}

/// The landing points, on the board, of the object on [square] of [c] as
/// [things] lays it (still), its drawing named by [keyOf]: those on the
/// board itself, never on its frame, its numbers or past its edge (the
/// grid's squares less half a wall); those over
/// [square]'s own column first, where it has any. Empty when the object's
/// drawing has none.
List<Offset> perchesOn(
  CaseDef c,
  BoardObjects things,
  Perches perches,
  String? Function(Object image) keyOf,
  int square,
) {
  final group = things.groups[square];
  if (group == null) return const <Offset>[];
  // Laid still: a frame of its sway or flicker may be made by code and
  // have no key; its perches are the drawing's.
  final l = things.layout(group);
  if (l == null) return const <Offset>[];
  final key = keyOf(l.image);
  if (key == null) return const <Offset>[];
  final kind = c.kinds[c.cells[group.first].kind].name;
  final g = things.g;
  final x = c.cells[square];
  final grid = c.grids[x.grid];
  final inside = g
      .rectOf(0, 0)
      .expandToInclude(g.rectOf(grid.rows - 1, grid.cols - 1))
      .deflate(g.cell * things.wallShare / 2 + 1);
  final all = <Offset>[
    for (final p in perches.of(kind, key))
      if (inside.contains(perchOnBoard(l, p))) perchOnBoard(l, p),
  ];
  final rect = g.rectOf(x.row, x.col);
  final own = <Offset>[
    for (final p in all)
      if (p.dx >= rect.left && p.dx < rect.right) p,
  ];
  return own.isNotEmpty ? own : all;
}

/// The [PerchFinder] of a board: a perching critter whose visit is on an
/// object's square lands on one of [perchesOn]'s points, by its visit's
/// number, given as its foot in art pixels of 32 from its square's top left
/// (as a `CritterAt` foot); with none it does not come. Anything else, or a
/// visit on a free square, keeps its own way.
PerchFinder perchFinder(
  CaseDef c,
  BoardObjects things,
  Perches perches,
  String? Function(Object image) keyOf,
) {
  final g = things.g;
  return (int visit, LifeSpot spot) {
    if (!perchingCritters.contains(spot.kind)) return (skip: false, at: null);
    final x = c.cells[spot.square];
    if (x.kind < 0) return (skip: false, at: null);
    final points = perchesOn(c, things, perches, keyOf, spot.square);
    if (points.isEmpty) return (skip: true, at: null);
    final p = points[mix(visit + 1, spot.square) % points.length];
    final rect = g.rectOf(x.row, x.col);
    return (skip: false, at: (p - rect.topLeft) / (g.cell / gridArt));
  };
}
