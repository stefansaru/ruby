// What a case is about (docs/features/Modes.md): one of ten lost things
// for the detective, one of ten finds for the cats, what is lost at
// Christmas. GEN-043, GEN-059. These tests read the shipped packs; the
// rules of the silent piece without the packs are in silent_piece_test.dart.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/base.dart' show objectCount;
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart' show isVehicle;
import 'package:ruby/engine/wording.dart';

String plain(String s) => s.replaceAll('**', '');

/// True when [clue] is true or false depending on where the silent piece
/// stands: such a sentence must name a thing.
bool countsThePiece(Clue clue) => switch (clue) {
  Alone() ||
  AloneWith() ||
  OnlyOne() ||
  AllOthers() ||
  Count() ||
  More() => true,
  Others(:final Selector who) => who.gender == null && who.trait == null,
  Negated(:final Clue inner) => countsThePiece(inner),
  _ => false,
};

void main() {
  final all = <CaseDef>[
    for (final pack in casePacks.values)
      for (final text in pack) parseCase(text),
  ];
  final christmas = <CaseDef>[
    for (final text in christmasPackCases) parseCase(text),
  ];
  final plainFind = detectiveFinds.first;

  group('what a case is about', () {
    test('GEN-043 the finds take turns by the number of the case', () {
      final pack = casePacks['tutorial']!;
      expect(
        <String>[for (var i = 0; i < 11; i++) findOf(parseCase(pack[i])).key],
        <String>[
          'ruby', 'wallet', 'necklace', 'crown', 'pocket_watch', //
          'painting', 'gold_coin', 'diamond_ring', 'key', 'piggy_bank',
          'ruby',
        ],
      );
      expect(
        <String>[
          for (var i = 0; i < 10; i++) findOf(parseCase(pack[i]), Mode.cat).key,
        ],
        <String>[
          'mouse', 'kitten', 'fish', 'wool', 'toy_bird', //
          'collar_bell', 'feather_toy', 'treat_bag', 'sardine_tin', 'sock',
        ],
      );
    });

    test('GEN-059 every tier has each of the ten finds ten times, in both '
        'stories', () {
      for (final entry in casePacks.entries) {
        for (final mode in <Mode>[Mode.detective, Mode.cat]) {
          final count = <String, int>{};
          for (final text in entry.value) {
            final key = findOf(parseCase(text), mode).key;
            count[key] = (count[key] ?? 0) + 1;
          }
          expect(count.keys, hasLength(10), reason: '${entry.key} $mode');
          if (entry.value.length == 100) {
            expect(count.values.toSet(), <int>{
              10,
            }, reason: '${entry.key} $mode');
          }
        }
      }
    });

    test('GEN-059 no shipped case has a victim, a gun or a look on the '
        'silent piece, and no statement counts it as a man, a woman or a '
        'look', () {
      for (final c in <CaseDef>[...all, ...christmas]) {
        final v = c.silent;
        expect(v, c.people.length - 1, reason: c.id);
        expect(c.people[v].traits, isEmpty, reason: c.id);
        expect(c.people[v].isThing, isTrue, reason: c.id);
        for (final mode in Mode.values) {
          final key = findOf(c, mode).key;
          expect(key, isNot(anyOf('victim', 'gun')), reason: c.id);
        }
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          final inner = clue is Negated ? clue.inner : clue;
          final who = switch (inner) {
            Others(:final Selector who) || Group(:final Selector who) => who,
            _ => null,
          };
          if (who == null || (who.gender == null && who.trait == null)) {
            continue;
          }
          expect(who.matches(c.people[v]), isFalse, reason: c.id);
        }
      }
      // What is lost at Christmas is the find of every mode.
      for (final c in christmas) {
        expect(findOf(c).named, isFalse);
        expect(findOf(c, Mode.cat).key, c.lost);
      }
    });
  });

  group('the statements of a case about a thing', () {
    test('GEN-043 name the thing wherever it is counted, and only there', () {
      var named = 0;
      void check(CaseDef c, Mode mode) {
        final find = findOf(c, mode);
        final silent = c.people[c.silent].name;
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          final told = plain(describeClue(c, clue, mode));
          if (find.named) continue;
          expect(told, isNot(contains(silent)), reason: '${c.id}: $told');
          expect(told, endsWith('.'));
          if (countsThePiece(clue)) {
            named++;
            expect(told, contains('the ${find.name}'), reason: c.id);
          } else if (mode == Mode.cat) {
            expect(told, isNot(contains(find.name)), reason: c.id);
          } else {
            expect(
              told,
              plain(describeClue(c, clue, mode, plainFind)),
              reason: c.id,
            );
          }
        }
      }

      for (final c in all) {
        check(c, Mode.detective);
        check(c, Mode.cat);
      }
      for (final c in christmas) {
        check(c, Mode.christmas);
      }
      expect(named, greaterThan(50));
    });

    test('GEN-043 each kind of counting statement has its own words', () {
      // Hand-made clues on a real scene, told about the ruby.
      // A case with one vehicle alone of its kind, which a person is "in"
      // (GEN-074, GEN-078): picked by content, as the packs move.
      bool oneVehicle(CaseDef c, int k) =>
          c.kinds[k].canOccupy && isVehicle(c, k) && objectCount(c, k) == 1;
      final c = all.firstWhere(
        (CaseDef c) =>
            findOf(c).key == 'ruby' &&
            c.people.length > 4 &&
            List<int>.generate(c.kinds.length, (k) => k)
                .any((int k) => oneVehicle(c, k)),
      );
      final rug = List<int>.generate(
        c.kinds.length,
        (k) => k,
      ).firstWhere((int k) => oneVehicle(c, k));
      String say(Clue clue) => plain(describeClue(c, clue));
      expect(say(const Alone(0)), endsWith('area; the ruby was not there.'));
      expect(
        say(const AloneWith(0, <int>[1])),
        endsWith('area; the ruby was not there.'),
      );
      expect(
        say(AloneWith(0, <int>[c.silent])),
        contains('alone with the ruby in'),
      );
      expect(
        say(const Others(0, Selector.any(), 2)),
        startsWith('Counting the ruby, '),
      );
      expect(say(const Others(0, Selector.any(), 2)), contains('2 others in'));
      expect(say(const Others(0, Selector.any(), 1)), contains('1 other in'));
      expect(
        say(const Others(0, Selector.any(), 0)),
        endsWith('nobody else in ${_his(c)} area; the ruby was not there.'),
      );
      // Men and women are counted as before: a ruby is neither.
      expect(
        say(const Others(0, Selector.gender(Gender.male), 2)),
        isNot(contains('ruby')),
      );
      final name = c.kinds[rug].name;
      expect(
        say(OnlyOne(0, OnKind(rug))),
        // One car, and a person is in it (GEN-074, GEN-078).
        endsWith('; the ruby was not in the $name.'),
      );
      expect(
        say(AllOthers(0, OnKind(rug))),
        contains(', and the ruby too, was in the'),
      );
      expect(
        say(Count(OnKind(rug), 2)),
        'Counting the ruby, exactly 2 were in the $name.',
      );
      expect(
        say(const More(0, 1)),
        startsWith('Count the people and the ruby. The total '),
      );
      expect(say(const Negated(Alone(0))), startsWith('This is false: '));
      expect(say(const Negated(Alone(0))), contains('the ruby was not'));
    });
  });

  group('the story of each find', () {
    CaseDef about(String key, Mode mode) => all.firstWhere(
      (CaseDef c) => findOf(c, mode).key == key && c.people.length > 4,
    );

    test('GEN-043 a thing has its card, its ending and its name', () {
      for (final mode in <Mode>[Mode.detective, Mode.cat]) {
        final finds = mode == Mode.cat ? catFinds : detectiveFinds;
        for (final find in finds) {
          final c = about(find.key, mode);
          final v = c.silent;
          final silent = c.people[v].name;
          final card = plain(describeSilent(c, mode));
          final solved = plain(describeSolved(c, c.solution!, mode));
          final taker = c.people[c.answerIn(c.solution!)].name;
          final one = mode == Mode.cat ? 'cat' : 'person';
          expect(
            card,
            'The ${find.what} ${find.name}. Exactly one $one is in its area.',
          );
          // Since 2026-12-05 (GEN-075, problem 95): "Cora found the mouse
          // in the Hall."; from 2026-12-03 "... in the Hall with the mouse.
          // Cora found it."
          expect(solved, startsWith('$taker ${find.did} the ${find.name} '));
          // The others keep their own names on their cards.
          expect(pieceTitle(c, 0, mode), c.people[0].name);
          final rule = plain(
            describeStep(
              c,
              LogicStep(Technique.counting, clue: silentRule),
              mode: mode,
            ),
          );
          expect(rule, contains('${find.did} the ${find.name}'));
          final hint = <String>[
            words.hintOneLeft(c, v, mode),
            words.hintOnlyLeft(c, v, mode),
            words.hintNotAmong(c, v, mode),
          ].map(plain).toList();
          final wrong = plain(words.hintTakeOff(c, v, mode));
          // A thing has no name of somebody anywhere; nor, since
          // 2026-12-03, the mouse and the kitten (GEN-041, audit B1).
          expect(solved, isNot(contains(silent)));
          expect(
            pieceTitle(c, v, mode),
            find.name[0].toUpperCase() + find.name.substring(1),
          );
          expect(hint.first, 'One square is left for the ${find.name}.');
          expect(hint.last, endsWith('left for the ${find.name}.'));
          expect(
            wrong,
            'Take the ${find.name} off this square and place it elsewhere.',
          );
          expect(rule, contains('exactly one $one'));
          for (final said in <String>[solved, wrong, ...hint]) {
            expect(said, isNot(contains(silent)), reason: said);
          }
        }
      }
    });
  });
}

String _his(CaseDef c) => c.people[0].gender == Gender.male ? 'his' : 'her';
