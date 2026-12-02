import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/faces.dart';
import 'art.dart';
import 'ink.dart';

/// How a piece stands: not placed yet, or placed on its own square, or
/// placed on a wrong one. The session decides (`CaseSession.misplaced`);
/// this is only what the painter is told (APP-GAM-015).
enum Standing { waiting, right, wrong }

/// The green of a piece on its own square and the red of one on a wrong
/// square: dark enough to carry a white letter and a white badge, and
/// with the white outline they stand off a lawn and off a red carpet
/// (looked at on grass, water, wood and carpet, 2026-12-01).
const Color standingGreen = Color(0xFF137333);
const Color standingRed = Color(0xFFC5221F);

/// The disc of a letter not placed yet, on a card: black, like the ink of
/// the board (owner, 2026-12-01: "the letters on the cards in the panels
/// below the grid are black", no person colour).
const Color letterBlack = Color(0xFF1A1A1A);

/// Draws what stands for a person inside the circle at [centre]:
///
/// - a head, whole, with no disc and no ring: the drawing's own shape
///   (owner, 2026-12-01, problem 31; APP-UX-014);
/// - a thing to find, its own drawing, the same way;
/// - else a disc with the [letter] on it, in the face [face], its ink
///   centred in the disc ([paintInkCentred]; owner, problem 30).
///
/// While the piece is [Standing.waiting] (a card of somebody not placed,
/// a picture in a book) a disc is of [colour] and a drawing has no
/// outline, but for two: the silent piece of the case has a gold edge
/// that hugs its shape (a gold ring on a disc), and a head several people
/// share an edge of [colour] ([Piece.distinct]). Once placed, a disc is
/// green or red inside a thin white outline, and a drawing has an
/// outline of green or red hugging its shape, white outside that so that
/// it shows on a lawn ("Outline hugging the face", the owner's choice of
/// 2026-12-01); the silent piece keeps its gold inside the green or red.
/// A thing to find is the exception (owner, 2026-12-02): no white and no
/// gold round it, nothing while it waits and only the thin green or red
/// once placed.
///
/// A piece on a wrong square has a badge at its lower right, a cross, so
/// that "wrong" is said by a shape as well as by red (APP-ACC-001). A
/// piece on its own square has none: the owner dropped the green ticks
/// (2026-12-01: "We should not show the green ticks on the characters
/// placed"); green alone says "right", and a piece without a cross is not
/// wrong.
///
/// The looks a statement can count are shown in both: laid over a bare
/// head ([paintLooks]), and as small white marks on a lettered disc.
///
/// One function for the grid and for the cards, so a person looks the
/// same in both places (owner, 2026-12-01: heads or letters, never both).
void paintPiece(
  Canvas canvas,
  Offset centre,
  double radius,
  Piece piece,
  Color colour,
  String letter, {
  Standing standing = Standing.waiting,
  String face = gridFace,
  ui.Image? badge,
}) {
  final placed = standing != Standing.waiting;
  final told = standing == Standing.right ? standingGreen : standingRed;
  if (placed && piece.image == null) {
    // The outline of a disc: a little wider than the piece, under it.
    canvas.drawCircle(
      centre,
      radius * 1.09,
      Paint()..color = const Color(0xF2FFFFFF),
    );
  }
  _paintBody(
    canvas,
    centre,
    radius,
    piece,
    colour,
    letter,
    face,
    placed ? told : null,
  );
  if (standing != Standing.wrong) return;
  // The cross as a drawing when the art has one (`UiArt.badgeWrong`),
  // else drawn here.
  if (badge == null) {
    _paintBadge(canvas, centre, radius, told);
    return;
  }
  canvas.drawImageRect(
    badge,
    Rect.fromLTWH(0, 0, badge.width.toDouble(), badge.height.toDouble()),
    Rect.fromCircle(
      center: centre + Offset(radius * 0.72, radius * 0.72),
      radius: radius * 0.52,
    ),
    Paint()..filterQuality = FilterQuality.medium,
  );
}

