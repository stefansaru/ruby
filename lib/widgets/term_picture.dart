import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../data/cats.dart';
import '../data/christmas.dart';
import '../data/periods.dart';
import '../data/settings.dart';
import '../engine/glossary.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/wording.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../theme/palette.dart';
import '../theme/scale.dart';
import 'anchors.dart';
import 'art.dart';
import 'board_objects.dart' show behindDrop, behindFront, behindLift;
import 'case_grid.dart' show headShare;
import 'clue_text.dart';
import 'facing.dart';
import 'piece.dart' show paintPiece;
import 'side_bar.dart';
import 'ui_art.dart';

/// The colour of a square the statement allows.
const Color termYes = Color(0xFFBFE6DC);
const Color _tick = Color(0xFF1E8C74);
const Color _cross = Color(0xFFC0392B);
const Color _wall = Color(0xDD000000);

/// The small picture of a glossary term: a plain grid with the numbers of
/// its columns and rows round it, thick walls between areas, the objects, the other
/// people as lettered discs, the squares the statement allows tinted and
/// ticked, and the squares a newcomer would wrongly count crossed out.
///
/// The picture is deliberately plainer than the game's grid (white squares,
/// no floors): it is read at the size of a stamp, on a phone and in print.
class TermPictureView extends StatelessWidget {
  const TermPictureView(
    this.picture, {
    this.numbers = true,
    this.mode = Mode.detective,
    super.key,
  });

  final TermPicture picture;

  /// The numbers round the grid, as the game's own grid has them or not.
  final bool numbers;

  /// The story the picture is told in: what is lost is drawn as that
  /// story's find, as the example under the picture names it.
  final Mode mode;

  @override
  Widget build(BuildContext context) => GridPictureView(
    GridPicture(
      c: picture.c,
      placed: picture.placed,
      yes: picture.yes,
      no: picture.no,
      numbers: numbers,
      // The find of the example sentence (`TermPicture.example`): a
      // Christmas example is told with the first lost thing.
      find: mode == Mode.christmas && picture.c.lost == null
          ? lostFind(lostThings.first)
          : findOf(picture.c, mode),
      mode: mode,
    ),
  );
}

/// What a small plain picture of a case shows: the glossary's pictures
/// are drawn from one of these. (Until 2026-12-01 the panels of the hint
/// page were too; a hint is told on the game's own grid now.)
class GridPicture {
  const GridPicture({
    required this.c,
    this.placed = const <int, int>{},
    this.yes = const <int>{},
    this.no = const <int>{},
    this.ticks = true,
    this.numbers = true,
    this.find,
    this.mode = Mode.detective,
  });

  final CaseDef c;

  /// What is lost, drawn on its square in place of a lettered disc when its
  /// drawing is there (2026-12-08, the book review: the "Area" picture
  /// showed a circled V, the letter of the victim of the first drafts).
  final Find? find;
  final Mode mode;

  /// Person index to square: drawn as lettered discs.
  final Map<int, int> placed;

  /// The squares tinted green, with a tick when [ticks].
  final Set<int> yes;
  final bool ticks;

  /// The squares crossed out in red.
  final Set<int> no;

  /// The numbers of the columns and rows, small, on all four sides.
  final bool numbers;
}

/// Draws a [GridPicture] at whatever width it is given.
class GridPictureView extends StatelessWidget {
  const GridPictureView(this.picture, {super.key});

  final GridPicture picture;

  @override
  Widget build(BuildContext context) {
    final c = picture.c;
    final edge = picture.numbers ? _edge : _bare;
    var cols = 0.0;
    var rows = 0.0;
    for (final g in c.grids) {
      cols += g.cols + 2 * edge + (cols > 0 ? _gap : 0);
      if (g.rows + 2 * edge > rows) rows = g.rows + 2 * edge;
    }
    return AspectRatio(
      aspectRatio: cols / rows,
      child: ValueListenableBuilder<Art?>(
        valueListenable: Art.loaded,
        builder: (context, art, _) =>
            CustomPaint(painter: _PicturePainter(picture, art, cols)),
      ),
    );
  }
}

/// Room for the numbers on each side of a grid, in squares; and the room
/// a grid without numbers keeps for its outline.
const double _edge = 0.3;
const double _bare = 0.05;

/// Room between two grids, in squares.
const double _gap = 0.5;

class _PicturePainter extends CustomPainter {
  _PicturePainter(this.picture, this.art, this.cols);

  final GridPicture picture;
  final Art? art;
  final double cols;

