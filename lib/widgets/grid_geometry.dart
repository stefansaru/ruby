/// Where the squares of a grid lie on the board, and the sizes that follow
/// from a square: taken out of `case_grid.dart` (2026-12-12, the station),
/// which exports it, to keep that file short.
library;

import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../engine/model.dart';

/// Where the squares of one grid are inside a box: square cells, and with
/// [numbers] a narrow margin on all four sides for the numbers of the
/// columns and rows (owner, 2026-12-01; APP-UX-010). Without numbers
/// there is no margin and the grid fills the box.
///
/// Everything that needs to know where a square is asks here: the
/// painter, the taps, the lit squares of a walkthrough, the tests.

class GridGeometry {
  GridGeometry(this.grid, Size size, {this.numbers = true})
    : cell = _cell(grid, size, numbers);

  /// The margin, as a share of a square, round a grid of [grid]'s size:
  /// room for a number of one pixel of the Tiny face per art pixel
  /// ([tinyShare], APP-UX-019) and a pixel of air each side, beside half
  /// the wall: 0.255 of a square for one digit, and 0.31 when a
  /// number has two (grids of ten and more). (0.22 until 2026-12-04,
  /// when the numbers were smaller.)
  static double edgeOf(GridDef grid) =>
      math.max(grid.rows, grid.cols) >= 10 ? 0.31 : 0.255;

  /// The least the margin is, in logical pixels: on a grid of twelve by
  /// twelve on a phone a fifth of a square would not hold a number that
  /// can be read.
  static const double minMargin = 10;

  /// The least size of the numbers and the area names: what the least
  /// margin held until 2026-12-04 (0.82 of it). On a grid of ten and more
  /// on a phone a pixel of the face at [tinyShare] would draw them
  /// smaller than they were (APP-UX-019).
  static const double leastNumber = 8.2;

  /// The numbers' size round this grid ([numberSizeOf]).
  double get numberSize => numberSizeOf(cell);

  final GridDef grid;
  final bool numbers;
  final double cell;

  /// The margin's share of a square round this grid ([edgeOf]).
  double get edge => edgeOf(grid);

  static double _cell(GridDef grid, Size size, bool numbers) {
    final edge = edgeOf(grid);
    double fit(double extent, int n) {
      if (!extent.isFinite) return double.infinity;
      if (!numbers) return extent / n;
      final cell = extent / (n + 2 * edge);
      return cell * edge >= minMargin ? cell : (extent - 2 * minMargin) / n;
    }

    final across = fit(size.width, grid.cols);
    final down = fit(size.height, grid.rows);
    final cell = across < down ? across : down;
    // No room at all, or no limit at all: any size will do.
    if (!cell.isFinite) return 40;
    return cell < 1 ? 1 : cell;
  }

  double get margin {
    if (!numbers) return 0;
    final m = cell * edge;
    return m < minMargin ? minMargin : m;
  }

  /// The box the grid takes with its margins.
  Size get size =>
      Size(2 * margin + grid.cols * cell, 2 * margin + grid.rows * cell);

  Rect rectOf(int row, int col) =>
      Rect.fromLTWH(margin + col * cell, margin + row * cell, cell, cell);

  /// The cell index under [at], or -1.
  int cellAt(Offset at) {
    if (at.dx < margin || at.dy < margin) return -1;
    final col = ((at.dx - margin) / cell).floor();
    final row = ((at.dy - margin) / cell).floor();
    if (row < 0 || col < 0 || row >= grid.rows || col >= grid.cols) return -1;
    return grid.cellAt[row][col];
  }
}

/// Art pixels across a square of the grid: the pixel of the coarsest
/// drawings, the first-class facing seats, measured on 2026-12-04
/// (`tool/pixel_pass.py measure`; APP-UX-019).
const double artPixelsPerSquare = 34;

/// A pixel of the Tiny face (`tinyFace`) is an eighth of its size: its
/// capitals are five pixels of 128 units on an em of 1024.
const double tinyPixelsPerEm = 8;

/// The size of the Tiny face, as a share of a square, at which one of its
/// pixels is one art pixel (owner, 2026-12-04, problem 65: "the pixel
/// size of the font and of the numbers in the row and column margins ...
/// as well as the area names"; APP-UX-019): 8/34, 0.235.
const double tinyShare = tinyPixelsPerEm / artPixelsPerSquare;

/// The size of the numbers round a grid of squares of [cell]: one Tiny
/// pixel to an art pixel, never less than [GridGeometry.leastNumber]
/// (APP-UX-019). 0.18 of a square until 2026-12-04.
double numberSizeOf(double cell) =>
    math.max(cell * tinyShare, GridGeometry.leastNumber);
