// The perches (owner, 2026-12-13 morning, on the phone: "Bird lands on top
// of square not on top of object itself. Should define bird landing point
// coordinates on objects. An object can have several bird landing points,
// for example a tree can allow bird to land in it in several places"):
// assets/art/perches.json, lib/widgets/perches.dart.
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_life.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/perches.dart';

void main() {
  test('the perches read from their file; a period drawing takes the shared '
      "drawing's points; what does not read is left out", () {
    final p = Perches.read(
      jsonEncode(<String, Object?>{
        'kinds': <String, Object?>{
          'tree': <String, Object?>{
            'objects/tree': <Object?>[
              <int>[10, 4],
              <int>[30, 2],
              'junk',
            ],
          },
          'bad': 3,
        },
      }),
    );
    expect(p.has('tree'), isTrue);
    expect(p.has('bad'), isFalse);
    expect(p.of('tree', 'objects/tree'), <Offset>[
      const Offset(10, 4),
      const Offset(30, 2),
    ]);
    expect(p.of('tree', 'vintage/objects/tree'), hasLength(2));
    expect(p.of('tree', 'objects/tree_2'), isEmpty);
    expect(p.of('bench', 'objects/bench'), isEmpty);
    expect(Perches.read('{}').kinds, isEmpty);
  });

  test('every drawing of the file is in the art, every point on it, and a '
      'tree has several', () {
    final data = jsonDecode(
      File('assets/art/perches.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final kinds = data['kinds'] as Map<String, dynamic>;
    expect(kinds.keys, containsAll(<String>['tree', 'garden bench', 'fence']));
    for (final MapEntry(key: kind, value: drawings) in kinds.entries) {
      for (final MapEntry(key: key, value: points)
          in (drawings as Map<String, dynamic>).entries) {
        expect(File('assets/art/$key.png').existsSync(), isTrue, reason: key);
        expect((points as List).isNotEmpty, isTrue, reason: key);
        if (kind == 'tree') expect(points.length, greaterThan(2), reason: key);
      }
    }
  });

  testWidgets('a bird landing on an object sits exactly on one of its '
      'perches, inside the board; a kind without perches gets no landing', (
    tester,
  ) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    expect(Perches.source(), same(art.perches));
    var landings = 0;
    for (final text in <String>[
      ...casePacks['tutorial']!.take(120),
      ...casePacks['easy']!.take(60),
    ]) {
      final c = parseCase(text);
      final g = GridGeometry(c.grids.first, const Size(400, 400));
      final things = BoardObjects(c, g, art, wallShare: boardWallShare);
      final finder = perchFinder(c, things, art.perches, art.keyOf);
      final plan = LifePlan.of(c, 0, WeatherPlan.of(c, Mode.detective));
      final board = g
          .rectOf(0, 0)
          .expandToInclude(
            g.rectOf(c.grids.first.rows - 1, c.grids.first.cols - 1),
          );
      var checked = 0;
      for (final (n, (spot, from, to)) in plan.visits.indexed) {
        if (checked >= 6) break;
        if (!perchingCritters.contains(spot.kind)) continue;
        final x = c.cells[spot.square];
        if (x.kind < 0) continue;
        final kind = c.kinds[x.kind].name;
        checked++;
        // Only where the kind has perches.
        expect(art.perches.has(kind), isTrue, reason: '${c.id} $kind');
        final points = perchesOn(c, things, art.perches, art.keyOf, x.index);
        final landing = finder(n, spot);
        if (points.isEmpty) {
          expect(landing.skip, isTrue);
          continue;
        }
        // Settled, half-way through its visit.
        final mid = (from + to) / 2;
        final frames = critterFrames(
          LifePlan(<(LifeSpot, double, double)>[(spot, from, to)]),
          mid,
          art.drawing,
          (_, _) => false,
          null,
          (_, s) => finder(n, s),
        );
        expect(frames, hasLength(1), reason: '${c.id} $kind');
        final at = frames.single.$2;
        final rect = g.rectOf(x.row, x.col);
        final foot = rect.topLeft + at.foot * (g.cell / gridArt);
        expect(
          points.any((Offset p) => (p - foot).distance < 1e-6),
          isTrue,
          reason: '${c.id} $kind at $foot, perches $points',
        );
        expect(board.contains(foot), isTrue, reason: '${c.id} $kind');
        landings++;
      }
    }
    expect(landings, greaterThan(5));
    // A kind with no perch: no landing there.
    final c = parseCase(casePacks['tutorial']!.first);
    final g = GridGeometry(c.grids.first, const Size(400, 400));
    final things = BoardObjects(c, g, art, wallShare: boardWallShare);
    final finder = perchFinder(c, things, Perches.none(), art.keyOf);
    final object = c.cells.firstWhere((Cell x) => x.kind >= 0);
    final landing = finder(0, (
      kind: Critter.sparrow,
      square: object.index,
      area: object.area,
    ));
    expect(landing.skip, isTrue);
    // On the ground: its own way.
    final free = c.cells.firstWhere((Cell x) => x.kind < 0);
    expect(
      finder(0, (
        kind: Critter.sparrow,
        square: free.index,
        area: free.area,
      )).at,
      isNull,
    );
  });
}
