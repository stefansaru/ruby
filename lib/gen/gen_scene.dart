/// Draws a scene (grids, areas, objects, doors and windows), a cast and a
/// placement that obeys the rules. No clues yet; gen_clues.dart adds them.
library;

import 'dart:math';

import '../data/cats.dart' show catKind;
import '../data/christmas.dart';
import '../data/settings.dart';
import '../engine/clue.dart';
import '../engine/model.dart';
import '../engine/objects.dart' show objectGroups;
import '../engine/openings.dart' show bottomEdge;
import 'gen_check.dart' show dryPier, narrowLine;
import 'gen_config.dart';
import 'gen_layout.dart';
import 'gen_station.dart';

const List<(String, String)> _names = <(String, String)>[
  ('Anna', 'Adam'), ('Bea', 'Ben'), ('Cora', 'Carl'), ('Dana', 'Dan'),
  ('Eva', 'Eli'), ('Faye', 'Finn'), ('Gina', 'Gus'), ('Hana', 'Hugo'),
  ('Ida', 'Ivan'), ('Jade', 'Jack'), ('Kira', 'Karl'), ('Lena', 'Leo'),
  ('Mia', 'Max'), ('Nora', 'Ned'), ('Olga', 'Otto'), ('Pia', 'Paul'),
  ('Rosa', 'Rex'), ('Sara', 'Sam'), ('Tina', 'Tom'), ('Uma', 'Uri'),
  ('Wanda', 'Will'), ('Zoe', 'Zak'), //
];

/// The silent piece of an everyday case has the letter V, which no suspect
/// can have (suspects take A to L, GEN-030), and a V-name: the name of the
/// mouse or the kitten in Cats mode. Until 2026-12-02 the V read as
/// "victim" (GEN-059).
const List<(String, String)> _silentNames = <(String, String)>[
  ('Vera', 'Victor'),
  ('Viola', 'Vince'),
  ('Vicky', 'Vlad'),
  ('Vanda', 'Val'),
];

/// The ways an object of each shape can lie: the squares it takes beside
/// its first one, as (rows down, columns right).
const Map<Shape, List<List<(int, int)>>> _lies =
    <Shape, List<List<(int, int)>>>{
      // One square: the first shape of a name that may stretch (the
      // waterfall, GEN-046 as amended on 2026-12-12).
      Shape.one: <List<(int, int)>>[<(int, int)>[]],
      Shape.two: <List<(int, int)>>[
        <(int, int)>[(0, 1)],
        <(int, int)>[(1, 0)],
      ],
      Shape.three: <List<(int, int)>>[
        <(int, int)>[(0, 1), (0, 2)],
        <(int, int)>[(1, 0), (2, 0)],
      ],
      Shape.ell: <List<(int, int)>>[
        <(int, int)>[(1, 0), (1, 1)],
        <(int, int)>[(0, 1), (1, 0)],
        <(int, int)>[(0, 1), (1, 1)],
        <(int, int)>[(1, 0), (1, -1)],
      ],
    };

/// The marks that tell the long objects of a scene apart, in the order
/// they are given. Until 2026-12-01 (audit) there were 35 and they went
/// round again, so that the 36th long object of a scene had the mark of the
/// first: two of one kind side by side would have read as one object of
/// four squares or more, which the parser refuses. A scene holds 225
/// squares at most (`GenConfig`), about a third of them objects, so no
/// scene comes near 61 long objects (23 at most, measured); the first 35
/// are as before, and no shipped case has more than fifteen, so the packs
/// did not change.
const String instanceTags =
    '123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';

/// The mark of the [n]th long object of a scene (from 0). Throws a
/// [RangeError] past the last mark rather than give one twice.
String instanceTag(int n) {
  RangeError.checkValidIndex(n, instanceTags, 'n');
  return instanceTags[n];
}

/// The kinds of object one area of [size] squares is furnished with: only
/// those that belong in it (GEN-029), and few of them, so a scene stays
/// easy to read. One long or cornered kind and one one-square kind where
/// the area lists both, so that the long ones are seen often and never
/// crowd the chairs and plants out (owner, 2026-12-01: "The aim is to have
/// visual variety"); a third kind from ten squares and a fourth from
/// twenty, where there is room to tell them apart. Until the evening of
/// 2026-12-01 it was any two.
///
/// [all] is every kind the area lists, already shuffled. [shown] is the
/// kind the area's name asks for and already has (GEN-048), or null: it is
/// one of the kinds, and the other is of the other sort, so a Bedroom is
/// a bed and a chair, the Pines a pine tree and a fallen tree.
List<KindSpec> _kindsFor(List<KindSpec> all, KindSpec? shown, int size) {
  final long = all.where((KindSpec k) => k.wide);
  final single = all.where((KindSpec k) => !k.wide);
  final out = <KindSpec>[
    ?shown,
    if (long.isNotEmpty && !(shown?.wide ?? false)) long.first,
    if (single.isNotEmpty && (shown?.wide ?? true)) single.first,
  ];
  final wanted = 2 + (size >= 10 ? 1 : 0) + (size >= 20 ? 1 : 0);
  for (final k in all) {
    if (out.length >= wanted) break;
    if (!out.contains(k)) out.add(k);
  }
  return out;
}

/// The rank of a home's rooms by the size they should have (GEN-086;
/// owner, 2026-12-10: "In principle the bathroom should be the smaller
/// room, and the livingroom the bigger room", ruled "Rule in the home
/// places"): a bathroom or a hall is never larger than a bedroom or a
/// kitchen, and the living room is the largest room of the scene. Read by
/// the English (UK) names of the areas, in any place that has them.
const Map<String, int> homeRoomRank = <String, int>{
  'Bathroom': 0,
  'Hall': 0,
  'Landing': 0,
  'Bedroom': 1,
  'Kitchen': 1,
  'Living Room': 2,
};

/// Whether areas [names] of sizes [sizes] (squares, one to one) keep
/// GEN-086: a room of a lower [homeRoomRank] is no larger than one of a
/// higher rank, a bathroom or a hall strictly smaller than a living room,
/// and a living room no smaller than any other area, home room or not.
/// Rooms without a rank (a Garage, a Reading Nook) are bound only by the
/// living room; an area that is not [measured] (an area outdoors, a
/// Garden or a Yard; the spine of a house laid out as a plan, GEN-090,
/// whose length is the house's) is not measured against it at all (owner,
/// 2026-12-10, night: "the Living Room is the largest ROOM, the Garden may
/// be bigger"; every area is measured when [measured] is not given). True
/// when no such rooms are present.
bool homeRoomsOk(List<String> names, List<int> sizes, {List<bool>? measured}) {
  for (var i = 0; i < names.length; i++) {
    final ri = homeRoomRank[names[i]];
    if (ri == null || measured != null && !measured[i]) continue;
    for (var j = 0; j < names.length; j++) {
      if (i == j || measured != null && !measured[j]) continue;
      final rj = homeRoomRank[names[j]];
      if (ri == 2) {
        if (sizes[i] < sizes[j]) return false;
        if (rj == 0 && sizes[i] <= sizes[j]) return false;
      } else if (rj != null && ri < rj && sizes[i] > sizes[j]) {
        return false;
      }
    }
  }
  return true;
}

/// Which of the area names drawn each region of a grid takes so that
/// [homeRoomsOk] holds (GEN-086): `order[a]` is the index, in [names], of
/// the name region `a` takes; the identity when the names keep the rule as
/// they stand, null when no assignment does. Regions of [sizes] squares.
/// Deterministic and without a random call: the living room's name moves
/// to the largest region, then a bathroom's or a hall's swaps with a
/// bedroom's or a kitchen's while it is the larger, then a bathroom's or a
/// hall's as large as the living room swaps with an unranked room's that
/// is smaller. Rooms without a rank keep their regions unless such a swap
/// needs one.
List<int>? homeRoomOrder(
  List<String> names,
  List<int> sizes, {
  List<bool>? measured,
}) {
  final n = names.length;
  final order = List<int>.generate(n, (int a) => a);
  // An area that is not measured (outdoors; a house plan's spine) keeps
  // its region and its name and is never compared (GEN-086 as amended on
  // the night of 2026-12-10).
  bool inside(int a) => measured == null || measured[order[a]];
  int? rankAt(int a) => inside(a) ? homeRoomRank[names[order[a]]] : null;
  void swap(int a, int b) {
    final t = order[a];
    order[a] = order[b];
    order[b] = t;
  }

  // 1. The living room to the largest region.
  final living = <int>[
    for (var a = 0; a < n; a++)
      if (rankAt(a) == 2) a,
  ];
  if (living.length > 1) return null;
  if (living.isNotEmpty) {
    var largest = living.single;
    for (var a = 0; a < n; a++) {
      if (inside(a) && sizes[a] > sizes[largest]) largest = a;
    }
    if (sizes[largest] > sizes[living.single]) swap(living.single, largest);
  }
  // 2. A bathroom or a hall never larger than a bedroom or a kitchen.
  var swapped = true;
  for (var guard = 0; swapped && guard < n * n; guard++) {
    swapped = false;
    for (var a = 0; a < n; a++) {
      if (rankAt(a) != 0) continue;
      for (var b = 0; b < n; b++) {
        if (rankAt(b) == 1 && sizes[a] > sizes[b]) {
          swap(a, b);
          swapped = true;
        }
      }
    }
  }
  // 3. A bathroom or a hall strictly smaller than the living room.
  if (living.isNotEmpty) {
    final lr = <int>[
      for (var a = 0; a < n; a++)
        if (rankAt(a) == 2) a,
    ].single;
    for (var a = 0; a < n; a++) {
      if (rankAt(a) != 0 || sizes[a] < sizes[lr]) continue;
      var moved = false;
      for (var u = 0; u < n && !moved; u++) {
        if (rankAt(u) == null && inside(u) && sizes[u] < sizes[lr]) {
          swap(a, u);
          moved = true;
        }
      }
      if (!moved) return null;
    }
  }
  final after = <String>[for (var a = 0; a < n; a++) names[order[a]]];
  final afterMeasured = measured == null
      ? null
      : <bool>[for (var a = 0; a < n; a++) measured[order[a]]];
  return homeRoomsOk(after, sizes, measured: afterMeasured) ? order : null;
}

