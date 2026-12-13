// The decor hills, the bicycle's lift and the redrawn rowing boat (owner,
// 2026-12-12, input/9.jpeg, 10.jpeg, 11.jpeg; docs/ArtStyle.md 22).
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart' show allSettings, floorOf;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_decor.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';

/// A beach: a hills area of nine squares with a dune in it, a bicycle and a
/// stool on the sand beside it.
const String _beach = '''
case test-decor-hills
setting beach
area D Dunes
area S Sand
kind y block dune
kind b block bicycle
kind c sit stool
grid Beach 4 4
D.. D.. Dy1 Sb1
D.. D.. D.. S..
D.. D.. D.. S..
S.. S.. Sc1 S..
person A Anna f
person B Ben m
person C Cara f
silent D Dan m
solution A=1:1:1 B=1:2:4 C=1:4:3 D=1:3:2
''';

/// Every case of the packs whose board has a hills area.
List<CaseDef> _hillCases() => <CaseDef>[
  for (final pack in <List<String>>[
    ...casePacks.values,
    christmasPackCases,
    catPackCases,
  ])
    for (final text in pack)
      if (decorHillAreas.keys.any((String a) => text.contains(' $a\n')))
        parseCase(text),
];

void main() {
  test('APP-UX-038 decor hills lie only on free squares of their hills area, '
      'never overlapping, the same every time', () {
    final cases = <CaseDef>[parseCase(_beach), ..._hillCases()];
    expect(cases.length, greaterThan(20));
    var hills = 0;
    final sizes = <(int, int)>{};
    for (final c in cases) {
      for (var g = 0; g < c.grids.length; g++) {
        final laid = decorHills(c, g);
        // Deterministic: the same case, the same hills.
        expect(
          <String>[for (final h in laid) '${h.row}:${h.col}:${h.key}'],
          <String>[
            for (final h in decorHills(c, g)) '${h.row}:${h.col}:${h.key}',
          ],
        );
        final grid = c.grids[g];
        final seen = <(int, int)>{};
        for (final h in laid) {
          hills++;
          sizes.add((h.across, h.down));
          final areas = <int>{};
          for (final (r, k) in h.squares) {
            expect(r < grid.rows && k < grid.cols, isTrue, reason: c.id);
            final cell = c.cells[grid.cellAt[r][k]];
            expect(cell.kind, -1, reason: '${c.id}: a hill under an object');
            expect(
              decorHillAreas[c.areas[cell.area].name],
              h.ground,
              reason: c.id,
            );
            areas.add(cell.area);
            expect(seen.add((r, k)), isTrue, reason: '${c.id}: overlap');
          }
          expect(areas, hasLength(1), reason: '${c.id}: across two areas');
          expect(
            h.variant,
            inInclusiveRange(
              1,
              decorHillVariants[h.ground]![(h.across, h.down)]!,
            ),
          );
        }
      }
    }
    expect(hills, greaterThan(50));
    // All three sizes are drawn somewhere.
    expect(sizes, <(int, int)>{(1, 1), (2, 1), (1, 2)});
  });

  test('APP-UX-038 no decor drawing shows a clue kind of its place: the '
      'beach gets beach things, the desert desert things, no shore has sand '
      '(owner, 2026-12-13)', () {
    // Every place with a decor area, and its kinds.
    var places = 0;
    for (final MapEntry(key: area, value: ground) in decorHillAreas.entries) {
      for (final s in allSettings) {
        if (!s.areas.any((a) => a.name == area)) continue;
        places++;
        // The decor's ground is the area's floor.
        expect(
          floorOf(area, s.id),
          decorGroundFloor[ground],
          reason: '${s.id} $area',
        );
        final kinds = <String>{for (final k in s.kinds) k.name.toLowerCase()};
        for (final MapEntry(key: size, value: drawings)
            in decorShows[ground]!.entries) {
          for (final (v, shows) in drawings.indexed) {
            for (final thing in shows) {
              final t = thing.toLowerCase();
              for (final kind in kinds) {
                // "seashells" is not "shell", "sand mound" is not "dune":
                // the words themselves, and each inside the other.
                final clash =
                    t == kind ||
                    RegExp('\\b${RegExp.escape(kind)}s?\\b').hasMatch(t) ||
                    RegExp('\\b${RegExp.escape(t)}s?\\b').hasMatch(kind);
                expect(
                  clash,
                  isFalse,
                  reason:
                      '${s.id}: decor $ground ${size.$1}x${size.$2} '
                      'v${v + 1} shows "$thing", a kind of the place',
                );
              }
            }
          }
        }
      }
    }
    // The beach and the desert (the Sledge Hill has none since 2026-12-13).
    expect(places, greaterThanOrEqualTo(2));
    // The desert gets nothing of a beach, the beach nothing of a desert.
    const beachThings = <String>{
      'seashell',
      'seashells',
      'starfish',
      'sand castle',
      'toy bucket',
      'toy spade',
      'flip-flops',
    };
    const desertThings = <String>{'tumbleweed', 'lizard tracks', 'cactus'};
    final desert = {
      for (final d in decorShows['desert']!.values) ...d.expand((l) => l),
    };
    final beach = {
      for (final d in decorShows['beach']!.values) ...d.expand((l) => l),
    };
    expect(desert.intersection(beachThings), isEmpty);
    expect(beach.intersection(desertThings), isEmpty);
    expect(beach.intersection(beachThings), isNotEmpty);
    // No decor on a shore, a lake or anything of water.
    for (final area in decorHillAreas.keys) {
      expect(area, isNot(matches(RegExp('Shore|Lake|Pond|Beach'))));
    }
  });

  test(
    'APP-UX-038 every decor thing is small and flat, one a person may '
    'stand on; no mound, no driftwood, no tumbleweed (owner, 2026-12-13)',
    () {
      for (final MapEntry(key: ground, value: sizes) in decorShows.entries) {
        for (final MapEntry(key: size, value: drawings) in sizes.entries) {
          for (final (v, shows) in drawings.indexed) {
            expect(shows, isNotEmpty);
            for (final thing in shows) {
              expect(
                decorFlatThings,
                contains(thing),
                reason: '$ground ${size.$1}x${size.$2} v${v + 1}: "$thing"',
              );
            }
          }
        }
      }
      for (final never in <String>[
        'sand mound',
        'driftwood',
        'log',
        'rock',
        'fence',
        'tumbleweed',
        'dry twig',
        'sand castle',
      ]) {
        expect(decorFlatThings, isNot(contains(never)));
      }
      // Both areas with decor lie on the dunes' rippled drawing.
      expect(decorFloorDrawing.keys.toSet(), decorHillAreas.keys.toSet());
    },
  );

  test('APP-UX-038 the hand-made beach: hills only on its eight free Dunes '
      'squares, some left bare', () {
    final c = parseCase(_beach);
    final covered = <(int, int)>{
      for (final h in decorHills(c, 0)) ...h.squares,
    };
    expect(covered, isNotEmpty);
    expect(covered.contains((0, 2)), isFalse); // the dune
    for (final (r, k) in covered) {
      expect(r < 3 && k < 3, isTrue);
    }
  });

  testWidgets('APP-UX-038 every decor hill drawing is there, inside its '
      'squares; no cactus on the beach; the rowing boat lying across fits one '
      'row, its oars within its two squares', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    for (final MapEntry(key: ground, value: sizes)
        in decorHillVariants.entries) {
      for (final MapEntry(key: size, value: n) in sizes.entries) {
        for (var v = 1; v <= n; v++) {
          final key = 'decor/hills_${ground}_${size.$1}x${size.$2}_$v';
          final im = art.drawing(key);
          expect(im, isNotNull, reason: key);
          expect(im!.width, 64 * size.$1, reason: key);
          expect(im.height, 64 * size.$2, reason: key);
        }
      }
    }
    // The dunes' rippled floor is laid in the Hills, light enough for heads
    // (APP-AST-004: mean brightness over 115), and the Sand keeps its own.
    final dunes = art.floor('Dunes', 'beach')!;
    expect(identical(dunes, art.drawing('floors/dunes')), isTrue);
    expect(
      identical(art.floor('Sand', 'beach'), art.drawing('floors/sand')),
      isTrue,
    );
    final floorBytes = (await tester.runAsync(
      () => dunes.toByteData(format: ui.ImageByteFormat.rawRgba),
    ))!;
    var luma = 0.0;
    for (var i = 0; i < floorBytes.lengthInBytes; i += 4) {
      luma +=
          0.299 * floorBytes.getUint8(i) +
          0.587 * floorBytes.getUint8(i + 1) +
          0.114 * floorBytes.getUint8(i + 2);
    }
    expect(luma / (floorBytes.lengthInBytes / 4), greaterThan(115));
    // The beach's dune no longer has a cactus: no strong green in it (its
    // beach grass, since 2026-12-13, is olive).
    for (final name in <String>['dune', 'dune_2']) {
      final im = art.drawing('objects/$name')!;
      final bytes = (await tester.runAsync(
        () => im.toByteData(format: ui.ImageByteFormat.rawRgba),
      ))!;
      var green = 0;
      for (var i = 0; i < bytes.lengthInBytes; i += 4) {
        final r = bytes.getUint8(i);
        final gr = bytes.getUint8(i + 1);
        final b = bytes.getUint8(i + 2);
        if (bytes.getUint8(i + 3) > 128 && gr > r + 30 && gr > b + 30) green++;
      }
      expect(green, 0, reason: name);
    }
    for (final name in <String>['boat', 'boat_h1', 'boat_h2']) {
      final im = art.drawing('wide/$name')!;
      expect((im.width, im.height), (128, 64), reason: name);
    }
    for (final name in <String>['boat_v1', 'boat_v2']) {
      final im = art.drawing('wide/$name')!;
      expect((im.width, im.height), (64, 128), reason: name);
    }
  });

  testWidgets('APP-UX-038 the bicycle stands a tenth of a square above its '
      "square's bottom edge; the stool on it", (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final c = parseCase(_beach);
    const dpr = 3.0;
    final g = GridGeometry(c.grids.first, const Size(400, 400), numbers: false);
    final objects = BoardObjects(c, g, art, wallShare: 0.09, dpr: dpr);
    ObjectLayout at(int row, int col) =>
        objects.layout(objects.groups[c.grids.first.cellAt[row][col]]!)!;
    expect(kindLift['bicycle'], 0.10);
    final bike = at(0, 3);
    final square = g.rectOf(0, 3);
    expect(bike.box.bottom, closeTo(square.bottom - 0.10 * g.cell, 1));
    final stool = at(3, 2);
    expect(stool.box.bottom, closeTo(g.rectOf(3, 2).bottom, 1));
  });
}
