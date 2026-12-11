import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/data/title_words.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/openings.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_clues.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

GenConfig config({
  Tier tier = Tier.easy,
  List<(int, int)> grids = const <(int, int)>[(5, 5)],
  int seed = 11,
  bool irregular = false,
  bool liar = false,
  bool noTouch = false,
  bool traits = false,
  String setting = 'home',
  int attempts = 1000,
  String? lost,
}) => GenConfig(
  lost: lost,
  id: 'test-001',
  tier: tier,
  setting: setting,
  grids: grids,
  seed: seed,
  irregular: irregular,
  liar: liar,
  noTouch: noTouch,
  traits: traits,
  attempts: attempts,
);

void main() {
  test('GEN-016 the same config gives the same case', () {
    for (final tier in <Tier>[Tier.easy, Tier.normal]) {
      final a = generateCase(config(tier: tier, grids: <(int, int)>[(6, 6)]));
      final b = generateCase(config(tier: tier, grids: <(int, int)>[(6, 6)]));
      expect(a.result, isNotNull);
      expect(writeCase(a.result!), writeCase(b.result!));
      expect(a.draws, b.draws);
      final other = generateCase(
        config(tier: tier, grids: <(int, int)>[(6, 6)], seed: 12),
      );
      expect(writeCase(other.result!), isNot(writeCase(a.result!)));
    }
  });

  group('GEN-017 a config that makes no sense is refused by field', () {
    Matcher refuses(String field) => throwsA(
      isA<ArgumentError>().having((ArgumentError e) => e.name, 'name', field),
    );
    test('setting, grids, attempts, liar', () {
      expect(() => config(setting: 'moon'), refuses('setting'));
      expect(() => config(grids: <(int, int)>[]), refuses('grids'));
      expect(() => config(grids: <(int, int)>[(2, 5)]), refuses('grids'));
      expect(() => config(grids: <(int, int)>[(16, 16)]), refuses('grids'));
      expect(
        () => config(grids: <(int, int)>[(4, 4), (4, 4), (4, 4)]),
        refuses('grids'),
      );
      expect(() => config(attempts: 0), refuses('attempts'));
      expect(() => config(liar: true), refuses('liar'));
      expect(
        () => GenConfig(
          id: '',
          tier: Tier.easy,
          setting: 'home',
          grids: <(int, int)>[(5, 5)],
          seed: 1,
        ),
        refuses('id'),
      );
    });
  });

  test('GEN-018 the funnel narrows gate by gate and ends in one case', () {
    final out = generateCase(
      config(tier: Tier.normal, grids: <(int, int)>[(6, 6)]),
    );
    expect(out.result, isNotNull);
    final counts = <int>[for (final g in Gate.values) out.funnel[g]!];
    for (var i = 1; i < counts.length; i++) {
      expect(
        counts[i],
        lessThanOrEqualTo(counts[i - 1]),
        reason: Gate.values[i].name,
      );
    }
    expect(counts.last, 1);
    expect(counts.first, lessThanOrEqualTo(out.draws));
  });

  test('GEN-025 an accepted case mixes its kinds of statement', () {
    for (final tier in <Tier>[Tier.easy, Tier.normal, Tier.hard]) {
      for (var seed = 11; seed < 15; seed++) {
        final out = generateCase(
          config(tier: tier, grids: <(int, int)>[(6, 6)], seed: seed),
        );
        final families = out.families;
        final clues = out.result!.clues;
        expect(families, hasLength(clues.length));
        // The relative families are one kind of statement.
        final kinds = <Family>{for (final f in families) f.sort};
        expect(
          kinds.length,
          greaterThanOrEqualTo(tier.index >= Tier.normal.index ? 3 : 2),
        );
        for (final k in kinds) {
          final share = families.where((Family x) => x.sort == k).length;
          expect(share * 10, lessThanOrEqualTo(families.length * 6));
        }
        // What the family says of a statement, the statement says itself.
        for (var i = 0; i < clues.length; i++) {
          expect(isRelative(clues[i]), families[i].relative);
        }
        expect(
          clues.where(isRelative).length,
          lessThanOrEqualTo(relativeCap(clues.length)),
        );
        // The extra statements of a suspect add one relative at most.
        final c = out.result!;
        for (var p = 0; p < c.people.length; p++) {
          final extra = c.extras.where((Clue x) => x.subject == p);
          expect(extra.where(isRelative).length, lessThanOrEqualTo(1));
        }
      }
    }
  });

  test('GEN-025 a third of the statements, rounded up, may be relative', () {
    expect(
      <int>[for (var n = 1; n <= 7; n++) relativeCap(n)],
      <int>[
        1, 1, 1, 2, 2, 2, 3, //
      ],
    );
    expect(Family.offset.sort, Family.direction.sort);
    expect(Family.area.sort, Family.area);
    // A case told mostly by other people's rows and columns is refused.
    final c = generateCase(
      config(tier: Tier.normal, grids: <(int, int)>[(6, 6)]),
    ).result!;
    final more = <Clue>[
      for (final x in listCandidates(c, c.solution!, Tier.normal))
        if (x.family == Family.direction &&
            !c.clues.any(
              (Clue y) => clueNotation(c, y) == clueNotation(c, x.clue),
            ))
          x.clue,
    ];
    // No two people make the same statement (GEN-063), so only those that
    // say what nobody else says.
    final added = <Clue>[];
    for (final x in more) {
      if (added.length == c.clues.length) break;
      if (sameStatement(c, <Clue>[...c.clues, ...added, x]) == null) {
        added.add(x);
      }
    }
    final crowded = c.copyWith(
      clues: <Clue>[...c.clues, ...added],
      extras: const <Clue>[],
    );
    expect(
      checkShipped(writeCase(crowded), Tier.normal),
      contains('more than a third'),
    );
  });

  test('GEN-044 a door joins a building and never opens onto water', () {
    var doors = 0;
    // The places that wait for their drawings have no titles yet, so no
    // scene; the rule itself knows nothing of the place.
    for (final s in allSettings.where((SettingDef s) => s.titles.isNotEmpty)) {
      final byName = <String, AreaSpec>{for (final a in s.areas) a.name: a};
      for (var seed = 0; seed < 12; seed++) {
        final scene = drawScene(
          config(setting: s.id, grids: <(int, int)>[(7, 7)], seed: seed),
          Random(seed),
        );
        if (scene == null) continue;
        expect(misplacedDoor(scene), isNull, reason: '${s.id} seed $seed');
        for (final o in scene.openings) {
          if (!o.isDoor) continue;
          doors++;
          final a = byName[scene.areas[scene.cells[o.cell].area].name]!;
          final other = scene.neighbor(o.cell, o.side);
          final b = byName[scene.areas[scene.cells[other].area].name]!;
          expect(a.indoor || b.indoor, isTrue, reason: '${a.name} ${b.name}');
          expect(floorOf(a.name), isNot('water'));
          expect(floorOf(b.name), isNot('water'));
        }
      }
    }
    expect(doors, greaterThan(50));
    final beach = findSetting('beach')!;
    AreaSpec area(String name) =>
        beach.areas.firstWhere((AreaSpec a) => a.name == name);
    expect(doorFits(area('Rocks'), area('Sea')), isFalse);
    expect(doorFits(area('Cafe'), area('Sea')), isFalse);
    expect(doorFits(area('Sand'), area('Dunes')), isFalse);
    expect(doorFits(area('Cafe'), area('Sand')), isTrue);
    expect(doorFits(area('Sand'), area('Cafe')), isTrue);
  });

  test('GEN-044 a door between two outdoor areas is refused', () {
    for (var seed = 0; ; seed++) {
      final scene = drawScene(
        config(setting: 'beach', grids: <(int, int)>[(7, 7)], seed: seed),
        Random(seed),
      );
      if (scene == null) continue;
      final beach = findSetting('beach')!;
      bool outdoor(int cell) => !beach.areas
          .firstWhere(
            (AreaSpec a) => a.name == scene.areas[scene.cells[cell].area].name,
          )
          .indoor;
      for (final cell in scene.cells) {
        for (final side in Side.values) {
          final other = scene.neighbor(cell.index, side);
          if (other < 0 || scene.cells[other].area == cell.area) continue;
          if (!outdoor(cell.index) || !outdoor(other)) continue;
          final odd = scene.copyWith(
            openings: <Opening>[Opening(cell.index, side, isDoor: true)],
          );
          expect(misplacedDoor(odd), contains('joins no building'));
          expect(
            checkShipped(writeCase(odd), Tier.easy),
            contains('joins no building'),
          );
          return;
        }
      }
    }
  });

  test('GEN-045 GEN-046 a landmark stands once in an area, and a long or '
      'cornered object lies whole inside one', () {
    final shapes = <Shape, int>{};
    // A name with two shapes: how often it came out in each.
    final bent = <(String, Shape), int>{};
    var landmarks = 0;
    for (final s in allSettings.where((SettingDef s) => s.titles.isNotEmpty)) {
      for (var seed = 0; seed < 30; seed++) {
        final scene = drawScene(
          config(setting: s.id, grids: <(int, int)>[(8, 8)], seed: seed),
          Random(seed),
        );
        if (scene == null) continue;
        expect(misshapenObject(scene), isNull, reason: '${s.id} seed $seed');
        final seen = <(int, String)>{};
        for (final group in objectsOf(scene)) {
          final first = scene.cells[group.first];
          final spec = s.kinds.firstWhere(
            (KindSpec k) => k.name == scene.kinds[first.kind].name,
          );
          // The shape it has here: one of the shapes of its name.
          final shape = group.length == 3
              ? (inLine(scene, group) ? Shape.three : Shape.ell)
              : (group.length == 2 ? Shape.two : Shape.one);
          expect(spec.shapes, contains(shape), reason: spec.name);
          shapes[shape] = (shapes[shape] ?? 0) + 1;
          if (spec.also != null) {
            bent[(spec.name, shape)] = (bent[(spec.name, shape)] ?? 0) + 1;
          }
          if (!spec.once) continue;
          landmarks++;
          expect(
            seen.add((first.area, spec.name)),
            isTrue,
            reason: 'two of the ${spec.name} in ${s.id} seed $seed',
          );
        }
      }
    }
    // Every shape is drawn, and often.
    for (final shape in Shape.values) {
      expect(shapes[shape] ?? 0, greaterThan(10), reason: shape.name);
    }
    expect(landmarks, greaterThan(50));
    // One name, one meaning and one set of shapes, wherever it stands
    // (GEN-046 as amended on 2026-12-01).
    final shapesOf = <String, String>{};
    final sitOf = <String, bool>{};
    for (final s in allSettings) {
      for (final k in s.kinds) {
        final mine = k.shapes.map((Shape x) => x.name).join(',');
        expect(shapesOf.putIfAbsent(k.name, () => mine), mine, reason: k.name);
        expect(sitOf.putIfAbsent(k.name, () => k.sit), k.sit, reason: k.name);
        // A second shape is another shape, and of a long object.
        if (k.also != null) {
          expect(k.also, isNot(k.shape), reason: k.name);
          expect(k.wide && k.also != Shape.one, isTrue, reason: k.name);
        }
      }
    }
    // A hedge covers two squares in a line or three round a corner;
    // nothing else has two shapes. A fence runs straight, and only across
    // (GEN-046 as amended on 2026-12-03; owner: "Hedge instead"): until
    // then it turned corners too. The bookcase lies only across since
    // 2026-12-11 (owner: "Never stand it").
    expect(objectShapes('fence'), <Shape>[Shape.three]);
    expect(acrossOnly, <String>{'fence', 'bookcase'});
    expect(objectShapes('hedge'), <Shape>[Shape.two, Shape.ell]);
    expect(
      <String>{
        for (final s in allSettings)
          for (final k in s.kinds)
            if (k.also != null) k.name,
      },
      <String>{'hedge'},
    );
    expect(objectSquareCounts('fence'), <int>[3]);
    expect(objectSquareCounts('hedge'), <int>[2, 3]);
    expect(objectSquareCounts('stool'), <int>[1]);
    expect(objectSquareCounts('bed'), <int>[2]);
    expect(objectSquares('hedge'), 3);
    expect(objectSquares('no such thing'), 1);
    // Both shapes of both are drawn (a corner hedge 5 times in these
    // scenes since the rooms changed on 2026-12-02; 6 or more before).
    for (final name in <String>['hedge']) {
      for (final shape in objectShapes(name)) {
        expect(
          bent[(name, shape)] ?? 0,
          greaterThan(2),
          reason: '$name $shape',
        );
      }
    }
  });

  test('GEN-046 a fence is accepted straight, a hedge straight and round a '
      'corner, and in no other shape', () {
    String scene(String rows) =>
        '''
case x
title X
setting home
area G Garden
area H Hall
kind j block fence
kind h block hedge
kind r sit round rug
grid Home 4 4
$rows
person A Anna f
silent V Vera f
clue A is in G
solution A=1:1:1 V=1:2:4
''';
    String? wrong(String garden) => misshapenObject(
      parseCase(scene('$garden\nH.. H.. H.. H..\nH.. H.. H.. H..')),
    );
    expect(wrong('G.. Gj1 Gj1 Gj1\nG.. G.. G.. G..'), isNull);
    // Round a corner: a hedge's shape, and since 2026-12-03 no longer a
    // fence's (GEN-046 as amended: "Hedge instead").
    expect(wrong('G.. Gj1 Gj1 G..\nG.. Gj1 G.. G..'), contains('wrong shape'));
    expect(wrong('G.. Gj1 Gj1 G..\nG.. G.. Gj1 G..'), contains('wrong shape'));
    expect(
      wrong('G.. Gj1 Gj1 G..\nG.. G.. G.. G..'),
      contains('covers 2 squares, not 3'),
    );
    expect(wrong('G.. Gh1 Gh1 G..\nG.. G.. G.. G..'), isNull);
    expect(wrong('G.. Gh1 Gh1 G..\nG.. Gh1 G.. G..'), isNull);
    // Three in a line is a fence's shape, not a hedge's.
    expect(wrong('G.. Gh1 Gh1 Gh1\nG.. G.. G.. G..'), contains('wrong shape'));
    expect(
      wrong('G.. Gh. G.. G..\nG.. G.. G.. G..'),
      contains('covers 1 squares, not 2 or 3'),
    );
  });

  test('GEN-048 the must kinds of an area are among its kinds, and the rooms '
      'the owner named ask for their thing', () {
    Set<String> must(String setting, String area) {
      final s = findSetting(setting)!;
      final a = s.areas.firstWhere((AreaSpec a) => a.name == area);
      return <String>{
        for (final k in s.kinds)
          if (a.needs(k)) k.name,
      };
    }

    Set<String> kinds(String setting, String area) {
      final s = findSetting(setting)!;
      final a = s.areas.firstWhere((AreaSpec a) => a.name == area);
      return <String>{
        for (final k in s.kinds)
          if (a.allows(k)) k.name,
      };
    }

    var asking = 0;
    var areas = 0;
    for (final s in <SettingDef>[
      ...settings,
      ...catPlaces,
      ...christmasSettings,
    ]) {
      for (final a in s.areas) {
        areas++;
        if (a.must.isNotEmpty) asking++;
        expect(
          a.must.split('').toSet(),
          hasLength(a.must.length),
          reason: '${s.id} ${a.name}: a code twice',
        );
        for (final code in a.must.split('')) {
          expect(a.kinds, contains(code), reason: '${s.id} ${a.name}');
        }
      }
    }
    // The room audit of 2026-12-01: 66 of the 102 rooms asked for
    // something; the Bank no longer does since its counter went to the
    // food rooms the same evening (input/problem21), so 65; and 66 again
    // since the evening of 2026-12-02, when it came to show the service
    // counter, drawn lying by then.
    // The places of 2026-12-02 (GEN-061): 97 rooms more in the packs of the
    // three modes (the cats' own seven places and eight Christmas places),
    // 59 of them asking for their thing.
    // The Cat Cafe's Nap Room joined on 2026-12-03 with its cat bed, which
    // it asks for (GEN-064), and that evening the Play Room (its cat tree)
    // and the Roofs (the chimney).
    // The two Sleepers, which asked for their bed, ask for their bunk
    // berths since the afternoon of 2026-12-03.
    // Six streams since 2026-12-11 (GEN-094), each asking for its plank
    // bridge. Twenty-three more on 2026-12-11, the rooms of the Steam
    // Train, the Ocean Liner and the Grand Hotel (GEN-095), copies of their
    // bases'.
    expect(areas, 242);
    // The Ship's Bridge (its wheel) and the Stable's Tack Room (its saddle
    // rack) ask since their drawings came (input/new26, 2026-12-05).
    // Eight more since the night of 2026-12-10: the four outdoor areas of
    // each train (GEN-092), each with a must. Six more on 2026-12-11: the
    // streams and their plank bridges (GEN-094). Twenty more with the three
    // Vintage places (2026-12-11), as their bases ask.
    expect(asking, 164);
    // The report: a "Pines" that held only a berry bush.
    expect(must('forest', 'Pines'), <String>{'pine tree'});
    expect(kinds('forest', 'Pines'), isNot(contains('bush')));
    expect(kinds('forest', 'Pines'), isNot(contains('tree')));
    expect(must('stable', 'Pine Wood'), <String>{'pine tree'});
    expect(must('park', 'Rose Garden'), <String>{'flower bush'});
    expect(kinds('park', 'Rose Garden'), isNot(contains('bush')));
    expect(must('farm', 'Orchard'), <String>{'apple tree'});
    expect(must('beach', 'Dunes'), <String>{'dune'});
    expect(must('workshop', 'Paint Room'), <String>{'paint pot'});
    expect(must('home', 'Bedroom'), <String>{'bed'});
    expect(must('hotel', 'Suite'), <String>{'bed'});
    expect(must('hotel', 'Attic'), <String>{'bed'});
    expect(must('park', 'Playground'), <String>{'swing', 'slide', 'seesaw'});
    // A room whose floor or plain name says enough asks for nothing.
    expect(must('home', 'Hall'), isEmpty);
    expect(must('forest', 'Lake'), isEmpty);
    // The Pool is water from wall to wall: only what floats or stands in it.
    // The ladder lay flat on the water; it left on 2026-12-02 ("Only where
    // work is done"); the lane rope, drawn floating, came on the evening
    // of 2026-12-02 (input/new14).
    expect(kinds('hotel', 'Pool'), <String>{
      'air mattress', 'diving board', 'swim ring', 'beach ball', //
      'lane rope', //
    });
    // No leafy summer tree in the snow.
    for (final s in christmasSettings) {
      expect(s.kinds.map((KindSpec k) => k.name), isNot(contains('tree')));
    }
    // A pine, a leafy tree and the decorated one are three things.
    expect(objectShapes('pine tree'), <Shape>[Shape.one]);
    expect(objectShapes('tree'), <Shape>[Shape.one]);
    expect(objectShapes('fir tree'), <Shape>[Shape.one]);
    expect(landmarks, contains('fir tree'));
    expect(landmarks, isNot(contains('pine tree')));
    expect(objectShapes('big rock'), <Shape>[Shape.two]);
  });

  test('GEN-048 every drawn scene shows, in each area that asks for it, one '
      'of its must kinds, and a landmark among them once', () {
    var scenes = 0;
    var asked = 0;
    var none = 0;
    final shown = <String>{};
    for (final s in <SettingDef>[...settings, ...christmasSettings]) {
      for (final side in <int>[4, 5, 8, 10]) {
        for (var seed = 0; seed < 25; seed++) {
          final scene = drawScene(
            config(
              setting: s.id,
              grids: <(int, int)>[(side, side)],
              seed: seed,
              lost: s.christmas ? 'star' : null,
            ),
            Random(seed),
          );
          if (scene == null) {
            none++;
            continue;
          }
          scenes++;
          final reason = '${s.id} $side seed $seed';
          expect(bareRoom(scene), isNull, reason: reason);
          expect(misshapenObject(scene), isNull, reason: reason);
          expect(misplacedObject(scene), isNull, reason: reason);
          final objects = objectsOf(scene);
          for (var a = 0; a < scene.areas.length; a++) {
            final spec = s.areas.firstWhere(
              (AreaSpec x) => x.name == scene.areas[a].name,
            );
            if (spec.must.isEmpty) continue;
            asked++;
            final mine = <String>[
              for (final group in objects)
                if (scene.cells[group.first].area == a)
                  scene.kinds[scene.cells[group.first].kind].name,
            ];
            final wanted = <String>{
              for (final k in s.kinds)
                if (spec.needs(k)) k.name,
            };
            final has = mine.where(wanted.contains).toList();
            expect(has, isNotEmpty, reason: '$reason ${spec.name}');
            shown.addAll(has.map((String n) => '${s.id}/${spec.name}/$n'));
            for (final name in has.toSet().where(landmarks.contains)) {
              expect(
                has.where((String n) => n == name),
                hasLength(1),
                reason: '$reason ${spec.name}: $name',
              );
            }
          }
        }
      }
    }
    expect(scenes, greaterThan(800));
    expect(asked, greaterThan(2000));
    // A scene with a room too small for its thing is drawn again; that is
    // not most scenes. Since 2026-12-02 the winter places of Christmas
    // (GEN-061) are drawn again more often: the Frozen Lake has two rooms
    // that must touch its water (GEN-051), and is drawn about one time in
    // six.
    expect(none, lessThan(scenes * 3 ~/ 2));
    // Long and one-square must kinds both keep their chance.
    expect(shown, contains('home/Living Room/corner sofa'));
    expect(shown, contains('home/Living Room/two-seat sofa'));
    expect(shown, contains('park/Playground/swing'));
    expect(shown, contains('park/Playground/slide'));
    expect(shown, contains('city/Street/street lamp'));
    expect(shown, contains('city/Street/bus'));
    expect(shown, contains('forest/Pines/pine tree'));
  });

  test('GEN-048 a room that shows none of what it must have is refused', () {
    String text(String pines) =>
        '''
case x
title X
setting forest
area P Pines
area C Clearing
kind e block pine tree
kind l sit log
grid Forest 4 4
$pines
P.. P.. P.. P..
C.. C.. C.. C..
C.. C.. C.. C..
person A Anna f
silent V Vera f
clue A is on l
solution A=1:1:2 V=1:2:4
''';
    final bare = text('P.. Pl. P.. P..');
    expect(bareRoom(parseCase(bare)), contains('Pines shows none'));
    expect(bareRoom(parseCase(bare)), contains('pine tree'));
    expect(checkShipped(bare, Tier.tutorial), contains('Pines shows none'));
    expect(bareRoom(parseCase(text('P.. Pl. P.. Pe.'))), isNull);
    // An area that asks for nothing may be empty.
    expect(parseCase(bare).areas[1].name, 'Clearing');
  });

  test('GEN-049 someone on a hay bale is never said to be beside, see or '
      'have in her line a hay bale, as on the farm of problem 20', () {
    // input/problem20: two hay bales on touching squares of column 4, Cora
    // on the lower one, "beside a hay bale" true only through the other.
    String text(String clue) =>
        '''
case x
title X
setting farm
area F Field
area Y Yard
kind h sit hay bale
grid Farm 4 4
F.. F.. F.. Fh.
F.. F.. F.. Fh.
Y.. Y.. Y.. Y..
Y.. Y.. Y.. Y..
person A Anna f
person C Cora f
silent V Vera f
$clue
clue C is row 2
solution A=1:4:1 C=1:2:4 V=1:3:2
''';
    final c = parseCase(text('clue A is in Y'));
    final at = c.solution!;
    const cora = 1;
    const bale = 0;
    expect(c.people[cora].name, 'Cora');
    expect(c.kinds[bale].name, 'hay bale');
    // The engine is right: the other bale is beside her (GEN-047) ...
    final caught = <Clue>[
      const Is(cora, BesideKind(bale)),
      const Is(cora, BesideKind(bale, exactly: 1)),
      const Is(cora, Sees(bale)),
      const OnlyOne(cora, BesideKind(bale)),
    ];
    // On a bale she has no bale in her column since 2026-12-03 (GEN-066:
    // "not on it"), and the statement is still not made.
    const column = Is(cora, LineHas(bale, row: false));
    expect(column.holds(c, at), isFalse);
    expect(besideOwnKind(c, at, column), isTrue);
    for (final clue in caught) {
      expect(clue.holds(c, at), isTrue, reason: clueNotation(c, clue));
      // ... and the statement is not made.
      expect(besideOwnKind(c, at, clue), isTrue, reason: clueNotation(c, clue));
    }
    // Caught whether or not it is true: the liar's statement as well.
    for (final clue in <Clue>[
      const AllOthers(0, BesideKind(bale)),
      const Group(Selector.gender(Gender.female), BesideKind(bale)),
      const Negated(Is(cora, Sees(bale))),
    ]) {
      expect(besideOwnKind(c, at, clue), isTrue, reason: '${clue.runtimeType}');
    }
    // What is not caught: what is not so, and anyone not on a bale.
    for (final clue in <Clue>[
      const Is(cora, Not(BesideKind(bale))),
      const Is(cora, Not(Sees(bale))),
      const Is(cora, OnKind(bale)),
      const Is(cora, InRow(1)),
      const Is(0, BesideKind(bale)),
      const Count(BesideKind(bale), 1),
    ]) {
      expect(
        besideOwnKind(c, at, clue),
        isFalse,
        reason: clueNotation(c, clue),
      );
    }
    // Moved off the bale, the same statement is fair.
    final beside = c.cells
        .firstWhere((Cell x) => x.row == c.cells[at[cora]].row && x.col == 2)
        .index;
    expect(c.cells[beside].kind, -1);
    expect(const Is(cora, BesideKind(bale)).test.test(c, beside), isTrue);
    expect(
      besideOwnKind(c, <int>[
        at[0],
        beside,
        at[2],
      ], const Is(cora, BesideKind(bale))),
      isFalse,
    );
    // The clue choice never lists it, and the honest check refuses it.
    final listed = listCandidates(c, at, Tier.hard);
    expect(listed, isNotEmpty);
    expect(
      listed.where((Candidate x) => besideOwnKind(c, at, x.clue)),
      isEmpty,
    );
    expect(
      listed.map((Candidate x) => clueNotation(c, x.clue)),
      isNot(contains('C is beside h')),
    );
    expect(
      checkShipped(text('clue C is beside h'), Tier.tutorial),
      contains('said of someone on that kind of object'),
    );
    expect(
      checkShipped(text('clue C is beside h'), Tier.tutorial),
      contains('C is beside h'),
    );
  });

  test('GEN-046 every area of the places in the packs lists three long or '
      'cornered objects, and every kind has a code of its own', () {
    // A capital letter too since 2026-12-11 (TODO 337: the lamps of the
    // five places whose 36 letters and digits were all taken).
    final code = RegExp(r'^[a-zA-Z0-9]$');
    final sit = <String, bool>{};
    for (final s in allSettings) {
      final codes = <String>{};
      for (final k in s.kinds) {
        expect(code.hasMatch(k.code), isTrue, reason: '${s.id}: ${k.code}');
        expect(codes.add(k.code), isTrue, reason: '${s.id}: ${k.code} twice');
        // One name is to be on, or blocks, wherever it stands.
        expect(sit.putIfAbsent(k.name, () => k.sit), k.sit, reason: k.name);
        // Nothing is listed that no area has (or a room that waits for
        // its drawing, GEN-064: the Cat Cafe's cat tunnel is in the Play
        // Room).
        expect(
          <AreaSpec>[
            ...s.areas,
            ...s.awaitedAreas,
          ].any((AreaSpec a) => a.allows(k)),
          isTrue,
          reason: '${s.id}: ${k.name}',
        );
      }
      // A digit only where the letters have run out, the kinds that wait
      // for their drawings counted (GEN-064).
      if (s.kinds.length + s.awaited.length <= 26) {
        expect(codes.every((String c) => c.compareTo('a') >= 0), isTrue);
      }
      for (final a in s.areas) {
        expect(
          a.kinds.split('').toSet(),
          hasLength(a.kinds.length),
          reason: '${s.id} ${a.name}: a code twice',
        );
        expect(codes, containsAll(a.kinds.split('')), reason: a.name);
      }
    }
    // The places of the packs of the three modes (GEN-061): the twelve of
    // Detective, the cats' own seven, the twelve of Christmas; and since
    // 2026-12-11 the three Vintage places (GEN-095).
    final inPacks = <SettingDef>[
      ...settings,
      ...catPlaces,
      ...christmasSettings,
    ];
    expect(inPacks, hasLength(34));
    // Fewer since the evening of 2026-12-02: the new drawings filled most
    // (input/new14), and the night's (docs/Art.md 12.25) the Garages, the
    // Frozen Ponds and the Open Ice; the rinks have one, the snow bank
    // (GEN-058).
    const waitingForLong = <String>{
      // The train rooms without their sofas, beds, rugs and long benches
      // (owner, 2026-12-03, problems 52 and 60), with the paired seats and
      // the bunk berths drawn the same day: two long kinds at most; the
      // Hay Loft and the rinks have three since the feed bin and the
      // toboggan came. The Luggage Car has four since the trunk stack and
      // the mail sacks came (2026-12-04, input/new19).
      'Engine', 'First Class', 'Second Class', 'Sleeper', //
      // The Ship's open decks without the lifeboat (owner, 2026-12-04,
      // problem 79: "Yes, no boat on any deck"): the long bench and the
      // corner bench; the rope and the anchor are one square each. The
      // Deck has the lifeboat again since 2026-12-11 (owner, by multiple
      // choice) and three long kinds; the Bow waits still.
      'Bow', //
    };
    var areas = 0;
    for (final s in inPacks) {
      // One code each, and with the awaited ones (GEN-064) 62 at most:
      // letters of both cases and digits since 2026-12-11 (TODO 337).
      expect(
        s.kinds.length + s.awaited.length,
        lessThanOrEqualTo(62),
        reason: s.id,
      );
      for (final a in s.areas) {
        areas++;
        final long = s.kinds.where((KindSpec k) => a.allows(k) && k.wide);
        // Thirteen rooms keep fewer since the owner had every misfit removed
        // (2026-12-02); they wait for drawings that fit them, listed in
        // test/data/mapping_test.dart. Every room keeps one at least, but
        // a stream, which holds its plank bridges only (GEN-094).
        final stream = a.name == 'Stream' || a.name == 'Frozen Stream';
        expect(
          long.length,
          greaterThanOrEqualTo(
            stream
                ? 0
                : waitingForLong.contains(a.name)
                ? 1
                : 3,
          ),
          reason: '${s.id} ${a.name}',
        );
      }
    }
    // Six streams since 2026-12-11 (GEN-094); twenty-three rooms more the
    // same day with the three Vintage places (GEN-095).
    expect(areas, 242);
    // What the plan marks as a landmark stands once in an area (GEN-045).
    for (final name in <String>[
      'piano', 'pool table', 'bathtub', 'blackboard', 'wagon', 'footbridge',
      'volleyball net', 'diving board', 'slide', 'seesaw', 'bus', //
    ]) {
      expect(landmarks, contains(name));
      expect(sit, contains(name), reason: '$name stands nowhere');
    }
  });

  test('GEN-046 an area is furnished with a long object first and few '
      'kinds, and a small area is not filled by one', () {
    var scenes = 0;
    var withLong = 0;
    for (final s in <SettingDef>[...settings, ...christmasSettings]) {
      for (final side in <int>[4, 5, 8]) {
        for (var seed = 0; seed < 12; seed++) {
          final scene = drawScene(
            config(
              setting: s.id,
              grids: <(int, int)>[(side, side)],
              seed: seed,
              lost: s.christmas ? 'star' : null,
            ),
            Random(seed),
          );
          if (scene == null) continue;
          scenes++;
          final size = <int, int>{};
          for (final x in scene.cells) {
            size[x.area] = (size[x.area] ?? 0) + 1;
          }
          final kinds = <int, Set<int>>{};
          final long = <int, int>{};
          for (final group in objectsOf(scene)) {
            final first = scene.cells[group.first];
            kinds.putIfAbsent(first.area, () => <int>{}).add(first.kind);
            if (group.length == 1) continue;
            long[first.area] = (long[first.area] ?? 0) + 1;
            final reason = '${s.id} $side seed $seed';
            // Two squares from an area of four, three from one of eight.
            expect(
              size[first.area],
              greaterThanOrEqualTo(group.length == 3 ? 8 : 4),
              reason: reason,
            );
          }
          if (long.isNotEmpty) withLong++;
          kinds.forEach((int area, Set<int> mine) {
            // A partner laid with a head of its furniture group (a stool
            // with a table, GEN-072, 2026-12-05) comes beyond the area's
            // few kinds.
            final names = <String>{for (final k in mine) scene.kinds[k].name};
            final partners = <String>{
              for (final head in names)
                ...?furnitureGroups[head]?.where(names.contains),
            };
            final most =
                2 +
                (size[area]! >= 10 ? 1 : 0) +
                (size[area]! >= 20 ? 1 : 0) +
                partners.length;
            expect(mine.length, lessThanOrEqualTo(most));
          });
        }
      }
    }
    // 278 of the 576 draws since 2026-12-02, when Kitchens came to need a
    // corner counter (three squares, so a room of eight) and a Pier water.
    expect(scenes, greaterThan(250));
    // Seen often: the aim is visual variety (owner, 2026-12-01).
    expect(withLong / scenes, greaterThan(0.8));
  });

  test('GEN-045 GEN-046 a second fireplace, half a bed and an object of '
      'four squares are refused', () {
    String scene(String rows) =>
        '''
case x
title X
setting cabin
area P Parlour
area H Hall
kind f block fireplace
kind u sit corner sofa
kind r sit round rug
grid Cabin 4 4
$rows
person A Santa m
silent V Star f
clue A is in P
solution A=1:1:1 V=1:2:3
''';
    CaseDef parse(String rows) => parseCase(scene(rows));
    const hall = 'H.. H.. H.. H..';
    expect(
      misshapenObject(parse('P.. Pf. P.. Pf.\nP.. P.. P.. P..\n$hall\n$hall')),
      contains('two of the fireplace'),
    );
    expect(
      misshapenObject(parse('P.. Pf. P.. P..\nP.. P.. P.. P..\n$hall\n$hall')),
      isNull,
    );
    // A corner sofa is three squares round a corner: not one, not three
    // in a line.
    expect(
      misshapenObject(parse('P.. Pu. P.. P..\nP.. P.. P.. P..\n$hall\n$hall')),
      contains('covers 1 squares'),
    );
    expect(
      misshapenObject(parse('P.. Pu1 Pu1 Pu1\nP.. P.. P.. P..\n$hall\n$hall')),
      contains('wrong shape'),
    );
    expect(
      misshapenObject(parse('P.. Pu1 Pu1 P..\nP.. Pu1 P.. P..\n$hall\n$hall')),
      isNull,
    );
    // No object is larger than three squares: the text itself is refused.
    expect(
      () => parse('P.. Pu1 Pu1 P..\nP.. Pu1 Pu1 P..\n$hall\n$hall'),
      throwsA(isA<CaseFormatException>()),
    );
  });

  test('GEN-018 a slot that cannot be filled says so', () {
    // Tutorial-grade logic on a 9x9 scene does not happen in three draws.
    final out = generateCase(
      config(tier: Tier.tutorial, grids: <(int, int)>[(9, 9)], attempts: 3),
    );
    expect(out.result, isNull);
    expect(out.draws, 3);
    expect(out.funnel[Gate.variety], 0);
  });

  group('scenes', () {
    test('GEN-001 GEN-002 GEN-003 a drawn placement obeys the rules', () {
      for (var seed = 0; seed < 40; seed++) {
        final cfg = config(
          grids: seed.isEven
              ? <(int, int)>[(6, 6)]
              : <(int, int)>[(4, 4), (4, 4)],
          irregular: seed % 3 == 0 && seed.isEven,
          noTouch: seed % 5 == 0 && seed.isEven,
          seed: seed,
        );
        final scene = drawScene(cfg, Random(seed));
        if (scene == null) continue;
        expect(scene.check(scene.solution!), isNull, reason: 'seed $seed');
        expect(scene.people.length, cfg.people);
        expect(scene.people.where((Person p) => p.isSilent), hasLength(1));
        expect(
          scene.people.map((Person p) => p.id).toSet(),
          hasLength(cfg.people),
          reason: 'tokens must differ',
        );
        // A scene on its own parses as a case.
        expect(parseCase(writeCase(scene)).cells.length, scene.cells.length);
      }
    });

    test('GEN-027 a grid that is not square leaves rows or columns empty', () {
      final cfg = config(tier: Tier.hard, grids: <(int, int)>[(6, 8)]);
      expect(cfg.people, 6);
      final out = generateCase(cfg);
      expect(out.result, isNotNull);
      final c = out.result!;
      expect(c.people, hasLength(6));
      expect(describeRules(c), contains('**2** columns stay empty.'));
      final rows = c.solution!.map((int x) => c.cells[x].row).toSet();
      expect(rows, hasLength(6), reason: 'every row holds someone');
    });

    test('irregular grids lose squares at the corners', () {
      CaseDef? scene;
      for (var seed = 0; scene == null; seed++) {
        scene = drawScene(
          config(grids: <(int, int)>[(8, 8)], irregular: true),
          Random(seed),
        );
      }
      expect(scene.cells.length, lessThan(64));
      expect(writeCase(scene), contains('---'));
    });

    test('GEN-033 a title names the find with an adjective that fits it, '
        'and the ten turns of a level give ten titles', () {
      // Owner, 2026-12-03 (problem46): "some titles don't make sense ...
      // make sure they make sense to what is depicted".
      expect(catTitle('ruby', 0), 'The Missing Ruby');
      expect(catTitle('ball of wool', 0), 'The Missing Ball of Wool');
      expect(christmasTitle('bell', 0), 'The Missing Sleigh Bell');
      final nouns = <String>[
        for (final f in detectiveFinds) findTitleNoun(f.name),
        for (final f in catFinds) findTitleNoun(f.name),
        for (final l in lostThings) lostTitleNoun(l),
      ];
      final known = <String>{...titleAdjectives, ...christmasTitleAdjectives};
      for (final noun in nouns) {
        final words = titleAdjectivesFor(noun);
        expect(words.toSet(), hasLength(words.length), reason: noun);
        // Ten cases of a find in a level: ten adjectives at least.
        expect(words.length, greaterThanOrEqualTo(10), reason: noun);
        // Every language already has every word.
        expect(known, containsAll(words), reason: noun);
        // What reads wrong is never offered.
        for (final odd in <String>[
          'Broken', 'Crooked', 'Wrong', 'Second', 'Third', 'Final', //
        ]) {
          expect(words, isNot(contains(odd)), reason: noun);
        }
        if (!titleAnimals.contains(noun)) {
          for (final a in animalAdjectives) {
            // Only the bells and the drum fall silent or quiet, only a
            // ball of wool, a sock, a sleigh bell and the toy train and
            // drum run away or are jolly.
            if (titleExtras[noun]!.contains(a)) continue;
            expect(words, isNot(contains(a)), reason: '$a $noun');
          }
        }
      }
      expect(titleAdjectivesFor('Pillow'), isEmpty);
      expect(titleAdjectivesFor('Fish'), isNot(contains('Old')));
      expect(titleAdjectivesFor('Gold Coin'), isNot(contains('Golden')));
      expect(titleAdjectivesFor('Mouse'), contains('Sleepy'));
      expect(titleAdjectivesFor('Sock'), isNot(contains('Sleepy')));
    });

    test('GEN-033 no title word belongs to two settings', () {
      final nouns = <String>[for (final s in settings) ...s.titles];
      expect(nouns.toSet(), hasLength(nouns.length));
      // A copy in another period has none of its own (GEN-095).
      for (final s in settings) {
        expect(s.titles, hasLength(s.base == null ? 12 : 0), reason: s.id);
      }
    });
  });

  group('clues', () {
    CaseDef scene(Tier tier, int seed, {bool traits = false}) {
      CaseDef? s;
      for (var k = seed; s == null; k++) {
        s = drawScene(
          config(
            tier: tier,
            grids: <(int, int)>[(6, 6)],
            traits: traits,
            seed: k,
          ),
          Random(k),
        );
      }
      return s;
    }

    test('GEN-004 every candidate statement is true of the placement', () {
      final s = scene(Tier.expert, 3, traits: true);
      final list = listCandidates(s, s.solution!, Tier.expert);
      expect(list, isNotEmpty);
      for (final x in list) {
        expect(
          x.clue.holds(s, s.solution!),
          isTrue,
          reason: clueNotation(s, x.clue),
        );
      }
    });

    test('GEN-015 a tier only draws the clue families it has reached', () {
      final s = scene(Tier.expert, 5, traits: true);
      for (final tier in Tier.values) {
        for (final x in listCandidates(s, s.solution!, tier)) {
          expect(x.family.since.index, lessThanOrEqualTo(tier.index));
        }
      }
      final easy = listCandidates(s, s.solution!, Tier.easy);
      expect(easy.every((Candidate x) => x.clue is Is), isTrue);
    });

    test('GEN-021 no statement names the silent piece or its area', () {
      for (var seed = 0; seed < 12; seed++) {
        final s = scene(Tier.expert, seed * 7, traits: true);
        final pos = s.solution!;
        final silentArea = s.cells[pos[s.silent]].area;
        for (final x in listCandidates(s, pos, Tier.expert)) {
          final clue = x.clue;
          expect(clue.subject, isNot(s.silent));
          if (clue is Rel) expect(clue.other, isNot(s.silent));
          if (clue is AloneWith) expect(clue.others, isNot(contains(s.silent)));
          if (clue is Alone || clue is AloneWith || clue is Others) {
            expect(s.cells[pos[clue.subject!]].area, isNot(silentArea));
          }
          if (clue is More) {
            expect(clue.more, isNot(silentArea));
            expect(clue.fewer, isNot(silentArea));
          }
        }
      }
    });

    test('an either-or area clue does not put the true area first', () {
      // The two areas are listed in area order whichever one is true.
      final s = scene(Tier.hard, 9);
      final pos = s.solution!;
      var trueSecond = 0;
      for (final x in listCandidates(s, pos, Tier.hard)) {
        final clue = x.clue;
        if (clue is! Is || clue.test is! InArea) continue;
        final areas = (clue.test as InArea).areas.toList();
        if (areas.length != 2) continue;
        expect(areas[0], lessThan(areas[1]));
        if (areas[1] == s.cells[pos[clue.subject]].area) trueSecond++;
      }
      expect(trueSecond, greaterThan(0));
    });

    test('GEN-019 GEN-020 chosen clues are unique, complete and needed', () {
      for (final tier in <Tier>[Tier.easy, Tier.normal, Tier.hard]) {
        final cfg = config(tier: tier, grids: <(int, int)>[(6, 6)]);
        final rnd = Random(21);
        List<Candidate>? chosen;
        CaseDef? s;
        while (chosen == null) {
          s = drawScene(cfg, rnd);
          if (s != null) chosen = chooseClues(s, cfg, rnd);
        }
        final clues = <Clue>[for (final x in chosen) x.clue];
        final c = s!.copyWith(clues: clues, openings: usedOpenings(s, clues));
        final found = solveExact(c);
        expect(found, hasLength(1));
        expect(found.single, c.solution);
        // The same checks the shipped packs get, minus the tier.
        final wrong = checkShipped(writeCase(c), tier);
        expect(
          wrong == null || wrong.contains('tier') || wrong.contains('logic'),
          isTrue,
          reason: wrong,
        );
      }
    });

    test('GEN-011 a generated liar case has exactly one false statement', () {
      final out = generateCase(
        config(tier: Tier.expert, grids: <(int, int)>[(6, 6)], liar: true),
      );
      expect(out.result, isNotNull);
      final c = out.result!;
      expect(c.liar, isTrue);
      final lies = c.statements
          .where((int i) => !c.clues[i].holds(c, c.solution!))
          .toList();
      expect(lies, hasLength(1));
      expect(describeRules(c).join(), contains('false'));
    });
  });

  group('campaign', () {
    test('GEN-028 every pack has unique ids, titles and seeds', () {
      final ids = <String>{};
      final seeds = <int>{};
      final titles = <String>{};
      var total = 0;
      for (final tier in Tier.values) {
        final slots = campaign(tier);
        expect(slots, isNotEmpty);
        for (final cfg in slots) {
          total++;
          ids.add(cfg.id);
          seeds.add(cfg.seed);
          titles.add(
            '${tier.name} ${cfg.titleIndex} ${cfg.id.substring(cfg.id.length - 1)}',
          );
          expect(cfg.tier, tier);
          expect(cfg.id, startsWith('${tier.name}-'));
        }
      }
      expect(ids, hasLength(total));
      expect(seeds, hasLength(total));
      // The find by the last digit, the adjective by the turn: no title
      // twice in a level (GEN-033).
      expect(titles, hasLength(total));
    });

    test('GEN-033 a title already taken moves to another area, never the '
        "find's own", () {
      final c = parseCase(casePacks['easy']!.first);
      final twice = distinctTitles(<CaseDef>[c, c, c], <String>{});
      expect(twice.map((CaseDef x) => x.title).toSet(), hasLength(3));
      for (final x in twice) {
        expect(titleFault(x), isNull, reason: x.title);
      }
      expect(twice.first.title, c.title);
      final lesson = c.copyWith(title: 'The First Case');
      expect(
        distinctTitles(<CaseDef>[lesson, lesson], <String>{}),
        hasLength(2),
      );
    });

    test('GEN-033 the title turn moves on every ten cases of a level', () {
      expect(titleTurn(0, 1), 0);
      expect(titleTurn(0, 10), 0);
      expect(titleTurn(0, 11), 1);
      expect(titleTurn(5, 100), 59);
      expect(titleTurn(5, 200), 69);
      for (final tier in Tier.values) {
        final titles = <String>{};
        for (final cfg in campaign(tier)) {
          final made = titleOf(cfg);
          expect(titles.add(made), isTrue, reason: '${cfg.id} $made');
        }
        final cats = <String>{
          for (final cfg in catCampaign().where((c) => c.tier == tier))
            titleOf(cfg),
        };
        expect(cats, hasLength(200), reason: tier.name);
      }
      expect(titleOf(randomConfig(Tier.easy, 12)), startsWith('The '));
    });

    test('GEN-028 every pack beyond the tutorial visits every setting', () {
      for (final tier in Tier.values.skip(1)) {
        final visited = <String>{for (final cfg in campaign(tier)) cfg.setting};
        // Fifteen since the three Vintage places of 2026-12-11 (GEN-095).
        expect(visited, hasLength(15), reason: tier.name);
      }
    });
  });

  group('GEN-067 generation is bounded and needs no hand-searched seed', () {
    test('GEN-016 a profile is told the phases and the squares tried, and '
        'changes nothing', () {
      final cfg = campaign(Tier.expert).first;
      final seen = _Phases();
      final told = generateCase(cfg, profile: seen);
      final plain = generateCase(cfg);
      expect(writeCase(told.result!), writeCase(plain.result!));
      expect(told.draws, plain.draws);
      expect(
        seen.calls.keys,
        containsAll(<String>['scene', 'list', 'add', 'unique', 'logic']),
      );
      expect(seen.squares, isNotEmpty);
      // The default of a profile that does not count squares.
      _Bare().searched(5);
    });

    test('a budget or a search limit below one is refused', () {
      expect(() => SearchBudget(0), throwsArgumentError);
      expect(
        () => campaign(Tier.hard).first.copyWith(searchBudget: 0),
        throwsA(
          isA<ArgumentError>().having(
            (ArgumentError e) => e.name,
            'name',
            'searchBudget',
          ),
        ),
      );
    });

    test('a spent budget stops the search, and its answer is not read', () {
      final c = parseCase(casePacks['hard']!.first);
      final open = c.copyWith(clues: c.clues.sublist(c.clues.length ~/ 2));
      final budget = SearchBudget(5);
      final found = solveExact(open, limit: 40, budget: budget);
      expect(budget.spent, isTrue);
      expect(budget.used, budget.limit + 1, reason: 'stops at once');
      expect(found.length, lessThan(40));
      // A budget large enough changes nothing.
      final plenty = SearchBudget(1 << 30);
      expect(
        solveExact(open, limit: 40, budget: plenty).join('|'),
        solveExact(open, limit: 40).join('|'),
      );
      expect(plenty.spent, isFalse);
    });

    test('a draw whose search runs out is given up, the same way every '
        'time, and the slot goes on to the next draw', () {
      final slot = campaign(Tier.hard).first;
      final tight = slot.copyWith(searchBudget: 400, attempts: 60);
      final a = generateCase(tight);
      final b = generateCase(tight);
      expect(a.draws, b.draws);
      expect(a.funnel, b.funnel);
      expect(
        a.result == null ? null : writeCase(a.result!),
        b.result == null ? null : writeCase(b.result!),
      );
      // Some drawn scenes got no further than choosing their statements.
      expect(a.funnel[Gate.unique], lessThan(a.funnel[Gate.scene]!));
      // With the budget of the packs the same slot makes its case.
      expect(generateCase(slot).result, isNotNull);
    });

    test('no slot of any pack has its seed moved on', () {
      for (final t in Tier.values) {
        final slots = campaign(t);
        for (var i = 0; i < slots.length; i++) {
          expect(slots[i].seed, t.index * 100000 + (i + 1) * 7919);
          expect(slots[i].searchBudget, drawSearchBudget);
        }
        var i = 0;
        for (final x in christmasCampaign().where(
          (GenConfig x) => x.tier == t,
        )) {
          i++;
          expect(x.seed, 900000 + t.index * 100000 + i * 7919, reason: x.id);
        }
        i = 0;
        for (final x in catCampaign().where((GenConfig x) => x.tier == t)) {
          i++;
          expect(x.seed, 2000000 + t.index * 100000 + i * 7919, reason: x.id);
        }
      }
    });
  });
}

class _Phases extends GenProfile {
  final Map<String, int> calls = <String, int>{};
  final List<int> squares = <int>[];
  @override
  T time<T>(String phase, T Function() run) {
    calls[phase] = (calls[phase] ?? 0) + 1;
    return run();
  }

  @override
  void searched(int squares) => this.squares.add(squares);
}

class _Bare extends GenProfile {
  @override
  T time<T>(String phase, T Function() run) => run();
}
