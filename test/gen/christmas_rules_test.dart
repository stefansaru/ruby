// GEN-071: in Christmas mode the reindeer stay out of the buildings of
// people (they may be outdoors and in the rooms for animals) and Frosty
// never goes indoors. Owner, 2026-12-05: "I would like reindeer to not be
// inside people buildings/house/cafe but they can be inside barn, etc..
// Similar to the snowman Frosty, which can't be inside the house at all."
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart' show wordings;
import 'package:ruby/engine/lang/marks.dart' show stripLinks;
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_campaign.dart'
    show christmasCampaign, christmasCastRoom, christmasPlaceFor;
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_scene.dart';

import '../support/oracle.dart';

/// A small Christmas case in the Cabin: Blitzen, a reindeer, is kept out
/// of the Parlour (A) and the Kitchen (C); the Snowy Yard (B) is open.
String cabin({
  String barred = 'barred animals B A C',
  String solution = 'solution B=1:2:2 J=1:1:3 M=1:3:4 ?=1:4:1',
}) =>
    'case christmas-tutorial-001\n'
    'title The Missing Present in the Snowy Yard\n'
    'setting cabin\nlost present\n'
    'area A Parlour\narea B Snowy Yard\narea C Kitchen\n'
    'kind f block fireplace\nkind l block lantern\n'
    'kind j block kitchen worktop\n'
    'grid Cabin 4 4\n'
    'B.. A.. A.. C..\nBl. B.. Af. C..\nB.. Bl. C.. C..\nC.. C.. Cj1 Cj1\n'
    'person B Blitzen m\nperson J Juniper f\nperson M Mrs_Claus f\n'
    'silent ? Present m\n'
    '$barred\n'
    'clue B is row 2\nclue J is in A\nclue M is beside j\n'
    '$solution\n';

int at(CaseDef c, int row, int col) => c.grids[0].cellAt[row - 1][col - 1];

List<CaseDef> christmasPack() => <CaseDef>[
  for (final text in christmasPackCases) parseCase(text),
];

