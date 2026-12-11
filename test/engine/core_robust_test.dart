// The core at its edges: bad arguments, boundary values, odd but legal
// cases, and names no language has a word for (audit of 2026-12-01,
// docs/Architecture.md "Errors and boundaries").
//
// The policy these tests hold the engine to:
//   - a public entry point that is handed nonsense by its caller (an index
//     out of range, a placement of the wrong length) throws an
//     ArgumentError or a RangeError that says what was wrong, in debug and
//     in release alike, instead of failing somewhere deep inside;
//   - case text is checked once, by parseCase, and refused with a
//     CaseFormatException; nothing else is ever thrown for any text;
//   - a player's tap never throws, whatever square it names;
//   - wording never throws for a name it has no word for: it says the key.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/en/en_gb.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/ro/ro.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/engine/wrong_square.dart';

import 'fixtures.dart';

/// A case whose setting, areas, objects, grids and looks no language has
/// a word for, with every kind of statement, on two grids. It states no
/// answer, so it is checked only for its form.
const String _strange = '''
case robust-strange
title The Wibbly Quux
setting atlantis
area Q Quux Room
area Z Zed Hall
area Y Yonder
kind q sit quuxchair
kind w block wibble
kind 7 block thing seven
grid Nowhere_Land 4 4
Qq. Q.. Z.. Zw1
Q.. Q.. Z.. Zw1
Q7. Q.. Z.. Z..
Q.. Q.. Zq. Z..
grid Elsewhere 3 3
Y.. Y.. Y..
Y7. Y.. Y..
Y.. Y.. Yq.
open Nowhere_Land 1 2 E door
open Nowhere_Land 1 1 N window
person A Xavi_Q m monocle
person B Yola_R f monocle,glasses
person C Zed_S m
person D Wim_T f
victim E Vic_U f
clue A is in Q|Z
clue A is on q
clue A is beside w
clue A is beside w x2
clue B is front door
clue B is front window
clue B is row 2
clue B is col 3
clue B is grid Elsewhere
clue C is border
clue C is corner
clue C is areacorner
clue C is sees 7
clue C is line row w
clue C is line col 7
clue D is not in Y
clue D is not not on q
clue A dir B 1 -1
clue A offset B 1 *
clue A diag C
clue A with D
clue A notwith B
clue A samegrid B
clue A samepos C
clue A dist B 3
clue B alone
clue C alonewith A D
clue D others monocle 1
clue D others !monocle 0
clue D others m 1
clue D others any 2
clue A only in Y
clue B allothers not in Y
clue * count 2 in Q
clue * more Q Z
clue * group f in Q|Z
clue * group monocle border
''';

/// A small case that is well formed as it stands, for one change at a
/// time: the change alone decides whether it is read.
const String _codes = '''
case robust-codes
title Codes
setting home
area K Kitchen
area G Garden
kind c sit stool
grid Home 3 3
K.. Kc. G..
K.. K.. G..
K.. K.. G..
person A Anna f
person B Ben m
victim V Vera f
clue A is on c
''';

/// [_codes] with [from] replaced by [to] everywhere.
String _codesWith(String from, String to) {
  expect(_codes, contains(from));
  return _codes.replaceAll(from, to);
}

