/// A train station on the board (GEN-100; owner, 2026-12-11, night, on the
/// mock boards `output/scratch/more35/`; docs/ArtStyle.md 20): the rails
/// and sleepers under every track square, the yellow safety line along a
/// platform's edge, the buffer stop at an empty track's end, and each car
/// drawn as a car: a rounded shell over its squares with window strips on
/// its long sides and its floor seen through the roof, couplers where two
/// cars meet in place of a wall. Painted by code, like the floors of
/// 2026-12-11 (`floor_paint.dart`); the engine's nose is a drawing
/// (`objects/train_nose_*`, `Art.trainNose`).
///
/// A view of what the case holds: the tracks are the squares the grid
/// lacks (a station's grid is whole but for its tracks) and the squares of
/// its cars; nothing here decides a rule.
library;

import 'dart:ui';

import '../data/christmas.dart' show findSetting;
import '../data/layout.dart' show StationLayout;
import '../data/settings.dart' show trainNoseKind;
import '../engine/model.dart';

/// Art pixels across a square (`gridArt`, board_life.dart).
const double _px = 32;

/// How far a car's shell stands in from its track square's long sides,
/// and from its ends, in art pixels: the rails show beside it (the mock).
const double shellSide = 3;
const double shellEnd = 1.5;

/// How strongly the rails and sleepers show through a car's floor: faintly
/// (the board review of 2026-12-12).
const double railsThroughFloor = 0.28;

/// How large a person sits inside a car, as a share of the square: 0.78,
/// not the 0.9 of a head elsewhere, so the shell's rim reads over them
/// (the mock boards; docs/ArtStyle.md 20).
const double carHeadShare = 0.78;

/// The colours of one train's shells: body, its lit rim, its shade.
class ShellColours {
  const ShellColours(this.body, this.light, this.dark, {this.snow = false});
  final Color body;
  final Color light;
  final Color dark;

  /// Snow on the roof's rim (the Snow Train).
  final bool snow;
}

/// The modern red of the Train (the mock's, which the noses match), the
/// same with snow for the Snow Train, a steam train's green.
const ShellColours modernShell = ShellColours(
  Color(0xFFA83632),
  Color(0xFFCE604E),
  Color(0xFF702022),
);
const ShellColours snowShell = ShellColours(
  Color(0xFFA83632),
  Color(0xFFCE604E),
  Color(0xFF702022),
  snow: true,
);
const ShellColours steamShell = ShellColours(
  Color(0xFF2E5E3E),
  Color(0xFF4E8A5A),
  Color(0xFF1C3A26),
);

const Color _ink = Color(0xFF1C0F1A);
const Color _ballast = Color(0xFF8A8078);
const Color _ballastDark = Color(0xFF6E655E);
const Color _sleeper = Color(0xFF7A5634);
const Color _sleeperDark = Color(0xFF55391F);
const Color _rail = Color(0xFFC4C8CE);
const Color _railDark = Color(0xFF6E737D);
const Color _safety = Color(0xFFE8BE2C);
const Color _edge = Color(0xFFE2DCCB);
const Color _window = Color(0xFF9CCDE6);
const Color _snow = Color(0xFFF4F7FB);
const Color _bufferRed = Color(0xFFC0392B);
const Color _bufferWhite = Color(0xFFF2EEE4);

/// The station of grid [gridIndex] of [c], or null when its place is no
/// station.
class StationPlan {
  StationPlan._(this.c, this.gridIndex, this.plan);

  static StationPlan? of(CaseDef c, int gridIndex) {
    final setting = findSetting(c.setting);
    final plan = setting?.layout;
    if (plan is! StationLayout) return null;
    final s = StationPlan._(c, gridIndex, plan);
    return s.carCells.isEmpty ? null : s;
  }

  final CaseDef c;
  final int gridIndex;
  final StationLayout plan;

  GridDef get grid => c.grids[gridIndex];

