/// How the objects of a board are laid on their squares, in the order they
/// are drawn, with the shadows and the reflections the game makes from them
/// (owner, 2026-12-11; docs/ArtStyle.md sections 1, 9, 10 and 11;
/// docs/features/BoardLife.md). Taken out of `case_grid.dart` so that its
/// painter and the shadow layer lay a drawing the same way.
library;

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import '../data/christmas.dart' show floorOf;
import '../data/periods.dart';
import '../data/settings.dart' show WindowWall, plankBridgeKinds, trainNoseKind;
import '../data/table_tops.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import 'anchors.dart';
import 'art.dart';
import 'board_life.dart';
import 'case_grid.dart' show GridGeometry, drawnDepth;
import 'facing.dart';
import 'grid_light.dart';
import 'station_paint.dart' show StationPlan;

/// How large the top of a blank table is drawn, as a share of a square,
/// when its drawing is not on the art grid (a canvas other than 32 wide:
/// the tops before the second phone review of 2026-12-11, docs/Art.md
/// 12.62: "about half a square"). A top on the art grid, a canvas of one
/// square with the thing at its real size, is laid at one square, never
/// scaled down (owner, that review: tops "should have the same pixel size
/// as the rest of the drawing, not just smaller, but less pixels too").
const double topShare = 0.5;

/// The most a drawing on the art grid may rise into the square above, in
/// art pixels (docs/ArtStyle.md 9: "up to 10").
const int maxRise = 10;

/// The kinds whose drawing rises into the square above (docs/ArtStyle.md
/// 9, the owner's list of 2026-12-11).
const Set<String> risingKinds = <String>{
  'tree', 'apple tree', 'pine tree', 'fir tree', 'palm', 'bamboo', //
  'street lamp', 'floor lamp', 'ski lift', 'waterfall', 'wardrobe',
  'bookcase', 'bookshelf', 'larder shelves', 'toy shelf', 'sweet jar shelf',
  'clock', 'mannequin', 'statue', 'cat tree', 'plant', 'kiosk', 'fireplace',
  'chimney', 'clothes rack', 'umbrella', 'stall', 'flower stall', 'tent',
  'slide', 'swing', 'volleyball net', 'washing line', 'haystack', 'fountain',
};

/// How far a drawing on the art grid of 32 rises above its squares, in art
/// pixels, when it is one: [w] by [h] pixels for [across] by [down]
/// squares, its width exactly 32 a square and its height 32 a square plus
/// a rise of 0 to [maxRise]. Null for a drawing that is not on the grid
/// (every drawing in use on 2026-12-11, stored at 80 a square), which keeps
/// its old fit: 0.88 of its square, or (n - 0.1) by 0.95 for a long one.
int? gridRise(int w, int h, int across, int down) {
  if (w != gridArt * across) return null;
  final rise = h - gridArt * down;
  return rise < 0 || rise > maxRise ? null : rise;
}

/// The art grid of the PixelLab drawings, put in on 2026-12-12: 64 art
/// pixels a square (docs/ArtSpecPixelLab.md 2, docs/Art.md 13), rising up
/// to one square above their squares ([pixelLabRise]).
const int pixelLabArt = 64;
const int pixelLabRise = 64;

/// The art grid a drawing of [w] by [h] pixels for [across] by [down]
/// squares is on, and how far it rises above its squares in that grid's
/// art pixels: the grid of 32 ([gridRise]) or the PixelLab grid of 64, its
/// width exactly a grid a square and its height a grid a square plus a rise
/// of 0 to the grid's most. Null for a drawing on neither (stored at 80 a
/// square), which keeps its old fit. The caller gives [across], so a
/// drawing 64 wide of one square (PixelLab) is never taken for one 64 wide
/// of two squares (the grid of 32).
(int, int)? artGridOf(int w, int h, int across, int down) {
  final rise = gridRise(w, h, across, down);
  if (rise != null) return (gridArt, rise);
  if (w != pixelLabArt * across) return null;
  final up = h - pixelLabArt * down;
  return up < 0 || up > pixelLabRise ? null : (pixelLabArt, up);
}

/// The size of an art pixel on a square of [cell] logical pixels and a
/// screen of [dpr] device pixels to a logical one, for a drawing on the
/// art grid of [grid] a square: a whole number of device pixels where that
/// loses at most 15% of the square (docs/ArtStyle.md 1: "the view draws an
/// art pixel as a whole number of device pixels"), else the exact [grid]th
/// of the square.
double artPixelOf(double cell, double dpr, [int grid = gridArt]) {
  final exact = cell / grid;
  final device = exact * dpr;
  final whole = device.floor();
  if (whole >= 1 && whole / device >= 0.85) return whole / dpr;
  return exact;
}

/// The art pixel of a top drawn [share] of its size at most (under 1: it is
/// wider than its table's face), from the board's art pixel [p] on a
/// screen of [dpr]: a whole number of device pixels fewer where [p] is one
/// (at least one device pixel), so that the top stays on the device's
/// pixel grid; else [p] times [share] (the emulator audit of 2026-12-12: a
/// cake wider than its bar). [p] itself where [share] is 1 or more.
double shrunkPixel(double p, double dpr, double share) {
  if (share >= 1) return p;
  final device = p * dpr;
  final whole = device.roundToDouble();
  if ((device - whole).abs() > 1e-6) return p * share;
  return math.max(1.0, (whole * share).floorToDouble()) / dpr;
}

/// How far a counter where staff stand is drawn below its place, how far
/// the head of whoever stands behind it is lifted, and from how far down
/// its square the counter is drawn again over that head, as shares of a
/// square (GEN-099; owner, 2026-12-11, "Behind: on its square").
const double behindDrop = 0.15;
const double behindLift = 0.15;
const double behindFront = 0.62;

/// How far a one-square drawing stands above its square's bottom edge, as a
/// share of a square, by kind; every other kind stands on it. The bicycle's
/// wheels sat on the edge, reading as on the square below (owner,
/// 2026-12-12, input/10.jpeg: "the bicycle drawn about 10% of a square up
/// from the square's bottom edge").
const Map<String, double> kindLift = <String, double>{'bicycle': 0.10};

/// One object as it is laid on the board: its drawing, the middle and size
/// of the drawing before it is turned, its quarter turns and mirrors, what
/// it may not leave (its own squares; null for none) and the box it covers
/// once turned.
class ObjectLayout {
  const ObjectLayout({
    required this.image,
    required this.centre,
    required this.size,
    required this.box,
    required this.group,
    required this.kind,
    this.turns = 0,
    this.flipX = false,
    this.flipY = false,
    this.clip,
    this.tops = const <(ui.Image, Rect)>[],
  });

  /// The things laid on a blank table ([Art.top]) and where, upright: one
  /// a square of a straight table, one on a cornered table's elbow; none
  /// for anything else.
  final List<(ui.Image, Rect)> tops;

  final ui.Image image;
  final Offset centre;
  final Size size;
  final int turns;
  final bool flipX;
  final bool flipY;
  final Path? clip;

  /// Where the drawing lies on the board, turned: its bottom is the foot
  /// of the object (docs/ArtStyle.md 2: every object stands on its
  /// squares' bottom).
  final Rect box;

  final List<int> group;
  final String kind;
}

/// The objects of a case as one grid shows them, on squares of
/// [g]'s size.
class BoardObjects {
  BoardObjects(
    this.c,
    this.g,
    this.art, {
    required this.wallShare,
    this.dpr = 1,
    this.labels = const <Rect>[],
  });

  /// The boxes of the area names' tabs on this grid, in squares from the
  /// grid's top left (a box from 0.5 to 2 across is half a square in from
  /// the first column to the end of the second): a top on a table keeps out
  /// of them where it can ([_topRects]; the emulator audit of 2026-12-12, a
  /// plate hidden under "Restaurant" on Normal 94). Laid without people,
  /// so that a top never moves as a piece is placed.
  final List<Rect> labels;

