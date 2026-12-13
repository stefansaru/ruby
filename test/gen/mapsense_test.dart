// The owner's rulings of 2026-12-02 on the map viewers' report
// (output/campaign_2026-12-02/viewer_1.md to viewer_3.md): a footbridge
// crosses water (GEN-053), an outdoor room reaches the open air (GEN-054), a
// room of water has four squares (GEN-055), objects of one kind can be
// counted (GEN-056), a grid's name agrees with its rooms (GEN-057). Each
// check on hand-made cases, and on scenes the generator draws. The packs
// are swept in test/data/packs_test.dart.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// The area lines of the forest areas [rows] use: `C` the Clearing, `K`
/// the Cabin, `L` the Lake, `D` the Path (a case lists no area without a
/// square).
String forestAreas(String rows) => <String>[
  for (final (code, name) in const <(String, String)>[
    ('C', 'Clearing'), ('K', 'Cabin'), ('L', 'Lake'), ('D', 'Path'), //
  ])
    if (RegExp('(^|\\s)$code').hasMatch(rows)) 'area $code $name',
].join('\n');

/// A forest of three rows: row 1 as given (a footbridge `Lj1` on the Lake
/// between the Clearing `C` and the Path `D`, the Cabin `K` indoors), the
/// Lake below, the Cabin along the bottom.
String bridge(String row1, {String row2 = 'C.. C.. L.. L.. L.. D..'}) =>
    '''
case test-bridge
title The Long Bridge
setting forest
${forestAreas('$row1\n$row2\nK..')}
kind j sit footbridge
grid Forest 3 6
$row1
$row2
K.. K.. K.. K.. K.. K..
person A Anna f
person B Ben m
silent V Vera f
clue A is in C
clue B is row 3
solution A=1:1:1 B=1:3:4 V=1:2:2
''';

/// A forest of four by four: [rows] are its squares, `C` the Clearing
/// (outdoors), `K` the Cabin, `L` the Lake; Vera and Anna in the middle.
String forest(List<String> rows, {String kinds = ''}) =>
    '''
case test-room
title The Shut Room
setting forest
${forestAreas(rows.join('\n'))}
$kinds
grid Forest 4 4
${rows.join('\n')}
person A Anna f
person B Ben m
person E Eli m
silent V Vera f
clue A is in C
clue B is row 1
clue E is row 4
solution A=1:3:3 B=1:1:1 E=1:4:4 V=1:2:2
''';

