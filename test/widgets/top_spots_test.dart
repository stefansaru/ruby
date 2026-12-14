// The tops' placement points on the counters and tables (owner, 2026-12-13,
// on the disputed 44, of the toy counter: "should define placement points
// for additional objects on these counters"): assets/art/top_spots.json
// (tool/make_top_spots.py), lib/widgets/top_spots.dart, and the toy counter
// drawn blank with its teddies as tops.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/table_tops.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/top_spots.dart';

/// The Toy Shop with a toy counter lying across row 2, columns 2 and 3,
/// or standing down column 2, rows 2 and 3, over the Snowy Park.
String _toyShop({required bool standing}) =>
    '''
case test-toy-spots
setting wintertown
area A Toy Shop
area B Snowy Park
kind t block toy counter
grid Town 5 5
A.. A.. A.. A.. A..
${standing ? 'A.. At1 A.. A.. A..' : 'A.. At1 At1 A.. A..'}
${standing ? 'A.. At1 A.. A.. A..' : 'A.. A.. A.. A.. A..'}
B.. B.. B.. B.. B..
B.. B.. B.. B.. B..
person P Pia f
person Q Quin m
person R Rosa f
silent V Val m
solution P=1:1:1 Q=1:4:2 R=1:5:3 V=1:2:4
''';

