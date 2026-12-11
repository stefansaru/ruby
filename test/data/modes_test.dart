// The three modes' places and packs (GEN-061) and the kinds and rooms that
// wait for their drawings (GEN-064). Owner, 2026-12-02: three modes, "each
// with its own cases"; the new kinds "must not enter packs until their
// drawings exist".
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/data/title_words.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';

final RegExp _setting = RegExp(r'^setting (\S+)$', multiLine: true);
final RegExp _kind = RegExp(r'^kind \S+ \w+ (.+)$', multiLine: true);
final RegExp _area = RegExp(r'^area \S+ (.+)$', multiLine: true);

/// Every pack of every mode, by mode.
Map<Mode, List<String>> packsByMode() => <Mode, List<String>>{
  Mode.detective: <String>[for (final p in casePacks.values) ...p],
  Mode.cat: catPackCases,
  Mode.christmas: christmasPackCases,
};

void main() {
  group('GEN-061 the places of each mode', () {
    test('GEN-061 twelve places a mode, in the order of the places spec; '
        'Detective and Cats then the three Vintage places (2026-12-11)', () {
      expect(settings.map((SettingDef s) => s.name), <String>[
        'Home', 'Beach', 'Forest', 'City', 'Farm', 'School', 'Train', //
        'Ship', 'Camp', 'Hotel', 'Park', 'Museum', //
        'Steam Train', 'Ocean Liner', 'Grand Hotel', //
      ]);
      expect(catSettings.map((SettingDef s) => s.name), <String>[
        'Home', 'Farm', 'Park', 'City', 'School', 'Ship', 'Beach', //
        'Flower Market', 'Paris', 'Apartment Building', //
        'Cat Cafe', 'Rooftops', //
        'Steam Train', 'Ocean Liner', 'Grand Hotel', //
      ]);
      expect(todaySettings, settings.take(12));
      expect(catTodaySettings, catSettings.take(12));
      expect(christmasSettings.map((SettingDef s) => s.name), <String>[
        'Cabin', 'Workshop', 'Stable', 'Village', 'Winter Town', //
        'Winter City', 'Ski Slope', 'Frozen Lake', "Grandma's House", //
        'Snow Train', 'Winter Park', 'School', //
      ]);
      for (final s in christmasSettings) {
        expect(s.christmas, isTrue, reason: s.id);
      }
      for (final s in <SettingDef>[...settings, ...catSettings]) {
        expect(s.christmas, isFalse, reason: s.id);
      }
    });

    test('GEN-061 the cats roam five Detective places as they are, and '
        'every place there is has an id of its own', () {
      for (final id in catSharedPlaces) {
        final detective = settings.firstWhere((SettingDef s) => s.id == id);
        expect(
          identical(
            catSettings.firstWhere((SettingDef s) => s.id == id),
            detective,
          ),
          isTrue,
          reason: id,
        );
      }
      final ids = <String>[for (final s in allSettings) s.id];
      expect(ids.toSet().length, ids.length);
      for (final s in <SettingDef>[...catSettings, ...christmasSettings]) {
        expect(allSettings, contains(s), reason: s.id);
        expect(findSetting(s.id), same(s), reason: s.id);
      }
      // The waiting places that joined a mode left the waiting list.
      final waiting = <String>{for (final s in moreSettings) s.id};
      for (final id in <String>[
        'flats', 'paris', 'flowers', 'wintertown', 'wintercity', 'ski', //
        'frozenlake', //
      ]) {
        expect(waiting, isNot(contains(id)), reason: id);
      }
    });

    test('GEN-061 every room of every mode has a floor that is drawn', () {
      const drawn = <String>{
        'wood', 'carpet', 'stone', 'concrete', 'cobble', 'deck', 'metal', //
        'grass', 'meadow', 'soil', 'forest', 'sand', 'rock', 'path', //
        'water', 'tile', 'snow', 'snowy_forest', 'snowy_path', 'ice', //
        'straw', 'festive_carpet', 'roof_tiles', //
      };
      for (final s in <SettingDef>[...catSettings, ...christmasSettings]) {
        for (final a in s.areas) {
          expect(
            drawn,
            contains(floorOf(a.name, s.id)),
            reason: '${s.id} ${a.name}',
          );
        }
      }
      expect(floorOf('Bus Stop', 'wintercity'), 'snowy_path');
      expect(floorOf('Bus Stop', 'london'), 'path');
      expect(floorOf('Living Room', 'grandma'), 'festive_carpet');
      expect(floorOf('Playground', 'winterpark'), 'snow');
    });

    test('GEN-061 every case of a pack takes place in a place of its mode, '
        'and the case list of each mode holds six levels of a hundred', () {
      packsByMode().forEach((Mode mode, List<String> pack) {
        final ids = <String>{for (final s in placesOf(mode)) s.id};
        // Six levels of two hundred since 2026-12-09 (a hundred before).
        expect(pack, hasLength(1200), reason: mode.name);
        for (final text in pack) {
          final id = readHeader(text).id;
          // A book's case says its story in its id too ("book-cat-03-11";
          // GEN-085, 2026-12-09).
          if (id.startsWith('book-')) {
            expect(id, startsWith('book-${mode.name}-'), reason: id);
          } else {
            expect(modeOfId(id), mode, reason: id);
          }
          expect(
            ids,
            contains(_setting.firstMatch(text)!.group(1)),
            reason: id,
          );
        }
      });
      for (final level in catPacks.values) {
        expect(level, hasLength(200));
      }
    });

    test('GEN-061 a Cats case is named after its find, the ten in equal turn, '
        'and no two titles of a level are the same', () {
      final perLevel = <String, Map<String, int>>{};
      for (final text in catPackCases) {
        final c = parseCase(text);
        final find = findOf(c, Mode.cat);
        expect(
          c.title,
          contains(' ${findTitleNoun(find.name)} in the '),
          reason: c.id,
        );
        // A book case in the pack (GEN-085) takes its find from its number
        // in the book; a generator's case from its slot number.
        final book = c.id.startsWith('book-');
        final level = book
            ? catPacks.entries
                  .firstWhere(
                    (MapEntry<String, List<String>> e) =>
                        e.value.contains(text),
                  )
                  .key
            : c.id.split('-')[1];
        if (!book) {
          final number = int.parse(c.id.split('-').last);
          expect(find.name, catFinds[(number - 1) % catFinds.length].name);
        }
        (perLevel[level] ??= <String, int>{}).update(
          find.key,
          (int n) => n + 1,
          ifAbsent: () => 1,
        );
      }
      // The ten in equal turn by the slot's number; a level of two hundred
      // with the book's cases among it has every find about twenty times
      // (the slots a book case stands in are not made, GEN-085).
      for (final counts in perLevel.values) {
        expect(counts.length, catFinds.length);
        for (final n in counts.values) {
          expect(n, inInclusiveRange(12, 28), reason: '$counts');
        }
      }
      expect(findTitleNoun('ball of wool'), 'Ball of Wool');
      expect(findTitleNoun('cat treat bag'), 'Cat Treat Bag');
      expect(catTitleAdjectives.toSet(), hasLength(catTitleAdjectives.length));
      // No title twice in the pack, each names its find with an adjective
      // that fits it and an area (GEN-033 as amended on 2026-12-03).
      final titles = <String>{};
      for (final pack in catPacks.values) {
        for (final text in pack) {
          final c = parseCase(text);
          expect(titleFault(c), isNull, reason: c.id);
          expect(titles.add(c.title), isTrue, reason: c.title);
        }
      }
    });

    test('GEN-061 the honest check refuses a Cats case in a Detective-only '
        'place or with a title that does not name its find', () {
      final text = catPackCases.first;
      expect(checkShipped(text, Tier.tutorial), isNull);
      final title = readHeader(text).title;
      expect(
        checkShipped(
          text.replaceFirst('title $title', 'title The Sleepy Sock'),
          Tier.tutorial,
        ),
        contains('does not name'),
      );
      final place = _setting.firstMatch(text)!.group(1)!;
      expect(
        checkShipped(
          text.replaceFirst('setting $place', 'setting camp'),
          Tier.tutorial,
        ),
        contains('not a place of its mode'),
      );
      expect(modeOfId('cat-huge-041'), Mode.cat);
      expect(modeOfId('random-cat-huge-41'), Mode.cat);
      expect(modeOfId('random-christmas-easy-9'), Mode.christmas);
      expect(modeOfId('easy-003'), Mode.detective);
      expect(modeOfId('lesson-01'), isNull);
    });

    test('GEN-061 a place that cannot hold two grids gives its turn to the '
        'next', () {
      final cafe = catSettings.firstWhere((SettingDef s) => s.id == 'catcafe');
      // While the Nap Room waited (until 2026-12-03) the Cat Cafe had two
      // rooms upstairs, too few for a grid of four by four, and slot 59 of
      // the hard level went to the Rooftops. Since the fifteen places of
      // 2026-12-11 the Cat Cafe's turn in the hard level's two grids of four
      // by four is slot 116.
      final before = SettingDef(
        cafe.id,
        cafe.name,
        cafe.gridNames,
        <AreaSpec>[
          for (final a in cafe.areas)
            if (a.name != 'Nap Room' && a.name != 'Play Room') a,
        ],
        cafe.kinds,
        cafe.titles,
      );
      expect(holdsShape(before, const <(int, int)>[(4, 4), (4, 4)]), isFalse);
      expect(holdsShape(before, const <(int, int)>[(8, 8)]), isTrue);
      expect(catSlot(Tier.hard, 116, reseed: 0).setting, 'catcafe');
      expect(catSlot(Tier.hard, 116, reseed: 0).grids, hasLength(2));
      // Every place of every mode holds two grids today.
      for (final s in <SettingDef>[
        ...settings,
        ...catSettings,
        ...christmasSettings,
      ]) {
        expect(
          holdsShape(s, const <(int, int)>[(4, 4), (4, 4)]),
          isTrue,
          reason: s.id,
        );
      }
    });

    test('GEN-061 a case made on request takes a place of the mode of its '
        'door, and a Cats one names its find', () {
      for (final mode in Mode.values) {
        final cfg = randomConfigFor(mode, Tier.easy, 7);
        expect(
          placesOf(mode).map((SettingDef s) => s.id),
          contains(cfg.setting),
          reason: mode.name,
        );
        expect(modeOfId(cfg.id), mode, reason: cfg.id);
      }
      final cfg = randomCatConfig(Tier.easy, 12);
      final made = generateCase(cfg).result!;
      expect(findOf(made, Mode.cat).name, cfg.find);
      expect(checkShipped(writeCase(made), Tier.easy), isNull);
    });
  });

  group('GEN-064 what waits for its drawing', () {
    // None since the drawings of 2026-12-03 (input/new17).
    const awaitedKinds = <String>{};
    // Drawn on the night of 2026-12-02 (docs/Art.md 12.25) and kinds since
    // 2026-12-03: in no place's `awaited` any more.
    const drawnSince = <String>{
      'snow bank', 'tool bench', 'cat tunnel', 'skylight', //
      'scratching post', 'cat bed', 'food bowl', 'cardboard box', 'chimney', //
      // And of 2026-12-03 (docs/Art.md 12.27).
      // (The coal heap of that day left both Engines, and the packs, on
      // 2026-12-04: problem 66, "Modern in both trains".)
      'ice sculpture', 'stalagmites', 'cat tree', //
      'window seat', 'washing line', //
      // And of the afternoon of 2026-12-03 (input/new17): the train's own
      // (owner, problems 52 and 60), the toboggan, the feed bin and the
      // hotel's reception desk.
      'bunk berth', 'seat pair table', 'luggage rack', 'dining table', //
      'toboggan', 'feed bin', 'reception desk', //
    };

    test('GEN-064 the awaited kinds have codes of their own and are listed '
        'only in rooms that await them', () {
      final seen = <String>{};
      for (final s in allSettings) {
        final codes = <String>{for (final k in s.kinds) k.code};
        final names = <String>{for (final k in s.kinds) k.name};
        final waiting = <String>{for (final k in s.awaited) k.code};
        expect(codes.intersection(waiting), isEmpty, reason: s.id);
        expect(
          codes.length + waiting.length,
          // Letters of both cases and digits since 2026-12-11 (TODO 337).
          lessThanOrEqualTo(62),
          reason: s.id,
        );
        for (final k in s.awaited) {
          seen.add(k.name);
          expect(names, isNot(contains(k.name)), reason: '${s.id} ${k.name}');
          expect(awaitedKinds, contains(k.name), reason: k.name);
        }
        for (final a in <AreaSpec>[...s.areas, ...s.awaitedAreas]) {
          for (final code in a.awaits.split('')) {
            expect(waiting, contains(code), reason: '${s.id} ${a.name} $code');
          }
          for (final code in a.kinds.split('')) {
            expect(codes, contains(code), reason: '${s.id} ${a.name} $code');
          }
        }
      }
      expect(seen, awaitedKinds);
      // Their shapes and meanings, as the art plan of 2026-12-02 has them.
      KindSpec spec(String name) => allSettings
          .expand((SettingDef s) => <KindSpec>[...s.awaited, ...s.kinds])
          .firstWhere((KindSpec k) => k.name == name);
      for (final name in <String>['window seat', 'toboggan', 'cat bed']) {
        expect(spec(name).sit, isTrue, reason: name);
      }
      expect(spec('toboggan').once, isTrue);
      expect(spec('ice sculpture').once, isTrue);
      for (final name in <String>['toboggan', 'snow bank', 'ice sculpture']) {
        expect(onIce, contains(name));
      }
      for (final name in drawnSince) {
        expect(objectShapes(name), isNotEmpty, reason: name);
      }
    });

    test('GEN-064 the train kinds have the footprints ART drew, and the two '
        'with a back turn it to the wall', () {
      // Owner, 2026-12-03, problems 52 and 60; drawn the same day.
      final train = findSetting('train')!;
      final snow = findSetting('snowtrain')!;
      KindSpec kind(SettingDef s, String name) =>
          s.kinds.firstWhere((KindSpec k) => k.name == name);
      for (final s in <SettingDef>[train, snow]) {
        for (final k in trainKinds) {
          expect(kind(s, k.name), same(k), reason: '${s.id} ${k.name}');
        }
      }
      KindSpec own(String name) =>
          trainKinds.firstWhere((KindSpec k) => k.name == name);
      expect(own('bunk berth').sit, isTrue);
      expect(own('bunk berth').shape, Shape.two);
      expect(own('seat pair table').sit, isTrue);
      expect(own('seat pair table').shape, Shape.two);
      expect(own('luggage rack').sit, isFalse);
      expect(own('luggage rack').shape, Shape.one);
      expect(own('dining table').sit, isFalse);
      expect(own('dining table').shape, Shape.one);
      expect(
        backedKinds,
        containsAll(<String>['bunk berth', 'seat pair table']),
      );
      // The Sleeper sleeps on its berths; nothing a train lists is a sofa,
      // a bed, a rug or a long bench.
      for (final s in <SettingDef>[train, snow]) {
        final sleeper = s.areas.firstWhere((AreaSpec a) => a.name == 'Sleeper');
        expect(sleeper.needs(kind(s, 'bunk berth')), isTrue);
        for (final a in s.areas) {
          for (final k in s.kinds.where(a.allows)) {
            expect(
              <String>{
                'two-seat sofa',
                'long sofa',
                'bed',
                'round rug',
                'long rug',
                'long bench', //
              },
              isNot(contains(k.name)),
              reason: '${s.id} ${a.name}',
            );
          }
        }
      }
      // The Lobby's reception desk in place of the service counter.
      final lobby = findSetting('hotel')!.areas
          .firstWhere((AreaSpec a) => a.name == 'Lobby');
      expect(
        lobby.allows(kind(findSetting('hotel')!, 'reception desk')),
        isTrue,
      );
    });

    test('GEN-064 GEN-046 the modern Engine of both trains: a control desk '
        'its must, a driver seat, a control console with its back to the '
        'window; no stove, log pile or coal heap', () {
      // Owner, 2026-12-04, problem 66: "the stove doesn't make sense to be
      // inside the locomotive"; rulings "Control desk + driver seat",
      // "Modern in both trains", "Long control console"; drawn the same
      // day (input/new20).
      KindSpec own(String name) =>
          trainKinds.firstWhere((KindSpec k) => k.name == name);
      expect(own('control desk').sit, isFalse);
      expect(own('control desk').shape, Shape.one);
      expect(own('driver seat').sit, isTrue);
      expect(own('driver seat').shape, Shape.one);
      expect(own('control console').sit, isFalse);
      expect(own('control console').shape, Shape.two);
      expect(backedKinds, contains('control console'));
      expect(own('control console').mounted, isFalse);
      for (final id in <String>['train', 'snowtrain']) {
        final s = findSetting(id)!;
        final names = <String>{for (final k in s.kinds) k.name};
        expect(
          names.intersection(<String>{'stove', 'log pile', 'coal heap'}),
          isEmpty,
          reason: id,
        );
        final engine = s.areas.firstWhere((AreaSpec a) => a.name == 'Engine');
        final listed = <String>{
          for (final k in s.kinds.where(engine.allows)) k.name,
        };
        expect(listed, <String>{
          // No wooden crate in the modern cab (room audit, owner
          // 2026-12-05).
          'train seat', 'control desk', 'driver seat', 'control console', //
        }, reason: id);
        final musts = <String>{
          for (final k in s.kinds)
            if (engine.needs(k)) k.name,
        };
        expect(musts, <String>{'control desk'}, reason: id);
      }
    });

    test('GEN-064 no room waits any more', () {
      // The Nap Room, the Play Room and the Roofs joined their places on
      // 2026-12-03; the trains' Sleepers waited that afternoon for their
      // bunk berths, drawn the same day (input/new17).
      expect(<String>{
        for (final s in allSettings)
          for (final a in s.awaitedAreas) '${s.id} ${a.name}',
      }, isEmpty);
    });

    test('GEN-064 no pack holds an awaited kind or a room that waits', () {
      final rooms = <String>{
        for (final s in allSettings)
          for (final a in s.awaitedAreas) a.name,
      };
      packsByMode().forEach((Mode mode, List<String> pack) {
        for (final text in pack) {
          for (final m in _kind.allMatches(text)) {
            expect(awaitedKinds, isNot(contains(m.group(1))), reason: text);
          }
          final place = findSetting(_setting.firstMatch(text)!.group(1)!)!;
          final own = <String>{for (final a in place.areas) a.name};
          for (final m in _area.allMatches(text)) {
            expect(own, contains(m.group(1)), reason: readHeader(text).id);
            expect(
              rooms.contains(m.group(1)) && !own.contains(m.group(1)),
              isFalse,
            );
          }
        }
      });
    });
  });
}
