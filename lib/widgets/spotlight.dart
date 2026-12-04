/// The grey behind an object's card with the object's squares cut out of
/// it (owner, 2026-12-04, `input/problem72.jpeg`: "Highlight not with red
/// but with being seen through the grayed area. I think like a highlighted
/// area, above the respective object. please remove the red border";
/// APP-UX-004).
///
/// The card's sheet is shown with a clear barrier, and the case screen lays
/// this over itself instead: the same grey, with a soft-edged hole over
/// each lit square, so the objects show through undimmed, lit above the
/// grey. It comes and goes with the card (`shown`, the sheet's own
/// animation) and takes no touch: the sheet's barrier above it does.
library;

import 'package:flutter/material.dart';

class ObjectSpotlight extends StatelessWidget {
  const ObjectSpotlight({
    required this.holes,
    required this.shown,
    this.lit = const <int>{},
    super.key,
  });

  /// Where the lit squares are now, in this widget's coordinates: asked
  /// for each time the grey is painted, so that it follows the layout.
  final List<Rect> Function() holes;

  /// How much of the grey is there, 0 to 1: the card's sheet coming up.
  final Animation<double> shown;

  /// The squares lit, by index in the case (for the tests and the reader).
  final Set<int> lit;

  /// The grey of a modal sheet's barrier (Material's `Colors.black54`).
  static const Color grey = Colors.black54;

  /// How soft the edge of a hole is, in logical pixels: the blur's sigma.
  /// Each hole is grown by twice that, so that the square itself is
  /// wholly clear and only the floor round it fades into the grey.
  static const double soft = 3;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _SpotlightPainter(holes, shown),
      ),
    ),
  );
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.holes, this.shown) : super(repaint: shown);

  final List<Rect> Function() holes;
  final Animation<double> shown;

  @override
  void paint(Canvas canvas, Size size) {
    final t = shown.value.clamp(0.0, 1.0);
    if (t <= 0) return;
    final whole = Offset.zero & size;
    canvas
      ..saveLayer(whole, Paint())
      ..drawRect(
        whole,
        Paint()
          ..color = ObjectSpotlight.grey.withValues(
            alpha: ObjectSpotlight.grey.a * t,
          ),
      );
    final cut = Paint()
      ..blendMode = BlendMode.dstOut
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        ObjectSpotlight.soft,
      );
    for (final hole in holes()) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          hole.inflate(2 * ObjectSpotlight.soft),
          const Radius.circular(2 * ObjectSpotlight.soft),
        ),
        cut,
      );
    }
    canvas.restore();
  }

  // The holes are asked for afresh: the layout under them may have moved.
  @override
  bool shouldRepaint(_SpotlightPainter old) => true;
}