void _paintBody(
  Canvas canvas,
  Offset centre,
  double radius,
  Piece piece,
  Color colour,
  String letter,
  String face,
  Color? told,
) {
  final image = piece.image;
  if (image == null) {
    canvas.drawCircle(centre, radius, Paint()..color = told ?? colour);
    final marked = piece.looks.isNotEmpty;
    final size = radius * (marked ? 0.95 : 1.25);
    final painter = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(
          fontFamily: face,
          // A little smaller beside marks, so that they have room.
          fontSize: size,
          height: 1,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    // Under a hat or glasses the letter stands a little lower.
    final low = piece.looks.any((PieceLook l) => l.name != 'scarf')
        ? radius * 0.2
        : 0.0;
    paintInkCentred(
      canvas,
      painter,
      letter,
      face,
      size,
      centre + Offset(0, low),
    );
    painter.dispose();
    if (marked) _paintMarks(canvas, centre, radius, piece.looks);
    if (piece.silent && told == null) {
      _silentRing(canvas, centre, radius, radius * 0.14);
    }
    return;
  }
  // A drawing, whole, in the square round the circle: what it is drawn
  // with is its own shape (the alpha of the image), and so is its edge.
  final tile = Rect.fromCircle(center: centre, radius: radius);
  void figure(Canvas canvas) => _paintFigure(canvas, tile, piece, image);
  // The bands of the edge, from the outside in: (colour, reach in pixels).
  // Thin: the owner asked for "a thin green outline".
  final w = (radius * 0.07).clamp(1.5, 2.5);
  // A thing to find (a necklace, a wallet, a ball of wool) has no white
  // and no gold round it, and no edge at all while it waits: grown round
  // a shape full of gaps (the pearls of a necklace) they filled the gaps
  // with a blotchy ground (owner, 2026-12-02, problem 35: "background
  // looks nasty"). Placed, it keeps the thin green or red that says right
  // or wrong (APP-GAM-015). A head keeps its white: without it a thin
  // green edge was lost on a lawn (2026-12-01; APP-UX-014).
  final bands = <(Color, double)>[
    if (piece.thing) ...<(Color, double)>[
      if (told != null) (told, w),
    ] else if (told != null) ...<(Color, double)>[
      (const Color(0xF2FFFFFF), w * (piece.silent ? 3.0 : 2.0)),
      (told, w * (piece.silent ? 2.0 : 1.0)),
      if (piece.silent) (silentGold, w),
    ] else if (piece.silent) ...<(Color, double)>[
      (const Color(0xDD000000), w * 1.5),
      (silentGold, w),
    ] else if (!piece.distinct)
      (colour, w * 1.2),
  ];
  for (final (Color c, double reach) in bands) {
    _edge(canvas, tile.inflate(reach * 2), c, reach, figure);
  }
  figure(canvas);
}

/// A drawing of a piece: a thing to find a little inside [tile], a head
/// filling it, turned upright, with its looks laid over it. A head cut
/// out of a whole figure ([Piece.part]) is cut round: it would show the
/// square edges of the cut.
void _paintFigure(Canvas canvas, Rect tile, Piece piece, ui.Image image) {
  final picture = Paint()..filterQuality = FilterQuality.medium;
  final whole = Rect.fromLTWH(
    0,
    0,
    image.width.toDouble(),
    image.height.toDouble(),
  );
  if (piece.thing) {
    canvas.drawImageRect(
      image,
      whole,
      Rect.fromCenter(
        center: tile.center,
        width: tile.width * 0.92,
        height: tile.height * 0.92,
      ),
      picture,
    );
    return;
  }
  final part = piece.part;
  final centre = tile.center;
  canvas.save();
  if (part != null) canvas.clipPath(Path()..addOval(tile));
  canvas
    ..translate(centre.dx, centre.dy)
    ..rotate(piece.turns * 1.5707963267948966)
    ..translate(-centre.dx, -centre.dy)
    ..drawImageRect(image, part ?? whole, tile, picture)
    ..restore();
  // Tile on tile: the head fills [tile], and so does each look.
  if (piece.looks.isNotEmpty) paintLooks(canvas, tile, piece.looks);
}

/// The drawing of [figure], grown by [reach] pixels every way and in
/// [colour] only: drawn under the figure it is an edge that follows its
/// shape. The growing is the platform's dilate filter on a layer, so the
/// edge is worked out where the picture is drawn and nothing is kept.
void _edge(
  Canvas canvas,
  Rect bounds,
  Color colour,
  double reach,
  void Function(Canvas) figure,
) {
  // Two layers, so that the order is sure: the inner one makes the shape
  // one colour and cuts away what is faint, the outer one grows it.
  // What is faint is a cat's whiskers once drawn small: grown, they made
  // the edge a box round the head (the agent's pictures, 2026-12-01).
  // The shape is first thinned by [_thin] and then grown by that much more:
  // whatever is thinner than twice that (a whisker, a strand of hair) is
  // left out of the edge, and the rest comes back to its own outline.
  final a = colour.a;
  final grow = reach + _thin;
  canvas
    ..saveLayer(
      bounds,
      Paint()
        ..imageFilter = ui.ImageFilter.dilate(radiusX: grow, radiusY: grow),
    )
    ..saveLayer(
      bounds,
      Paint()
        ..imageFilter = ui.ImageFilter.erode(radiusX: _thin, radiusY: _thin),
    )
    ..saveLayer(
      bounds,
      Paint()
        ..colorFilter = ColorFilter.matrix(<double>[
          0, 0, 0, 0, colour.r * 255, //
          0, 0, 0, 0, colour.g * 255,
          0, 0, 0, 0, colour.b * 255,
          // Alpha under 0.7 goes, over 0.95 is whole.
          0, 0, 0, 4 * a, -2.8 * 255 * a,
        ]),
    );
  figure(canvas);
  canvas
    ..restore()
    ..restore()
    ..restore();
}

/// How much the shape of a drawing is thinned before its edge is grown
/// ([_edge]), in logical pixels.
const double _thin = 1.2;

/// The badge of a piece on a wrong square, at its lower right: a white
/// cross on red, inside a white edge. It says by its shape what the
/// colour says.
void _paintBadge(Canvas canvas, Offset centre, double radius, Color colour) {
  final r = radius * 0.42;
  final at = centre + Offset(radius * 0.72, radius * 0.72);
  canvas
    ..drawCircle(at, r * 1.22, Paint()..color = Colors.white)
    ..drawCircle(at, r, Paint()..color = colour);
  final line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = r * 0.36
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = Colors.white;
  // Two lines, not a path: on the grid the only paths are the tabs of the
  // area names, which a test relies on to see that they are drawn last
  // (`test/widgets/art_test.dart`).
  final d = r * 0.42;
  canvas
    ..drawLine(at - Offset(d, d), at + Offset(d, d), line)
    ..drawLine(at - Offset(d, -d), at + Offset(d, -d), line);
}

/// The ring of the silent piece (the victim, the mouse, what is to be
/// found): gold between two thin dark lines, so that it shows on a pale
/// floor and on a dark one. The agent's choice of 2026-12-01, for the
/// owner to confirm (TODO 122).
const Color silentGold = Color(0xFFF2B01E);

void _silentRing(Canvas canvas, Offset centre, double radius, double width) {
  final edge = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = width * 0.22
    ..color = const Color(0xDD000000);
  canvas
    ..drawCircle(
      centre,
      radius - width / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = silentGold,
    )
    ..drawCircle(centre, radius - width * 0.11, edge)
    ..drawCircle(centre, radius - width * 0.89, edge);
}

const Color _ink = Color(0xFF26222B);
const Color _cream = Color(0xFFF5ECD7);

// Pine green with cream stripes, as the scarf will be drawn.
const Color _scarf = Color(0xFF2E6B4F);

/// Lays [looks] over a head whose template tile is [tile]
/// ([LookTemplate]): the drawing of each look where there is one, else a
/// plain stand-in drawn here - glasses as two dark rings and a bridge on
/// the eye line, a hat as a dark brim and crown on top, a scarf as a
/// striped band under the chin with a hanging end.
void paintLooks(Canvas canvas, Rect tile, List<PieceLook> looks) {
  final s = tile.width;
  // A tile taller than wide stretches the template downwards: on a head
  // cut out of a figure the chin can be further from the eyes.
  Offset at(double x, double y) =>
      tile.topLeft + Offset(x * s, y * tile.height);
  for (final look in looks) {
    final image = look.image;
    if (image != null) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        tile,
        Paint()..filterQuality = FilterQuality.medium,
      );
      continue;
    }
    switch (look.name) {
      case 'glasses':
        const y = LookTemplate.eyeLine;
        const r = LookTemplate.lens;
        const gap = LookTemplate.eyeGap;
        // A pale edge under the dark one: glasses must show on the
        // penguin's black head as on Santa's pale one.
        for (final (Color colour, double width) in <(Color, double)>[
          (_cream, 0.085),
          (_ink, 0.045),
        ]) {
          final line = Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = width * s
            ..strokeCap = StrokeCap.round
            ..color = colour;
          canvas
            ..drawCircle(at(0.5 - gap, y), r * s, line)
            ..drawCircle(at(0.5 + gap, y), r * s, line)
            ..drawLine(at(0.5 - gap + r, y), at(0.5 + gap - r, y), line)
            ..drawLine(at(0.5 - gap - r, y), at(0.5 - gap - r - 0.1, y), line)
            ..drawLine(at(0.5 + gap + r, y), at(0.5 + gap + r + 0.1, y), line);
        }
        canvas
          ..drawCircle(
            at(0.5 - gap, y),
            r * s,
            Paint()..color = const Color(0x33BFE6FF),
          )
          ..drawCircle(
            at(0.5 + gap, y),
            r * s,
            Paint()..color = const Color(0x33BFE6FF),
          );
      case 'hat':
        final dark = Paint()..color = _ink;
        const crown = LookTemplate.crownHalf;
        const half = LookTemplate.brimThick / 2;
        canvas
          ..drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromPoints(
                at(0.5 - crown, LookTemplate.crownTop),
                at(0.5 + crown, LookTemplate.brim),
              ),
              Radius.circular(0.05 * s),
            ),
            dark,
          )
          ..drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromPoints(
                at(0.5 - LookTemplate.brimHalf, LookTemplate.brim - half),
                at(0.5 + LookTemplate.brimHalf, LookTemplate.brim + half),
              ),
              Radius.circular(half * s),
            ),
            dark,
          );
      case 'scarf':
        final edge = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.025 * s
          ..color = _ink;
        // A little heavier than the drawing will be, so that it can be
        // told on a small square. The hanging end first, right of
        // centre, then the band over it.
        const bottom = LookTemplate.scarfBottom + 0.03;
        final end = RRect.fromRectAndRadius(
          Rect.fromPoints(
            at(0.56, LookTemplate.scarfTop + 0.03),
            at(0.68, LookTemplate.scarfEnd),
          ),
          Radius.circular(0.02 * s),
        );
        final band = RRect.fromRectAndRadius(
          Rect.fromPoints(
            at(0.5 - LookTemplate.scarfHalf, LookTemplate.scarfTop),
            at(0.5 + LookTemplate.scarfHalf, bottom),
          ),
          Radius.circular(0.04 * s),
        );
        canvas
          ..drawRRect(end, Paint()..color = _scarf)
          ..drawRRect(end, edge)
          ..drawRRect(band, Paint()..color = _scarf)
          ..save()
          ..clipRRect(band);
        final stripe = Paint()
          ..strokeWidth = 0.045 * s
          ..color = _cream;
        for (var x = -LookTemplate.scarfHalf; x < 0.36; x += 0.12) {
          canvas.drawLine(
            at(0.5 + x + 0.05, LookTemplate.scarfTop),
            at(0.5 + x, bottom),
            stripe,
          );
        }
        canvas
          ..restore()
          ..drawRRect(band, edge);
    }
  }
}

