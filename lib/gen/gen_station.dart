/// How a train station lays its areas on a grid (GEN-100; `StationLayout`
/// in lib/data/layout.dart): the tracks, the train on one of them, the
/// building across the tracks' end, the platforms beside the tracks and
/// the yard beyond; and the station's doors.
///
/// Pure Dart, no Flutter, no `dart:io`; every random call goes through the
/// `Random` handed in, in a fixed order, so a seed draws the same station
/// (GEN-004).
library;

import 'dart:math';

import '../data/layout.dart';
import '../data/settings.dart' show AreaSpec;
import '../engine/model.dart';
import 'gen_layout.dart' show apportion;

/// A station laid on one grid: its areas in the order they were laid, the
/// squares of the engine's nose and of its cab's seat when the grid has the
/// engine, and the way the tracks run.
class StationLaid {
  const StationLaid(this.specs, this.nose, this.cab, {required this.down});
  final List<AreaSpec> specs;

  /// (row, column) of the two squares of the engine's front line (the
  /// train's line farthest from the building, facing the open track), and
  /// of the square of its cab that holds the driver's seat; null on a grid
  /// without the engine.
  final List<(int, int)>? nose;
  final (int, int)? cab;

  /// Whether the tracks run down the grid (a car's two lanes are columns)
  /// or across it (its lanes are rows).
  final bool down;
}

/// The four ways a station is laid (owner's mock boards A to D, ruled on
/// 2026-12-11): one train down a column (A), two tracks of which one is
/// empty (B), the train across a row (C); long cars (D) go with any of
/// them.
enum StationWay { down, twoTracks, across }