  final CaseDef c;
  final GridGeometry g;
  final Art? art;

  /// How thick a wall is, as a share of a square (the window seat is laid
  /// onto it).
  final double wallShare;

  /// Device pixels to a logical pixel ([artPixelOf]).
  final double dpr;

  /// Whether [group] is a counter where staff stand lying across one row:
  /// it sits lower in its squares, the head of whoever is behind it over
  /// its top (GEN-099; owner, 2026-12-11, on
  /// output/scratch/more30/counter_options.png: "Behind: on its square").
  /// One standing or turning a corner shows the head over it, as a bed.
  bool lowCounter(List<int> group) =>
      c.kinds[c.cells[group.first].kind].behind &&
      group.every((int x) => c.cells[x].row == c.cells[group.first].row);

  /// The squares of the object each square is part of.
  late final Map<int, List<int>> groups = <int, List<int>>{
    for (final group in objectsOf(c))
      for (final x in group) x: group,
  };

  /// Which drawing each object is shown with, by its first square.
  late final Map<int, int> variants = variantsOf(c);

  /// The squares of the station cars on each grid (GEN-100), by grid.
  late final Map<int, Set<int>> _cars = <int, Set<int>>{
    for (var i = 0; i < c.grids.length; i++)
      i: StationPlan.of(c, i)?.carCells ?? const <int>{},
  };

  /// Whether a tall thing on [square] may rise into the square above it
  /// (docs/ArtStyle.md 9): not past the grid's top edge into the column
  /// numbers, nor over the bare rails of a station or a cut corner, nor
  /// over the object standing there, nor into a car's shell from outside
  /// it or into another car (the board review of 2026-12-12: street lamps
  /// in the column numbers, in the 1st Class and the Buffet, over a bin).
  /// The view, not the generator, keeps to it: refusing those squares to
  /// every tall kind would have changed nearly every case of every pack.
  ///
  /// Nor over the wall at the top of its room into the area above (the
  /// gameplay audit of 2026-12-12, A-09: the Hotel's piano, the Farm's log
  /// pile and tractor rose half a square into the Lobby and the Field,
  /// which then looked taken): there its rise stops at the wall's far edge
  /// ([riseOverWall]), as the sofa's does.
  bool mayRise(int square) {
    final x = c.cells[square];
    final grid = c.grids[x.grid];
    if (x.row == 0) return false;
    final above = grid.cellAt[x.row - 1][x.col];
    if (above < 0) return false;
    final y = c.cells[above];
    if (y.kind >= 0) return false;
    if (y.area != x.area) return false;
    final cars = _cars[x.grid]!;
    if (cars.contains(square) || cars.contains(above)) {
      return y.area == x.area;
    }
    return true;
  }

  /// How far, as a share of a square, a drawing on [square] may rise over
  /// the wall at its top: up to the wall's far edge (half its thickness
  /// past the line), never into the area above (the gameplay audit of
  /// 2026-12-12, A-09). None where no wall is there, and none where the
  /// square above holds a standing object of the other room: there the
  /// drawing stops short of the wall, which stays whole between the two
  /// (A-03: on Easy 1 the Hall's wardrobe covered the wall up to the
  /// Kitchen's worktop and the two read as one cabinet). A flat thing
  /// above (a rug) does not keep the wall clear.
  double riseOverWall(int square) {
    if (!c.isWall(square, Side.north)) return 0;
    return wallKeptClear(square) ? -wallShare / 2 : wallShare / 2;
  }

  /// Whether the wall at the top of [square] is kept clear of its drawing
  /// ([riseOverWall]): a wall is there, and a standing object of the area
  /// above stands just above it.
  bool wallKeptClear(int square) {
    if (!c.isWall(square, Side.north)) return false;
    final x = c.cells[square];
    if (x.row == 0) return false;
    final above = c.grids[x.grid].cellAt[x.row - 1][x.col];
    if (above < 0) return false;
    final k = c.cells[above].kind;
    return k >= 0 && !flatKinds.contains(c.kinds[k].name);
  }

  /// The period of the case's place (docs/Art.md 12.65).
  late final Period period = periodOf(c.setting);

  final Paint paint = Paint()..filterQuality = artFilter;

  /// The objects of grid [grid] in the order they are drawn (owner,
  /// 2026-12-11: "first floor, then grid lines, then objects from top to
  /// bottom, so objects below appear on top of objects above";
  /// docs/ArtStyle.md 9): by the row their bottom stands on, then from the
  /// left.
  List<List<int>> order(int grid) => _orders[grid] ??= _order(grid);
  final Map<int, List<List<int>>> _orders = <int, List<List<int>>>{};

  List<List<int>> _order(int grid) {
    final out = <List<int>>[
      for (final group in objectsOf(c))
        if (c.cells[group.first].grid == grid) group,
    ];
    (int, int) key(List<int> group) {
      var bottom = 0;
      var left = 1 << 20;
      for (final i in group) {
        final x = c.cells[i];
        bottom = math.max(bottom, x.row);
        left = math.min(left, x.col);
      }
      return (bottom, left);
    }

    out.sort((List<int> a, List<int> b) {
      final (ra, ka) = key(a);
      final (rb, kb) = key(b);
      return ra != rb ? ra.compareTo(rb) : ka.compareTo(kb);
    });
    return out;
  }

  /// The drawing frame of [base] at [t] for the object on [square] of
  /// [kind]: a flame's palette swap ([Art.framesOf]), or the drawn frames
  /// `<key>_f1`... of [key] (docs/ArtStyle.md 11). Still: [base].
  ui.Image _framed(
    ui.Image base,
    String key,
    String kind,
    int square,
    double? t,
  ) {
    if (t == null) return base;
    // Drawn frames first: a waterfall's `_f1`... replace its code-made
    // fall once they are drawn (owner, 2026-12-11).
    final drawn = <ui.Image>[];
    for (var n = 1; ; n++) {
      final f = art?.inPeriod('${key}_f$n', period);
      if (f == null) break;
      drawn.add(f);
    }
    if (drawn.isNotEmpty) {
      return drawn[drawnFrameAt(kind, square, drawn.length, t)];
    }
    final swapped = art?.framesOf(base);
    if (swapped == null) return base;
    if (fallKinds.contains(kind)) {
      return swapped[drawnFrameAt(kind, square, swapped.length, t)];
    }
    return swapped[flickerAt(square, t) % swapped.length];
  }