void main() {
  group('GEN-071 the case text', () {
    test('GEN-071 a barred line keeps its people out of its areas, and '
        'nobody else', () {
      final c = parseCase(cabin());
      expect(c.barred, hasLength(1));
      expect(c.barred.single.rule, BarredRule.animals);
      expect(c.barred.single.people, <int>[0]);
      expect(c.barred.single.areas, <int>[0, 2]);
      // Row 1, column 2 is the Parlour, row 1 column 1 the Snowy Yard.
      expect(c.canStand(0, at(c, 1, 2)), isFalse);
      expect(c.barredFrom(0, at(c, 1, 2)), isTrue);
      expect(c.canStand(1, at(c, 1, 2)), isTrue);
      expect(c.canStand(0, at(c, 1, 1)), isTrue);
      // A blocked square is no one's, rule or not.
      expect(c.canStand(1, at(c, 2, 1)), isFalse);
      expect(c.barredRuleOf(0, 0), 0);
      expect(c.barredRuleOf(1, 0), -1);
      expect(c.barredRuleOf(0, 1), -1);
    });

    test('GEN-071 the barred line is written back and read again the '
        'same; a case without one writes none', () {
      final text = writeCase(parseCase(cabin()));
      expect(text, contains('\nbarred animals B A C\n'));
      expect(writeCase(parseCase(text)), text);
      final two = cabin(barred: 'barred animals B A C\nbarred outdoors M A');
      final c = parseCase(two);
      expect(c.barred.map((Barred b) => b.rule), <BarredRule>[
        BarredRule.animals,
        BarredRule.outdoors,
      ]);
      expect(writeCase(c), contains('\nbarred outdoors M A\n'));
      expect(
        writeCase(parseCase(cabin(barred: ''))),
        isNot(contains('barred')),
      );
    });

    test('GEN-071 the parser refuses a barred line that makes no sense', () {
      for (final bad in <String>[
        'barred',
        'barred animals',
        'barred animals B',
        'barred cows B A',
        'barred animals Z A',
        'barred animals ? A',
        'barred animals BB A',
        'barred animals B A A',
        'barred animals B Z',
        'barred animals B A\nbarred animals J C',
      ]) {
        expect(
          () => parseCase(cabin(barred: bad)),
          throwsA(isA<CaseFormatException>()),
          reason: bad,
        );
      }
    });

    test('GEN-071 a stated solution that puts a reindeer where the rule '
        'keeps it out is wrong', () {
      // Blitzen in the Kitchen at row 2, column 4: his statement holds.
      expect(
        () => parseCase(
          cabin(solution: 'solution B=1:2:4 J=1:1:3 M=1:3:2 ?=1:4:1'),
        ),
        throwsA(
          isA<CaseFormatException>().having(
            (CaseFormatException e) => e.message,
            'message',
            contains('a rule keeps them out'),
          ),
        ),
      );
    });

    test('GEN-071 the second witness reads the barred line too', () {
      final o = Oracle(cabin());
      final c = parseCase(cabin());
      final answers = o.everyAnswer(limit: 5);
      expect(answers, hasLength(solveExact(c, limit: 5).length));
      final kitchen = <String, Sq>{...o.solution!, 'B': (0, 1, 3)};
      expect(o.rulesBroken(kitchen), contains('a rule keeps them out'));
    });
  });

  group('GEN-071 the solvers and the hint', () {
    test('GEN-071 the rule is a piece about one person, cited by its own '
        'index', () {
      final c = parseCase(cabin());
      final rule = Atoms(
        c,
        c.clues,
      ).unary.where((UnaryAtom u) => u.clue == barredRuleIndex(0));
      expect(rule.map((UnaryAtom u) => u.person), <int>[0]);
      expect(barredOfIndex(barredRuleIndex(0)), 0);
      expect(barredOfIndex(barredRuleIndex(1)), 1);
      expect(barredOfIndex(silentRule), -1);
      expect(barredOfIndex(noTouchRule), -1);
      expect(barredOfIndex(0), -1);
      // Without the rules the clues' own pieces have none.
      expect(
        Atoms(c, c.clues, rules: false).unary.any((UnaryAtom u) => u.clue < 0),
        isFalse,
      );
    });

    test('GEN-071 both solvers keep the rule: what the brute-force solver '
        'and the logic solver find never breaks it', () {
      for (final c in christmasPack().take(120)) {
        final found = solveExact(c, limit: 2);
        expect(found, hasLength(1), reason: c.id);
        final logic = solveLogic(c);
        expect(logic.solved, isTrue, reason: c.id);
        for (var p = 0; p < c.people.length; p++) {
          expect(c.barredFrom(p, found.single[p]), isFalse, reason: c.id);
          expect(c.barredFrom(p, logic.pos[p]), isFalse, reason: c.id);
        }
      }
    });

    test('GEN-071 the rule decides cases: without it some cases of the '
        'pack have another answer', () {
      var needed = 0;
      for (final c in christmasPack()) {
        if (c.barred.isEmpty) continue;
        final free = c.copyWith(barred: const <Barred>[]);
        if (solveExact(free, limit: 2).length > 1) needed++;
      }
      expect(needed, greaterThan(0));
    });

    test('GEN-071 a hint step that rests on the rule says it', () {
      final c = parseCase(cabin());
      final s = CaseSession(c);
      // Blitzen in the Kitchen, row 2: his own statement holds there, so
      // the rule is what rules the square out.
      s.place(0, at(c, 2, 4));
      final hint = s.hint()!;
      expect(hint.wrong, isTrue);
      final walk = hintWalk(c, s.pos, hint, mode: Mode.christmas);
      final rule = walk.steps.where(
        (WalkStep w) => w.clue == barredRuleIndex(0),
      );
      expect(rule, isNotEmpty);
      expect(rule.first.text, 'Reindeer stay only in the Yard.');
      // It lights the room its line names, the Snowy Yard (owner,
      // 2026-12-06, TODO 250 d; test/engine/hint_rule_rooms_test.dart).
      expect(rule.first.areas, <int>{1});
      expect(
        describeStep(
          c,
          LogicStep(Technique.clue, clue: barredRuleIndex(0)),
          mode: Mode.christmas,
        ),
        'Reindeer stay only in the Yard.',
      );
    });

    test('GEN-071 the steps of every case of the pack cite only shown '
        'statements and its rules', () {
      var cited = 0;
      for (final c in christmasPack()) {
        for (final st in solveLogic(c).steps) {
          final i = st.clue;
          if (i == null || barredOfIndex(i) < 0) continue;
          expect(barredOfIndex(i), lessThan(c.barred.length), reason: c.id);
          cited++;
        }
      }
      expect(cited, greaterThan(0));
    });
  });

  group('GEN-071 the words', () {
    test('GEN-071 the approved English lines', () {
      final c = parseCase(
        cabin(barred: 'barred animals B A C\nbarred outdoors M A'),
      );
      final en = wordings[Language.enGb]!;
      // The case's own areas since 2026-12-05 (problem 102).
      // The lines' links taken out (problem 111): the words.
      expect(en.rules(c, Mode.christmas).map(stripLinks), <String>[
        'Reindeer stay only in the Yard.',
        "Mrs Claus doesn't go in the Parlour.",
      ]);
      expect(barredHereLines(c, 0, Mode.christmas), <String>[
        'No reindeer can be here.',
        'Mrs Claus cannot be here.',
      ]);
      expect(barredHereLines(c, 1, Mode.christmas), isEmpty);
      expect(barredHereLines(c, 2, Mode.christmas), <String>[
        'No reindeer can be here.',
      ]);
      // No rule, no line.
      expect(en.rules(parseCase(cabin(barred: '')), Mode.christmas), isEmpty);
    });

    test('GEN-071 every language says both rules and both card lines, its '
        'own words with the name it gives Frosty', () {
      final c = parseCase(
        cabin(barred: 'barred animals B A C\nbarred outdoors M A'),
      );
      final en = wordings[Language.enGb]!;
      for (final e in wordings.entries) {
        final w = e.value;
        for (final b in c.barred) {
          final rule = w.barredRule(c, b, Mode.christmas);
          final here = w.barredHere(c, b, Mode.christmas);
          expect(rule, isNotEmpty, reason: e.key.name);
          expect(here, isNotEmpty, reason: e.key.name);
          expect(w.rules(c, Mode.christmas), contains(rule));
          if (b.rule == BarredRule.outdoors) {
            final name = w.personName(c.people[2]);
            expect(rule, contains(name), reason: e.key.name);
            expect(here, contains(name), reason: e.key.name);
          }
          if (e.key != Language.enGb && e.key != Language.enUs) {
            expect(rule, isNot(en.barredRule(c, b, Mode.christmas)));
            expect(here, isNot(en.barredHere(c, b, Mode.christmas)));
          }
        }
      }
    });
  });

  group('GEN-071 the vehicles (2026-12-05, "Never on any")', () {
    // The cabin with a sleigh (s) in the Snowy Yard at row 3, column 1.
    String sleigh({String barred = 'barred animals B A C off s'}) =>
        cabin(barred: barred)
            .replaceFirst(
              'kind f block fireplace',
              'kind f block fireplace\nkind s sit sleigh',
            )
            .replaceFirst('\nB.. Bl. C.. C..', '\nBs. Bl. C.. C..');

    test('GEN-071 a barred line keeps its people off its kinds too, and '
        'nobody else', () {
      final c = parseCase(sleigh());
      final s = c.kinds.indexWhere((ObjectKind k) => k.name == 'sleigh');
      expect(c.barred.single.kinds, <int>[s]);
      expect(c.barredFrom(0, at(c, 3, 1)), isTrue);
      expect(c.canStand(0, at(c, 3, 1)), isFalse);
      expect(c.canStand(1, at(c, 3, 1)), isTrue);
      expect(c.barredKindRuleOf(0, at(c, 3, 1)), 0);
      expect(c.barredKindRuleOf(1, at(c, 3, 1)), -1);
      expect(c.barredKindRuleOf(0, at(c, 1, 1)), -1);
      // A rule with no room, only a vehicle.
      final only = parseCase(sleigh(barred: 'barred animals B off s'));
      expect(only.barred.single.areas, isEmpty);
      expect(only.barredFrom(0, at(only, 3, 1)), isTrue);
      expect(only.barredFrom(0, at(only, 1, 2)), isFalse);
    });

    test('GEN-071 the off part is written back and read again the same', () {
      final text = writeCase(parseCase(sleigh()));
      expect(text, contains('\nbarred animals B A C off s\n'));
      expect(writeCase(parseCase(text)), text);
      final only = writeCase(
        parseCase(sleigh(barred: 'barred animals B off s')),
      );
      expect(only, contains('\nbarred animals B off s\n'));
      expect(writeCase(parseCase(only)), only);
    });

    test('GEN-071 the parser refuses an off part that makes no sense', () {
      for (final bad in <String>[
        'barred animals B A off',
        'barred animals B off',
        'barred animals B A off z',
        'barred animals B A off s s',
        'barred animals B A off s off s',
      ]) {
        expect(
          () => parseCase(sleigh(barred: bad)),
          throwsA(isA<CaseFormatException>()),
          reason: bad,
        );
      }
    });

    test('GEN-071 a stated solution with a reindeer on the sleigh is wrong; '
        'the second witness agrees', () {
      const onSleigh = 'solution B=1:3:1 J=1:1:3 M=1:2:4 ?=1:4:2';
      expect(
        () => parseCase(sleigh().replaceFirst(RegExp('solution .*'), onSleigh)),
        throwsA(
          isA<CaseFormatException>().having(
            (CaseFormatException e) => e.message,
            'message',
            contains('a rule keeps them out'),
          ),
        ),
      );
      final o = Oracle(sleigh());
      final pos = <String, Sq>{...o.solution!, 'B': (0, 2, 0)};
      expect(o.rulesBroken(pos), contains('a rule keeps them off'));
    });

    test('GEN-071 the rule is one piece per kind, cited by the rule', () {
      final c = parseCase(sleigh());
      final pieces = Atoms(
        c,
        c.clues,
      ).unary.where((UnaryAtom u) => u.clue == barredRuleIndex(0));
      expect(pieces, hasLength(2));
      expect(pieces.every((UnaryAtom u) => u.person == 0), isTrue);
      for (final pos in solveExact(c, limit: 20)) {
        expect(c.barredFrom(0, pos[0]), isFalse);
      }
    });

    test('GEN-071 the vehicles of the data, and the cast kept off them', () {
      expect(vehicleKinds, <String>{
        'car', 'bus', 'tractor', 'boat', 'canoe', 'lifeboat', 'rickshaw', //
        'wagon', 'sleigh', 'toboggan',
      });
      const sleighKind = KindSpec('s', 'sleigh', sit: true);
      const stool = KindSpec('c', 'stool', sit: true);
      for (final m in christmasCast) {
        expect(
          m.mayBeOn(sleighKind),
          m.stays == Stays.anywhere,
          reason: m.name,
        );
        // A stool keeps only the reindeer off (problem 106).
        expect(m.mayBeOn(stool), m.stays != Stays.animalPlaces, reason: m.name);
      }
      Person cast(String id) {
        final m = christmasCast.firstWhere((CastMember m) => m.id == id);
        return Person(
          id: m.id,
          name: m.name,
          gender: m.male ? Gender.male : Gender.female,
        );
      }

      const lost = Person(
        id: '?',
        name: 'Star',
        gender: Gender.male,
        isSilent: true,
      );
      final people = <Person>[cast('D'), cast('S'), cast('F'), lost];
      const yard = <AreaSpec>[AreaSpec('Square', 'x', indoor: false)];
      // Outdoors only, but a sleigh: both rules are written, with no room.
      final rules = christmasBarred(people, yard, <KindSpec>[
        stool,
        sleighKind,
      ]);
      expect(rules, hasLength(2));
      for (final r in rules) {
        expect(r.areas, isEmpty);
      }
      // The reindeer off the stool and the sleigh, Frosty off the sleigh.
      expect(rules[0].kinds, <int>[0, 1]);
      expect(rules[1].kinds, <int>[1]);
      final stoolOnly = christmasBarred(people, yard, <KindSpec>[stool]);
      expect(stoolOnly, hasLength(1));
      expect(stoolOnly.single.rule, BarredRule.animals);
      // Without a reindeer, a stool keeps nobody off.
      expect(
        christmasBarred(
          <Person>[cast('S'), cast('F'), lost],
          yard,
          <KindSpec>[stool],
        ),
        isEmpty,
      );
    });

    test('GEN-071 a reindeer stands only on ground-like things (problem '
        '106, "Ground-like things only")', () {
      expect(reindeerGround, <String>{
        'round rug',
        'long rug',
        'hay bale',
        'log',
        'fallen tree',
        'footbridge', //
      });
      final reindeer = christmasCast.firstWhere((m) => m.name == 'Dasher');
      final frosty = christmasCast.firstWhere((m) => m.name == 'Frosty');
      final santa = christmasCast.firstWhere((m) => m.name == 'Santa');
      final names = <String, KindSpec>{
        for (final s in christmasSettings)
          for (final k in s.kinds) k.name: k,
      };
      for (final k in names.values) {
        final ground = reindeerGround.contains(k.name);
        // Blocking objects are nobody's to be on: no rule names them.
        expect(reindeer.mayBeOn(k), !k.sit || ground, reason: k.name);
        expect(frosty.mayBeOn(k), !k.vehicle, reason: k.name);
        expect(santa.mayBeOn(k), isTrue, reason: k.name);
      }
      // The owner's list: each a sit-on thing of some Christmas place, and
      // the seat of problem 106 (a chair then, the stool since 2026-12-11)
      // not among them.
      for (final name in reindeerGround) {
        expect(names[name]?.sit, isTrue, reason: name);
      }
      for (final name in <String>[
        'stool', 'armchair', 'garden bench', 'corner bench', //
        'long bench', 'two-seat sofa', 'bed', 'coffee sacks', 'sleigh',
      ]) {
        expect(reindeer.mayBeOn(names[name]!), isFalse, reason: name);
      }
    });

    test('GEN-071 no reindeer stands on anything but ground-like things in '
        'the Christmas pack', () {
      var reindeer = 0;
      for (final c in christmasPack()) {
        final solution = c.solution!;
        for (var p = 0; p < c.people.length; p++) {
          final m = castOf(c.people[p]);
          if (m == null || m.stays != Stays.animalPlaces) continue;
          reindeer++;
          final k = c.cells[solution[p]].kind;
          if (k < 0 || !c.kinds[k].canOccupy) continue;
          expect(reindeerGround, contains(c.kinds[k].name), reason: c.id);
        }
      }
      expect(reindeer, greaterThan(100));
    });

    test('GEN-071 no reindeer and no Frosty is on a vehicle in the Christmas '
        'pack, and the pack says the rule where there is one', () {
      var off = 0;
      for (final c in christmasPack()) {
        expect(christmasRuleFault(c), isNull, reason: c.id);
        if (c.barred.any((Barred b) => b.kinds.isNotEmpty)) off++;
        for (final b in c.barred) {
          for (final p in b.people) {
            expect(
              b.kinds.contains(c.cells[c.solution![p]].kind),
              isFalse,
              reason: c.id,
            );
          }
        }
      }
      expect(off, greaterThan(100));
    });
  });

  group('GEN-071 the data and the packs', () {
    test("GEN-071 no reindeer in the Snow Train's cars (problem 105): only "
        'its outside is open to them since the night of 2026-12-10 '
        "(GEN-092), and a grid too large for a place's cast passes to the "
        'next place', () {
      final train = christmasSettings.firstWhere(
        (SettingDef s) => s.id == 'snowtrain',
      );
      final reindeer = christmasCast.firstWhere((m) => m.name == 'Dasher');
      // The cars are shut to them; the platform, the wood, the shore and
      // the field are open.
      for (final a in train.areas) {
        expect(reindeer.mayBeIn(a), !a.indoor, reason: a.name);
      }
      expect(christmasCastRoom(train), christmasCast.length);
      final turn = christmasSettings.indexOf(train);
      expect(christmasPlaceFor(turn, 8).id, 'snowtrain');
      expect(() => christmasPlaceFor(0, 14), throwsStateError);
      var trains = 0;
      for (final c in christmasPack().where((c) => c.setting == 'snowtrain')) {
        trains++;
        // A reindeer or Frosty in a Snow Train case stands outside the cars.
        for (var p = 0; p < c.people.length; p++) {
          final stays = castOf(c.people[p])?.stays;
          if (stays != Stays.animalPlaces && stays != Stays.outdoors) {
            continue;
          }
          final room = c.areas[c.cells[c.solution![p]].area].name;
          final spec = train.areas.firstWhere((a) => a.name == room);
          expect(spec.indoor, isFalse, reason: '${c.id}: ${c.people[p].name}');
        }
      }
      expect(trains, greaterThan(20));
      for (final cfg in christmasCampaign()) {
        expect(
          christmasCastRoom(findSetting(cfg.setting)!),
          greaterThanOrEqualTo(cfg.people - 1),
          reason: cfg.id,
        );
      }
    });

    test('GEN-071 the rooms for animals are the six of the ruling, all '
        'indoors in Christmas places', () {
      final rooms = <String>{
        for (final s in christmasSettings)
          for (final a in s.areas)
            if (a.animals) '${s.id} ${a.name}',
      };
      expect(rooms, <String>{
        'stable Stalls', 'stable Hay Loft', 'stable Tack Room', //
        'stable Sleigh Shed', 'grandma Garage', 'frozenlake Boat House',
      });
      for (final s in christmasSettings) {
        for (final a in s.areas.where((AreaSpec a) => a.animals)) {
          expect(a.indoor, isTrue, reason: a.name);
        }
      }
    });

    test('GEN-071 the four reindeer stay in animal places, Frosty outdoors, '
        'the others anywhere', () {
      for (final m in christmasCast) {
        expect(m.stays, switch (m.what) {
          'reindeer' => Stays.animalPlaces,
          'snowman' => Stays.outdoors,
          _ => Stays.anywhere,
        }, reason: m.name);
      }
      final reindeer = christmasCast.firstWhere((m) => m.name == 'Dasher');
      final frosty = christmasCast.firstWhere((m) => m.name == 'Frosty');
      const stalls = AreaSpec('Stalls', 'h', animals: true);
      const inn = AreaSpec('Inn', 'a');
      const yard = AreaSpec('Snowy Yard', 'n', indoor: false);
      expect(reindeer.mayBeIn(stalls), isTrue);
      expect(reindeer.mayBeIn(inn), isFalse);
      expect(reindeer.mayBeIn(yard), isTrue);
      expect(frosty.mayBeIn(stalls), isFalse);
      expect(frosty.mayBeIn(inn), isFalse);
      expect(frosty.mayBeIn(yard), isTrue);
    });

    test('GEN-071 the rules of a scene are those its cast and rooms call '
        'for, and none when nothing is barred', () {
      Person cast(String id) {
        final m = christmasCast.firstWhere((CastMember m) => m.id == id);
        return Person(
          id: m.id,
          name: m.name,
          gender: m.male ? Gender.male : Gender.female,
        );
      }

      const lost = Person(
        id: '?',
        name: 'Star',
        gender: Gender.male,
        isSilent: true,
      );
      const rooms = <AreaSpec>[
        AreaSpec('Inn', 'a'),
        AreaSpec('Stalls', 'h', animals: true),
        AreaSpec('Square', 'x', indoor: false),
      ];
      final people = <Person>[cast('D'), cast('S'), cast('F'), cast('V'), lost];
      final rules = christmasBarred(people, rooms);
      expect(rules.map((Barred b) => b.rule), <BarredRule>[
        BarredRule.animals,
        BarredRule.outdoors,
      ]);
      expect(rules[0].people, <int>[0, 3]);
      expect(rules[0].areas, <int>[0]);
      expect(rules[1].people, <int>[2]);
      expect(rules[1].areas, <int>[0, 1]);
      // Outdoors only: nothing to keep anybody out of.
      expect(christmasBarred(people, <AreaSpec>[rooms.last]), isEmpty);
      // No reindeer and no Frosty: no rule.
      expect(christmasBarred(<Person>[cast('S'), lost], rooms), isEmpty);
    });

    test('GEN-071 every case of the Christmas pack keeps the rules, says '
        'them, and nobody stands where they are kept out', () {
      var ruled = 0;
      for (final c in christmasPack()) {
        expect(christmasRuleFault(c), isNull, reason: c.id);
        if (c.barred.isNotEmpty) ruled++;
        for (var p = 0; p < c.people.length; p++) {
          expect(c.barredFrom(p, c.solution![p]), isFalse, reason: c.id);
        }
      }
      // Most cases have a reindeer or Frosty and a room indoors.
      expect(ruled, greaterThan(christmasPackCases.length ~/ 2));
    });

    test('GEN-071 no case of another mode keeps anybody out', () {
      for (final pack in <List<String>>[...casePacks.values, catPackCases]) {
        for (final text in pack) {
          expect(text, isNot(contains('\nbarred ')));
        }
      }
      final c = parseCase(casePacks['easy']!.first);
      expect(christmasRuleFault(c), isNull);
      final wrong = parseCase(
        cabin().replaceFirst('christmas-tutorial-001', 'tutorial-001'),
      );
      expect(christmasRuleFault(wrong), contains('keeps people out'));
    });

    test('GEN-071 a Christmas case in a place there is not is refused', () {
      final c = parseCase(
        cabin().replaceFirst('setting cabin', 'setting nowhere'),
      );
      expect(christmasRuleFault(c), contains('no place'));
    });

    test('GEN-071 the shipped check refuses a Christmas case whose rules '
        'differ from the data', () {
      final text = christmasPackCases.firstWhere(
        (String t) => t.contains('\nbarred animals'),
      );
      final c = parseCase(text);
      expect(christmasRuleFault(c), isNull);
      final none = c.copyWith(barred: const <Barred>[]);
      expect(christmasRuleFault(none), contains('rules on who may stand'));
    });
  });
}