void main() {
  group('parseCase refuses what the format cannot write back', () {
    test('the small case itself is read', () {
      expect(parseCase(_codes).people, hasLength(3));
    });

    test('a person called "*" or "=": a general clue, the solution sign', () {
      for (final id in <String>['*', '=']) {
        expect(
          () => parseCase(_codesWith('person B Ben m', 'person $id Ben m')),
          throwsA(isA<CaseFormatException>()),
          reason: id,
        );
      }
    });

    test('a kind coded "." or "-", an area coded "-" or "|"', () {
      for (final (String from, String to) in <(String, String)>[
        ('kind c sit stool', 'kind . sit stool'),
        ('Kc.', 'K-.'),
        ('G..', '-..'),
        ('G..', '|..'),
      ]) {
        var text = _codesWith(from, to);
        if (to == 'K-.') text = text.replaceAll('kind c', 'kind -');
        if (to == 'K-.') text = text.replaceAll('on c', 'on -');
        if (to == '-..') text = text.replaceAll('area G', 'area -');
        if (to == '|..') text = text.replaceAll('area G', 'area |');
        expect(
          () => parseCase(text),
          throwsA(
            isA<CaseFormatException>().having(
              (CaseFormatException e) => e.message,
              'message',
              contains('part of the format'),
            ),
          ),
          reason: text,
        );
      }
    });

    test('a grid with no square at all', () {
      final text = starterCase.replaceFirst(
        'person A',
        'grid Void 2 2\n--- ---\n--- ---\nperson A',
      );
      expect(
        () => parseCase(text),
        throwsA(
          isA<CaseFormatException>().having(
            (CaseFormatException e) => e.message,
            'message',
            contains('no square'),
          ),
        ),
      );
    });

    test('the sides of a grid: 1 and 26 are read, 0 and 27 are not', () {
      String withGrid(int rows, int cols) =>
          '${starterCase.replaceFirst('solution', '#')}'
          'grid Big $rows $cols\n'
          '${List<String>.filled(rows, List<String>.filled(cols, '---').join(' ')).join('\n')}\n';
      for (final (int r, int k) in <(int, int)>[(0, 1), (1, 0), (27, 1)]) {
        expect(
          () => parseCase(withGrid(r, k)),
          throwsA(isA<CaseFormatException>()),
          reason: '$r x $k',
        );
      }
    });

    test('a strange but well-formed case is read and written back', () {
      final c = parseCase(_strange);
      expect(c.grids, hasLength(2));
      expect(c.kinds.map((ObjectKind k) => k.code), contains('7'));
      expect(writeCase(parseCase(writeCase(c))), writeCase(c));
    });
  });

  group("the rules and the solvers refuse a caller's nonsense", () {
    final c = parseCase(starterCase);
    final answer = c.solution!;

    test(
      'CaseDef.check: a placement of the wrong length, or off the board',
      () {
        for (final pos in <List<int>>[
          answer.sublist(1),
          <int>[...answer, 0],
          <int>[-1, ...answer.sublist(1)],
          <int>[c.cells.length, ...answer.sublist(1)],
        ]) {
          expect(() => c.check(pos), throwsArgumentError, reason: '$pos');
        }
        expect(c.check(answer), isNull);
      },
    );

    test('solveLogic: a fixed person or square that does not exist, or a '
        'square nobody can stand on', () {
      final blocked = <int>[
        for (var x = 0; x < c.cells.length; x++)
          if (!c.canOccupy(x)) x,
      ].first;
      for (final fixed in <Map<int, int>>[
        <int, int>{-1: answer[0]},
        <int, int>{c.people.length: answer[0]},
        <int, int>{0: -1},
        <int, int>{0: c.cells.length},
        <int, int>{0: blocked},
      ]) {
        expect(
          () => solveLogic(c, fixed: fixed),
          throwsArgumentError,
          reason: '$fixed',
        );
      }
      expect(solveLogic(c, fixed: <int, int>{0: answer[0]}).solved, isTrue);
    });

    test('solveExact: a limit under one', () {
      expect(() => solveExact(c, limit: 0), throwsArgumentError);
      expect(solveExact(c, limit: 1), hasLength(1));
    });

    test('a case nobody can stand in, and two one-square grids, end in '
        'no answer without an error', () {
      const blockedEverywhere = '''
case robust-blocked
title Blocked
setting home
area K Kitchen
kind t block small table
grid Home 2 2
Kt. Kt.
Kt. Kt.
person A Anna f
victim V Vera f
clue A is in K
''';
      const tiny = '''
case robust-tiny
title Tiny
setting home
area K Kitchen
area G Garden
grid One 1 1
K..
grid Two 1 1
G..
person A Anna f
victim V Vera f
''';
      for (final text in <String>[blockedEverywhere, tiny]) {
        final d = parseCase(text);
        expect(solveExact(d), isEmpty);
        final r = solveLogic(d);
        expect(r.solved, isFalse);
      }
    });
  });

  group('CaseSession', () {
    final c = parseCase(starterCase);

    test('refuses a case without a certified answer, in release too', () {
      final open = parseCase(
        starterCase.replaceFirst(RegExp('solution.*'), ''),
      );
      expect(() => CaseSession(open), throwsArgumentError);
    });

    test('refuses an answer that does not place every person', () {
      final short = c.copyWith(solution: c.solution!.sublist(1));
      expect(() => CaseSession(short), throwsArgumentError);
    });

    test('a tap on any square at all never throws', () {
      final play = CaseSession(c);
      for (final cell in <int>[-1, -1000, c.cells.length, 1 << 40]) {
        expect(play.tap(cell), TapOutcome.refused, reason: '$cell');
      }
      expect(play.pos, everyElement(-1));
    });

    test('person indexes out of range are a RangeError, never a quiet '
        'change', () {
      final play = CaseSession(c);
      for (final p in <int>[-1, c.people.length]) {
        expect(() => play.select(p), throwsRangeError);
        expect(() => play.place(p, c.solution![0]), throwsRangeError);
        expect(() => play.remove(p), throwsRangeError);
        expect(() => play.misplaced(p), throwsRangeError);
      }
      expect(play.pos, everyElement(-1));
    });

    test('out of order: lifting someone not placed, placing twice, a hint '
        'on a solved board, several wrong at once', () {
      final play = CaseSession(c);
      final answer = c.solution!;
      play.remove(0);
      expect(play.pos, everyElement(-1));
      expect(play.place(0, answer[1]), isTrue);
      expect(play.place(0, answer[0]), isTrue);
      expect(play.pos.where((int x) => x >= 0), hasLength(1));
      // Somebody else's square is refused, the blocked one too.
      expect(play.place(1, answer[0]), isFalse);
      // Two people on wrong squares: the hint names one of them.
      play.clear();
      expect(play.place(0, answer[1]), isTrue);
      expect(play.place(1, answer[2]), isTrue);
      final hint = play.hint()!;
      expect(hint.wrong, isTrue);
      expect(<int>[0, 1], contains(hint.person));
      expect(play.lastSquare, -1);
      // Solved: no hint, taps ignored, no last square.
      play.clear();
      for (var p = 0; p < answer.length; p++) {
        play.place(p, answer[p]);
      }
      expect(play.solved, isTrue);
      expect(play.hint(), isNull);
      expect(play.lastSquare, -1);
      expect(play.tap(answer[0]), TapOutcome.ignored);
    });
  });

  test('a solver step that cannot be said is refused when it is made', () {
    expect(() => LogicStep(Technique.single, person: 0), throwsArgumentError);
    expect(() => LogicStep(Technique.single, placed: 0), throwsArgumentError);
    expect(
      () => LogicStep(Technique.lastInLine, person: 0),
      throwsArgumentError,
    );
    expect(LogicStep(Technique.subset).person, isNull);
  });

  group("hintWalk refuses a board that is not the case's", () {
    final c = parseCase(starterCase);
    final play = CaseSession(c);
    final hint = play.hint()!;

    test('a board of the wrong length', () {
      expect(() => hintWalk(c, play.pos.sublist(1), hint), throwsArgumentError);
    });

    test('a hint about nobody, or about a square that does not exist', () {
      expect(
        () => hintWalk(c, play.pos, Hint(c.people.length, 0, wrong: false)),
        throwsArgumentError,
      );
      expect(
        () => hintWalk(c, play.pos, Hint(0, c.cells.length, wrong: false)),
        throwsArgumentError,
      );
    });

    test('a hint of the session itself is told', () {
      expect(hintWalk(c, play.pos, hint).steps, isNotEmpty);
    });
  });

  group('wording', () {
    tearDown(dropTestWordings);

    test('an empty list is joined to nothing', () {
      const en = WordingEnGb();
      expect(en.joined(const <String>[], 'and'), '');
      expect(en.joined(const <String>['a'], 'and'), 'a');
      expect(en.joined(const <String>['a', 'b'], 'and'), 'a and b');
    });

    test('[ro] a capital after the marks ends on a link with no bar '
        '(it went round for ever until 2026-12-01)', () {
      const ro = WordingRo();
      expect(ro.upFirst('[[no bar here'), '[[no bar here');
      expect(ro.upFirst('**[[in|în** casă'), '**[[in|În** casă');
      expect(ro.upFirst(''), '');
    });

    for (final language in Language.values) {
      test('[${language.code}] a title whose words no table has is said as '
          'written (five languages threw on it until 2026-12-01)', () {
        final w = wordings[language]! as WordingBase;
        expect(
          w.titleFrom('Zzzy', 'Qqqx'),
          allOf(contains('Zzzy'), contains('Qqqx')),
        );
        expect(w.titleFrom('Curious', 'Qqqx'), contains('Qqqx'));
        expect(w.caseTitle('x-1', 'The Zzzy Qqqx'), contains('Qqqx'));
      });

      test('[${language.code}] a case whose names no table has is said '
          'without an error, its names as written', () {
        useTestWording(wordings[language]!);
        final c = parseCase(_strange);
        final pos = <int>[
          c.grids[0].cellAt[3][0],
          c.grids[0].cellAt[0][1],
          c.grids[1].cellAt[0][2],
          c.grids[0].cellAt[1][2],
          c.grids[1].cellAt[2][0],
        ];
        final said = <String>[];
        for (final mode in <Mode>[Mode.detective, Mode.cat]) {
          for (final clue in c.clues) {
            said
              ..add(describeClue(c, clue, mode))
              ..addAll(linkedClue(c, clue, mode).map((ClueSpan s) => s.text));
          }
          said
            ..addAll(describeRules(c, mode))
            ..add(describeSilent(c, mode))
            ..add(describeSolved(c, pos, mode));
          for (var p = 0; p < c.people.length; p++) {
            said
              ..add(pieceTitle(c, p, mode))
              ..add(words.wrongSquare(c, p, const WrongWhy.unsaid(), mode))
              ..add(
                words.wrongSquare(
                  c,
                  p,
                  WrongWhy.clash((p + 1) % 4, Clash.row, line: 0),
                  mode,
                ),
              )
              ..add(words.hintTaken(c, p, mode))
              ..add(words.hintOneLeft(c, p, mode))
              ..add(words.hintOnlyLeft(c, p, mode))
              ..add(words.hintNotAmong(c, p, mode))
              ..add(words.hintTakeOff(c, p, mode));
            for (final clash in Clash.values) {
              said.add(words.hintWrongClash(c, p, (p + 1) % 4, clash, mode));
            }
          }
          for (var i = 0; i < c.clues.length; i++) {
            final s = c.clues[i].subject;
            if (s != null) {
              said
                ..add(words.hintWrongStatement(c, s, i, mode))
                ..add(
                  words.wrongSquare(
                    c,
                    s,
                    WrongWhy.statement(i, c.clues[i]),
                    mode,
                  ),
                );
            }
          }
          for (final step in solveLogic(c).steps) {
            said.add(describeStep(c, step, mode: mode));
          }
          for (final t in Technique.values) {
            final step = LogicStep(
              t,
              person: 0,
              clue: 0,
              placed: pos[0],
              line: (1, false, 2),
              square: pos[0],
            );
            said.add(describeStep(c, step, mode: mode));
          }
        }
        for (var x = 0; x < c.cells.length; x++) {
          said.add(words.square(c, x));
        }
        said
          ..add(words.caseTitle(c.id, c.title))
          ..add(words.traitsNote(<String>{'monocle'}))
          ..add(words.name(NameKind.place, c.setting))
          ..add(words.name(NameKind.area, 'Quux Room', place: c.setting))
          ..add(words.name(NameKind.object, 'quuxchair'))
          ..add(words.name(NameKind.grid, 'Nowhere Land'))
          ..add(words.name(NameKind.trait, 'monocle'))
          ..add(words.objectSits('quuxchair'))
          ..add(words.objectBlocks('wibble'))
          ..add(words.objectCovers('wibble', 2));
        for (final kind in NameKind.values) {
          expect(
            words.name(kind, 'zz-unknown'),
            equalsIgnoringCase('zz-unknown'),
          );
          words.forms(kind, 'zz-unknown', place: 'atlantis');
          words.knows(kind, 'zz-unknown');
        }
        expect(said, everyElement(isNotEmpty));
        // The names no table has are said as they are written.
        final all = said.join('\n');
        for (final name in <String>['Quux Room', 'quuxchair', 'wibble']) {
          expect(all, contains(name), reason: name);
        }
      });

      test('[${language.code}] the same strange scene at Christmas, and a '
          'Christmas telling of a case that lost nothing', () {
        useTestWording(wordings[language]!);
        final lost = parseCase(
          _strange
              .replaceFirst('victim E Vic_U f', 'victim ? Star f')
              .replaceFirst('setting atlantis', 'setting atlantis\nlost star'),
        );
        final plain = parseCase(_strange);
        for (final c in <CaseDef>[lost, plain]) {
          for (final clue in c.clues) {
            expect(describeClue(c, clue, Mode.christmas), isNotEmpty);
          }
          expect(describeSilent(c, Mode.christmas), isNotEmpty);
          expect(describeRules(c, Mode.christmas), isA<List<String>>());
          for (var p = 0; p < c.people.length; p++) {
            expect(pieceTitle(c, p, Mode.christmas), isNotEmpty);
            expect(words.hintTakeOff(c, p, Mode.christmas), isNotEmpty);
          }
        }
      });

      test('[${language.code}] a lesson placeholder that means nothing is '
          'left alone, never thrown', () {
        useTestWording(wordings[language]!);
        final c = parseCase(starterCase);
        for (final mode in Mode.values) {
          for (final (String key, String? form) in <(String, String?)>[
            ('Z', null),
            ('A', 'no-such-form'),
            ('V', 'no-such-form'),
            ('sq', null),
            ('sq', 'Z99'),
            ('sq', '9:A1'),
            ('sq', ':'),
            ('nothing', null),
            ('', null),
          ]) {
            words.lessonWord(key, form, c, mode);
          }
          expect(
            lessonText('{Z} {sq:Z99} {nothing}', c, mode),
            contains('{sq:Z99}'),
          );
        }
      });
    }
  });
}