  /// The tops laid on the blank tables (TODO 332, `table_tops.dart`): for
  /// each table object by its first square, the top's drawing, the n-th
  /// table of its room taking the n-th top of the room's list round and
  /// round (the first preferred) among those drawn. None for a table whose
  /// room's tops are none of them drawn: that table keeps its own drawing.
  /// Each place also carries its narrow tops in the same turn
  /// ([narrowKindTops], [narrowTops], [defaultNarrowTops]), taken where none
  /// of its own fits its face ([_topRects]; owner, 2026-12-12, "Small items
  /// for them").
  late final Map<int, List<(List<ui.Image>, List<ui.Image>)>> _tops = () {
    final art = this.art;
    final out = <int, List<(List<ui.Image>, List<ui.Image>)>>{};
    if (art == null) return out;
    final seen = <int, int>{};
    for (final group in objectsOf(c)) {
      final first = c.cells[group.first];
      final kind = c.kinds[first.kind].name;
      if (!tableKinds.contains(kind)) continue;
      final room = c.areas[first.area].name;
      // The kind's own tops first (a counter's till), then the room's.
      final names = kindTops[kind] ?? tableTops[room] ?? defaultTops;
      final drawn = <ui.Image>[
        for (final name in names)
          if (art.top(name, period) case final ui.Image t) t,
      ];
      if (drawn.isEmpty) continue;
      // Narrow tops for a table standing down the board only (two squares
      // or more in one column): a one-square table keeps its own tops,
      // smaller where need be (its plates, the owner's of 2026-12-11).
      final standing =
          group.length > 1 &&
          group.every((int x) => c.cells[x].col == first.col);
      final narrow = <ui.Image>[
        if (standing)
          for (final name
              in narrowKindTops[kind] ?? narrowTops[room] ?? defaultNarrowTops)
            if (art.top(name, period) case final ui.Image t) t,
      ];
      // One a square of a straight table, one on a cornered one's elbow
      // (the second phone review of 2026-12-11: tops at their real size,
      // so a long counter carries one a square).
      final cells = <(int, int)>[
        for (final i in group) (c.cells[i].row, c.cells[i].col),
      ];
      final count = group.length > 1 && lieOf(cells).corner ? 1 : group.length;
      final n = seen[first.area] = (seen[first.area] ?? -1) + 1;
      // Each place its own top first, then the room's others in their
      // order: one too wide for the table's face gives way to the next
      // that fits ([_topRects]; the emulator audit of 2026-12-12).
      List<ui.Image> turned(List<ui.Image> all, int i) => <ui.Image>[
        for (var k = 0; k < all.length; k++) all[(n + i + k) % all.length],
      ];
      out[group.first] = <(List<ui.Image>, List<ui.Image>)>[
        for (var i = 0; i < count; i++) (turned(drawn, i), turned(narrow, i)),
      ];
      seen[first.area] = n + count - 1;
    }
    return out;
  }();

  /// Where the tops of a blank table lie ([ObjectLayout.tops]): standing
  /// on the table's top surface ([Art.topFace], measured from the blank
  /// drawing; its visible part's upper half where it was not measured),
  /// [tops] spread along it, one a part, each its foot (the bottom middle
  /// of its visible part, [Art.figureBox]) a fifth of the way up from the
  /// part's front edge; turned and mirrored as the drawing is, the top
  /// itself upright. A top on an art grid (a canvas 32 wide, or 64 for
  /// PixelLab's, docs/Art.md 13) is laid at one square, at its grid's art
  /// pixel, any other at [topShare] of a square (the second phone review of 2026-12-11: "in a weird position
  /// at the bottom of the countertop", "drawn too small").
  ///
  /// Since the emulator audit of 2026-12-12 (tops over the wall into the
  /// room above, a cake wider than its bar, a plate under a name):
  ///
  /// - a top steps down towards the face's front edge (its foot never past
  ///   it) until it is under the top of its table's squares and out of the
  ///   box of an area's name ([labels]), then aside along its part out of
  ///   a name's box; what still rises past the squares is cut by
  ///   [paintLayout];
  /// - each place takes the first of its tops (its own, then the room's
  ///   others) that is no wider than its part of the face and stands clear
  ///   so; else, of all of them, each no wider than the part (drawn
  ///   smaller where need be, its art pixel a whole number of device pixels
  ///   fewer, [shrunkPixel], so it stays on the board's pixel grid), the
  ///   one least hidden (cut, or under a name);
  /// - on a table standing down the board, where none of its tops fits
  ///   across its part at its own size, the place takes its narrow tops
  ///   instead, the same way, when one of them fits: drawn at the board's
  ///   full art pixel, one square, never scaled down (owner, 2026-12-12:
  ///   "Small items for them"; before, the top was drawn at about half its
  ///   pixel on such a face).
  List<(ui.Image, Rect)> _topRects(
    List<(List<ui.Image>, List<ui.Image>)> tops,
    ui.Image image,
    Offset centre,
    Size size,
    int turns,
    bool flipX,
    bool flipY,
    List<int> group,
  ) {
    final seen = art?.figureBox(image) ?? const Rect.fromLTRB(0, 0, 1, 1);
    final face =
        art?.topFace(image) ??
        Rect.fromLTRB(seen.left, seen.top, seen.right, seen.center.dy);
    // Along the face's longer side, in the drawing's own frame.
    final along = face.width * size.width >= face.height * size.height;
    final p = artPixelOf(g.cell, dpr);
    // A point of the drawing (shares of its canvas) on the board.
    Offset on(double u, double v) {
      var d = Offset((u - 0.5) * size.width, (v - 0.5) * size.height);
      if (flipX) d = Offset(-d.dx, d.dy);
      if (flipY) d = Offset(d.dx, -d.dy);
      for (var k = 0; k < turns % 4; k++) {
        d = Offset(-d.dy, d.dx);
      }
      return centre + d;
    }

    // The table's own squares, and the names' boxes on this grid.
    var squares = g.rectOf(c.cells[group.first].row, c.cells[group.first].col);
    for (final i in group) {
      squares = squares.expandToInclude(
        g.rectOf(c.cells[i].row, c.cells[i].col),
      );
    }
    final origin = g.rectOf(0, 0).topLeft;
    final names = <Rect>[
      for (final l in labels)
        Rect.fromLTRB(
          origin.dx + l.left * g.cell,
          origin.dy + l.top * g.cell,
          origin.dx + l.right * g.cell,
          origin.dy + l.bottom * g.cell,
        ),
    ];
    // A top on an art grid is a canvas of one square: 32 wide, or 64 for
    // PixelLab's (its thing of 32 in the middle of a square of 64).
    bool gridTop(ui.Image top) =>
        top.width == gridArt || top.width == pixelLabArt;
    double pixelOf(ui.Image top) =>
        top.width == pixelLabArt ? artPixelOf(g.cell, dpr, pixelLabArt) : p;
    double sideOf(ui.Image top) =>
        gridTop(top) ? top.width * pixelOf(top) : g.cell * topShare;
    Rect bodyOf(ui.Image top) =>
        art?.figureBox(top) ?? const Rect.fromLTRB(0, 0, 1, 1);
    final out = <(ui.Image, Rect)>[];
    // A kind's own tops (a till, a bell, a screen: [kindTops]) are laid
    // once a table: a part whose only fitting choice is one already on the
    // table takes another, else stays bare (the second gameplay audit,
    // 2026-12-13: two tills on a till counter, two bells on a reception
    // desk, against the owner's "its till is a top, one per counter" of the
    // first audit's B-15).
    final kindName = c.kinds[c.cells[group.first].kind].name;
    final once = <ui.Image>{
      for (final name in kindTops[kindName] ?? const <String>[])
        if (art?.top(name, period) case final ui.Image t) t,
    };
    bool laid(ui.Image t) =>
        once.contains(t) && out.any(((ui.Image, Rect) o) => o.$1 == t);
    final n = tops.length;
    for (var i = 0; i < n; i++) {
      final part = along
          ? Rect.fromLTRB(
              face.left + face.width * i / n,
              face.top,
              face.left + face.width * (i + 1) / n,
              face.bottom,
            )
          : Rect.fromLTRB(
              face.left,
              face.top + face.height * i / n,
              face.right,
              face.top + face.height * (i + 1) / n,
            );
      // The part on the board, whichever way the table is turned.
      final shown = Rect.fromPoints(
        on(part.left, part.top),
        on(part.right, part.bottom),
      );
      final foot = on(part.center.dx, part.top + part.height * 0.8);
      // A top [t] at [side]: laid on the face, stepped down towards its
      // front edge (never past it) out of a name's box and below the top
      // of the table's squares, then aside along its part out of a name's
      // box; with the share of it then still hidden by either.
      (Rect, double) place(ui.Image t, double side) {
        final body = bodyOf(t);
        var at = Rect.fromLTWH(
          foot.dx - body.center.dx * side,
          foot.dy - body.bottom * side,
          side,
          side,
        );
        // The visible part of the top on the board.
        Rect visible(Rect r) => Rect.fromLTRB(
          r.left + body.left * side,
          r.top + body.top * side,
          r.left + body.right * side,
          r.top + body.bottom * side,
        );
        final room = math.max(0.0, shown.bottom - foot.dy);
        final v = visible(at);
        var down = math.max(0.0, squares.top - v.top);
        for (final l in names) {
          if (l.overlaps(v.translate(0, down))) {
            down = math.max(down, l.bottom - v.top);
          }
        }
        at = at.translate(0, math.min(down, room));
        for (final l in names) {
          final w = visible(at);
          if (!l.overlaps(w)) continue;
          if (l.right + w.width <= shown.right) {
            at = at.translate(l.right - w.left, 0);
          } else if (l.left - w.width >= shown.left) {
            at = at.translate(l.left - w.right, 0);
          }
        }
        // How much of it is hidden: cut above the squares or under a name.
        final w = visible(at);
        var hidden = math.max(0.0, squares.top - w.top) * w.width;
        for (final l in names) {
          final o = l.intersect(w);
          if (o.width > 0.01 && o.height > 0.01) hidden += o.width * o.height;
        }
        return (at, hidden / math.max(1e-9, w.width * w.height));
      }

      // How large [t] may be drawn across its part: its own size, or
      // smaller on whole device pixels ([shrunkPixel]) when it is wider.
      double sizeOf(ui.Image t) {
        final side = sideOf(t);
        final needed = bodyOf(t).width * side;
        if (needed <= shown.width + 0.01 || !gridTop(t)) return side;
        return t.width * shrunkPixel(pixelOf(t), dpr, shown.width / needed);
      }

      // The first top that fits across at its own size and stands clear;
      // else, of all drawn no wider than the part (smaller where need be),
      // the one least hidden, the first of those alike.
      bool across(ui.Image t) =>
          bodyOf(t).width * sideOf(t) <= shown.width + 0.01;
      // A place none of whose tops fits across: its narrow ones, if one
      // of them does.
      final (allOwn, allNarrow) = tops[i];
      final own = <ui.Image>[
        for (final t in allOwn)
          if (!laid(t)) t,
      ];
      final narrow = <ui.Image>[
        for (final t in allNarrow)
          if (!laid(t)) t,
      ];
      final candidates = !own.any(across) && narrow.any(across) ? narrow : own;
      (ui.Image, Rect)? chosen;
      for (final t in candidates.where(across)) {
        final (at, hidden) = place(t, sideOf(t));
        if (hidden < 0.001) {
          chosen = (t, at);
          break;
        }
      }
      if (chosen == null) {
        var least = double.infinity;
        for (final t in candidates) {
          final (at, hidden) = place(t, sizeOf(t));
          if (hidden < least - 0.001) {
            least = hidden;
            chosen = (t, at);
          }
        }
      }
      if (chosen == null) continue; // Its only tops are on the table.
      out.add((chosen.$1, _snap(chosen.$2)));
    }
    return out;
  }

