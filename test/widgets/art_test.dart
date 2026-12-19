// The art: every object, floor and token the game can ask for has a
// drawing, and a case draws with them without a fault.
//
// Set RUBY_SHOTS to a folder to have the drawn cases saved there as PNGs.
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/floors.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/data/table_tops.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/piece.dart';

bool drawn(String folder, String name) {
  bool at(String key) => File('assets/art/$folder/$key.png').existsSync();
  final n = artName(name);
  // Since 2026-12-13 (owner, input/partB_choices.txt) a kind may have no
  // first drawing of its own: the glossary and the books show its board
  // drawing (`Art.wideName`, `Art.objectName`).
  return at(n) ||
      (folder == 'wide' &&
          <String>[
            'h1',
            'ne1',
            'h1_blank',
            'ne1_blank',
          ].any((w) => at('${n}_$w'))) ||
      (folder == 'objects' && at('${n}_h'));
}

/// The first shipped case that [test] accepts.
(List<String>, int, CaseDef) firstCase(bool Function(CaseDef) test) {
  for (final pack in casePacks.values) {
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (test(c)) return (pack, i, c);
    }
  }
  throw StateError('no shipped case fits');
}

/// A wide object lying top to bottom: two squares of one object, one
/// above the other.
bool hasUpright(CaseDef c) => c.cells.any(
  (Cell x) =>
      x.kind >= 0 &&
      c.cells.any(
        (Cell y) =>
            y.grid == x.grid &&
            y.col == x.col &&
            y.row == x.row + 1 &&
            y.kind == x.kind &&
            y.instance == x.instance,
      ),
);

/// Drawings asked for and not cut yet. Empty since the night of
/// 2026-12-01, when the last of them (the long and cornered objects of
/// `output/prompts/long_objects_plan.json`, and the big rock of the room
/// audit, GEN-048) were cut: every object the game names has its drawing
/// (checked on the files of assets/art/wide/). One that is asked for and
/// not cut yet goes here and is drawn as a placeholder with its name;
/// the test below fails until it leaves the list when its drawing arrives.
/// 2026-12-11, evening: the rose bush is renamed the flower bush (owner);
/// its drawing is `objects/flower_bush.png` (docs/Art.md 12.68) and the
/// rose bush's files are gone, so the old name waits here until the kind's
/// rename lands. Take it out with the rename. The same for the rope coil,
/// replaced on the ships by the deck hatch (owner, 2026-12-11;
/// `objects/deck_hatch.png`, docs/Art.md 12.69).
const Set<String> awaited = <String>{};

/// The names that are straight or round a corner (GEN-046 as amended on
/// 2026-12-01) and whose corner form has no drawing yet
/// (`wide/fence_ne1.png`; the two letters name the empty quarter). Until
/// one is cut a corner fence is a joined placeholder with its name: the
/// straight drawing is never bent. Take a name out when its corner arrives.
// (Both corners arrived on the night of 2026-12-01.)
const Set<String> awaitedCorners = <String>{};

/// The names whose first shape is one square and whose second is long
/// (GEN-046 as amended on 2026-12-12) and whose long drawing is not in
/// assets yet (`wide/waterfall_h1.png`): until it arrives the grid lays the
/// one-square drawing over the long object's squares (`Art.long`). The
/// owner's PixelLab drafts of the two-square waterfall waited here from
/// 2026-12-12 until 2026-12-19, when the waterfall became one square only
/// (GEN-109; its drafts stay in sprites/pixellab/). Take a name out when
/// its drawing arrives.
const Set<String> awaitedLong = <String>{};

/// The lost things without a drawing: none since the toy drum, which took
/// the reindeer's place on the evening of 2026-12-01, was cut that night
/// (sheet `christmas_lost_2`). One that is asked for and not cut yet goes
/// here and is shown as a dark disc with "?".
const Set<String> awaitedLost = <String>{};

/// Heads asked for and not drawn yet (docs/Art.md section 12.1): none
/// since the night of 2026-12-01, when the eight victims as ordinary people
/// (`heads_victims`), their eight mice (`heads_mice`) and the four reindeer
/// (`heads_christmas_2`) were cut. A head that is asked for and not cut
/// yet goes here.
const Set<String> awaitedHeads = <String>{};

/// The area styles of long kinds drawn lying across only (`<kind> <style>`):
/// standing down a column they show the kind's own drawings (owner,
/// 2026-12-16, output/scratch/more99: the hall coat rack, whose own standing
/// drawings already read as coat trees; the gym net, whose own is drawn
/// across only; the shop shelving of 2026-12-18, output/scratch/more112, as
/// the bookcase's own, never standing: docs/Settings.md).
const Set<String> acrossOnly = <String>{
  'clothes rack hall',
  'volleyball net gym',
  'bookcase shop',
};

/// The four of the cast who have no drawing of any kind yet.
const Set<String> reindeer = <String>{'Dasher', 'Comet', 'Blitzen', 'Vixen'};

