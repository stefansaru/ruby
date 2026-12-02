// What a case is about (docs/features/Modes.md): a victim, a wallet, a gun
// or a necklace for the detective; a mouse, a kitten, a fish or a ball of
// wool for the cats; what is lost at Christmas. GEN-043.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';

String plain(String s) => s.replaceAll('**', '');

/// True when [clue] is true or false depending on where the silent piece
/// stands, whoever it is: such a sentence must name a thing.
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
  final classic = detectiveFinds.first;

  group('what a case is about', () {
    test('GEN-043 the finds take turns by the number of the case', () {
      final pack = casePacks['tutorial']!;
      expect(
        <String>[for (var i = 0; i < 8; i++) findOf(parseCase(pack[i])).key],
        <String>[
          'victim', 'wallet', 'gun', 'necklace', //
          'victim', 'wallet', 'gun', 'necklace',
        ],
      );
      expect(
        <String>[
          for (var i = 0; i < 4; i++) findOf(parseCase(pack[i]), Mode.cat).key,
        ],
        <String>['mouse', 'kitten', 'fish', 'wool'],
      );
      // A case made on request takes its turn from its seed.
      final c = parseCase(pack.first);
      expect(findOf(c.copyWith(id: 'random-easy-6')).key, 'wallet');
      expect(findOf(c.copyWith(id: 'no number')).key, 'victim');
      // Christmas mode on a tier case is the detective story.
      expect(findOf(c.copyWith(id: 'x-2'), Mode.christmas).key, 'wallet');
    });

    test('GEN-043 every tier has every find, in both stories', () {
      for (final entry in casePacks.entries) {
        for (final mode in <Mode>[Mode.detective, Mode.cat]) {
          final keys = <String>{
            for (final text in entry.value) findOf(parseCase(text), mode).key,
          };
          expect(keys, hasLength(4), reason: '${entry.key} $mode');
        }
      }
    });

    test('GEN-043 a case that counts the silent piece as a man or a woman '
        'is about somebody', () {
      var kept = 0;
      for (final c in all) {
        if (!countsVictimAsSomebody(c)) continue;
        kept++;
        expect(findOf(c).key, 'victim', reason: c.id);
        expect(findOf(c, Mode.cat).named, isTrue, reason: c.id);
      }
      // There are such cases, and they are the few.
      expect(kept, greaterThan(0));
      expect(kept, lessThan(all.length ~/ 4));
      // What is lost at Christmas is never counted so (GEN-042).
      for (final c in christmas) {
        expect(countsVictimAsSomebody(c), isFalse, reason: c.id);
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
        final victim = c.people[c.victim].name;
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          final told = plain(describeClue(c, clue, mode));
          final plainly = plain(describeClue(c, clue, mode, classic));
          if (find.named) {
            expect(told, plainly, reason: c.id);
            continue;
          }
          expect(told, isNot(contains(victim)), reason: '${c.id}: $told');
          expect(told, endsWith('.'));
          if (countsThePiece(clue)) {
            named++;
            expect(told, contains('the ${find.name}'), reason: c.id);
            expect(told, isNot(plainly));
          } else if (mode == Mode.cat) {
            // With the cats the two may differ in their noun alone: about
            // the mouse, which is counted and is no cat, "1 other with
            // glasses"; about a ball of wool "1 other cat with glasses"
            // (owner, 2026-12-01). The thing is not named.
            expect(told, isNot(contains(find.name)), reason: c.id);
          } else {
            expect(told, plainly, reason: c.id);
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
      // Hand-made clues on a real scene, told about a wallet.
      final c = all.firstWhere(
        (CaseDef c) =>
            findOf(c).key == 'wallet' &&
            c.people.length > 4 &&
            c.kinds.any((ObjectKind k) => k.canOccupy),
      );
      final rug = c.kinds.indexWhere((ObjectKind k) => k.canOccupy);
      String say(Clue clue) => plain(describeClue(c, clue));
      expect(say(const Alone(0)), endsWith('area; the wallet was not there.'));
      expect(
        say(const AloneWith(0, <int>[1])),
        endsWith('area; the wallet was not there.'),
      );
      expect(
        say(AloneWith(0, <int>[c.victim])),
        contains('alone with the wallet in'),
      );
      expect(
        say(const Others(0, Selector.any(), 2)),
        startsWith('Counting the wallet, '),
      );
      expect(say(const Others(0, Selector.any(), 2)), contains('2 others in'));
      expect(say(const Others(0, Selector.any(), 1)), contains('1 other in'));
      expect(
        say(const Others(0, Selector.any(), 0)),
        endsWith('nobody else in ${_his(c)} area; the wallet was not there.'),
      );
      // Men and women are counted as before: a wallet is neither.
      expect(
        say(const Others(0, Selector.gender(Gender.male), 2)),
        isNot(contains('wallet')),
      );
      final name = c.kinds[rug].name;
      expect(
        say(OnlyOne(0, OnKind(rug))),
        endsWith('; the wallet was not on ${_a(name)}.'),
      );
      expect(
        say(AllOthers(0, OnKind(rug))),
        contains(', and the wallet too, was on'),
      );
      expect(
        say(Count(OnKind(rug), 2)),
        'Counting the wallet, exactly 2 were on ${_a(name)}.',
      );
      expect(
        say(Count(OnKind(rug), 1)),
        'Counting the wallet, exactly 1 was on ${_a(name)}.',
      );
      expect(say(const More(0, 1)), startsWith('Counting the wallet, more'));
      expect(say(const Negated(Alone(0))), startsWith('This is false: '));
      expect(say(const Negated(Alone(0))), contains('the wallet was not'));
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
          final v = c.victim;
          final victim = c.people[v].name;
          final card = plain(describeVictim(c, mode));
          final solved = plain(describeSolved(c, c.solution!, mode));
          final culprit = c.people[c.murdererIn(c.solution!)].name;
          if (find.key == 'victim') {
            expect(card, contains('alone with the murderer'));
            expect(solved, endsWith('$culprit is the murderer.'));
            expect(pieceTitle(c, v, mode), victim);
            continue;
          }
          final one = mode == Mode.cat ? 'cat' : 'person';
          expect(
            card,
            'The ${find.what} ${find.name}. Exactly one $one is in its area.',
          );
          expect(solved, endsWith('$culprit ${find.did} the ${find.name}.'));
          for (final said in <String>[card, solved]) {
            expect(said.toLowerCase(), isNot(contains('murder')));
            expect(said.toLowerCase(), isNot(contains('victim')));
          }
          // The others keep their own names on their cards.
          expect(pieceTitle(c, 0, mode), c.people[0].name);
          final rule = plain(
            describeStep(
              c,
              LogicStep(Technique.counting, clue: victimRule),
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
          if (find.named) {
            expect(pieceTitle(c, v, mode), victim);
            expect(solved, contains('the only cat with $victim in'));
            expect(hint.first, 'One square is left for $victim.');
            expect(wrong, startsWith('Take $victim off this square'));
            continue;
          }
          // A thing has no name of somebody anywhere.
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
            expect(said, isNot(contains(victim)), reason: said);
          }
        }
      }
    });

    test('GEN-043 the rules sheet speaks of things as well', () {
      final detective = howToPlay().join(' ');
      expect(detective, contains('murderer'));
      expect(detective, contains('stolen or hidden'));
      final cats = howToPlay(Mode.cat).join(' ');
      expect(cats, contains('mouse'));
      expect(cats, contains('hidden or lost'));
      expect(cats.toLowerCase(), isNot(contains('murder')));
    });
  });
}

String _a(String noun) =>
    '${'aeiou'.contains(noun[0].toLowerCase()) ? 'an' : 'a'} $noun';

String _his(CaseDef c) => c.people[0].gender == Gender.male ? 'his' : 'her';
