// The wording rulings of 2026-12-05 (owner, problems 88, 92, 95 and the
// vehicles, "Approve all"): the one object of its kind is "the" (GEN-074),
// the solved line (GEN-075), the Tulip Garden (GEN-076), a person in a
// vehicle and a cat on it, and the object's card per mode (GEN-078); and
// the rules of each mode for the menu (APP-UX-028) with the cats' climbing
// line (GEN-073).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/story.dart';

/// Two stools, one rug, one sofa of two squares, one car of two squares.
const String _home = '''
case test-the
title The Quiet Kitchen
setting home
area K Kitchen
area G Garden
kind c sit stool
kind r sit round rug
kind s sit two-seat sofa
kind b sit car
kind t block small table
grid Home 4 4
Kc. Kc. Kr. G..
Ks1 Ks1 K.. Gb1
K.. Kt. K.. Gb1
K.. K.. K.. G..
person A Anna f
person B Ben m
person C Cora f
silent D Dan m
clue A is on c
''';

/// The Flower Market's Tulip Beds.
const String _flowers = '''
case test-tulips
title The Quiet Tulips
setting flowers
area T Tulip Beds
area R Flower Rows
kind g block flower bed
grid Market 3 3
Tg. T.. R..
T.. T.. R..
T.. R.. R..
person A Anna f
person B Ben m
silent D Dan m
clue A is in T
''';

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  final c = parseCase(_home);
  int kind(String name) => c.kinds.indexWhere((ObjectKind k) => k.name == name);
  final stool = kind('stool');
  final rug = kind('round rug');
  final sofa = kind('two-seat sofa');
  final car = kind('car');
  final table = kind('small table');
  const anna = 0;
  const ben = 1;
  final en = wordings[Language.enGb]!;
  final ro = wordings[Language.ro]!;
  String say(Wording w, Clue clue, [Mode mode = Mode.detective]) =>
      plain(w.clue(c, clue, mode));

  group('GEN-074 the one object of its kind', () {
    test('GEN-074 a multi-square object counts once; two stools are two', () {
      expect(objectCount(c, stool), 2);
      expect(objectCount(c, rug), 1);
      expect(objectCount(c, sofa), 1);
      expect(objectCount(c, car), 1);
      expect(objectCount(c, -1), 0);
    });

    test('GEN-074 English says "the" for the one, "a" for two or more', () {
      expect(say(en, Is(anna, OnKind(rug))), 'She was on the round rug.');
      expect(say(en, Is(anna, OnKind(stool))), 'She was on a stool.');
      expect(
        say(en, Is(anna, BesideKind(sofa))),
        'She was beside the two-seat sofa.',
      );
      expect(
        say(en, Is(anna, Not(BesideKind(rug)))),
        // The rug borders another area (GEN-106); the statement already
        // says "the round rug" (owner, 2026-12-14).
        'She was not beside the round rug, in its area.',
      );
      expect(say(en, Is(anna, Sees(table))), 'She could see the small table.');
      // A denied possession keeps its "no".
      expect(
        say(en, Is(ben, Not(LineHas(rug, row: true)))),
        'He had no round rug in his row.',
      );
      expect(
        say(en, Is(ben, LineHas(rug, row: false))),
        'He had the round rug in his column, but was not on it.',
      );
    });

    test('GEN-074 Romanian: the bare noun after a preposition, the articled '
        'one after a verb or with its adjective', () {
      // The bare noun: the car is one word. Since 2026-12-11 the rug is a
      // "covor rotund" and the sofa a "canapea de două locuri" (owner: no
      // vague object names); a noun with its adjective keeps its article
      // after "pe" and "lângă".
      // The car borders another area (GEN-106).
      expect(
        say(ro, Is(anna, BesideKind(car))),
        'Era lângă mașină, în zona ei.',
      );
      expect(say(ro, Is(anna, OnKind(rug))), 'Era pe covorul rotund.');
      expect(say(ro, Is(anna, OnKind(stool))), 'Era pe un taburet.');
      expect(
        say(ro, Is(anna, BesideKind(sofa))),
        'Era lângă canapeaua de două locuri.',
      );
      expect(
        say(ro, Is(anna, Not(BesideKind(rug)))),
        'Nu era lângă covorul rotund, în zona lui.',
      );
      expect(say(ro, Is(anna, Sees(table))), 'Putea vedea masa mică.');
      expect(
        say(ro, Is(ben, Not(LineHas(rug, row: true)))),
        'Nu avea niciun covor rotund pe rândul său.',
      );
    });

    test('GEN-074 the other languages take their article for the one', () {
      expect(
        say(wordings[Language.fr]!, Is(anna, OnKind(rug))),
        contains('sur le tapis rond'),
      );
      expect(
        say(wordings[Language.es]!, Is(anna, BesideKind(rug))),
        contains('junto a la alfombra redonda'),
      );
      expect(
        say(wordings[Language.ptBr]!, Is(anna, BesideKind(rug))),
        contains('ao lado do tapete redondo'),
      );
      expect(
        say(wordings[Language.ptBr]!, Is(anna, OnKind(rug))),
        contains('no tapete redondo'),
      );
      for (final w in wordings.values) {
        expect(say(w, Is(anna, OnKind(rug))), isNotEmpty);
      }
    });
  });

  group('GEN-075 the solved line', () {
    // Anna alone with Dan's thing in the Kitchen; Ben and Cora in the
    // Garden. Square indexes are in reading order (4 by 4).
    final onRug = <int>[4, 11, 15, 2];
    final onFloor = <int>[4, 11, 15, 6];

    test('GEN-075 who, the find, the area, and the object on its square', () {
      for (final mode in <Mode>[Mode.detective, Mode.cat]) {
        final f = findOf(c, mode);
        expect(
          stripLinks(en.solvedLine(c, onRug, mode)),
          // The object first (owner, 2026-12-06); "on" in every mode
          // since 2026-12-07, when nothing is taken "from" it any more.
          '**Anna** found the ${f.name} on the round rug in the **Kitchen**.',
        );
        expect(
          stripLinks(en.solvedLine(c, onFloor, mode)),
          '**Anna** ${f.did} the ${f.name} in the **Kitchen**.',
        );
      }
    });

    test('GEN-075 Romanian: "pe covor" for a find, in every mode', () {
      // "a luat ..., de pe covor" for the detective until 2026-12-07
      // (owner, problems 109 and 110).
      final lost = stripLinks(ro.solvedLine(c, onRug, Mode.detective));
      expect(lost, startsWith('**Anna** a găsit '));
      expect(lost, endsWith(' în **bucătărie**, pe covorul rotund.'));
      final found = stripLinks(ro.solvedLine(c, onRug, Mode.cat));
      expect(found, startsWith('**Anna** a găsit '));
      expect(found, endsWith(' în **bucătărie**, pe covorul rotund.'));
      expect(
        stripLinks(ro.solvedLine(c, onFloor, Mode.cat)),
        endsWith(' în **bucătărie**.'),
      );
      for (final w in wordings.values) {
        final line = plain(w.solvedLine(c, onRug, Mode.cat));
        expect(line, contains('Anna'));
        expect(line.split('. ').length, 1, reason: line);
      }
    });
  });

  group('GEN-076 the Tulip Garden', () {
    final t = parseCase(_flowers);
    test('GEN-076 the area is named as the garden, never among the tulips', () {
      expect(
        plain(en.clue(t, t.clues.first, Mode.cat)),
        'She was in the Tulip Garden.',
      );
      expect(
        plain(ro.clue(t, t.clues.first, Mode.cat)),
        'Era în grădina cu lalele.',
      );
      expect(en.name(NameKind.area, 'Tulip Beds'), 'Tulip Garden');
      // The tab the room's whole name since problem 123 (2026-12-07).
      expect(ro.name(NameKind.area, 'Tulip Beds'), 'Grădină cu lalele');
      for (final w in wordings.values) {
        final said = plain(w.clue(t, t.clues.first, Mode.cat)).toLowerCase();
        for (final among in <String>[
          'among',
          'printre',
          'parmi',
          'entre',
          'wśród',
        ]) {
          expect(said, isNot(contains(among)), reason: said);
        }
      }
    });
  });

  group('GEN-078 vehicles', () {
    test('GEN-078 the vehicles are one list in the engine', () {
      expect(
        vehicleKinds,
        containsAll(<String>[
          'car',
          'bus',
          'tractor',
          'boat',
          'canoe',
          'lifeboat',
          'rickshaw',
          'wagon',
          'sleigh',
          'toboggan',
        ]),
      );
      expect(isVehicle(c, car), isTrue);
      expect(isVehicle(c, rug), isFalse);
      expect(isVehicle(c, -1), isFalse);
    });

    test('GEN-078 a person is in the car, a cat on it', () {
      expect(say(en, Is(ben, OnKind(car))), 'He was in the car.');
      expect(say(en, Is(ben, OnKind(car)), Mode.cat), 'He was on the car.');
      expect(say(ro, Is(ben, OnKind(car))), 'Era în mașină.');
      expect(say(ro, Is(ben, OnKind(car)), Mode.cat), 'Era pe mașină.');
      expect(
        say(en, Is(ben, LineHas(car, row: false))),
        'He had the car in his column, but was not in it.',
      );
      // Ben alone with the thing in the Garden, on a square of the car.
      final inCar = <int>[4, 11, 0, 7];
      // "in the car" since 2026-12-07 (owner, problems 109 and 110: found,
      // no longer taken "from the car").
      expect(
        stripLinks(en.solvedLine(c, inCar, Mode.detective)),
        endsWith(' in the car in the **Garden**.'),
      );
      expect(
        stripLinks(en.solvedLine(c, inCar, Mode.cat)),
        endsWith(' on the car in the **Garden**.'),
      );
      expect(ro.solvedLine(c, inCar, Mode.detective), endsWith(', în mașină.'));
    });

    test('GEN-078 the card of an object speaks of the mode in play', () {
      expect(en.objectUseLines(c, car, Mode.detective), <String>[
        'People can be inside it, in the front or the back.',
      ]);
      expect(en.objectUseLines(c, stool, Mode.detective), <String>[
        // "be on it", not "stand" (owner, 2026-12-12, the gameplay audit A-06).
        'People can be on it.',
      ]);
      expect(en.objectUseLines(c, table, Mode.detective), <String>[
        'Nobody can be here.',
      ]);
      expect(en.objectUseLines(c, car, Mode.cat), <String>[
        'Cats can sit on top of it.',
      ]);
      expect(ro.objectUseLines(c, car, Mode.detective), <String>[
        'Oamenii pot fi în ea, în față sau în spate.',
      ]);
      expect(ro.objectUseLines(c, car, Mode.cat), <String>[
        'Pisicile pot sta deasupra.',
      ]);
      for (final w in wordings.values) {
        for (final mode in Mode.values) {
          for (var k = 0; k < c.kinds.length; k++) {
            expect(w.objectUseLines(c, k, mode), isNotEmpty);
          }
        }
      }
    });
  });

  test('GEN-078 the reindeer and Frosty kept off vehicles: the rule line '
      'says so, and so does the card of the vehicle', () {
    var seen = 0;
    for (final text in christmasPackCases) {
      final x = parseCase(text);
      for (final b in x.barred) {
        // The kinds the line names: none wholly inside barred areas
        // (owner, 2026-12-07, problem 116).
        if (barredLine(x, b).kinds.isEmpty) continue;
        seen++;
        final line = stripLinks(en.barredRule(x, b, Mode.christmas));
        final roLine = stripLinks(ro.barredRule(x, b, Mode.christmas));
        // The case's own objects since 2026-12-05 (problem 102).
        expect(line, contains('never '));
        expect(roLine, contains('niciodată '));
        for (final k in b.kinds) {
          // The combined line only when both rules keep their people off
          // the kind; else each rule's own line (owner, 2026-12-09, R01).
          final both = x.barred.where((y) => y.kinds.contains(k)).length == 2;
          final enLines = en.objectUseLines(x, k, Mode.christmas);
          final roLines = ro.objectUseLines(x, k, Mode.christmas);
          if (both) {
            expect(enLines, contains("Reindeer and Frosty can't be here."));
            expect(roLines, contains('Renii și Frosty nu pot fi aici.'));
          } else {
            expect(
              enLines,
              isNot(contains("Reindeer and Frosty can't be here.")),
            );
            expect(enLines, contains(en.barredHere(x, b, Mode.christmas)));
            expect(roLines, contains(ro.barredHere(x, b, Mode.christmas)));
          }
        }
        for (final w in wordings.values) {
          expect(w.barredRule(x, b, Mode.christmas), isNotEmpty);
        }
      }
      if (seen > 40) break;
    }
    expect(seen, greaterThan(0));
    // A rule with no vehicle names only the areas (problem 102).
    const none = Barred(BarredRule.animals, <int>[0], <int>[0]);
    expect(
      stripLinks(en.barredRule(c, none, Mode.christmas)),
      // Owner, 2026-12-12 (the gameplay audit C-21): "never goes".
      'Reindeer never go in the Kitchen.',
    );
    expect(
      en.modeRules(Mode.christmas)[1].$1,
      'Reindeer stay out of houses, shops, halls and vehicles.',
    );
    expect(
      ro.modeRules(Mode.christmas)[2].$1,
      'Frosty nu intră niciodată în clădiri sau în vehicule.',
    );
  });

  test(
    'GEN-078 no object card of the Christmas pack keeps Frosty or a '
    'reindeer off a kind the answer puts them on (owner, 2026-12-09, R01)',
    () {
      var combined = 0;
      var single = 0;
      for (final text in christmasPackCases) {
        final x = parseCase(text);
        for (var k = 0; k < x.kinds.length; k++) {
          final lines = en.objectUseLines(x, k, Mode.christmas);
          final barring = x.barred.where((b) => b.kinds.contains(k)).toList();
          if (lines.contains("Reindeer and Frosty can't be here.")) {
            combined++;
            expect(barring.length, 2, reason: '${x.id} ${x.kinds[k].name}');
          } else if (barring.isNotEmpty) {
            single++;
          }
          // Nobody a rule keeps off the kind stands on it in the answer.
          for (final b in barring) {
            for (final p in b.people) {
              expect(
                x.cells[x.solution![p]].kind,
                isNot(k),
                reason: '${x.id}: ${x.people[p].name} on ${x.kinds[k].name}',
              );
            }
          }
        }
      }
      expect(combined, greaterThan(0));
      expect(single, greaterThan(0));
    },
  );

  test('GEN-073 the cats climbing rule, and the rules of each mode for the '
      'menu (APP-UX-028)', () {
    expect(
      en.catsClimbRule(),
      'Cats can also sit on tables, shelves and other furniture.',
    );
    expect(
      ro.catsClimbRule(),
      'Pisicile pot sta și pe mese, rafturi și altă mobilă.',
    );
    expect(Mode.values.map(en.rulesMenuLabel), <String>[
      'Detective rules',
      'Cat rules',
      'Christmas rules',
    ]);
    expect(Mode.values.map(ro.rulesMenuLabel), <String>[
      'Reguli: detectiv',
      'Reguli: pisici',
      'Reguli: Crăciun',
    ]);
    expect(en.modeRules(Mode.cat), <(String, String)>[
      ('Never two cats in one row or one column.', 'cat'),
      ('Cats can also sit on tables, shelves and other furniture.', 'cat'),
      ("Cats don't go in the water.", 'cat'),
      ('The only cat in the same area as the mouse found it.', 'mouse'),
      // R18 (owner, 2026-12-09): on all three doors.
      ('Each case may add its own rule, shown above the statements.', 'cat'),
    ]);
    const about = <String>{
      'person', 'cat', 'mouse', 'reindeer', 'frosty', 'friend', 'thing', //
    };
    for (final w in wordings.values) {
      for (final mode in Mode.values) {
        final lines = w.modeRules(mode);
        expect(lines, hasLength(en.modeRules(mode).length));
        for (final (line, who) in lines) {
          expect(line, isNotEmpty);
          expect(about, contains(who));
        }
      }
    }
    // A Cats case names the objects a cat cannot sit on, and says nothing
    // when every object allows one (GEN-102, owner, 2026-12-12).
    expect(
      stripLinks(en.catsClimbLine(c)),
      'Cats can sit on every object except the small table.',
    );
    final climbing = parseCase(
      _home.replaceFirst('clue A is on c', 'clue A is on c\nclimb t'),
    );
    expect(en.catsClimbLine(climbing), '');
    expect(en.rules(c, Mode.cat), contains(en.catsClimbLine(c)));
    expect(en.rules(c, Mode.detective), isNot(contains(en.catsClimbLine(c))));
  });
}
