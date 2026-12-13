// A kind's own tops are laid once a table (the second gameplay audit,
// 2026-12-13): a till counter showed two tills, a reception desk two bells,
// a service desk two papers, where the kind's other top did not stand clear
// on its part; the owner's rule of the first audit (B-15): "its till is a
// top, one per counter". Since the owner's ruling of 2026-12-13 every top:
// one of each item per counter, no two teapots on one counter.
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/table_tops.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A room of one row under another, [kind] lying across two squares of it
/// at [col], in [setting] with the rooms [top] and [room] (the Hotel's
/// Lobby of Easy 10, the Bakery of a cats' Roofs case).
String _board(String kind, String setting, String top, String room, int col) {
  String row(String area, {bool table = false}) => <String>[
    for (var k = 0; k < 5; k++)
      if (table && (k == col || k == col + 1)) '${area}t1' else '$area..',
  ].join(' ');
  // The silent one on row 4 off the table, the others on the other columns.
  final v = <int>[
    1,
    2,
    3,
    4,
    5,
  ].firstWhere((k) => k != col + 1 && k != col + 2);
  final rest = <int>[
    for (var k = 1; k <= 5; k++)
      if (k != v) k,
  ];
  return '''
case test-once-$col
setting $setting
area A $top
area B $room
kind t behind $kind
grid Here 5 5
${row('A')}
${row('A')}
${row('A')}
${row('B', table: true)}
${row('B')}
person P Pia f
person Q Quin m
person R Rosa f
person S Sam m
silent V Val m
solution P=1:1:${rest[0]} Q=1:2:${rest[1]} R=1:3:${rest[2]} S=1:5:${rest[3]} V=1:4:$v
''';
}

void main() {
  testWidgets('APP-UX-038 a kind top is never laid twice on one table', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    const dpr = 3.0;
    var tables = 0;
    for (final (kind, setting, top, room) in <(String, String, String, String)>[
      ('reception desk', 'hotel', 'Suite', 'Lobby'),
      ('till counter', 'city', 'Street', 'Shop'),
      ('service desk', 'city', 'Street', 'Bank'),
      ('bar counter', 'hotel', 'Suite', 'Bar'),
    ]) {
      final once = <ui.Image>{
        for (final n in kindTops[kind] ?? const <String>[]) ?art.top(n),
      };
      for (final col in <int>[0, 1, 2, 3]) {
        final c = parseCase(_board(kind, setting, top, room, col));
        final g = GridGeometry(
          c.grids.first,
          const Size(400, 400),
          numbers: false,
        );
        final objects = BoardObjects(c, g, art, wallShare: 0.09, dpr: dpr);
        final cell = c.grids.first.cellAt[3][col];
        final l = objects.layout(objects.groups[cell]!)!;
        tables++;
        final laid = <ui.Image>[for (final (image, _) in l.tops) image];
        for (final t in once) {
          expect(
            laid.where((ui.Image x) => x == t).length,
            lessThanOrEqualTo(1),
            reason: '$kind at column ${col + 1}',
          );
        }
        // Something is still laid on it.
        expect(laid, isNotEmpty, reason: '$kind at column ${col + 1}');
      }
    }
    expect(tables, 16);
  });

  testWidgets('APP-UX-038 one of each item per counter: no top is laid twice '
      'on one table: counters, a kitchen worktop, a cafe table', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    var tables = 0;
    var laidSome = 0;
    for (final (kind, setting, top, room) in <(String, String, String, String)>[
      ('reception desk', 'hotel', 'Suite', 'Lobby'),
      ('till counter', 'city', 'Street', 'Shop'),
      ('bar counter', 'hotel', 'Suite', 'Bar'),
      ('kitchen worktop', 'hotel', 'Suite', 'Kitchen'),
      ('dining table', 'city', 'Street', 'Cafe'),
      ('long table', 'hotel', 'Suite', 'Kitchen'),
    ]) {
      for (final col in <int>[0, 1, 2, 3]) {
        final c = parseCase(_board(kind, setting, top, room, col));
        final g = GridGeometry(
          c.grids.first,
          const Size(400, 400),
          numbers: false,
        );
        final objects = BoardObjects(c, g, art, wallShare: 0.09, dpr: 3);
        final cell = c.grids.first.cellAt[3][col];
        final group = objects.groups[cell];
        if (group == null) continue;
        final l = objects.layout(group);
        if (l == null) continue;
        tables++;
        final laid = <ui.Image>[for (final (image, _) in l.tops) image];
        if (laid.length > 1) laidSome++;
        expect(
          laid.toSet().length,
          laid.length,
          reason: '$kind in the $room at column ${col + 1}',
        );
      }
    }
    expect(tables, greaterThan(0));
    expect(laidSome, greaterThan(0), reason: 'no table carried two tops');
  });
}
