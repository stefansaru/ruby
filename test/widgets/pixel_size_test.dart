// One pixel size on the grid (APP-UX-019, owner 2026-12-04, problem 65):
// the numbers round the grid and the area names are set so that one pixel
// of the Tiny face is one art pixel, a 34th of a square; and the drawings
// are drawn with the nearest pixel, crisp.
import 'dart:io';
import 'dart:ui' show FilterQuality, Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

/// Width in Tiny pixels of the ink of a number round a grid: a digit is
/// three pixels wide but the 1 (two), a pixel between two digits.
int _inkWidth(int n) {
  int digit(String d) => d == '1' ? 2 : 3;
  final s = '$n';
  return s.split('').map(digit).reduce((a, b) => a + b) + s.length - 1;
}

void main() {
  test('APP-UX-019 a Tiny pixel is an art pixel: the face at 8/34 of a '
      'square', () {
    expect(artPixelsPerSquare, 34);
    expect(tinyPixelsPerEm, 8);
    expect(tinyShare, closeTo(0.2353, 1e-4));
    // The Tiny face's capitals are 640 units of an em of 1024: five
    // pixels of an eighth of its size.
    final face = File('assets/fonts/Tiny5.ttf').readAsBytesSync();
    expect(face.length, greaterThan(1000));
    for (final cell in <double>[36, 45, 52, 60, 80]) {
      final size = numberSizeOf(cell);
      expect(size / tinyPixelsPerEm, closeTo(cell / artPixelsPerSquare, 1e-9));
    }
  });

  test('APP-UX-019 the numbers and the names grow by a third and never '
      'shrink; on grids of ten and more they keep their least size', () {
    for (final width in <double>[336, 387]) {
      for (var n = 6; n <= 12; n++) {
        final grid = GridDef('Home', n, n, <List<int>>[]);
        final g = GridGeometry(grid, Size(width, width));
        final before = (g.cell * 0.22 < 10 ? 10 : g.cell * 0.22) * 0.82;
        expect(g.numberSize, greaterThanOrEqualTo(GridGeometry.leastNumber));
        expect(g.numberSize, greaterThanOrEqualTo(before - 1e-9));
        expect(tabFontOf(g), g.numberSize);
        if (g.cell * tinyShare > GridGeometry.leastNumber) {
          // Above the least size the face sits on the art's pixel.
          expect(g.numberSize, closeTo(g.cell * tinyShare, 1e-9));
        }
      }
    }
    // Six by six on a phone: about a third more than the 0.18 of before.
    final six = GridGeometry(
      const GridDef('Home', 6, 6, <List<int>>[]),
      const Size(387, 387),
    );
    expect(six.numberSize / (six.cell * 0.18), closeTo(1.31, 0.01));
  });

  test('APP-UX-019 every number fits its margin: five pixels tall, as wide '
      'as its digits, a pixel of air each side, beside half the wall', () {
    for (final width in <double>[336, 387, 700]) {
      for (var n = 4; n <= 12; n++) {
        final grid = GridDef('Home', n, n, <List<int>>[]);
        final g = GridGeometry(grid, Size(width, width));
        final pixel = g.numberSize / tinyPixelsPerEm;
        final room = g.margin - g.cell * _wallShare / 2;
        expect((5 + 2) * pixel, lessThanOrEqualTo(room + 1e-6), reason: '$n');
        expect(
          (_inkWidth(n) + 2) * pixel,
          lessThanOrEqualTo(room + 1e-6),
          reason: 'the number $n beside the grid at $width',
        );
      }
    }
  });

  test('APP-UX-019 the drawings of the grid, the pieces and the icons are '
      'drawn with the nearest pixel', () {
    expect(artFilter, FilterQuality.none);
    expect(UiArt.iconFilter, FilterQuality.none);
    expect(UiArt.panelFilter, FilterQuality.none);
    for (final path in <String>[
      'lib/widgets/case_grid.dart',
      'lib/widgets/piece.dart',
      'lib/widgets/ui_art.dart',
    ]) {
      expect(
        File(path).readAsStringSync(),
        isNot(contains('FilterQuality.medium')),
        reason: path,
      );
    }
  });
}

/// The wall's share of a square (`_GridPainter.wallShare`, private).
const double _wallShare = 0.09;