  @override
  void paint(Canvas canvas, Size size) {
    final c = picture.c;
    final cell = size.width / cols;
    final edge = picture.numbers ? _edge : _bare;
    var left = 0.0;
    for (var g = 0; g < c.grids.length; g++) {
      final grid = c.grids[g];
      final origin = Offset(left + cell * edge, cell * edge);
      Rect rectOf(int row, int col) => Rect.fromLTWH(
        origin.dx + col * cell,
        origin.dy + row * cell,
        cell,
        cell,
      );
      if (picture.numbers) {
        final m = cell * edge;
        final right = origin.dx + grid.cols * cell;
        final bottom = origin.dy + grid.rows * cell;
        for (var col = 0; col < grid.cols; col++) {
          final x = origin.dx + (col + 0.5) * cell;
          for (final y in <double>[m * 0.46, bottom + m * 0.5]) {
            _label(canvas, '${col + 1}', Offset(x, y), m * 0.8, Colors.black87);
          }
        }
        for (var row = 0; row < grid.rows; row++) {
          final y = origin.dy + (row + 0.5) * cell;
          for (final x in <double>[left + m * 0.46, right + m * 0.54]) {
            _label(canvas, '${row + 1}', Offset(x, y), m * 0.8, Colors.black87);
          }
        }
      }
      final thin = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = cell * 0.02
        ..color = Colors.black26;
      final thick = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.square
        ..strokeWidth = cell * 0.08
        ..color = _wall;
      final drawn = <String>{};
      for (final x in c.cells) {
        if (x.grid != g) continue;
        final r = rectOf(x.row, x.col);
        canvas.drawRect(
          r,
          Paint()
            ..color = picture.yes.contains(x.index) ? termYes : Colors.white,
        );
        canvas.drawRect(r, thin);
      }
      // A long object lying across one row is drawn once over its squares,
      // as the game's grid draws it (owner, 2026-12-12 22:18, of the card
      // "Behind", input/behind_1.png: two labels "checkout counter"
      // overlapping, "the explanation lacks a proper image").
      final long = <String, Rect>{};
      for (final x in c.cells) {
        if (x.grid != g || x.kind < 0) continue;
        final key = '${x.kind}/${x.instance}';
        final r = rectOf(x.row, x.col);
        long[key] = long[key]?.expandToInclude(r) ?? r;
      }
      // The squares a person behind a counter stands on: her head is drawn
      // over the counter's top, its front over her chin, the tick after.
      final behind = <int>{
        for (final at in picture.placed.values)
          if (c.cells[at].grid == g && _behindHead(at) != null) at,
      };
      for (final x in c.cells) {
        if (x.grid != g) continue;
        final r = rectOf(x.row, x.col);
        if (x.kind >= 0) {
          final key = '${x.kind}/${x.instance}';
          final box = long[key]!;
          final across = box.width > cell * 1.5 && box.height < cell * 1.5;
          final wide = across ? _longDrawing(c.kinds[x.kind]) : null;
          if (wide != null) {
            if (drawn.add(key)) {
              _wide(canvas, wide, box, cell, c.kinds[x.kind].behind);
            }
          } else if (drawn.add('$key/${x.index}')) {
            _object(canvas, c.kinds[x.kind], r);
          }
        }
      }
      for (final x in c.cells) {
        if (x.grid != g || behind.contains(x.index)) continue;
        if (picture.ticks && picture.yes.contains(x.index)) {
          _tickAt(canvas, rectOf(x.row, x.col), cell, small: x.kind >= 0);
        }
      }
      // Walls: the outline and the border between two areas.
      for (final x in c.cells) {
        if (x.grid != g) continue;
        final r = rectOf(x.row, x.col);
        for (final side in Side.values) {
          final o = c.neighbor(x.index, side);
          if (o >= 0 && c.cells[o].area == x.area) continue;
          final (Offset a, Offset b) = _sideOf(r, side);
          canvas.drawLine(a, b, thick);
        }
      }
      for (final o in c.openings) {
        final x = c.cells[o.cell];
        if (x.grid != g) continue;
        final (Offset a, Offset b) = _sideOf(rectOf(x.row, x.col), o.side);
        final mid = Offset.lerp(a, b, 0.5)!;
        final p = Offset.lerp(a, mid, 0.45)!;
        final q = Offset.lerp(b, mid, 0.45)!;
        canvas
          ..drawLine(
            p,
            q,
            Paint()
              ..strokeWidth = cell * 0.2
              ..color = Colors.white,
          )
          ..drawLine(
            p,
            q,
            Paint()
              ..strokeWidth = cell * (o.isDoor ? 0.16 : 0.1)
              ..strokeCap = StrokeCap.round
              ..color = o.isDoor
                  ? const Color(0xFF9C5A1C)
                  : const Color(0xFF3F8FD2),
          );
      }
      picture.placed.forEach((int p, int at) {
        final x = c.cells[at];
        if (x.grid != g) return;
        final r = rectOf(x.row, x.col);
        final person = c.people[p];
        final head = behind.contains(at) ? _behindHead(at) : null;
        if (head != null) {
          // As on the game's grid (GEN-099): the head lifted over the
          // counter's top, the counter's front drawn again over its chin.
          paintPiece(
            canvas,
            r.center.translate(0, -cell * behindLift),
            cell * headShare / 2,
            head,
            personColor(p),
            person.id,
          );
          final key = '${x.kind}/${x.instance}';
          final wide = _longDrawing(c.kinds[x.kind]);
          if (wide != null) {
            canvas
              ..save()
              ..clipRect(
                Rect.fromLTRB(
                  r.left,
                  r.top + cell * behindFront,
                  r.right,
                  r.bottom,
                ),
              );
            _wide(canvas, wide, long[key]!, cell, true);
            canvas.restore();
          }
          if (picture.ticks && picture.yes.contains(at)) {
            _tickAt(canvas, r, cell, small: true);
          }
          return;
        }
        final drawing = person.isSilent && picture.find != null
            ? art?.drawing(findDrawing(picture.find!, picture.mode))
            : null;
        if (drawing != null) {
          canvas.drawImageRect(
            drawing,
            Rect.fromLTWH(
              0,
              0,
              drawing.width.toDouble(),
              drawing.height.toDouble(),
            ),
            r.deflate(cell * 0.06),
            Paint()..filterQuality = FilterQuality.medium,
          );
          return;
        }
        canvas.drawCircle(
          r.center,
          cell * 0.32,
          Paint()..color = person.isSilent ? Colors.black87 : personColor(p),
        );
        _label(
          canvas,
          person.id,
          r.center,
          cell * 0.4,
          Colors.white,
          face: gridFace,
        );
      });
      // Crosses over everything but the arrows: a ruled-out square may be
      // one where somebody else can still be.
      for (final x in c.cells) {
        if (x.grid == g &&
            picture.no.contains(x.index) &&
            !picture.placed.containsValue(x.index)) {
          _crossAt(canvas, rectOf(x.row, x.col), cell);
        }
      }
      left += (grid.cols + 2 * edge + _gap) * cell;
    }
  }