/// Whether an outdoor area of one grid is shut in by areas indoors
/// (GEN-054): no square of it reaches the grid's outline through outdoor
/// squares. [has] says where the grid has a square, [areaOf] the area of
/// each (an index into [specs]).
bool _shutIn(
  List<List<bool>> has,
  List<List<int>> areaOf,
  List<AreaSpec> specs,
) {
  final rows = has.length;
  final cols = has.first.length;
  bool inside(int r, int k) =>
      r >= 0 && k >= 0 && r < rows && k < cols && has[r][k];
  bool outdoor(int r, int k) => inside(r, k) && !specs[areaOf[r][k]].indoor;
  const steps = <(int, int)>[(-1, 0), (1, 0), (0, -1), (0, 1)];
  final open = <(int, int)>{};
  final todo = <(int, int)>[];
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      if (!outdoor(r, k)) continue;
      if (steps.any(((int, int) d) => !inside(r + d.$1, k + d.$2))) {
        open.add((r, k));
        todo.add((r, k));
      }
    }
  }
  while (todo.isNotEmpty) {
    final (r, k) = todo.removeLast();
    for (final (dr, dk) in steps) {
      if (outdoor(r + dr, k + dk) && open.add((r + dr, k + dk))) {
        todo.add((r + dr, k + dk));
      }
    }
  }
  final reached = <int>{for (final (r, k) in open) areaOf[r][k]};
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      if (outdoor(r, k) && !reached.contains(areaOf[r][k])) return true;
    }
  }
  return false;
}

/// Whether two areas of water ([waterRooms]) of one grid share a side
/// (GEN-096; owner, 2026-12-11: "water masses should not be adjacent to
/// each other"). [has] says where the grid has a square, [areaOf] the area
/// of each (an index into [specs]).
bool _waterTouches(
  List<List<bool>> has,
  List<List<int>> areaOf,
  List<AreaSpec> specs,
) {
  final rows = has.length;
  final cols = has.first.length;
  bool wet(int r, int k) =>
      has[r][k] && waterRooms.contains(specs[areaOf[r][k]].name);
  for (var r = 0; r < rows; r++) {
    for (var k = 0; k < cols; k++) {
      if (!wet(r, k)) continue;
      if (r + 1 < rows && wet(r + 1, k) && areaOf[r + 1][k] != areaOf[r][k]) {
        return true;
      }
      if (k + 1 < cols && wet(r, k + 1) && areaOf[r][k + 1] != areaOf[r][k]) {
        return true;
      }
    }
  }
  return false;
}

/// Whether every line across of grid [d] not [taken] keeps a square a
/// person can stand on in the lines after [line] ([_drawPlacement]).
bool _ahead(CaseDef c, GridDef d, bool byRow, int line, List<bool> taken) {
  final lines = byRow ? d.rows : d.cols;
  for (var i = 0; i < taken.length; i++) {
    if (taken[i]) continue;
    var any = false;
    for (var l = line + 1; l < lines && !any; l++) {
      final cell = byRow ? d.cellAt[l][i] : d.cellAt[i][l];
      any = cell >= 0 && c.canOccupy(cell);
    }
    if (!any) return false;
  }
  return true;
}

/// Whether a grid of [c] cannot hold one person in each row and column
/// (as many as its shorter side): no set of open squares, one a row and
/// one a column, as large as that (GEN-100: an empty track leaves its line
/// one square, a car's things may close another). A matching of rows to
/// columns over the squares a person can stand on.
bool _deadLine(CaseDef c) {
  for (var g = 0; g < c.grids.length; g++) {
    final grid = c.grids[g];
    bool open(int r, int k) {
      final i = grid.cellAt[r][k];
      if (i < 0) return false;
      final kind = c.cells[i].kind;
      return kind < 0 || c.kinds[kind].canOccupy;
    }

    final colOf = List<int>.filled(grid.cols, -1);
    bool augment(int r, List<bool> seen) {
      for (var k = 0; k < grid.cols; k++) {
        if (!open(r, k) || seen[k]) continue;
        seen[k] = true;
        if (colOf[k] < 0 || augment(colOf[k], seen)) {
          colOf[k] = r;
          return true;
        }
      }
      return false;
    }

    var matched = 0;
    for (var r = 0; r < grid.rows; r++) {
      if (augment(r, List<bool>.filled(grid.cols, false))) matched++;
    }
    if (matched < min(grid.rows, grid.cols)) return true;
  }
  return false;
}