  /// Where the object laid as [l] stands: the bottom of its drawing's
  /// visible part ([Art.figureBox]) where it was measured and the drawing
  /// is not turned or flipped upside down, else the bottom of its box. A
  /// float's drawing stands 6 art pixels up its square (the water line,
  /// docs/ArtStyle.md 11): its reflection starts there, not at the box's
  /// bottom, where it showed only a few faint rows (the second phone
  /// review of 2026-12-11: "objects (boat) should have a reflection in the
  /// water").
  double footOf(ObjectLayout l) {
    final seen = l.turns % 4 == 0 && !l.flipY ? art?.figureBox(l.image) : null;
    if (seen == null) return l.box.bottom;
    return l.box.top + seen.bottom * l.box.height;
  }

  /// [r] moved to the device pixel grid: its left and bottom on whole
  /// device pixels.
  Rect _snap(Rect r) {
    double on(double v) => (v * dpr).roundToDouble() / dpr;
    final left = on(r.left);
    final bottom = on(r.bottom);
    return Rect.fromLTRB(left, bottom - r.height, left + r.width, bottom);
  }

  /// How the object [group] is laid, or null when it has no drawing (the
  /// caller draws the placeholder tile). [t]: the seconds of the board's
  /// life, for a flame or drawn frames; null still. [ridden]: someone
  /// stands on it (a seesaw tilts only then; owner, 2026-12-12).
  ObjectLayout? layout(List<int> group, {double? t, bool ridden = false}) {
    final art = this.art;
    if (art == null) return null;
    final first = c.cells[group.first];
    final name = c.kinds[first.kind].name;
    final cell = g.cell;
    final rect = g.rectOf(first.row, first.col);
    // An engine's nose spans the engine's front line, two squares, heading
    // away from its cab (GEN-100 as amended on 2026-12-12): laid on the art
    // grid over its two squares, centred.
    if (name == trainNoseKind) {
      final nose = art.trainNose(c, group.first);
      if (nose == null) return null;
      var box = rect;
      for (final i in group) {
        box = box.expandToInclude(g.rectOf(c.cells[i].row, c.cells[i].col));
      }
      // Its grid by its width over its squares across: 32 or PixelLab's 64.
      final across = box.width / cell;
      final p = artPixelOf(
        cell,
        dpr,
        nose.width >= pixelLabArt * across.round() ? pixelLabArt : gridArt,
      );
      final size = Size(nose.width * p, nose.height * p);
      final at = _snap(
        Rect.fromCenter(
          center: box.center,
          width: size.width,
          height: size.height,
        ),
      );
      return ObjectLayout(
        image: nose,
        centre: at.center,
        size: at.size,
        box: at,
        group: group,
        kind: name,
        clip: Path()..addRect(box),
      );
    }
    if (group.length > 1) {
      return _long(art, group, name, t: t, ridden: ridden);
    }
    // A plank bridge runs from bank to bank, snowy on ice (GEN-094).
    final plank = plankBridgeKinds.contains(name)
        ? art.plankBridge(c, group.first)
        : null;
    if (plank != null) {
      // On the art grid it is laid at the board's art pixel with its
      // visible part centred on the square, across the water both ways
      // (owner, the second phone review of 2026-12-11: "the plank bridges
      // are off-center"; it lay at the square's bottom).
      var box = rect;
      final onGrid = artGridOf(plank.width, plank.height, 1, 1);
      if (onGrid != null) {
        final p = artPixelOf(cell, dpr, onGrid.$1);
        final size = Size(plank.width * p, plank.height * p);
        final seen = art.figureBox(plank) ?? const Rect.fromLTRB(0, 0, 1, 1);
        final topLeft =
            rect.center -
            Offset(seen.center.dx * size.width, seen.center.dy * size.height);
        box = _snap(topLeft & size);
      }
      return ObjectLayout(
        image: plank,
        centre: box.center,
        size: box.size,
        box: box,
        group: group,
        kind: name,
        clip: Path()..addRect(rect),
      );
    }
    final variant = variants[group.first]!;
    // A table with a top of its room: its blank drawing (TODO 332).
    final top = _tops[group.first];
    final blank = top == null ? null : art.blank(name, period);
    final single = blank ?? art.object(name, variant, period);
    if (single != null) {
      final key = blank != null
          ? 'objects/${artName(name)}${Art.blankSuffix}'
          : art.objectName(name, variant, period);
      // Its back to the nearer wall (APP-UX-016): mirrored about the square.
      final turn = mirrorBack(c, group, key);
      final onGrid = artGridOf(single.width, single.height, 1, 1);
      final Rect dest;
      if (onGrid != null) {
        // On an art grid (32, or PixelLab's 64): laid as it is, its art
        // pixel whole where it can be, standing on the square's bottom and
        // rising into the square above (docs/ArtStyle.md 1, 9). A tall
        // thing that may not rise there ([mayRise]) is drawn smaller, its
        // whole drawing on its own square, on whole device pixels
        // ([shrunkPixel]); on the grid of 64, where a rise may be a whole
        // square, any kind.
        final (grid, rise) = onGrid;
        var p = artPixelOf(cell, dpr, grid);
        if (rise > 0 &&
            (risingKinds.contains(name) || grid == pixelLabArt) &&
            !mayRise(group.first)) {
          // Up to the far edge of the wall at its top, where one is
          // ([riseOverWall], the audit's A-09), else on its own square.
          final over = riseOverWall(group.first);
          p = shrunkPixel(p, dpr, grid * (1 + over) / (grid + rise));
        }
        final foot = rect.bottom - (kindLift[name] ?? 0) * cell;
        dest = _snap(
          Rect.fromLTRB(
            rect.center.dx - grid / 2 * p,
            foot - (grid + rise) * p,
            rect.center.dx + grid / 2 * p,
            foot,
          ),
        );
      } else {
        dest = rect.deflate(cell * 0.06);
      }
      return ObjectLayout(
        image: _framed(single, key, name, group.first, t),
        centre: dest.center,
        size: dest.size,
        box: dest,
        flipX: turn,
        group: group,
        kind: name,
        tops: blank == null || top == null
            ? const <(ui.Image, Rect)>[]
            : _topsAt(
                _topRects(
                  top,
                  single,
                  dest.center,
                  dest.size,
                  0,
                  turn,
                  false,
                  group,
                ),
                group.first,
                t,
              ),
      );
    }
    // A long object on one square only (a hand-written case may have one;
    // the generator never does): its whole drawing, small.
    final wide = art.wide(name, period);
    if (wide == null) return null;
    final size = Size(cell * 0.92, cell * 0.92 * wide.height / wide.width);
    return ObjectLayout(
      image: wide,
      centre: rect.center,
      size: size,
      box: Rect.fromCenter(
        center: rect.center,
        width: size.width,
        height: size.height,
      ),
      clip: Path()..addRect(rect),
      group: group,
      kind: name,
    );
  }