  /// The areas that are cars (the engine too): indoors and not a room
  /// of the building.
  late final Set<int> cars = () {
    final setting = findSetting(c.setting)!;
    final indoor = <String, bool>{
      for (final a in setting.areas) a.name: a.indoor,
    };
    return <int>{
      for (var a = 0; a < c.areas.length; a++)
        if ((indoor[c.areas[a].name] ?? false) &&
            !plan.building.contains(c.areas[a].name))
          a,
    };
  }();

  /// The squares of the cars on this grid, by index.
  late final Set<int> carCells = <int>{
    for (final x in c.cells)
      if (x.grid == gridIndex && cars.contains(x.area)) x.index,
  };

  /// Whether the tracks run down the grid: a car's squares share a column.
  late final bool down = () {
    final byArea = <int, Set<int>>{};
    for (final i in carCells) {
      (byArea[c.cells[i].area] ??= <int>{}).add(c.cells[i].col);
    }
    return byArea.values.any((Set<int> cols) => cols.length == 1) &&
        !byArea.values.any((Set<int> cols) => cols.length > 1);
  }();

  /// The squares the grid lacks: rails with no car on them.
  late final List<(int, int)> bare = <(int, int)>[
    for (var r = 0; r < grid.rows; r++)
      for (var k = 0; k < grid.cols; k++)
        if (grid.cellAt[r][k] < 0) (r, k),
  ];

  bool _track(int r, int k) {
    if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
    final i = grid.cellAt[r][k];
    return i < 0 || carCells.contains(i);
  }

  /// Whether the wall on [side] of square [index] is a car's: between two
  /// cars (a coupler stands there) or from a car to the bare rails.
  bool carWall(int index, Side side) {
    if (!carCells.contains(index)) return false;
    final n = c.neighbor(index, side);
    return n < 0 || carCells.contains(n);
  }

  /// Whether square [index] is inside a car.
  bool inCar(int index) => carCells.contains(index);

  /// The rails under every track square, the platforms' edges and the
  /// buffer stops; under the objects. [rectOf] gives a square's box.
  void paintTrack(Canvas canvas, Rect Function(int, int) rectOf, double cell) {
    final p = cell / _px;
    for (final (r, k) in bare) {
      _rails(canvas, rectOf(r, k), p);
    }
    // Under a car: the ballast and the sleepers' ends beside its shell,
    // and the rails and sleepers faintly through its floor, so that it
    // reads as a train on rails (the board review of 2026-12-12: "No
    // rails show under the cars, only a pink/red fill").
    for (final i in carCells) {
      final x = c.cells[i];
      final rect = rectOf(x.row, x.col);
      canvas
        ..save()
        ..clipPath(
          Path()
            ..fillType = PathFillType.evenOdd
            ..addRect(rect)
            ..addRect(_inset(rect, p)),
        );
      _rails(canvas, rect, p, wide: true);
      canvas
        ..restore()
        ..save()
        ..clipRect(_inset(rect, p))
        ..saveLayer(
          rect,
          Paint()..color = const Color.fromRGBO(0, 0, 0, railsThroughFloor),
        );
      _rails(canvas, rect, p, bed: false);
      canvas
        ..restore()
        ..restore();
    }
    _platformEdges(canvas, rectOf, p);
    _bufferStops(canvas, rectOf, p);
  }

  Rect _inset(Rect rect, double p) => down
      ? Rect.fromLTRB(
          rect.left + shellSide * p,
          rect.top,
          rect.right - shellSide * p,
          rect.bottom,
        )
      : Rect.fromLTRB(
          rect.left,
          rect.top + shellSide * p,
          rect.right,
          rect.bottom - shellSide * p,
        );

