// Every room indoors has its windows (GEN-087), a window seat's window is
// in its wall (GEN-080 as amended on 2026-12-10) and a room with no window
// keeps a lamp (GEN-088), on every case the generator made, the books'
// too since they are made with the packs (2026-12-11, GEN-085).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/openings.dart';

Iterable<CaseDef> generated() sync* {
  for (final pack in <Iterable<String>>[
    ...casePacks.values,
    catPackCases,
    christmasPackCases,
  ]) {
    for (final text in pack) {
      yield parseCase(text);
    }
  }
}

/// Whether each area of [c] is indoors, from the place data.
List<bool> indoorOf(CaseDef c) {
  final place = findSetting(c.setting)!;
  final byName = <String, bool>{for (final a in place.areas) a.name: a.indoor};
  return <bool>[for (final a in c.areas) byName[a.name] ?? true];
}

/// The pieces of outer wall of each area: a square's side on the grid's
/// outline or against an area outdoors, but not on the board's bottom edge,
/// which has no wall since 2026-12-18 (GEN-107).
Map<int, List<(int, Side)>> outerWalls(CaseDef c, List<bool> indoor) {
  final walls = <int, List<(int, Side)>>{};
  for (final x in c.cells) {
    if (!indoor[x.area]) continue;
    for (final side in Side.values) {
      final n = c.neighbor(x.index, side);
      if (bottomEdge(c, x.index, side)) continue;
      if (n < 0 || !indoor[c.cells[n].area]) {
        walls.putIfAbsent(x.area, () => <(int, Side)>[]).add((x.index, side));
      }
    }
  }
  return walls;
}

/// The window of every window seat of [c]: each of its squares with the
/// side its outer wall is on (GEN-080).
Set<(int, Side)> seatWalls(CaseDef c, List<bool> indoor) {
  final seats = <(int, Side)>{};
  for (final g in objectsOf(c)) {
    if (!windowSeatKinds.contains(c.kinds[c.cells[g.first].kind].name)) {
      continue;
    }
    final grid = c.grids[c.cells[g.first].grid];
    final wall = windowWall(
      <(int, int)>[for (final x in g) (c.cells[x].row, c.cells[x].col)],
      (int r, int k) {
        if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return true;
        final at = grid.cellAt[r][k];
        return at < 0 || !indoor[c.cells[at].area];
      },
    );
    final side = switch (wall) {
      WindowWall.top => Side.north,
      WindowWall.left => Side.west,
      WindowWall.right => Side.east,
      null => null,
    };
    if (side == null) continue;
    for (final i in g) {
      seats.add((i, side));
    }
  }
  return seats;
}