/// Lays the areas of a [StationLayout] place on one grid (GEN-100). [pool]
/// is the areas this grid may take, in the order the scene would take
/// them. Fills [areaOf] from [first]; a track no car stands on leaves the
/// grid ([has] false there: no square at all). Returns null when the plan
/// does not fit.
///
/// Random calls, in order: the tracks' way (down or across); one track or
/// two; the building's end; the track's place across the grid; the track
/// the train stands on (two tracks); the yard's split on either side.
StationLaid? layoutStation({
  required StationLayout plan,
  required List<List<int>> areaOf,
  required List<List<bool>> has,
  required List<AreaSpec> pool,
  required int first,
  required Random rnd,
}) {
  final rows = areaOf.length;
  final cols = rows == 0 ? 0 : areaOf.first.length;
  if (rows < 4 || cols < 4) return null;
  final down = rnd.nextBool();
  final twoWanted = rnd.nextBool();
  final buildingFirst = rnd.nextBool();
  // Along the tracks (l) and across them (w).
  final len = down ? rows : cols;
  final wide = down ? cols : rows;

  final engine = pool.where((AreaSpec s) => s.name == plan.engine).toList();
  final platforms =
      pool.where((AreaSpec s) => plan.platforms.contains(s.name)).toList()
        ..sort((AreaSpec a, AreaSpec b) => a.name.compareTo(b.name));
  final rooms = pool
      .where((AreaSpec s) => plan.building.contains(s.name))
      .toList();
  final cars = <AreaSpec>[
    for (final s in pool)
      if (s.indoor && s.name != plan.engine && !plan.building.contains(s.name))
        s,
  ];
  // No station without a platform.
  if (platforms.isEmpty) return null;
  final yardOut = <AreaSpec>[
    for (final s in pool)
      if (!s.indoor && !plan.platforms.contains(s.name)) s,
  ];

  // The building: a band one square deep across the tracks' end, of rooms
  // two squares wide or more. None on a grid whose track would then hold
  // the engine and no car (a grid of four: the engine and a short car fill
  // its track from edge to edge; agent's choice, 2026-12-12, so that every
  // grid with the engine shows a train and not an engine alone).
  final short =
      engine.isNotEmpty && cars.isNotEmpty && len - 1 < 2 + plan.shortCar;
  final bandCount = short ? 0 : min(rooms.length, (wide + 2) ~/ 3);
  final band = rooms.take(bandCount).toList();
  final depth = band.isEmpty ? 0 : 1;
  final run = len - depth; // The tracks' length.
  // The train's track is two squares deep, its cars' two lanes; an empty
  // track one (2026-12-12: a line of an empty track keeps only the band's
  // square, and two such lines would want two people on one row).
  // Two tracks only with the building across them and room for the island
  // between and a platform outside each.
  final two = twoWanted && depth == 1 && wide >= 6;
  final island = wide >= 9 ? 2 : 1;
  final int trainAt;
  final int? emptyAt;
  // The track's place across the grid: off the edges, so that a platform
  // can stand on either side.
  if (two) {
    final a = 1 + rnd.nextInt(wide - 4 - island);
    final onFirst = rnd.nextBool();
    trainAt = onFirst ? a : a + 1 + island;
    emptyAt = onFirst ? a + 2 + island : a;
  } else {
    trainAt = 1 + rnd.nextInt(wide - 3);
    emptyAt = null;
  }
  final trackLines = <int>{trainAt, trainAt + 1, ?emptyAt};

  // The train as a terminus holds it: its last car at the buffer stops by
  // the building, the engine at the far end, its nose facing out along
  // the open track (the board review of 2026-12-12). The engine (two
  // squares long) is counted first, then the cars, long ones while the
  // track holds them and one short one more where it has that much left.
  final carsOn = <(AreaSpec, int)>[];
  var used = engine.isEmpty ? 0 : 2;
  for (final car in cars) {
    final n = used + plan.carLength <= run
        ? plan.carLength
        : (used + plan.shortCar <= run ? plan.shortCar : 0);
    if (n == 0) break;
    carsOn.add((car, n));
    used += n;
  }
  if (used == 0) return null;
  final train = <(AreaSpec, int)>[
    ...carsOn.reversed,
    for (final e in engine) (e, 2),
  ];

  // Across the grid: what stands at each line w (from the building's end
  // on): a track, a platform's or a yard's piece.
  final order = <AreaSpec>[];
  int indexOf(AreaSpec s) {
    var i = order.indexOf(s);
    if (i < 0) {
      order.add(s);
      i = order.length - 1;
    }
    return first + i;
  }

  (int, int) at(int l, int w) {
    final ll = buildingFirst ? l : len - 1 - l;
    return down ? (ll, w) : (w, ll);
  }

  void put(int l, int w, AreaSpec s) {
    final (r, k) = at(l, w);
    areaOf[r][k] = indexOf(s);
  }

  // The band.
  if (band.isNotEmpty) {
    final widths = apportion(List<int>.filled(band.length, 1), wide, least: 2);
    if (widths == null) return null;
    var w = 0;
    for (var i = 0; i < band.length; i++) {
      for (var j = 0; j < widths[i]; j++, w++) {
        put(0, w, band[i]);
      }
    }
  }
  // The train on its two lanes, and the empty track.
  var l = depth;
  for (final (s, n) in train) {
    for (var j = 0; j < n; j++, l++) {
      put(l, trainAt, s);
      put(l, trainAt + 1, s);
    }
  }
  // The engine's nose on its front line, the train's last; the driver's
  // seat on the first lane of its cab, the line behind.
  final nose = engine.isEmpty
      ? null
      : <(int, int)>[at(l - 1, trainAt), at(l - 1, trainAt + 1)];
  final cab = engine.isEmpty ? null : at(l - 2, trainAt);
  for (; l < len; l++) {
    for (final w in <int>[trainAt, trainAt + 1]) {
      final (r, k) = at(l, w);
      has[r][k] = false;
    }
  }
  if (emptyAt != null) {
    for (var l = depth; l < len; l++) {
      final (r, k) = at(l, emptyAt);
      has[r][k] = false;
    }
  }

  // The stretches between the tracks and the edges: [from, to] across.
  final stretches = <(int, int)>[];
  int? from0;
  for (var w = 0; w <= wide; w++) {
    final track = w == wide || trackLines.contains(w);
    if (!track) {
      from0 ??= w;
    } else if (from0 != null) {
      stretches.add((from0, w - 1));
      from0 = null;
    }
  }
  // The yard's areas: the building's rooms the band left, then the yard
  // outdoors.
  final yard = <AreaSpec>[...rooms.skip(bandCount), ...yardOut];
  var nextPlatform = 0;
  for (final (from, to) in stretches) {
    final touchesBefore = trackLines.contains(from - 1);
    final touchesAfter = trackLines.contains(to + 1);
    final size = to - from + 1;
    // A platform along each track it touches: an island between two
    // tracks is one platform; an outer stretch has its platform by the
    // track, two squares wide at most, and the yard beyond.
    AreaSpec? platform;
    if (nextPlatform < platforms.length) {
      platform = platforms[nextPlatform++];
    }
    final between = touchesBefore && touchesAfter;
    var pFrom = from;
    var pTo = to;
    if (!between && platform != null && size > 2) {
      if (touchesBefore) {
        pTo = from + 1;
      } else {
        pFrom = to - 1;
      }
    }
    // The yard beyond the platform (or the whole stretch without one).
    final yFrom = platform == null ? from : (touchesBefore ? pTo + 1 : from);
    final yTo = platform == null ? to : (touchesBefore ? to : pFrom - 1);
    final yardWide = yTo - yFrom + 1;
    if (yardWide > 0) {
      // Beyond no platform only the yard outdoors: a room there would
      // touch nothing outdoors to open onto.
      final may = <AreaSpec>[
        for (final s in yard)
          if (platform != null || !s.indoor) s,
      ];
      if (may.isEmpty) {
        // Nothing to stand there: the platform takes the whole stretch.
        if (platform == null) return null;
        pFrom = from;
        pTo = to;
      } else {
        // One area, or two along the tracks when the stretch is long
        // enough and two are left.
        final split = run >= 4 && may.length >= 2
            ? 2 + rnd.nextInt(run - 3)
            : run;
        final a = may[0];
        final b = split < run ? may[1] : null;
        yard
          ..remove(a)
          ..remove(b);
        for (var l = depth; l < len; l++) {
          for (var w = yFrom; w <= yTo; w++) {
            put(l, w, l - depth < split ? a : b!);
          }
        }
      }
    }
    if (platform != null) {
      for (var l = depth; l < len; l++) {
        for (var w = pFrom; w <= pTo; w++) {
          put(l, w, platform);
        }
      }
    }
  }
  // Every square the grid keeps belongs to an area, each of two squares
  // or more.
  final counts = <int, int>{};
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      if (!has[r][k]) continue;
      if (areaOf[r][k] < first) return null;
      counts[areaOf[r][k]] = (counts[areaOf[r][k]] ?? 0) + 1;
    }
  }
  if (counts.values.any((int n) => n < 2)) return null;
  return StationLaid(order, nose, cab, down: down);
}

