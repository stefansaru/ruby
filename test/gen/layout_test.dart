// A place lays out its areas by a plan (GEN-089): the open-air growth is
// the old loop, square by square, and a plan not built yet draws no scene.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/layout.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_layout.dart';
import 'package:ruby/gen/gen_scene.dart';

void main() {
  test('GEN-089 every place names its plan; tonight every one in a pack '
      'still grows in the open air', () {
    for (final s in allSettings) {
      expect(s.layout, isA<Layout>(), reason: s.id);
    }
    // The packs are drawn by the data's plans alone: a slot forces none.
    final cfg = GenConfig(
      id: 'plan-001',
      tier: Tier.easy,
      setting: 'home',
      grids: const <(int, int)>[(5, 5)],
      seed: 3,
    );
    expect(cfg.layout, isNull);
    expect(cfg.copyWith(seed: 4).layout, isNull);
  });

  test('GEN-089 growBlobs fills every square the grid has from the seeds, '
      'one square a turn, and tells a split grid apart', () {
    List<List<int>> seeded() => <List<int>>[
      <int>[0, -1, -1, -1],
      <int>[-1, -1, -1, -1],
      <int>[-1, -1, -1, 1],
    ];
    final has = List<List<bool>>.generate(3, (_) => List<bool>.filled(4, true));
    final a = seeded();
    expect(
      growBlobs(areaOf: a, has: has, count: 12, filled: 2, rnd: Random(7)),
      isTrue,
    );
    expect(a.expand((row) => row).where((x) => x < 0), isEmpty);
    expect(a.expand((row) => row).toSet(), <int>{0, 1});
    // The same seed, the same scene (GEN-004).
    final b = seeded();
    growBlobs(areaOf: b, has: has, count: 12, filled: 2, rnd: Random(7));
    expect(b, a);
    // A grid cut in two: the far square touches no area, so no growth
    // reaches it.
    final cut = <List<int>>[
      <int>[0, -1, -1],
    ];
    final split = <List<bool>>[
      <bool>[true, false, true],
    ];
    expect(
      growBlobs(areaOf: cut, has: split, count: 2, filled: 1, rnd: Random(1)),
      isFalse,
    );
  });

  test("GEN-089 a plan forced on a slot is drawn by instead of the place's "
      'own; a plan not built yet draws no scene', () {
    // The house plan draws (GEN-090), here forced with another spine than
    // the place's own plan names.
    final house = GenConfig(
      id: 'plan-004',
      tier: Tier.easy,
      setting: 'home',
      grids: const <(int, int)>[(6, 6)],
      seed: 5,
      layout: const House(spine: 'Kitchen'),
    );
    expect(
      Iterable<int>.generate(20).map((s) => drawScene(house, Random(s))),
      contains(isNotNull),
    );
    for (final layout in const <Layout>[
      StationLayout(),
      Waterside(water: 'Canal'),
    ]) {
      final cfg = GenConfig(
        id: 'plan-002',
        tier: Tier.easy,
        setting: 'home',
        grids: const <(int, int)>[(5, 5)],
        seed: 5,
        layout: layout,
      );
      expect(cfg.layout, same(layout));
      expect(drawScene(cfg, Random(5)), isNull, reason: '$layout');
    }
    // The place's own plan draws (a single draw may be refused by the
    // size rules; one of a few seeds is a scene).
    final cfg = GenConfig(
      id: 'plan-003',
      tier: Tier.easy,
      setting: 'home',
      grids: const <(int, int)>[(5, 5)],
      seed: 5,
    );
    expect(
      Iterable<int>.generate(20).map((s) => drawScene(cfg, Random(s))),
      contains(isNotNull),
    );
  });
}