  ObjectLayout? _long(
    Art art,
    List<int> group,
    String name, {
    double? t,
    bool ridden = false,
  }) {
    final cell = g.cell;
    final cells = <Cell>[for (final i in group) c.cells[i]];
    final way = lieOf(<(int, int)>[for (final y in cells) (y.row, y.col)]);
    // Same-kind objects of a room, and touching ones, alternate their
    // drawings (APP-UX-013). A diving board's plate on the pool's edge
    // (GEN-050). Its back to the nearer wall (APP-UX-016).
    // A table with a top of its room: its blank drawing (TODO 332).
    final top = _tops[group.first];
    final blank = top == null ? null : art.longBlank(name, way, period);
    final long =
        blank ??
        art.long(
          name,
          way,
          variants[group.first]!,
          mirror: mirrorAlong(c, group),
          back: (String d) => mirrorBack(c, group, d),
          period: period,
        );
    if (long == null) return null;
    var box = g.rectOf(cells.first.row, cells.first.col);
    for (final y in cells) {
      box = box.expandToInclude(g.rectOf(y.row, y.col));
    }
    // A drawing made for this way is laid as it is; the first drawing of
    // the object (lying across, or with its empty quarter at the top
    // right) is turned to it.
    final turned = long.turns.isOdd;
    // Its drawn frames (`wide/<name>_h1_f1`...), the blank's none; a seesaw
    // tilts only when someone stands on it (owner, 2026-12-12).
    final image = blank != null || (name == seesawKind && !ridden)
        ? long.image
        : _framed(long.image, long.name, name, group.first, t);
    // On the art grid, in the drawing's own frame (before its turns).
    final (int across, int down) = way.corner
        ? (2, 2)
        : (way == Lie.h || turned)
        ? (group.length, 1)
        : (1, group.length);
    final grid = artGridOf(image.width, image.height, across, down);
    final rise = grid?.$2 ?? 0;
    final onGrid = grid != null && (rise == 0 || long.turns == 0);
    final p = artPixelOf(cell, dpr, grid?.$1 ?? gridArt);
    final Size size;
    var centre = box.center;
    if (onGrid) {
      size = Size(image.width * p, image.height * p);
      centre -= Offset(0, rise * p / 2);
    } else {
      final along = way.corner ? cell * 1.94 : cell * (group.length - 0.1);
      final deep = cell * (drawnDepth[name] ?? 0.95);
      size = way.corner
          ? Size(along, along)
          : (way == Lie.h || turned)
          ? Size(along, deep)
          : Size(deep, along);
    }
    // Only on its own squares: the empty quarter of a corner object is
    // another square, which may hold something else (owner, 2026-12-02, a
    // towel drawn over a corner bench's edge); a rise above them.
    final topRow = cells.map((Cell z) => z.row).reduce(math.min);
    final tops = cells.where((Cell y) => y.row == topRow).toList();
    // A square whose wall at the top is kept clear ([wallKeptClear], the
    // audit's A-03) is its own from under that wall; and then so is every
    // walled square of its top row, so that the drawing does not rise over
    // the wall on one square and stop under it on the next (the second
    // gameplay audit, 2026-12-13: on Cats Easy 2 the long table's top went
    // over the Yard's wall on its left square and under it on its right,
    // where the trough stands beyond).
    final keptClear =
        onGrid && rise > 0 && tops.any((Cell y) => wallKeptClear(y.index));
    final clear = <int>{
      if (keptClear)
        for (final y in tops)
          if (c.isWall(y.index, Side.north)) y.index,
    };
    final own = Path();
    for (final y in cells) {
      final r = g.rectOf(y.row, y.col);
      own.addRect(
        clear.contains(y.index)
            ? Rect.fromLTRB(
                r.left,
                r.top + cell * wallShare / 2,
                r.right,
                r.bottom,
              )
            : r,
      );
    }
    // A tall thing whose square above it may not rise into ([mayRise])
    // is cut at its squares' top; on the grid of 64, where a rise may be
    // most of a square (a tractor over a bridge, the board review of
    // 2026-12-12), any kind. Never past the wall at the top of its room
    // (the audit's A-09).
    final rises = tops.every((Cell y) => mayRise(y.index));
    final walled = tops.any((Cell y) => c.isWall(y.index, Side.north));
    final anyCut = grid?.$1 == pixelLabArt;
    if (onGrid &&
        rise > 0 &&
        !walled &&
        (rises || (!anyCut && !risingKinds.contains(name)))) {
      own.addRect(
        Rect.fromLTRB(box.left, box.top - rise * p, box.right, box.top),
      );
    } else if (onGrid && rise > 0) {
      // Cut, but over the wall at its back (owner, 2026-12-12, "7: draw
      // couch on top of wall": a wall at the top of a room is behind its
      // objects): up to the wall's far edge, never into the square above,
      // whose object it may not cover, nor into the area above (A-09).
      for (final y in tops) {
        final over = keptClear ? 0.0 : riseOverWall(y.index);
        if (over <= 0) continue;
        final r = g.rectOf(y.row, y.col);
        own.addRect(
          Rect.fromLTRB(
            r.left,
            r.top - math.min(rise * p, cell * over),
            r.right,
            r.top,
          ),
        );
      }
    }
    // A window seat laid onto its wall (APP-UX-016, owner 2026-12-06):
    // moved until the couch's back touches the wall line, its window drawn
    // over the line and past it ("Spill past the wall").
    final onWall = windowSeatShift(c, group, long.name, wallShare);
    if (onWall != null) {
      final by = onWall.by * cell;
      final reach = onWall.reach * cell;
      final (Offset move, Rect strip) = switch (onWall.wall) {
        WindowWall.top => (
          Offset(0, -by),
          Rect.fromLTRB(box.left, box.top - reach, box.right, box.top),
        ),
        WindowWall.left => (
          Offset(-by, 0),
          Rect.fromLTRB(box.left - reach, box.top, box.left, box.bottom),
        ),
        WindowWall.right => (
          Offset(by, 0),
          Rect.fromLTRB(box.right, box.top, box.right + reach, box.bottom),
        ),
      };
      centre += move;
      own.addRect(strip);
    }
    final shown = long.turns.isOdd ? Size(size.height, size.width) : size;
    return ObjectLayout(
      image: image,
      centre: centre,
      size: size,
      box: Rect.fromCenter(
        center: centre,
        width: shown.width,
        height: shown.height,
      ),
      turns: long.turns,
      flipX: long.flipX,
      flipY: long.flipY,
      clip: own,
      group: group,
      kind: name,
      tops: blank == null || top == null
          ? const <(ui.Image, Rect)>[]
          : _topsAt(
              _topRects(
                top,
                image,
                centre,
                size,
                long.turns,
                long.flipX,
                long.flipY,
                group,
              ),
              group.first,
              t,
            ),
    );
  }

