/// The small motions of the board (owner, 2026-12-04, night; APP-UX-020):
/// the drawing of a new board "From the nearest edge", the drop of a piece
/// just placed (and the shake of a wrong one) and the solved celebration.
/// Their timing is here, as plain functions a test reads; the grid's
/// painter (`case_grid.dart`) and the case screen use them.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/wording.dart' show Mode;
import 'board_objects.dart' show BoardCast, shadowAlpha;
import 'grid_geometry.dart';
import 'ui_art.dart';

/// A piece just placed at [t] of its first pulse (APP-UX-020, owner
/// 2026-12-04: "Piece placement bounce"): its shift in squares (it drops
/// from a third of a square above, lands, bounces a little), the way of its
/// puff of dust (-1 for none), and on a [wrong] square a short shake after
/// it has landed.
({double dx, double dy, double dust}) placeDrop(
  double t, {
  bool wrong = false,
}) {
  const fall = 0.35;
  const bounce = 0.6;
  double dy;
  if (t < fall) {
    final q = t / fall;
    dy = -0.3 * (1 - q * q);
  } else if (t < bounce) {
    dy = -0.06 * math.sin(math.pi * (t - fall) / (bounce - fall));
  } else {
    dy = 0;
  }
  final dust = t < fall || t >= 0.95 ? -1.0 : (t - fall) / (0.95 - fall);
  var dx = 0.0;
  if (wrong && t >= bounce && t < 1) {
    final q = (t - bounce) / (1 - bounce);
    dx = 0.1 * math.sin(q * 3 * 2 * math.pi) * (1 - q);
  }
  return (dx: dx, dy: dy, dust: dust);
}

/// The drawing of a new board (owner, 2026-12-04, night: "a small
/// animation when the board is drawn gradually, but fast, e.g. 1-2
/// seconds, in which the objects appear from left/right/top/bottom and land
/// in their designated spots" -> "From the nearest edge"; APP-UX-020): the
/// floors, lines and walls sweep in from the top left corner in [sweepMs];
/// then each object, in the order of its square from the top left, flies in
/// from the edge of the board nearest to it and lands with a tiny bounce,
/// [flightMs] each, one after another, all in by [maxMs] at most.
@immutable
class BoardEntrance {
  const BoardEntrance(this.order);

  /// The objects of [c] and their turns: by the first square of each, in
  /// the order of its grid, then its row plus its column, then its square.
  factory BoardEntrance.of(CaseDef c) {
    final firsts = <int>[for (final group in objectsOf(c)) group.first]
      ..sort((int a, int b) {
        final x = c.cells[a];
        final y = c.cells[b];
        if (x.grid != y.grid) return x.grid.compareTo(y.grid);
        final d = (x.row + x.col).compareTo(y.row + y.col);
        return d != 0 ? d : a.compareTo(b);
      });
    return BoardEntrance(<int, int>{
      for (final (int i, int first) in firsts.indexed) first: i,
    });
  }

  /// The first square of each object, and its turn.
  final Map<int, int> order;

  static const double sweepMs = 300;
  static const double flightMs = 380;
  static const double gapMs = 70;
  static const double maxMs = 1800;

  /// The share of an object's flight spent travelling; the rest is its
  /// bounce on landing.
  static const double travel = 0.75;

  int get count => order.length;

  /// The time between two objects: [gapMs], less when there are so many
  /// that the last would land after [maxMs].
  double get stagger => count <= 1
      ? 0
      : math.min(gapMs, (maxMs - sweepMs - flightMs) / (count - 1));

  double get totalMs =>
      count == 0 ? sweepMs : sweepMs + flightMs + stagger * (count - 1);

  Duration get total => Duration(milliseconds: totalMs.ceil());

  /// How far the floors and walls are drawn, 0 to 1, [ms] after the start.
  double sweep(double ms) => (ms / sweepMs).clamp(0.0, 1.0);

  /// How far the object of turn [turn] is on its flight, 0 to 1.
  double flight(int turn, double ms) =>
      ((ms - sweepMs - turn * stagger) / flightMs).clamp(0.0, 1.0);

  /// When the object of turn [turn] touches its square (its pop).
  double landsAt(int turn) => sweepMs + turn * stagger + flightMs * travel;

  /// How far an object [box] on a board [board] starts from its place:
  /// out over the edge of the board nearest to it, so that it is just off
  /// the board on that side.
  static Offset away(Rect box, Rect board) {
    final left = box.left - board.left;
    final right = board.right - box.right;
    final top = box.top - board.top;
    final bottom = board.bottom - box.bottom;
    final least = <double>[left, right, top, bottom].reduce(math.min);
    if (least == left) return Offset(-(left + box.width), 0);
    if (least == right) return Offset(right + box.width, 0);
    if (least == top) return Offset(0, -(top + box.height));
    return Offset(0, bottom + box.height);
  }

