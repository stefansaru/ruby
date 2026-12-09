/// The drag of X mode round a grid (owner, 2026-12-04; APP-GAM-017): a
/// finger moved from a square paints crosses at once, with no press held
/// first. Taken out of `case_screen.dart` on 2026-12-09 (the file passed
/// 2000 lines); the screen says what a stroke does.
library;

import 'package:flutter/gestures.dart' show DragStartBehavior;
import 'package:flutter/material.dart';

import '../engine/model.dart' show GridDef;
import 'case_grid.dart' show GridGeometry;

/// [child] (a grid of [grid]'s shape, drawn with or without [numbers])
/// with the drag of X mode round it while [on]: the stroke starts on the
/// square the finger came down on ([onStart]), paints each square it
/// moves over ([onMove]) and ends when it lifts ([onEnd]). Out of X mode
/// it takes no drag, so the grid's own gestures work as before.
class XDrag extends StatelessWidget {
  const XDrag({
    required this.grid,
    required this.on,
    required this.numbers,
    required this.onStart,
    required this.onMove,
    required this.onEnd,
    required this.child,
    super.key,
  });

  final GridDef grid;
  final bool on;
  final bool numbers;
  final ValueChanged<int> onStart;
  final ValueChanged<int> onMove;
  final VoidCallback onEnd;
  final Widget child;

  @override
  Widget build(BuildContext context) => Builder(
    builder: (context) {
      int at(Offset where) {
        final box = context.findRenderObject();
        if (box is! RenderBox || !box.hasSize) return -1;
        return GridGeometry(grid, box.size, numbers: numbers).cellAt(where);
      }

      return GestureDetector(
        // The stroke starts on the square the finger came down on.
        dragStartBehavior: DragStartBehavior.down,
        onPanStart: !on
            ? null
            : (details) {
                final cell = at(details.localPosition);
                if (cell >= 0) onStart(cell);
              },
        onPanUpdate: !on
            ? null
            : (details) {
                final cell = at(details.localPosition);
                if (cell >= 0) onMove(cell);
              },
        onPanEnd: !on ? null : (_) => onEnd(),
        onPanCancel: !on ? null : onEnd,
        child: child,
      );
    },
  );
}
