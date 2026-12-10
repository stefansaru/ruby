/// How a scene lays its areas on a grid (GEN-089; `Layout` in
/// lib/data/layout.dart). `drawScene` (gen_scene.dart) calls one of these to
/// fill the grid; everything after (sizes, the home room order, objects,
/// people) is the same whatever the plan. The doors of a place with a plan
/// are a plan too ([planDoors], GEN-091).
///
/// Pure Dart, no Flutter, no `dart:io`; every random call goes through the
/// `Random` handed in, in a fixed order, so a seed draws the same scene
/// (GEN-004).
library;

import 'dart:math';

import '../data/layout.dart';
import '../data/settings.dart' show AreaSpec, waterRooms;
import '../engine/model.dart';

/// The four neighbours of a square, above, below, left, right.
const List<(int, int)> steps = <(int, int)>[(-1, 0), (1, 0), (0, -1), (0, 1)];

/// Grows the seeded areas of [areaOf] square by square until every square
/// the grid has ([has]) belongs to one: each turn one free square beside
/// an area is drawn at random, among all such (square, area) pairs, and
/// joins that area. The growth every place had until the night of
/// 2026-12-10 (GEN-089: a place with no plan grows as before, with the same
/// random calls in the same order). [filled] says how many squares are
/// taken already (the seeds). False when a free square touches no area:
/// the grid's cut corners split it.
bool growBlobs({
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required int count,
  required int filled,
  required Random rnd,
}) {
  final rows = areaOf.length;
  final cols = rows == 0 ? 0 : areaOf.first.length;
  while (filled < count) {
    final frontier = <(int, int, int)>[];
    for (var r = 0; r < rows; r++) {
      for (var k = 0; k < cols; k++) {
        if (!has[r][k] || areaOf[r][k] >= 0) continue;
        for (final (dr, dc) in steps) {
          final rr = r + dr;
          final kk = k + dc;
          if (rr < 0 || kk < 0 || rr >= rows || kk >= cols) continue;
          if (areaOf[rr][kk] >= 0) frontier.add((r, k, areaOf[rr][kk]));
        }
      }
    }
    if (frontier.isEmpty) return false; // The cut split the grid.
    final (r, k, a) = frontier[rnd.nextInt(frontier.length)];
    areaOf[r][k] = a;
    filled++;
  }
  return true;
}

/// Shares [total] out over [weights] (largest remainder), each share at
/// least [least]; null when [total] is too small for that.
List<int>? apportion(List<int> weights, int total, {int least = 1}) {
  final n = weights.length;
  if (n == 0 || total < n * least) return null;
  final sum = weights.fold<int>(0, (int s, int w) => s + (w < 1 ? 1 : w));
  final spare = total - n * least;
  final exact = <double>[
    for (final w in weights) spare * (w < 1 ? 1 : w) / sum,
  ];
  final shares = <int>[for (final x in exact) least + x.floor()];
  var left = total - shares.fold<int>(0, (int s, int x) => s + x);
  // The largest remainders first; ties by place.
  final order = List<int>.generate(n, (int i) => i)
    ..sort((int a, int b) {
      final d = (exact[b] - exact[b].floor()).compareTo(
        exact[a] - exact[a].floor(),
      );
      return d != 0 ? d : a.compareTo(b);
    });
  for (var i = 0; left > 0; i = (i + 1) % n) {
    shares[order[i]]++;
    left--;
  }
  return shares;
}