  /// Where an object is at [p] of its flight: its shift from its place,
  /// and its squash on landing (1 at rest; a little flatter and wider as it
  /// lands).
  static (Offset shift, double squash) at(double p, Offset from) {
    if (p >= 1) return (Offset.zero, 1);
    if (p < travel) {
      final e = Curves.easeOutCubic.transform(p / travel);
      return (from * (1 - e), 1);
    }
    final b = (p - travel) / (1 - travel);
    return (Offset.zero, 1 - 0.12 * math.sin(math.pi * b));
  }
}

/// The box of object [group] of [c] on [g]: its squares together.
Rect boxOfSquares(CaseDef c, GridGeometry g, List<int> group) {
  final first = c.cells[group.first];
  var box = g.rectOf(first.row, first.col);
  for (final i in group) {
    box = box.expandToInclude(g.rectOf(c.cells[i].row, c.cells[i].col));
  }
  return box;
}

/// Saves [canvas] and moves it to where an object of [box] is at [flight]
/// (0 to 1) of its way onto [board] (APP-UX-020): off the nearest edge, on
/// its way, squashed a little as it lands. The object and its shadow both
/// go through here, so they move in step (owner, 2026-12-13).
void flownTo(Canvas canvas, Rect box, double flight, Rect board) {
  final (shift, squash) = BoardEntrance.at(
    flight,
    BoardEntrance.away(box, board),
  );
  final foot = box.bottomCenter;
  canvas
    ..save()
    ..translate(shift.dx, shift.dy)
    ..translate(foot.dx, foot.dy)
    ..scale(2 - squash, squash)
    ..translate(-foot.dx, -foot.dy);
}

/// The shadows while a board is drawn: each object's own
/// ([BoardCast.each]) of [groups], moved with it ([flownTo]) from the
/// moment it comes in ([flightOf] over 0), never before or after it (owner,
/// 2026-12-13: "When objects are placed when the grid is initialized, we
/// should show them coming with their shadow too"). One layer at
/// [shadowAlpha], as the still board's: where two overlap they never darken
/// past it, and when the last lands it is the still board's layer. [bobOf]
/// is the shift of a train car the object rides in.
void paintShadowsInFlight(
  Canvas canvas,
  BoardCast cast,
  Iterable<List<int>> groups,
  double Function(List<int> group) flightOf,
  Rect Function(List<int> group) boxOf,
  Rect board,
  Offset Function(List<int> group) bobOf,
) {
  if (cast.each.isEmpty) return;
  canvas.saveLayer(
    null,
    Paint()..color = const Color.fromRGBO(0, 0, 0, shadowAlpha),
  );
  for (final group in groups) {
    final shadow = cast.each[group.first];
    if (shadow == null) continue;
    final flight = flightOf(group);
    if (flight <= 0) continue;
    final moving = flight < 1;
    if (moving) flownTo(canvas, boxOf(group), flight, board);
    final by = bobOf(group);
    canvas
      ..save()
      ..translate(board.left + by.dx, board.top + by.dy)
      ..scale(board.width / cast.size.width, board.height / cast.size.height)
      ..drawPicture(shadow)
      ..restore();
    if (moving) canvas.restore();
  }
  canvas.restore();
}

/// The part of a board [size] that the sweep has drawn at [s] (0 to 1): the
/// squares whose share across plus share down is at most twice [s].
Path sweptPart(Size size, double s) {
  final k = 2 * s;
  final w = size.width;
  final h = size.height;
  // The corners in order round the board, with their value x/w + y/h.
  final corners = <(Offset, double)>[
    (Offset.zero, 0),
    (Offset(w, 0), 1),
    (Offset(w, h), 2),
    (Offset(0, h), 1),
  ];
  final path = Path();
  var first = true;
  void to(Offset p) {
    if (first) {
      path.moveTo(p.dx, p.dy);
      first = false;
    } else {
      path.lineTo(p.dx, p.dy);
    }
  }

  for (var i = 0; i < 4; i++) {
    final (a, fa) = corners[i];
    final (b, fb) = corners[(i + 1) % 4];
    if (fa <= k) to(a);
    if ((fa <= k) != (fb <= k)) to(Offset.lerp(a, b, (k - fa) / (fb - fa))!);
  }
  return path..close();
}