  /// [tops] at [t]: each top with drawn frames (`tops/<name>_f1`...: the
  /// lantern's and the narrow candle's flame, the coffees' steam; owner,
  /// 2026-12-12) at its frame, a flame's at random ([drawnFrameAt]), the
  /// steam's in order. Still: as laid.
  List<(ui.Image, Rect)> _topsAt(
    List<(ui.Image, Rect)> tops,
    int square,
    double? t,
  ) {
    if (t == null || tops.isEmpty) return tops;
    return <(ui.Image, Rect)>[
      for (final (image, at) in tops)
        if (topFrames[image] case final (String, List<ui.Image>) f)
          (f.$2[drawnFrameAt(f.$1, square, f.$2.length, t)], at)
        else
          (image, at),
    ];
  }

  /// The drawn frames of every top that has them, by its still drawing:
  /// how it plays (a light top's flame as a candle's, any other's steam)
  /// and its frames.
  late final Map<ui.Image, (String, List<ui.Image>)> topFrames = () {
    final art = this.art;
    final out = <ui.Image, (String, List<ui.Image>)>{};
    if (art == null) return out;
    for (final name in <String>{...topNames, ...narrowTopNames}) {
      final still = art.top(name, period);
      if (still == null) continue;
      final frames = <ui.Image>[];
      for (var n = 1; ; n++) {
        final f = art.top('${name}_f$n', period);
        if (f == null) break;
        frames.add(f);
      }
      if (frames.isEmpty) continue;
      out[still] = (lightTops.contains(name) ? 'candle' : 'steam', frames);
    }
    return out;
  }();

  /// The tops of grid [grid] that give light ([lightTops]): where each
  /// stands on the board and the square of its table, as laid still.
  List<(Offset, int)> topLights(int grid) =>
      _topLights[grid] ??= _lightsOf(grid);
  final Map<int, List<(Offset, int)>> _topLights = <int, List<(Offset, int)>>{};

  List<(Offset, int)> _lightsOf(int grid) {
    final art = this.art;
    if (art == null) return const <(Offset, int)>[];
    final lit = <ui.Image>{
      for (final name in lightTops)
        if (art.top(name, period) case final ui.Image i) i,
    };
    if (lit.isEmpty) return const <(Offset, int)>[];
    return <(Offset, int)>[
      for (final group in order(grid))
        if (_tops.containsKey(group.first))
          for (final (image, at)
              in layout(group)?.tops ?? const <(ui.Image, Rect)>[])
            if (lit.contains(image)) (at.center, group.first),
    ];
  }

  /// How far the rider on [square] of the seesaw laid as [l] is lifted at
  /// [t], in squares: the end it stands on rises and falls with the
  /// seesaw's tilt frames (`seesawEndLift`, after
  /// sprites/pixellab/anim/seesaw_ends.json), the left end (lying across)
  /// or the far one (standing) by the table, the other end against it;
  /// mirrored with the drawing. 0 when still or not a seesaw.
  double seesawLift(ObjectLayout l, int square, double? t) {
    if (t == null || l.kind != seesawKind || l.group.length < 2) return 0;
    final frame = drawnFrameAt(
      seesawKind,
      l.group.first,
      seesawEndLift.length,
      t,
    );
    final x = c.cells[square];
    final cells = <Cell>[for (final i in l.group) c.cells[i]];
    final across = cells.every((Cell y) => y.row == cells.first.row);
    final first = across
        ? x.col == cells.map((Cell y) => y.col).reduce(math.min)
        : x.row == cells.map((Cell y) => y.row).reduce(math.min);
    final flipped = across ? l.flipX : l.flipY;
    final lift = seesawEndLift[frame];
    return (first != flipped ? lift : -lift) / pixelLabArt;
  }

  /// Draws [l] on [canvas], with [with_] (a silhouette's colour filter) or
  /// the plain paint of the drawings.
  void paintLayout(Canvas canvas, ObjectLayout l, [Paint? with_]) {
    canvas.save();
    final clip = l.clip;
    if (clip != null) canvas.clipPath(clip);
    if (lowCounter(l.group)) canvas.translate(0, g.cell * behindDrop);
    // The blank table, then its tops over it, upright.
    _paintTurned(canvas, l, with_);
    if (l.tops.isNotEmpty) {
      // Each top on its table's own squares only: never over the wall into
      // the room above (the emulator audit of 2026-12-12), whatever rise
      // the table's drawing has.
      // Nor over the wall at its top (the gameplay audit of 2026-12-12,
      // A-18: the worktop's bowls over the board's top frame on Easy 1):
      // from under that wall.
      final own = Path();
      for (final i in l.group) {
        final r = g.rectOf(c.cells[i].row, c.cells[i].col);
        own.addRect(
          c.isWall(i, Side.north)
              ? Rect.fromLTRB(
                  r.left,
                  r.top + g.cell * wallShare / 2,
                  r.right,
                  r.bottom,
                )
              : r,
        );
      }
      canvas
        ..save()
        ..clipPath(own);
      for (final (top, at) in l.tops) {
        canvas.drawImageRect(
          top,
          Rect.fromLTWH(0, 0, top.width.toDouble(), top.height.toDouble()),
          at,
          with_ ?? paint,
        );
      }
      canvas.restore();
    }
    canvas.restore();
  }

  void _paintTurned(Canvas canvas, ObjectLayout l, Paint? with_) {
    canvas
      ..save()
      ..translate(l.centre.dx, l.centre.dy)
      ..rotate(l.turns * math.pi / 2)
      ..scale(l.flipX ? -1 : 1, l.flipY ? -1 : 1)
      ..drawImageRect(
        l.image,
        Rect.fromLTWH(
          0,
          0,
          l.image.width.toDouble(),
          l.image.height.toDouble(),
        ),
        Rect.fromCenter(
          center: Offset.zero,
          width: l.size.width,
          height: l.size.height,
        ),
        with_ ?? paint,
      )
      ..restore();
  }
}

/// The way of the light from the top left, outdoors and in a room with no
/// light of its own: right and down (docs/ArtStyle.md 10.1).
const Offset sunWay = Offset(0.55, 0.835);

/// How a shadow lies at [foot] (the middle of an object's lowest row) lit
/// from the nearest of [sources] (points on the same art grid): the unit
/// way from the light to the foot and the push, 4 art pixels; with no
/// source, or one on the foot itself, [sunWay] and 3 (docs/ArtStyle.md
/// 10.2, step 2).
(Offset, double) shadowWay(Offset foot, List<Offset> sources) {
  Offset? best;
  for (final s in sources) {
    if (best == null || (foot - s).distance < (foot - best).distance) best = s;
  }
  if (best == null) return (sunWay, 3);
  final d = foot - best;
  if (d.distance < 1) return (sunWay, 3);
  return (d / d.distance, 4);
}