/// Lays the areas of a [House] place on one grid (GEN-090): the area
/// outdoors as a band along one side, the spine (when drawn) as a line
/// one square wide along the longer axis of what is left, and the rooms
/// as rectangles on its two sides, cut by weight; without a spine the
/// rooms stand side by side. [pool] is the areas this grid may take, in
/// the order the scene would take them; the first [wanted] are drawn, the
/// spine swapped in for the last room indoors when the pool lists it and
/// the grid has room for one. Fills [areaOf] with indices from [first]
/// and returns the specs in that order; null when the plan does not fit
/// (the caller draws again).
///
/// Random calls, in order: the band's side (when an area outdoors is
/// drawn), the spine's line (when a spine is drawn), the side of the spine
/// the first room takes. Nothing else is random: the sizes follow the
/// weights.
List<AreaSpec>? layoutHouse({
  required House plan,
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required List<AreaSpec> pool,
  required int wanted,
  required int first,
  required Random rnd,
}) {
  final rows = areaOf.length;
  final cols = rows == 0 ? 0 : areaOf.first.length;
  if (pool.length < wanted || wanted < 1) return null;
  final chosen = pool.take(wanted).toList();
  // The spine joins the rooms when the place lists it and the grid has
  // room for a corridor with rooms on both sides.
  final spineIndex = pool.indexWhere((AreaSpec s) => s.name == plan.spine);
  if (spineIndex >= wanted && wanted >= 3 && min(rows, cols) >= 5) {
    final out = chosen.lastIndexWhere(
      (AreaSpec s) => s.indoor && s.name != plan.spine,
    );
    if (out >= 0) chosen[out] = pool[spineIndex];
  }
  final outdoor = <AreaSpec>[
    for (final s in chosen)
      if (!s.indoor) s,
  ];
  final spine = chosen.where((AreaSpec s) => s.name == plan.spine).toList();
  final rooms = <AreaSpec>[
    for (final s in chosen)
      if (s.indoor && s.name != plan.spine) s,
  ];
  // The order the areas take their indices: outdoors, spine, rooms.
  final order = <AreaSpec>[...outdoor, ...spine, ...rooms];
  int indexOf(AreaSpec s) => first + order.indexOf(s);
  bool open(int r, int k) =>
      r >= 0 && k >= 0 && r < rows && k < cols && has[r][k];

  // The band of the outdoors along one side: the side with the most cut
  // squares on an irregular grid (so the cuts fall in the garden), else a
  // side drawn at random.
  var r0 = 0, r1 = rows - 1, k0 = 0, k1 = cols - 1;
  if (outdoor.isNotEmpty) {
    int cut(int side) {
      var n = 0;
      switch (side) {
        case 0:
          for (var k = 0; k < cols; k++) {
            if (!has[0][k]) n++;
          }
        case 1:
          for (var k = 0; k < cols; k++) {
            if (!has[rows - 1][k]) n++;
          }
        case 2:
          for (var r = 0; r < rows; r++) {
            if (!has[r][0]) n++;
          }
        default:
          for (var r = 0; r < rows; r++) {
            if (!has[r][cols - 1]) n++;
          }
      }
      return n;
    }

    var side = rnd.nextInt(4);
    final cuts = <int>[for (var s = 0; s < 4; s++) cut(s)];
    final most = cuts.reduce(max);
    if (most > 0) side = cuts.indexOf(most);
    final depth = min(rows, cols) >= 9 ? 2 : 1;
    final band = <(int, int)>[];
    switch (side) {
      case 0:
        r0 = depth;
        for (var r = 0; r < depth; r++) {
          for (var k = 0; k < cols; k++) {
            if (open(r, k)) band.add((r, k));
          }
        }
      case 1:
        r1 = rows - 1 - depth;
        for (var r = rows - depth; r < rows; r++) {
          for (var k = 0; k < cols; k++) {
            if (open(r, k)) band.add((r, k));
          }
        }
      case 2:
        k0 = depth;
        for (var r = 0; r < rows; r++) {
          for (var k = 0; k < depth; k++) {
            if (open(r, k)) band.add((r, k));
          }
        }
      default:
        k1 = cols - 1 - depth;
        for (var r = 0; r < rows; r++) {
          for (var k = cols - depth; k < cols; k++) {
            if (open(r, k)) band.add((r, k));
          }
        }
    }
    // Several areas outdoors share the band along its length.
    final shares = apportion(
      <int>[for (final _ in outdoor) 1],
      band.length,
      least: 2,
    );
    if (shares == null) return null;
    var at = 0;
    for (var i = 0; i < outdoor.length; i++) {
      for (var j = 0; j < shares[i]; j++) {
        final (r, k) = band[at++];
        areaOf[r][k] = indexOf(outdoor[i]);
      }
    }
  }
  final height = r1 - r0 + 1;
  final width = k1 - k0 + 1;
  if (height < 1 || width < 1 || rooms.isEmpty && spine.isEmpty) {
    return null;
  }
  // The box's longer axis runs along the spine: `along` squares long,
  // `across` squares deep.
  final alongRows = width >= height; // The spine lies left to right.
  final along = alongRows ? width : height;
  final across = alongRows ? height : width;
  void put(int a, int l, AreaSpec s) {
    // (l along, a across) to a square of the box.
    final r = alongRows ? r0 + a : r0 + l;
    final k = alongRows ? k0 + l : k0 + a;
    if (open(r, k)) areaOf[r][k] = indexOf(s);
  }

  int weightOf(AreaSpec s) => max(plan.weights[s.name] ?? 1, 1);

  // A strip of rooms side by side along the box: `from` to `to` across,
  // the whole length along, cut by weight. False when a room would be
  // thinner than a square.
  bool strip(List<AreaSpec> who, int from, int to) {
    if (who.isEmpty) return true;
    final shares = apportion(<int>[for (final s in who) weightOf(s)], along);
    if (shares == null) return false;
    final depth = to - from + 1;
    // A capped room gives its spare length to its neighbour (a garage for
    // one car): the room stays a rectangle, the neighbour grows.
    for (var i = 0; i < who.length; i++) {
      final cap = plan.caps[who[i].name];
      if (cap == null) continue;
      final most = max(cap ~/ depth, 1);
      if (shares[i] > most && who.length > 1) {
        final spare = shares[i] - most;
        shares[i] = most;
        shares[i + 1 < who.length ? i + 1 : i - 1] += spare;
      }
    }
    var l = 0;
    for (var i = 0; i < who.length; i++) {
      for (var j = 0; j < shares[i]; j++, l++) {
        for (var a = from; a <= to; a++) {
          put(a, l, who[i]);
        }
      }
    }
    return true;
  }

  // Every area must have taken a square (a room may lose all of its
  // squares to a cut corner); the sizes are judged after, by the caller.
  List<AreaSpec>? done() {
    final counts = List<int>.filled(order.length, 0);
    for (final row in areaOf) {
      for (final a in row) {
        if (a >= first && a < first + order.length) counts[a - first]++;
      }
    }
    return counts.every((int n) => n > 0) ? order : null;
  }

  if (spine.isEmpty || across < 3 || rooms.length < 2) {
    // No corridor: the rooms (and a spine drawn on a grid too small for a
    // corridor, or with one room only to join) side by side across the
    // whole box.
    return strip(<AreaSpec>[...spine, ...rooms], 0, across - 1) ? done() : null;
  }
  // The spine's line: an interior line leaving two squares each side
  // where the box allows, one otherwise.
  final lines = <int>[
    if (across >= 5)
      for (var a = 2; a <= across - 3; a++) a
    else
      for (var a = 1; a <= across - 2; a++) a,
  ];
  final line = lines[rnd.nextInt(lines.length)];
  for (var l = 0; l < along; l++) {
    put(line, l, spine.single);
  }
  // The rooms on the two sides: the deeper side takes the first and the
  // larger share; which side is "first" is drawn.
  final sides = <(int, int)>[(0, line - 1), (line + 1, across - 1)];
  final deeper = (sides[1].$2 - sides[1].$1) > (sides[0].$2 - sides[0].$1)
      ? 1
      : 0;
  final flip = rnd.nextInt(2) == 1;
  final byWeight = List<AreaSpec>.of(rooms)
    ..sort((AreaSpec a, AreaSpec b) => weightOf(b).compareTo(weightOf(a)));
  final sideA = <AreaSpec>[];
  final sideB = <AreaSpec>[];
  for (var i = 0; i < byWeight.length; i++) {
    (i.isEven ? sideA : sideB).add(byWeight[i]);
  }
  // The heaviest rooms go to the deeper side; the draw decides the order
  // of the rooms within each side.
  final heavy = deeper == 0 ? sides[0] : sides[1];
  final light = deeper == 0 ? sides[1] : sides[0];
  if (flip) {
    sideA.setAll(0, sideA.reversed.toList());
    sideB.setAll(0, sideB.reversed.toList());
  }
  if (!strip(sideA, heavy.$1, heavy.$2)) return null;
  if (!strip(sideB, light.$1, light.$2)) return null;
  return done();
}

