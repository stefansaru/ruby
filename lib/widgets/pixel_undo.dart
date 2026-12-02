import 'package:flutter/material.dart';

import 'ui_art.dart';

/// The undo arrow of the case bar while the art has no `icon_undo`
/// (APP-GAM-005, owner, 2026-12-02): drawn here, pixel by pixel, in the
/// style of the kit's icons (cream with a dark outline, as `icon_back`
/// and `icon_restart` are). A stand-in until the drawn icon comes (TODO,
/// the prompt line for `icon_undo`); never final art.
class PixelUndo extends StatelessWidget {
  const PixelUndo({this.size = 28, super.key});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: Size.square(size), painter: const _UndoPainter()),
  );
}

/// An arrow that turns back on itself: its head at the upper left, its
/// shaft running right and curling down and back. `O` the outline, `C`
/// the cream, `S` the cream's shade, `.` nothing.
const List<String> undoPixels = <String>[
  '................',
  '....O...........',
  '...OCO..........',
  '..OCCOOOOOOOO...',
  '.OCCCCCCCCCCCOO.',
  'OCCCCCCCCCCCCCCO',
  '.OCCCCCCCCCCCCCO',
  '..OSCOOOOOOOOSCO',
  '...OSO......OSCO',
  '....O.......OSCO',
  '..........OOSSCO',
  '.....OOOOOSSSCO.',
  '.....OCCCCCSOO..',
  '.....OSSSSSO....',
  '.....OOOOOOO....',
  '................',
];

class _UndoPainter extends CustomPainter {
  const _UndoPainter();

  static const Color outline = Color(0xFF2B1D12);
  static const Color shade = Color(0xFFC9A66B);

  @override
  void paint(Canvas canvas, Size size) {
    final n = undoPixels.length;
    final px = size.shortestSide / n;
    final paints = <String, Paint>{
      'O': Paint()..color = outline,
      'C': Paint()..color = UiArt.cream,
      'S': Paint()..color = shade,
    };
    for (var y = 0; y < n; y++) {
      final row = undoPixels[y];
      for (var x = 0; x < row.length; x++) {
        final paint = paints[row[x]];
        if (paint == null) continue;
        // A hair over a pixel, so no seam shows between two.
        canvas.drawRect(
          Rect.fromLTWH(x * px, y * px, px + 0.3, px + 0.3),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_UndoPainter old) => false;
}