/// The looks on a lettered disc, in white like the letter: a hat as a cap
/// across the top of the disc, glasses as two small rings under it, a
/// scarf as a striped band across the bottom. The same in every story.
void _paintMarks(
  Canvas canvas,
  Offset centre,
  double radius,
  List<PieceLook> looks,
) {
  final r = radius;
  canvas
    ..save()
    ..clipPath(Path()..addOval(Rect.fromCircle(center: centre, radius: r)));
  final white = Paint()..color = Colors.white;
  final line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = r * 0.09
    ..color = Colors.white;
  for (final look in looks) {
    switch (look.name) {
      case 'hat':
        // A cap: the top of the disc dark, with a white brim under it.
        canvas
          ..drawRect(
            Rect.fromLTRB(
              centre.dx - r,
              centre.dy - r,
              centre.dx + r,
              centre.dy - r * 0.74,
            ),
            Paint()..color = _ink,
          )
          ..drawRect(
            Rect.fromLTRB(
              centre.dx - r,
              centre.dy - r * 0.77,
              centre.dx + r,
              centre.dy - r * 0.69,
            ),
            white,
          );
      case 'glasses':
        final y = centre.dy - r * 0.48;
        canvas
          ..drawCircle(Offset(centre.dx - r * 0.2, y), r * 0.13, line)
          ..drawCircle(Offset(centre.dx + r * 0.2, y), r * 0.13, line)
          ..drawLine(
            Offset(centre.dx - r * 0.33, y),
            Offset(centre.dx - r * 0.5, y - r * 0.06),
            line,
          )
          ..drawLine(
            Offset(centre.dx + r * 0.33, y),
            Offset(centre.dx + r * 0.5, y - r * 0.06),
            line,
          );
      case 'scarf':
        final band = Rect.fromLTRB(
          centre.dx - r,
          centre.dy + r * 0.6,
          centre.dx + r,
          centre.dy + r,
        );
        canvas.drawRect(band, white);
        final stripe = Paint()
          ..strokeWidth = r * 0.13
          ..color = _scarf;
        for (var x = -0.9; x < 1; x += 0.3) {
          canvas.drawLine(
            Offset(centre.dx + r * (x + 0.1), band.top),
            Offset(centre.dx + r * x, band.bottom),
            stripe,
          );
        }
    }
  }
  canvas.restore();
}

