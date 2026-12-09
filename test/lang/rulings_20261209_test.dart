// The owner's wording rulings of 2026-12-09 (output/progress/
// rulings_20261209.md; the campaign report R07, R08, R16, R17, R18, R28,
// R29, R41, R42, B4, B6): where a rule of the case decides which line is
// said, the rule is tested here. The pack cases are picked by what they
// hold, not by id: the packs are made again often.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/story.dart';

void main() {
  final en = wordings[Language.enGb]! as WordingBase;
  final ro = wordings[Language.ro]! as WordingBase;

  group('GEN-070 the water line names a boat, a raft or a canoe a cat may '
      'sit on (owner, 2026-12-09, R16; the canoe that afternoon)', () {
    test('GEN-070 the English lines', () {
      const lead = "Cats don't go in the water, but they can sit";
      expect(en.catsWaterFloatRule([CatFloat.boat]), '$lead in a boat.');
      expect(en.catsWaterFloatRule([CatFloat.raft]), '$lead on a raft.');
      expect(en.catsWaterFloatRule([CatFloat.canoe]), '$lead in a canoe.');
      expect(
        en.catsWaterFloatRule([CatFloat.boat, CatFloat.raft]),
        '$lead in a boat or on a raft.',
      );
      expect(
        en.catsWaterFloatRule([CatFloat.boat, CatFloat.canoe]),
        '$lead in a boat or in a canoe.',
      );
      expect(
        en.catsWaterFloatRule([CatFloat.boat, CatFloat.raft, CatFloat.canoe]),
        '$lead in a boat, on a raft or in a canoe.',
      );
    });

    test('GEN-070 pack cases: the line is said exactly when a boat, a raft or '
        'a canoe a cat may sit on stands on the water, in every language, its '
        'word for the water still a link', () {
      final seen = <String>{};
      var floats = 0;
      for (final text in catPackCases) {
        final c = parseCase(text);
        final water = <int>{
          for (var a = 0; a < c.areas.length; a++)
            if (c.areas[a].closed) a,
        };
        if (water.isEmpty) continue;
        final on = <String>{
          for (final x in c.cells)
            if (x.kind >= 0 && water.contains(x.area) && c.canBeOnKind(x.kind))
              c.kinds[x.kind].name,
        };
        final want = <CatFloat>[
          for (final f in CatFloat.values)
            if (on.contains(f.name)) f,
        ];
        expect(floatOf(c), want, reason: c.id);
        seen.add(want.map((CatFloat f) => f.name).join('+'));
        if (hasBath(c)) continue;
        for (final w in wordings.values) {
          final lines = w.rules(c, Mode.cat).map(stripLinks).toList();
          final line = want.isEmpty
              ? w.catsWaterRule
              : w.catsWaterFloatRule(want);
          expect(lines, contains(line), reason: '${c.id} ${w.language.name}');
          expect(
            (w as WordingBase).catsWaterLine(c),
            contains('[['),
            reason: '${c.id} ${w.language.name}',
          );
        }
        if (want.isNotEmpty) floats++;
      }
      expect(floats, greaterThan(0));
      // Water with nothing a cat may sit on, and a canoe a cat sits in.
      expect(seen, contains(''));
      expect(seen.any((String s) => s.contains('canoe')), isTrue);
    });
  });

  test('GEN-081 a bathtub and no water: "Cats don\'t go in the bathtub." '
      '(owner, 2026-12-09, B6)', () {
    expect(en.catsBathRule, "Cats don't go in the bathtub.");
    expect(ro.catsBathRule, 'Pisicile nu intră în cadă.');
    for (final w in wordings.values) {
      expect(w.catsBathRule, isNot(w.catsWaterBathRule));
      expect(w.catsBathRule, isNot(contains((w as WordingBase).catsWaterWord)));
    }
  });

  test('GEN-073 the cats\' "except" line says "everything" (owner, '
      '2026-12-09, R17)', () {
    var seen = 0;
    for (final text in catPackCases) {
      final c = parseCase(text);
      final line = climbLine(c);
      if (line == null || line.$1 != ClimbForm.except) continue;
      seen++;
      expect(
        stripLinks(en.catsClimbLine(c)),
        startsWith('Cats can sit on everything except the '),
        reason: c.id,
      );
      expect(
        stripLinks(wordings[Language.de]!.catsClimbLine(c)),
        startsWith('Katzen können überall sitzen, außer '),
      );
      expect(
        stripLinks(wordings[Language.fr]!.catsClimbLine(c)),
        matches(RegExp("^Les chats peuvent s['’]asseoir partout, sauf ")),
      );
      expect(
        stripLinks(wordings[Language.it]!.catsClimbLine(c)),
        startsWith('I gatti possono stare ovunque, tranne '),
      );
    }
    expect(seen, greaterThan(0));
  });

  test('APP-UX-017 every door ends on "Each case may add its own rule, shown '
      'above the statements." (owner, 2026-12-09, R18)', () {
    for (final w in wordings.values) {
      final last = <String>{
        for (final mode in Mode.values) w.modeRules(mode).last.$1,
      };
      expect(last, hasLength(1), reason: w.language.name);
      expect(
        w.modeRules(Mode.christmas).map((r) => r.$1),
        isNot(contains(contains('grid'))),
      );
    }
    expect(
      en.modeRules(Mode.detective).last.$1,
      'Each case may add its own rule, shown above the statements.',
    );
  });

  test('GEN-078 a person is "in" a vehicle and a tent on a glossary card; a '
      'cat stays "on" (owner, 2026-12-09, R08)', () {
    expect(en.objectSits('car'), 'Someone can be in it.');
    expect(en.objectSits('canoe'), 'Someone can be in it.');
    expect(en.objectSits('tent'), 'Someone can be in it.');
    expect(en.objectSits('chair'), 'Someone can be on it.');
    expect(en.objectSits('car', mode: Mode.cat), 'A cat can be on it.');
    expect(wordings[Language.de]!.objectSits('car'), 'Jemand kann darin sein.');
    expect(ro.objectSits('car'), 'Se poate sta în ea.');
    expect(ro.objectSits('sleigh'), 'Se poate sta pe ea.');
    expect(inObjectKinds, contains('tent'));
    // A shipped case with a tent: its card says "People can be in it.".
    var tents = 0;
    for (final pack in casePacks.values) {
      for (final text in pack) {
        final c = parseCase(text);
        for (var k = 0; k < c.kinds.length; k++) {
          if (c.kinds[k].name != 'tent' || objectCount(c, k) == 0) continue;
          tents++;
          expect(en.objectUseLines(c, k, Mode.detective), <String>[
            'People can be in it.',
          ]);
        }
      }
    }
    // ignore: avoid_print
    print('shipped cases with a tent: $tents');
  });

  test('GEN-047 the card of a long object says "on" plainly (owner, '
      '2026-12-09, R41)', () {
    expect(
      en.objectCovers('bed', 2),
      'It covers 2 squares. Someone on one of its squares is "on" the bed, '
      'not "beside" it.',
    );
    expect(
      en.objectCovers('bathtub', 2),
      'It covers 2 squares. Someone in one of its squares is "in" the '
      'bathtub, not "beside" it.',
    );
  });

  test('the glossary says the area\'s name is "on a tag" (owner, '
      '2026-12-09, R07)', () {
    expect(
      en.termText('in', Mode.detective),
      contains('its name is on a tag.'),
    );
    expect(
      en.termText('samearea', Mode.detective),
      contains('its name is on a tag.'),
    );
    const tag = <Language, String>{
      Language.de: 'Schild',
      Language.ro: 'etichetă',
      Language.pl: 'tabliczce',
      Language.ptBr: 'plaquinha',
      Language.fr: 'étiquette',
      Language.es: 'etiqueta',
      Language.it: 'etichetta',
    };
    for (final MapEntry(key: language, value: word) in tag.entries) {
      for (final id in <String>['in', 'samearea']) {
        expect(
          wordings[language]!.termText(id, Mode.detective),
          contains(word),
          reason: '${language.name} $id',
        );
      }
    }
  });

  test('GEN-059 the Cats "no one" says "No cat" (owner, 2026-12-09, R29)', () {
    var seen = 0;
    for (final text in <String>[
      ...catPackCases,
      for (final pack in casePacks.values) ...pack,
    ]) {
      final c = parseCase(text);
      for (final clue in <Clue>[...c.clues, ...c.extras]) {
        final said = plainText(en.clue(c, clue, Mode.cat));
        if (said.startsWith('No one ')) fail('${c.id}: $said');
        if (said.startsWith('No cat ')) seen++;
      }
    }
    expect(seen, greaterThan(0));
  });
}