  /// Ballast, wooden sleepers and two steel rails along the track; the
  /// sleepers from edge to edge where [wide] (their ends beside a car's
  /// shell), no ballast where not [bed] (seen through a car's floor).
  void _rails(
    Canvas canvas,
    Rect rect,
    double p, {
    bool wide = false,
    bool bed = true,
  }) {
    final paint = Paint()..isAntiAlias = false;
    if (bed) canvas.drawRect(rect, paint..color = _ballast);
    // Rect in art pixels along (a) and across (w) the track.
    Rect at(double a0, double w0, double a1, double w1) => down
        ? Rect.fromLTRB(
            rect.left + w0 * p,
            rect.top + a0 * p,
            rect.left + w1 * p,
            rect.top + a1 * p,
          )
        : Rect.fromLTRB(
            rect.left + a0 * p,
            rect.top + w0 * p,
            rect.left + a1 * p,
            rect.top + w1 * p,
          );
    // A speck of darker stone, the same in every square.
    if (bed) {
      for (final (a, w) in const <(double, double)>[
        (5, 2),
        (13, 28),
        (22, 4),
      ]) {
        canvas.drawRect(at(a, w, a + 1, w + 1), paint..color = _ballastDark);
      }
    }
    final (double from, double to) = wide ? (0, _px) : (3, 29);
    for (var a = 1.0; a < _px; a += 8) {
      canvas
        ..drawRect(at(a, from, a + 4, to), paint..color = _sleeper)
        ..drawRect(at(a + 3, from, a + 4, to), paint..color = _sleeperDark);
    }
    for (final w in const <double>[8, 22]) {
      canvas
        ..drawRect(at(0, w, _px, w + 2), paint..color = _rail)
        ..drawRect(at(0, w + 1.5, _px, w + 2), paint..color = _railDark);
    }
  }

  /// A pale edge and the yellow safety line on every platform square
  /// beside a track.
  void _platformEdges(Canvas canvas, Rect Function(int, int) rectOf, double p) {
    final paint = Paint()..isAntiAlias = false;
    for (final x in c.cells) {
      if (x.grid != gridIndex) continue;
      if (!plan.platforms.contains(c.areas[x.area].name)) continue;
      final rect = rectOf(x.row, x.col);
      for (final (side, dr, dk) in const <(Side, int, int)>[
        (Side.north, -1, 0),
        (Side.south, 1, 0),
        (Side.west, 0, -1),
        (Side.east, 0, 1),
      ]) {
        if (!_track(x.row + dr, x.col + dk)) continue;
        Rect strip(double from, double to) => switch (side) {
          Side.north => Rect.fromLTRB(
            rect.left,
            rect.top + from * p,
            rect.right,
            rect.top + to * p,
          ),
          Side.south => Rect.fromLTRB(
            rect.left,
            rect.bottom - to * p,
            rect.right,
            rect.bottom - from * p,
          ),
          Side.west => Rect.fromLTRB(
            rect.left + from * p,
            rect.top,
            rect.left + to * p,
            rect.bottom,
          ),
          Side.east => Rect.fromLTRB(
            rect.right - to * p,
            rect.top,
            rect.right - from * p,
            rect.bottom,
          ),
        };
        canvas
          ..drawRect(strip(0, 2), paint..color = _edge)
          ..drawRect(strip(4, 5.5), paint..color = _safety);
      }
    }
  }

  /// A red and white beam across an empty track where it meets the
  /// building: the end of the line.
  void _bufferStops(Canvas canvas, Rect Function(int, int) rectOf, double p) {
    for (final (r, k) in bare) {
      // The neighbour along the track that is a square of no track.
      for (final (dr, dk)
          in down
              ? const <(int, int)>[(-1, 0), (1, 0)]
              : const <(int, int)>[(0, -1), (0, 1)]) {
        final rr = r + dr;
        final kk = k + dk;
        if (rr < 0 || kk < 0 || rr >= grid.rows || kk >= grid.cols) continue;
        if (_track(rr, kk)) continue;
        _beam(canvas, rectOf(r, k), p, dr, dk);
      }
    }
  }

