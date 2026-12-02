import 'package:flutter/painting.dart';

import '../theme/faces.dart';

/// Where the ink of a glyph is, in ems: its advance, the left and right
/// of its ink from the pen, and the bottom and top of its ink above the
/// baseline (negative below it).
typedef GlyphInk = (
  double advance,
  double left,
  double right,
  double bottom,
  double top,
);

/// The ink of the glyphs the game centres in a shape, read from the font
/// files with fontTools on 2026-12-01 (units per em: Geist Pixel 1000,
/// Tiny5 1024). A text box is not its ink: Geist Pixel's capitals stand
/// high in their box (its ascent is 1005 and its capitals 722 tall), and
/// Tiny5's digits stand at the left of a wide advance and high in theirs.
/// Centring the box put a letter high in its disc (owner, problem 30) and
/// the numbers under a grid nearer to it than those over it (owner,
/// problem 24). Both centre the ink now (APP-GAM-015, APP-UX-010).
///
/// A face changed in `assets/fonts/` needs this table read again:
/// `test/widgets/ink_test.dart` draws every glyph and fails when the ink
/// is not where the table says.
const Map<String, Map<String, GlyphInk>> faceInk =
    <String, Map<String, GlyphInk>>{
      gridFace: <String, GlyphInk>{
        'A': (0.608, 0.038, 0.570, 0, 0.722),
        'B': (0.646, 0.076, 0.570, 0, 0.722),
        'C': (0.684, 0.038, 0.646, 0, 0.722),
        'D': (0.684, 0.076, 0.608, 0, 0.722),
        'E': (0.608, 0.076, 0.532, 0, 0.722),
        'F': (0.570, 0.076, 0.532, 0, 0.722),
        'G': (0.684, 0.038, 0.646, 0, 0.722),
        'H': (0.684, 0.076, 0.608, 0, 0.722),
        'I': (0.228, 0.076, 0.152, 0, 0.722),
        'J': (0.608, 0.076, 0.532, 0, 0.722),
        'K': (0.608, 0.076, 0.570, 0, 0.722),
        'L': (0.570, 0.076, 0.532, 0, 0.722),
        'M': (0.760, 0.076, 0.684, 0, 0.722),
        'N': (0.646, 0.076, 0.570, 0, 0.722),
        'O': (0.684, 0.038, 0.646, 0, 0.722),
        'P': (0.608, 0.076, 0.570, 0, 0.722),
        'Q': (0.760, 0.076, 0.684, -0.076, 0.722),
        'R': (0.646, 0.076, 0.570, 0, 0.722),
        'S': (0.646, 0.076, 0.570, 0, 0.722),
        'T': (0.608, 0.038, 0.570, 0, 0.722),
        'U': (0.684, 0.076, 0.608, 0, 0.722),
        'V': (0.608, 0.038, 0.570, 0, 0.722),
        'W': (0.912, 0.076, 0.836, 0, 0.722),
        'X': (0.608, 0.076, 0.532, 0, 0.722),
        'Y': (0.532, 0.038, 0.494, 0, 0.722),
        'Z': (0.684, 0.076, 0.608, 0, 0.722),
        '?': (0.532, 0.038, 0.494, 0, 0.722),
        '0': (0.570, 0.038, 0.532, 0, 0.722),
        '1': (0.494, 0.076, 0.418, 0, 0.722),
        '2': (0.646, 0.076, 0.570, 0, 0.722),
        '3': (0.608, 0.076, 0.532, 0, 0.722),
        '4': (0.684, 0.076, 0.608, 0, 0.722),
        '5': (0.570, 0.076, 0.532, 0, 0.722),
        '6': (0.646, 0.076, 0.570, 0, 0.722),
        '7': (0.570, 0.038, 0.532, 0, 0.722),
        '8': (0.646, 0.076, 0.570, 0, 0.722),
        '9': (0.646, 0.076, 0.570, 0, 0.722),
      },
      tinyFace: <String, GlyphInk>{
        '0': (0.5, 0, 0.375, 0, 0.625),
        '1': (0.5, 0, 0.25, 0, 0.625),
        '2': (0.5, 0, 0.375, 0, 0.625),
        '3': (0.5, 0, 0.375, 0, 0.625),
        '4': (0.5, 0, 0.375, 0, 0.625),
        '5': (0.5, 0, 0.375, 0, 0.625),
        '6': (0.5, 0, 0.375, 0, 0.625),
        '7': (0.5, 0, 0.375, 0, 0.625),
        '8': (0.5, 0, 0.375, 0, 0.625),
        '9': (0.5, 0, 0.375, 0, 0.625),
      },
    };

/// The box of the ink of [painter]'s one line of [text] in [face] at
/// [size], from the top left of its text box. The text box itself when a
/// glyph of [text] is not in the table (another face, a letter the table
/// does not hold): centring that is no worse than before.
Rect inkBox(TextPainter painter, String text, String face, double size) {
  final whole = Offset.zero & painter.size;
  final table = faceInk[face];
  if (table == null || text.isEmpty) return whole;
  final glyphs = <GlyphInk>[];
  for (final rune in text.runes) {
    final ink = table[String.fromCharCode(rune)];
    if (ink == null) return whole;
    glyphs.add(ink);
  }
  final baseline = painter.computeDistanceToActualBaseline(
    TextBaseline.alphabetic,
  );
  var pen = 0.0;
  var left = double.infinity;
  var right = double.negativeInfinity;
  var top = double.negativeInfinity;
  var bottom = double.infinity;
  for (final (advance, l, r, b, t) in glyphs) {
    if (pen + l < left) left = pen + l;
    if (pen + r > right) right = pen + r;
    if (t > top) top = t;
    if (b < bottom) bottom = b;
    pen += advance;
  }
  // The pen moves by the font's advances, which the painter may have
  // rounded: spread the difference evenly.
  final stretch = pen > 0 ? painter.width / (pen * size) : 1.0;
  return Rect.fromLTRB(
    left * size * stretch,
    baseline - top * size,
    right * size * stretch,
    baseline - bottom * size,
  );
}

/// Paints [painter] (laid out, one line of [text] in [face] at [size]) so
/// that the centre of its ink is at [centre].
void paintInkCentred(
  Canvas canvas,
  TextPainter painter,
  String text,
  String face,
  double size,
  Offset centre,
) {
  painter.paint(canvas, centre - inkBox(painter, text, face, size).center);
}