/// A scene, a cast and a rule-abiding placement, or null when this draw
/// did not work out (the caller draws again).
CaseDef? drawScene(GenConfig cfg, Random rnd) {
  final setting = findSetting(cfg.setting)!;
  // An area of two-grid cases only (the Landing, GEN-057) is left out of a
  // case of one grid.
  final areaPool = List<AreaSpec>.of(
    setting.areas.where(
      (AreaSpec s) => cfg.grids.length > 1 || !s.onlyWithGrids,
    ),
  )..shuffle(rnd);
  // One of two either-or areas (R26-6): the later in the pool leaves it.
  for (final MapEntry(:key, :value) in eitherAreas.entries) {
    final a = areaPool.indexWhere((AreaSpec s) => s.name == key);
    final b = areaPool.indexWhere((AreaSpec s) => s.name == value);
    if (a >= 0 && b >= 0) areaPool.removeAt(a > b ? a : b);
  }
  // The arrangement the scene is drawn by (GEN-089): the place's own, or
  // the one a picture test forces on the slot.
  final layout = cfg.layout ?? setting.layout;
  // A place's stream (GEN-094) is laid only by its plan, on the first grid
  // large enough and whole: it leaves the pool, so that no grid grows it as
  // a blob. No random call: the pool is shuffled as before.
  final streamName = layout is House ? layout.stream : null;
  final streamSpec = streamName == null
      ? null
      : areaPool.where((AreaSpec s) => s.name == streamName).firstOrNull;
  if (streamSpec != null) areaPool.remove(streamSpec);
  var streamLaid = false;
  // A station's engine on each grid that has it (GEN-100): its nose's two
  // squares and its cab's seat; and the way each grid's tracks run.
  final noses = <int, (List<(int, int)>, (int, int))>{};
  final tracksDown = <int, bool>{};
  // A ski resort's lift on each grid that has one (GEN-103): its line from
  // the Summit's end to the Car Park's.
  final lifts = <int, List<(int, int)>>{};

  final grids = <GridDef>[];
  final areas = <AreaDef>[];
  final areaSpecs = <AreaSpec>[];
  final cells = <Cell>[];
  final usedKinds = <KindSpec>[];
  var nextInstance = 0;

  for (var g = 0; g < cfg.grids.length; g++) {
    final (rows, cols) = cfg.grids[g];
    // Shape: true where the grid has a square.
    final has = List<List<bool>>.generate(
      rows,
      (_) => List<bool>.filled(cols, true),
    );
    // A station keeps its grid whole: its own missing squares are its
    // empty tracks (GEN-100), and a cut corner would read as one.
    if (cfg.irregular && layout is! StationLayout) {
      final corners = <int>[0, 1, 2, 3]..shuffle(rnd);
      for (final corner in corners.take(2)) {
        final cut = 1 + rnd.nextInt(2);
        for (var r = 0; r < cut; r++) {
          for (var k = 0; k < cut - r; k++) {
            final rr = corner < 2 ? r : rows - 1 - r;
            final kk = corner.isEven ? k : cols - 1 - k;
            has[rr][kk] = false;
          }
        }
      }
    }
    final count = has.fold(
      0,
      (int n, List<bool> row) => n + row.where((bool b) => b).length,
    );

    // Areas: seeds grown one square at a time until the grid is full.
    final left = areaPool.length - areaSpecs.length;
    final share = cfg.grids.length == 1 ? left : left ~/ (2 - g);
    // A plan may take more or fewer areas than this (the train: its cars
    // and the bands beside them), so the count is final only after it.
    var wanted = max(2, min(share, sqrt(count).round() - 1));
    // A setting with too few areas for this shape: no scene.
    if (areaSpecs.length + wanted > areaPool.length) return null;
    // In a case of two grids the areas go where the grids' names allow
    // (GEN-057): the one a grid is named after first, then those only this
    // grid may have, then those either may, each in the drawn order. No
    // random call: a case of one grid takes the areas as it always did.
    if (cfg.grids.length == 2) {
      final rest = areaPool.sublist(areaSpecs.length);
      int rank(AreaSpec s) => s.grid == g ? (s.namesGrid ? 0 : 1) : 2;
      final mine = rest
          .where((AreaSpec s) => s.grid == null || s.grid == g)
          .toList();
      // A stable sort keeps the drawn order within each rank.
      final ordered = <AreaSpec>[
        for (var r = 0; r < 3; r++) ...mine.where((AreaSpec s) => rank(s) == r),
      ];
      if (ordered.length < wanted) return null;
      final others = rest.where((AreaSpec s) => !ordered.contains(s));
      areaPool
        ..removeRange(areaSpecs.length, areaPool.length)
        ..addAll(<AreaSpec>[...ordered, ...others]);
    }
    final areaOf = List<List<int>>.generate(
      rows,
      (_) => List<int>.filled(cols, -1),
    );
    final first = areas.length;
    // An area takes the next letter; the water of a Cats case is closed:
    // no cat and no find on its bare floor (GEN-070). No random call: the
    // other modes draw as before.
    void adopt(AreaSpec spec) {
      areaSpecs.add(spec);
      areas.add(
        AreaDef(
          String.fromCharCode(65 + areas.length),
          spec.name,
          closed: cfg.cats && waterRooms.contains(spec.name),
        ),
      );
    }

    // A plan's areas: moved to the front of what is left of the pool, in
    // the plan's order, so that the next grid draws from the rest, then
    // adopted; false when a square the grid has was left out.
    bool take(List<AreaSpec> laid) {
      final rest = areaPool.sublist(areaSpecs.length)
        ..removeWhere(laid.contains);
      areaPool
        ..removeRange(areaSpecs.length, areaPool.length)
        ..addAll(<AreaSpec>[...laid, ...rest]);
      laid.forEach(adopt);
      for (var r = 0; r < rows; r++) {
        for (var k = 0; k < cols; k++) {
          if (has[r][k] && areaOf[r][k] < 0) return false;
        }
      }
      return true;
    }

    // The areas fill the grid by the place's plan (GEN-089, `Layout`): a
    // place with none seeds them at random and grows them square by square
    // as it always did, with the same random calls in the same order
    // (growBlobs); a house is laid out round its spine (GEN-090). A house
    // needs a grid five squares a side: on a smaller one (two 4 x 4 grids
    // at Hard) the band, the spine and the rooms leave no room for the
    // objects, so the areas grow free as in a place with no plan
    // (night of 2026-12-11; the Cabin).
    // And its band outdoors holds everyone who must stand outdoors
    // (GEN-071: Frosty, and the reindeer in a place with no room for
    // animals), each in a row and a column of their own: at Christmas, when
    // more of them must be taken than the band is deep, the areas grow
    // free too (the Cabin at 11 x 11 with the whole cast).
    final mustOut = cfg.lost == null
        ? 0
        : max(
            0,
            cfg.people -
                1 -
                christmasCast
                    .where(
                      (CastMember m) => setting.areas.any(
                        (AreaSpec a) => a.indoor && m.mayBeIn(a),
                      ),
                    )
                    .length,
          );
    final fits =
        rows >= 5 &&
        cols >= 5 &&
        (layout is House && !layout.band ||
            mustOut <= houseBandDepth(rows, cols));
    final plan = layout is House && !fits ? const OpenAir() : layout;
    // A ski resort lays its lift only on a grid that holds both its ends
    // (GEN-103); the other grid of a case of two grows in the open air.
    final resortPool = areaPool.sublist(areaSpecs.length);
    final resort =
        plan is Resort &&
        resortPool.any((AreaSpec s) => s.name == plan.summit) &&
        resortPool.any((AreaSpec s) => s.name == plan.base);
    switch (plan) {
      case Resort() when resort:
        final laid = layoutResort(
          plan: plan,
          areaOf: areaOf,
          has: has,
          pool: resortPool,
          wanted: wanted,
          first: first,
          rnd: rnd,
        );
        if (laid == null) return null;
        lifts[g] = laid.line;
        wanted = laid.specs.length;
        if (!take(laid.specs)) return null;
      case OpenAir():
        final free = <(int, int)>[
          for (var r = 0; r < rows; r++)
            for (var k = 0; k < cols; k++)
              if (has[r][k]) (r, k),
        ]..shuffle(rnd);
        for (var a = 0; a < wanted; a++) {
          final (r, k) = free[a];
          areaOf[r][k] = first + a;
          adopt(areaPool[areaSpecs.length]);
        }
        if (!growBlobs(
          areaOf: areaOf,
          has: has,
          count: count,
          filled: wanted,
          rnd: rnd,
        )) {
          return null; // The cut split the grid.
        }
      case House():
        // The stream on the first grid that is large enough and whole
        // (GEN-094), an area more than the grid's share.
        final withStream =
            streamSpec != null &&
            !streamLaid &&
            // A stream pinned to a grid (GEN-057: the Farm's in the Fields)
            // runs there in a case of two grids.
            (cfg.grids.length == 1 ||
                streamSpec.grid == null ||
                streamSpec.grid == g) &&
            min(rows, cols) >= streamGridMin &&
            !has.any((List<bool> row) => row.contains(false));
        final streamed = withStream
            ? layoutHouseWithStream(
                plan: plan,
                stream: streamSpec,
                areaOf: areaOf,
                has: has,
                pool: areaPool.sublist(areaSpecs.length),
                wanted: wanted,
                first: first,
                rnd: rnd,
              )
            : null;
        // A plan with no line for the stream (the Stable's buildings in two
        // strips on one grid) is laid without it.
        final laid =
            streamed ??
            layoutHouse(
              plan: plan,
              areaOf: areaOf,
              has: has,
              pool: areaPool.sublist(areaSpecs.length),
              wanted: wanted,
              first: first,
              rnd: rnd,
            );
        if (laid == null) return null;
        if (streamed != null) streamLaid = true;
        wanted = laid.length;
        if (!take(laid)) return null;
      case StationLayout():
        final laid = layoutStation(
          plan: plan,
          areaOf: areaOf,
          has: has,
          pool: areaPool.sublist(areaSpecs.length),
          first: first,
          rnd: rnd,
        );
        if (laid == null) return null;
        if (laid.nose case final List<(int, int)> at) {
          noses[g] = (at, laid.cab!);
        }
        tracksDown[g] = laid.down;
        wanted = laid.specs.length;
        if (!take(laid.specs)) return null;
      case Waterside():
        final laid = layoutWaterside(
          plan: plan,
          areaOf: areaOf,
          has: has,
          pool: areaPool.sublist(areaSpecs.length),
          wanted: wanted,
          first: first,
          rnd: rnd,
        );
        if (laid == null) return null;
        wanted = laid.length;
        if (!take(laid)) return null;
    }
    final sizes = List<int>.filled(wanted, 0);
    for (final row in areaOf) {
      for (final a in row) {
        if (a >= 0) sizes[a - first]++;
      }
    }
    if (sizes.any((int s) => s < 2 || s > count * 0.5)) return null;
    // The rooms of a home keep their sizes in order (GEN-086): no
    // bathroom or hall larger than a bedroom or a kitchen, the living room
    // the largest. The names move between the regions drawn rather than
    // the scene being drawn again (a redraw ran a slot of every pack out
    // of its 1500 draws on 2026-12-10). No random call: a scene that keeps
    // the rule as drawn is left as drawn; one that cannot keep it is no
    // scene.
    final order = homeRoomOrder(
      <String>[for (var a = 0; a < wanted; a++) areaSpecs[first + a].name],
      sizes,
      // Outdoors is not measured, nor the spine of a house plan (its
      // length is the house's, GEN-090).
      measured: <bool>[
        for (var a = 0; a < wanted; a++)
          areaSpecs[first + a].indoor &&
              !(layout is House && areaSpecs[first + a].name == layout.spine),
      ],
    );
    if (order == null) return null;
    final specsDrawn = <AreaSpec>[
      for (var a = 0; a < wanted; a++) areaSpecs[first + a],
    ];
    for (var a = 0; a < wanted; a++) {
      final spec = specsDrawn[order[a]];
      areaSpecs[first + a] = spec;
      areas[first + a] = AreaDef(
        areas[first + a].code,
        spec.name,
        closed: cfg.cats && waterRooms.contains(spec.name),
      );
    }
    // A room of water has room to be water (GEN-055), and every outdoor
    // room reaches the open air (GEN-054). No random call: a scene that
    // keeps both is drawn on as before.
    for (var a = 0; a < wanted; a++) {
      if (floorOf(areaSpecs[first + a].name, cfg.setting) == 'water' &&
          sizes[a] < waterRoomMin) {
        return null;
      }
    }
    if (_shutIn(has, areaOf, areaSpecs)) return null;
    // No two areas of water share a side (GEN-096): a scene grown free, or
    // laid by a plan, with a pond beside a stream is drawn again. No random
    // call.
    if (_waterTouches(has, areaOf, areaSpecs)) return null;

    // Objects: about a quarter of each area.
    final kindAt = List<List<int>>.generate(
      rows,
      (_) => List<int>.filled(cols, -1),
    );
    final instanceAt = List<List<String>>.generate(
      rows,
      (_) => List<String>.filled(cols, '.'),
    );
    // The lift (GEN-103): a pylon on every second square of its line from
    // the Summit's end, a ski chair on each square between two. Laid
    // before any room is furnished; no random call.
    final line = lifts[g];
    final liftKinds = layout is Resort ? layout.liftKinds : const <String>{};
    if (line != null && layout is Resort) {
      final ends = (
        areaSpecs[areaOf[line.first.$1][line.first.$2]].name,
        areaSpecs[areaOf[line.last.$1][line.last.$2]].name,
      );
      if (ends != (layout.summit, layout.base)) return null;
      int indexOf(String name) {
        final kind = setting.kinds.firstWhere((KindSpec x) => x.name == name);
        var index = usedKinds.indexOf(kind);
        if (index < 0) {
          index = usedKinds.length;
          usedKinds.add(kind);
        }
        return index;
      }

      for (var i = 0; i < line.length; i++) {
        final (r, k) = line[i];
        kindAt[r][k] = indexOf(liftPylonAt(i) ? layout.pylon : layout.chair);
      }
    }
    for (var a = 0; a < wanted; a++) {
      final spec = areaSpecs[first + a];
      // A station's engine holds its nose across its front line (one
      // object of two squares) and the driver's seat on one square of its
      // cab, nothing else (GEN-100).
      if (layout is StationLayout && spec.name == layout.engine) {
        final at = noses[g];
        if (at == null) return null;
        int indexOf(String name) {
          final kind = setting.kinds.firstWhere((KindSpec x) => x.name == name);
          var index = usedKinds.indexOf(kind);
          if (index < 0) {
            index = usedKinds.length;
            usedKinds.add(kind);
          }
          return index;
        }

        final nose = indexOf(layout.nose);
        final tag = instanceTag(nextInstance++);
        for (final (r, k) in at.$1) {
          kindAt[r][k] = nose;
          instanceAt[r][k] = tag;
        }
        kindAt[at.$2.$1][at.$2.$2] = indexOf(layout.cab);
        continue;
      }
      final drawnOrder = <(int, int)>[
        for (var r = 0; r < rows; r++)
          for (var k = 0; k < cols; k++)
            if (areaOf[r][k] == first + a) (r, k),
      ]..shuffle(rnd);
      // A station's room lays its things by the cars first, keeping bare
      // its squares by the platforms (for its door) and, last of all, by
      // an empty track, whose line has no other square (GEN-100). No
      // random call: the drawn order, sorted by that rank.
      int rank((int, int) p) {
        var best = 1;
        for (final (dr, dk) in steps) {
          final rr = p.$1 + dr;
          final kk = p.$2 + dk;
          if (rr < 0 || kk < 0 || rr >= rows || kk >= cols) continue;
          if (!has[rr][kk]) return 2;
          final s = areaSpecs[areaOf[rr][kk]];
          if (s.indoor &&
              !(layout as StationLayout).building.contains(s.name)) {
            best = 0;
          }
        }
        return best;
      }

      final mine =
          layout is StationLayout && layout.building.contains(spec.name)
          ? <(int, int)>[
              for (var r = 0; r < 3; r++)
                ...drawnOrder.where(((int, int) p) => rank(p) == r),
            ]
          : drawnOrder;
      // The lift's kinds stand only on its line (GEN-103).
      final listed =
          setting.kinds
              .where(
                (KindSpec x) => spec.allows(x) && !liftKinds.contains(x.name),
              )
              .toList()
            ..shuffle(rnd);
      if (listed.isEmpty) continue;
      final target = (mine.length * (0.2 + rnd.nextDouble() * 0.15)).round();
      // A long or cornered object may take a small area past its target:
      // two squares from an area of four, three from an area of eight. A
      // three-square bench in a room of five would leave nowhere to stand.
      // A car of a station, two squares wide, holds things on half its
      // squares at most, so that each reads clearly (GEN-100 as amended on
      // 2026-12-12; one square wide until then, it could be filled from end
      // to end).
      final car =
          layout is StationLayout &&
          spec.indoor &&
          !layout.building.contains(spec.name);
      final most = car
          ? mine.length ~/ 2
          : max(
              max(1, target),
              mine.length >= 8 ? 3 : (mine.length >= 4 ? 2 : 1),
            );
      // The lift's squares count as the area's things (GEN-103).
      var placed = mine.where(((int, int) p) => kindAt[p.$1][p.$2] >= 0).length;
      // The landmarks this area already has: one of each at most (GEN-045).
      final standing = <KindSpec>{};
      // How many of each kind it has: [kindsPerRoom] at most (GEN-056).
      final held = <KindSpec, int>{};

      // Lays one [kind] with its first square at (r, k) when it may stand
      // there; false when it may not. A kind that heads a furniture group
      // ([furnitureGroups], GEN-072) is laid only with one of its partners
      // the room lists on a free square beside it.
      bool lay(KindSpec kind, int r, int k) {
        if (kindAt[r][k] >= 0) return false;
        if (kind.once && standing.contains(kind)) return false;
        if ((held[kind] ?? 0) >= kindsPerRoom) return false;
        // A plank bridge crosses its stream from bank to bank, and never
        // stands beside another, where two would read as one (GEN-094).
        if (plankBridgeKinds.contains(kind.name)) {
          bool land(int rr, int kk) {
            if (rr < 0 || kk < 0 || rr >= rows || kk >= cols) return false;
            if (!has[rr][kk] || areaOf[rr][kk] < 0) return false;
            final s = areaSpecs[areaOf[rr][kk]];
            return !s.indoor && !waterRooms.contains(s.name);
          }

          if (!plankSpans(r, k, land)) return false;
          for (final (dr, dk) in steps) {
            final rr = r + dr;
            final kk = k + dk;
            if (rr < 0 || kk < 0 || rr >= rows || kk >= cols) continue;
            final at = kindAt[rr][kk];
            if (at >= 0 && usedKinds[at].name == kind.name) return false;
          }
        }
        bool free((int, int) d) {
          final rr = r + d.$1;
          final kk = k + d.$2;
          return rr >= 0 &&
              kk >= 0 &&
              rr < rows &&
              kk < cols &&
              areaOf[rr][kk] == first + a &&
              kindAt[rr][kk] < 0;
        }

        // In a car, two squares wide (GEN-100 as amended on 2026-12-12; the
        // owner: "two of a kind may face each other across the aisle (never
        // two in a row along one side)"): a thing lies along one lane, never
        // across the aisle; two of a kind never touch along a lane, and
        // touch across the aisle only face to face, over the same stretch
        // of the car.
        bool aisle(List<(int, int)> squares) {
          if (!car) return true;
          final down = tracksDown[g]!;
          int across((int, int) s) => down ? s.$2 : s.$1;
          int along((int, int) s) => down ? s.$1 : s.$2;
          if (squares.map(across).toSet().length > 1) return false;
          final same = usedKinds.indexOf(kind);
          if (same < 0) return true;
          bool mineAt(int rr, int kk) =>
              rr >= 0 &&
              kk >= 0 &&
              rr < rows &&
              kk < cols &&
              areaOf[rr][kk] == first + a &&
              !squares.contains((rr, kk)) &&
              kindAt[rr][kk] == same;
          final stretch = squares.map(along).toSet();
          for (final (sr, sk) in squares) {
            for (final d in const <int>[-1, 1]) {
              // Along the lane, into the next car too (GEN-056 holds over
              // a coupler: two in a row there read as one).
              final (lr, lk) = down ? (sr + d, sk) : (sr, sk + d);
              if (lr >= 0 &&
                  lk >= 0 &&
                  lr < rows &&
                  lk < cols &&
                  !squares.contains((lr, lk)) &&
                  kindAt[lr][lk] == same) {
                return false;
              }
              final (ar, ak) = down ? (sr, sk + d) : (sr + d, sk);
              if (!mineAt(ar, ak)) continue;
              final tag = instanceAt[ar][ak];
              final theirs = tag == '.'
                  ? <int>{along((ar, ak))}
                  : <int>{
                      for (final p in mine)
                        if (instanceAt[p.$1][p.$2] == tag) along(p),
                    };
              if (theirs.length != stretch.length ||
                  !theirs.containsAll(stretch)) {
                return false;
              }
            }
          }
          return true;
        }

        var rest = const <(int, int)>[];
        if (kind.stretches) {
          // A long or cornered object lies whole inside its area
          // (GEN-046), whichever way it fits; a name with two shapes (a
          // hedge in a line or round a corner, a waterfall on one square or
          // two) takes one of those that fit.
          final shapes = kind.shapes.toList()..shuffle(rnd);
          var found = false;
          for (final shape in shapes) {
            if (placed + shape.squares > most) continue;
            final ways = <List<(int, int)>>[
              for (final w in _lies[shape]!)
                // A kind of [acrossOnly] lies only across (GEN-046 as
                // amended: the fence, the bookcase since 2026-12-11, the
                // net, the waterfall and the staff counters since
                // 2026-12-12).
                if (!acrossOnly.contains(kind.name) ||
                    w.every(((int, int) d) => d.$1 == 0))
                  w,
            ]..shuffle(rnd);
            // A diving board has one end on the pool's edge and the other
            // over the water (GEN-050).
            bool mounts(List<(int, int)> w) =>
                !kind.mounted ||
                mountEnd(
                      <(int, int)>[
                        (r, k),
                        for (final (dr, dc) in w) (r + dr, k + dc),
                      ],
                      (int rr, int kk) =>
                          rr >= 0 &&
                          kk >= 0 &&
                          rr < rows &&
                          kk < cols &&
                          areaOf[rr][kk] == first + a,
                    ) !=
                    null;
            // A corner bench has one of its backs along its area's edge
            // (GEN-079).
            bool backs(List<(int, int)> w) =>
                !kind.cornerBack ||
                cornerBackOnEdge(
                  <(int, int)>[
                    (r, k),
                    for (final (dr, dc) in w) (r + dr, k + dc),
                  ],
                  (int rr, int kk) =>
                      rr >= 0 &&
                      kk >= 0 &&
                      rr < rows &&
                      kk < cols &&
                      areaOf[rr][kk] == first + a,
                );
            // A backed object of [wallBackedKinds] stands with its back on
            // a wall of its room (GEN-079 as amended on the night of
            // 2026-12-10): the wall above it lying across or on one
            // square (a wall beside a one-square one does too, the grid
            // mirrors its back to it), the wall left or right of it along
            // its whole length standing.
            bool backOnWall(List<(int, int)> w) {
              if (!wallBackedKinds.contains(kind.name)) return true;
              final squares = <(int, int)>[
                (r, k),
                for (final (dr, dc) in w) (r + dr, k + dc),
              ];
              bool outside(int rr, int kk) =>
                  rr < 0 ||
                  kk < 0 ||
                  rr >= rows ||
                  kk >= cols ||
                  !has[rr][kk] ||
                  areaOf[rr][kk] != first + a;
              final oneRow = squares.every((s) => s.$1 == r);
              final oneCol = squares.every((s) => s.$2 == k);
              if (!oneRow && !oneCol) return true; // Round a corner.
              if (oneRow) {
                if (squares.every((s) => outside(s.$1 - 1, s.$2))) {
                  return true;
                }
                if (squares.length == 1) {
                  return outside(r, k - 1) || outside(r, k + 1);
                }
                return false;
              }
              return squares.every((s) => outside(s.$1, s.$2 - 1)) ||
                  squares.every((s) => outside(s.$1, s.$2 + 1));
            }

            // A counter never shows the player its back: never across its
            // room's bottom wall (GEN-098); it takes another place.
            bool front(List<(int, int)> w) =>
                !counterKinds.contains(kind.name) ||
                !counterOnBottomWall(
                  <(int, int)>[
                    (r, k),
                    for (final (dr, dc) in w) (r + dr, k + dc),
                  ],
                  (int rr, int kk) =>
                      rr < 0 ||
                      kk < 0 ||
                      rr >= rows ||
                      kk >= cols ||
                      !has[rr][kk] ||
                      areaOf[rr][kk] != first + a,
                );

            // A window seat has its window on an outer wall of its room
            // indoors (GEN-080): above it lying across, left or right of it
            // standing. Never in a room outdoors.
            bool window(List<(int, int)> w) =>
                !windowSeatKinds.contains(kind.name) ||
                (spec.indoor &&
                    windowWall(
                          <(int, int)>[
                            (r, k),
                            for (final (dr, dc) in w) (r + dr, k + dc),
                          ],
                          (int rr, int kk) =>
                              rr < 0 ||
                              kk < 0 ||
                              rr >= rows ||
                              kk >= cols ||
                              !has[rr][kk] ||
                              !areaSpecs[areaOf[rr][kk]].indoor,
                        ) !=
                        null);
            // A footbridge crosses water from land to land (GEN-053).
            bool crosses(List<(int, int)> w) =>
                !bridgeKinds.contains(kind.name) ||
                spansWater(
                  <(int, int)>[
                    (r, k),
                    for (final (dr, dc) in w) (r + dr, k + dc),
                  ],
                  (int rr, int kk) {
                    if (rr < 0 || kk < 0 || rr >= rows || kk >= cols) {
                      return false;
                    }
                    if (!has[rr][kk]) return false;
                    final s = areaSpecs[areaOf[rr][kk]];
                    return !s.indoor && !waterRooms.contains(s.name);
                  },
                );
            // Two of one long kind never touch (GEN-056): side by side
            // they read as one object.
            final mine = usedKinds.indexOf(kind);
            bool apart(List<(int, int)> w) =>
                mine < 0 ||
                <(int, int)>[
                  (r, k),
                  for (final (dr, dc) in w) (r + dr, k + dc),
                ].every(
                  ((int, int) at) =>
                      const <(int, int)>[
                        (-1, 0),
                        (1, 0),
                        (0, -1),
                        (0, 1),
                      ].every(((int, int) d) {
                        final rr = at.$1 + d.$1;
                        final kk = at.$2 + d.$2;
                        return rr < 0 ||
                            kk < 0 ||
                            rr >= rows ||
                            kk >= cols ||
                            kindAt[rr][kk] != mine;
                      }),
                );
            final fit = ways.where(
              (List<(int, int)> w) =>
                  w.every(free) &&
                  mounts(w) &&
                  backs(w) &&
                  backOnWall(w) &&
                  front(w) &&
                  window(w) &&
                  crosses(w) &&
                  // In a car its own rule stands for GEN-056's.
                  (car
                      ? aisle(<(int, int)>[
                          (r, k),
                          for (final (dr, dc) in w) (r + dr, k + dc),
                        ])
                      : apart(w)),
            );
            if (fit.isEmpty) continue;
            rest = fit.first;
            found = true;
            break;
          }
          if (!found) return false;
        } else if (!aisle(<(int, int)>[(r, k)])) {
          return false;
        }
        // The partner of a group's head (GEN-072): a kind of one square the
        // room lists, that may stand here once more, on a free square of
        // the room beside the head.
        KindSpec? partner;
        (int, int)? partnerAt;
        final partners = <KindSpec>[
          for (final name in furnitureGroups[kind.name] ?? const <String>[])
            ...listed.where(
              (KindSpec p) =>
                  p.name == name &&
                  !p.wide &&
                  !(p.once && standing.contains(p)) &&
                  (held[p] ?? 0) < kindsPerRoom,
            ),
        ];
        final anyPartner = (furnitureGroups[kind.name] ?? const <String>[]).any(
          (String name) => listed.any((KindSpec p) => p.name == name),
        );
        if (anyPartner) {
          final body = <(int, int)>[
            (r, k),
            for (final (dr, dc) in rest) (r + dr, k + dc),
          ];
          final beside = <(int, int)>[
            for (final (br, bk) in body)
              for (final (dr, dc) in const <(int, int)>[
                (-1, 0),
                (0, 1),
                (1, 0),
                (0, -1),
              ])
                if (free((br + dr - r, bk + dc - k)) &&
                    !body.contains((br + dr, bk + dc)))
                  (br + dr, bk + dc),
          ];
          // A room that lists a partner but has none left to give, or no
          // square for it: the head is not laid (owner: prefer no table).
          if (partners.isEmpty || beside.isEmpty) return false;
          partner = partners[rnd.nextInt(partners.length)];
          partnerAt = beside[rnd.nextInt(beside.length)];
        }
        var index = usedKinds.indexOf(kind);
        if (index < 0) {
          index = usedKinds.length;
          usedKinds.add(kind);
        }
        kindAt[r][k] = index;
        placed++;
        standing.add(kind);
        held[kind] = (held[kind] ?? 0) + 1;
        if (rest.isNotEmpty) {
          final tag = instanceTag(nextInstance++);
          instanceAt[r][k] = tag;
          for (final (dr, dc) in rest) {
            kindAt[r + dr][k + dc] = index;
            instanceAt[r + dr][k + dc] = tag;
            placed++;
          }
        }
        if (partner != null && partnerAt != null) {
          var p = usedKinds.indexOf(partner);
          if (p < 0) {
            p = usedKinds.length;
            usedKinds.add(partner);
          }
          kindAt[partnerAt.$1][partnerAt.$2] = p;
          placed++;
          standing.add(partner);
          held[partner] = (held[partner] ?? 0) + 1;
        }
        return true;
      }

      // A room named after a thing shows that thing (GEN-048): one of the
      // area's must kinds is laid before anything else, the first of them
      // (they are shuffled) that finds room. When none does, in an area
      // too small for its bed, the scene is drawn again: the rule is not
      // dropped.
      KindSpec? shown;
      for (final kind in listed.where(spec.needs)) {
        for (final (r, k) in mine) {
          if (lay(kind, r, k)) {
            shown = kind;
            break;
          }
        }
        if (shown != null) break;
      }
      // A must kind that heads a furniture group is laid with its partner
      // too (GEN-072); a room with no square for both is drawn again, as
      // one with no room for its bed (GEN-048).
      if (shown == null && spec.must.isNotEmpty) return null;

      // A room indoors with no outer wall gets no window (GEN-087), so it
      // keeps a light of its own (GEN-088; owner, 2026-12-10, evening:
      // "Every room with no window gets one lamp"): one of the light kinds
      // it lists ([lightKinds]), laid before the rest on any free square.
      // A room that lists none, or has no square left after its must
      // kind, is left as it is: the rule asks for a lamp where one fits.
      bool outerWall() {
        for (final (r, k) in mine) {
          for (final (dr, dk) in const <(int, int)>[
            (-1, 0),
            (1, 0),
            (0, -1),
            (0, 1),
          ]) {
            final rr = r + dr;
            final kk = k + dk;
            // The board's bottom edge holds no window since 2026-12-18
            // (GEN-107), so it is no outer wall for the light either.
            if (dr == 1 && (rr >= rows || areaOf[rr][kk] < 0)) continue;
            if (rr < 0 || kk < 0 || rr >= rows || kk >= cols) return true;
            final b = areaOf[rr][kk];
            if (b < 0 || !areaSpecs[b].indoor) return true;
          }
        }
        return false;
      }

      // A natural space has no window at all (GEN-087 as amended on
      // 2026-12-11), so it keeps its candle or lantern wherever it lies.
      if (spec.indoor &&
          !lightKinds.contains(shown?.name) &&
          listed.any((KindSpec k) => lightKinds.contains(k.name)) &&
          (naturalRooms.contains(spec.name) || !outerWall())) {
        for (final kind in listed.where(
          (KindSpec k) => lightKinds.contains(k.name),
        )) {
          var lit = false;
          for (final (r, k) in mine) {
            if (lay(kind, r, k)) {
              lit = true;
              break;
            }
          }
          if (lit) break;
        }
      }

      final fits = _kindsFor(listed, shown, mine.length);
      // The area's long kind is tried first, so that it is seen where it
      // fits at all; after that, any of the area's kinds.
      var longDue = !(shown?.wide ?? false) && fits.any((KindSpec f) => f.wide);
      for (final (r, k) in mine) {
        if (placed >= max(1, target)) break;
        if (kindAt[r][k] >= 0) continue;
        // The kind drawn, or the area's other kind when the first is a
        // landmark that stands here already or has no room to lie.
        final any = fits[rnd.nextInt(fits.length)];
        final drawn = longDue ? fits.firstWhere((KindSpec f) => f.wide) : any;
        longDue = false;
        for (final kind in <KindSpec>[
          drawn,
          ...fits.where((KindSpec f) => f != drawn),
        ]) {
          if (lay(kind, r, k)) break;
        }
      }
      // A stream has two plank bridges (GEN-094; the most of one kind a
      // room holds, GEN-056): with one, in a Cats case, its row or column
      // would leave a cat one square. A stream with no room for a second
      // is drawn again. No random call: the squares are tried in the
      // order already drawn.
      if (spec.name == streamName) {
        for (final kind in listed.where(
          (KindSpec k) => plankBridgeKinds.contains(k.name),
        )) {
          for (final (r, k) in mine) {
            if ((held[kind] ?? 0) >= kindsPerRoom) break;
            lay(kind, r, k);
          }
          if ((held[kind] ?? 0) < kindsPerRoom) return null;
        }
      }
      // A car keeps a square for a person (GEN-100): bare, or a seat.
      if (car &&
          mine.every(
            ((int, int) p) =>
                kindAt[p.$1][p.$2] >= 0 && !usedKinds[kindAt[p.$1][p.$2]].sit,
          )) {
        return null;
      }
    }

    final cellAt = List<List<int>>.generate(
      rows,
      (_) => List<int>.filled(cols, -1),
    );
    for (var r = 0; r < rows; r++) {
      for (var k = 0; k < cols; k++) {
        if (!has[r][k]) continue;
        cellAt[r][k] = cells.length;
        cells.add(
          Cell(
            index: cells.length,
            grid: g,
            row: r,
            col: k,
            area: areaOf[r][k],
            kind: kindAt[r][k],
            instance: instanceAt[r][k],
          ),
        );
      }
    }
    final name = cfg.grids.length == 1
        ? setting.name.replaceAll(' ', '_')
        : setting.gridNames[g].replaceAll(' ', '_');
    grids.add(GridDef(name, rows, cols, cellAt));
  }

  final kinds = <ObjectKind>[
    for (final KindSpec k in usedKinds)
      // A Cats case reads the cat table (GEN-070), the others the people's.
      if (cfg.cats)
        ObjectKind(k.code, k.name, canOccupy: catKind(k).sit)
      else
        ObjectKind(k.code, k.name, canOccupy: k.sit),
  ];
  // The furniture tops a cat climbs (GEN-073): Cats only.
  final climb = <int>{
    if (cfg.cats)
      for (var i = 0; i < usedKinds.length; i++)
        if (catKind(usedKinds[i]).climb) i,
  };
  // The tractor's people sit at the back (GEN-077): not in Cats.
  final seat = <int>{
    if (!cfg.cats)
      for (var i = 0; i < usedKinds.length; i++)
        if (usedKinds[i].backSeat) i,
  };

  // Cast: suspects A, B, C... and, listed last, the silent piece with the
  // letter V (GEN-030). The silent piece is a thing to the rules and has
  // no look (GEN-059), so no look is drawn for it.
  final n = cfg.people;
  final lost = cfg.lost;
  final people = lost != null
      ? _christmasPeople(lost, n, rnd, looks: cfg.traits, areas: areaSpecs)
      : <Person>[];
  final silentName = lost != null
      ? _silentNames.first
      : _silentNames[rnd.nextInt(_silentNames.length)];
  if (lost == null) {
    people.addAll(<Person>[
      for (var p = 0; p < n; p++)
        () {
          final male = rnd.nextBool();
          final silent = p == n - 1;
          final (her, his) = silent ? silentName : _names[p];
          final name = male ? his : her;
          return Person(
            id: name[0],
            name: name,
            gender: male ? Gender.male : Gender.female,
            traits: cfg.traits && !silent ? _drawLooks(rnd) : const <String>{},
            isSilent: silent,
          );
        }(),
    ]);
  }

  // Fewer of the Christmas cast than the grid takes are open to its rooms
  // (GEN-071: no Frosty and, since the night of 2026-12-05, no reindeer in
  // a Snow Train): no case fits. The campaign gives such a place no slot
  // that large (`christmasPlaceFor`); a scene asked for one is not drawn.
  if (people.length < n) return null;
  final scene = CaseDef(
    id: cfg.id,
    setting: cfg.setting,
    grids: grids,
    areas: areas,
    kinds: kinds,
    cells: cells,
    openings: const <Opening>[],
    people: people,
    clues: const <Clue>[],
    noTouch: cfg.noTouch,
    lost: lost,
    barred: lost == null
        ? const <Barred>[]
        : christmasBarred(people, areaSpecs, usedKinds),
    climb: climb,
    seat: seat,
  );
  // A pier touches water (GEN-051): a scene whose Pier came out away from
  // the Sea, or without it, or on the other grid, is drawn again. The test
  // makes no random call, so a scene that keeps the rule is drawn as before.
  if (dryPier(scene) != null) return null;
  // In a Cats case every row and column keeps two squares a cat can take
  // (GEN-070): a closed water room or a run of blocking objects could leave
  // a line with none, which holds no case, or with one, which gives a cat
  // away at once. No random call, as above.
  if (cfg.cats && narrowLine(scene) != null) return null;
  // The doors of a place with a plan are a plan too (GEN-091): a tree from
  // the spine to every room, one door outside; a room that cannot be
  // joined through a bare-floor wall makes the scene a redraw.
  List<Opening>? planned;
  if (layout is! OpenAir) {
    planned = <Opening>[];
    // In a town the street, outdoors, is the root of the doors: every
    // building has its own door onto it and no door joins two buildings
    // or opens elsewhere (GEN-091 as amended on 2026-12-11).
    final town = layout is House && !layout.band ? layout : null;
    final indoor = <bool>[
      for (final s in areaSpecs) s.indoor || s.name == town?.spine,
    ];
    final spine = layout is House ? layout.spine : null;
    for (var g = 0; g < grids.length; g++) {
      // A station has doors of its own (GEN-100).
      if (layout is StationLayout) {
        final doors = stationDoors(scene, g, areaSpecs, layout, rnd);
        if (doors == null) return null;
        planned.addAll(doors);
        continue;
      }
      // A grid of a town with no street of its own (the Stable, whose
      // blocks have none; the Ship's Lower Deck) has its doors as a house
      // has them: the rooms joined as a tree, one door outside (night of
      // 2026-12-11: the Stable from 8 x 8 drew no scene, its four rooms in
      // two strips could not all open onto the first). No random call: a
      // grid whose rooms all open onto the first draws the same doors.
      final street =
          town != null &&
          scene.cells.any(
            (Cell x) => x.grid == g && scene.areas[x.area].name == town.spine,
          );
      final doors = planDoors(
        scene,
        g,
        indoor,
        spine,
        rnd,
        exitTo: street ? (int a) => false : null,
        chain: !street,
      );
      if (doors == null) return null;
      planned.addAll(doors);
    }
  }
  // Each door open or closed (GEN-097), by a hash of the case and the
  // door's place: no random call, so the rest of the draw falls as it did.
  // A station's engine has no window (GEN-104; owner, 2026-12-13, 14.jpeg:
  // "the window at row 1 col 4 has no purpose"): the board lights it as if
  // by two front and two side windows, none drawn. Dropped after the draw,
  // so the random calls fall as they did.
  bool engineWindow(Opening o) =>
      !o.isDoor &&
      layout is StationLayout &&
      areaSpecs[scene.cells[o.cell].area].name == layout.engine;
  final openings = <Opening>[
    for (final o in _drawOpenings(scene, areaSpecs, rnd, planned: planned))
      if (!engineWindow(o)) o.withClosed(doorClosed(scene.id, o.cell, o.side)),
  ];
  // Every line of a station's grid that must hold a person keeps a square
  // one can stand on (GEN-100): an empty track leaves its line one square,
  // and a search for a placement where a line has none would run on and
  // on. No random call: such a scene is no scene.
  if (layout is StationLayout && _deadLine(scene)) return null;
  // Nothing that stands up in front of a sofa's seat (R26-3).
  if (sofaFrontFault(scene) != null) return null;
  final solution = _drawPlacement(scene, rnd, prune: layout is StationLayout);
  if (solution == null) return null;
  return CaseDef(
    id: scene.id,
    setting: scene.setting,
    grids: grids,
    areas: areas,
    kinds: kinds,
    cells: cells,
    openings: openings,
    people: people,
    clues: const <Clue>[],
    noTouch: cfg.noTouch,
    lost: lost,
    solution: solution,
    barred: scene.barred,
    climb: climb,
    seat: seat,
  );
}

