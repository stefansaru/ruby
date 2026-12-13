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
import '../data/settings.dart'
    show AreaSpec, naturalRooms, waterRoomMin, waterRooms;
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
/// the grid's cut corners split it. [grow] names the areas that may grow
/// (every seeded area when it is not given).
bool growBlobs({
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required int count,
  required int filled,
  required Random rnd,
  Set<int>? grow,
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
          final a = areaOf[rr][kk];
          // Only the areas allowed to grow ([grow]; every area when it is
          // not given: a plan's water and rooms stand still).
          if (a >= 0 && (grow == null || grow.contains(a))) {
            frontier.add((r, k, a));
          }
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

/// Whether [squares] fill their bounding box (a rectangle) or all of it but
/// one rectangle in a corner (an L), the shapes a room of a plan may take
/// (GEN-090).
bool rectangleOrL(List<(int, int)> squares) {
  if (squares.isEmpty) return false;
  var r0 = squares.first.$1, r1 = r0, k0 = squares.first.$2, k1 = k0;
  for (final (r, k) in squares) {
    r0 = min(r0, r);
    r1 = max(r1, r);
    k0 = min(k0, k);
    k1 = max(k1, k);
  }
  final box = (r1 - r0 + 1) * (k1 - k0 + 1);
  if (squares.length == box) return true;
  final set = squares.toSet();
  final missing = <(int, int)>[
    for (var r = r0; r <= r1; r++)
      for (var k = k0; k <= k1; k++)
        if (!set.contains((r, k))) (r, k),
  ];
  var mr0 = missing.first.$1, mr1 = mr0, mk0 = missing.first.$2, mk1 = mk0;
  for (final (r, k) in missing) {
    mr0 = min(mr0, r);
    mr1 = max(mr1, r);
    mk0 = min(mk0, k);
    mk1 = max(mk1, k);
  }
  final full = missing.length == (mr1 - mr0 + 1) * (mk1 - mk0 + 1);
  final corner = (mr0 == r0 || mr1 == r1) && (mk0 == k0 || mk1 == k1);
  return full && corner;
}

/// How deep the band of the outdoors is on a house's grid (GEN-090): two
/// squares from nine a side, one below.
int houseBandDepth(int rows, int cols) => min(rows, cols) >= 9 ? 2 : 1;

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
/// A house with a band outdoors varies the plan round its spine (GEN-090 as
/// amended on 2026-12-11): the corridor through the middle, the spine along
/// an outer wall with the rooms beside it, or a room across the house at
/// one end.
///
/// Random calls, in order: the band's side (when an area outdoors is
/// drawn); when a corridor is drawn in a house with a band, the variant,
/// then the end room and its end (an end room) or the wall (the spine
/// along a wall); the spine's line, the side of the spine the first room
/// takes (the corridor). Nothing else is random: the sizes follow the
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
  // A town ([House.band] false) has no band: its areas outdoors stand
  // beside the street like the buildings.
  final outdoor = <AreaSpec>[
    for (final s in chosen)
      if (!s.indoor && plan.band) s,
  ];
  final spine = chosen.where((AreaSpec s) => s.name == plan.spine).toList();
  final rooms = <AreaSpec>[
    for (final s in chosen)
      if (s.name != plan.spine && (s.indoor || !plan.band)) s,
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
    final depth = houseBandDepth(rows, cols);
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
  // In a town the areas outdoors of a row stand at its ends, where they
  // reach the grid's edge (GEN-054); a third one in the middle cannot, and
  // the scene is drawn again.
  List<AreaSpec> ends(List<AreaSpec> who) {
    if (plan.band) return who;
    final out = who.where((AreaSpec s) => !s.indoor).toList();
    final inn = who.where((AreaSpec s) => s.indoor).toList();
    if (out.isEmpty) return who;
    return <AreaSpec>[out.first, ...inn, ...out.skip(1)];
  }

  // Whether a capped room alone in its strip must keep to its cap: in the
  // variants of the plan (GEN-090 as amended on 2026-12-11), not in the
  // corridor, where alone on its side it fills the strip.
  var keepCaps = false;

  // [l0] and [l1] bound the strip along the box (the whole length when not
  // given: an end room takes the rest, GEN-090 as amended on 2026-12-11).
  bool strip(List<AreaSpec> who, int from, int to, {int l0 = 0, int? l1}) {
    who = ends(who);
    if (who.isEmpty) return true;
    final length = (l1 ?? along) - l0;
    final shares = apportion(<int>[for (final s in who) weightOf(s)], length);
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
      // In a variant of the plan a capped room alone in its strip does not
      // fill it past its cap: the variant gives way to the corridor.
      if (keepCaps && who.length == 1 && shares[i] * depth > cap) {
        return false;
      }
    }
    var l = l0;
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
    if (!counts.every((int n) => n > 0)) return null;
    // A cut corner of an irregular grid may have notched a room past an L
    // (a stair): such a scene is drawn again.
    for (var i = 0; i < order.length; i++) {
      final s = order[i];
      if (!s.indoor || s.name == plan.spine) continue;
      final squares = <(int, int)>[
        for (var r = 0; r < rows; r++)
          for (var k = 0; k < cols; k++)
            if (areaOf[r][k] == first + i) (r, k),
      ];
      if (!rectangleOrL(squares)) return null;
    }
    return order;
  }

  if (spine.isEmpty || across < 3 || rooms.length < 2) {
    // No corridor: the rooms (and a spine drawn on a grid too small for a
    // corridor, or with one room only to join) side by side. Three rooms
    // or more on a box four deep or more stand in two strips, so that no
    // room is a line one square deep across the whole box (the Workshop,
    // night of 2026-12-11); fewer, or a shallower box, in one strip.
    final all = <AreaSpec>[...spine, ...rooms];
    if (all.length >= 3 && across >= 4) {
      final byWeight = List<AreaSpec>.of(all)
        ..sort((AreaSpec a, AreaSpec b) => weightOf(b).compareTo(weightOf(a)));
      final first = <AreaSpec>[];
      final second = <AreaSpec>[];
      for (var i = 0; i < byWeight.length; i++) {
        (i.isEven ? first : second).add(byWeight[i]);
      }
      int sum(List<AreaSpec> who) =>
          who.fold(0, (int n, AreaSpec s) => n + weightOf(s));
      final depths = apportion(
        <int>[sum(first), sum(second)],
        across,
        least: 2,
      );
      if (depths != null &&
          strip(first, 0, depths[0] - 1) &&
          strip(second, depths[0], across - 1)) {
        return done();
      }
      return null;
    }
    return strip(all, 0, across - 1) ? done() : null;
  }
  // The spine's line: an interior line leaving two squares each side
  // where the box allows, one otherwise.
  // A street is two squares wide on a grid deep enough ([House.spineWidth]).
  final spineWide = across >= 7 ? plan.spineWidth : 1;
  final margin = across >= 5 ? 2 : 1;
  void spineAt(int line, int l0, int l1) {
    for (var w = 0; w < spineWide; w++) {
      for (var l = l0; l < l1; l++) {
        put(line + w, l, spine.single);
      }
    }
  }

  // The corridor: the spine on an interior line along [l0, l1), the rooms
  // [who] on its two sides. False when the box has no such line or a room
  // would be thinner than a square.
  bool corridor(List<AreaSpec> who, int l0, int l1) {
    final lines = <int>[
      for (var a = margin; a <= across - spineWide - margin; a++) a,
    ];
    if (lines.isEmpty) return false;
    final line = lines[rnd.nextInt(lines.length)];
    spineAt(line, l0, l1);
    // The rooms on the two sides: the deeper side takes the first and the
    // larger share; which side is "first" is drawn.
    final sides = <(int, int)>[(0, line - 1), (line + spineWide, across - 1)];
    final deeper = (sides[1].$2 - sides[1].$1) > (sides[0].$2 - sides[0].$1)
        ? 1
        : 0;
    final flip = rnd.nextInt(2) == 1;
    final byWeight = List<AreaSpec>.of(who)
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
    return strip(sideA, heavy.$1, heavy.$2, l0: l0, l1: l1) &&
        strip(sideB, light.$1, light.$2, l0: l0, l1: l1);
  }

  // The spine along an outer wall of the box (the first line or the last,
  // drawn), the rooms [who] in one strip on its other side, cut along by
  // weight: each room runs the depth of the house (GEN-090 as amended on
  // 2026-12-11).
  bool alongWall(List<AreaSpec> who, int l0, int l1) {
    if (across - spineWide < 2) return false;
    final first = rnd.nextInt(2) == 0;
    final line = first ? 0 : across - spineWide;
    spineAt(line, l0, l1);
    return first
        ? strip(who, spineWide, across - 1, l0: l0, l1: l1)
        : strip(who, 0, across - spineWide - 1, l0: l0, l1: l1);
  }

  // One room (drawn) across the whole depth of the box at one end (drawn),
  // about its share of the length by weight and two squares at least; the
  // spine runs from it along the rest, the other rooms round the spine as
  // a corridor, or in one strip along it when one room is left (GEN-090 as
  // amended on 2026-12-11).
  bool endRoom() {
    final end = rooms[rnd.nextInt(rooms.length)];
    final atStart = rnd.nextInt(2) == 0;
    final total = rooms.fold<int>(0, (int n, AreaSpec s) => n + weightOf(s));
    final w = max(2, (along * weightOf(end) / total).round());
    final cap = plan.caps[end.name];
    if (along - w < 3 || cap != null && w * across > cap) return false;
    final from = atStart ? 0 : along - w;
    for (var l = from; l < from + w; l++) {
      for (var a = 0; a < across; a++) {
        put(a, l, end);
      }
    }
    final rest = <AreaSpec>[
      for (final s in rooms)
        if (s != end) s,
    ];
    final l0 = atStart ? w : 0;
    final l1 = atStart ? along : along - w;
    return rest.length >= 2 ? corridor(rest, l0, l1) : alongWall(rest, l0, l1);
  }

  // A house (with a band outdoors) varies its plan, so that its rooms are
  // not always strips parallel to the spine (owner, 2026-12-11, of
  // `easy-070`: "Detective Case 70 Easy has linear rooms which look a bit
  // off, perhaps we should have a vertical room too, for variety"): one
  // draw in three the classic corridor, one the spine along a wall with
  // three rooms or fewer beside it, one a room across the house at an end.
  // A variant that does not fit gives way to the corridor. A town keeps its
  // street through the middle.
  if (plan.band) {
    final variant = rnd.nextInt(3);
    keepCaps = true;
    final laid = switch (variant) {
      1 when rooms.length <= 3 => alongWall(rooms, 0, along),
      2 => endRoom(),
      _ => false,
    };
    // A cut corner of an irregular grid may eat the squares of a spine
    // along a wall that a room touched it by: such a variant gives way to
    // the corridor too.
    bool touchesAll() {
      final hall = indexOf(spine.single);
      for (final s in rooms) {
        final a = indexOf(s);
        var met = false;
        for (var r = 0; r < rows && !met; r++) {
          for (var k = 0; k < cols && !met; k++) {
            if (areaOf[r][k] != a) continue;
            for (final (dr, dk) in steps) {
              if (open(r + dr, k + dk) && areaOf[r + dr][k + dk] == hall) {
                met = true;
              }
            }
          }
        }
        if (!met) return false;
      }
      return true;
    }

    keepCaps = false;
    if (laid && touchesAll()) {
      final out = done();
      if (out != null) return out;
    }
    if (variant != 0) {
      // Clear the box for the corridor.
      for (var a = 0; a < across; a++) {
        for (var l = 0; l < along; l++) {
          final r = alongRows ? r0 + a : r0 + l;
          final k = alongRows ? k0 + l : k0 + a;
          if (open(r, k)) areaOf[r][k] = -1;
        }
      }
    }
  }
  if (!corridor(rooms, 0, along)) return null;
  return done();
}

/// The fewest squares a side a grid has for a [House] place to lay its
/// stream (GEN-094): the plan on one line fewer still needs a grid of five.
const int streamGridMin = 6;

/// Lays the areas of a [House] place with a stream on one grid (GEN-094):
/// the plan is laid by [layoutHouse] on a grid one row (or one column)
/// smaller, then the [stream] is put in as a whole new row (or column), from
/// edge to edge, between two lines of the plan that no area crosses: beside
/// the spine, or between two strips of rooms, so no room is cut in two.
/// The other areas keep their shapes; those on the far side move one line
/// along. [pool] and [wanted] are the other areas', as [layoutHouse] takes
/// them; [has] must be the full grid with no cut corner. Returns the specs
/// in index order, the stream last; null when the plan does not fit or has
/// no such line.
///
/// Random calls, in order: the stream's way (across rows or columns); then
/// [layoutHouse]'s; then the line among those that fit.
List<AreaSpec>? layoutHouseWithStream({
  required House plan,
  required AreaSpec stream,
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required List<AreaSpec> pool,
  required int wanted,
  required int first,
  required Random rnd,
}) {
  final rows = areaOf.length;
  final cols = rows == 0 ? 0 : areaOf.first.length;
  if (min(rows, cols) < streamGridMin) return null;
  if (has.any((List<bool> row) => row.contains(false))) return null;
  // Across rows: the stream is a new row, running left to right.
  final asRow = rnd.nextInt(2) == 0;
  final tRows = asRow ? rows - 1 : rows;
  final tCols = asRow ? cols : cols - 1;
  final temp = List<List<int>>.generate(
    tRows,
    (_) => List<int>.filled(tCols, -1),
  );
  final tHas = List<List<bool>>.generate(
    tRows,
    (_) => List<bool>.filled(tCols, true),
  );
  final laid = layoutHouse(
    plan: plan,
    areaOf: temp,
    has: tHas,
    pool: pool,
    wanted: wanted,
    first: first,
    rnd: rnd,
  );
  if (laid == null) return null;
  // The lines between line s - 1 and line s that no area crosses.
  final lines = asRow ? tRows : tCols;
  final along = asRow ? tCols : tRows;
  int at(int line, int l) => asRow ? temp[line][l] : temp[l][line];
  // Every room indoors and the spine on one side of it, so that the doors
  // still join every building to the spine or to each other (GEN-091): a
  // stream between two strips of the Stable's buildings would part them.
  bool joined(int s) {
    final keep = <int>{
      for (var i = 0; i < laid.length; i++)
        if (laid[i].indoor || laid[i].name == plan.spine) first + i,
    };
    final sides = <bool>{
      for (var line = 0; line < lines; line++)
        for (var l = 0; l < along; l++)
          if (keep.contains(at(line, l))) line < s,
    };
    return sides.length < 2;
  }

  // No other water on either bank of the stream (GEN-096; owner,
  // 2026-12-11: "The stream should not be adjacent to lake, in general
  // water masses should not be adjacent to each other"): the lines beside
  // it hold no square of a pond or a lake.
  final open = <int>[
    for (var s = 1; s < lines; s++)
      if (Iterable<int>.generate(along)
              .every((l) => at(s - 1, l) != at(s, l)) &&
          joined(s))
        s,
  ];
  // The areas by index; a pond may change places with an area of the open
  // air below.
  final specs = List<AreaSpec>.of(laid);
  bool wet(int a) =>
      a >= first &&
      a < first + specs.length &&
      waterRooms.contains(specs[a - first].name);
  Set<int> beside(int s) => <int>{
    for (var l = 0; l < along; l++) ...<int>[at(s - 1, l), at(s, l)],
  };
  var fit = <int>[
    for (final s in open)
      if (!beside(s).any(wet)) s,
  ];
  if (fit.isEmpty) {
    // No dry line: the pond moves. On the first line no area crosses, each
    // area of water beside it changes places with the first area of the
    // open air (not water, not the spine) of four squares or more (GEN-055)
    // that lies away from the line. No random call.
    final size = <int, int>{};
    for (final row in temp) {
      for (final a in row) {
        size[a] = (size[a] ?? 0) + 1;
      }
    }
    for (final s in open) {
      final near = beside(s);
      final trial = List<AreaSpec>.of(specs);
      var moved = true;
      for (var i = 0; i < trial.length && moved; i++) {
        if (!waterRooms.contains(trial[i].name) || !near.contains(first + i)) {
          continue;
        }
        var j = -1;
        for (var t = 0; t < trial.length && j < 0; t++) {
          final o = trial[t];
          if (!o.indoor &&
              !waterRooms.contains(o.name) &&
              o.name != plan.spine &&
              !near.contains(first + t) &&
              (size[first + t] ?? 0) >= waterRoomMin) {
            j = t;
          }
        }
        if (j < 0) {
          moved = false;
        } else {
          final water = trial[i];
          trial[i] = trial[j];
          trial[j] = water;
        }
      }
      if (moved) {
        specs.setAll(0, trial);
        fit = <int>[s];
        break;
      }
    }
  }
  if (fit.isEmpty) return null;
  final s = fit[rnd.nextInt(fit.length)];
  final water = first + laid.length;
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      final line = asRow ? r : k;
      if (line == s) {
        areaOf[r][k] = water;
        continue;
      }
      final from = line < s ? line : line - 1;
      areaOf[r][k] = asRow ? temp[from][k] : temp[r][from];
    }
  }
  return <AreaSpec>[...specs, stream];
}