  (Offset, Offset) _sideOf(Rect r, Side side) => switch (side) {
    Side.north => (r.topLeft, r.topRight),
    Side.east => (r.topRight, r.bottomRight),
    Side.south => (r.bottomLeft, r.bottomRight),
    Side.west => (r.topLeft, r.bottomLeft),
  };

  /// The first drawing of a long object lying across, as the game's grid
  /// lays it (the period's own where it has one); null without the art.
  ui.Image? _longDrawing(ObjectKind kind) => art
      ?.long(kind.name, Lie.h, 0, period: periodOf(picture.c.setting))
      ?.image;

  /// [image] laid over [box] (the object's squares lying across): as wide
  /// as its squares, standing on their bottom; a counter where staff stand
  /// a little lower, as on the game's grid ([behindDrop], GEN-099).
  void _wide(Canvas canvas, ui.Image image, Rect box, double cell, bool low) {
    final w = box.width;
    final h = w * image.height / image.width;
    final bottom = box.bottom + (low ? cell * behindDrop : 0);
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Rect.fromLTWH(box.left, bottom - h, w, h),
      Paint()..filterQuality = artFilter,
    );
  }

  /// The head of the person placed on square [at] when that square is a
  /// counter where staff stand lying across one row and her head is drawn;
  /// else null (she is drawn as a lettered disc, as everywhere else).
  Piece? _behindHead(int at) {
    final c = picture.c;
    final x = c.cells[at];
    if (x.kind < 0 || !c.kinds[x.kind].behind) return null;
    final inRow = c.cells.every(
      (Cell y) =>
          y.grid != x.grid ||
          y.kind != x.kind ||
          y.instance != x.instance ||
          y.row == x.row,
    );
    if (!inRow || _longDrawing(c.kinds[x.kind]) == null) return null;
    for (final MapEntry(key: p, value: square) in picture.placed.entries) {
      if (square != at || c.people[p].isSilent) continue;
      return art?.head(c.people[p], picture.mode);
    }
    return null;
  }

  void _object(Canvas canvas, ObjectKind kind, Rect r) {
    final image = art?.object(kind.name, 0, periodOf(picture.c.setting));
    final box = r.deflate(r.width * 0.1);
    if (image != null) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        box,
        Paint()..filterQuality = artFilter,
      );
      return;
    }
    // No drawing: a labelled tile, darker when it blocks the square.
    canvas.drawRRect(
      RRect.fromRectAndRadius(box, Radius.circular(r.width * 0.12)),
      Paint()
        ..color = kind.canOccupy
            ? const Color(0xFFE9D9B5)
            : const Color(0xFFB9B2A6),
    );
    _label(
      canvas,
      words.name(NameKind.object, kind.name),
      box.center,
      r.width * 0.22,
      Colors.black87,
    );
  }

  void _tickAt(Canvas canvas, Rect r, double cell, {required bool small}) {
    final s = cell * (small ? 0.14 : 0.2);
    final at = small
        ? r.bottomRight - Offset(cell * 0.2, cell * 0.2)
        : r.center;
    final path = Path()
      ..moveTo(at.dx - s, at.dy)
      ..lineTo(at.dx - s * 0.3, at.dy + s * 0.7)
      ..lineTo(at.dx + s, at.dy - s * 0.7);
    if (small) {
      canvas.drawCircle(at, s * 1.5, Paint()..color = Colors.white);
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = cell * 0.07
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = _tick,
    );
  }

  void _crossAt(Canvas canvas, Rect r, double cell) {
    final s = cell * 0.2;
    final paint = Paint()
      ..strokeWidth = cell * 0.07
      ..strokeCap = StrokeCap.round
      ..color = _cross;
    final at = r.center;
    canvas
      ..drawLine(at - Offset(s, s), at + Offset(s, s), paint)
      ..drawLine(at - Offset(s, -s), at + Offset(s, -s), paint);
  }

  void _label(
    Canvas canvas,
    String text,
    Offset center,
    double size,
    Color color, {
    String face = tinyFace,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: face,
          fontSize: size,
          height: 1,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(_PicturePainter old) =>
      old.picture != picture || old.art != art;
}

/// One term: its word, its picture with the statement it is of, and the
/// explanation.
class TermCard extends StatelessWidget {
  const TermCard(
    this.term, {
    this.mode = Mode.detective,
    this.numbers = true,
    super.key,
  });

  final Term term;
  final Mode mode;

  /// Whether the picture has the numbers round its grid, as the player
  /// chose for the game's own grid. The picture of "Row and column"
  /// always has them: it is the one that explains them (APP-UX-010).
  final bool numbers;

  @override
  Widget build(BuildContext context) {
    final picture = TermPicture.of(term);
    final theme = Theme.of(context);
    return Column(
      key: ValueKey<String>('term-${term.id}'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(term.title, style: theme.textTheme.titleMedium),
        const SizedBox(height: 6),
        if (picture != null) ...<Widget>[
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth:
                    (picture.c.grids.length > 1 ? 300 : 200) *
                    typeScaleOf(context),
              ),
              child: TermPictureView(
                picture,
                numbers: numbers || term.id == 'rowcol',
                mode: mode,
              ),
            ),
          ),
          if (picture.whole)
            const SizedBox(height: 6)
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Center(
                // Not slanted: the pixel face has no italic, and a slant
                // laid on it by the engine is hard to read.
                child: ClueText(picture.example(mode)),
              ),
            ),
        ],
        ClueText(termText(term, mode)),
      ],
    );
  }
}