bool exists(String key) => File('assets/art/$key.png').existsSync();

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() => Art.loaded.value = null);

  test('every object of every setting has a drawing, but those that are '
      'awaited', () {
    final seen = <String>{};
    for (final s in <SettingDef>[...settings, ...christmasSettings]) {
      for (final k in s.kinds) {
        seen.add(k.name);
        // An awaited one that has arrived must leave the list.
        expect(
          drawn(k.wide ? 'wide' : 'objects', k.name),
          !awaited.contains(k.name),
          reason: '${s.id}: ${k.name}',
        );
        // A long second shape of a one-square name has its drawing, or is
        // awaited.
        if (!k.wide && k.stretches) {
          expect(
            exists('wide/${artName(k.name)}_h1'),
            !awaitedLong.contains(k.name),
            reason: '${k.name}_h1',
          );
        }
        if (!k.wide || awaited.contains(k.name)) continue;
        // A drawn long object has its first drawing under a way's name
        // too: lying across, or with its empty quarter top right.
        final first = k.shape == Shape.ell ? 'ne1' : 'h1';
        // A counter whose drawings with things on top left the game (owner,
        // 2026-12-13: the bank teller, canteen and till counters) has its
        // blank one.
        expect(
          exists('wide/${artName(k.name)}_$first') ||
              exists('wide/${artName(k.name)}_${first}_blank'),
          isTrue,
          reason: '${k.name}_$first',
        );
        // A second shape round a corner has a drawing of its own, or is
        // awaited.
        if (k.also == Shape.ell) {
          expect(
            exists('wide/${artName(k.name)}_ne1'),
            !awaitedCorners.contains(k.name),
            reason: '${k.name}_ne1',
          );
        }
      }
    }
    expect(seen, containsAll(awaitedCorners));
    expect(seen, containsAll(awaitedLong));
    // Nothing is awaited that no place has.
    expect(seen, containsAll(awaited));
    expect(drawn('objects', 'door'), isTrue);
    expect(drawn('objects', 'window'), isTrue);
  });

  testWidgets('a straight drawing is turned but never bent round a corner', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    for (final name in <String>['fence', 'hedge']) {
      // Straight, lying either way: a drawing.
      expect(art.long(name, Lie.h, 0), isNotNull, reason: name);
      expect(art.long(name, Lie.v, 0), isNotNull, reason: name);
      for (final way in <Lie>[Lie.ne, Lie.se, Lie.sw, Lie.nw]) {
        final corner = art.long(name, way, 0);
        if (exists('wide/${name}_${way.name}1')) {
          // Its own drawing, laid as it is.
          expect(corner?.turns, 0, reason: '$name ${way.name}');
        } else if (!exists('wide/${name}_ne1')) {
          // None: the game draws the joined placeholder.
          expect(corner, isNull, reason: '$name ${way.name}');
        }
      }
    }
    // A corner sofa is always a corner: its first drawing is turned.
    expect(art.long('corner sofa', Lie.sw, 0), isNotNull);
    expect(cornerFirst('corner sofa'), isTrue);
    expect(cornerFirst('fence'), isFalse);
    // A long second shape of a one-square name (the two-square waterfall
    // from 2026-12-12 to 2026-12-19) lies across with its one-square
    // drawing until its long one arrives; it never stands.
    for (final name in awaitedLong) {
      final across = art.long(name, Lie.h, 0);
      expect(across?.name, 'objects/${artName(name)}', reason: name);
      expect(across?.turns, 0, reason: name);
      expect(art.long(name, Lie.v, 0), isNull, reason: name);
    }
  });

  testWidgets('an area style chooses its own drawings (the Stairwell stairs)', (
    WidgetTester tester,
  ) async {
    // Owner, 2026-12-13 (input/tall_choices.txt A49, A51): the stone steps
    // stay outdoors; the Apartment Building's Stairwell shows indoor stairs,
    // a plain building staircase since 2026-12-14 (input/24.jpeg: the
    // red-carpet grand stair kept in the sprites, not used there).
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    expect(areaStyleOf('steps', 'Stairwell'), 'apartment');
    expect(art.drawing('wide/steps_stairs_h1'), isNotNull);
    expect(areaStyleOf('steps', 'Balcony'), isNull);
    expect(areaStyleOf('bed', 'Stairwell'), isNull);
    for (final MapEntry(key: kind, value: styles) in areaDrawings.entries) {
      // A one-square kind's area drawings (the station's benches, the
      // stadium seats, the market stall, the office desk; owner, 2026-12-13:
      // "the objects design must be representative of the design specific
      // in their compatible destined areas").
      if (objectShapes(kind).first == Shape.one) {
        for (final style in styles.values) {
          final base = 'objects/${artName(kind)}_$style';
          expect(art.objectName(kind, 0, null, style), base, reason: kind);
          expect(art.objectName(kind, 1, null, style), '${base}_2');
          expect(art.object(kind, 1, null, style), isNotNull, reason: base);
          expect(art.objectName(kind, 1), 'objects/${artName(kind)}_2');
          if (tableKinds.contains(kind)) {
            expect(art.blankName(kind, null, style), '${base}_blank');
            expect(art.blank(kind, null, style), isNotNull, reason: base);
            expect(art.blankName(kind, null, style, 1), '${base}_2_blank');
            // The kind's own keeps its one blank wherever it stands.
            expect(
              art.blankName(kind, null, null, 1),
              'objects/${artName(kind)}_blank',
            );
          }
        }
        continue;
      }
      // A cornered kind (the outdoor corner bench, the bank's corner desk,
      // 2026-12-18) is drawn once each way round its corner.
      final ell = cornerFirst(kind);
      for (final style in styles.values) {
        for (final way
            in ell
                ? <Lie>[Lie.ne, Lie.se, Lie.sw, Lie.nw]
                : <Lie>[Lie.h, Lie.v]) {
          // Drawn lying across only (the hall coat rack, the gym net, owner
          // 2026-12-16; the shop shelving, 2026-12-18): standing, the kind's
          // own drawings show.
          final across = acrossOnly.contains('$kind $style');
          if (tableKinds.contains(kind) && !(across && way == Lie.v)) {
            // The area's own blank of the way, where tops are laid.
            expect(
              art.longBlank(kind, way, null, style)?.name,
              'wide/${artName(kind)}_${style}_${way.name}1_blank',
              reason: '$kind $style ${way.name}',
            );
            expect(
              art.longBlank(kind, way)?.name,
              isNot(contains('_${style}_')),
            );
          }
          for (final pick in <int>[0, 1]) {
            final styled = art.long(kind, way, pick, style: style);
            final own = art.long(kind, way, pick);
            expect(
              styled?.name,
              across && way == Lie.v
                  ? own?.name
                  : 'wide/${artName(kind)}_${style}_${way.name}'
                        '${ell ? 1 : pick + 1}',
              reason: '$kind $style ${way.name}',
            );
            if (across && way == Lie.v) continue;
            expect(styled?.turns, 0);
            // The kind's own: its drawing of this way, or (the volleyball
            // net, drawn across only) its first drawing turned.
            expect(own?.name, startsWith('wide/${artName(kind)}'));
            expect(own?.name, isNot(contains('_${style}_')));
          }
        }
      }
    }
    // A style with no drawings of its own falls back to the kind's.
    expect(art.long('steps', Lie.h, 0, style: 'none')?.name, 'wide/steps_h1');
    expect(art.objectName('stall', 1, null, 'none'), 'objects/stall_2');
    expect(
      art.blankName('school desk', null, 'none'),
      'objects/school_desk_blank',
    );
    expect(areaStyleOf('train seat', 'Waiting Room'), 'station');
    expect(areaStyleOf('train seat', '1st Class'), isNull);
  });

  test('every area style names an area that lists its kind', () {
    for (final MapEntry(key: kind, value: styles) in areaDrawings.entries) {
      for (final area in styles.keys) {
        final lists = allSettings.any(
          (SettingDef s) => s.areas.any(
            (AreaSpec a) =>
                a.name == area &&
                s.kinds.any((KindSpec k) => k.name == kind && a.allows(k)),
          ),
        );
        expect(lists, isTrue, reason: '$kind in $area');
      }
    }
  });

  test('a facing pair kind alternates its drawings in an area of its own', () {
    // The station's benches are front views with no back to turn: two side
    // by side in the Waiting Room show both drawings (APP-UX-013).
    CaseDef station(String area) => parseCase('''
case test-001
title The Seats
setting train
area A $area
area B Ticket Hall
kind c sit train seat
grid Station 3 3
Ac1 Ac2 A..
A.. A.. A..
B.. B.. B..
person A Anna f
silent V Victor m
''');
    final v = variantsOf(station('Waiting Room'));
    expect(<int>{v[0]!, v[1]!}, <int>{0, 1});
    // In a carriage they face each other in turn, both the first drawing.
    final carriage = variantsOf(station('1st Class'));
    expect(<int>{carriage[0]!, carriage[1]!}, <int>{0});
  });

  test('pubspec.yaml ships every folder of drawings', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    // Folders only: assets/art/sizes.json, the manifest of tool/normalise_art.py
    // (2026-12-05), is the tools' and is not shipped.
    for (final folder in Directory(
      'assets/art',
    ).listSync().whereType<Directory>()) {
      final name = folder.uri.pathSegments.lastWhere((String s) => s != '');
      expect(pubspec, contains('- assets/art/$name/'), reason: name);
    }
  });

  test('every head a case can ask for is drawn, but the awaited ones', () {
    // Everyday suspects, by name; a cat by letter, twelve of each sex.
    final names = <String>{};
    for (final pack in casePacks.values) {
      for (final text in pack) {
        for (final p in parseCase(text).people) {
          final key = 'people_heads/${p.name.toLowerCase()}';
          if (p.isSilent) {
            // A victim is an ordinary person and a mouse of its own,
            // drawn since the night of 2026-12-01 (or awaited).
            final mouse = 'cats_heads/mouse_${p.name.toLowerCase()}';
            expect(exists(key), !awaitedHeads.contains(key), reason: key);
            expect(exists(mouse), !awaitedHeads.contains(mouse), reason: mouse);
          } else {
            names.add(key);
          }
        }
      }
    }
    // A case has eleven suspects at most, named in the order of the name
    // list: the packs use the first eleven pairs, Anna and Adam to Kira
    // and Karl. The heads of the other eleven pairs are drawn and wait.
    expect(names.length, 22);
    // 44 suspects and the eight people of the V-names (the old victim head,
    // unused since GEN-059, was taken out on 2026-12-11: owner, "Victim we
    // don't use any more").
    // Beside them, since the Detective redraw went in as drafts (2026-12-11,
    // docs/Art.md 12.67), a head's blink frame `<name>_blink.png` (docs/
    // ArtStyle.md 11): a frame of its head, not a head of its own.
    final files = <String>[
      for (final f in Directory('assets/art/people_heads').listSync())
        f.uri.pathSegments.last,
    ];
    final blinks = files.where((String f) => f.endsWith('_blink.png'));
    expect(files.length - blinks.length, 52);
    for (final b in blinks) {
      expect(files, contains(b.replaceAll('_blink.png', '.png')), reason: b);
    }
    for (final key in names) {
      expect(exists(key), isTrue, reason: key);
    }
    for (final sex in <String>['woman', 'man']) {
      for (var n = 1; n <= 12; n++) {
        final key = 'cats_heads/${sex}_${'$n'.padLeft(2, '0')}';
        expect(exists(key), isTrue, reason: key);
      }
    }
    // The one head a mouse has until its own is drawn (the cats' mouse).
    expect(exists('cats_heads/victim'), isTrue);
    for (final m in christmasCast) {
      final key =
          'christmas_heads/${m.name.toLowerCase().replaceAll(' ', '_')}';
      expect(exists(key), !awaitedHeads.contains(key), reason: key);
    }
    // An awaited head that has arrived must leave the list.
    for (final key in awaitedHeads) {
      expect(exists(key), isFalse, reason: key);
    }
    // One piece at least of each look; the series are numbered from 01.
    for (final look in allLooks) {
      expect(exists('overlays/${look}_01'), isTrue, reason: look);
    }
  });

  test('every area of every setting has a floor, and the floor a drawing', () {
    final used = <String>{};
    for (final s in settings) {
      for (final a in s.areas) {
        // As the game looks it up: the place's own table first (the
        // Train's Pine Wood and Shore are green and sandy, the Christmas
        // places' snowy; night of 2026-12-10, GEN-092).
        final floor = floorOf(a.name, s.id);
        expect(floor, isNotNull, reason: '${s.id}: ${a.name}');
        expect(drawn('floors', floor!), isTrue, reason: floor);
        used.add(a.name);
      }
    }
    // No floor is kept for an area that no longer exists.
    expect(floorOfArea.keys.toSet().difference(used), isEmpty);
  });

  test('every person a case can hold has a token', () {
    const victim = Person(
      id: 'V',
      name: 'Vera',
      gender: Gender.female,
      isSilent: true,
    );
    expect(tokenName(victim), silentFigure);
    // A person is a head or a letter since 2026-12-11 (the whole figures
    // taken out); the cats' mouse keeps its figure.
    expect(drawn('cats', silentFigure), isTrue);
    // The shipped cases, everyday and Christmas, use no look but the
    // three the game lays over a head.
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
    ]) {
      for (final p in parseCase(text).people) {
        expect(
          p.traits.difference(allLooks.toSet()),
          isEmpty,
          reason: text.split('\n').first,
        );
      }
    }
  });

  test(
    'Christmas: every object, floor, cast member and lost thing is drawn',
    () {
      for (final s in christmasSettings) {
        for (final a in s.areas) {
          final floor = floorOf(a.name, s.id);
          expect(floor, isNotNull, reason: '${s.id}: ${a.name}');
          expect(drawn('floors', floor!), isTrue, reason: floor);
        }
      }
      for (final m in christmasCast) {
        final p = Person(
          id: m.id,
          name: m.name,
          gender: m.male ? Gender.male : Gender.female,
        );
        // The cast show as their heads; their whole figures were taken out
        // on 2026-12-11 (owner: "we don't use it anymore").
        expect(
          File('assets/art/${christmasTokenName(p)}.png').existsSync(),
          isFalse,
          reason: m.name,
        );
        expect(
          File(
            'assets/art/christmas_heads/'
            '${m.name.toLowerCase().replaceAll(' ', '_')}.png',
          ).existsSync(),
          isTrue,
          reason: m.name,
        );
      }
      expect(lostThings, containsAll(awaitedLost));
      // The things without a drawing are the last, past `drawnLostThings`:
      // the lessons and the books keep to the drawn ones.
      // (None since the toy drum was cut, night of 2026-12-01.)
      expect(drawnLostThings, lostThings.length - awaitedLost.length);
      expect(
        lostThings.sublist(drawnLostThings).toSet(),
        containsAll(awaitedLost),
      );
      for (final thing in lostThings) {
        final p = Person(
          id: lostId,
          name: lostPersonName(thing),
          gender: Gender.male,
          isSilent: true,
        );
        final file = 'assets/art/${christmasTokenName(p)}.png';
        expect(file, 'assets/art/christmas/lost_$thing.png');
        // An awaited one that has arrived must leave the list.
        expect(
          File(file).existsSync(),
          !awaitedLost.contains(thing),
          reason: thing,
        );
        // Drawn or not, it is shown without a fault: its drawing, or a
        // disc with "?" (never a letter of the cast).
        final find = Find(thing, lostName(thing), 'lost', 'found');
        expect(pieceLetter(p, find), '?');
        final bare = pieceOf(
          Art(<String, ui.Image>{}),
          p,
          Mode.christmas,
          find,
          heads: true,
        );
        expect(bare.image, isNull);
        expect(bare.thing, isFalse);
        expect(bare.looks, isEmpty);
      }
      // The cats' whole figures were taken out on 2026-12-11 but the
      // mouse's, which the list of cases and the rules show.
      expect(
        <String>[
          for (final f in Directory('assets/art/cats').listSync())
            f.uri.pathSegments.last,
        ],
        <String>['$silentFigure.png'],
      );
    },
  );

  test('a look-up without a drawing answers null', () {
    final art = Art(<String, ui.Image>{});
    expect(art.count, 0);
    expect(art.floor('Kitchen'), isNull);
    expect(art.floor('Nowhere'), isNull);
    expect(art.object('stool'), isNull);
    expect(art.wide('bed'), isNull);
    expect(art.long('bed', Lie.h, 0), isNull);
    expect(artName('hay bale'), 'hay_bale');
  });

  testWidgets('APP-AST-004 no floor is too dark to see a pawn on', (
    WidgetTester tester,
  ) async {
    // Mean brightness, 0 to 255 (docs/Art.md section 2). The Pines of the
    // first sheet were 72 and hid the people on them.
    await tester.runAsync(() async {
      for (final floor in <String>{
        ...floorOfArea.values,
        ...christmasFloorOfArea.values,
      }) {
        final pixels = await pixelsOf('assets/art/floors/$floor.png');
        var sum = 0.0;
        for (var i = 0; i < pixels.length; i += 4) {
          sum +=
              0.299 * pixels[i] + 0.587 * pixels[i + 1] + 0.114 * pixels[i + 2];
        }
        expect(sum / (pixels.length / 4), greaterThan(115), reason: floor);
      }
    });
  });

  testWidgets('a person has no whole figure since 2026-12-11, in any mode '
      "(owner: \"we don't use it anymore\"): heads or letters only; the "
      "cats' mouse keeps its figure", (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    const ann = Person(id: 'A', name: 'Ann', gender: Gender.female);
    const vera = Person(
      id: 'V',
      name: 'Vera',
      gender: Gender.female,
      isSilent: true,
    );
    expect(art.token(ann), isNull);
    expect(art.token(ann, Mode.cat), isNull);
    expect(art.token(vera, Mode.cat), isNotNull);
    expect(Directory('assets/art/people').existsSync(), isFalse);
  });

  testWidgets(
    'APP-UX-008 a person is a head or a letter, never both; a thing stays '
    'its drawing',
    (WidgetTester tester) async {
      // Owner, 2026-12-01: a picture with a letter on it was hard to read.
      await tester.runAsync(Art.load);
      final art = Art.loaded.value!;
      const anna = Person(id: 'A', name: 'Anna', gender: Gender.female);
      const vera = Person(
        id: 'V',
        name: 'Vera',
        gender: Gender.female,
        isSilent: true,
      );
      final ruby = detectiveFinds.first;
      final wallet = detectiveFinds.firstWhere((Find f) => f.key == 'wallet');
      for (final mode in <Mode>[Mode.detective, Mode.cat]) {
        // A head of one's own, whole, on the one template: a thin dark ring
        // (`distinct`), nothing turned, nothing cut out.
        final head = pieceOf(art, anna, mode, ruby, heads: true);
        expect(head.image, isNotNull);
        expect(head.image, isNot(same(art.token(anna, mode))));
        expect(head.thing, isFalse);
        expect(head.part, isNull);
        expect(head.distinct, isTrue);
        expect(head.silent, isFalse);
        expect(head.turns, 0);
        // One square at its own resolution (tool/normalise_art.py), drawn
        // whole into the piece's tile whatever its pixels.
        expect(head.image!.width, head.image!.height);
        expect(head.image!.width, inInclusiveRange(16, 128));
        // Letters: no picture at all.
        expect(pieceOf(art, anna, mode, ruby, heads: false).image, isNull);
        // Without art a head cannot be shown: the letter is.
        expect(pieceOf(null, anna, mode, ruby, heads: true).image, isNull);
      }
      // Anna the person and Anna the cat are two drawings.
      expect(
        pieceOf(art, anna, Mode.cat, catFinds.first, heads: true).image,
        isNot(
          same(pieceOf(art, anna, Mode.detective, ruby, heads: true).image),
        ),
      );
      // The silent one is marked as such in every view: a gold ring. The
      // ruby, not drawn yet (2026-12-02), is its lettered disc.
      final silent = pieceOf(art, vera, Mode.detective, ruby, heads: true);
      expect(silent.silent, isTrue);
      expect(silent.part, isNull);
      expect(silent.turns, 0);
      expect(
        pieceOf(art, vera, Mode.detective, ruby, heads: false).silent,
        isTrue,
      );
      expect(
        pieceOf(art, vera, Mode.cat, catFinds.first, heads: true).silent,
        isTrue,
      );
      expect(
        pieceOf(null, vera, Mode.cat, catFinds.first, heads: true).silent,
        isTrue,
      );
      // A wallet is its drawing with heads, whole, and silent too; in the
      // letters view it is a letter like everyone else, "V" (owner,
      // 2026-12-01, problem 32).
      final thing = pieceOf(art, vera, Mode.detective, wallet, heads: true);
      expect(thing.thing, isTrue);
      expect(thing.part, isNull);
      expect(thing.image, isNotNull);
      expect(thing.looks, isEmpty);
      expect(thing.silent, isTrue);
      final lettered = pieceOf(art, vera, Mode.detective, wallet, heads: false);
      expect(lettered.image, isNull);
      expect(lettered.silent, isTrue);
      expect(pieceLetter(vera, wallet), '?');
      // A thing without a drawing: its letter's disc, silent as well.
      expect(
        pieceOf(null, vera, Mode.detective, wallet, heads: true).silent,
        isTrue,
      );
      // No floor is drawn smaller any more: the tile floor came back with
      // small tiles on the evening of 2026-12-01.
      expect(denseFloors, isEmpty);
      expect(art.floorRepeat('Kitchen'), 1);
      expect(art.floorRepeat('Garden'), 1);
    },
  );

  testWidgets('GEN-059 the mouse has a head of its own by name, and until '
      'it is drawn the one mouse head of the folder; in Detective mode the '
      'silent piece is a thing and has no head', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final a = (await tester.runAsync(
      () => imageOf('assets/art/people_heads/anna.png'),
    ))!;
    final b = (await tester.runAsync(
      () => imageOf('assets/art/people_heads/ben.png'),
    ))!;
    const vince = Person(
      id: 'V',
      name: 'Vince',
      gender: Gender.male,
      isSilent: true,
    );
    final ruby = detectiveFinds.first;
    final mouse = catFinds.first;
    // Today: the grey mouse of the folder, for every mouse.
    final today = pieceOf(art, vince, Mode.cat, mouse, heads: true);
    expect(today.image, isNotNull);
    expect(today.distinct, isTrue);
    final later = Art(<String, ui.Image>{
      'people_heads/vince': b,
      'cats_heads/$silentFigure': a,
      'cats_heads/mouse_vince': b,
    });
    // In Detective mode the silent piece is the ruby, never a head.
    expect(
      pieceOf(later, vince, Mode.detective, ruby, heads: true).image,
      isNull,
    );
    // With the sheet `heads_mice` cut: by name.
    expect(pieceOf(later, vince, Mode.cat, mouse, heads: true).image, same(b));
    // Another mouse, whose head has not arrived, keeps the folder's one.
    const vera = Person(
      id: 'V',
      name: 'Vera',
      gender: Gender.female,
      isSilent: true,
    );
    expect(pieceOf(later, vera, Mode.cat, mouse, heads: true).image, same(a));
    // A suspect never gets the silent piece's head.
    const zed = Person(id: 'Z', name: 'Zed', gender: Gender.male);
    expect(
      pieceOf(later, zed, Mode.detective, ruby, heads: true).image,
      isNull,
    );
  });

  testWidgets('without a head file: a person is a lettered disc with every '
      'look marked (the whole figures were taken out on 2026-12-11); the '
      "cats' mouse is cut from its own figure; at Christmas the letter", (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    const ann = Person(
      id: 'A',
      name: 'Ann',
      gender: Gender.female,
      traits: <String>{'hat', 'glasses', 'scarf'},
    );
    const vera = Person(
      id: 'V',
      name: 'Vera',
      gender: Gender.female,
      isSilent: true,
    );
    final ruby = detectiveFinds.first;
    List<String> laid(Piece p) => <String>[for (final l in p.looks) l.name];
    // A bundle with no head file: the mouse's figure only.
    final figures = Art(<String, ui.Image>{
      'cats/victim': art.token(vera, Mode.cat)!,
    });
    for (final mode in <Mode>[Mode.detective, Mode.cat]) {
      final letter = pieceOf(figures, ann, mode, ruby, heads: true);
      expect(letter.image, isNull, reason: '$mode');
      expect(
        laid(letter),
        unorderedEquals(<String>['hat', 'glasses', 'scarf']),
        reason: '$mode',
      );
    }
    // The mouse stands: its head is cut from its figure, not turned.
    final mouse = pieceOf(figures, vera, Mode.cat, catFinds.first, heads: true);
    expect(mouse.image, isNotNull);
    expect(mouse.turns, 0);
    // At Christmas somebody without a head is a lettered disc with every
    // look marked.
    final star = lostFind('star');
    const santa = Person(
      id: 'S',
      name: 'Santa',
      gender: Gender.male,
      traits: <String>{'hat', 'scarf'},
    );
    final letter = pieceOf(figures, santa, Mode.christmas, star, heads: true);
    expect(letter.image, isNull);
    expect(laid(letter), <String>['hat', 'scarf']);
  });

  testWidgets('a cat is chosen by the letter, twelve of each sex, round '
      'and round', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    ui.Image? cat(String id, Gender gender) => pieceOf(
      art,
      Person(id: id, name: 'X$id', gender: gender),
      Mode.cat,
      catFinds.first,
      heads: true,
    ).image;
    final seen = <ui.Image>{};
    for (final gender in Gender.values) {
      for (var i = 0; i < 12; i++) {
        final image = cat(String.fromCharCode(65 + i), gender);
        expect(image, isNotNull);
        expect(seen.add(image!), isTrue, reason: 'twenty-four cats');
      }
    }
    // M is the thirteenth letter: the first cat again.
    expect(cat('M', Gender.female), same(cat('A', Gender.female)));
    expect(cat('M', Gender.male), same(cat('A', Gender.male)));
  });

  test('APP-UX-008 cat heads that look alike never stand in one case: each '
      'pair falls to one letter, and no cat lesson and no cat case shows '
      'both (tutorial audit A5, 2026-12-03)', () {
    for (final (woman, man) in Art.catLookAlikes) {
      for (var i = 0; i < 12; i++) {
        final id = String.fromCharCode(65 + i);
        expect(
          Art.catHeadNumber(id, Gender.female) == woman,
          Art.catHeadNumber(id, Gender.male) == man,
          reason: id,
        );
      }
    }
    final cases = <CaseDef>[
      for (final lesson in lessonsFor(Mode.cat)) lessonCase(lesson, Mode.cat),
      ...catPackCases.map(parseCase),
    ];
    for (final c in cases) {
      final heads = <(bool, int)>{
        for (final p in c.people)
          if (!p.isSilent)
            (p.gender == Gender.female, Art.catHeadNumber(p.id, p.gender)),
      };
      for (final (woman, man) in Art.catLookAlikes) {
        expect(
          heads.contains((true, woman)) && heads.contains((false, man)),
          isFalse,
          reason: c.id,
        );
      }
    }
  });

  testWidgets('GEN-042 the looks are laid over a head, the same three in '
      'every mode, and marked on a lettered disc', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final star = lostFind('star');
    final ruby = detectiveFinds.first;
    const all = <String>{'hat', 'glasses', 'scarf'};
    List<String> laid(Piece p) => <String>[for (final l in p.looks) l.name];
    // An everyday person and a cat: all three, each with a drawing.
    const anna = Person(
      id: 'A',
      name: 'Anna',
      gender: Gender.female,
      traits: all,
    );
    for (final mode in <Mode>[Mode.detective, Mode.cat]) {
      final piece = pieceOf(art, anna, mode, ruby, heads: true);
      expect(laid(piece), <String>['hat', 'glasses', 'scarf']);
      expect(piece.looks.every((PieceLook l) => l.image != null), isTrue);
      final letter = pieceOf(art, anna, mode, ruby, heads: false);
      expect(letter.image, isNull);
      expect(laid(letter), <String>['hat', 'glasses', 'scarf']);
      // A mark, not a drawing.
      expect(letter.looks.every((PieceLook l) => l.image == null), isTrue);
    }
    // The Christmas cast. What is drawn into a head (today: the hats of
    // five of them) is not laid on again; everything else is. So what is
    // seen on a character is exactly what the case says.
    for (final m in christmasCast) {
      final person = Person(
        id: m.id,
        name: m.name,
        gender: m.male ? Gender.male : Gender.female,
        traits: all,
      );
      final piece = pieceOf(art, person, Mode.christmas, star, heads: true);
      if (awaitedHeads.contains(
        'christmas_heads/${m.name.toLowerCase().replaceAll(' ', '_')}',
      )) {
        // No head yet: the letter, with every look marked.
        expect(piece.image, isNull, reason: m.name);
        expect(laid(piece), <String>['hat', 'glasses', 'scarf']);
        expect(m.wears, isEmpty);
        continue;
      }
      expect(piece.image, isNotNull, reason: m.name);
      expect(piece.part, isNull, reason: m.name);
      expect(piece.distinct, isTrue, reason: m.name);
      expect(
        <String>{...laid(piece), ...m.wears},
        all,
        reason: 'what is seen on ${m.name} is what the case says',
      );
      expect(laid(piece).toSet().intersection(m.wears), isEmpty);
      // In letters all of the looks are marked, drawn in or not.
      expect(
        laid(pieceOf(art, person, Mode.christmas, star, heads: false)),
        <String>['hat', 'glasses', 'scarf'],
      );
    }
    // Nobody is drawn with a look: the twelve heads cut on the night of
    // 2026-12-01 are bare (looked at by the art side, one by one).
    expect(christmasCast.where((CastMember m) => m.wears.isNotEmpty), isEmpty);
    // Nobody is shown with a look the case does not give them: whoever is
    // drawn with one has it in every shipped case.
    for (final text in christmasPackCases) {
      for (final p in parseCase(text).people) {
        expect(p.traits, containsAll(drawnInto(p.name)), reason: p.name);
      }
    }
    expect(drawnInto('Anna'), isEmpty);

    // Which piece of a series: by the person's letter, among those that
    // exist. With two hats A and C share one and B has the other.
    // Two distinct images, whichever (the people's figures served until
    // they were taken out on 2026-12-11).
    final one = art.object('crate')!;
    final two = art.object('small table')!;
    final series = Art(<String, ui.Image>{
      'overlays/hat_01': one,
      'overlays/hat_02': two,
      'overlays/glasses_01': one,
      // A gap does not end a series: 01 and 04 are a series of two.
      'overlays/glasses_04': two,
    });
    ui.Image? piece(String id, String look) => series
        .looks(
          Person(id: id, name: id, gender: Gender.male, traits: <String>{look}),
        )
        .single
        .image;
    expect(piece('A', 'hat'), same(one));
    expect(piece('B', 'hat'), same(two));
    expect(piece('C', 'hat'), same(one));
    expect(piece('S', 'hat'), same(one));
    expect(piece('B', 'glasses'), same(two));
    // No drawing of a look: the game draws its stand-in.
    expect(piece('A', 'scarf'), isNull);
    // With the art of today a person's hat depends on the letter alone.
    Piece wearing(String id) => pieceOf(
      art,
      Person(id: id, name: 'Anna', gender: Gender.female, traits: all),
      Mode.detective,
      ruby,
      heads: true,
    );
    expect(
      wearing('A').looks.first.image,
      isNot(same(wearing('B').looks.first.image)),
    );
    // Round the series of the hats that are drawn, however many: the
    // letter one series on has the same hat again.
    final hats = art.seriesOf('hat');
    expect(hats, greaterThan(1));
    expect(
      wearing('A').looks.first.image,
      same(wearing(String.fromCharCode(65 + hats)).looks.first.image),
    );

    // And it paints: every look, as a stand-in and as a drawing, on a head
    // and on a disc, silent or not, at the size of a small square and of a
    // card.
    const vera = Person(
      id: 'V',
      name: 'Vera',
      gender: Gender.female,
      traits: all,
      isSilent: true,
    );
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    for (final radius in <double>[8, 22]) {
      for (final piece in <Piece>[
        wearing('A'),
        pieceOf(art, anna, Mode.cat, catFinds.first, heads: true),
        pieceOf(art, anna, Mode.detective, ruby, heads: false),
        pieceOf(null, anna, Mode.christmas, star, heads: false),
        pieceOf(art, vera, Mode.detective, ruby, heads: true),
        pieceOf(art, vera, Mode.detective, ruby, heads: false),
        pieceOf(art, vera, Mode.detective, detectiveFinds[1], heads: true),
        Piece.head(
          one,
          null,
          looks: const <PieceLook>[
            PieceLook('hat'),
            PieceLook('glasses'),
            PieceLook('scarf'),
          ],
        ),
      ]) {
        paintPiece(
          canvas,
          Offset(radius, radius),
          radius,
          piece,
          Colors.teal,
          'A',
        );
      }
    }
    recorder.endRecording().dispose();
  });

  testWidgets('a long object has a drawing for the way it lies, in one of '
      'its variants, or its first drawing turned', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    // How an object lies, from its squares (row, column).
    expect(lieOf(<(int, int)>[(2, 3), (2, 4)]), Lie.h);
    expect(lieOf(<(int, int)>[(2, 3), (2, 4), (2, 5)]), Lie.h);
    expect(lieOf(<(int, int)>[(2, 3), (3, 3)]), Lie.v);
    expect(lieOf(<(int, int)>[(1, 3), (2, 3), (3, 3)]), Lie.v);
    // A corner piece is named by the quarter it leaves EMPTY.
    expect(lieOf(<(int, int)>[(0, 0), (1, 0), (1, 1)]), Lie.ne);
    expect(lieOf(<(int, int)>[(0, 0), (0, 1), (1, 0)]), Lie.se);
    expect(lieOf(<(int, int)>[(0, 0), (0, 1), (1, 1)]), Lie.sw);
    expect(lieOf(<(int, int)>[(0, 1), (1, 0), (1, 1)]), Lie.nw);
    // The same whatever the order of the squares, and wherever it stands.
    expect(lieOf(<(int, int)>[(5, 8), (4, 7), (5, 7)]), Lie.ne);
    expect(
      <Lie>[
        for (final l in Lie.values)
          if (l.corner) l,
      ],
      <Lie>[Lie.ne, Lie.se, Lie.sw, Lie.nw],
    );

    final h1 = art.wide('bed')!;
    final h2 = art.wide('two-seat sofa')!;
    final v1 = art.wide('boat')!;
    final first = art.wide('car')!;
    final some = Art(<String, ui.Image>{
      'wide/bed': first,
      'wide/bed_h1': h1,
      'wide/bed_h2': h2,
      'wide/bed_v1': v1,
      'wide/nook': first,
      'wide/nook_sw1': h1,
    });
    // Lying across: one of the two variants, by the pick, never turned.
    expect(some.long('bed', Lie.h, 0)!.image, same(h1));
    expect(some.long('bed', Lie.h, 1)!.image, same(h2));
    expect(some.long('bed', Lie.h, 2)!.image, same(h1));
    expect(some.long('bed', Lie.h, 1)!.turns, 0);
    // Lying down: its own drawing, the only one there is, as it is.
    for (final pick in <int>[0, 1, 7]) {
      expect(some.long('bed', Lie.v, pick)!.image, same(v1));
      expect(some.long('bed', Lie.v, pick)!.turns, 0);
    }
    // A corner piece with a drawing for one way: that way as it is, the
    // other three from the first drawing, turned.
    expect(some.long('nook', Lie.sw, 3)!.image, same(h1));
    expect(some.long('nook', Lie.sw, 3)!.turns, 0);
    expect(some.long('nook', Lie.ne, 0)!.image, same(first));
    expect(some.long('nook', Lie.ne, 0)!.turns, 0);
    expect(some.long('nook', Lie.se, 0)!.turns, 1);
    expect(some.long('nook', Lie.nw, 0)!.image, same(first));
    expect(some.long('nook', Lie.nw, 0)!.turns, 3);
    // Only the first drawing: turned a quarter to lie down.
    final old = Art(<String, ui.Image>{'wide/bed': first});
    expect(old.long('bed', Lie.h, 5)!.turns, 0);
    expect(old.long('bed', Lie.v, 5)!.image, same(first));
    expect(old.long('bed', Lie.v, 5)!.turns, 1);
    // No drawing at all: the placeholder shape.
    expect(old.long('wardrobe', Lie.h, 0), isNull);
    expect(old.wideName('wardrobe'), isNull);
    // No first drawing (owner, 2026-12-13: the old ones left the game): the
    // first way's own drawing stands in for it, turned where a way has
    // none; else that way's blank (a counter).
    final kept = Art(<String, ui.Image>{
      'wide/bed_h1': h1,
      'wide/till_counter_h1_blank': h2,
    });
    expect(kept.wideName('bed'), 'wide/bed_h1');
    expect(kept.wide('bed'), same(h1));
    expect(kept.long('bed', Lie.v, 0)!.image, same(h1));
    expect(kept.long('bed', Lie.v, 0)!.turns, 1);
    expect(kept.long('bed', Lie.v, 0)!.name, 'wide/bed_h1');
    expect(kept.wideName('till counter'), 'wide/till_counter_h1_blank');
    expect(kept.long('till counter', Lie.h, 1)!.image, same(h2));
    // The plank bridge, drawn per way only: its drawings by variant.
    final bridge = Art(<String, ui.Image>{
      'objects/plank_bridge_h': h1,
      'objects/plank_bridge_v': v1,
    });
    expect(bridge.objectName('plank bridge'), 'objects/plank_bridge_h');
    expect(bridge.objectName('plank bridge', 1), 'objects/plank_bridge_v');
    expect(bridge.object('plank bridge'), same(h1));

    // Today's art: a lying bed has its own drawing; a standing one is
    // still the first drawing turned (its sheet is asked for).
    expect(art.long('bed', Lie.h, 0)!.turns, 0);
    expect(art.long('bed', Lie.v, 0)!.turns, exists('wide/bed_v1') ? 0 : 1);
    expect(art.long('corner sofa', Lie.ne, 0)!.turns, 0);
  });

  test('APP-UX-013 objects drawn alike alternate in a room and differ '
      'where they touch', () {
    final c = parseCase(_variantRoom);
    int square(int r, int k) => c.grids.first.cellAt[r - 1][k - 1];
    final v = variantsOf(c);
    // Every object has a variant, by its first square.
    expect(v.length, objectsOf(c).length);
    // Beds lying across in the House: 0, 1, then the third touches the
    // first (0) and so takes 1 although the room would give it 0.
    expect(v[square(1, 1)], 0);
    expect(v[square(1, 3)], 1);
    expect(v[square(2, 1)], 1);
    // A bed lying down is another drawing: it starts its own count.
    expect(v[square(4, 4)], 0);
    // Hay bales: the House's one 0; the Yard's first touches it across
    // the wall and so takes 1; the next in the Yard alternates to 0.
    expect(v[square(1, 5)], 0);
    expect(v[square(2, 5)], 1);
    expect(v[square(3, 2)], 0);
    // The same on every call.
    expect(variantsOf(c), v);
    // No two touching objects drawn alike share a variant.
    final groups = objectsOf(c);
    for (final a in groups) {
      for (final b in groups) {
        if (identical(a, b) || c.cells[a.first].kind != c.cells[b.first].kind) {
          continue;
        }
        final touch = a.any(
          (int x) => Side.values.any((Side s) => b.contains(c.neighbor(x, s))),
        );
        final alike =
            (a.length > 1) == (b.length > 1) &&
            (a.length == 1 ||
                lieOf(<(int, int)>[
                      for (final x in a) (c.cells[x].row, c.cells[x].col),
                    ]) ==
                    lieOf(<(int, int)>[
                      for (final x in b) (c.cells[x].row, c.cells[x].col),
                    ]));
        if (touch && alike) {
          expect(v[a.first], isNot(v[b.first]), reason: '$a $b');
        }
      }
    }
  });

  testWidgets('APP-UX-013 a one-square object shows its second drawing '
      'for variant 1 when there is one', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    // Stand-ins: two different drawings of the game.
    final one = art.object('crate')!;
    final two = art.object('stool')!;
    final both = Art(<String, ui.Image>{
      'objects/hay_bale': one,
      'objects/hay_bale_2': two,
      'objects/crate': one,
    });
    expect(both.object('hay bale'), same(one));
    expect(both.object('hay bale', 0), same(one));
    expect(both.object('hay bale', 1), same(two));
    expect(both.object('hay bale', 2), same(one));
    // One drawing only: it is shown for both.
    expect(both.object('crate', 1), same(one));
    expect(both.object('barrel', 1), isNull);
  });

  testWidgets('APP-UX-013 a one-square object drawn three times shows its '
      'third drawing for variant 2 (TODO 228)', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    // The control desk of the modern Engine (2026-12-04): three drawings,
    // all three different and all three shown.
    final desks = <ui.Image?>[
      for (var v = 0; v < 3; v++) art.object('control desk', v),
    ];
    expect(desks, everyElement(isNotNull));
    expect(desks.toSet().length, 3);
    expect(art.objectName('control desk', 2), 'objects/control_desk_3');
    // Stand-ins: a kind with a third drawing, and one with two.
    final one = art.object('crate')!;
    final two = art.object('stool')!;
    final three = art.object('small table')!;
    final some = Art(<String, ui.Image>{
      'objects/hay_bale': one,
      'objects/hay_bale_2': two,
      'objects/hay_bale_3': three,
      'objects/crate': one,
      'objects/crate_2': two,
    });
    expect(some.object('hay bale', 2), same(three));
    expect(some.object('hay bale', 1), same(two));
    expect(some.object('crate', 2), same(one));
    expect(some.object('crate', 3), same(two));
  });

  test('APP-UX-013 the kinds drawn three times are those with a third '
      'drawing in the art (TODO 228)', () {
    final third = <String>{
      for (final f in Directory('assets/art/objects').listSync())
        if (f.path.endsWith('_3.png'))
          f.uri.pathSegments.last.replaceAll('_3.png', ''),
    };
    expect(third, <String>{
      for (final k in oneSquareDrawings.keys) k.replaceAll(' ', '_'),
    });
    for (final k in oneSquareDrawings.keys) {
      for (var n = 1; n <= oneSquareDrawings[k]!; n++) {
        final file = n == 1 ? k : '${k}_$n';
        expect(
          File('assets/art/objects/${file.replaceAll(' ', '_')}.png')
              .existsSync(),
          isTrue,
          reason: file,
        );
      }
    }
  });

  testWidgets('GEN-043 GEN-059 a thing is its own drawing or none, never '
      'the mouse; the mouse is lettered', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    const piece = Person(
      id: 'V',
      name: 'Vera',
      gender: Gender.female,
      isSilent: true,
    );
    const ann = Person(id: 'A', name: 'Ann', gender: Gender.female);
    final mouse = art.token(piece, Mode.cat);
    expect(mouse, isNotNull);
    // The mouse is the one lettered drawing: its mode's figure.
    expect(art.token(piece, Mode.cat, catFinds.first), same(mouse));
    expect(hasLetter(piece, catFinds.first), isTrue);
    expect(pieceLetter(piece, catFinds.first), '?');
    // Every other find, the ruby first, is a thing (GEN-059).
    final things = <(Mode, Find)>[
      for (final f in detectiveFinds) (Mode.detective, f),
      for (final f in catFinds.skip(1)) (Mode.cat, f),
    ];
    expect(things, hasLength(19));
    // Some drawing that is no find (a person's whole figure until those
    // were taken out on 2026-12-11).
    final victim = art.object('crate');
    for (final (mode, find) in things) {
      // Drawn or not, it is never somebody else's drawing, and the others
      // keep their own.
      final token = art.token(piece, mode, find);
      expect(token, drawn('things', thingFile(find.key)) ? isNotNull : isNull);
      // Not drawn yet (the ruby, 2026-12-02): a lettered disc in the gold
      // ring until it is.
      if (token == null) {
        final disc = pieceOf(art, piece, mode, find, heads: true);
        expect(disc.image, isNull, reason: find.key);
        expect(disc.silent, isTrue, reason: find.key);
      }
      expect(token, isNot(same(victim)));
      expect(token, isNot(same(mouse)));
      expect(art.token(ann, mode, find), same(art.token(ann, mode)));
      expect(hasLetter(piece, find), isFalse);
      expect(hasLetter(ann, find), isTrue);
      // Its letter is "?" in every mode (R21, 2026-12-09; its id "V" from
      // problem 32 until then).
      expect(pieceLetter(piece, find), '?');
      expect(pieceLetter(ann, find), 'A');
      final own = Art(<String, ui.Image>{
        'things/${thingFile(find.key)}': victim!,
      });
      expect(own.token(piece, mode, find), same(victim));
      // Its drawing with heads; its letter in the letters view; its
      // drawing again on a printed map.
      expect(pieceOf(own, piece, mode, find, heads: true).image, same(victim));
      final lettered = pieceOf(own, piece, mode, find, heads: false);
      expect(lettered.image, isNull);
      expect(lettered.silent, isTrue);
      expect(
        pieceOf(own, piece, mode, find, heads: false, drawnThing: true).image,
        same(victim),
      );
    }
  });

  testWidgets('a bundle that cannot be read leaves the placeholders', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(() => Art.load(_Broken()));
    expect(Art.loaded.value, isNull);
  });

  testWidgets('cases draw with the art, upright objects and doors too', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value;
    expect(art, isNotNull);
    expect(art!.count, greaterThan(60));
    expect(art.floor('Kitchen'), isNotNull);
    expect(art.object('hay bale'), isNotNull);
    expect(art.wide('bed'), isNotNull);
    expect(art.long('bed', Lie.h, 0), isNotNull);

    final shots = Platform.environment['RUBY_SHOTS'];
    if (shots != null) {
      // Real letters in the pictures instead of the test font's boxes.
      final font = File('C:/Windows/Fonts/arial.ttf');
      if (font.existsSync()) {
        final loader = FontLoader('Roboto')
          ..addFont(
            Future<ByteData>.value(font.readAsBytesSync().buffer.asByteData()),
          );
        await tester.runAsync(loader.load);
      }
    }

    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final wanted = <String, bool Function(CaseDef)>{
      'upright': hasUpright,
      'door': (CaseDef c) => c.openings.any((Opening o) => o.isDoor),
      'window': (CaseDef c) => c.openings.any((Opening o) => !o.isDoor),
      'traits': (CaseDef c) => c.people.any((Person p) => p.traits.length == 3),
      'corner': (CaseDef c) =>
          objectsOf(c).any((List<int> g) => g.length == 3 && !inLine(c, g)),
      // An object whose drawing is awaited; with none awaited, the last
      // to be drawn (the big rock, 2026-12-01).
      'awaited': (CaseDef c) => c.kinds.any(
        (ObjectKind k) =>
            awaited.isEmpty ? k.name == 'big rock' : awaited.contains(k.name),
      ),
    };
    final jobs = <String, (List<String>, int, Mode)>{
      for (final entry in wanted.entries)
        entry.key: () {
          final (pack, index, _) = firstCase(entry.value);
          return (pack, index, Mode.detective);
        }(),
      'cats': () {
        final (pack, index, _) = firstCase(wanted['traits']!);
        return (pack, index, Mode.cat);
      }(),
      // A case about a thing, for the detective and for the cats.
      'wallet': () {
        final (pack, index, _) = firstCase(
          (CaseDef c) => findOf(c).key == 'wallet' && c.people.length > 5,
        );
        return (pack, index, Mode.detective);
      }(),
      'kitten': () {
        final (pack, index, _) = firstCase(
          (CaseDef c) =>
              findOf(c, Mode.cat).key == 'kitten' && c.people.length > 5,
        );
        return (pack, index, Mode.cat);
      }(),
      // One Christmas case of every place.
      for (var i = 20; i < 24; i++)
        'christmas_$i': (christmasPackCases, i, Mode.christmas),
      // A Christmas case with all three looks and a reindeer, and one
      // that lost the thing whose drawing is awaited.
      'christmas_looks': (
        christmasPackCases,
        christmasPackCases.indexWhere((String t) {
          final c = parseCase(t);
          return c.people.any((Person p) => reindeer.contains(p.name)) &&
              allLooks.every(
                (String look) =>
                    c.people.any((Person p) => p.traits.contains(look)),
              );
        }),
        Mode.christmas,
      ),
      'christmas_awaited': (
        christmasPackCases,
        christmasPackCases.indexWhere(
          // The thing whose drawing is awaited; with none awaited, the
          // last to be drawn.
          (String t) => t.contains(
            '\nlost '
            '${awaitedLost.isEmpty ? lostThings.last : awaitedLost.first}\n',
          ),
        ),
        Mode.christmas,
      ),
    };
    for (final entry in jobs.entries) {
      final (pack, index, mode) = entry.value;
      final c = parseCase(pack[index]);
      Progress.setMode(mode);
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: MaterialApp(
            theme: ThemeData(fontFamily: 'Roboto'),
            home: CaseScreen(pack: pack, index: index),
          ),
        ),
      );
      await tester.pumpAndSettle();
      // Everyone but the victim on their square, through the grid.
      for (var p = 0; p < c.people.length; p++) {
        final x = c.cells[c.solution![p]];
        final finder = find.byKey(ValueKey<String>('grid-${x.grid}'));
        final box = tester.getRect(finder);
        final g = GridGeometry(c.grids[x.grid], box.size);
        await tester.tapAt(box.topLeft + g.rectOf(x.row, x.col).center);
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull, reason: entry.key);
      // Area names are painted on every grid (their tabs are the only
      // paths drawn; an object's own squares are a clip). Their place in
      // the order, over the people since 2026-12-03 and over the doors and
      // windows since 2026-12-10, is checked with the art in
      // `test/widgets/board_order_test.dart`.
      for (var g = 0; g < c.grids.length; g++) {
        final calls = <Symbol>[];
        expect(
          find.descendant(
            of: find.byKey(ValueKey<String>('grid-$g')),
            matching: find.byType(CustomPaint),
          ),
          paints..everything((Symbol method, List<dynamic> _) {
            calls.add(method);
            return true;
          }),
        );
        expect(calls, contains(#drawPath), reason: entry.key);
      }
      if (shots != null) {
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          Directory(shots).createSync(recursive: true);
          File('$shots/art_${entry.key}.png')
              .writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }
    }
  });

  testWidgets('APP-UX-019 every drawing of the grid is stored at its own '
      'resolution: whole squares of one pixel size, 16 to 128 a square', (
    WidgetTester tester,
  ) async {
    // tool/normalise_art.py (owner, 2026-12-04: "decrease sprite size"):
    // a drawing finer than 80 art pixels a square is brought to 80, a
    // coarser one is kept on its own grid; the game draws each whole into
    // its rectangle, so only the shape matters: a one-square drawing is
    // square, a long one two or three squares by one.
    // Since 2026-12-11 the Detective redraw is in as drafts (docs/Art.md
    // 12.67): its drawings, marked "how": "grid32" in assets/art/sizes.json,
    // are on the guide's grid of 32 art pixels a square with a rise of up to
    // 10 above their squares (docs/ArtStyle.md 1, 9; the view's `gridRise`),
    // so a one-square drawing may be 32 x 42 and a long one 64 x 42 or
    // 32 x 74. They are checked on that grid; every other drawing as before.
    final sizes =
        (jsonDecode(File('assets/art/sizes.json').readAsStringSync())
                as Map<String, dynamic>)['files']
            as Map<String, dynamic>;
    // Since 2026-12-12 the PixelLab drawings, "how": "pixellab64", on the
    // grid of 64 a square with a rise of up to a square (docs/Art.md 13;
    // the view's `artGridOf`).
    int? gridOf(String key) =>
        switch ((sizes[key] as Map<String, dynamic>?)?['how']) {
          'grid32' => 32,
          'pixellab64' => 64,
          _ => null,
        };
    await tester.runAsync(() async {
      for (final folder in <String>[
        'objects',
        'wide',
        'floors',
        'things',
        'cats',
        'christmas',
        'people_heads',
        'cats_heads',
        'christmas_heads',
        'overlays',
      ]) {
        for (final f in Directory('assets/art/$folder').listSync()) {
          if (!f.path.endsWith('.png')) continue;
          final image = await imageOf(f.path);
          final (w, h) = (image.width, image.height);
          final key = '$folder/${f.uri.pathSegments.last}';
          final grid = gridOf(key);
          if (grid != null && (folder == 'objects' || folder == 'wide')) {
            final entry = sizes[key] as Map<String, dynamic>;
            final squares = (entry['squares'] as List<dynamic>).cast<int>();
            final rise = entry['rise'] as int;
            expect(w, grid * squares[0], reason: '${f.path}: $w x $h');
            expect(h, grid * squares[1] + rise, reason: '${f.path}: $w x $h');
            expect(
              rise,
              inInclusiveRange(0, grid == 32 ? 10 : 64),
              reason: f.path,
            );
            if (folder == 'objects') {
              expect(squares, <int>[1, 1], reason: f.path);
            } else {
              final long = math.max(squares[0], squares[1]);
              final short = math.min(squares[0], squares[1]);
              // Two or three squares in a line, or an L of 2 x 2.
              expect(
                (short == 1 && long >= 2 && long <= 3) ||
                    (short == 2 && long == 2),
                isTrue,
                reason: '${f.path}: $squares',
              );
            }
            continue;
          }
          final side = math.min(w, h);
          final long = math.max(w, h);
          expect(long % side, 0, reason: '${f.path}: $w x $h');
          expect(
            long ~/ side,
            folder == 'wide' ? inInclusiveRange(1, 3) : 1,
            reason: '${f.path}: $w x $h',
          );
          // A square file under wide/ is an L of 2 x 2 squares (docs/Art.md
          // section 7): two squares to a side (2026-12-05, the run).
          final squares = folder == 'wide' && w == h ? 2 : 1;
          expect(side % squares, 0, reason: '${f.path}: $w x $h');
          expect(side ~/ squares, inInclusiveRange(16, 128), reason: f.path);
        }
      }
    });
  });
}

Future<ui.Image> imageOf(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  return (await codec.getNextFrame()).image;
}

/// The pixels of an image file, four bytes each: red, green, blue, alpha.
Future<Uint8List> pixelsOf(String path) async {
  final image = await imageOf(path);
  final data = await image.toByteData();
  return data!.buffer.asUint8List();
}

class _Broken extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) => throw StateError('no bundle');
}

/// Beds and hay bales placed to try every part of the variant rule
/// (APP-UX-013): three beds across in the House, the third touching the
/// first; a bed lying down; a hay bale in the House touched across the wall
/// by one in the Yard, and a second Yard bale on its own.
const String _variantRoom = '''
case variants
title Variants
setting farm
area H House
area Y Yard
kind b sit bed
kind h block hay bale
grid Farm 5 5
Hb1 Hb1 Hb2 Hb2 Hh.
Hb3 Hb3 Y.. Y.. Yh.
Y.. Yh. Y.. Y.. Y..
Y.. Y.. Y.. Yb4 Y..
Y.. Y.. Y.. Yb4 Y..
person A Adam m
person B Bea f
person C Carl m
person D Dora f
victim V Viola f
''';