/// Lays the areas of a [Waterside] place on one grid (GEN-093): the water
/// ([Waterside.water]) as a band one square wide, straight from edge to
/// edge or turning once; the bank ([Waterside.bank]) along one side of it;
/// every room indoors as a rectangle; the other areas outdoors grown
/// square by square round them ([growBlobs], the open air's growth).
/// [pool] is the areas this grid may take, in the order the scene would
/// take them; the first [wanted] are drawn, the water swapped in for the
/// last area outdoors when the pool lists it. Fills [areaOf] from [first]
/// and returns the specs in that order; null when the plan does not fit.
///
/// Random calls, in order: the water's way (along rows or columns), its
/// shape (straight or an L) and its line or turn; the bank's side; each
/// rectangle's place (up to twenty tries); then the growth's seeds and
/// squares.
List<AreaSpec>? layoutWaterside({
  required Waterside plan,
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required List<AreaSpec> pool,
  required int wanted,
  required int first,
  required Random rnd,
}) {
  final rows = areaOf.length;
  final cols = rows == 0 ? 0 : areaOf.first.length;
  if (pool.length < wanted || wanted < 2 || rows < 3 || cols < 3) return null;
  final chosen = pool.take(wanted).toList();
  final waterAt = pool.indexWhere((AreaSpec s) => s.name == plan.water);
  if (waterAt >= wanted) {
    final out = chosen.lastIndexWhere(
      (AreaSpec s) => !s.indoor && s.name != plan.bank,
    );
    if (out >= 0) chosen[out] = pool[waterAt];
  }
  final water = chosen.where((AreaSpec s) => s.name == plan.water).toList();
  final bank = chosen.where((AreaSpec s) => s.name == plan.bank).toList();
  final rooms = <AreaSpec>[
    for (final s in chosen)
      if (s.indoor) s,
  ];
  final open = <AreaSpec>[
    for (final s in chosen)
      if (!s.indoor && s.name != plan.water && s.name != plan.bank) s,
  ];
  // A bank without its water is open air like the rest.
  if (water.isEmpty) open.addAll(bank);
  final order = <AreaSpec>[
    ...water,
    if (water.isNotEmpty) ...bank,
    ...rooms,
    ...open,
  ];
  int indexOf(AreaSpec s) => first + order.indexOf(s);
  bool free(int r, int k) =>
      r >= 0 && k >= 0 && r < rows && k < cols && has[r][k] && areaOf[r][k] < 0;
  var count = 0;
  for (final row in has) {
    count += row.where((bool b) => b).length;
  }

  // The water: a line along rows or columns, straight or turning once.
  if (water.isNotEmpty) {
    final alongRows = rnd.nextInt(2) == 0; // The band runs left to right.
    final long = alongRows ? cols : rows;
    final short = alongRows ? rows : cols;
    final squares = <(int, int)>[];
    (int, int) at(int a, int l) => alongRows ? (a, l) : (l, a);
    final bend = short >= 5 && long >= 5 && rnd.nextInt(3) == 0;
    if (!bend) {
      final a = 1 + rnd.nextInt(short - 2);
      for (var l = 0; l < long; l++) {
        squares.add(at(a, l));
      }
    } else {
      // Along line `a` from one edge to the turn at `t`, then across to
      // the far edge on the other side.
      final a = 1 + rnd.nextInt(short - 2);
      final t = 1 + rnd.nextInt(long - 2);
      final fromStart = rnd.nextInt(2) == 0;
      for (var l = fromStart ? 0 : long - 1; l != t; l += fromStart ? 1 : -1) {
        squares.add(at(a, l));
      }
      squares.add(at(a, t));
      final down = rnd.nextInt(2) == 0;
      for (
        var b = a + (down ? 1 : -1);
        b >= 0 && b < short;
        b += down ? 1 : -1
      ) {
        squares.add(at(b, t));
      }
    }
    for (final (r, k) in squares) {
      if (!free(r, k)) return null; // A cut corner on the water's way.
      areaOf[r][k] = indexOf(water.single);
    }
    // The bank along one side of the water, where a square is free.
    if (bank.isNotEmpty) {
      final side = rnd.nextInt(2);
      var laid = 0;
      for (final (r, k) in squares) {
        final (dr, dk) = alongRows
            ? (side == 0 ? -1 : 1, 0)
            : (0, side == 0 ? -1 : 1);
        if (free(r + dr, k + dk)) {
          areaOf[r + dr][k + dk] = indexOf(bank.single);
          laid++;
        }
      }
      if (laid < 2) return null;
    }
  }
  // Every room indoors a rectangle of about its share, set where it fits
  // and leaves the free squares in one piece.
  // How many pieces the free squares lie in: a room may not cut one in two
  // (the canal already parts the grid; each side must stay whole).
  int pieces() {
    final seen = <(int, int)>{};
    var n = 0;
    for (var r = 0; r < rows; r++) {
      for (var k = 0; k < cols; k++) {
        if (!free(r, k) || seen.contains((r, k))) continue;
        n++;
        final queue = <(int, int)>[(r, k)];
        seen.add((r, k));
        while (queue.isNotEmpty) {
          final (cr, ck) = queue.removeLast();
          for (final (dr, dk) in steps) {
            final next = (cr + dr, ck + dk);
            if (free(next.$1, next.$2) && seen.add(next)) queue.add(next);
          }
        }
      }
    }
    return n;
  }

  for (final room in rooms) {
    final share = max(4, count ~/ max(order.length, 1));
    final h0 = max(2, sqrt(share).round());
    final w0 = max(2, (share / h0).round());
    // The room's size, then smaller when it finds no place: thirty tries
    // each, at random, where every square is free and the free squares
    // stay in as many pieces as before.
    final sizes = <(int, int)>{
      (h0, w0),
      (max(2, h0 - 1), w0),
      (max(2, h0 - 1), max(2, w0 - 1)),
      (2, 2),
    };
    var placed = false;
    final before = pieces();
    for (final (h, w) in sizes) {
      if (placed) break;
      for (var tries = 0; tries < 30 && !placed; tries++) {
        final r0 = rnd.nextInt(max(1, rows - h + 1));
        final k0 = rnd.nextInt(max(1, cols - w + 1));
        var fits = r0 + h <= rows && k0 + w <= cols;
        for (var r = r0; r < r0 + h && fits; r++) {
          for (var k = k0; k < k0 + w && fits; k++) {
            fits = free(r, k);
          }
        }
        if (!fits) continue;
        for (var r = r0; r < r0 + h; r++) {
          for (var k = k0; k < k0 + w; k++) {
            areaOf[r][k] = indexOf(room);
          }
        }
        if (pieces() <= before) {
          placed = true;
        } else {
          for (var r = r0; r < r0 + h; r++) {
            for (var k = k0; k < k0 + w; k++) {
              areaOf[r][k] = -1;
            }
          }
        }
      }
    }
    if (!placed) return null;
  }
  // The open air: one seed in every piece the free squares lie in (the
  // canal parts them; an area is one piece, GEN-006), the other areas on
  // free squares at random, then the growth of the open air over what is
  // left, the water, the bank and the rooms standing still.
  final parts = <List<(int, int)>>[];
  final seen = <(int, int)>{};
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      if (!free(r, k) || seen.contains((r, k))) continue;
      final part = <(int, int)>[(r, k)];
      seen.add((r, k));
      for (var at = 0; at < part.length; at++) {
        final (cr, ck) = part[at];
        for (final (dr, dk) in steps) {
          final next = (cr + dr, ck + dk);
          if (free(next.$1, next.$2) && seen.add(next)) part.add(next);
        }
      }
      parts.add(part);
    }
  }
  if (parts.isEmpty) return open.isEmpty ? order : null;
  if (open.length < parts.length) return null;
  final seeds = <(int, int)>[];
  for (final part in parts) {
    seeds.add(part[rnd.nextInt(part.length)]);
  }
  final rest = <(int, int)>[
    for (final part in parts)
      for (final sq in part)
        if (!seeds.contains(sq)) sq,
  ]..shuffle(rnd);
  while (seeds.length < open.length) {
    if (rest.isEmpty) return null;
    seeds.add(rest.removeLast());
  }
  for (var i = 0; i < open.length; i++) {
    final (r, k) = seeds[i];
    areaOf[r][k] = indexOf(open[i]);
  }
  var filled = 0;
  for (final row in areaOf) {
    filled += row.where((int a) => a >= 0).length;
  }
  final growers = <int>{for (final s in open) indexOf(s)};
  if (!growBlobs(
    areaOf: areaOf,
    has: has,
    count: count,
    filled: filled,
    rnd: rnd,
    grow: growers,
  )) {
    return null;
  }
  return order;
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
  Random rnd, {
  bool Function(int area)? exitFrom,
  bool Function(int area)? exitTo,
  bool chain = true,
}) {
  final areas = <int>{
    for (final x in c.cells)
      if (x.grid == gridIndex) x.area,
  };
  // A natural space (a cave, [naturalRooms]) is joined by no door: it is
  // entered from the open air as a room with no opening (GEN-091 as amended
  // on 2026-12-11).
  final inside = <int>[
    for (final a in areas)
      if (indoor[a] && !naturalRooms.contains(c.areas[a].name)) a,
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
    // In a town ([chain] false) every building opens onto the street and
    // onto nothing else: one that shares no bare wall with it is not joined
    // through a neighbour, and the scene is drawn again.
    for (final from in <int>[
      root,
      if (chain) ...joined.where((int a) => a != root),
    ]) {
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
  // The plan may name which rooms may hold the door outside ([exitFrom]:
  // not the Engine of a train) and which areas it may open onto ([exitTo]:
  // the Platform, not the wood).
  final outside = <int>[
    for (final a in areas)
      if (!indoor[a] &&
          !waterRooms.contains(c.areas[a].name) &&
          (exitTo?.call(a) ?? true))
        a,
  ];
  if (outside.isNotEmpty) {
    int wall(int a) =>
        outside.fold(0, (int n, int o) => n + (pieces[(a, o)]?.length ?? 0));
    final may = <int>[
      for (final a in inside)
        if (exitFrom?.call(a) ?? true) a,
    ];
    if (may.isEmpty) return null;
    var from = root;
    if (!may.contains(root) || c.areas[root].name != spine || wall(root) == 0) {
      from = may.reduce((int a, int b) => wall(a) >= wall(b) ? a : b);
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

/// What [layoutResort] lays on one grid: the areas in index order and the
/// lift's line, from the Summit's end to the Car Park's.
typedef ResortLaid = ({List<AreaSpec> specs, List<(int, int)> line});

/// The kind on square [i] of a lift's line from its Summit end (GEN-103): a
/// pylon on every even square, a ski chair between two pylons on every odd
/// one. A line has an odd length, so both its ends hold a pylon.
bool liftPylonAt(int i) => i.isEven;

/// Lays the areas of a [Resort] place on one grid (GEN-103): the lift's line
/// down one column (or along one row) from the [Resort.summit] at the grid's
/// edge to the [Resort.base] at the opposite edge, of an odd length (the
/// Car Park takes the last square of the column too where the grid's
/// length is even); the [Resort.piste] along the line between them, two
/// squares wide where the grid is eight or more across; the other areas
/// seeded at random and every area grown square by square ([growBlobs]),
/// the Piste too where the line is under five squares long (it is still
/// under two). [pool] is the areas this grid may take, in the order the
/// scene would take them: the Summit, the Car Park and (with three areas or
/// more) the Piste are always taken, the rest in the pool's order up to
/// [wanted]. Fills [areaOf] from [first]; null when the pool has no Summit
/// or no Car Park, the grid is under four a side, a cut corner leaves no
/// line, or the growth fails.
///
/// Random calls, in order: the way (down or across); across, the Summit's
/// side; the line's column (or row); the Piste's second column, where it
/// has one; the seeds; the growth.
ResortLaid? layoutResort({
  required Resort plan,
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required List<AreaSpec> pool,
  required int wanted,
  required int first,
  required Random rnd,
}) {
  final rows = areaOf.length;
  final cols = rows == 0 ? 0 : areaOf.first.length;
  if (rows < 4 || cols < 4 || wanted < 2) return null;
  AreaSpec? named(String name) =>
      pool.where((AreaSpec s) => s.name == name).firstOrNull;
  final summit = named(plan.summit);
  final base = named(plan.base);
  if (summit == null || base == null) return null;
  final piste = wanted >= 3 ? named(plan.piste) : null;
  final order = <AreaSpec>[summit, base, ?piste];
  for (final s in pool) {
    if (order.length >= wanted) break;
    if (!order.contains(s)) order.add(s);
  }
  if (order.length < wanted) return null;
  int indexOf(AreaSpec s) => first + order.indexOf(s);

  final down = rnd.nextBool();
  final flip = !down && rnd.nextBool();
  final long = down ? rows : cols;
  final wide = down ? cols : rows;
  // Square [i] along the line's way, [j] across it, as (row, column); the
  // Summit's end is i = 0.
  (int, int) at(int i, int j) => down ? (i, j) : (j, flip ? cols - 1 - i : i);
  bool there(int i, int j) {
    if (j < 0 || j >= wide) return false;
    final (r, k) = at(i, j);
    return has[r][k];
  }

  final end = long.isOdd ? long - 1 : long - 2;
  final lines = <int>[
    for (var j = 0; j < wide; j++)
      if (List<int>.generate(long, (int i) => i).every((int i) => there(i, j)))
        j,
  ];
  if (lines.isEmpty) return null;
  final c = lines[rnd.nextInt(lines.length)];
  // The Piste's second column, beside the lift, where the grid is wide.
  int? second;
  if (piste != null && wide >= 8) {
    final sides = <int>[
      for (final d in const <int>[-1, 1])
        if (List<int>.generate(
          end - 1,
          (int i) => i + 1,
        ).every((int i) => there(i, c + d)))
          c + d,
    ];
    if (sides.isNotEmpty) second = sides[rnd.nextInt(sides.length)];
  }
  void put(int i, int j, AreaSpec s) {
    final (r, k) = at(i, j);
    areaOf[r][k] = indexOf(s);
  }

  put(0, c, summit);
  for (var i = end; i < long; i++) {
    put(i, c, base);
  }
  final middle = piste ?? base;
  for (var i = 1; i < end; i++) {
    put(i, c, middle);
    if (second != null) put(i, second, middle);
  }
  var filled = 0;
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      if (areaOf[r][k] >= 0) filled++;
    }
  }
  final free = <(int, int)>[
    for (var r = 0; r < rows; r++)
      for (var k = 0; k < cols; k++)
        if (has[r][k] && areaOf[r][k] < 0) (r, k),
  ]..shuffle(rnd);
  final rest = order
      .where((AreaSpec s) => !<AreaSpec>[summit, base, ?piste].contains(s))
      .toList();
  if (free.length < rest.length) return null;
  for (var a = 0; a < rest.length; a++) {
    final (r, k) = free[a];
    areaOf[r][k] = indexOf(rest[a]);
    filled++;
  }
  var count = 0;
  for (final row in has) {
    count += row.where((bool b) => b).length;
  }
  // The Piste keeps its band where the line is long enough to make one.
  final grow = <int>{
    for (final s in order)
      if (s != piste || end - 1 < 5) indexOf(s),
  };
  if (!growBlobs(
    areaOf: areaOf,
    has: has,
    count: count,
    filled: filled,
    rnd: rnd,
    grow: grow,
  )) {
    return null;
  }
  return (
    specs: order,
    line: <(int, int)>[for (var i = 0; i <= end; i++) at(i, c)],
  );
}