/// The card of one area of case [c], opened by a tap on its name in a rule
/// line (owner, 2026-12-07, problem 111: "Objects and areas"): "Area:
/// House", the area's name as the grid's tab says it (since 2026-12-08,
/// input/6; the bare name until then), over the glossary's explanation of
/// an area (no words of its own); the grid lights the area's squares while
/// it is up (`CaseScreen`).
class AreaCard extends StatelessWidget {
  const AreaCard({
    required this.c,
    required this.area,
    this.mode = Mode.detective,
    super.key,
  });

  final CaseDef c;
  final int area;
  final Mode mode;

  @override
  Widget build(BuildContext context) => Column(
    key: ValueKey<String>('area-card-$area'),
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      // "Area: House" (owner, 2026-12-08, input/6; the bare name until
      // then).
      Text(
        words.areaCardTitle(
          words.name(NameKind.area, c.areas[area].name, place: c.setting),
        ),
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 6),
      ClueText(termText(termOf('area'), mode)),
    ],
  );
}

/// One drawing of an object as a grid shows it: the image, the quarter
/// turns that lay it the way it lies, and its mirrors (as [LongArt]).
class ShownDrawing {
  const ShownDrawing(
    this.image, {
    this.turns = 0,
    this.flipX = false,
    this.flipY = false,
  });

  final ui.Image image;
  final int turns;
  final bool flipX;
  final bool flipY;

  /// Width over height once turned.
  double get aspect =>
      turns.isOdd ? image.height / image.width : image.width / image.height;

  @override
  bool operator ==(Object other) =>
      other is ShownDrawing &&
      identical(other.image, image) &&
      other.turns == turns &&
      other.flipX == flipX &&
      other.flipY == flipY;

