// The places that wait for their drawings (lib/data/more_settings.dart,
// docs/Settings.md): sound data the generator can already make cases in,
// and kept out of every pack until they are drawn.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';

void main() {
  group('the places that wait for drawings', () {
    test('forty-three places in all, no id twice and no name twice in a '
        'mode', () {
      // Since 2026-12-02 (GEN-061): twelve Detective places, the cats' own
      // seven (their other five are Detective places), twelve at
      // Christmas, and nine that still wait; since 2026-12-11 the three
      // Vintage places (GEN-095), Detective and Cats places both. A name may
      // be in two modes (the Home of Detective and of the cats).
      expect(allSettings, hasLength(43));
      expect(<String>{for (final s in allSettings) s.id}, hasLength(43));
      for (final mode in <List<SettingDef>>[
        settings,
        catSettings,
        christmasSettings,
        moreSettings,
      ]) {
        expect(<String>{for (final s in mode) s.name}, hasLength(mode.length));
      }
      for (final s in moreSettings) {
        expect(findSetting(s.id), same(s));
      }
    });

    test('the Christmas flag: every Christmas place and no everyday one', () {
      for (final s in settings) {
        expect(s.christmas, isFalse, reason: s.id);
      }
      for (final s in christmasSettings) {
        expect(s.christmas, isTrue, reason: s.id);
      }
      expect(<String>[
        for (final s in moreSettings)
          if (s.christmas) s.id,
      ], isEmpty);
      // A Christmas case is named after what is lost, a Cats case after its
      // find (GEN-061); a Detective one after a thing of its place, but a
      // copy in another period has no title words (GEN-095).
      for (final s in allSettings) {
        expect(
          s.titles,
          hasLength(
            s.christmas || catPlaces.contains(s) || s.base != null ? 0 : 12,
          ),
          reason: s.id,
        );
      }
    });

    test('GEN-029 list only their own objects, each with a place', () {
      for (final s in moreSettings) {
        final codes = <String>{for (final k in s.kinds) k.code};
        expect(codes.length, s.kinds.length, reason: '${s.id}: codes repeat');
        expect(s.areas.length, greaterThanOrEqualTo(6), reason: s.id);
        expect(s.gridNames, hasLength(2));
        for (final a in s.areas) {
          expect(a.kinds, isNotEmpty, reason: '${s.id} ${a.name}');
          expect(a.kinds.split('').toSet().length, a.kinds.length);
          for (final code in a.kinds.split('')) {
            expect(codes, contains(code), reason: '${s.id} ${a.name}');
          }
        }
        for (final k in s.kinds) {
          expect(
            s.areas.any((AreaSpec a) => a.allows(k)),
            isTrue,
            reason: '${s.id}: ${k.name}',
          );
        }
        // Something to be on and something in the way, as every place has.
        expect(s.kinds.any((KindSpec k) => k.sit), isTrue, reason: s.id);
        expect(s.kinds.any((KindSpec k) => !k.sit), isTrue, reason: s.id);
      }
    });

    test('GEN-042 an object is the same thing in every place', () {
      final seen = <String, (bool, bool)>{};
      for (final s in allSettings) {
        for (final k in s.kinds) {
          final was = seen.putIfAbsent(k.name, () => (k.sit, k.wide));
          expect(was, (k.sit, k.wide), reason: '${s.id}: ${k.name}');
        }
      }
    });

    test('an area is indoors or outdoors, and has one floor, everywhere', () {
      final indoor = <String, bool>{};
      for (final s in allSettings) {
        for (final a in s.areas) {
          expect(
            indoor.putIfAbsent(a.name, () => a.indoor),
            a.indoor,
            reason: '${s.id}: ${a.name}',
          );
          expect(floorOf(a.name), isNotNull, reason: '${s.id}: ${a.name}');
        }
      }
      // No new floor tile is asked for: every floor is one already drawn.
      final drawn = <String>{
        for (final s in <SettingDef>[
          ...settings,
          ...catPlaces,
          ...christmasSettings,
        ])
          for (final a in s.areas) floorOf(a.name)!,
        // Drawn on the Christmas floor sheet, used by no place until now.
        'snowy_path',
      };
      for (final floor in moreFloorOfArea.values) {
        expect(drawn, contains(floor));
      }
    });

    test('GEN-033 no title word belongs to two places', () {
      final seen = <String, String>{};
      for (final s in allSettings) {
        for (final t in s.titles) {
          expect(seen.putIfAbsent(t, () => s.id), s.id, reason: t);
        }
      }
    });

    test('no shipped case takes place in one of them', () {
      final waiting = <String>{for (final s in moreSettings) s.id};
      for (final pack in <List<String>>[
        ...casePacks.values,
        catPackCases,
        christmasPackCases,
      ]) {
        for (final text in pack) {
          expect(waiting, isNot(contains(readHeader(text).setting)));
        }
      }
    });

    test('the generator makes a sound case in every one of them', () {
      for (final s in moreSettings) {
        final cfg = GenConfig(
          id: 'try-${s.id}',
          tier: Tier.normal,
          setting: s.id,
          grids: <(int, int)>[(6, 6)],
          seed: 4242,
          lost: s.christmas ? lostThings.first : null,
        );
        final made = generateCase(cfg).result;
        expect(made, isNotNull, reason: s.id);
        final text = writeCase(made!);
        expect(checkShipped(text, Tier.normal), isNull, reason: s.id);
        expect(parseCase(text).setting, s.id);
      }
    });
  });
}
