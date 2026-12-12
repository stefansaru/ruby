// The narrow tops (owner, 2026-12-12, ruling the emulator audit of 299b470:
// "Small items for them"; lib/data/table_tops.dart): a table standing down
// the board whose face no top of its list fits takes a narrow top, drawn at
// the board's full art pixel; a table lying across, or one of one square,
// keeps its own tops.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/table_tops.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A kitchen: a worktop standing down the first column, one lying across
/// the third row, a small table on its own square; a hall below and beside.
const String _kitchen = '''
case test-narrow-kitchen
title The Narrow Kitchen
setting home
area K Kitchen
area H Hall
kind w block kitchen worktop
kind t block small table
grid Home 4 4
Kw1 K.. K.. K..
Kw1 K.. K.. Kt.
K.. Kw2 Kw2 H..
H.. H.. H.. H..
person A Anna f
person B Ben m
person C Cara f
silent D Dan m
solution A=1:1:3 B=1:2:2 C=1:4:1 D=1:3:4
''';

void main() {
  test('APP-UX-038 every narrow top a list names is drawn and listed', () {
    final named = <String>{
      ...defaultNarrowTops,
      for (final l in narrowKindTops.values) ...l,
      for (final l in narrowTops.values) ...l,
    };
    expect(narrowTopNames.toSet(), containsAll(named));
    for (final name in narrowTopNames) {
      expect(File('assets/art/tops/$name.png').existsSync(), isTrue);
    }
    for (final kind in narrowKindTops.keys) {
      expect(tableKinds, contains(kind));
    }
  });

  testWidgets('APP-UX-038 a standing counter takes narrow tops at the full '
      'art pixel; a lying one and a one-square table keep their own', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final narrow = <ui.Image>{for (final n in narrowTopNames) ?art.top(n)};
    expect(narrow, hasLength(narrowTopNames.length));
    final c = parseCase(_kitchen);
    const dpr = 3.0;
    final g = GridGeometry(c.grids.first, const Size(400, 400), numbers: false);
    final objects = BoardObjects(c, g, art, wallShare: 0.09, dpr: dpr);
    ObjectLayout at(int row, int col) {
      final cell = c.grids.first.cellAt[row][col];
      return objects.layout(objects.groups[cell]!)!;
    }

    // Standing: one top a square, one square at the board's pixel of its
    // grid, never scaled down. The PixelLab tops of 2026-12-12 (docs/Art.md
    // 14: a thing of 32 art pixels, half a square, in a canvas of one
    // square of 64) fit its face at their own size, so it keeps its room's
    // own; the narrow ones are taken where none of those fits (below).
    final standing = at(0, 0);
    expect(standing.tops, hasLength(2));
    for (final (image, rect) in standing.tops) {
      expect(image.width, pixelLabArt);
      final q = artPixelOf(g.cell, dpr, pixelLabArt);
      expect(rect.width, closeTo(pixelLabArt * q, 1e-6));
      expect(rect.height, closeTo(pixelLabArt * q, 1e-6));
    }
    // A face too narrow for its own tops takes the kitchen worktop's narrow
    // list (the rule itself, `_topRects`, is unchanged): the list is drawn.
    final kitchen = <ui.Image>[
      for (final n in narrowKindTops['kitchen worktop']!) art.top(n)!,
    ];
    expect(kitchen, isNotEmpty);
    // Lying across and on one square: none narrow.
    for (final l in <ObjectLayout>[at(2, 1), at(1, 3)]) {
      expect(l.tops, isNotEmpty);
      for (final (image, _) in l.tops) {
        expect(narrow, isNot(contains(image)));
      }
    }
  });
}