  @override
  int get hashCode => Object.hash(identityHashCode(image), turns, flipX, flipY);
}

/// Every drawing of the object [name] that the grid of case [c] shows,
/// each once, in reading order: two pigs drawn differently are two
/// drawings, a mirrored one is a drawing of its own (owner, 2026-12-02,
/// problem34: "when pressing over the name of an object, e.g. pig and
/// there are two kinds of pigs depicted on the grid, both pig images
/// should appear"; APP-UX-004). Without a case, or for an object the case
/// does not draw: the object's first drawing and its second, where it has
/// one. Empty without the art.
///
/// The choice is the grid's own ([variantsOf], [Art.long], [mirrorAlong],
/// [mirrorBack]),
/// as `CaseGrid` makes it: a rule that turns or mirrors a drawing on the
/// grid belongs here too.
List<ShownDrawing> drawingsOfObject(Art? art, String name, [CaseDef? c]) {
  final out = <ShownDrawing>[];
  if (art == null) return out;
  void add(ShownDrawing? d) {
    if (d != null && !out.contains(d)) out.add(d);
  }

  ShownDrawing? fromLong(LongArt? long) => long == null
      ? null
      : ShownDrawing(
          long.image,
          turns: long.turns,
          flipX: long.flipX,
          flipY: long.flipY,
        );

  ShownDrawing? plain(ui.Image? image) =>
      image == null ? null : ShownDrawing(image);

  if (c != null) {
    // The drawings of the case's period, as its grid shows them.
    final period = periodOf(c.setting);
    final variants = variantsOf(c);
    for (final group in objectsOf(c)) {
      final first = c.cells[group.first];
      if (c.kinds[first.kind].name != name) continue;
      final variant = variants[group.first] ?? 0;
      if (group.length > 1) {
        final way = lieOf(<(int, int)>[
          for (final x in group) (c.cells[x].row, c.cells[x].col),
        ]);
        add(
          fromLong(
            art.long(
              name,
              way,
              variant,
              mirror: mirrorAlong(c, group),
              back: (String d) => mirrorBack(c, group, d),
              period: period,
            ),
          ),
        );
      } else {
        final image = art.object(name, variant, period);
        add(
          image == null
              ? plain(art.wide(name, period))
              : ShownDrawing(
                  image,
                  // Its back to the nearer wall (APP-UX-016).
                  flipX: mirrorBack(
                    c,
                    group,
                    art.objectName(name, variant, period),
                  ),
                ),
        );
      }
    }
    if (out.isNotEmpty) return out;
  }
  if (art.wide(name) != null) {
    // A long object: its drawings lying across, else its first one.
    add(fromLong(art.long(name, Lie.h, 0)));
    add(fromLong(art.long(name, Lie.h, 1)));
    if (out.isEmpty) add(plain(art.wide(name)));
    return out;
  }
  add(plain(art.object(name)));
  add(plain(art.object(name, 1)));
  // The third drawing of a kind drawn three times (TODO 228).
  for (var v = 2; v < drawingsOfOne(name); v++) {
    add(plain(art.object(name, v)));
  }
  return out;
}

/// The size of the box a one-square drawing of an object card is drawn
/// in, on a phone; a tablet's is larger by its type scale (R04 b).
const double objectDrawingWidth = 72;
const double objectDrawingHeight = 56;

/// The widest a long object's drawing is drawn on its card, on a phone:
/// a washing line of four squares at the height of the others (R49).
/// Narrower than a 360-wide phone's card.
const double objectDrawingMostWidth = 260;

/// The name of object [name] as its card heads it, in the language in
/// use, with a capital.
String objectTitle(String name) {
  final shown = words.name(NameKind.object, name);
  return shown.isEmpty ? shown : shown[0].toUpperCase() + shown.substring(1);
}

/// The lines of the card of object [name] opened with no case (the
/// glossary's list): whether someone can be on it, and its size. An object
/// that blocks says its size in its one sentence (owner, 2026-12-04,
/// problem 76: "no need to write twice"). What the glossary's search reads
/// besides the [objectTitle] (N4).
List<String> objectLines(
  String name, {
  required bool sit,
  Mode mode = Mode.detective,
}) {
  // An object may come in two sizes: a hedge of two squares or three.
  final sizes = objectSquareCounts(name);
  final squares = sizes.last;
  return <String>[
    if (sit)
      objectSits(name, mode: mode)
    else
      objectBlocks(name, squares: sizes.first, most: squares, mode: mode),
    if (squares > 1 && sit)
      objectCovers(name, sizes.first, most: squares, mode: mode),
  ];
}

/// One object: its drawings, its name, and whether someone can be on it.
class ObjectCard extends StatelessWidget {
  const ObjectCard({
    required this.name,
    required this.sit,
    this.c,
    this.mode = Mode.detective,
    super.key,
  });

