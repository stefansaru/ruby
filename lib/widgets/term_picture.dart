import 'package:flutter/material.dart';

import '../data/christmas.dart';
import '../data/settings.dart';
import '../engine/glossary.dart';
import '../engine/model.dart';
import '../engine/wording.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../theme/palette.dart';
import 'art.dart';
import 'clue_text.dart';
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
  const TermPictureView(this.picture, {this.numbers = true, super.key});

  final TermPicture picture;

  /// The numbers round the grid, as the game's own grid has them or not.
  final bool numbers;

  @override
  Widget build(BuildContext context) => GridPictureView(
    GridPicture(
      c: picture.c,
      placed: picture.placed,
      yes: picture.yes,
      no: picture.no,
      numbers: numbers,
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
  });

  final CaseDef c;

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
      for (final x in c.cells) {
        if (x.grid != g) continue;
        final r = rectOf(x.row, x.col);
        if (x.kind >= 0 && drawn.add('${x.kind}/${x.instance}/${x.index}')) {
          _object(canvas, c.kinds[x.kind], r);
        }
        if (picture.ticks && picture.yes.contains(x.index)) {
          _tickAt(canvas, r, cell, small: x.kind >= 0);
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
        canvas.drawCircle(
          r.center,
          cell * 0.32,
          Paint()..color = person.isVictim ? Colors.black87 : personColor(p),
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

  void _object(Canvas canvas, ObjectKind kind, Rect r) {
    final image = art?.object(kind.name);
    final box = r.deflate(r.width * 0.1);
    if (image != null) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        box,
        Paint()..filterQuality = FilterQuality.medium,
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
                maxWidth: picture.c.grids.length > 1 ? 300 : 200,
              ),
              child: TermPictureView(
                picture,
                numbers: numbers || term.id == 'rowcol',
              ),
            ),
          ),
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

/// One object: its drawing, its name, and whether someone can be on it.
class ObjectCard extends StatelessWidget {
  const ObjectCard({required this.name, required this.sit, super.key});

  /// The English name of the object: its key, and the name of its
  /// drawing. The card shows the name in the language in use.
  final String name;
  final bool sit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // An object may come in two sizes: a hedge of two squares or three.
    final sizes = objectSquareCounts(name);
    final squares = sizes.last;
    final shown = words.name(NameKind.object, name);
    return Row(
      key: ValueKey<String>('object-$name'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ValueListenableBuilder<Art?>(
          valueListenable: Art.loaded,
          builder: (context, art, _) {
            final image = art?.wide(name) ?? art?.object(name);
            return SizedBox(
              width: 72,
              height: 56,
              child: image == null
                  ? DecoratedBox(
                      decoration: BoxDecoration(
                        color: sit ? Colors.white70 : const Color(0xFF5D5348),
                        border: Border.all(color: Colors.black54),
                        borderRadius: BorderRadius.circular(sit ? 12 : 3),
                      ),
                    )
                  : RawImage(image: image, fit: BoxFit.contain),
            );
          },
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                shown.isEmpty
                    ? shown
                    : shown[0].toUpperCase() + shown.substring(1),
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(sit ? objectSits(name) : objectBlocks(name)),
              if (squares > 1)
                Text(objectCovers(name, sizes.first, most: squares, sit: sit)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Shows one term, or one object, over the game, as a sheet from the
/// bottom.
Future<void> showTerm(
  BuildContext context,
  String id,
  Mode mode, {
  bool numbers = true,
}) {
  final object = objectOfLink(id);
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    // The pale of the cards when the art is there (APP-UX-012).
    backgroundColor: hasPanel(UiArt.panelCard) ? UiArt.card : null,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: object == null
            ? TermCard(termOf(id), mode: mode, numbers: numbers)
            : ObjectCard(name: object.name, sit: object.sit),
      ),
    ),
  );
}

/// Every term, one under the other.
class GlossaryScreen extends StatelessWidget {
  const GlossaryScreen({
    this.mode = Mode.detective,
    this.numbers = true,
    super.key,
  });

  final Mode mode;

  /// Whether the pictures have the numbers round their grids.
  final bool numbers;

  @override
  Widget build(BuildContext context) {
    // The objects of the places this story is told in, each once.
    final objects = <String, bool>{
      for (final setting
          in mode == Mode.christmas ? christmasSettings : settings)
        for (final kind in setting.kinds) kind.name: kind.sit,
    };
    // In the order of the names as this language says them, by its own
    // alphabet: "Árbol" among the As, not after "Vitrina" (2026-12-01).
    final sortKeys = <String, String>{
      for (final key in objects.keys)
        key: words.sortKey(words.name(NameKind.object, key)),
    };
    final names = objects.keys.toList()
      ..sort((String a, String b) => sortKeys[a]!.compareTo(sortKeys[b]!));
    return PaperBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PixelAppBar(
          look: ModeLook.of(context),
          title: Text(glossaryLabel),
        ),
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: glossary.length + 1 + names.length,
          separatorBuilder: (_, _) => const Divider(height: 28),
          itemBuilder: (context, i) {
            if (i < glossary.length) {
              return TermCard(glossary[i], mode: mode, numbers: numbers);
            }
            if (i == glossary.length) {
              return Text(
                objectsHeading,
                key: const ValueKey<String>('objects-heading'),
                style: Theme.of(context).textTheme.titleLarge,
              );
            }
            final name = names[i - glossary.length - 1];
            return ObjectCard(name: name, sit: objects[name]!);
          },
        ),
      ),
    );
  }
}
