// The generator at its edges (audit of 2026-12-01).
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

void main() {
  test('the marks of long objects: none twice, none past the last, the first '
      '35 as they were (so the packs do not change)', () {
    final tags = <String>[
      for (var n = 0; n < instanceTags.length; n++) instanceTag(n),
    ];
    expect(tags.toSet(), hasLength(tags.length));
    expect(tags.take(35).join(), '123456789abcdefghijklmnopqrstuvwxyz');
    // `.` is "stands alone" and `-` would make `---` of a square.
    expect(tags, isNot(contains('.')));
    expect(tags, isNot(contains('-')));
    expect(() => instanceTag(instanceTags.length), throwsRangeError);
    expect(() => instanceTag(-1), throwsRangeError);
  });

  test('the largest scenes the generator takes are written and read back: '
      'no two long objects of a kind run together', () {
    var most = 0;
    for (final setting in settings) {
      for (var seed = 0; seed < 6; seed++) {
        final cfg = GenConfig(
          id: 'robust-${setting.id}-$seed',
          tier: Tier.huge,
          setting: setting.id,
          grids: const <(int, int)>[(15, 15)],
          seed: seed,
        );
        final scene = drawScene(cfg, Random(seed));
        if (scene == null) continue;
        final long = objectsOf(scene).where((List<int> g) => g.length > 1);
        most = max(most, long.length);
        // The parser refuses an object of more than three squares.
        final back = parseCase(writeCase(scene));
        expect(objectsOf(back).length, objectsOf(scene).length);
      }
    }
    // Measured 2026-12-01: 23 at most, so the 35 marks of before were
    // never used up; the fix guards the limit, it changed no case.
    expect(most, inInclusiveRange(1, instanceTags.length));
  });

  test('a slot is numbered from 1 to the size of its pack, and nothing '
      'else is taken', () {
    for (final tier in Tier.values) {
      final size = campaign(tier).length;
      expect(campaignSlot(tier, 1, reseed: 0).id, campaign(tier).first.id);
      expect(campaignSlot(tier, size, reseed: 0).id, campaign(tier).last.id);
      for (final number in <int>[0, -1, size + 1]) {
        expect(
          () => campaignSlot(tier, number, reseed: 0),
          throwsRangeError,
          reason: '${tier.name} $number',
        );
      }
    }
    final easy = christmasCampaign()
        .where((GenConfig c) => c.tier == Tier.easy)
        .length;
    expect(christmasSlot(Tier.easy, 1, reseed: 0).tier, Tier.easy);
    for (final number in <int>[0, -1, easy + 1]) {
      expect(
        () => christmasSlot(Tier.easy, number, reseed: 0),
        throwsRangeError,
        reason: 'christmas easy $number',
      );
    }
  });
}