void main() {
  test('APP-UX-038 the spots file reads, and a bad one reads as none', () {
    final spots = readTopSpots(
      File('assets/art/top_spots.json').readAsStringSync(),
    );
    expect(spots, isNotEmpty);
    expect(readTopSpots('not json'), isEmpty);
    expect(readTopSpots('{"drawings": {"a": [[1], "x", [2, 3]]}}'), {
      'a': <Offset>[const Offset(2, 3)],
    });
    expect(readTopSpots('[]'), isEmpty);
  });

  test('APP-UX-038 spotFor takes the free point nearest the middle of the '
      'part, inside it, or none', () {
    const spots = <Offset>[
      Offset(0.15, 0.5),
      Offset(0.3, 0.5),
      Offset(0.8, 0.5),
    ];
    expect(spotFor(spots, 0, 0.5, alongX: true), const Offset(0.3, 0.5));
    expect(
      spotFor(spots, 0, 0.5, alongX: true, taken: {const Offset(0.3, 0.5)}),
      const Offset(0.15, 0.5),
    );
    expect(spotFor(spots, 0.5, 1, alongX: true), const Offset(0.8, 0.5));
    expect(spotFor(spots, 0.4, 0.7, alongX: true), isNull);
    expect(spotFor(spots, 0, 1, alongX: false), const Offset(0.15, 0.5));
  });

  test('APP-UX-038 every blank table drawing has its spots: on the drawing, '
      'on an opaque pixel, one at least a square, never two within a '
      "top's half width along it", () {
    final data = jsonDecode(
      File('assets/art/top_spots.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final drawings = data['drawings'] as Map<String, dynamic>;
    final blanks = <String>[
      for (final f in Directory('assets/art').listSync(recursive: true))
        if (f is File && f.path.endsWith('_blank.png'))
          f.path
              .replaceAll(r'\', '/')
              .replaceFirst('assets/art/', '')
              .replaceFirst(RegExp(r'\.png$'), ''),
    ];
    expect(blanks.length, greaterThan(80));
    for (final key in blanks) {
      expect(drawings, contains(key), reason: key);
      final points = drawings[key] as List<dynamic>;
      expect(points, isNotEmpty, reason: key);
    }
    // The toy counter, the first the owner named, among them.
    for (final way in <String>['h1', 'h2', 'v1', 'v2']) {
      expect(drawings, contains('wide/toy_counter_${way}_blank'));
      expect(
        (drawings['wide/toy_counter_${way}_blank'] as List<dynamic>).length,
        greaterThanOrEqualTo(2),
      );
    }
  });

  testWidgets('APP-UX-038 the spots stand on the surface of their drawing; the '
      "toy counter's teddies stand on its spots, never two on one", (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    // Each spot on an opaque pixel of its drawing.
    final spots = readTopSpots(
      File('assets/art/top_spots.json').readAsStringSync(),
    );
    for (final MapEntry(key: key, value: points) in spots.entries) {
      final image = art.drawing(key);
      expect(image, isNotNull, reason: key);
      final bytes = (await tester.runAsync(
        () => image!.toByteData(format: ui.ImageByteFormat.rawStraightRgba),
      ))!;
      for (final p in points) {
        final x = p.dx.toInt();
        final y = p.dy.toInt();
        expect(
          x >= 0 && y >= 0 && x < image!.width && y < image.height,
          isTrue,
          reason: '$key $p',
        );
        expect(
          bytes.getUint8((y * image!.width + x) * 4 + 3),
          greaterThanOrEqualTo(128),
          reason: '$key $p floats',
        );
      }
      // Never two within 12 art pixels of each other.
      for (var i = 0; i < points.length; i++) {
        for (var j = i + 1; j < points.length; j++) {
          expect(
            (points[i] - points[j]).distance,
            greaterThanOrEqualTo(12),
            reason: '$key ${points[i]} ${points[j]}',
          );
        }
      }
    }
    expect(tableKinds, contains('toy counter'));
    expect(kindTops['toy counter'], <String>['teddy_bear', 'teddy_bear_2']);
    expect(art.top('teddy_bear'), isNotNull);
    expect(art.top('teddy_bear_2'), isNotNull);
    const dpr = 3.0;
    for (final standing in <bool>[false, true]) {
      final c = parseCase(_toyShop(standing: standing));
      final g = GridGeometry(
        c.grids.first,
        const Size(400, 400),
        numbers: false,
      );
      final objects = BoardObjects(c, g, art, wallShare: 0.09, dpr: dpr);
      final group = objects.groups[c.grids.first.cellAt[1][1]]!;
      final l = objects.layout(group)!;
      expect(l.tops, hasLength(2), reason: 'standing $standing');
      // Two different teddies.
      expect(l.tops[0].$1, isNot(l.tops[1].$1));
      final own = art.topSpots(l.image)!;
      expect(own.length, greaterThanOrEqualTo(2));
      // Each teddy's foot (the bottom middle of what it shows) on one of the
      // drawing's spots, as the board shows it; two different spots.
      final feet = <Offset>[];
      for (final (top, at) in l.tops) {
        final body = art.figureBox(top)!;
        feet.add(
          Offset(
            at.left + body.center.dx * at.width,
            at.top + body.bottom * at.height,
          ),
        );
      }
      final onBoard = <Offset>[
        for (final s in own)
          Offset(
            l.box.left + s.dx * l.box.width,
            l.box.top + s.dy * l.box.height,
          ),
      ];
      final used = <int>{};
      final near = g.cell / 64 * 1.5 + 1;
      for (final f in feet) {
        // Within an art pixel and the device pixel snap across; down its
        // spot's line, a top whose head would rise past the top of the
        // counter's squares is stepped towards its front edge (the counters
        // fill their squares since 2026-12-14, fill_footprints.py), never up.
        var best = -1;
        var gap = double.infinity;
        for (final (i, s) in onBoard.indexed) {
          final dy = f.dy - s.dy;
          if ((s.dx - f.dx).abs() >= near) continue;
          if (dy <= -near || dy >= g.cell * 0.3) continue;
          if (dy.abs() < gap) {
            gap = dy.abs();
            best = i;
          }
        }
        expect(best, isNot(-1), reason: 'standing $standing: $f');
        expect(used.add(best), isTrue, reason: 'two teddies on one spot');
      }
    }
  });

  test('APP-UX-038 no top stands on a sink or a hob of a kitchen counter '
      '(owner, 2026-12-14, R26-7)', () {
    final data = jsonDecode(
      File('assets/art/top_spots.json').readAsStringSync(),
    ) as Map<String, Object?>;
    final drawings = data['drawings']! as Map<String, Object?>;
    // Sinks and hobs, in the drawing's art pixels, seen on the drawing.
    const taken = <String, List<Rect>>{
      'kitchen_corner_counter_ne1': <Rect>[Rect.fromLTRB(8, 56, 60, 94)],
      'kitchen_corner_counter_ne2': <Rect>[Rect.fromLTRB(8, 56, 60, 94)],
      'kitchen_corner_counter_nw1': <Rect>[Rect.fromLTRB(68, 56, 120, 94)],
      'kitchen_corner_counter_nw2': <Rect>[Rect.fromLTRB(68, 56, 120, 94)],
      'kitchen_worktop_h1': <Rect>[
        Rect.fromLTRB(8, 4, 50, 30),
        Rect.fromLTRB(78, 4, 118, 30),
      ],
      'kitchen_worktop_h2': <Rect>[Rect.fromLTRB(4, 0, 44, 22)],
    };
    for (final MapEntry(:key, :value) in taken.entries) {
      final spots = drawings['wide/${key}_blank']! as List<Object?>;
      expect(spots, isNotEmpty, reason: key);
      for (final spot in spots) {
        final at = spot! as List<Object?>;
        final p = Offset(
          (at[0]! as num).toDouble(),
          (at[1]! as num).toDouble(),
        );
        for (final r in value) {
          expect(r.contains(p), isFalse, reason: '$key $p');
        }
      }
    }
  });
}
