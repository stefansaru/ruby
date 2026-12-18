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

/// Half the width of the runner down a car's aisle, in art pixels: a strip
/// of 8 across the line between its two lanes.
const double runnerHalf = 4;

/// How large a person sits inside a car, as a share of the square: 0.78,
/// not the 0.9 of a head elsewhere, so that the shell's rim reads round
/// them (the mock boards; docs/ArtStyle.md 20). The heads and the car's
/// objects are drawn over the rim since 2026-12-13 (owner: "The objects
/// inside of the train should be drawn on top of the train").
const double carHeadShare = 0.78;

/// The colours of one train's shells: body, its lit rim, its shade.
class ShellColours {
  const ShellColours(
    this.body,
    this.light,
    this.dark, {
    this.snow = false,
    this.runner = const Color(0xFF7A2E3A),
    this.runnerEdge = const Color(0xFFC9A55A),
  });
  final Color body;
  final Color light;
  final Color dark;

  /// The runner down a car's aisle, and the pale line along its edges.
  final Color runner;
  final Color runnerEdge;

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
  runner: Color(0xFF8A2F2A),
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

  /// Whether the tracks run down the grid: the engine's nose lies across
  /// them (its two squares share a row), or else a car is longer down
  /// than across (a car is two squares wide since 2026-12-12, GEN-100; a
  /// grid without the engine has a long car).
  late final bool down = () {
    final nose = <Cell>[
      for (final i in carCells)
        if (c.cells[i].kind >= 0 &&
            c.kinds[c.cells[i].kind].name == trainNoseKind)
          c.cells[i],
    ];
    if (nose.length > 1) return nose.first.row == nose.last.row;
    final byArea = <int, List<Cell>>{};
    for (final i in carCells) {
      (byArea[c.cells[i].area] ??= <Cell>[]).add(c.cells[i]);
    }
    return byArea.values.any(
      (List<Cell> sq) =>
          sq.map((Cell x) => x.row).toSet().length >
          sq.map((Cell x) => x.col).toSet().length,
    );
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

  /// The rails under every track square, the platforms' edges, the buffer
  /// stops and the runner down each car's aisle; under the objects.
  /// [rectOf] gives a square's box; [shift] moves a car (by area) with its
  /// bob (board_life.dart `trainBobOf`): its runner goes with it, the rails
  /// stay.
  void paintTrack(
    Canvas canvas,
    Rect Function(int, int) rectOf,
    double cell, {
    Map<int, Offset> shift = const <int, Offset>{},
  }) {
    final p = cell / _px;
    for (final (r, k) in bare) {
      _rails(canvas, rectOf(r, k), p);
    }
    // Under a car: the ballast and the sleepers' ends beside its shell, so
    // that it reads as a train on rails (the board review of 2026-12-12:
    // "No rails show under the cars, only a pink/red fill"). Its floor is
    // opaque (owner, 2026-12-13, 14.jpeg: "the in-train floor not
    // see-through (no tracks under it)"; the rails showed through it at 28%
    // from 2026-12-12).
    // The band beside the shell is the car's, not each square's: a car two
    // squares wide shows no rails down its middle (owner, 2026-12-13, on
    // walls round 3: "the engine room's floor opaque, never see-through";
    // the sleepers showed between the engine's two squares, which have no
    // runner over them).
    for (final squares in _byArea.values) {
      var box = rectOf(squares.first.row, squares.first.col);
      for (final x in squares) {
        box = box.expandToInclude(rectOf(x.row, x.col));
      }
      canvas
        ..save()
        ..clipPath(
          Path()
            ..fillType = PathFillType.evenOdd
            ..addRect(box)
            ..addRect(_inset(box, p)),
        );
      for (final x in squares) {
        _rails(canvas, rectOf(x.row, x.col), p, wide: true);
      }
      canvas.restore();
    }
    _platformEdges(canvas, rectOf, p);
    _bufferStops(canvas, rectOf, p);
    _aisles(canvas, rectOf, p, shift);
  }

  /// The squares of each car on this grid, by area.
  late final Map<int, List<Cell>> _byArea = () {
    final out = <int, List<Cell>>{};
    for (final i in carCells) {
      (out[c.cells[i].area] ??= <Cell>[]).add(c.cells[i]);
    }
    return out;
  }();

  /// Whether area [a] is the engine.
  bool _engine(int a) => c.areas[a].name == plan.engine;

  /// A runner down the middle of each car but the engine, between its two
  /// lanes, on its floor (option A of `output/scratch/more48/`, ruled by the
  /// owner on 2026-12-12): a strip of carpet with a pale line along each
  /// edge, from one end of the car's shell to the other.
  void _aisles(
    Canvas canvas,
    Rect Function(int, int) rectOf,
    double p,
    Map<int, Offset> shift,
  ) {
    final paint = Paint()..isAntiAlias = false;
    for (final MapEntry(key: a, value: squares) in _byArea.entries) {
      if (_engine(a)) continue;
      var box = rectOf(squares.first.row, squares.first.col);
      for (final x in squares) {
        box = box.expandToInclude(rectOf(x.row, x.col));
      }
      box = box.shift(shift[a] ?? Offset.zero);
      final end = (shellEnd + 4) * p;
      final strip = down
          ? Rect.fromLTRB(
              box.center.dx - runnerHalf * p,
              box.top + end,
              box.center.dx + runnerHalf * p,
              box.bottom - end,
            )
          : Rect.fromLTRB(
              box.left + end,
              box.center.dy - runnerHalf * p,
              box.right - end,
              box.center.dy + runnerHalf * p,
            );
      canvas.drawRect(strip, paint..color = colours.runner);
      paint.color = colours.runnerEdge;
      if (down) {
        canvas
          ..drawRect(
            Rect.fromLTWH(strip.left + p, strip.top, p, strip.height),
            paint,
          )
          ..drawRect(
            Rect.fromLTWH(strip.right - 2 * p, strip.top, p, strip.height),
            paint,
          );
      } else {
        canvas
          ..drawRect(
            Rect.fromLTWH(strip.left, strip.top + p, strip.width, p),
            paint,
          )
          ..drawRect(
            Rect.fromLTWH(strip.left, strip.bottom - 2 * p, strip.width, p),
            paint,
          );
      }
    }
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
  /// and the couplers between cars: under the objects and the people (owner,
  /// 2026-12-13; over them until then). A car
  /// is moved by [shift] (by area), its bob; a coupler by the mean of the
  /// two cars it joins.
  void paintShells(
    Canvas canvas,
    Rect Function(int, int) rectOf,
    double cell, {
    Map<int, Offset> shift = const <int, Offset>{},
  }) {
    final p = cell / _px;
    final colours = this.colours;
    for (final MapEntry(key: area, value: squares) in _byArea.entries) {
      final by = shift[area] ?? Offset.zero;
      canvas
        ..save()
        ..translate(by.dx, by.dy);
      _shell(canvas, rectOf, p, colours, squares);
      canvas.restore();
    }
    _ends(canvas, rectOf, p, shift);
  }

  /// Where each car window was drawn at the last paint, unmoved by its
  /// car's bob, when set (null: nothing kept): the tests read it against
  /// [windowRect] (APP-UX-082).
  Map<Opening, Rect>? drawnWindows;

  /// Where car window [o] is drawn on its car's rim, unmoved by its bob
  /// (its light: APP-UX-082); null when no car draws it.
  Rect? windowRect(Opening o, Rect Function(int, int) rectOf, double cell) {
    if (o.isDoor || !carCells.contains(o.cell)) return null;
    final squares = _byArea[c.cells[o.cell].area];
    final shape = squares == null
        ? null
        : _shellOf(rectOf, cell / _px, squares);
    if (shape == null) return null;
    final x = c.cells[o.cell];
    if (!shape.body.contains(x)) return null;
    return _paneOf(o, rectOf(x.row, x.col), shape.shell, cell / _px);
  }

  /// The pane of car window [o] on square [rect] of a car of [shell]; null
  /// when it is not on the car's long sides.
  Rect? _paneOf(Opening o, Rect rect, Rect shell, double p) {
    final along = down
        ? (o.side == Side.west || o.side == Side.east)
        : (o.side == Side.north || o.side == Side.south);
    if (!along) return null;
    return switch (o.side) {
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
  }

  /// One car's shell over [squares] (its nose left out of its body), the
  /// box of its body and the side its nose opens on; null without a body.
  ({List<Cell> body, Rect box, Rect shell, Side? open})? _shellOf(
    Rect Function(int, int) rectOf,
    double p,
    List<Cell> squares,
  ) {
    final nose = squares.where(
      (Cell x) => x.kind >= 0 && c.kinds[x.kind].name == trainNoseKind,
    );
    final body = squares.where((Cell x) => !nose.contains(x)).toList();
    if (body.isEmpty) return null;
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
      open = down
          ? (n.row < b.row ? Side.north : Side.south)
          : (n.col < b.col ? Side.west : Side.east);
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
    return (body: body, box: box, shell: shell, open: open);
  }

  /// One car's shell, rim, windows.
  void _shell(
    Canvas canvas,
    Rect Function(int, int) rectOf,
    double p,
    ShellColours colours,
    List<Cell> squares,
  ) {
    final shape = _shellOf(rectOf, p, squares);
    if (shape == null) return;
    final (:body, :box, :shell, :open) = shape;
    final round = Radius.circular(5 * p);
    final rrect = RRect.fromRectAndCorners(
      shell,
      topLeft: open == Side.north || open == Side.west ? Radius.zero : round,
      topRight: open == Side.north || open == Side.east ? Radius.zero : round,
      bottomLeft: open == Side.south || open == Side.west ? Radius.zero : round,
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
        final pane = _paneOf(o, rect, shell, p);
        if (pane == null) continue;
        drawnWindows?[o] = pane;
        canvas.drawRect(pane, Paint()..color = _window);
      }
    }
    canvas.restore();
  }

  /// The buffer stops at the building's end of the train's track, the last
  /// car against them (a terminus; the board review of 2026-12-12), one a
  /// lane; and the couplers between the cars, one bellows across both
  /// lanes where two cars meet, moved by the mean of their bobs.
  void _ends(
    Canvas canvas,
    Rect Function(int, int) rectOf,
    double p,
    Map<int, Offset> shift,
  ) {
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
    // Where two cars meet: the points between them, a lane each.
    final meets = <(int, int), List<Offset>>{};
    for (final i in carCells) {
      final x = c.cells[i];
      final n = c.neighbor(i, down ? Side.south : Side.east);
      if (n < 0 || !carCells.contains(n) || c.cells[n].area == x.area) {
        continue;
      }
      final rect = rectOf(x.row, x.col);
      (meets[(x.area, c.cells[n].area)] ??= <Offset>[]).add(
        down ? rect.bottomCenter : rect.centerRight,
      );
    }
    final fill = Paint()..color = _ink;
    final grey = Paint()..color = const Color(0xFF4A4652);
    final fold = Paint()..color = const Color(0xFF2A2630);
    for (final MapEntry(key: (a, b), value: points) in meets.entries) {
      var centre = Offset.zero;
      for (final o in points) {
        centre += o;
      }
      centre = centre / points.length.toDouble();
      final by = ((shift[a] ?? Offset.zero) + (shift[b] ?? Offset.zero)) / 2;
      // Across both lanes, short of the shells' sides.
      final across = (points.length * _px - 2 * (shellSide + 8)) * p;
      final box = Rect.fromCenter(
        center: centre + by,
        width: down ? across : 5 * p,
        height: down ? 5 * p : across,
      );
      canvas
        ..drawRect(box, fill)
        ..drawRect(box.deflate(p), grey);
      // The bellows' folds.
      for (var f = 4.0; f < across / p - 3; f += 4) {
        canvas.drawRect(
          down
              ? Rect.fromLTWH(
                  box.left + f * p,
                  box.top + p,
                  p,
                  box.height - 2 * p,
                )
              : Rect.fromLTWH(
                  box.left + p,
                  box.top + f * p,
                  box.width - 2 * p,
                  p,
                ),
          fold,
        );
      }
    }
  }
}