/// The rules of a Christmas case with [people] in rooms [areas] (by index,
/// as the case lists them) that keep some of the cast out of some rooms
/// (GEN-071; owner, 2026-12-05): the reindeer out of every room indoors
/// that is not for animals, Frosty out of every room indoors. A rule that
/// keeps nobody out of anything, because none of its cast is in the case
/// or every room is open to them, is not written. Since the later evening
/// of 2026-12-05 the same rules keep them off every vehicle of [kinds] (by
/// index, as the case lists them; "Never on any"), so a rule that keeps
/// them out of no room is still written when there is a vehicle.
List<Barred> christmasBarred(
  List<Person> people,
  List<AreaSpec> areas, [
  List<KindSpec> kinds = const <KindSpec>[],
]) {
  final out = <Barred>[];
  for (final (rule, stays) in const <(BarredRule, Stays)>[
    (BarredRule.animals, Stays.animalPlaces),
    (BarredRule.outdoors, Stays.outdoors),
  ]) {
    final who = <int>[
      for (var p = 0; p < people.length; p++)
        if (castOf(people[p])?.stays == stays) p,
    ];
    if (who.isEmpty) continue;
    final member = castOf(people[who.first])!;
    final where = <int>[
      for (var a = 0; a < areas.length; a++)
        if (!member.mayBeIn(areas[a])) a,
    ];
    final off = <int>[
      for (var k = 0; k < kinds.length; k++)
        if (!member.mayBeOn(kinds[k])) k,
    ];
    if (where.isNotEmpty || off.isNotEmpty) {
      out.add(Barred(rule, who, where, off));
    }
  }
  return out;
}