  /// The buffer stop's beam on the side ([dr], [dk]) of the track square
  /// [rect] that meets the building.
  void _beam(Canvas canvas, Rect rect, double p, int dr, int dk) {
    // The beam, 4 art pixels deep, 2 in from the building's side.
    final Rect beam;
    if (down) {
      final y = dr < 0 ? rect.top + 2 * p : rect.bottom - 6 * p;
      beam = Rect.fromLTRB(rect.left + 5 * p, y, rect.right - 5 * p, y + 4 * p);
    } else {
      final x = dk < 0 ? rect.left + 2 * p : rect.right - 6 * p;
      beam = Rect.fromLTRB(x, rect.top + 5 * p, x + 4 * p, rect.bottom - 5 * p);
    }
    final paint = Paint()..isAntiAlias = false;
    canvas.drawRect(beam.inflate(p), paint..color = _ink);
    canvas.drawRect(beam, paint..color = _bufferWhite);
    const stripes = 5;
    for (var i = 0; i < stripes; i += 2) {
      final part = down
          ? Rect.fromLTWH(
              beam.left + beam.width * i / stripes,
              beam.top,
              beam.width / stripes,
              beam.height,
            )
          : Rect.fromLTWH(
              beam.left,
              beam.top + beam.height * i / stripes,
              beam.width,
              beam.height / stripes,
            );
      canvas.drawRect(part, paint..color = _bufferRed);
    }
  }

  /// The colours of this place's shells.
  ShellColours get colours => switch (c.setting) {
    'snowtrain' => snowShell,
    'train_vintage' => steamShell,
    _ => modernShell,
  };