/// The doors of a grid as a plan (GEN-091): a tree of doors from the
/// spine (or the first room indoors) to every room indoors of the grid,
/// one door from the building to the outdoors when the grid has an area
/// outdoors that is not water, and no door onto a square that holds an
/// object on either side. Returns the doors from the indoor side's
/// square; null when a room cannot be joined through a bare-floor wall
/// (the caller draws the scene again). [indoor] says, per area, whether
/// it is a room indoors; [spine] names the spine area, if any.
///
/// Random calls: one per door, the piece of wall among the bare ones.
List<Opening>? planDoors(
  CaseDef c,
  int gridIndex,
  List<bool> indoor,
  String? spine,
  Random rnd,
) {
  final areas = <int>{
    for (final x in c.cells)
      if (x.grid == gridIndex) x.area,
  };
  final inside = <int>[
    for (final a in areas)
      if (indoor[a]) a,
  ];
  if (inside.isEmpty) return const <Opening>[];
  // The bare pieces of wall between two areas: (from square, side).
  final pieces = <(int, int), List<(int, Side)>>{};
  for (final x in c.cells) {
    if (x.grid != gridIndex || x.kind >= 0) continue;
    for (final side in Side.values) {
      final n = c.neighbor(x.index, side);
      if (n < 0) continue;
      final y = c.cells[n];
      if (y.area == x.area || y.kind >= 0) continue;
      pieces.putIfAbsent((x.area, y.area), () => <(int, Side)>[]).add((
        x.index,
        side,
      ));
    }
  }
  Opening? door(int a, int b) {
    final list = pieces[(a, b)];
    if (list == null || list.isEmpty) return null;
    final (cell, side) = list[rnd.nextInt(list.length)];
    return Opening(cell, side, isDoor: true);
  }

  final doors = <Opening>[];
  final root = inside.firstWhere(
    (int a) => c.areas[a].name == spine,
    orElse: () => inside.first,
  );
  final joined = <int>[root];
  final waiting = <int>[
    for (final a in inside)
      if (a != root) a,
  ];
  while (waiting.isNotEmpty) {
    // The next room: one that shares a bare wall with the spine first,
    // else with any room joined already.
    var found = false;
    for (final from in <int>[root, ...joined.where((int a) => a != root)]) {
      for (final a in waiting) {
        final d = door(a, from);
        if (d == null) continue;
        doors.add(d);
        joined.add(a);
        waiting.remove(a);
        found = true;
        break;
      }
      if (found) break;
    }
    if (!found) return null;
  }
  // One door to the outdoors: from the spine when it touches the open
  // air, else from the room with the longest bare wall to it.
  final outside = <int>[
    for (final a in areas)
      if (!indoor[a] && !waterRooms.contains(c.areas[a].name)) a,
  ];
  if (outside.isNotEmpty) {
    int wall(int a) =>
        outside.fold(0, (int n, int o) => n + (pieces[(a, o)]?.length ?? 0));
    var from = root;
    if (c.areas[root].name != spine || wall(root) == 0) {
      from = inside.reduce((int a, int b) => wall(a) >= wall(b) ? a : b);
    }
    if (wall(from) == 0) return null;
    final to = outside.reduce(
      (int a, int b) =>
          (pieces[(from, a)]?.length ?? 0) >= (pieces[(from, b)]?.length ?? 0)
          ? a
          : b,
    );
    final d = door(from, to);
    if (d == null) return null;
    doors.add(d);
  }
  return doors;
}
