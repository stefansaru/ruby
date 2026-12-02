// Fuzzing the core where the explore tests of test/explore/ do not reach
// (audit of 2026-12-01): the Christmas pack and the lessons, damage aimed
// at what the case text gained that day, and a player who also taps off
// the board and opens a hint walk on every board.
//
//   R1  Damaged text of a Christmas case or a lesson, or text damaged where
//       the format grew on 2026-12-01 (the `lost` line and the `?` piece,
//       looks, digit kind codes, instance marks of long objects, settings
//       and area names that do not exist) is refused with a
//       CaseFormatException or reads back unchanged. A case that reads
//       and states an answer can be played, hinted and said in every
//       language without an error, and `checkShipped` reports on it
//       without throwing.
//   R2  Random play on every kind of case a player can open, taps off the
//       board included: nothing throws; nobody stands off the board, on a
//       square that holds nobody, or on somebody else's square; the walk
//       of every hint has steps, a walk to place somebody ends on the
//       square of the hint, and a walk about a wrong piece rings that
//       piece's square.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/lessons/lessons.dart';

import '../support/explore.dart';

/// Words and characters the damage below puts in: the new parts of the
/// format, and their near misses.
const List<String> _words = <String>[
  'hat', 'glasses', 'scarf', 'monocle', '!hat', 'any', 'm', 'f', //
  'star', 'toy_drum', 'reindeer', 'present', '?', '*', '=', '-', '.',
  '7', '0', '26', '27', '-1', 'atlantis', 'Nowhere', 'home', 'lost',
];
const String _chars = '?*=.-|!0123456789abcxyzKGHQ';

/// One small damage to [text], often where the format grew on 2026-12-01.
String _damaged(String text, Random rnd) {
  final lines = text.trimRight().split('\n');
  final i = rnd.nextInt(lines.length);
  final words = lines[i].split(' ');
  String pick(List<String> from) => from[rnd.nextInt(from.length)];
  switch (rnd.nextInt(9)) {
    case 0:
      lines.removeAt(i);
    case 1:
      lines.insert(i, lines[rnd.nextInt(lines.length)]);
    case 2:
      // A word replaced by one of the new ones.
      words[rnd.nextInt(words.length)] = pick(_words);
      lines[i] = words.join(' ');
    case 3:
      // One character of one word replaced: a square's area, kind or
      // instance mark, a person's letter, a digit.
      final w = rnd.nextInt(words.length);
      final word = words[w];
      if (word.isNotEmpty) {
        final k = rnd.nextInt(word.length);
        words[w] =
            word.substring(0, k) +
            _chars[rnd.nextInt(_chars.length)] +
            word.substring(k + 1);
        lines[i] = words.join(' ');
      }
    case 4:
      // The `lost` line: added, changed or taken away.
      final at = lines.indexWhere((String l) => l.startsWith('lost '));
      if (at >= 0 && rnd.nextBool()) {
        lines.removeAt(at);
      } else if (at >= 0) {
        lines[at] = 'lost ${pick(_words)}';
      } else {
        lines.insert(1 + rnd.nextInt(3), 'lost ${pick(lostThings)}');
      }
    case 5:
      // A person's looks changed.
      final people = <int>[
        for (var k = 0; k < lines.length; k++)
          if (lines[k].startsWith('person ') || lines[k].startsWith('victim '))
            k,
      ];
      if (people.isNotEmpty) {
        final k = people[rnd.nextInt(people.length)];
        final t = lines[k].split(' ');
        final looks = '${pick(_words)},${pick(_words)}';
        lines[k] =
            (t.length > 4
                    ? <String>[...t.sublist(0, 4), looks]
                    : <String>[...t, looks])
                .join(' ');
      }
    case 6:
      // The setting or an area's name is one no place has.
      final at = lines.indexWhere(
        (String l) => l.startsWith(rnd.nextBool() ? 'setting ' : 'area '),
      );
      if (at >= 0) {
        lines[at] = lines[at].startsWith('setting ')
            ? 'setting atlantis'
            : '${lines[at].substring(0, 7)}Quux Room';
      }
    case 7:
      // `person` and `silent` swapped on a line (`victim` was the keyword
      // of `silent` until 2026-12-02 and is still read).
      if (words.first == 'person') {
        words[0] = 'silent';
      } else if (words.first == 'silent' || words.first == 'victim') {
        words[0] = 'person';
      }
      lines[i] = words.join(' ');
    default:
      final w = rnd.nextInt(words.length);
      final n = int.tryParse(words[w]);
      words[w] = n == null
          ? '${rnd.nextInt(30) - 3}'
          : '${n + rnd.nextInt(5) - 2}';
      lines[i] = words.join(' ');
  }
  return '${lines.join('\n')}\n';
}