  /// The English name of the object: its key, and the name of its
  /// drawing. The card shows the name in the language in use.
  final String name;
  final bool sit;

  /// The case whose grid the card is opened from: the card shows every
  /// drawing of the object that grid shows ([drawingsOfObject]).
  final CaseDef? c;

  /// The story the card is told in: a Cats card speaks of a cat (owner,
  /// 2026-12-04, "Approve all").
  final Mode mode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shown = objectTitle(name);
    // Opened from a case: who can be on it in the mode being played, and
    // only that mode (owner, 2026-12-05, V4, "This mode only"; APP-UX-028):
    // "People can be inside it, in the front or the back.", "Cats can sit
    // on top of it.". They take the place of the one sentence of before,
    // which could not say a cat's furniture top or a vehicle's seats.
    final kind = c?.kinds.indexWhere((ObjectKind k) => k.name == name) ?? -1;
    final uses = kind < 0
        ? const <String>[]
        : words.objectUseLines(c!, kind, mode);
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(shown, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        if (uses.isNotEmpty)
          for (var i = 0; i < uses.length; i++)
            Text(uses[i], key: ValueKey<String>('object-$name-use-$i'))
        else
          for (final line in objectLines(name, sit: sit, mode: mode))
            Text(line),
      ],
    );
    final scale = typeScaleOf(context);
    return ValueListenableBuilder<Art?>(
      key: ValueKey<String>('object-$name'),
      valueListenable: Art.loaded,
      builder: (context, art, _) {
        final drawings = drawingsOfObject(art, name, c);
        // Every drawing as tall as the others, a long one wider (owner,
        // 2026-12-09, R49: "long glossary objects at the same height"):
        // fitted into the 72 by 56 of a one-square drawing, a washing line
        // of four squares was drawn 75 by 20, a third of the height of the
        // rest. Never wider than the card.
        final tall = objectDrawingHeight * scale;
        double wide(ShownDrawing d) => math.max(
          objectDrawingWidth * scale,
          math.min(tall * d.aspect, objectDrawingMostWidth * scale),
        );
        final boxes = <Widget>[
          if (drawings.isEmpty)
            SizedBox(
              width: objectDrawingWidth * scale,
              height: tall,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: sit ? Colors.white70 : const Color(0xFF5D5348),
                  border: Border.all(color: Colors.black54),
                  borderRadius: BorderRadius.circular(sit ? 12 : 3),
                ),
              ),
            ),
          for (var i = 0; i < drawings.length; i++)
            SizedBox(
              key: ValueKey<String>('object-$name-drawing-$i'),
              width: wide(drawings[i]),
              height: tall,
              child: CustomPaint(painter: _DrawingPainter(drawings[i])),
            ),
        ];
        // One drawing of one square beside the words, as before; a long
        // one, or two or more side by side, over them.
        final long =
            drawings.length == 1 &&
            wide(drawings.single) > objectDrawingWidth * scale * 1.5;
        if (boxes.length == 1 && !long) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              boxes.single,
              const SizedBox(width: 14),
              Expanded(child: text),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Wrap(spacing: 12, runSpacing: 8, children: boxes),
            const SizedBox(height: 8),
            text,
          ],
        );
      },
    );
  }
}

/// Paints one [ShownDrawing] as large as fits, centred.
class _DrawingPainter extends CustomPainter {
  _DrawingPainter(this.drawing);

  final ShownDrawing drawing;

  @override
  void paint(Canvas canvas, Size size) {
    final image = drawing.image;
    // The box the drawing takes once turned, fitted into [size].
    var w = size.width;
    var h = w / drawing.aspect;
    if (h > size.height) {
      h = size.height;
      w = h * drawing.aspect;
    }
    // In the drawing's own frame, before the turns.
    final across = drawing.turns.isOdd ? h : w;
    final down = drawing.turns.isOdd ? w : h;
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..rotate(drawing.turns * 1.5707963267948966)
      ..scale(drawing.flipX ? -1 : 1, drawing.flipY ? -1 : 1)
      ..drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        Rect.fromCenter(center: Offset.zero, width: across, height: down),
        Paint()..filterQuality = artFilter,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_DrawingPainter old) => old.drawing != drawing;
}

