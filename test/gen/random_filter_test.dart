// "Generate a random case" follows the filter of the mode's list (owner,
// 2026-12-14; GEN-105): the place among its places, the grids among its
// sizes; without a filter, the draw of before.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/story.dart' show Mode;
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/services/random_case.dart';

List<String> placesOf(Mode mode) => switch (mode) {
  Mode.detective => <String>[for (final s in settings) s.id],
  Mode.cat => <String>[for (final s in catSettings) s.id],
  Mode.christmas => <String>[for (final s in christmasSettings) s.id],
};

String fields(GenConfig c) =>
    '${c.id} ${c.setting} ${c.grids} ${c.irregular} ${c.liar} '
    '${c.noTouch} ${c.traits} ${c.lost} ${c.find}';

void main() {
  test('GEN-105 without a filter a seed draws what it drew before', () {
    for (final tier in Tier.values) {
      for (var seed = 1; seed < 40; seed++) {
        expect(
          fields(randomConfigFor(Mode.detective, tier, seed)),
          fields(randomConfig(tier, seed)),
        );
        expect(
          fields(randomConfigFor(Mode.cat, tier, seed)),
          fields(randomCatConfig(tier, seed)),
        );
        expect(
          fields(randomConfigFor(Mode.christmas, tier, seed)),
          fields(randomChristmasConfig(tier, seed)),
        );
      }
    }
  });

  test('GEN-105 the place is one of the filter\'s places and the grids one '
      'of its sizes, in every mode', () {
    for (final mode in Mode.values) {
      final ids = placesOf(mode);
      final wanted = <String>{ids[1], ids[3]};
      final seen = <String>{};
      for (var seed = 1; seed < 60; seed++) {
        final c = randomConfigFor(
          mode,
          Tier.hard,
          seed,
          places: wanted,
          sizes: const <String>{'7x7', '6x8'},
        );
        expect(wanted, contains(c.setting), reason: '$mode $seed');
        expect(<String>{'7x7', '6x8'}, contains(shapeName(c.grids)));
        expect(c.tier, Tier.hard);
        expect(c.id, contains('hard-$seed'));
        seen.add('${c.setting} ${shapeName(c.grids)}');
        if (mode == Mode.cat) expect(c.find, isNotNull);
        if (mode == Mode.christmas) expect(c.lost, isNotNull);
      }
      // Both places and both sizes come up.
      expect(seen.length, 4, reason: '$mode');
      // Places alone: any of the level's shapes.
      final sizes = <String>{
        for (var seed = 1; seed < 80; seed++)
          shapeName(
            randomConfigFor(mode, Tier.hard, seed, places: {ids[0]}).grids,
          ),
      };
      expect(sizes.length, greaterThan(2));
    }
  });

  test('GEN-105 a field that leaves nothing in this level or mode is let '
      'go', () {
    for (var seed = 1; seed < 30; seed++) {
      final c = randomConfigFor(
        Mode.cat,
        Tier.hard,
        seed,
        // A size of another level, a place of another mode.
        places: <String>{settings.first.id},
        sizes: const <String>{'5x5'},
      );
      expect(placesOf(Mode.cat), contains(c.setting));
      expect(<String>{
        '7x7',
        '8x8',
        '4x4 + 4x4',
        '6x8',
      }, contains(shapeName(c.grids)));
    }
  });

  test('GEN-105 a case made among a filter\'s place and size is sound and '
      'says them', () {
    final place = catSettings[2].id;
    final text = RandomCases.make(
      Tier.easy,
      5,
      mode: Mode.cat,
      places: <String>{place},
      sizes: const <String>{'5x5'},
    );
    final h = readHeader(text);
    expect(h.setting, place);
    expect(h.sizes, <(int, int)>[(5, 5)]);
  });
}