/// Checks R2 on the board as it stands, and the walk of its hint.
void _checkBoard(CaseSession play, Mode mode, String what) {
  final c = play.c;
  final seen = <int>{};
  for (var p = 0; p < play.pos.length; p++) {
    final x = play.pos[p];
    if (x < 0) continue;
    expect(x, lessThan(c.cells.length), reason: what);
    expect(c.canOccupy(x), isTrue, reason: what);
    expect(seen.add(x), isTrue, reason: '$what: two on one square');
  }
  expect(play.selected, inInclusiveRange(0, c.people.length - 1));
  final hint = play.hint();
  if (hint == null) {
    expect(play.solved, isTrue, reason: what);
    return;
  }
  final walk = hintWalk(c, play.pos, hint, mode: mode);
  expect(walk.steps, isNotEmpty, reason: what);
  for (final s in walk.steps) {
    expect(s.text, isNotEmpty, reason: what);
  }
  if (hint.wrong) {
    expect(walk.steps.last.spot, play.pos[hint.person], reason: what);
  } else {
    expect(hint.cell, c.solution![hint.person], reason: what);
    // The last step leaves the one square (or says it does, with nothing
    // to take away: somebody whose square is the only one free).
    final last = walk.steps.last;
    if (last.before.isNotEmpty) {
      expect(last.left, <int>{hint.cell}, reason: what);
    }
  }
}

/// A few dozen random actions on [play], taps off the board among them.
void _play(CaseSession play, Random rnd, Mode mode, String what, int steps) {
  final c = play.c;
  for (var step = 0; step < steps; step++) {
    final roll = rnd.nextInt(100);
    final String did;
    if (roll < 45) {
      final cell = rnd.nextInt(10) == 0
          ? <int>[-1, c.cells.length, -999][rnd.nextInt(3)]
          : rnd.nextInt(c.cells.length);
      did = 'tap $cell: ${play.tap(cell).name}';
    } else if (roll < 55) {
      final p = rnd.nextInt(c.people.length);
      play.remove(p);
      did = 'lift $p';
    } else if (roll < 65) {
      final p = rnd.nextInt(c.people.length);
      play.select(p);
      did = 'select $p';
    } else if (roll < 92) {
      final hint = play.hint();
      if (hint == null) {
        did = 'hint: none';
      } else if (hint.wrong) {
        play.remove(hint.person);
        did = 'hint: lift ${hint.person}';
      } else {
        play.select(hint.person);
        did = 'hint: ${play.tap(hint.cell).name}';
      }
    } else if (roll < 97) {
      did = 'last square ${play.lastSquare}';
    } else {
      play.clear();
      did = 'clear';
    }
    _checkBoard(play, mode, '$what, step $step ($did) on ${play.pos}');
  }
}

void main() {
  tearDown(dropTestWordings);

  test('R1 damaged Christmas and lesson cases, and damage aimed at what the '
      'format gained on 2026-12-01', () {
    final rnd = Random(2026);
    final sources = <String>[
      for (final pack in christmasPacks.values)
        for (var i = 0; i < pack.length; i += 7) pack[i],
      for (final lesson in lessons) lesson.text,
      for (final text in spread(shipped(), 20)) text.text,
    ];
    var refused = 0;
    var parsed = 0;
    var played = 0;
    for (var n = 0; n < 1500 * depth; n++) {
      var text = sources[n % sources.length];
      for (var k = rnd.nextInt(3); k >= 0; k--) {
        text = _damaged(text, rnd);
      }
      final CaseDef c;
      try {
        c = parseCase(text);
      } on CaseFormatException {
        refused++;
        continue;
      }
      parsed++;
      final written = writeCase(c);
      expect(writeCase(parseCase(written)), written, reason: text);
      if (c.solution == null) continue;
      played++;
      final mode = c.lost != null
          ? Mode.christmas
          : (rnd.nextBool() ? Mode.detective : Mode.cat);
      final play = CaseSession(c);
      _play(play, rnd, mode, text, 12);
      // Said in a language drawn for it, everything a card shows.
      useTestWording(
        wordings[Language.values[rnd.nextInt(Language.values.length)]]!,
      );
      for (final clue in <Clue>[...c.clues, ...c.extras]) {
        expect(describeClue(c, clue, mode), isNotEmpty);
      }
      expect(describeSilent(c, mode), isA<String>());
      describeRules(c, mode);
      dropTestWordings();
      // The honest check reports, and never throws.
      if (c.cells.length <= 36) {
        expect(
          checkShipped(text, Tier.values[rnd.nextInt(Tier.values.length)]),
          anyOf(isNull, isA<String>()),
        );
      }
    }
    expect(refused, greaterThan(300));
    expect(parsed, greaterThan(100));
    expect(played, greaterThan(20));
  });

  test('R2 random play on every kind of case, with taps off the board and a '
      'hint walk on every board', () {
    final rnd = Random(4040);
    final cases = <(String, Mode)>[
      for (final s in spread(shipped(), 24)) (s.text, Mode.detective),
      for (final s in spread(shipped(), 12)) (s.text, Mode.cat),
      for (final pack in christmasPacks.values)
        for (var i = 0; i < pack.length; i += 9) (pack[i], Mode.christmas),
      for (final lesson in lessons) (lesson.text, Mode.detective),
    ];
    for (final (text, mode) in cases) {
      final c = parseCase(text);
      _play(CaseSession(c), rnd, mode, c.id, 25 * depth);
    }
  });
}