/// The points of light of grid [gridIndex] of [c] by area, in art pixels
/// of a board of 32 a square (docs/ArtStyle.md 10.1): each window that
/// lets the day in (APP-UX-037, GEN-087), at the middle of its wall; each
/// lamp at its light: the floor lamp's shade (16, -4) from its square's
/// top left, the reading lamp's (16, 12), any other light (a fire, a
/// candle, the fir tree) at the middle of its drawing's squares. A light
/// lights only its own room. None in the open: the day comes from the top
/// left there.
Map<int, List<Offset>> lightPoints(CaseDef c, GridLight light, int gridIndex) {
  final out = <int, List<Offset>>{};
  const a = 32.0;
  Rect? boxOf(List<int> group) {
    Rect? box;
    for (final i in group) {
      final x = c.cells[i];
      if (x.grid != gridIndex) continue;
      final r = Rect.fromLTWH(x.col * a, x.row * a, a, a);
      box = box == null ? r : box.expandToInclude(r);
    }
    return box;
  }

  bool open(int area) => (light.levels[area] ?? Shade.open) == Shade.open;
  for (final (group, side) in light.daylight) {
    final box = boxOf(group);
    final area = c.cells[group.first].area;
    if (box == null || open(area)) continue;
    (out[area] ??= <Offset>[]).add(switch (side) {
      Side.north => box.topCenter,
      Side.south => box.bottomCenter,
      Side.west => box.centerLeft,
      Side.east => box.centerRight,
    });
  }
  for (final group in light.lights) {
    final box = boxOf(group);
    final first = c.cells[group.first];
    if (box == null || open(first.area)) continue;
    final kind = c.kinds[first.kind].name;
    (out[first.area] ??= <Offset>[]).add(switch (kind) {
      'floor lamp' => box.topLeft + const Offset(16, -4),
      'reading lamp' => box.topLeft + const Offset(16, 12),
      _ => box.center,
    });
  }
  return out;
}

/// The map that lays an object's outline as its shadow (docs/ArtStyle.md
/// 10.2, step 3): a pixel at height t above the [foot] line (of a drawing
/// [height] tall) goes to (x + (8 + k) (t / height) u.x, foot - 0.5 t +
/// k (t / height) u.y): flattened to half its height over its own foot,
/// its tip leaning up to 8 pixels away from the light and pushed k more.
/// The push grows with the height since the second phone review of
/// 2026-12-11 (owner, on a tree: "It should start from the tree trunk, it
/// currently has the tree trunk offset"): the shadow starts at the foot,
/// where the thing touches the ground, and leaves it as it rises; pushed
/// whole before, a trunk's shadow began 2 pixels right of the trunk and 3
/// below it.
Float64List shadowMatrix(double foot, double height, Offset u, double k) {
  final a = height <= 0 ? 0.0 : (8 + k) * u.dx / height;
  final b = height <= 0 ? 0.0 : k * u.dy / height;
  return Float64List.fromList(<double>[
    1, 0, 0, 0, //
    -a, 0.5 - b, 0, 0, //
    0, 0, 1, 0, //
    a * foot, (0.5 + b) * foot, 0, 1,
  ]);
}

/// The ink of the shadows (docs/ArtStyle.md 4 and 10).
const Color shadowInk = Color(0xFF1C0F1A);

/// How dark a shadow is at its foot (docs/ArtStyle.md 10.2, step 4); it
/// fades to 0.55 of that at its tip.
const double shadowAlpha = 0.34;

/// How opaque a reflection is at its foot, and how far it fades out on ice
/// and on water, in art pixels (docs/ArtStyle.md 11). On water, darker and
/// longer since the second phone review of 2026-12-11 (owner: "objects
/// (boat) should have a reflection in the water"; 0.30 over 12 before,
/// hardly seen): [waterReflectionAlpha] over 16, in the water's colours
/// ([waterTint]).
const double reflectionAlpha = 0.30;
const double waterReflectionAlpha = 0.45;
const int iceReach = 16;
const int waterReach = 16;

/// What a reflection on water is seen through: its colours darkened to
/// about half and drawn towards the deep water's blue (`#1f5a8a`), so it
/// reads as the thing mirrored in the pond, not a second thing.
const ColorFilter waterTint = ColorFilter.matrix(<double>[
  0.55, 0, 0, 0, 0.12 * 0x1F, //
  0, 0.55, 0, 0, 0.12 * 0x5A, //
  0, 0, 0.55, 0, 0.12 * 0x8A, //
  0, 0, 0, 1, 0, //
]);

/// Draws a reflection with [draw] (the thing as it stands) flipped top to
/// bottom about [foot], in [band] (the strip under the foot, as wide as
/// the thing and a little more), clipped to [floor] (the ice or water
/// squares), [reflectionAlpha] at the foot fading to nothing over [reach]
/// art pixels of [p]. Still ([wave] null): one flipped copy (ice). On
/// water: each row shifted sideways by round(sin(2 pi (row / 5 + wave /
/// 1.2 s))) art pixels and every third row left out (docs/ArtStyle.md 11).
void paintReflection(
  Canvas canvas, {
  required double foot,
  required Rect band,
  required Path floor,
  required double p,
  required int reach,
  required void Function(Canvas canvas) draw,
  double? wave,
}) {
  canvas
    ..saveLayer(
      band,
      wave == null
          ? (Paint()..color = const Color.fromRGBO(0, 0, 0, reflectionAlpha))
          : (Paint()
              ..color = const Color.fromRGBO(0, 0, 0, waterReflectionAlpha)
              ..colorFilter = waterTint),
    )
    ..clipPath(floor);
  void flipped(Rect strip, double dx) {
    canvas
      ..save()
      ..clipRect(strip)
      ..translate(dx, 2 * foot)
      ..scale(1, -1);
    draw(canvas);
    canvas.restore();
  }

  if (wave == null) {
    flipped(band, 0);
  } else {
    for (var r = 0; r < reach; r++) {
      if (r % 3 == 2) continue;
      final dx = math.sin(2 * math.pi * (r / 5 + wave / 1.2)).round() * p;
      flipped(
        Rect.fromLTRB(band.left, foot + r * p, band.right, foot + (r + 1) * p),
        dx,
      );
    }
  }
  canvas
    ..drawRect(
      band,
      Paint()
        ..blendMode = BlendMode.dstIn
        ..shader = ui.Gradient.linear(
          Offset(0, foot),
          Offset(0, foot + reach * p),
          const <Color>[Color(0xFF000000), Color(0x00000000)],
        ),
    )
    ..restore();
}