void main() {
  group('GEN-053 a footbridge crosses water', () {
    test('GEN-053 from land to land: only footbridges, and none on a dry '
        'Path', () {
      expect(bridgeKinds, <String>{'footbridge'});
      for (final s in allSettings) {
        for (final k in s.kinds.where(
          (KindSpec k) => bridgeKinds.contains(k.name),
        )) {
          for (final a in s.areas.where((AreaSpec a) => a.allows(k))) {
            expect(waterRooms, contains(a.name), reason: '${s.id} ${a.name}');
          }
        }
      }
      // Lying across or down; a corner is no bridge.
      bool landAt(int r, int k) => k == 0 || k == 4 || r == 0 || r == 4;
      expect(spansWater(<(int, int)>[(2, 1), (2, 2), (2, 3)], landAt), isTrue);
      expect(spansWater(<(int, int)>[(1, 2), (2, 2), (3, 2)], landAt), isTrue);
      expect(spansWater(<(int, int)>[(2, 1), (2, 2)], landAt), isFalse);
      expect(spansWater(<(int, int)>[(1, 1), (2, 1), (2, 2)], landAt), isFalse);
    });

    test('GEN-053 the honest check refuses a footbridge that does not reach '
        'land at both ends', () {
      // Clearing, three squares of the Lake, the Path: bank to bank.
      final good = bridge('C.. C.. Lj1 Lj1 Lj1 D..');
      expect(looseBridge(parseCase(good)), isNull);
      // Ending at the grid's outline.
      final edge = bridge(
        'C.. C.. L.. Lj1 Lj1 Lj1',
        row2: 'C.. C.. L.. L.. L.. L..',
      );
      expect(
        looseBridge(parseCase(edge)),
        'the footbridge at D1 does not reach land at both ends',
      );
      expect(checkShipped(edge, Tier.tutorial), contains('reach land'));
      // Ending in more water.
      final wet = bridge(
        'C.. Lj1 Lj1 Lj1 L.. D..',
        row2: 'C.. C.. L.. L.. L.. D..',
      );
      expect(looseBridge(parseCase(wet)), contains('reach land'));
      // Ending against the wall of a room indoors.
      final wall = bridge(
        'C.. C.. Lj1 Lj1 Lj1 K..',
        row2: 'C.. C.. L.. L.. L.. K..',
      );
      expect(looseBridge(parseCase(wall)), contains('reach land'));
      // Standing on dry ground.
      final dry = bridge(
        'C.. C.. Dj1 Dj1 Dj1 D..',
        row2: 'C.. C.. L.. L.. L.. L..',
      );
      expect(
        looseBridge(parseCase(dry)),
        'the footbridge at C1 is not over water',
      );
    });
  });

  group('GEN-054 GEN-055 the rooms', () {
    test('GEN-054 an outdoor room shut in by rooms indoors is refused; one '
        'reaching the outline, itself or through another, is not', () {
      final shut = forest(<String>[
        'K.. K.. K.. K..',
        'K.. C.. C.. K..',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ]);
      expect(
        shutOutdoors(parseCase(shut)),
        'the Clearing is shut in by rooms indoors',
      );
      expect(checkShipped(shut, Tier.tutorial), contains('shut in'));
      final open = forest(<String>[
        'K.. C.. K.. K..',
        'K.. C.. C.. K..',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ]);
      expect(shutOutdoors(parseCase(open)), isNull);
      // The Clearing reaches the outline through the Lake, outdoors too.
      final through = forest(<String>[
        'K.. L.. L.. L..',
        'K.. C.. C.. L..',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ]);
      expect(shutOutdoors(parseCase(through)), isNull);
    });

    test('GEN-055 a room of water has four squares or more', () {
      expect(waterRoomMin, 4);
      final puddle = forest(<String>[
        'K.. C.. L.. L..',
        'K.. C.. C.. L..',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ]);
      expect(smallWater(parseCase(puddle)), 'the Lake is 3 squares of water');
      expect(checkShipped(puddle, Tier.tutorial), contains('squares of water'));
      final lake = forest(<String>[
        'K.. C.. L.. L..',
        'K.. C.. C.. L..',
        'K.. C.. C.. L..',
        'K.. K.. K.. K..',
      ]);
      expect(smallWater(parseCase(lake)), isNull);
      // The floor of the place decides: the Camp's Field is grass, the
      // Farm's soil, and neither is water.
      expect(floorOf('Field'), 'soil');
      expect(floorOf('Field', 'camp'), 'grass');
      expect(floorOf('Field', 'farm'), 'soil');
      expect(floorOf('Lake', 'camp'), 'water');
    });
  });

  group('GEN-056 objects of one kind are counted at a glance', () {
    test('GEN-056 a third of a kind in a room is refused', () {
      const rows = <String>[
        'Kc. C.. Kc. K..',
        'K.. C.. C.. Kc.',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ];
      final three = forest(rows, kinds: 'kind c sit stool');
      expect(kindsPerRoom, 2);
      expect(crowdedKind(parseCase(three)), 'the Cabin holds 3 of the stool');
      expect(checkShipped(three, Tier.tutorial), contains('holds 3'));
      // Two are fine, and so are two touching one-square objects: their
      // two drawings tell them apart (APP-UX-013).
      final two = forest(<String>[
        'Kc. C.. Kc. Kc.',
        'K.. C.. C.. K..',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ], kinds: 'kind c sit stool');
      expect(crowdedKind(parseCase(two)), 'the Cabin holds 3 of the stool');
      final pair = forest(<String>[
        'K.. C.. Kc. Kc.',
        'K.. C.. C.. K..',
        'K.. C.. C.. K..',
        'K.. K.. K.. K..',
      ], kinds: 'kind c sit stool');
      expect(crowdedKind(parseCase(pair)), isNull);
    });

    test('GEN-056 two long objects of one kind never touch, in one room or '
        'across a wall', () {
      final touching = forest(<String>[
        'K.. C.. Kw1 Kw1',
        'K.. C.. C.. Kw2',
        'K.. C.. C.. Kw2',
        'K.. K.. K.. K..',
      ], kinds: 'kind w block wardrobe');
      expect(
        crowdedKind(parseCase(touching)),
        'two of the wardrobe touch at D1',
      );
      final apart = forest(<String>[
        'K.. C.. Kw1 Kw1',
        'K.. C.. C.. K..',
        'Kw2 C.. C.. K..',
        'Kw2 K.. K.. K..',
      ], kinds: 'kind w block wardrobe');
      expect(crowdedKind(parseCase(apart)), isNull);
    });
  });

  group('GEN-057 a grid name agrees with its rooms', () {
    test('GEN-057 the places that name their grids say where each room may '
        'be', () {
      for (final s in allSettings) {
        for (final a in s.areas) {
          if (a.grid != null) {
            expect(a.grid, inInclusiveRange(0, 1), reason: '${s.id} ${a.name}');
          }
          if (a.namesGrid) {
            expect(a.grid, isNotNull, reason: '${s.id} ${a.name}');
          }
        }
        // Each grid of two can be filled from what it may hold: three
        // rooms each on the four by four grids of the packs.
        for (var g = 0; g < 2; g++) {
          final may = s.areas.where(
            (AreaSpec a) => a.grid == null || a.grid == g,
          );
          // But in a place whose rooms of that grid wait for their
          // drawings (GEN-064: the Cat Cafe upstairs, the Rooftops' Roofs):
          // it gives its turn at two grids to the next place (GEN-061,
          // `holdsShape`) until they come.
          expect(
            may.length,
            greaterThanOrEqualTo(s.awaitedAreas.isEmpty ? 3 : 2),
            reason: '${s.id} $g',
          );
        }
      }
      AreaSpec spec(String place, String area) =>
          findSetting(place)!.areas.firstWhere((AreaSpec a) => a.name == area);
      // Downstairs and Upstairs, the decks of a ship, the floors of a
      // hotel; the Stable's grids are named after two of its rooms.
      expect(spec('home', 'Kitchen').grid, 0);
      expect(spec('home', 'Garden').grid, 0);
      expect(spec('home', 'Bedroom').grid, 1);
      expect(spec('cabin', 'Porch').grid, 0);
      expect(spec('cabin', 'Snowy Yard').grid, 0);
      expect(spec('cabin', 'Pantry').grid, 0);
      expect(spec('ship', 'Hold').grid, 1);
      expect(spec('hotel', 'Pool').grid, 0);
      expect(spec('stable', 'Stalls').namesGrid, isTrue);
      expect(spec('stable', 'Paddock').namesGrid, isTrue);
      expect(findSetting('stable')!.gridNames, <String>['Stalls', 'Paddock']);
    });

    test('GEN-057 the honest check refuses a room on the wrong grid and a '
        'grid without the room it is named after', () {
      String stable(String grid1, String grid2) =>
          '''
case test-grids
title The Lost Bell
setting stable
lost bell
area A Stalls
area B Hay Loft
area C Paddock
area D Pine Wood
grid Stalls 2 2
$grid1
grid Paddock 2 2
$grid2
person S Santa m
person M Mrs_Claus f
person T Tinsel m
silent ? Bell m
clue S is row 1
clue M is row 1
clue T is row 2
solution S=1:1:1 M=2:1:2 T=2:2:1 ?=1:2:2
''';
      final right = stable('A.. A..\nB.. A..', 'C.. C..\nD.. D..');
      expect(misplacedGrid(parseCase(right)), isNull);
      final swapped = stable('C.. C..\nB.. C..', 'A.. A..\nD.. D..');
      expect(
        misplacedGrid(parseCase(swapped)),
        'the Stalls is on the grid Paddock',
      );
      // The grid named Paddock with no Paddock on it: the Pine Wood fills it.
      final noPaddock = stable(
        'A.. A..\nB.. A..',
        'D.. D..\nD.. D..',
      ).replaceFirst('area C Paddock\n', '');
      expect(
        misplacedGrid(parseCase(noPaddock)),
        'the grid Paddock has no Paddock',
      );
      // A place the game does not know is refused by name.
      expect(
        misplacedGrid(
          parseCase(right.replaceFirst('setting stable', 'setting nowhere')),
        ),
        'unknown setting nowhere',
      );
      // One grid has nothing to agree with.
      expect(
        misplacedGrid(
          parseCase(
            forest(<String>[
              'K.. C.. K.. K..',
              'K.. C.. C.. K..',
              'K.. C.. C.. K..',
              'K.. K.. K.. K..',
            ]),
          ),
        ),
        isNull,
      );
    });
  });

  test('GEN-035 the extras of a made case, counted as statements, never make '
      'it harder for the logic solver', () {
    var checked = 0;
    for (var seed = 0; seed < 12; seed++) {
      final out = generateCase(randomConfig(Tier.hard, seed));
      final c = out.result;
      if (c == null || c.extras.isEmpty) continue;
      checked++;
      final more = c.copyWith(
        clues: <Clue>[...c.clues, ...c.extras],
        extras: const <Clue>[],
      );
      expect(
        solveLogic(more).hardest.index,
        lessThanOrEqualTo(solveLogic(c).hardest.index),
        reason: c.id,
      );
    }
    expect(checked, greaterThan(5));
  });

  test('GEN-053 GEN-054 GEN-055 GEN-056 GEN-057 every scene the generator '
      'draws keeps the rules, in every place, on one grid or two', () {
    var bridges = 0;
    var outdoors = 0;
    void sweep(SettingDef s, List<(int, int)> grids, int seeds) {
      for (var seed = 0; seed < seeds; seed++) {
        final scene = drawScene(
          GenConfig(
            id: 'test-001',
            tier: Tier.hard,
            setting: s.id,
            grids: grids,
            seed: seed,
            lost: s.christmas ? 'star' : null,
          ),
          Random(seed),
        );
        if (scene == null) continue;
        final why =
            looseBridge(scene) ??
            shutOutdoors(scene) ??
            smallWater(scene) ??
            crowdedKind(scene) ??
            misplacedGrid(scene) ??
            dryPier(scene);
        expect(why, isNull, reason: '${s.id} $grids seed $seed');
        for (final x in scene.cells) {
          if (x.kind >= 0 && bridgeKinds.contains(scene.kinds[x.kind].name)) {
            bridges++;
          }
        }
        if (scene.areas.any(
          (AreaDef a) =>
              !s.areas.firstWhere((AreaSpec x) => x.name == a.name).indoor,
        )) {
          outdoors++;
        }
      }
    }

    for (final s in <SettingDef>[...settings, ...christmasSettings]) {
      sweep(s, <(int, int)>[(7, 7)], 6);
      sweep(s, <(int, int)>[(4, 4), (4, 4)], 6);
    }
    // Sixty draws each since 2026-12-05: the furniture groups (GEN-072)
    // draw more, and the thirty draws of before met no footbridge, which
    // is rare (GEN-053).
    for (final id in <String>['forest', 'farm', 'camp', 'park', 'stable']) {
      sweep(findSetting(id)!, <(int, int)>[(10, 10)], 60);
    }
    // Since the plans of 2026-12-11 the ponds of the Park, the Forest and
    // the Stable are rectangles a footbridge cannot cross; the Farm keeps
    // about one in eighty scenes with one, so it is swept further.
    sweep(findSetting('farm')!, <(int, int)>[(10, 10)], 240);
    // The rules leave footbridges and outdoor rooms in the scenes.
    expect(bridges, greaterThan(0));
    expect(outdoors, greaterThan(50));
  });
}
