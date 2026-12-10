// Christmas mode (docs/features/Modes.md): its own places, a fixed cast and
// something lost as the silent piece. GEN-042.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/data/title_words.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';
import 'package:ruby/gen/gen_scene.dart';
import 'package:ruby/services/random_case.dart';

String plain(String s) => s.replaceAll('**', '');

void main() {
  final slots = christmasCampaign();
  final cases = <CaseDef>[for (final t in christmasPackCases) parseCase(t)];

  group('the Christmas places', () {
    test('GEN-042 are apart from the everyday places', () {
      final everyday = <String>{for (final s in settings) s.id};
      for (final s in christmasSettings) {
        expect(everyday, isNot(contains(s.id)));
        expect(findSetting(s.id), same(s));
        // The name of a grid of one in the case text: since 2026-12-02
        // (GEN-061) a name of two words ("Winter Town") is written there
        // with an underscore, as the waiting places' names always were.
        expect(s.name.replaceAll(' ', '_'), isNot(contains(' ')));
        expect(s.name.trim(), s.name);
      }
      expect(findSetting('home'), isNotNull);
      expect(findSetting('nowhere'), isNull);
    });

    test('GEN-042 list only their own objects, each with a place', () {
      for (final s in christmasSettings) {
        final codes = <String>{for (final k in s.kinds) k.code};
        expect(codes.length, s.kinds.length, reason: '${s.id}: codes repeat');
        for (final a in s.areas) {
          expect(a.kinds, isNotEmpty, reason: '${s.id} ${a.name}');
          expect(a.kinds.split('').toSet().length, a.kinds.length);
          for (final code in a.kinds.split('')) {
            expect(codes, contains(code), reason: '${s.id} ${a.name}');
          }
        }
        for (final k in s.kinds) {
          expect(s.areas.any((AreaSpec a) => a.allows(k)), isTrue);
        }
      }
    });

    test('GEN-042 an object is the same thing wherever it stands', () {
      final seen = <String, (bool, bool)>{};
      for (final s in <SettingDef>[...settings, ...christmasSettings]) {
        for (final k in s.kinds) {
          final was = seen.putIfAbsent(k.name, () => (k.sit, k.wide));
          expect(was, (k.sit, k.wide), reason: '${s.id}: ${k.name}');
        }
      }
    });

    test('GEN-042 the cast are twelve with a letter each, and none is the '
        'lost one', () {
      final ids = <String>{for (final m in christmasCast) m.id};
      expect(christmasCast, hasLength(12));
      expect(ids.length, christmasCast.length);
      expect(ids, isNot(contains(lostId)));
      for (final m in christmasCast) {
        expect(m.id, m.name[0]);
      }
      // The four reindeer joined on the evening of 2026-12-01, last in the
      // list. Vixen is V: at Christmas no silent piece has that letter, what is
      // lost is "?".
      expect(
        <String>[
          for (final m in christmasCast.skip(8))
            '${m.id} ${m.name} ${m.male ? 'he' : 'she'} ${m.what}',
        ],
        <String>[
          'D Dasher he reindeer',
          'C Comet he reindeer',
          'B Blitzen he reindeer',
          'V Vixen she reindeer',
        ],
      );
      // The women of "Exactly 2 women ...".
      expect(
        <String>[
          for (final m in christmasCast)
            if (!m.male) m.name,
        ],
        <String>['Mrs Claus', 'Juniper', 'Pebble', 'Vixen'],
      );
      // The heads are bare since late on 2026-12-01: nobody is drawn with
      // a look, so nobody has one in every case.
      for (final m in christmasCast) {
        expect(m.wears, isEmpty, reason: m.name);
      }
    });
  });

  group('the Christmas pack', () {
    test('GEN-042 GEN-065 has a case for every slot, sound for its level '
        '(with only its shown statements too)', () {
      // The Christmas book's cases stand among the slots (GEN-085,
      // 2026-12-09), each in a slot that is not made.
      final entries = layOut(slots, frozenFor(christmasPack));
      expect(cases, hasLength(entries.length));
      expect(cases, hasLength(1200));
      for (var i = 0; i < cases.length; i++) {
        final slot = entries[i].slot;
        if (slot == null) {
          final frozen = entries[i].frozen!;
          expect(christmasPackCases[i], frozen.text);
          expect(
            checkShipped(christmasPackCases[i], Tier.values.byName(frozen.tier)),
            isNull,
            reason: frozen.id,
          );
          continue;
        }
        expect(cases[i].id, slot.id);
        expect(
          checkShipped(christmasPackCases[i], slot.tier),
          isNull,
          reason: slot.id,
        );
      }
    });

    test('GEN-042 every case names what is lost, in its title too', () {
      final titles = <String>{};
      final lostIn = <String, Set<String>>{};
      for (final c in cases) {
        expect(lostThings, contains(c.lost), reason: c.id);
        final words = lostName(c.lost!).split(' ');
        expect(
          c.title.toLowerCase(),
          contains('${words.last} in the '),
          reason: c.id,
        );
        expect(titles.add(c.title), isTrue, reason: 'twice: ${c.title}');
        expect(titleFault(c), isNull, reason: c.id);
        lostIn.putIfAbsent(c.setting, () => <String>{}).add(c.lost!);
        final lost = c.people[c.silent];
        expect(lost.id, lostId);
        expect(lost.name, lostPersonName(c.lost!));
        expect(lost.name.toLowerCase().replaceAll(' ', '_'), c.lost);
        expect(c.silent, c.people.length - 1);
      }
      // Every place loses every thing.
      expect(lostIn.keys, hasLength(christmasSettings.length));
      for (final things in lostIn.values) {
        expect(things, hasLength(lostThings.length));
      }
      // Twelve hundred cases (six hundred until 2026-12-09), no title twice
      // in a level (GEN-033 as amended on 2026-12-03: the adjective fits
      // what is lost, so a thing has fewer than the turns; the area tells
      // the titles apart).
      expect(titles, hasLength(1200));
      expect(lostThings, hasLength(10));
      expect(christmasTitleCount, 120);
      // The reindeer are characters now: none is lost any more.
      expect(lostThings, isNot(contains('reindeer')));
      expect(lostThings.last, 'toy_drum');
    });

    test('GEN-042 no title is the name of one of the cast', () {
      // "The Frosty Star" would read as the snowman's star.
      for (final thing in lostThings) {
        final seen = <String>{};
        for (var i = 0; i < christmasTitleCount; i++) {
          final title = christmasTitle(thing, i);
          // The adjectives that fit the thing, counted round.
          if (i < titleAdjectivesFor(lostTitleNoun(thing)).length) {
            expect(seen.add(title), isTrue, reason: title);
          }
          for (final m in christmasCast) {
            expect(title.split(' '), isNot(contains(m.name)), reason: title);
          }
        }
      }
    });

    test('GEN-042 only the cast appear, with no look but the three', () {
      final seen = <String>{};
      for (final c in cases) {
        for (final p in c.people) {
          if (p.isSilent) {
            expect(p.traits, isEmpty, reason: c.id);
            expect(p.isThing, isTrue, reason: c.id);
            continue;
          }
          expect(p.isThing, isFalse);
          final m = christmasCast.firstWhere(
            (CastMember m) => m.id == p.id && m.name == p.name,
            orElse: () => fail('${c.id}: ${p.name} is not of the cast'),
          );
          // "He" and "she" are the character's own, in every case.
          expect(p.gender, m.male ? Gender.male : Gender.female);
          expect(allLooks, containsAll(p.traits), reason: c.id);
          seen.add(p.name);
        }
      }
      // All twelve are seen, the reindeer too.
      expect(seen, <String>{for (final m in christmasCast) m.name});
    });

    test('GEN-042 the same looks and the same statements as every mode: '
        'hat, glasses, scarf, men and women, told only from Hard on', () {
      final told = <String, int>{};
      final gender = <String, int>{};
      final counted = <String>{};
      final worn = <String>{};
      for (var i = 0; i < cases.length; i++) {
        final c = cases[i];
        final tier = slots[i].tier;
        final hard = tier.index >= Tier.hard.index;
        var look = false;
        var sex = false;
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          final who = switch (clue) {
            Others(:final Selector who) || Group(:final Selector who) => who,
            _ => null,
          };
          if (who == null) continue;
          final said = plain(describeClue(c, clue, Mode.christmas));
          if (who.gender != null) {
            // The families that count people start at Hard, as in the
            // everyday packs.
            expect(hard, isTrue, reason: '${c.id} counts men or women');
            sex = true;
            // Boys and girls at Christmas (owner, 2026-12-01; until then
            // "men" and "women").
            expect(
              said,
              matches(
                who.gender == Gender.male
                    ? RegExp(r'\b(boy|boys)\b')
                    : RegExp(r'\b(girl|girls)\b'),
              ),
              reason: c.id,
            );
            expect(said, isNot(matches(RegExp(r'\b(man|men|woman|women)\b'))));
            // What is lost is no boy and no girl: such a statement holds
            // whether or not the lost thing is counted.
            expect(who.matches(c.people[c.silent]), isFalse);
          }
          if (who.trait == null) continue;
          expect(hard, isTrue, reason: '${c.id} counts ${who.trait}');
          expect(allLooks, contains(who.trait), reason: c.id);
          look = true;
          counted.add(who.trait!);
          expect(
            said,
            contains(switch (who.trait) {
              // "Nobody wearing a scarf" when denied (owner, 2026-12-08).
              'scarf' => ' a scarf',
              'hat' => ' a hat',
              _ => ' glasses',
            }),
            reason: c.id,
          );
        }
        if (look) told.update(tier.name, (int n) => n + 1, ifAbsent: () => 1);
        if (sex) gender.update(tier.name, (int n) => n + 1, ifAbsent: () => 1);
        for (final p in c.people) {
          if (p.isSilent) continue;
          final own = christmasCast
              .firstWhere((CastMember m) => m.id == p.id)
              .wears;
          // What somebody is drawn with, they wear in every case.
          expect(p.traits, containsAll(own), reason: '${c.id} ${p.name}');
          if (!hard) expect(p.traits, own, reason: '${c.id} ${p.name}');
          worn.addAll(p.traits);
        }
      }
      expect(worn, allLooks.toSet());
      expect(counted, allLooks.toSet());
      // A fair share of the hard, expert and very hard cases tell of a
      // look, and of men or women; no easier level does.
      const levels = <String>{'hard', 'expert', 'huge'};
      expect(told.keys.toSet(), levels);
      expect(gender.keys.toSet(), levels);
      for (final level in levels) {
        // Fifteen at the least since the remake of 2026-12-02 (the silent
        // piece wears nothing, GEN-059, so fewer statements count a look).
        // Kept at fifteen on 2026-12-04 (owner: "Keep 15, fix the
        // generator"), when a remake drew 13 in Expert: the generator
        // prefers a look statement a little more there (GEN-042).
        expect(told[level], greaterThanOrEqualTo(15), reason: level);
        expect(gender[level], greaterThan(10), reason: level);
      }
    });

    test('GEN-042 what is lost is a thing: no man, no woman, nobody with '
        'or without a hat', () {
      final c = cases.first;
      final lost = c.people[c.silent];
      expect(lost.isThing, isTrue);
      expect(const Selector.any().matches(lost), isTrue);
      for (final who in const <Selector>[
        Selector.gender(Gender.male),
        Selector.gender(Gender.female),
        Selector.trait('hat'),
        Selector.trait('hat', negate: true),
      ]) {
        expect(who.matches(lost), isFalse);
      }
      // Since 2026-12-02 the silent piece of every case is a thing
      // (GEN-059): an everyday one is no man and no woman either.
      final everyday = parseCase(casePacks['hard']!.first);
      final silent = everyday.people[everyday.silent];
      expect(silent.isThing, isTrue);
      expect(Selector.gender(silent.gender).matches(silent), isFalse);
      // "?" is the letter of what is lost and of nothing else.
      final text = christmasPackCases.first;
      final line = RegExp(r'\nsilent \? ').firstMatch(text)!.group(0)!;
      expect(
        () => parseCase(text.replaceFirst(line, '\nsilent X ')),
        throwsA(
          isA<CaseFormatException>().having(
            (CaseFormatException e) => e.toString(),
            'message',
            contains('what is lost has the letter ?'),
          ),
        ),
      );
      final plainCase = casePacks['tutorial']!.first;
      expect(
        () => parseCase(plainCase.replaceFirst('\nsilent V ', '\nsilent ? ')),
        throwsA(
          isA<CaseFormatException>().having(
            (CaseFormatException e) => e.toString(),
            'message',
            contains('only what is lost has the letter ?'),
          ),
        ),
      );
    });

    test('GEN-042 a case that breaks the rule of the looks is refused', () {
      // A look that is none; a look below Hard; a drawn-in hat left out.
      final hard = christmasPacks['hard']!.firstWhere(
        (String t) => t.contains(RegExp(r'\nperson \S+ \S+ [mf] glasses\n')),
      );
      expect(checkShipped(hard, Tier.hard), isNull);
      expect(
        checkShipped(
          hard.replaceFirst(RegExp(r' glasses\n'), ' glasses,cape\n'),
          Tier.hard,
        ),
        contains('not a look of the game'),
      );
      // The same three in an everyday case: a scarf is fine there now, a
      // cape is not.
      final everyday = casePacks['hard']!.firstWhere(
        (String t) => t.contains(RegExp(r'\nperson \S+ \S+ [mf] scarf\n')),
      );
      expect(checkShipped(everyday, Tier.hard), isNull);
      expect(
        checkShipped(
          everyday.replaceFirst(RegExp(r' scarf\n'), ' scarf,cape\n'),
          Tier.hard,
        ),
        contains('not a look of the game'),
      );
      final easy = christmasPacks['easy']!.firstWhere(
        (String t) => t.contains('\nperson M Mrs_Claus f\n'),
      );
      expect(checkShipped(easy, Tier.easy), isNull);
      expect(
        checkShipped(
          easy.replaceFirst(
            'person M Mrs_Claus f\n',
            'person M Mrs_Claus f scarf\n',
          ),
          Tier.easy,
        ),
        contains('the easy level has none'),
      );
      // Santa's head is bare now: below Hard he has no hat, and one given
      // to him there is refused like any look.
      final his = christmasPacks['tutorial']!.firstWhere(
        (String t) => t.contains('\nperson S Santa m\n'),
      );
      expect(checkShipped(his, Tier.tutorial), isNull);
      expect(
        checkShipped(
          his.replaceFirst('Santa m\n', 'Santa m hat\n'),
          Tier.tutorial,
        ),
        contains('the tutorial level has none'),
      );
      for (final level in <String>['tutorial', 'easy', 'normal']) {
        expect(
          christmasPacks[level],
          everyElement(isNot(contains(RegExp(r'\nperson \S+ \S+ [mf] \S+\n')))),
          reason: level,
        );
      }
    });

    test('GEN-042 every sentence about a look reads right', () {
      final c = cases.firstWhere(
        (CaseDef c) =>
            c.people.where((Person p) => p.traits.contains('scarf')).length >
                1 &&
            c.people.where((Person p) => p.traits.contains('glasses')).length >
                1 &&
            c.kinds.any((ObjectKind k) => k.canOccupy),
      );
      String say(Clue clue) => plain(describeClue(c, clue, Mode.christmas));
      const scarf = Selector.trait('scarf');
      const glasses = Selector.trait('glasses');
      expect(
        say(const Group(scarf, OnBorder())),
        'Everyone with a scarf was on the edge of the grid.',
      );
      expect(
        say(const Group(glasses, Not(OnBorder()))),
        'Nobody wearing glasses was on the edge of the grid.',
      );
      expect(
        say(const Group(Selector.trait('scarf', negate: true), OnBorder())),
        'Everyone without a scarf was on the edge of the grid.',
      );
      expect(
        say(const Others(0, scarf, 1)),
        matches(
          RegExp(
            r' had exactly 1 other character with a scarf in h(is|er) area\.$',
          ),
        ),
      );
      expect(
        say(const Others(0, glasses, 2)),
        contains('had exactly 2 other characters with glasses in'),
      );
      expect(
        say(const Others(0, scarf, 2)),
        contains('had exactly 2 other characters with a scarf in'),
      );
      // Characters, boys and girls at Christmas (owner, 2026-12-08;
      // friends from 2026-12-01; until
      // then people, men and women).
      // A hat, and men and women by each one's "he" or "she" (owner, the
      // evening of 2026-12-01: the same statements as every mode).
      expect(
        say(const Group(Selector.trait('hat'), OnBorder())),
        'Everyone with a hat was on the edge of the grid.',
      );
      expect(
        say(const Group(Selector.gender(Gender.female), OnBorder())),
        'Every girl was on the edge of the grid.',
      );
      expect(
        say(const Others(0, Selector.gender(Gender.female), 2)),
        contains('had exactly 2 other girls in'),
      );
      expect(
        say(const Others(0, Selector.gender(Gender.male), 0)),
        contains('had no other boy in'),
      );
    });

    test('GEN-042 is rebuilt exactly from its slots', () {
      final entries = layOut(slots, frozenFor(christmasPack));
      for (final i in <int>[0, 109, 230, 347, 420, 460, 480, 499, 500, 1199]) {
        final slot = entries[i].slot;
        if (slot == null) {
          // A book's case, as frozen (GEN-085).
          expect(christmasPackCases[i], entries[i].frozen!.text);
          continue;
        }
        final made = generateCase(slot).result;
        expect(made, isNotNull);
        // The title as the build left it (`distinctTitles` may move it to
        // another area or adjective, GEN-033).
        final shipped = parseCase(christmasPackCases[i]);
        expect(titleFault(shipped), isNull);
        expect(
          writeCase(made!.copyWith(title: shipped.title)),
          christmasPackCases[i].trimLeft(),
        );
      }
    });

    test('GEN-042 no tier pack holds a Christmas case', () {
      for (final pack in casePacks.values) {
        for (final text in pack) {
          expect(text, isNot(contains('\nlost ')));
        }
      }
    });
  });

  group('the Christmas levels', () {
    test('GEN-042 the pack is split into six levels by the id', () {
      expect(christmasPacks.keys, <String>[
        'tutorial',
        'easy',
        'normal',
        'hard',
        'expert',
        'huge',
      ]);
      expect(
        <int>[
          for (final List<String> pack in christmasPacks.values) pack.length,
        ],
        <int>[200, 200, 200, 200, 200, 200],
      );
      expect(christmasTiers.map((Tier t) => t.name), christmasPacks.keys);
      // Every slot that is made stands in its level's pack; the slots a
      // book case took are not made (GEN-085, 2026-12-09), so the pack's
      // index is not the slot's number any more.
      final made = <String>{
        for (final e in layOut(slots, frozenFor(christmasPack)))
          if (e.slot != null) e.slot!.id,
      };
      final byLevel = <String, Set<String>>{
        for (final MapEntry(key: level, value: pack) in christmasPacks.entries)
          level: <String>{for (final text in pack) readHeader(text).id},
      };
      for (final slot in slots) {
        final number = RegExp(r'\d+$').firstMatch(slot.id)!.group(0)!;
        expect(slot.id, 'christmas-${slot.tier.name}-$number');
        expect(
          byLevel[slot.tier.name]!.contains(slot.id),
          made.contains(slot.id),
          reason: slot.id,
        );
      }
      for (final c in frozenFor(christmasPack)) {
        expect(byLevel[c.tier], contains(c.id));
      }
      expect(<String>{for (final s in slots) s.id}, hasLength(slots.length));
      expect(<int>{for (final s in slots) s.seed}, hasLength(slots.length));
    });

    test('GEN-042 a level has the shapes of the everyday level of its '
        'name', () {
      for (final tier in christmasTiers) {
        final mine = <GenConfig>[
          for (final s in slots)
            if (s.tier == tier) s,
        ];
        final theirs = campaign(tier);
        expect(mine, hasLength(theirs.length));
        for (var i = 0; i < mine.length; i++) {
          final reason = mine[i].id;
          expect(mine[i].grids, theirs[i].grids, reason: reason);
          expect(mine[i].traits, theirs[i].traits, reason: reason);
          expect(mine[i].liar, theirs[i].liar, reason: reason);
          expect(mine[i].noTouch, theirs[i].noTouch, reason: reason);
          expect(mine[i].irregular, theirs[i].irregular, reason: reason);
          // Never more than the cast and what is lost.
          expect(mine[i].people, lessThanOrEqualTo(christmasCast.length + 1));
        }
      }
      // "Very hard" too since the cast is twelve: ten, eleven and twelve
      // by twelve, which takes eleven of them.
      expect(christmasTiers, Tier.values);
      // Doubled with the levels on 2026-12-09 (22 each before).
      expect(cases.where((CaseDef c) => c.liar), hasLength(44));
      expect(cases.where((CaseDef c) => c.noTouch), hasLength(44));
      expect(
        cases.where((CaseDef c) => c.grids.first.rows == 9),
        hasLength(44),
      );
      expect(
        <int, int>{
          for (final side in <int>[10, 11, 12])
            side: cases.where((CaseDef c) => c.grids.first.rows == side).length,
        },
        // Doubled on 2026-12-09 (34, 33, 33 before).
        <int, int>{10: 68, 11: 66, 12: 66},
      );
      final largest = cases.lastWhere((CaseDef c) => c.grids.first.rows == 12);
      expect(largest.people, hasLength(12));
      expect(
        largest.people.where((Person p) => !p.isSilent),
        hasLength(christmasCast.length - 1),
      );
    });

    test('GEN-042 a random Christmas case is a sound one of its level', () {
      for (final tier in christmasTiers) {
        // A very hard one can take minutes; test/data/huge_test.dart
        // makes one of those.
        if (tier == Tier.huge) continue;
        final text = RandomCases.make(tier, 11, christmas: true);
        final c = parseCase(text);
        expect(isRandomId(c.id), isTrue);
        expect(lostThings, contains(c.lost));
        expect(findSetting(c.setting), isIn(christmasSettings));
        expect(checkShipped(text, tier), isNull, reason: c.id);
        expect(RandomCases.make(tier, 11, christmas: true), text);
      }
      final huge = randomChristmasConfig(Tier.huge, 1);
      expect(huge.people, inInclusiveRange(10, 12));
      expect(huge.lost, isNotNull);
      expect(huge.traits, isTrue);
    });
  });

  group('the lost line of the case format', () {
    final text = christmasPackCases.first;

    test('GEN-042 is written back as it was read', () {
      final c = parseCase(text);
      expect(c.lost, isNotNull);
      expect(writeCase(c), text.trimLeft());
      expect(parseCase(writeCase(c.copyWith(title: 'Other'))).lost, c.lost);
    });

    test('GEN-042 refuses a thing nobody loses, and a second line', () {
      final lost = 'lost ${parseCase(text).lost}';
      expect(text, contains(lost));
      expect(
        () => parseCase(text.replaceFirst(lost, 'lost sock')),
        throwsA(isA<CaseFormatException>()),
      );
      expect(
        () => parseCase(text.replaceFirst(lost, '$lost\n$lost')),
        throwsA(isA<CaseFormatException>()),
      );
    });

    test('GEN-042 a config for a thing nobody loses is refused', () {
      GenConfig make({String? lost, bool traits = false, int side = 5}) =>
          GenConfig(
            id: 'x',
            tier: Tier.easy,
            setting: 'cabin',
            grids: <(int, int)>[(side, side)],
            seed: 1,
            lost: lost,
            traits: traits,
          );
      expect(make(lost: 'star').lost, 'star');
      expect(() => make(lost: 'sock'), throwsArgumentError);
      // Looks are allowed since 2026-12-01.
      expect(make(lost: 'star', traits: true).traits, isTrue);
      expect(make(lost: 'toy_drum').lost, 'toy_drum');
      expect(() => make(lost: 'reindeer'), throwsArgumentError);
      // Twelve in the cast and the lost thing: thirteen at most.
      expect(make(lost: 'star', side: 12).people, 12);
      expect(make(lost: 'star', side: 13).people, 13);
      expect(() => make(lost: 'star', side: 14), throwsArgumentError);
    });
  });

  group('the Christmas story', () {
    test('GEN-042 APP-GAM-013 is told in its own words, whatever is lost', () {
      const names = <String, String>{
        'present': 'present',
        'star': 'star',
        'bell': 'sleigh bell',
        'mitten': 'mitten',
        'candy_cane': 'candy cane',
        'snow_globe': 'snow globe',
        'stocking': 'stocking',
        'wreath': 'wreath',
        'toy_train': 'toy train',
        'toy_drum': 'toy drum',
      };
      expect(names.keys, lostThings);
      for (final thing in lostThings) {
        final c = cases.firstWhere((CaseDef c) => c.lost == thing);
        final name = lostName(thing);
        expect(name, names[thing]);
        expect(
          pieceTitle(c, c.silent, Mode.christmas),
          name[0].toUpperCase() + name.substring(1),
        );
        final card = plain(describeSilent(c, Mode.christmas));
        final solved = plain(describeSolved(c, c.solution!, Mode.christmas));
        expect(card, startsWith('The lost $name.'));
        // "Blitzen found the present in the Bedroom." (GEN-075, owner
        // 2026-12-05, problem 95; until then "Blitzen was the only friend
        // in the Bedroom with the present. Blitzen found it.").
        final finder = c.people[c.answerIn(c.solution!)].name;
        // "in the Bedroom", or "in First Class" (a room that takes no
        // article in English).
        expect(
          solved,
          matches(RegExp('^$finder found the $name (in|on) ')),
        );
        // Every sentence that names what is lost names it in full, with
        // "the" (never "a snow globe", never the word of the case text).
        final hint = <String>[
          words.hintOneLeft(c, c.silent, Mode.christmas),
          words.hintTakeOff(c, c.silent, Mode.christmas),
        ];
        final all = <String>[
          card,
          solved,
          ...hint.map(plain),
          plain(words.hintNotAmong(c, c.silent, Mode.christmas)),
          plain(words.hintOnlyLeft(c, c.silent, Mode.christmas)),
          plain(
            describeStep(
              c,
              LogicStep(Technique.counting, clue: silentRule),
              mode: Mode.christmas,
            ),
          ),
          for (final clue in <Clue>[
            const Alone(0),
            const AloneWith(0, <int>[1]),
            const Others(0, Selector.any(), 2),
            const Others(0, Selector.any(), 0),
            const OnlyOne(0, OnBorder()),
            const AllOthers(0, OnBorder()),
            const Count(OnBorder(), 2),
            const More(0, 1),
            Rel(0, c.silent, RelKind.notSameArea),
          ])
            plain(describeClue(c, clue, Mode.christmas)),
        ];
        expect(hint.first, 'One square is left for the **$name**.');
        expect(
          hint.last,
          'Take the **$name** off this square and place it elsewhere.',
        );
        for (final said in all) {
          expect(said, isNot(contains('_')), reason: said);
          expect(
            said,
            anyOf(isNot(contains('?')), startsWith('Where can the $name')),
          );
          if (said.contains(name.split(' ').last)) {
            expect(
              said.toLowerCase(),
              anyOf(contains('the $name'), contains('the lost $name')),
              reason: said,
            );
          }
        }
        expect(
          all.where((String s) => s.contains('the $name')),
          hasLength(greaterThan(11)),
        );
        expect(
          christmasTitle(thing, 0),
          'The Missing ${names[thing]!.split(' ').map((String w) => w[0].toUpperCase() + w.substring(1)).join(' ')}',
        );
        for (final said in <String>[card, solved]) {
          for (final word in <String>['murder', 'victim', 'cat', 'mouse']) {
            expect(said.toLowerCase(), isNot(contains(word)), reason: said);
          }
        }
      }
      final how = howToPlay(Mode.christmas).join(' ').toLowerCase();
      expect(how, contains('lost'));
      for (final word in <String>['murder', 'victim', 'suspect', 'mouse']) {
        expect(how, isNot(contains(word)));
      }
      // The detective's thing is lost too since 2026-12-07 (owner,
      // problems 109 and 110), but no character finds it.
      expect(howToPlay().join(), isNot(contains('character')));
    });
  });
}