/// Shows one term, or one object, over the game, as a sheet from the
/// bottom. [c] is the case it is opened from: an object's card then shows
/// the drawings its grid shows.
///
/// [spotlight]: the sheet's own clock, given by a screen that draws the
/// grey behind the card itself, with holes (`ObjectSpotlight`, APP-UX-004):
/// the sheet's barrier is then clear. Null: the usual grey barrier.
Future<void> showTerm(
  BuildContext context,
  String id,
  Mode mode, {
  bool numbers = true,
  CaseDef? c,
  AnimationController? spotlight,
}) {
  // A water link with no water area opens its water object's card
  // (GEN-101): the engine says which.
  final card = c == null ? id : cardOfLink(c, id);
  final object = objectOfLink(card);
  final area = areaOfLink(card);
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    transitionAnimationController: spotlight,
    barrierColor: spotlight == null ? null : Colors.transparent,
    // The pale of the cards when the art is there (APP-UX-012).
    backgroundColor: hasPanel(UiArt.panelCard) ? UiArt.card : null,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: area != null && c != null
            ? AreaCard(c: c, area: area, mode: mode)
            // An area's name with no case to light it in: the card of the
            // word "area" (problem 111).
            : area != null
            ? TermCard(termOf('area'), mode: mode, numbers: numbers)
            : object == null
            ? TermCard(termOf(id), mode: mode, numbers: numbers)
            : ObjectCard(name: object.name, sit: object.sit, c: c, mode: mode),
      ),
    ),
  );
}

/// The places a story of [mode] is told in, whose objects the glossary
/// lists (APP-UX-004): the everyday places for Detective, the cats' twelve
/// for Cats, the Christmas twelve for Christmas (GEN-061).
List<SettingDef> placesOfMode(Mode mode) => switch (mode) {
  Mode.detective => settings,
  Mode.cat => catSettings,
  Mode.christmas => christmasSettings,
};

/// One card of the glossary's list: a term, the heading of the objects,
/// an area found by the search, or an object.
sealed class _Entry {
  const _Entry();

  /// What the search remembers the card's words under.
  String get id;
}

class _TermEntry extends _Entry {
  const _TermEntry(this.term);
  final Term term;

  @override
  String get id => 'term:${term.id}';
}

class _ObjectsHeading extends _Entry {
  const _ObjectsHeading();

  @override
  String get id => 'objects';
}

class _AreaEntry extends _Entry {
  const _AreaEntry(this.name);

  /// The area's name in the language in use.
  final String name;

  @override
  String get id => 'area:$name';
}

class _ObjectEntry extends _Entry {
  const _ObjectEntry(this.name, {required this.sit});
  final String name;
  final bool sit;

  @override
  String get id => 'object:$name';
}

/// Every term, one under the other, then the objects of the mode's places,
/// under a search box (owner, 2026-12-09, N4: "Glossary should have search
/// function"; APP-UX-004).
///
/// The box filters the list as the player types ([searchMatches]): a card
/// stays when every word typed is found in its title or its text, as the
/// card shows them in the language in use, capitals and accents never
/// counted. Terms and objects are searched, and the areas of the mode's
/// places too: an area whose name holds what was typed shows its card
/// ("Area: Kitchen" over what an area is), as a tap on its name in a case
/// does; while the box is empty the list is as before, with no areas.
/// "Nothing found." when nothing matches.
class GlossaryScreen extends StatefulWidget {
  const GlossaryScreen({
    this.mode = Mode.detective,
    this.numbers = true,
    super.key,
  });

  final Mode mode;

  /// Whether the pictures have the numbers round their grids.
  final bool numbers;

  @override
  State<GlossaryScreen> createState() => GlossaryScreenState();
}

class GlossaryScreenState extends State<GlossaryScreen> {
  final TextEditingController search = TextEditingController();

  /// The words of every card, as the search reads them, by the card's id,
  /// for the language and the mode they were read in.
  (Language, Mode)? _readIn;
  final Map<String, List<String>> _texts = <String, List<String>>{};

