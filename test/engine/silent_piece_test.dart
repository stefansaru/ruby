// The silent piece is what the case is about, and never a person to the
// rules (GEN-059, owner 2026-12-02). Hand-made cases only: the shipped
// packs are read in finds_test.dart.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart' show wordingOf;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';

import 'fixtures.dart';

void main() {
  Matcher rejects(String part) => throwsA(
    isA<CaseFormatException>().having(
      (CaseFormatException e) => e.message,
      'message',
      contains(part),
    ),
  );

  group('GEN-059 the finds', () {
    test('GEN-059 ten lost things and ten cat finds, no victim, no gun', () {
      expect(detectiveFinds.map((Find f) => f.key), <String>[
        'ruby', 'wallet', 'necklace', 'crown', 'pocket_watch', //
        'painting', 'gold_coin', 'diamond_ring', 'key', 'piggy_bank',
      ]);
      expect(catFinds.map((Find f) => f.key), <String>[
        'mouse', 'kitten', 'fish', 'wool', 'toy_bird', //
        'collar_bell', 'feather_toy', 'treat_bag', 'sardine_tin', 'sock',
      ]);
      for (final f in detectiveFinds) {
        expect(f.named, isFalse, reason: f.key);
        // Lost and found since 2026-12-07 (owner, problems 109 and 110).
        expect(f.what, 'lost', reason: f.key);
        expect(f.did, 'found', reason: f.key);
      }
      // Only the mouse and the kitten keep a name.
      expect(
        <String>[
          for (final f in catFinds)
            if (f.named) f.key,
        ],
        <String>['mouse', 'kitten'],
      );
      for (final f in catFinds) {
        expect(f.did, 'found', reason: f.key);
      }
      final all = <String>{
        for (final f in <Find>[...detectiveFinds, ...catFinds]) f.key,
        ...lostThings,
      };
      expect(all, hasLength(30));
      expect(all, isNot(contains('victim')));
      expect(all, isNot(contains('gun')));
    });

    test('GEN-059 the turn goes by the number, with no fallback; a lesson '
        'has the first', () {
      final c = board(<String>['clue A others m 0', 'clue B others f 1']);
      for (var n = 1; n <= 20; n++) {
        final d = c.copyWith(id: 'hard-${n.toString().padLeft(3, '0')}');
        expect(findOf(d), detectiveFinds[(n - 1) % 10], reason: '$n');
        expect(findOf(d, Mode.cat), catFinds[(n - 1) % 10], reason: '$n');
      }
      expect(findOf(c.copyWith(id: 'random-easy-6')).key, 'painting');
      expect(findOf(c.copyWith(id: 'no number')).key, 'ruby');
      expect(findOf(c.copyWith(id: 'lesson-07')).key, 'ruby');
      expect(findOf(c.copyWith(id: 'lesson-07'), Mode.cat).key, 'mouse');
      // Christmas mode on a tier case is the detective story.
      expect(findOf(c.copyWith(id: 'x-2'), Mode.christmas).key, 'wallet');
    });
  });

  group('GEN-059 the silent piece is a thing to the rules', () {
    test('GEN-059 no man, no woman, no look counts it; anyone does', () {
      final c = board();
      final eva = c.people[c.silent];
      expect(eva.isSilent, isTrue);
      expect(eva.isThing, isTrue);
      expect(eva.isLost, isFalse);
      expect(const Selector.any().matches(eva), isTrue);
      expect(const Selector.gender(Gender.female).matches(eva), isFalse);
      expect(const Selector.gender(Gender.male).matches(eva), isFalse);
      expect(const Selector.trait('hat').matches(eva), isFalse);
      expect(const Selector.trait('hat', negate: true).matches(eva), isFalse);
      // A suspect is counted as before.
      final anna = c.people[0];
      expect(anna.isThing, isFalse);
      expect(const Selector.gender(Gender.female).matches(anna), isTrue);
      expect(const Selector.trait('hat').matches(anna), isTrue);
    });

    test('GEN-059 "no other woman" holds beside the silent piece; "nobody '
        'else" does not', () {
      // Dan and Eva share the Hall (boardPlacement); Eva is the silent piece.
      final c = board(<String>['clue D others f 0', 'clue D others any 1']);
      final pos = boardPlacement(c);
      expect(c.clues[0].holds(c, pos), isTrue);
      expect(c.clues[1].holds(c, pos), isTrue);
      expect(const Others(3, Selector.any(), 0).holds(c, pos), isFalse);
      expect(c.answerIn(pos), 3);
      expect(c.check(pos), isNull);
    });

    test('GEN-059 the parser refuses a look on the silent piece and a '
        'second one, and reads the old keyword', () {
      expect(
        () => parseCase(
          starterCase.replaceFirst('silent D Dan m', 'silent D Dan m hat'),
        ),
        rejects('has no look'),
      );
      expect(
        () => parseCase(
          starterCase.replaceFirst('person C Cora f', 'silent C Cora f'),
        ),
        rejects('exactly one silent piece'),
      );
      // TRANSITION: the keyword of the packs until they are made again.
      final old = parseCase(starterCase.replaceFirst('silent D', 'victim D'));
      expect(old.silent, 3);
      expect(writeCase(old), contains('\nsilent D Dan m\n'));
      expect(writeCase(old), isNot(contains('victim')));
    });

    test('GEN-059 the silent piece gives no statement', () {
      expect(
        () => parseCase(
          starterCase.replaceFirst('clue A is on c', 'clue D is on c'),
        ),
        rejects('the silent piece gives no statement'),
      );
    });
  });

  group('GEN-059 the words', () {
    test('GEN-059 the card, the end, the rule hint and How to play speak of '
        'a lost thing found', () {
      final c = parseCase(
        starterCase.replaceFirst('case test-starter', 'case test-001'),
      );
      expect(findOf(c).key, 'ruby');
      String plain(String s) => s.replaceAll('**', '');
      expect(
        plain(describeSilent(c)),
        'The lost ruby. Exactly one person is in its area.',
      );
      // Cora is alone with the ruby in the Pond.
      final pos = <int>[
        c.solution![0],
        c.solution![1],
        c.solution![2],
        c.solution![3],
      ];
      final taker = c.people[c.answerIn(pos)].name;
      final area = c.areas[c.cells[pos[c.silent]].area].name;
      expect(
        plain(describeSolved(c, pos)),
        // GEN-075 (owner, 2026-12-05): who, the find, the area, and the
        // object on its square when there is one, before the area since
        // 2026-12-06 (owner, review walkthrough).
        matches(
          RegExp('^$taker found the ruby ((on|in) the [a-z ]+ )?in the $area\\.\$'),
        ),
      );
      expect(howToPlay().join(' '), contains('What is lost'));
      expect(howToPlay().join(' '), contains('**found**'));
      expect(howToPlay().join(' '), isNot(contains('thief')));
      // One old key (owner, 2026-12-02: "A key (singular)").
      final key = c.copyWith(id: 'test-009');
      expect(findOf(key).key, 'key');
      expect(
        plain(describeSilent(key)),
        'The lost key. Exactly one person is in its area.',
      );
      expect(
        plain(describeClue(key, const Alone(0))),
        endsWith('; the key was not there.'),
      );
      // The glossary's words for the find (owner, 2026-12-02).
      expect(
        words.termText('alone', Mode.detective),
        contains('what was lost'),
      );
      expect(
        words.termText('alone', Mode.cat),
        contains('what was hidden or lost'),
      );
      expect(words.termText('alone', Mode.christmas), contains('what is lost'));
      // "Others" counts the find only when the statement says so, and a
      // group only (owner, 2026-12-08: the plainer text of the books, in the
      // game too; "never when it counts by he or she" until then).
      expect(
        words.termText('others', Mode.detective),
        contains('only if the statement says to include it'),
      );
      expect(
        words.termText('others', Mode.detective),
        contains('count only that group'),
      );
      // The English name in every language (owner, 2026-12-02).
      for (final language in Language.values) {
        expect(wordingOf(language).appTitle, 'Ruby Detective Sudoku');
      }
      expect(words.appTitle, 'Ruby Detective Sudoku');
      expect(Mode.values.map(words.modeLabel), <String>[
        'Detective',
        'Cats',
        'Christmas',
      ]);
    });
  });
}