/// The member of the Christmas cast [p] is, or null for what is lost.
CastMember? castOf(Person p) => p.isSilent
    ? null
    : christmasCast.where((CastMember m) => m.id == p.id).firstOrNull;

/// The looks of one person in a case whose shape gives looks: a hat for
/// four in ten, glasses for three in ten, a scarf for three in ten, each
/// drawn on its own. The same for everyday people and for the Christmas
/// cast (owner, the evening of 2026-12-01: the same looks in every mode).
/// All three are always drawn for, so the next draw does not depend on
/// what came out.
Set<String> _drawLooks(Random rnd) {
  final hat = rnd.nextInt(100) < 40;
  final glasses = rnd.nextInt(100) < 30;
  final scarf = rnd.nextInt(100) < 30;
  return <String>{if (hat) 'hat', if (glasses) 'glasses', if (scarf) 'scarf'};
}

/// [n] - 1 of the Christmas cast in a drawn order and, listed last where
/// the silent piece is, what is lost.
///
/// With [looks] each of the cast is given looks for this case exactly as
/// everyday people are ([_drawLooks], GEN-042): drawn anew for every
/// case, so Santa has glasses in one and none in the next. Whoever is
/// drawn with a look ([CastMember.wears]) always has it.
///
/// A member no room of [areas] is open to (Frosty in the Snow Train, where
/// every room is indoors; GEN-071) is passed over for the next.
List<Person> _christmasPeople(
  String lost,
  int n,
  Random rnd, {
  required bool looks,
  required List<AreaSpec> areas,
}) {
  final cast = List<CastMember>.of(christmasCast)..shuffle(rnd);
  Person member(CastMember m) {
    final drawn = looks ? _drawLooks(rnd) : const <String>{};
    return Person(
      id: m.id,
      name: m.name,
      gender: m.male ? Gender.male : Gender.female,
      // Without looks, only what they are drawn with; listed in the
      // order of the three looks either way.
      traits: <String>{
        for (final String look in allLooks)
          if (m.wears.contains(look) || drawn.contains(look)) look,
      },
    );
  }

  return <Person>[
    for (final CastMember m
        in cast.where((CastMember m) => areas.any(m.mayBeIn)).take(n - 1))
      member(m),

    Person(
      id: lostId,
      name: lostPersonName(lost),
      gender: Gender.male,
      isSilent: true,
    ),
  ];
}