  @override
  void initState() {
    super.initState();
    search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  Mode get mode => widget.mode;

  /// Every card of the list, in order, and every area of the mode's
  /// places, each once by its name in the language in use.
  (List<_Entry>, List<_AreaEntry>) _all() {
    // The objects of the places this story is told in, each once: the
    // cats' twelve places in Cats (docs audit 2026-12-03, item 8; until
    // then Cats listed the everyday places' objects; APP-UX-004).
    final objects = <String, bool>{
      for (final setting in placesOfMode(mode))
        // Cats read the cat table (GEN-070): a cat can be in a tree.
        for (final kind in setting.kinds)
          kind.name: mode == Mode.cat ? catSits(kind) : kind.sit,
    };
    // In the order of the names as this language says them, by its own
    // alphabet: "Árbol" among the As, not after "Vitrina" (2026-12-01).
    int byName(String a, String b) =>
        words.sortKey(a).compareTo(words.sortKey(b));
    final names = objects.keys.toList()
      ..sort(
        (String a, String b) => byName(
          words.name(NameKind.object, a),
          words.name(NameKind.object, b),
        ),
      );
    final areas = <String>{
      for (final setting in placesOfMode(mode))
        for (final area in setting.areas)
          words.name(NameKind.area, area.name, place: setting.id),
    }.toList()..sort(byName);
    return (
      <_Entry>[
        for (final term in glossary) _TermEntry(term),
        const _ObjectsHeading(),
        for (final name in names) _ObjectEntry(name, sit: objects[name]!),
      ],
      <_AreaEntry>[for (final a in areas) _AreaEntry(a)],
    );
  }

  /// What the search reads of [entry]: its title and its lines.
  List<String> _textOf(_Entry entry) => switch (entry) {
    _TermEntry(:final term) => <String>[
      term.title,
      termText(term, mode),
      if (TermPicture.of(term) case final TermPicture p when !p.whole)
        p.example(mode),
    ],
    _ObjectsHeading() => const <String>[],
    // An area is found by its name only: every area's card says what an
    // area is, and "area" would find them all.
    _AreaEntry(:final name) => <String>[name],
    _ObjectEntry(:final name, :final sit) => <String>[
      objectTitle(name),
      ...objectLines(name, sit: sit, mode: mode),
    ],
  };

  bool _shown(_Entry entry) {
    final now = (words.language, mode);
    if (_readIn != now) {
      _texts.clear();
      _readIn = now;
    }
    return searchMatches(search.text, _texts[entry.id] ??= _textOf(entry));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = ModeLook.of(context);
    final (all, areas) = _all();
    final searching = searchKey(search.text).isNotEmpty;
    final objects = <_Entry>[
      for (final e in all)
        if (e is _ObjectEntry && _shown(e)) e,
    ];
    final shown = !searching
        ? all
        : <_Entry>[
            for (final e in all)
              if (e is _TermEntry && _shown(e)) e,
            for (final a in areas)
              if (_shown(a)) a,
            if (objects.isNotEmpty) const _ObjectsHeading(),
            ...objects,
          ];
    // On a tablet the cards no wider than a reader's line, in the middle
    // (R04 b).
    final width = 720 * typeScaleOf(context);
    Widget column(Widget child) => Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width),
        // As wide as the column, its words from its left edge.
        child: SizedBox(width: double.infinity, child: child),
      ),
    );
    final edge = BorderSide(color: look.ink, width: 2);
    OutlineInputBorder frame(BorderSide side) => OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(3)),
      borderSide: side,
    );
    return PaperBackground(
      child: BarScaffold(
        bar: PixelAppBar(look: look, title: Text(glossaryLabel)),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            column(
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  key: const ValueKey<String>('glossary-search'),
                  controller: search,
                  style: theme.textTheme.bodyLarge?.copyWith(color: look.ink),
                  decoration: InputDecoration(
                    hintText: words.glossarySearchHint,
                    prefixIcon: Icon(Icons.search, color: look.ink),
                    suffixIcon: search.text.isEmpty
                        ? null
                        : IconButton(
                            key: const ValueKey<String>('glossary-clear'),
                            tooltip: words.closeButton,
                            icon: Icon(Icons.close, color: look.ink),
                            onPressed: search.clear,
                          ),
                    filled: true,
                    fillColor: UiArt.card,
                    isDense: true,
                    border: frame(edge),
                    enabledBorder: frame(edge),
                    focusedBorder: frame(edge.copyWith(width: 3)),
                  ),
                ),
              ),
            ),
            Expanded(
              child: shown.isEmpty
                  ? column(
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          words.licencesNothing,
                          key: const ValueKey<String>('glossary-nothing'),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: look.ink,
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      key: const ValueKey<String>('glossary-list'),
                      padding: const EdgeInsets.all(16),
                      itemCount: shown.length,
                      separatorBuilder: (_, _) =>
                          column(const Divider(height: 28)),
                      itemBuilder: (context, i) =>
                          column(_card(context, shown[i])),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(BuildContext context, _Entry entry) => switch (entry) {
    _TermEntry(:final term) => TermCard(
      term,
      mode: mode,
      numbers: widget.numbers,
    ),
    _ObjectsHeading() => Text(
      objectsHeading,
      key: const ValueKey<String>('objects-heading'),
      style: Theme.of(context).textTheme.titleLarge,
    ),
    // "Area: Kitchen" over what an area is, as the card of an area opened
    // in a case says it ([AreaCard]), with no case to light it in.
    _AreaEntry(:final name) => Column(
      key: ValueKey<String>('glossary-area-$name'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          words.areaCardTitle(name),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 6),
        ClueText(termText(termOf('area'), mode)),
      ],
    ),
    _ObjectEntry(:final name, :final sit) => ObjectCard(
      name: name,
      sit: sit,
      mode: mode,
    ),
  };
}
