// A pier touches water (GEN-051; owner, 2026-12-02): a room named Pier,
// Jetty, Boat House, Dock or Quay shares a wall with a water room on its
// own grid. The packs are swept in test/data/packs_test.dart.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// A beach of three by three: the Pier at the top left, the rest Sand
/// unless [row3] says otherwise.
String beach({
  String row2 = 'P.. S.. S..',
  String row3 = 'S.. S.. S..',
  String more = '',
}) =>
    '''
case test-pier
title The Wet Pier
setting beach
area P Pier
area S Sand
$more
grid Beach 3 3
P.. P.. S..
$row2
$row3
person A Anna f
person B Ben m
victim V Vera f
clue A is in P
clue B is row 3
solution A=1:2:1 B=1:3:3 V=1:1:2
''';

void main() {
  test("GEN-051 the rooms at the water's edge and the rooms of water are "
      'every such name in every place', () {
    expect(
      pierRooms,
      containsAll(<String>['Pier', 'Jetty', 'Boat House', 'Dock', 'Quay']),
    );
    final edge = RegExp(
      r'\b(pier|jetty|boat house|dock|quay)\b',
      caseSensitive: false,
    );
    for (final s in allSettings) {
      for (final a in s.areas) {
        if (edge.hasMatch(a.name)) {
          expect(pierRooms, contains(a.name), reason: '${s.id} ${a.name}');
        }
        // Every room drawn as water is water.
        if (floorOf(a.name) == 'water') {
          expect(waterRooms, contains(a.name), reason: '${s.id} ${a.name}');
        }
      }
    }
    // A yard for sleighs, not a dock on water; a rink is ice, not water.
    expect(pierRooms, isNot(contains('Loading Bay')));
    expect(waterRooms, isNot(contains('Ice Rink')));
    expect(pierRooms.intersection(waterRooms), isEmpty);
    // The Beach's Pier has the Sea, the Frozen Lake's Jetty and Boat House
    // the Open Ice.
    Set<String> rooms(String id) =>
        findSetting(id)!.areas.map((AreaSpec a) => a.name).toSet();
    expect(rooms('beach'), containsAll(<String>['Pier', 'Sea']));
    expect(
      rooms('frozenlake'),
      containsAll(<String>['Jetty', 'Boat House', 'Open Ice']),
    );
  });

  test('GEN-051 the honest check refuses a pier away from the water, or '
      'beside it at one square, and takes one beside it at two', () {
    final dry = beach();
    expect(dryPier(parseCase(dry)), 'the Pier touches no water');
    expect(checkShipped(dry, Tier.tutorial), 'the Pier touches no water');
    // The Sea at the bottom left, under the Pier's square at row 2: one
    // square beside the water is not enough since the evening of
    // 2026-12-02 (a Pier of twenty squares met the Sea at one).
    final one = beach(row3: 'W.. S.. S..', more: 'area W Sea');
    expect(pierWetSquares, 2);
    expect(
      dryPier(parseCase(one)),
      'the Pier meets the water at 1 square only',
    );
    // The Sea beside two of its squares.
    final wet = beach(
      row2: 'P.. W.. S..',
      row3: 'W.. W.. S..',
      more: 'area W Sea',
    );
    expect(dryPier(parseCase(wet)), isNull);
    // The Sea at the bottom right, beside no square of the Pier.
    final apart = beach(row3: 'S.. S.. W..', more: 'area W Sea');
    expect(dryPier(parseCase(apart)), 'the Pier touches no water');
    // A room beside it that is not water does not count.
    final dunes = beach(row3: 'W.. S.. S..', more: 'area W Dunes');
    expect(dryPier(parseCase(dunes)), 'the Pier touches no water');
  });

  test('GEN-051 every drawn scene with a pier has it beside water, on one '
      'grid or two', () {
    var piers = 0;
    void sweep(String setting, List<(int, int)> grids, {String? lost}) {
      for (var seed = 0; seed < 40; seed++) {
        final scene = drawScene(
          GenConfig(
            id: 'test-001',
            tier: Tier.hard,
            setting: setting,
            grids: grids,
            seed: seed,
            lost: lost,
          ),
          Random(seed),
        );
        if (scene == null) continue;
        expect(dryPier(scene), isNull, reason: '$setting $grids seed $seed');
        if (scene.areas.any((a) => pierRooms.contains(a.name))) piers++;
      }
    }

    for (final side in <int>[4, 6, 8, 10]) {
      sweep('beach', <(int, int)>[(side, side)]);
      sweep('frozenlake', <(int, int)>[(side, side)], lost: 'star');
    }
    sweep('beach', <(int, int)>[(4, 4), (4, 4)]);
    // The rule leaves the Pier in the scenes, beside its water.
    expect(piers, greaterThan(40));
  });
}