void main() {
  test('GEN-087 GEN-107 every room indoors with an outer wall has one '
      'window for every four pieces of it, at most three, every one on an '
      'outer wall; a room with no outer wall has none', () {
    var rooms = 0;
    var three = 0;
    var glassRoomsSeen = 0;
    for (final c in generated()) {
      final indoor = indoorOf(c);
      final walls = outerWalls(c, indoor);
      final windows = <int, int>{};
      final seatWindows = seatWalls(c, indoor);
      for (final o in c.openings) {
        if (o.isDoor) continue;
        final a = c.cells[o.cell].area;
        expect(
          indoor[a],
          isTrue,
          reason: '${c.id}: a window of an outdoor room',
        );
        expect(
          walls[a],
          contains((o.cell, o.side)),
          reason: '${c.id}: a window not on an outer wall',
        );
        // The seat's two squares hold one window between them.
        if (seatWindows.contains((o.cell, o.side))) continue;
        windows[a] = (windows[a] ?? 0) + 1;
      }
      for (final g in objectsOf(c)) {
        if (!windowSeatKinds.contains(c.kinds[c.cells[g.first].kind].name)) {
          continue;
        }
        final a = c.cells[g.first].area;
        windows[a] = (windows[a] ?? 0) + 1;
      }
      // The doors take their pieces of wall first; a window goes only on a
      // piece no door holds (christmas-huge-164, 2026-12-11: a Hall whose
      // one piece of outer wall is its door outside has no window).
      final doorPieces = <(int, Side)>{
        for (final o in c.openings)
          if (o.isDoor) ...<(int, Side)>[
            (o.cell, o.side),
            if (c.neighbor(o.cell, o.side) >= 0)
              (c.neighbor(o.cell, o.side), Side.values[(o.side.index + 2) % 4]),
          ],
      };
      for (var a = 0; a < c.areas.length; a++) {
        if (!indoor[a]) continue;
        // A natural space has no window (GEN-087 as amended on 2026-12-11).
        if (naturalRooms.contains(c.areas[a].name)) {
          expect(windows[a] ?? 0, 0, reason: '${c.id}: a window in a cave');
          continue;
        }
        // A station's engine has none either (GEN-104, 2026-12-13).
        if (findSetting(c.setting)?.layout case StationLayout(:final engine)
            when c.areas[a].name == engine) {
          expect(windows[a] ?? 0, 0, reason: '${c.id}: a window in an engine');
          continue;
        }
        final pieces = walls[a]?.length ?? 0;
        final free =
            walls[a]?.where((p) => !doorPieces.contains(p)).length ?? 0;
        // A room of glass has twice the windows (GEN-087 as amended on
        // 2026-12-11).
        final glass = glassRooms.contains(c.areas[a].name);
        final per = glass ? wallPerGlassWindow : wallPerWindow;
        final most = glass ? glassWindowsAtMost : windowsAtMost;
        final due = pieces == 0
            ? 0
            : min((pieces / per).ceil().clamp(1, most), free);
        if (glass && due > 1) glassRoomsSeen++;
        expect(
          windows[a] ?? 0,
          due,
          reason:
              '${c.id}: the ${c.areas[a].name} has $pieces pieces of '
              'outer wall',
        );
        rooms++;
        if (due == windowsAtMost) three++;
      }
    }
    expect(rooms, greaterThan(1000));
    expect(three, greaterThan(100));
    expect(glassRoomsSeen, greaterThan(50));
  });

  test('GEN-080 a window seat has a window line on each of its squares, on '
      'its wall, and no other window there', () {
    var seats = 0;
    for (final c in generated()) {
      final indoor = indoorOf(c);
      final walls = seatWalls(c, indoor);
      if (walls.isEmpty) continue;
      seats++;
      final windows = <(int, Side)>{
        for (final o in c.openings)
          if (!o.isDoor) (o.cell, o.side),
      };
      // Both squares of every seat, on its wall; no door there.
      for (final wall in walls) {
        expect(windows, contains(wall), reason: c.id);
        expect(
          c.openings.where((Opening o) => o.isDoor && (o.cell, o.side) == wall),
          isEmpty,
        );
      }
    }
    expect(seats, greaterThan(0));
  });

  test('GEN-088 a room indoors with no outer wall holds a light when its '
      'place lists one for it and a square was free', () {
    var inner = 0;
    var lit = 0;
    for (final c in generated()) {
      final place = findSetting(c.setting)!;
      final lightCodes = <String>{
        for (final k in place.kinds)
          if (lightKinds.contains(k.name)) k.code,
      };
      final indoor = indoorOf(c);
      final walls = outerWalls(c, indoor);
      // The lamp is laid before the people: a square a person stands on
      // was free at its turn.
      final taken = <int>{
        for (final x in c.cells)
          if (x.kind >= 0) x.index,
      };
      for (var a = 0; a < c.areas.length; a++) {
        // A natural space keeps its light wherever it lies (GEN-088 as
        // amended on 2026-12-11): it has no window.
        if (!indoor[a] ||
            (walls[a]?.isNotEmpty ?? false) &&
                !naturalRooms.contains(c.areas[a].name)) {
          continue;
        }
        final spec = place.areas.firstWhere((s) => s.name == c.areas[a].name);
        if (!spec.kinds.split('').any(lightCodes.contains)) continue;
        inner++;
        final mine = c.cells.where((Cell x) => x.area == a);
        final hasLight = mine.any(
          (Cell x) => x.kind >= 0 && lightKinds.contains(c.kinds[x.kind].name),
        );
        if (hasLight) {
          lit++;
          continue;
        }
        // Without a light the room was full before the lamp's turn: the
        // must kind took the last square. Nothing stands empty.
        expect(
          mine.where((Cell x) => !taken.contains(x.index)),
          isEmpty,
          reason:
              '${c.id}: the ${c.areas[a].name} has an empty square and '
              'no light',
        );
      }
    }
    expect(inner, greaterThan(0));
    expect(lit, greaterThan(inner ~/ 2));
  });
}
