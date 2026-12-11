// Added by the coverage audit of 2026-12-01 (docs/testing/Coverage.md): the
// slot look-ups `tool/try_slot.dart` uses, and the refusals of the shipping
// check no shipped case triggers. No pack is generated here: only configs
// are read and texts checked.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases_christmas.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/lessons/lessons.dart';

void main() {
  void sameSlot(GenConfig a, GenConfig b, {int seedShift = 0}) {
    expect(a.id, b.id);
    expect(a.tier, b.tier);
    expect(a.setting, b.setting);
    expect(a.grids, b.grids);
    expect(a.seed, b.seed + seedShift);
    expect(a.irregular, b.irregular);
    expect(a.liar, b.liar);
    expect(a.noTouch, b.noTouch);
    expect(a.traits, b.traits);
    expect(a.lost, b.lost);
  }

  group('a slot looked up on its own', () {
    test('is the campaign slot of the same number, its seed moved on by '
        'the reseed', () {
      for (final tier in <Tier>[Tier.tutorial, Tier.normal, Tier.expert]) {
        final all = campaign(tier);
        for (final n in <int>[1, all.length ~/ 2, all.length]) {
          final slot = campaignSlot(tier, n, reseed: 0);
          sameSlot(slot, all[n - 1]);
          sameSlot(campaignSlot(tier, n, reseed: 5), all[n - 1], seedShift: 5);
        }
      }
    });

    test('outside the level is a range error', () {
      final last = campaign(Tier.easy).length;
      expect(
        () => campaignSlot(Tier.easy, last + 1, reseed: 0),
        throwsRangeError,
      );
    });

    test('of the Christmas pack is its slot, with its own reseed taken off '
        'and the new one put on', () {
      final all = christmasCampaign();
      final first = all.first;
      final again = christmasSlot(first.tier, 1, reseed: 0);
      sameSlot(again, first);
      sameSlot(christmasSlot(first.tier, 1, reseed: 7), first, seedShift: 7);
      final hard = all.where((GenConfig c) => c.tier == Tier.hard).toList();
      sameSlot(christmasSlot(Tier.hard, hard.length, reseed: 0), hard.last);
      expect(
        () => christmasSlot(Tier.hard, hard.length + 1, reseed: 0),
        throwsRangeError,
      );
    });
  });

  group('the shipping check of a Christmas case refuses', () {
    // The first Christmas case: three of the cast look for a present.
    final good = christmasCases.first;
    // Its first person, whoever the pack gives it.
    final first = RegExp(
      r'^person (\S+) (\S+) ([mf])$',
      multiLine: true,
    ).firstMatch(good)!;

    test('nothing in the case it starts from', () {
      expect(checkShipped(good, Tier.tutorial), isNull);
    });

    test('a lost thing listed under another name', () {
      final text = good.replaceFirst('silent ? Present m', 'silent ? Gift m');
      expect(
        checkShipped(text, Tier.tutorial),
        startsWith('what is lost is not listed as ?'),
      );
    });

    test('somebody who is not one of the cast', () {
      final text = good.replaceFirst(
        first.group(0)!,
        'person ${first.group(1)} Jenny ${first.group(3)}',
      );
      expect(
        checkShipped(text, Tier.tutorial),
        'Jenny is not one of the Christmas cast',
      );
    });
  });

  group('the object and door checks of a case whose place is unknown', () {
    final c = parseCase(
      lessons.first.text.replaceFirst('setting home', 'setting nowhere'),
    );

    test('say so, each of them', () {
      for (final check in <String? Function(CaseDef)>[
        misplacedDoor,
        misshapenObject,
        bareRoom,
        misplacedObject,
      ]) {
        expect(check(c), 'unknown setting nowhere');
      }
    });
  });

  test('an object that lies across two areas is refused', () {
    // Lesson 1 with a hedge (two squares at home) over the wall between
    // the Hall (B3) and the Garden (C3). Redone 2026-12-12: the
    // lessons were refurnished (TODO batch 2), and the old board text this
    // replaced was gone, so the hedge was never laid and nothing was refused.
    const before = 'H.. H.. G.. G..';
    expect(lessons.first.text, contains(before));
    final text = lessons.first.text
        .replaceFirst(
          'kind 3 block flower bush',
          'kind 3 block flower bush\nkind h block hedge',
        )
        .replaceFirst(before, 'H.. Hh1 Gh1 G..');
    final c = parseCase(text);
    expect(misshapenObject(c), 'the hedge at B3 lies across two areas');
  });
}
