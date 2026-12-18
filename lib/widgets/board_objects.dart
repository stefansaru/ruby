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
import 'border_paint.dart' show borderArt, shoreMeanDepth;
import 'border_plan.dart';
import 'case_grid.dart' show GridGeometry, drawnDepth;
import 'facing.dart';
import 'grid_light.dart';
import 'ski_lift_paint.dart';
import 'top_spots.dart' show spotFor;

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

/// How far a one-square drawing stands above its square's bottom edge, as a
/// share of a square, by kind; every other kind stands on it. The bicycle's
/// wheels sat on the edge, reading as on the square below (owner,
/// 2026-12-12, input/10.jpeg: "the bicycle drawn about 10% of a square up
/// from the square's bottom edge").
const Map<String, double> kindLift = <String, double>{
  'bicycle': 0.10,
  // The posts: their base near the square's middle, the post rising into
  // the square above (in row 1 over the column numbers, as every tall
  // drawing) (owner, 2026-12-13, input/train_inside.png: "Street lamps
  // should be placed closer to the center of the square and should
  // protrude on the square above or over the top edge of the grid on top
  // of the numbers"); the street clock and the lantern on its post alike.
  'street lamp': postLift,
  'clock': postLift,
  'lantern': postLift,
};

/// How far a post's foot stands up from its square's bottom, as a share of
/// the square: its base about the middle.
const double postLift = 0.4;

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

  /// The ski lift of the grid this board shows (GEN-103), or null.
  LiftLine? liftOf(int grid) =>
      _lifts.putIfAbsent(grid, () => LiftLine.of(c, grid));
  final Map<int, LiftLine?> _lifts = <int, LiftLine?>{};

  /// The box the drawing of the object on [square] is laid in, still; null
  /// where it has no object or no drawing (the lift's cable, GEN-103).
  Rect? boxAt(int square) {
    final group = groups[square];
    return group == null ? null : layout(group)?.box;
  }

  /// The squares of the object each square is part of.
  late final Map<int, List<int>> groups = <int, List<int>>{
    for (final group in objectsOf(c))
      for (final x in group) x: group,
  };

  /// Which drawing each object is shown with, by its first square.
  late final Map<int, int> variants = variantsOf(c);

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
    // Every top is laid once a table (owner, 2026-12-13: one of each item
    // per counter, no two teapots on one counter): a part whose only
    // fitting choice is one already on the table takes another, else stays
    // bare. From the second gameplay audit of 2026-12-13 until then only a
    // kind's own tops (a till, a bell, a screen: [kindTops]; the owner's
    // "its till is a top, one per counter" of the first audit's B-15).
    bool laid(ui.Image t) => out.any(((ui.Image, Rect) o) => o.$1 == t);
    // The drawing's own top spots, where it has them (owner, 2026-12-13:
    // "placement points for additional objects on these counters"): each
    // part's top stands on the one nearest its middle, never two on one.
    final spots = art?.topSpots(image);
    final taken = <Offset>{};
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
      final spot = spots == null
          ? null
          : spotFor(
              spots,
              along ? part.left : part.top,
              along ? part.right : part.bottom,
              alongX: along,
              taken: taken,
            );
      if (spot != null) taken.add(spot);
      final foot = spot != null
          ? on(spot.dx, spot.dy)
          : on(part.center.dx, part.top + part.height * 0.8);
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
        // Below the wall at the table's top too, where one stands: there
        // [paintLayout] clips the tops, and a till was cut in half (owner,
        // 2026-12-15, a beach Cafe's till counter: "These should not be
        // cropped").
        // Since 2026-12-16 only the board's top frame cuts (over a wall
        // between areas a top rises): the step aims below the squares' top
        // all the same, and what is hidden is measured at the real cut.
        final cut = squares.top + group.map(_topCut).reduce(math.max);
        final clipTop = math.max(squares.top, cut);
        var down = math.max(0.0, clipTop - v.top);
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
        var hidden = math.max(0.0, cut - w.top) * w.width;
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
        // Centred on the water that shows: a bank drawn into the square on
        // one side only (the shore, R1, about 5.5 of its 64 pixels deep)
        // makes the water narrower there (owner, 2026-12-13,
        // input/plank_bridge_card.png: "shifted left over the grass").
        final topLeft =
            rect.center +
            _bankShift(group.first) * cell -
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
    // The drawings of its area where it has its own ([areaDrawings]).
    final style = areaStyleOf(name, c.areas[first.area].name);
    final blank = top == null ? null : art.blank(name, period, style, variant);
    final single = blank ?? art.object(name, variant, period, style);
    if (single != null) {
      final key = blank != null
          ? art.blankName(name, period, style, variant)
          : art.objectName(name, variant, period, style);
      // Its back to the nearer wall (APP-UX-016): mirrored about the square.
      final turn = mirrorBack(c, group, key);
      final onGrid = artGridOf(single.width, single.height, 1, 1);
      final Rect dest;
      if (onGrid != null) {
        // On an art grid (32, or PixelLab's 64): laid as it is, its art
        // pixel whole where it can be, standing on the square's bottom and
        // rising into the square above (docs/ArtStyle.md 1, 9), whole at
        // its size wherever it stands: never shrunk, in row 1 over the
        // column numbers (owner, 2026-12-13 morning: "The tall objects on
        // the top row shouldn't be cut at the top of the border"; "draw
        // them as they are overlapping the top part on top of the column
        // numbers"). Until then a tall thing that might not rise
        // (`mayRise` of 2026-12-12) was drawn smaller (docs/History.md).
        final (grid, rise) = onGrid;
        final p = artPixelOf(cell, dpr, grid);
        final foot = rect.bottom - (kindLift[name] ?? 0) * cell;
        // A ski chair on a lift down a column hangs from one of its two
        // cables, moved to that side (GEN-103).
        final hang = hangKinds.contains(name)
            ? (liftOf(first.grid)?.sideOf(c, group.first) ?? 0) *
                  cableSpread *
                  p
            : 0.0;
        dest = _snap(
          Rect.fromLTRB(
            rect.center.dx - grid / 2 * p + hang,
            foot - (grid + rise) * p,
            rect.center.dx + grid / 2 * p + hang,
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

  /// How far, in squares, the middle of the water on [square] lies from
  /// the square's middle: half a shore's depth away from each side where
  /// the land's bank is drawn on this square (`BorderPainter._shores`).
  Offset _bankShift(int square) {
    final x = c.cells[square];
    final plan = _plans[x.grid] ??= BorderPlan.make(c, x.grid);
    var dx = 0.0;
    var dy = 0.0;
    for (final e in plan.edges) {
      if (e.kind != BorderKind.blend || e.blend != BlendStyle.shore) continue;
      if (e.owner != square) continue;
      final side = e.owner == e.cell
          ? e.side
          : Side.values[(e.side.index + 2) % 4];
      switch (side) {
        case Side.west:
          dx += 1;
        case Side.east:
          dx -= 1;
        case Side.north:
          dy += 1;
        case Side.south:
          dy -= 1;
      }
    }
    return Offset(dx, dy) * (shoreMeanDepth / borderArt / 2);
  }

  final Map<int, BorderPlan> _plans = <int, BorderPlan>{};

  /// How far below the top of its squares what shows of an L drawing may
  /// begin, in art pixels of 64 a square; lower, it is stretched up to here.
  static const double ellTopMost = 4;

  /// The straight objects that are heaps of the ground and are laid like
  /// the Ls, filling their squares: the snow bank, drawn as a thin strip at
  /// the foot of its frame (owner, 2026-12-14, input/snowbank_small.png:
  /// "Snowbank should be bigger, I get the impression characters can be
  /// there").
  static const Set<String> heapKinds = <String>{'snow bank'};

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
    final style = areaStyleOf(name, c.areas[cells.first.area].name);
    final blank = top == null ? null : art.longBlank(name, way, period, style);
    final long =
        blank ??
        art.long(
          name,
          way,
          variants[group.first]!,
          mirror: mirrorAlong(c, group),
          back: (String d) => mirrorBack(c, group, d),
          period: period,
          style: style,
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
      var drawn = Size(image.width * p, image.height * p);
      centre -= Offset(0, rise * p / 2);
      // An L drawn low in its frame is stretched down the board until what
      // shows of it reaches the top of its squares, its foot where it was:
      // no blocked square looks like free floor (owner, 2026-12-14,
      // input/kitchen_L_offset.png: "every object's drawing must visibly
      // cover exactly the squares it blocks").
      final shows =
          (way.corner || heapKinds.contains(name)) &&
              rise == 0 &&
              long.turns == 0 &&
              !long.flipY
          ? art.figureBox(long.image)
          : null;
      final gap = shows == null
          ? 0.0
          : box.bottom - (centre.dy + (shows.bottom - 0.5) * drawn.height);
      if (shows != null &&
          (shows.top * drawn.height > ellTopMost * p || gap > 4 * p)) {
        // Its foot on the squares' foot, two art pixels up as every
        // drawing's.
        final foot = box.bottom - 2 * p;
        final reach = box.top + ellTopMost * p;
        final h = (foot - reach) / (shows.bottom - shows.top);
        final from = reach - shows.top * h;
        drawn = Size(drawn.width, h);
        centre = Offset(centre.dx, from + h / 2);
      }
      size = drawn;
    } else {
      final along = way.corner ? cell * 1.94 : cell * (group.length - 0.1);
      final deep = cell * (drawnDepth[name] ?? 0.95);
      size = way.corner
          ? Size(along, along)
          : (way == Lie.h || turned)
          ? Size(along, deep)
          : Size(deep, along);
    }
    // On its own squares and the inner square of a corner, a rise above
    // them.
    // Its whole drawing, its rise included, wherever it stands: over the
    // wall at the top of its room, over the square above and, in row 1,
    // over the column numbers (owner, 2026-12-13 morning: "draw them as
    // they are overlapping the top part on top of the column numbers").
    // The walls keep their order ([CaseGrid]: a wall across is drawn with
    // the objects, over those above it). Until then the rise was cut at
    // the top of a room, over an object or at the board's top edge
    // (`mayRise`, the audits' A-03 and A-09; docs/History.md).
    final own = Path();
    for (final y in cells) {
      own.addRect(g.rectOf(y.row, y.col));
    }
    // Round a corner, over the inner square of its L too, whose floor its
    // drawing reaches (owner, 2026-12-13 morning: "The corner object should
    // be drawn on top of the square from row 2 col 5"; until then cut at
    // that square, so as not to cover a towel on it, 2026-12-02).
    if (way.corner) own.addRect(box);
    if (onGrid && rise > 0) {
      own.addRect(
        Rect.fromLTRB(box.left, box.top - rise * p, box.right, box.top),
      );
    }
    // A window seat laid onto its wall (APP-UX-016, owner 2026-12-06):
    // moved until the couch's back touches the wall line. Its own pane is
    // cut at the wall line's inner edge, and the wall carries the board's
    // window there, as every other window ([CaseGrid]; owner, 2026-12-13,
    // on the audit's B-12, `output/scratch/more75/B-12.png` option B: "the
    // window seat's pane kept inside the wall, drawn like the other
    // windows"). Until then the pane was drawn over the line and past it
    // ("Spill past the wall", 2026-12-06; docs/History.md).
    final onWall = windowSeatShift(c, group, long.name, wallShare);
    var clip = own;
    if (onWall != null) {
      final by = onWall.by * cell;
      final half = wallShare * cell / 2;
      final (Offset move, Rect wallBand) = switch (onWall.wall) {
        WindowWall.top => (
          Offset(0, -by),
          Rect.fromLTRB(box.left, box.top, box.right, box.top + half),
        ),
        WindowWall.left => (
          Offset(-by, 0),
          Rect.fromLTRB(box.left, box.top, box.left + half, box.bottom),
        ),
        WindowWall.right => (
          Offset(by, 0),
          Rect.fromLTRB(box.right - half, box.top, box.right, box.bottom),
        ),
      };
      centre += move;
      clip = Path.combine(
        PathOperation.difference,
        own,
        Path()..addRect(wallBand),
      );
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
      clip: clip,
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

  /// Where the tops on square [i] are cut, from its top: under the board's
  /// top frame half a wall down; over a wall between two areas a whole
  /// square up, so a top rises over the drawn wall uncut (owner,
  /// 2026-12-16); else at its top.
  double _topCut(int i) {
    if (!c.isWall(i, Side.north)) return 0;
    return c.neighbor(i, Side.north) < 0 ? g.cell * wallShare / 2 : -g.cell;
  }

  /// Draws [l] on [canvas], with [with_] (a silhouette's colour filter) or
  /// the plain paint of the drawings.
  void paintLayout(Canvas canvas, ObjectLayout l, [Paint? with_]) {
    canvas.save();
    final clip = l.clip;
    if (clip != null) canvas.clipPath(clip);
    // The blank table, then its tops over it, upright: those under their
    // own cut only, not the table's drawing's (owner, 2026-12-16: a till
    // taller than its counter's rise was cut there).
    _paintTurned(canvas, l, with_);
    canvas
      ..restore()
      ..save();
    if (l.tops.isNotEmpty) {
      // Each top on its table's own squares only: never over the wall into
      // the room above (the emulator audit of 2026-12-12), whatever rise
      // the table's drawing has.
      // Nor over the board's top frame (the gameplay audit of 2026-12-12,
      // A-18: the worktop's bowls over it on Easy 1): from under it. Over
      // a wall between two areas it rises, as a sofa does at a room's top
      // (owner, 2026-12-16, a card reader cut on a Cafe's counter: "Let it
      // rise over the wall"; cut under it from 2026-12-12 until then).
      final own = Path();
      for (final i in l.group) {
        final r = g.rectOf(c.cells[i].row, c.cells[i].col);
        own.addRect(
          Rect.fromLTRB(r.left, r.top + _topCut(i), r.right, r.bottom),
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
  const BoardCast(
    this.shadows,
    this.ice,
    this.size, [
    this.each = const <int, ui.Picture>{},
  ]);

  /// The shadows in ink, opaque at their foot: the painter lays them at
  /// [shadowAlpha], so where two overlap they never darken past it.
  final ui.Image? shadows;

  /// The still reflections on ice, already at [reflectionAlpha].
  final ui.Image? ice;

  /// The board in art pixels.
  final Size size;

  /// The shadow of each object alone, by the first square of the object,
  /// in the same art pixels as [shadows]: the opening animation carries
  /// each shadow with its object, in step (owner, 2026-12-13: "When objects
  /// are placed when the grid is initialized, we should show them coming
  /// with their shadow too"; APP-UX-020).
  final Map<int, ui.Picture> each;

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
    final board = Canvas(shadowRecorder);
    final each = <int, ui.Picture>{};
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
      final oneRecorder = ui.PictureRecorder();
      final shade = Canvas(oneRecorder);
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
      final one = oneRecorder.endRecording();
      each[group.first] = one;
      board.drawPicture(one);
    }
    final shadowPicture = shadowRecorder.endRecording();
    final icePicture = iceRecorder.endRecording();
    final cast = BoardCast(
      shadows == 0 ? null : shadowPicture.toImageSync(w, h),
      reflections == 0 ? null : icePicture.toImageSync(w, h),
      Size(w.toDouble(), h.toDouble()),
      each,
    );
    shadowPicture.dispose();
    icePicture.dispose();
    return cast;
  }
}