/// A door between some neighbouring areas where one fits ([doorFits],
/// GEN-044); the window of every window seat, on its squares' outer wall
/// (GEN-080 as amended on 2026-12-10: the seat "acts as a window", so a
/// clue counts it as one); and windows on the outer walls of every area
/// indoors (GEN-087; owner, 2026-12-10, evening: every room gets its
/// daylight): one for every [wallPerWindow] pieces of outer wall, the
/// seat's counted, [windowsAtMost] at most and one at least, spread along
/// the walls in reading order with a random place in each stretch. An
/// outer wall is the grid's outline or a wall to an area outdoors. The
/// doors are drawn first (their random calls come first) and kept last,
/// where no window took the wall. Until that evening a room had one
/// window at most, with a 45% chance, on the outline only, and kept it
/// only when a clue used it.
/// Of every hundred doors, about how many are closed (GEN-097; owner,
/// 2026-12-11, open and closed doors: "you can see through it if it's open
/// only"). Two in five: enough closed doors that the rule matters, enough
/// open ones that a statement still sees through a door.
const int closedDoorPercent = 40;

/// Whether the door on [side] of [cell] in the case [id] is closed
/// (GEN-097): an FNV-1a hash of the three, under [closedDoorPercent]. Not
/// a draw of the case's random numbers, so adding the rule moved no other
/// choice of a draw.
bool doorClosed(String id, int cell, Side side) {
  var h = 0x811c9dc5;
  for (final unit in '$id/$cell/${side.index}'.codeUnits) {
    h = ((h ^ unit) * 0x01000193) & 0xffffffff;
  }
  return h % 100 < closedDoorPercent;
}