/// A person's piece as a widget, for their card.
class PieceView extends StatelessWidget {
  const PieceView({
    required this.piece,
    required this.colour,
    required this.letter,
    this.size = 46,
    this.standing = Standing.waiting,
    this.face = gridFace,
    this.badge,
    super.key,
  });

  /// The drawing of the badge of a placed piece, when the art has one.
  final ui.Image? badge;

  final Piece piece;
  final Color colour;
  final String letter;
  final double size;

  /// Placed right, placed wrong, or not placed: the card shows what the
  /// grid shows.
  final Standing standing;

  /// The face of the letter.
  final String face;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _PiecePainter(piece, colour, letter, standing, face, badge),
  );
}

class _PiecePainter extends CustomPainter {
  _PiecePainter(
    this.piece,
    this.colour,
    this.letter,
    this.standing,
    this.face,
    this.badge,
  );

  final ui.Image? badge;

  final Piece piece;
  final Color colour;
  final String letter;
  final Standing standing;
  final String face;

  @override
  void paint(Canvas canvas, Size size) => paintPiece(
    canvas,
    size.center(Offset.zero),
    // Room for the outline and the badge of a placed piece.
    size.shortestSide / 2 / 1.1,
    piece,
    colour,
    letter,
    standing: standing,
    face: face,
    badge: badge,
  );

  @override
  bool shouldRepaint(_PiecePainter old) =>
      old.badge != badge ||
      old.piece.image != piece.image ||
      old.piece.part != piece.part ||
      old.piece.distinct != piece.distinct ||
      old.piece.silent != piece.silent ||
      old.piece.looks.map((PieceLook l) => l.name).join() !=
          piece.looks.map((PieceLook l) => l.name).join() ||
      old.colour != colour ||
      old.letter != letter ||
      old.standing != standing ||
      old.face != face;
}
