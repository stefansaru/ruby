// Every L drawing covers exactly its three squares.
//
// Owner, 2026-12-14 (input/kitchen_L_offset.png): the kitchen corner counter
// on rows 3-4 of a house was drawn half a square low, its top row looking
// like free floor "though nobody can stand there"; 00:22: "every object's
// drawing must visibly cover exactly the squares it blocks". The drawings
// were laid over their squares by tool/pixellab/fill_ell_footprints.py,
// which measures the same edges with the same tolerances (the straight
// drawings: footprint_art_test.dart).

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

/// What an edge may be off, in art pixels of 64 a square.
const tolerance = 6;

/// Opaque enough to be seen.
const seen = 128;

/// The share of a line across the L's squares that makes it part of the
/// drawing (outer edges), and of a line of its leg or arm (inner edges).
const outerShare = 0.25, innerShare = 0.5;

/// A line of the empty quarter this full runs through the leg or the arm.
const through = 0.7;

/// Left as drawn, with the reason (fill_ell_footprints.py KEEP).
const keep = <String, String>{
  'fence': 'a rail on posts, thin by nature',
  'reeds': 'loose stems in the water',
  // PixelLab drawings in the sofas' view (owner, 2026-12-14): seats
  // narrower than a square, scaled whole, never stretched in pieces.
  'corner_bench': 'a seat narrower than its squares, drawn whole',
  'corner_sofa': 'a seat narrower than its squares, drawn whole',
  'flower_bed': 'the tulip beds of 2026-12-14 (R26-5), drawn whole',
};

/// The empty quarter of each way: (column, row).
const empty = <String, (int, int)>{
  'ne': (1, 0),
  'nw': (0, 0),
  'se': (1, 1),
  'sw': (0, 1),
};

class _Mask {
  _Mask(this.w, this.size, this.on);
  final int w, size;
  final List<List<bool>> on;

  double col(int x, int y0, int y1) {
    var n = 0;
    for (var y = y0; y < y1; y++) {
      if (on[y][x]) n++;
    }
    return n / (y1 - y0);
  }

  double row(int y, int x0, int x1) {
    var n = 0;
    for (var x = x0; x < x1; x++) {
      if (on[y][x]) n++;
    }
    return n / (x1 - x0);
  }
}

Future<_Mask> _mask(File f, int ps) async {
  final codec = await ui.instantiateImageCodec(f.readAsBytesSync());
  final image = (await codec.getNextFrame()).image;
  final bytes = (await image.toByteData())!;
  final rise = image.height - 2 * ps;
  final on = <List<bool>>[
    for (var y = 0; y < 2 * ps; y++)
      <bool>[
        for (var x = 0; x < image.width; x++)
          bytes.getUint8(((y + rise) * image.width + x) * 4 + 3) >= seen,
      ],
  ];
  final m = _Mask(image.width, 2 * ps, on);
  image.dispose();
  return m;
}

int? _first(List<double> v, double share) {
  for (var i = 0; i < v.length; i++) {
    if (v[i] >= share) return i;
  }
  return null;
}

int? _last(List<double> v, double share) {
  final i = _first(v.reversed.toList(), share);
  return i == null ? null : v.length - i;
}

/// (left, inner x, right, top, inner y, bottom), right and bottom
/// exclusive.
List<int?> _edges(_Mask m, String way, int ps) {
  final (qx, qy) = empty[way]!;
  final size = m.size;
  (int, int) span(int i) => (i * ps, i * ps + ps);
  final rowsOf = [
    for (final c in [0, 1])
      if (qx == c) span(1 - qy) else (0, size),
  ];
  final colsOf = [
    for (final r in [0, 1])
      if (qy == r) span(1 - qx) else (0, size),
  ];
  final xs = List<int>.generate(size, (i) => i);
  final left = _first([
    for (final x in xs) m.col(x, rowsOf[0].$1, rowsOf[0].$2),
  ], outerShare);
  final right = _last([
    for (final x in xs) m.col(x, rowsOf[1].$1, rowsOf[1].$2),
  ], outerShare);
  final top = _first([
    for (final y in xs) m.row(y, colsOf[0].$1, colsOf[0].$2),
  ], outerShare);
  final bottom = _last([
    for (final y in xs) m.row(y, colsOf[1].$1, colsOf[1].$2),
  ], outerShare);
  final (ex0, ex1) = span(qx);
  final (ey0, ey1) = span(qy);
  final legRows = [
    for (var y = ey0; y < ey1; y++)
      if (m.row(y, ex0, ex1) < through) y,
  ];
  final armCols = [
    for (var x = ex0; x < ex1; x++)
      if (m.col(x, ey0, ey1) < through) x,
  ];
  int? innerX, innerY;
  if (legRows.isNotEmpty) {
    final v = [
      for (final x in xs)
        legRows.where((y) => m.on[y][x]).length / legRows.length,
    ];
    innerX = qx == 1 ? _last(v, innerShare) : _first(v, innerShare);
  }
  if (armCols.isNotEmpty) {
    final v = [
      for (final y in xs)
        armCols.where((x) => m.on[y][x]).length / armCols.length,
    ];
    innerY = qy == 1 ? _last(v, innerShare) : _first(v, innerShare);
  }
  return [left, innerX, right, top, innerY, bottom];
}

void main() {
  testWidgets('APP-UX-013 every L drawing covers exactly its three squares, '
      'its inner corner on the line between them, to within six art '
      'pixels', (WidgetTester tester) async {
    final sizes =
        (jsonDecode(File('assets/art/sizes.json').readAsStringSync())
                as Map<String, dynamic>)['files']
            as Map<String, dynamic>;
    final name = RegExp(r'^wide/(.*)_(ne|nw|se|sw)\d+(_blank)?\.png$');
    final off = <String>[];
    var measured = 0;
    await tester.runAsync(() async {
      for (final MapEntry(key: key, value: e) in sizes.entries) {
        final match = name.firstMatch(key);
        if (match == null || keep.containsKey(match.group(1))) continue;
        final file = File('assets/art/$key');
        if (!file.existsSync()) continue;
        final ps = (e as Map<String, dynamic>)['per_square'] as int;
        final tol = (tolerance * ps / 64).round();
        final way = match.group(2)!;
        final m = await _mask(file, ps);
        final [l, ix, r, t, iy, b] = _edges(m, way, ps);
        measured++;
        final faults = <String>[
          if (l == null || l > tol) 'left $l',
          if (r == null || m.size - r > tol) 'right $r',
          if (t == null || t > tol) 'top $t',
          if (b == null || m.size - b > tol) 'bottom $b',
          if (ix != null && (ix - ps).abs() > tol) 'inner x $ix',
          if (iy != null && (iy - ps).abs() > tol) 'inner y $iy',
        ];
        if (faults.isNotEmpty) off.add('$key: ${faults.join(', ')}');
      }
    });
    expect(measured, greaterThan(50));
    expect(off, isEmpty);
  });
}