List<Opening> _drawOpenings(
  CaseDef c,
  List<AreaSpec> specs,
  Random rnd, {
  List<Opening>? planned,
}) {
  final doors = <(int, int), List<Opening>>{};
  final walls = <int, List<(int, Side)>>{};
  bool outside(int cell) => cell < 0 || !specs[c.cells[cell].area].indoor;
  for (final cell in c.cells) {
    for (final side in Side.values) {
      final other = c.neighbor(cell.index, side);
      // A natural space (a cave, [naturalRooms]) has no window (GEN-087 as
      // amended on 2026-12-11); no door either, by [doorFits] and the plan.
      // The board's bottom edge has no wall since 2026-12-18, so
      // no window there either (GEN-107; owner, 2026-12-18, "No openings
      // there"): one would be drawn nowhere, yet a statement could stand
      // a person in front of it.
      if (specs[cell.area].indoor &&
          !naturalRooms.contains(specs[cell.area].name) &&
          outside(other) &&
          !bottomEdge(c, cell.index, side)) {
        walls.putIfAbsent(cell.area, () => <(int, Side)>[]).add((
          cell.index,
          side,
        ));
      }
      if (other >= 0 &&
          c.cells[other].area > cell.area &&
          doorFits(specs[cell.area], specs[c.cells[other].area])) {
        doors
            .putIfAbsent((cell.area, c.cells[other].area), () => <Opening>[])
            .add(Opening(cell.index, side, isDoor: true));
      }
    }
  }
  // The doors: the plan's (GEN-091) where the place has one, else a 45%
  // draw per pair of neighbouring areas, as always.
  final drawnDoors =
      planned ??
      <Opening>[
        for (final List<Opening> list in doors.values)
          if (rnd.nextInt(100) < 45) list[rnd.nextInt(list.length)],
      ];
  final openings = <Opening>[];
  final taken = <(int, Side)>{};
  final has = <int, int>{};
  // A planned door is sure: its wall is taken before any window.
  if (planned != null) {
    for (final door in planned) {
      final n = c.neighbor(door.cell, door.side);
      taken
        ..add((door.cell, door.side))
        ..add((n, Side.values[(door.side.index + 2) % 4]));
      openings.add(door);
    }
  }
  // The window seats' windows first (GEN-080).
  for (final group in objectGroups(c.cells, c.grids)) {
    final first = c.cells[group.first];
    if (!windowSeatKinds.contains(c.kinds[first.kind].name)) continue;
    final grid = c.grids[first.grid];
    final wall = windowWall(
      <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
      (int r, int k) =>
          r < 0 ||
          k < 0 ||
          r >= grid.rows ||
          k >= grid.cols ||
          outside(grid.cellAt[r][k]),
    );
    final side = switch (wall) {
      WindowWall.top => Side.north,
      WindowWall.left => Side.west,
      WindowWall.right => Side.east,
      null => null,
    };
    if (side == null) continue;
    for (final x in group) {
      openings.add(Opening(x, side, isDoor: false));
      taken.add((x, side));
    }
    has[first.area] = (has[first.area] ?? 0) + 1;
  }
  // Then the walls' windows, in area order (GEN-087).
  final areas = walls.keys.toList()..sort();
  for (final area in areas) {
    final pieces = walls[area]!.where((p) => !taken.contains(p)).toList();
    // A room of glass has twice the windows (GEN-087 as amended).
    final glass = glassRooms.contains(specs[area].name);
    final due =
        (walls[area]!.length / (glass ? wallPerGlassWindow : wallPerWindow))
            .ceil()
            .clamp(1, glass ? glassWindowsAtMost : windowsAtMost) -
        (has[area] ?? 0);
    for (var k = 0; k < due && pieces.isNotEmpty; k++) {
      final stretch = pieces.length / (due - k);
      final at = (rnd.nextDouble() * stretch).floor().clamp(
        0,
        pieces.length - 1,
      );
      final (cell, side) = pieces.removeAt(at);
      // The stretch before the window is spent too: the next window lies
      // further along the wall.
      pieces.removeRange(0, min(at, pieces.length));
      openings.add(Opening(cell, side, isDoor: false));
      taken.add((cell, side));
    }
  }
  // The doors last, where no window is: a square's side holds one opening
  // (the parser refuses two), seen from either room. A door onto the
  // garden gives way to the room's window; the door was drawn first, so
  // the random calls fall as they did.
  if (planned == null) {
    for (final door in drawnDoors) {
      final n = c.neighbor(door.cell, door.side);
      final back = (n, Side.values[(door.side.index + 2) % 4]);
      if (taken.contains((door.cell, door.side)) || taken.contains(back)) {
        continue;
      }
      openings.add(door);
    }
  }
  return openings;
}