/// The doors of a station's grid (GEN-100): every room of the building
/// and of the yard has one door onto an area outdoors beside it (a
/// platform first), through a piece of wall with no object on either
/// side; the rooms of the band are joined to their neighbours in it; a
/// room with neither opens from a bare square of its own onto whatever
/// stands outside it. The cars have none: they are joined by couplers, which the view draws, and
/// the platform is reached through their side. Null when a room has no
/// way out (the caller draws the scene again).
///
/// Random calls: one per door, the piece of wall among the bare ones.
List<Opening>? stationDoors(
  CaseDef c,
  int gridIndex,
  List<AreaSpec> specs,
  StationLayout plan,
  Random rnd,
) {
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
  final areas = <int>[
    for (var a = 0; a < c.areas.length; a++)
      if (c.cells.any((Cell x) => x.grid == gridIndex && x.area == a)) a,
  ];
  bool building(int a) => plan.building.contains(specs[a].name);
  bool outside(int a) => !specs[a].indoor;
  bool platform(int a) => plan.platforms.contains(specs[a].name);
  final doors = <Opening>[];
  final joined = <int>{};
  for (final a in areas.where(building)) {
    // Onto a platform first, else onto the yard outdoors.
    final out = <int>[
      ...areas.where((int o) => platform(o) && pieces[(a, o)] != null),
      ...areas.where(
        (int o) => outside(o) && !platform(o) && pieces[(a, o)] != null,
      ),
    ];
    if (out.isEmpty) continue;
    final list = pieces[(a, out.first)]!;
    final (cell, side) = list[rnd.nextInt(list.length)];
    doors.add(Opening(cell, side, isDoor: true));
    joined.add(a);
  }
  // The band's neighbours, each pair once.
  for (final a in areas.where(building)) {
    for (final b in areas.where(building)) {
      if (b <= a) continue;
      final list = pieces[(a, b)];
      if (list == null) continue;
      final (cell, side) = list[rnd.nextInt(list.length)];
      doors.add(Opening(cell, side, isDoor: true));
      if (joined.contains(a) || joined.contains(b)) {
        joined
          ..add(a)
          ..add(b);
      }
    }
  }
  // A room with no door outside of its own is reached through its
  // neighbour; one reached by neither has no way out.
  void spread() {
    for (var pass = 0; pass < areas.length; pass++) {
      for (final o in doors) {
        final n = c.neighbor(o.cell, o.side);
        if (n < 0) continue;
        final a = c.cells[o.cell].area;
        final b = c.cells[n].area;
        if (joined.contains(a) && building(b)) joined.add(b);
        if (joined.contains(b) && building(a)) joined.add(a);
      }
    }
  }

  spread();
  // A room still shut opens onto what stands outside a bare square of its
  // own, a lamp or a bench there or not (the room's side is what must be
  // clear: a door needs a floor to open onto inside). A room with no such
  // square has no way out.
  for (final a in areas.where(building)) {
    if (joined.contains(a)) continue;
    final out = <(int, Side)>[
      for (final x in c.cells)
        if (x.grid == gridIndex && x.area == a && x.kind < 0)
          for (final side in Side.values)
            if (c.neighbor(x.index, side) case final int n
                when n >= 0 && outside(c.cells[n].area))
              (x.index, side),
    ];
    if (out.isEmpty) return null;
    final (cell, side) = out[rnd.nextInt(out.length)];
    doors.add(Opening(cell, side, isDoor: true));
    joined.add(a);
    spread();
  }
  return doors;
}