/// The parts of the object [group] laid as [l] that cast a shadow apart,
/// each the band of the drawing it takes (null: the whole) and the foot it
/// stands on. One part, standing on [foot], for a thing whose squares all
/// share their lowest row. A cornered drawing whose feet were measured
/// ([Art.feet]) is cut where its foot steps, each run of its pixel columns
/// standing on its own lowest pixel (each arm of an L from its own foot);
/// any other is cut by its columns of squares, each standing on the bottom
/// of its lowest square there (less the drawing's own margin under
/// [foot]).
List<(Rect?, double)> _columns(
  CaseDef c,
  List<int> group,
  GridGeometry g,
  ObjectLayout l,
  double foot,
  List<int>? feet,
) {
  final lowest = <int, int>{};
  for (final i in group) {
    final x = c.cells[i];
    lowest[x.col] = math.max(lowest[x.col] ?? x.row, x.row);
  }
  if (lowest.values.toSet().length <= 1) return <(Rect?, double)>[(null, foot)];
  final margin = l.box.bottom - foot;
  if (feet != null && l.turns % 4 == 0 && !l.flipY && feet.isNotEmpty) {
    // Runs of columns whose feet are within two pixels of the run's first.
    final w = l.box.width / feet.length;
    final h = l.box.height / (l.image.height);
    final runs = <(int, int, int)>[];
    for (var x = 0; x < feet.length; x++) {
      final f = feet[x];
      if (f < 0) continue;
      if (runs.isNotEmpty && (runs.last.$3 - f).abs() <= 2) {
        final (a, _, at) = runs.last;
        runs.last = (a, x, math.max(at, f));
      } else {
        runs.add((x, x, f));
      }
    }
    return <(Rect?, double)>[
      for (var k = 0; k < runs.length; k++)
        () {
          final (a, b, f) = runs[k];
          // Mirrored drawings: the columns run from the right.
          final from = l.flipX ? feet.length - 1 - b : a;
          final to = l.flipX ? feet.length - 1 - a : b;
          return (
            Rect.fromLTRB(
              k == 0 && !l.flipX || k == runs.length - 1 && l.flipX
                  ? l.box.left - 64
                  : l.box.left + from * w,
              l.box.top - 64,
              k == runs.length - 1 && !l.flipX || k == 0 && l.flipX
                  ? l.box.right + 64
                  : l.box.left + (to + 1) * w,
              l.box.top + f * h,
            ),
            l.box.top + f * h,
          );
        }(),
    ];
  }
  final cols = lowest.keys.toList()..sort();
  return <(Rect?, double)>[
    for (final col in cols)
      () {
        final square = g.rectOf(lowest[col]!, col);
        // The outer columns take the drawing's overhang on their side.
        final left = col == cols.first
            ? math.min(square.left, l.box.left)
            : square.left;
        final right = col == cols.last
            ? math.max(square.right, l.box.right)
            : square.right;
        return (
          Rect.fromLTRB(left, l.box.top - 64, right, square.bottom),
          square.bottom - margin,
        );
      }(),
  ];
}

/// The squares (as one path) of the areas of [c] on grid [gridIndex] whose
/// floor is [floor], on squares of [g].
Path floorPath(CaseDef c, int gridIndex, GridGeometry g, String floor) {
  final path = Path();
  for (final x in c.cells) {
    if (x.grid != gridIndex) continue;
    if (floorOf(c.areas[x.area].name, c.setting) != floor) continue;
    path.addRect(g.rectOf(x.row, x.col));
  }
  return path;
}

/// What the game makes from a board's drawings once (docs/ArtStyle.md 10
/// and 11): the shadows of every standing object, and the reflections of
/// the objects on ice, each one picture on the art grid of 32 a square,
/// laid over the board by the painter. Null where there is none.
class BoardCast {
  const BoardCast(this.shadows, this.ice, this.size);

  /// The shadows in ink, opaque at their foot: the painter lays them at
  /// [shadowAlpha], so where two overlap they never darken past it.
  final ui.Image? shadows;

  /// The still reflections on ice, already at [reflectionAlpha].
  final ui.Image? ice;

  /// The board in art pixels.
  final Size size;

  static final Expando<Map<int, (Art, BoardCast)>> _made =
      Expando<Map<int, (Art, BoardCast)>>();

  /// The cast of grid [gridIndex] of [c] with [art], made on the first ask
  /// and kept with the case (a board of 12 x 12 makes it once, not every
  /// frame).
  static BoardCast of(
    CaseDef c,
    int gridIndex,
    Art art,
    GridLight light,
    double wallShare,
  ) {
    final byGrid = _made[c] ??= <int, (Art, BoardCast)>{};
    final known = byGrid[gridIndex];
    if (known != null && identical(known.$1, art)) return known.$2;
    final made = _make(c, gridIndex, art, light, wallShare);
    byGrid[gridIndex] = (art, made);
    return made;
  }

  static BoardCast _make(
    CaseDef c,
    int gridIndex,
    Art art,
    GridLight light,
    double wallShare,
  ) {
    final grid = c.grids[gridIndex];
    final w = grid.cols * gridArt;
    final h = grid.rows * gridArt;
    final g = GridGeometry(
      grid,
      Size(w.toDouble(), h.toDouble()),
      numbers: false,
    );
    final objects = BoardObjects(c, g, art, wallShare: wallShare);
    final points = lightPoints(c, light, gridIndex);
    final rooms = <int, Path>{};
    Path roomOf(int area) => rooms.putIfAbsent(area, () {
      final path = Path();
      for (final x in c.cells) {
        if (x.grid == gridIndex && x.area == area) {
          path.addRect(g.rectOf(x.row, x.col));
        }
      }
      return path;
    });
    final ice = floorPath(c, gridIndex, g, 'ice');
    final shadowRecorder = ui.PictureRecorder();
    final shade = Canvas(shadowRecorder);
    final iceRecorder = ui.PictureRecorder();
    final glass = Canvas(iceRecorder);
    final silhouette = Paint()
      ..filterQuality = artFilter
      ..colorFilter = const ColorFilter.mode(shadowInk, BlendMode.srcIn);
    var shadows = 0;
    var reflections = 0;
    final all = Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble());
    for (final group in objects.order(gridIndex)) {
      final first = c.cells[group.first];
      final kind = c.kinds[first.kind].name;
      if (flatKinds.contains(kind)) continue;
      final floor = floorOf(c.areas[first.area].name, c.setting);
      final l = objects.layout(group);
      if (l == null) continue;
      final foot = objects.footOf(l);
      if (floor == 'ice') {
        // On ice the reflection takes the shadow's place.
        reflections++;
        paintReflection(
          glass,
          foot: foot,
          band: Rect.fromLTRB(
            l.box.left - 2,
            foot,
            l.box.right + 2,
            foot + iceReach,
          ),
          floor: ice,
          p: 1,
          reach: iceReach,
          draw: (Canvas canvas) => objects.paintLayout(canvas, l),
        );
        continue;
      }
      if (floor == 'water') continue;
      final open = (light.levels[first.area] ?? Shade.open) == Shade.open;
      final (u, k) = shadowWay(
        Offset(l.box.center.dx, foot),
        open ? const <Offset>[] : points[first.area] ?? const <Offset>[],
      );
      shadows++;
      // A long or cornered thing casts its shadow column by column, each
      // from the foot of its lowest square there (the second phone review
      // of 2026-12-11: an L-shaped hedge's top arm cast its shadow from
      // the foot of the other arm, a square lower: "the shadow of the
      // hedge looks off"). A thing of one square, or one row, has one
      // foot.
      final feet = art.feet(l.image);
      for (final (band, at) in _columns(c, group, g, l, foot, feet)) {
        final tall = at - l.box.top;
        shade
          ..save()
          ..clipPath(roomOf(first.area))
          ..saveLayer(all, Paint())
          ..save()
          ..transform(shadowMatrix(at, tall, u, k));
        if (band != null) shade.clipRect(band);
        objects.paintLayout(shade, l, silhouette);
        // Darkest at the foot, 0.55 of that at the tip (step 4).
        shade
          ..restore()
          ..drawRect(
            all,
            Paint()
              ..blendMode = BlendMode.dstIn
              ..shader = ui.Gradient.linear(
                Offset(0, at),
                Offset(0, at - 0.5 * tall + k * u.dy),
                const <Color>[Color(0xFF000000), Color(0x8C000000)],
              ),
          )
          ..restore()
          ..restore();
      }
    }
    final shadowPicture = shadowRecorder.endRecording();
    final icePicture = iceRecorder.endRecording();
    final cast = BoardCast(
      shadows == 0 ? null : shadowPicture.toImageSync(w, h),
      reflections == 0 ? null : icePicture.toImageSync(w, h),
      Size(w.toDouble(), h.toDouble()),
    );
    shadowPicture.dispose();
    icePicture.dispose();
    return cast;
  }
}