/// Gives the people of [pos] its squares again so that nobody stands in a
/// room a rule keeps them out of (GEN-071): each keeps their square when
/// they may, and the others are matched to the squares left (augmenting
/// paths, people and squares in order). False when no such match exists;
/// [pos] is then left as it was.
bool _seatBarred(CaseDef c, List<int> pos) {
  final n = pos.length;
  if (<int>[
    for (var p = 0; p < n; p++)
      if (c.barredFrom(p, pos[p])) p,
  ].isEmpty) {
    return true;
  }
  final squares = List<int>.of(pos);
  // owner[s]: the person on squares[s]; mine[p]: the square of p.
  final owner = List<int>.filled(n, -1);
  final mine = List<int>.filled(n, -1);
  bool seat(int p, List<bool> seen) {
    // Their own square first, then the others in order.
    for (var k = -1; k < n; k++) {
      final s = k < 0 ? p : k;
      if (k == p || seen[s] || c.barredFrom(p, squares[s])) continue;
      seen[s] = true;
      if (owner[s] < 0 || seat(owner[s], seen)) {
        owner[s] = p;
        mine[p] = s;
        return true;
      }
    }
    return false;
  }

  for (var p = 0; p < n; p++) {
    if (!seat(p, List<bool>.filled(n, false))) return false;
  }
  for (var p = 0; p < n; p++) {
    pos[p] = squares[mine[p]];
  }
  return true;
}

/// One person per row and column on squares that can hold a person, the
/// silent piece alone with exactly one suspect.
List<int>? _drawPlacement(CaseDef c, Random rnd, {bool prune = false}) {
  final n = c.people.length;
  for (var attempt = 0; attempt < 300; attempt++) {
    final who = List<int>.generate(n, (int p) => p)..shuffle(rnd);
    final pos = List<int>.filled(n, -1);
    var next = 0;
    var ok = true;
    for (var g = 0; g < c.grids.length && ok; g++) {
      final d = c.grids[g];
      final byRow = d.rows <= d.cols;
      final lines = byRow ? d.rows : d.cols;
      final across = byRow ? d.cols : d.rows;
      final taken = List<bool>.filled(across, false);
      final chosen = List<int>.filled(lines, -1);
      bool fill(int line) {
        if (line == lines) return true;
        final order = List<int>.generate(across, (int i) => i)..shuffle(rnd);
        for (final i in order) {
          if (taken[i]) continue;
          final cell = byRow ? d.cellAt[line][i] : d.cellAt[i][line];
          if (cell < 0 || !c.canOccupy(cell)) continue;
          taken[i] = true;
          chosen[line] = cell;
          // A station (GEN-100, [prune]) looks ahead: every line across
          // still free keeps an open square in the lines left, or this
          // choice is not followed. An empty track leaves its line one
          // square, and the search would otherwise try every order of the
          // other lines before it found that out. No random call.
          if ((!prune || lines != across || _ahead(c, d, byRow, line, taken)) &&
              fill(line + 1)) {
            return true;
          }
          taken[i] = false;
        }
        return false;
      }

      ok = fill(0);
      for (var line = 0; line < lines && ok; line++) {
        pos[who[next++]] = chosen[line];
      }
    }
    if (!ok) return null; // No placement fits this scene at all.
    // Somebody a rule keeps out of the room of their square (GEN-071)
    // changes square with somebody else, without a random call, or the
    // squares are drawn again. A case with no such rule draws as before.
    if (c.barred.isNotEmpty && !_seatBarred(c, pos)) continue;
    if (c.answerIn(pos) < 0) continue;
    if (c.noTouch) {
      var touch = false;
      for (var p = 0; p < n && !touch; p++) {
        for (var q = 0; q < p && !touch; q++) {
          touch = c.touching(pos[p], pos[q]);
        }
      }
      if (touch) continue;
    }
    return pos;
  }
  return null;
}

/// The sofas whose seat faces a square (R26-3).
const Set<String> sofaKinds = <String>{
  'two-seat sofa', 'long sofa', 'corner sofa', //
};

/// What may lie in front of a sofa: flat things (owner, 2026-12-14, R26-3:
/// "a rug in front of a sofa is good").
const Set<String> flatKinds = <String>{'round rug', 'long rug', 'mat'};

/// The first square in front of a sofa's seat in [c] that holds something
/// standing, as text, or null (owner, 2026-12-14, R26-3, input/27.jpeg: an
/// armchair right in front of the long sofa). In front: the row below a
/// sofa lying across (its drawing faces the viewer); beside one standing,
/// the side away from its room's wall, both sides when neither is a wall;
/// the empty quarter inside a corner sofa.
String? sofaFrontFault(CaseDef c) {
  int? at(Cell x, int dr, int dk) {
    final g = c.grids[x.grid];
    final r = x.row + dr;
    final k = x.col + dk;
    if (r < 0 || k < 0 || r >= g.rows || k >= g.cols) return null;
    final i = g.cellAt[r][k];
    return i < 0 || c.cells[i].area != x.area ? null : i;
  }

  for (final group in objectGroups(c.cells, c.grids)) {
    final first = c.cells[group.first];
    if (first.kind < 0 || !sofaKinds.contains(c.kinds[first.kind].name)) {
      continue;
    }
    final squares = <Cell>[for (final i in group) c.cells[i]];
    final rows = squares.map((Cell x) => x.row).toSet();
    final cols = squares.map((Cell x) => x.col).toSet();
    final front = <int?>[];
    if (rows.length == 1 && cols.length > 1) {
      for (final x in squares) {
        front.add(at(x, 1, 0));
      }
    } else if (cols.length == 1 && rows.length > 1) {
      final wallLeft = squares.every((Cell x) => at(x, 0, -1) == null);
      final wallRight = squares.every((Cell x) => at(x, 0, 1) == null);
      for (final x in squares) {
        if (!wallLeft || wallRight) front.add(at(x, 0, -1));
        if (!wallRight || wallLeft) front.add(at(x, 0, 1));
      }
    } else if (rows.length == 2 && cols.length == 2) {
      final r0 = rows.reduce((a, b) => a < b ? a : b);
      final k0 = cols.reduce((a, b) => a < b ? a : b);
      for (final dr in const <int>[0, 1]) {
        for (final dk in const <int>[0, 1]) {
          if (squares.any((Cell x) => x.row == r0 + dr && x.col == k0 + dk)) {
            continue;
          }
          front.add(at(first, r0 + dr - first.row, k0 + dk - first.col));
        }
      }
    } else {
      for (final x in squares) {
        front.add(at(x, 1, 0));
      }
    }
    for (final i in front) {
      if (i == null || group.contains(i)) continue;
      final y = c.cells[i];
      if (y.kind < 0 || flatKinds.contains(c.kinds[y.kind].name)) continue;
      return '${c.kinds[y.kind].name} in front of the '
          '${c.kinds[first.kind].name} (row ${y.row + 1}, column ${y.col + 1})';
    }
  }
  return null;
}
