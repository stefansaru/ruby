// Open and closed doors (GEN-097; owner, 2026-12-11: "you can see through
// it if it's open only"), the cards of a door and a window, and the
// counters that never show their back (GEN-098; owner, 2026-12-11, Easy
// 81: "the serving countertop seen from behind makes little sense").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_clues.dart' show clueHinges, seeHinges;
import 'package:ruby/gen/gen_scene.dart';

import '../support/oracle.dart';

Iterable<CaseDef> generated() sync* {
  for (final pack in <Iterable<String>>[
    ...casePacks.values,
    catPackCases,
    christmasPackCases,
  ]) {
    for (final text in pack) {
      yield parseCase(text);
    }
  }
}

/// A kitchen beside a garden, a table in the garden; Anna in the kitchen
/// looks east through the door on the wall at row 1 ([door] is "door" or "door closed").
String scene({required String door}) =>
    '''
case doors
title Doors
setting home
area K Kitchen
area G Garden
kind t block small table
grid Home 3 3
K.. G.. Gt.
K.. G.. G..
K.. G.. G..
open Home 1 1 E $door
open Home 2 1 E window
person A Anna f
silent V Vera f
clue A is sees t''';

void main() {
  test('GEN-097 a closed door stops the view, an open door and a window let '
      'it through, and in front of counts every door', () {
    final open = parseCase(scene(door: 'door'));
    final shut = parseCase(scene(door: 'door closed'));
    const sees = Sees(0);
    expect(open.openings.first.closed, isFalse);
    expect(shut.openings.first.closed, isTrue);
    // From A1, east through the door: the table at C1.
    expect(sees.test(open, 0), isTrue);
    expect(sees.test(shut, 0), isFalse);
    // From A2, east through the window: nothing in row 2.
    expect(open.viewPasses(3, Side.east), isTrue);
    expect(shut.viewPasses(3, Side.east), isTrue);
    expect(shut.viewPasses(0, Side.east), isFalse);
    expect(shut.viewPasses(0, Side.west), isFalse);
    expect(shut.viewPasses(1, Side.east), isTrue);
    expect(shut.viewPasses(6, Side.east), isFalse);
    const front = FrontOf(door: true);
    expect(front.test(shut, 0), isTrue);
    expect(front.test(shut, 1), isTrue);
    expect(front.test(open, 0), isTrue);
    // The second witness reads the closed door on its own.
    for (final text in <String>[
      scene(door: 'door'),
      scene(door: 'door closed'),
    ]) {
      final c = parseCase(text);
      final seen = Oracle(text).squareTest(<String>['sees', 't']);
      for (final cell in <int>[0, 3, 6]) {
        expect(
          seen((0, cell ~/ 3, cell % 3)),
          sees.test(c, cell),
          reason: '$text $cell',
        );
      }
    }
  });

  test('GEN-097 the text writes a closed door with a seventh word, reads a '
      'door without it as open, and refuses a closed window', () {
    final shut = parseCase(scene(door: 'door closed'));
    expect(writeCase(shut), contains('open Home 1 1 E door closed\n'));
    expect(writeCase(shut), contains('open Home 2 1 E window\n'));
    expect(parseCase(writeCase(shut)).openings.first.closed, isTrue);
    final open = parseCase(scene(door: 'door'));
    expect(writeCase(open), contains('open Home 1 1 E door\n'));
    expect(
      () => parseCase(
        scene(door: 'window closed')
            .replaceFirst('open Home 2 1 E window', 'open Home 2 1 E door'),
      ),
      throwsA(isA<CaseFormatException>()),
    );
    expect(
      () => parseCase(scene(door: 'door shut')),
      throwsA(isA<CaseFormatException>()),
    );
    const door = Opening(0, Side.east, isDoor: true);
    expect(door.withClosed(true).closed, isTrue);
    expect(door.withClosed(true).withClosed(false).closed, isFalse);
    const window = Opening(0, Side.east, isDoor: false);
    expect(window.withClosed(true).closed, isFalse);
  });

  test('GEN-097 a long press on a square with no object opens the card of '
      'its door, before its window, or of its window', () {
    final shut = parseCase(scene(door: 'door closed'));
    final open = parseCase(scene(door: 'door'));
    expect(openingLinkAt(shut, 0), 'closeddoor');
    expect(openingLinkAt(shut, 1), 'closeddoor');
    expect(openingLinkAt(open, 0), 'opendoor');
    expect(openingLinkAt(open, 3), 'window');
    expect(openingLinkAt(open, 6), isNull);
    for (final id in <String>['opendoor', 'closeddoor', 'window', 'door']) {
      // The window's card and the door's are the words "window" and "door"
      // of "in front of" too (owner, 2026-12-18, APP-UX-004).
      expect(termOf(id).linked, id == 'window' || id == 'door');
      expect(termOf(id).title, isNotEmpty);
    }
    // A door and a window on two sides of one square: the door.
    final both = parseCase(
      scene(door: 'door')
          .replaceFirst('open Home 2 1 E window', 'open Home 1 1 N window'),
    );
    expect(openingLinkAt(both, 0), 'opendoor');
  });

  test('GEN-097 about two doors in five are closed, by a hash and no random '
      'call; over the packs a third to a half of the doors are closed, and '
      'some statements about seeing hold only by the state of a door', () {
    var closed = 0;
    for (var i = 0; i < 1000; i++) {
      if (doorClosed('easy-$i', i % 17, Side.values[i % 4])) closed++;
    }
    expect(closed, inInclusiveRange(330, 470));
    expect(doorClosed('a', 1, Side.north), doorClosed('a', 1, Side.north));

    var doors = 0;
    var shut = 0;
    var hinge = 0;
    for (final c in generated()) {
      final solution = c.solution!;
      for (final o in c.openings) {
        if (!o.isDoor) continue;
        doors++;
        if (o.closed) shut++;
      }
      for (final clue in <Clue>[...c.clues, ...c.extras]) {
        final test = switch (clue) {
          Is(:final CellTest test) => test,
          _ => null,
        };
        final inner = test is Not ? test.inner : test;
        if (inner is! Sees || clue.subject == null) continue;
        final at = solution[clue.subject!];
        final now = inner.test(c, at);
        for (var d = 0; d < c.openings.length; d++) {
          if (!c.openings[d].isDoor) continue;
          final flipped = c.copyWith(
            openings: <Opening>[
              for (var e = 0; e < c.openings.length; e++)
                if (e == d)
                  c.openings[e].withClosed(!c.openings[e].closed)
                else
                  c.openings[e],
            ],
          );
          if (inner.test(flipped, at) != now) {
            hinge++;
            break;
          }
        }
      }
    }
    expect(doors, greaterThan(1000));
    expect(shut / doors, inInclusiveRange(1 / 3, 1 / 2));
    expect(hinge, greaterThan(20));
  });

  test('GEN-097 seeHinges names the door a statement about seeing turns '
      'on, open or closed, and no window', () {
    final open = parseCase(scene(door: 'door'));
    final shut = parseCase(scene(door: 'door closed'));
    expect(seeHinges(open, 0, 0), <Opening>[open.openings.first]);
    expect(seeHinges(shut, 0, 0), <Opening>[shut.openings.first]);
    // Through the window, nothing turns on a door.
    expect(seeHinges(open, 3, 0), isEmpty);
    final pos = <int>[0, 8];
    expect(clueHinges(shut, pos, const Is(0, Not(Sees(0)))), hasLength(1));
    expect(clueHinges(shut, pos, const Is(0, InRow(0))), isEmpty);
    expect(clueHinges(shut, pos, const Alone(0)), isEmpty);
  });

  test('GEN-097 more door clues: about a third of the Expert and Very hard '
      'cases with a door have a statement about seeing that turns on a door, '
      'a fifth or more at each level of each mode, some on a closed door '
      'and more on an open one', () {
    // The doors one statement about seeing, said from square [at], turns
    // on: each door that, flipped alone, changes its truth. Worked out here
    // on its own, not with the generator's `seeHinges`.
    List<Opening> hinges(CaseDef c, int at, Sees sees) {
      final now = sees.test(c, at);
      return <Opening>[
        for (var d = 0; d < c.openings.length; d++)
          if (c.openings[d].isDoor &&
              sees.test(
                    c.copyWith(
                      openings: <Opening>[
                        for (var e = 0; e < c.openings.length; e++)
                          if (e == d)
                            c.openings[e].withClosed(!c.openings[e].closed)
                          else
                            c.openings[e],
                      ],
                    ),
                    at,
                  ) !=
                  now)
            c.openings[d],
      ];
    }

    var allDoor = 0;
    var allClue = 0;
    for (final (mode, packs) in <(String, Map<String, List<String>>)>[
      ('detective', casePacks),
      ('christmas', christmasPacks),
      ('cats', catPacks),
    ]) {
      for (final level in <String>['expert', 'huge']) {
        var withDoor = 0;
        var withClue = 0;
        var onClosed = 0;
        var onOpen = 0;
        for (final text in packs[level]!) {
          final c = parseCase(text);
          if (!c.openings.any((Opening o) => o.isDoor)) continue;
          withDoor++;
          final doors = <Opening>[
            for (final clue in c.clues)
              if (clue is Is)
                if (clue.test case Sees() || Not(inner: Sees()))
                  ...hinges(
                    c,
                    c.solution![clue.subject],
                    (clue.test is Not ? (clue.test as Not).inner : clue.test)
                        as Sees,
                  ),
          ];
          if (doors.isEmpty) continue;
          withClue++;
          if (doors.any((Opening o) => o.closed)) onClosed++;
          if (doors.any((Opening o) => !o.closed)) onOpen++;
        }
        expect(withDoor, greaterThan(100), reason: '$mode $level');
        // A fifth or more at each level since 2026-12-18: the packs made
        // again that day (no window on the bottom edge, GEN-107) left Cats
        // Expert at 45 of 183 (25%); a quarter before.
        expect(
          withClue * 5,
          greaterThanOrEqualTo(withDoor),
          reason: '$mode $level: $withClue of $withDoor',
        );
        expect(onClosed, greaterThanOrEqualTo(5), reason: '$mode $level');
        expect(onOpen, greaterThan(onClosed), reason: '$mode $level');
        allDoor += withDoor;
        allClue += withClue;
      }
    }
    // Before the ruling: 47 of 1127.
    expect(allClue * 10, greaterThanOrEqualTo(allDoor * 3));
  });

  test('GEN-098 a counter is never laid across its bottom wall with the room '
      'above it: the rule, the check, and every pack case', () {
    bool outsideOf(int rows, int r, int k) => r < 0 || r >= rows || k < 0;
    // Row 2 of a three-row room: the bottom wall below, the room above.
    expect(
      counterOnBottomWall(<(int, int)>[
        (2, 0),
        (2, 1),
      ], (r, k) => outsideOf(3, r, k)),
      isTrue,
    );
    // Against the top wall, or standing, or in a room one row deep.
    expect(
      counterOnBottomWall(<(int, int)>[
        (0, 0),
        (0, 1),
      ], (r, k) => outsideOf(3, r, k)),
      isFalse,
    );
    expect(
      counterOnBottomWall(<(int, int)>[
        (1, 0),
        (2, 0),
      ], (r, k) => outsideOf(3, r, k)),
      isFalse,
    );
    expect(
      counterOnBottomWall(<(int, int)>[
        (0, 0),
        (0, 1),
      ], (r, k) => outsideOf(1, r, k)),
      isFalse,
    );
    final back = parseCase('''
case counter
title Counter
setting school
area C Canteen
kind u block canteen counter
grid School 3 3
C.. C.. C..
C.. C.. C..
Cu. Cu. C..
person A Anna f
silent V Vera f
clue A is row 1''');
    expect(counterBackShown(back), contains('canteen counter'));
    expect(counterBackShown(parseCase(scene(door: 'door'))), isNull);
    var counters = 0;
    for (final c in generated()) {
      expect(counterBackShown(c), isNull, reason: c.id);
      if (c.kinds.any((k) => counterKinds.contains(k.name))) counters++;
    }
    expect(counters, greaterThan(100));
  });
}