  /// Each car's shell over its squares (the engine's over its cab, the
  /// nose drawn), its windows on the long sides where the case has them,
  /// and the couplers between cars: over the objects and the people.
  void paintShells(Canvas canvas, Rect Function(int, int) rectOf, double cell) {
    final p = cell / _px;
    final colours = this.colours;
    final byArea = <int, List<Cell>>{};
    for (final i in carCells) {
      (byArea[c.cells[i].area] ??= <Cell>[]).add(c.cells[i]);
    }
    for (final squares in byArea.values) {
      final nose = squares.where(
        (Cell x) => x.kind >= 0 && c.kinds[x.kind].name == trainNoseKind,
      );
      final body = squares.where((Cell x) => !nose.contains(x)).toList();
      if (body.isEmpty) continue;
      var box = rectOf(body.first.row, body.first.col);
      for (final x in body) {
        box = box.expandToInclude(rectOf(x.row, x.col));
      }
      var shell = _inset(box, p);
      shell = down
          ? Rect.fromLTRB(
              shell.left,
              shell.top + shellEnd * p,
              shell.right,
              shell.bottom - shellEnd * p,
            )
          : Rect.fromLTRB(
              shell.left + shellEnd * p,
              shell.top,
              shell.right - shellEnd * p,
              shell.bottom,
            );
      // The engine's shell runs on into its nose, which the drawing ends.
      Side? open;
      if (nose.isNotEmpty) {
        final n = nose.first;
        final b = body.first;
        open = n.row < b.row
            ? Side.north
            : n.row > b.row
            ? Side.south
            : n.col < b.col
            ? Side.west
            : Side.east;
        shell = switch (open) {
          Side.north => Rect.fromLTRB(
            shell.left,
            box.top - p,
            shell.right,
            shell.bottom,
          ),
          Side.south => Rect.fromLTRB(
            shell.left,
            shell.top,
            shell.right,
            box.bottom + p,
          ),
          Side.west => Rect.fromLTRB(
            box.left - p,
            shell.top,
            shell.right,
            shell.bottom,
          ),
          Side.east => Rect.fromLTRB(
            shell.left,
            shell.top,
            box.right + p,
            shell.bottom,
          ),
        };
      }
      final round = Radius.circular(5 * p);
      final rrect = RRect.fromRectAndCorners(
        shell,
        topLeft: open == Side.north || open == Side.west ? Radius.zero : round,
        topRight: open == Side.north || open == Side.east ? Radius.zero : round,
        bottomLeft: open == Side.south || open == Side.west
            ? Radius.zero
            : round,
        bottomRight: open == Side.south || open == Side.east
            ? Radius.zero
            : round,
      );
      canvas.save();
      if (open != null) {
        // Nothing of the rim over the nose's drawing.
        canvas.clipRect(box);
      }
      // The rim: the body's colour 3 pixels wide between two ink lines,
      // lit on its top and left.
      final rim = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3 * p
        ..color = colours.body;
      canvas.drawRRect(rrect.deflate(1.5 * p), rim);
      final lit = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = p
        ..color = colours.light;
      canvas
        ..drawLine(
          Offset(shell.left + 2 * p, shell.top + 6 * p),
          Offset(shell.left + 2 * p, shell.bottom - 6 * p),
          lit,
        )
        ..drawLine(
          Offset(shell.left + 6 * p, shell.top + 2 * p),
          Offset(shell.right - 6 * p, shell.top + 2 * p),
          lit,
        );
      final ink = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = p
        ..color = _ink;
      canvas
        ..drawRRect(rrect.deflate(p / 2), ink)
        ..drawRRect(rrect.deflate(3.5 * p), ink..color = colours.dark);
      if (colours.snow) {
        final snow = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5 * p
          ..color = _snow;
        canvas.drawLine(
          Offset(shell.left + 5 * p, shell.top + 1.5 * p),
          Offset(shell.right - 5 * p, shell.top + 1.5 * p),
          snow,
        );
      }
      // The windows: a pale strip on the rim where the case has one.
      for (final x in body) {
        final rect = rectOf(x.row, x.col);
        for (final o in c.openings) {
          if (o.cell != x.index || o.isDoor) continue;
          final along = down
              ? (o.side == Side.west || o.side == Side.east)
              : (o.side == Side.north || o.side == Side.south);
          if (!along) continue;
          final pane = switch (o.side) {
            Side.west => Rect.fromLTRB(
              shell.left + p,
              rect.top + 8 * p,
              shell.left + 3 * p,
              rect.bottom - 8 * p,
            ),
            Side.east => Rect.fromLTRB(
              shell.right - 3 * p,
              rect.top + 8 * p,
              shell.right - p,
              rect.bottom - 8 * p,
            ),
            Side.north => Rect.fromLTRB(
              rect.left + 8 * p,
              shell.top + p,
              rect.right - 8 * p,
              shell.top + 3 * p,
            ),
            Side.south => Rect.fromLTRB(
              rect.left + 8 * p,
              shell.bottom - 3 * p,
              rect.right - 8 * p,
              shell.bottom - p,
            ),
          };
          canvas.drawRect(pane, Paint()..color = _window);
        }
      }
      canvas.restore();
    }
    // The buffer stop at the building's end of the train's track, the
    // last car against it (a terminus; the board review of 2026-12-12).
    for (final i in carCells) {
      final x = c.cells[i];
      for (final (dr, dk)
          in down
              ? const <(int, int)>[(-1, 0), (1, 0)]
              : const <(int, int)>[(0, -1), (0, 1)]) {
        final rr = x.row + dr;
        final kk = x.col + dk;
        if (rr < 0 || kk < 0 || rr >= grid.rows || kk >= grid.cols) continue;
        if (_track(rr, kk)) continue;
        _beam(canvas, rectOf(x.row, x.col), p, dr, dk);
      }
    }
    // The couplers: a small dark bellows across the gap between two cars.
    final fill = Paint()..color = _ink;
    final grey = Paint()..color = const Color(0xFF4A4652);
    for (final i in carCells) {
      final x = c.cells[i];
      final side = down ? Side.south : Side.east;
      final n = c.neighbor(i, side);
      if (n < 0 || !carCells.contains(n) || c.cells[n].area == x.area) {
        continue;
      }
      final rect = rectOf(x.row, x.col);
      final mid = down ? rect.bottomCenter : rect.centerRight;
      final box = Rect.fromCenter(
        center: mid,
        width: (down ? 8 : 5) * p,
        height: (down ? 5 : 8) * p,
      );
      canvas
        ..drawRect(box, fill)
        ..drawRect(box.deflate(p), grey);
    }
  }
}