/// The solved celebration on the board (owner, 2026-12-04, night: "Solved
/// celebration"; APP-UX-020): sparkles burst from the find once the glass
/// has settled over it (APP-GAM-016: it arrives over 1.4 s, nearly all of
/// its way by [startMs]); Christmas a puff of snow, the cats paw prints.
abstract final class Celebration {
  static const double startMs = 900;
  static const double burstMs = 800;
  static Duration get total =>
      Duration(milliseconds: (startMs + burstMs).round());

  /// How many bits fly out.
  static const int bits = 10;

  /// How far the burst is, 0 to 1 (-1 before it starts), at [t] of
  /// [total].
  static double burst(double t) {
    final ms = t * total.inMilliseconds;
    if (ms < startMs || t >= 1) return -1;
    return (ms - startMs) / burstMs;
  }
}

/// The puff of dust under a piece just placed, [t] of its way (-1: none):
/// a few pale grains running out to both sides of the square's foot and
/// fading.
void paintDust(Canvas canvas, Rect square, double cell, double t) {
  if (t < 0 || t >= 1) return;
  final grain = math.max(2.0, cell * 0.06);
  final paint = Paint()
    ..color = const Color(0xFFE9DCC4).withValues(alpha: 0.9 * (1 - t));
  final edge = Paint()
    ..color = const Color(0xFF8C7A62).withValues(alpha: 0.7 * (1 - t));
  final foot = Offset(square.center.dx, square.bottom - cell * 0.12);
  for (var i = 0; i < 6; i++) {
    final side = i.isEven ? -1.0 : 1.0;
    final far = cell * (0.28 + 0.1 * (i ~/ 2)) * (0.6 + 0.8 * t);
    final up = cell * 0.08 * (i ~/ 2) * t;
    final at = foot + Offset(side * far, -up);
    final r = Rect.fromCenter(center: at, width: grain, height: grain);
    canvas
      ..drawRect(r.inflate(0.6), edge)
      ..drawRect(r, paint);
  }
}

/// The bits that burst from the find of a solved board at [b] of their
/// way (APP-UX-020): gold sparkles; at Christmas snow; for the cats paw
/// prints. They start at the glass's ring and fly out, fading.
void paintCelebration(
  Canvas canvas,
  Offset centre,
  double cell,
  double b,
  Mode mode,
) {
  final e = Curves.easeOutCubic.transform(b);
  final fade = 1 - b * b;
  for (var i = 0; i < Celebration.bits; i++) {
    final angle = (i + 0.3 * (i % 3)) * 2 * math.pi / Celebration.bits;
    final way = Offset(math.cos(angle), math.sin(angle));
    final at = centre + way * cell * (UiArt.glassRing + 1.1 * e);
    final size = cell * (i.isEven ? 0.16 : 0.11);
    switch (mode) {
      case Mode.christmas:
        // A flake of snow: white, edged so it shows on a pale floor.
        canvas
          ..drawCircle(
            at,
            size * 0.55 + 0.8,
            Paint()..color = const Color(0xFF5A6C80).withValues(alpha: fade),
          )
          ..drawCircle(
            at,
            size * 0.55,
            Paint()..color = Colors.white.withValues(alpha: fade),
          );
      case Mode.cat:
        // A paw print turned outward: a pad and three toes.
        final ink = Paint()
          ..color = const Color(0xFF7A4A2A).withValues(alpha: fade);
        canvas
          ..save()
          ..translate(at.dx, at.dy)
          ..rotate(angle + math.pi / 2)
          ..drawOval(
            Rect.fromCenter(
              center: Offset(0, size * 0.25),
              width: size * 0.9,
              height: size * 0.7,
            ),
            ink,
          );
        for (final dx in <double>[-0.42, 0, 0.42]) {
          canvas.drawCircle(
            Offset(dx * size, -size * (dx == 0 ? 0.45 : 0.3)),
            size * 0.2,
            ink,
          );
        }
        canvas.restore();
      case Mode.detective:
        // A gold sparkle: a cross of square pixels, edged in brown.
        final gold = Paint()
          ..color = const Color(0xFFF4D35E).withValues(alpha: fade);
        final edge = Paint()
          ..color = const Color(0xFF7A5A1E).withValues(alpha: fade);
        final arm = size * 0.5;
        final w = math.max(2.0, size * 0.26);
        for (final r in <Rect>[
          Rect.fromCenter(center: at, width: w, height: arm * 2),
          Rect.fromCenter(center: at, width: arm * 2, height: w),
        ]) {
          canvas.drawRect(r.inflate(0.8), edge);
        }
        for (final r in <Rect>[
          Rect.fromCenter(center: at, width: w, height: arm * 2),
          Rect.fromCenter(center: at, width: arm * 2, height: w),
        ]) {
          canvas.drawRect(r, gold);
        }
    }
  }
}
