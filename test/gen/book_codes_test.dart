// The database of book codes, the drawing of a code and the freeze
// (GEN-082, GEN-083; docs/features/BookCodes.md), on small databases made
// here. Only the tests seed the source of chance.
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/gen/book_codes.dart';

/// A case text of the book format whose hash is its own.
String caseText(String id, {String extra = ''}) =>
    'case $id\ntitle The Test\ngrid Home 5 4\n$extra';

CaseToFreeze freezeCase(int number, {String extra = ''}) => CaseToFreeze(
  number: number,
  tier: 'easy',
  text: caseText(
    'book-detective-01-${'$number'.padLeft(2, '0')}',
    extra: extra,
  ),
);

void main() {
  group('GEN-082 SHA-256', () {
    test('the standard vectors', () {
      expect(
        sha256Hex(''),
        'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
      );
      expect(
        sha256Hex('abc'),
        'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      );
      expect(
        sha256Hex('abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq'),
        '248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1',
      );
      expect(
        sha256Hex('a' * 1000),
        '41edece42d63e8d9bf515a9ba6932e1c20cbc9f5a5d134645adb5db1b9737ea3',
      );
    });

    test('the bytes as stored: white space and accents count', () {
      expect(sha256Hex('a\n'), isNot(sha256Hex('a')));
      expect(sha256Hex('é'), isNot(sha256Hex('e')));
      expect(sha256Hex('é').length, 64);
    });
  });

  group('GEN-082 the drawing rule', () {
    test('patterns: one digit six times, 123456 and 654321', () {
      expect(isExcludedBookCode('000000'), isTrue);
      expect(isExcludedBookCode('777777'), isTrue);
      expect(isExcludedBookCode('123456'), isTrue);
      expect(isExcludedBookCode('654321'), isTrue);
      expect(isExcludedBookCode('123457'), isFalse);
      expect(isExcludedBookCode('0000000'), isFalse);
    });

    test('a code at fault: its length, a pattern, reserved, or near a taken '
        'one', () {
      final taken = <String>{'507261'};
      expect(codeFault('50726', taken, <String>[]), contains('6 digits'));
      expect(codeFault('50726a', taken, <String>[]), contains('6 digits'));
      expect(codeFault('111111', taken, <String>[]), 'a pattern');
      expect(codeFault('482913', taken, <String>['482913']), 'reserved');
      expect(codeFault('507262', taken, <String>[]), contains('507261'));
      expect(codeFault('517262', taken, <String>[]), contains('507261'));
      expect(codeFault('517362', taken, <String>[]), isNull);
    });

    test('drawn codes keep their distance, avoid the reserved and the '
        'patterns, and are never issued codes', () {
      final random = math.Random(1801);
      final taken = <String>{'507261', '007042'};
      for (var i = 0; i < 200; i++) {
        final code = drawBookCode(random, taken, <String>[reservedExample]);
        expect(codeFault(code, taken, <String>[reservedExample]), isNull);
        expect(taken, isNot(contains(code)));
        taken.add(code);
      }
    });

    test('after the tries, the free numbers are listed exactly; none left '
        'stops with an error', () {
      final random = math.Random(6001);
      final code = drawBookCode(
        random,
        <String>{},
        <String>[],
        tries: 0,
        scan: (_, _) => <int>[7042],
      );
      expect(code, '007042');
      expect(
        () => drawBookCode(
          random,
          <String>{},
          <String>[],
          tries: 0,
          scan: (_, _) => <int>[],
        ),
        throwsStateError,
      );
    });

    test('the exact scan: each code shuts the 1 270 numbers within two '
        'digits of it; the reserved and the patterns are not free', () {
      final all = freeCodes(<String>{}, <String>[]);
      // The million less the ten repeated digits and the two runs.
      expect(all.length, 1000000 - 12);
      final one = freeCodes(<String>{'507261'}, <String>['482913']);
      expect(all.length - one.length, 1270 + 1);
      expect(one, isNot(contains(507262)));
      expect(one, contains(517362));
      expect(freeShare(<String>{'507261'}, <String>[]), closeTo(0.9987, 1e-4));
      // A taken code of seven digits shuts no 6-digit number.
      expect(
        freeCodes(<String>{'5072610'}, <String>['bad']).length,
        all.length,
      );
    });
  });

  group('GEN-082 the database', () {
    BookCodeDb sample() {
      final made = freezeEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[freezeCase(1), freezeCase(2), freezeCase(3)],
        random: math.Random(99),
        today: '2026-12-09',
        draft: true,
      );
      return made.db;
    }

    test('written and read back the same, codes as strings with their '
        'leading zeros', () {
      final db = BookCodeDb(
        books: const <BookRecord>[
          BookRecord(
            volume: 1,
            edition: 1,
            mode: 'detective',
            cases: 'vol001_ed001.dart',
            frozen: '2026-12-09',
          ),
        ],
        codes: <CodeRecord>[
          CodeRecord(
            code: '007042',
            id: 'book-detective-01-01',
            mode: 'detective',
            sha256: sha256Hex('x'),
            issued: '2026-12-09',
          ),
        ],
        appearances: const <Appearance>[
          Appearance(volume: 1, edition: 1, number: 1, code: '007042'),
        ],
      );
      final text = db.encode();
      expect(text, contains('"code":"007042"'));
      final back = BookCodeDb.parse(text);
      expect(back.encode(), text);
      expect(back.codes.single, db.codes.single);
      expect(back.books.single, db.books.single);
      expect(back.appearances.single, db.appearances.single);
      expect(back.codes.single.hashCode, db.codes.single.hashCode);
      expect(back.books.single.hashCode, db.books.single.hashCode);
      expect(back.appearances.single.hashCode, db.appearances.single.hashCode);
      expect(dbProblems(back), isEmpty);
      expect(
        back.baseline(),
        '007042 book-detective-01-01 ${sha256Hex('x')} '
        'final\n',
      );
      expect(renderBookCodesDart(back), contains("code: '007042'"));
      expect(const BookCodeDb().encode(), contains('"codes": []'));
    });

    test('a file that is not the database is refused', () {
      expect(() => BookCodeDb.parse('[]'), throwsFormatException);
      expect(() => BookCodeDb.parse('{"format": "1"}'), throwsFormatException);
      final good = sample().encode();
      expect(
        () => BookCodeDb.parse(
          good.replaceFirst('"reserved": ["482913"]', '"reserved": [482913]'),
        ),
        throwsFormatException,
      );
      expect(
        () => BookCodeDb.parse(
          good.replaceFirst(RegExp(r'"books": \['), '"books": [1, '),
        ),
        throwsFormatException,
      );
    });

    test('a sound database has no problems; each fault is named', () {
      final db = sample();
      expect(dbProblems(db), isEmpty);
      final r = db.codes.first;
      BookCodeDb withCodes(List<CodeRecord> codes, {List<String>? withdrawn}) =>
          BookCodeDb(
            books: db.books,
            codes: codes,
            withdrawn: withdrawn ?? db.withdrawn,
            appearances: db.appearances,
          );
      CodeRecord recode(String code, {String? sha}) => CodeRecord(
        code: code,
        id: r.id,
        mode: r.mode,
        sha256: sha ?? r.sha256,
        issued: r.issued,
      );
      String near(String c) =>
          '${c.substring(0, 5)}${(int.parse(c[5]) + 1) % 10}';
      expect(
        dbProblems(
          withCodes(
            <CodeRecord>[...db.codes],
            withdrawn: <String>[near(r.code)],
          ),
        ),
        contains(contains('fewer than 3 digits apart')),
      );
      expect(
        dbProblems(
          withCodes(<CodeRecord>[...db.codes], withdrawn: <String>[r.code]),
        ),
        contains('${r.code}: issued twice'),
      );
      expect(
        dbProblems(
          withCodes(
            <CodeRecord>[...db.codes],
            withdrawn: <String>['111111', '482913', '12a'],
          ),
        ),
        containsAll(<String>[
          '111111: a pattern',
          '482913: reserved',
          '12a: not 6 or 7 digits',
        ]),
      );
      expect(
        dbProblems(
          withCodes(<CodeRecord>[
            ...db.codes,
            recode('${r.code}9', sha: sha256Hex('other')),
          ]),
        ),
        containsAll(<String>[
          '${r.code}9 is ${r.code} with a digit added',
          '${r.code}9: issued, printed nowhere',
        ]),
      );
      expect(
        dbProblems(
          withCodes(<CodeRecord>[
            recode(r.code, sha: 'nothex'),
            ...db.codes.skip(1),
          ]),
        ),
        contains('${r.code}: the hash is not SHA-256 hex'),
      );
      expect(
        dbProblems(withCodes(<CodeRecord>[...db.codes, recode('999990')])),
        contains('999990: a case with two codes'),
      );
      final odd = BookCodeDb(
        format: 2,
        minDistance: 2,
        reserved: const <String>[],
        books: <BookRecord>[...db.books, db.books.first],
        codes: <CodeRecord>[
          ...db.codes,
          CodeRecord(
            code: '999990',
            id: 'x',
            mode: 'cat',
            sha256: sha256Hex('cat'),
            issued: '2026-12-09',
          ),
        ],
        appearances: <Appearance>[
          ...db.appearances,
          Appearance(volume: 1, edition: 1, number: 1, code: r.code),
          const Appearance(volume: 1, edition: 1, number: 9, code: '999990'),
          const Appearance(volume: 9, edition: 1, number: 1, code: '313131'),
        ],
      );
      expect(
        dbProblems(odd),
        containsAll(<String>[
          'format 2 is not 1',
          'minDistance 2 is not 3',
          '482913 is not reserved',
          'volume 1 edition 1: listed twice',
          'volume 1 edition 1 case 1: two codes',
          '999990: a cat case in a detective book',
          '313131: printed, not issued',
          '313131: printed in volume 9 edition 1, which is not listed',
        ]),
      );
    });

    test('the check against the previous commit: nothing final changes, a '
        'draft code goes only by being withdrawn', () {
      final draft = sample();
      expect(issuedChanges(draft, draft), isEmpty);
      // Approved: final, the same codes.
      final approved = freezeEdition(
        draft,
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[freezeCase(1), freezeCase(2), freezeCase(3)],
        random: math.Random(1),
        today: '2027-01-10',
        draft: false,
      ).db;
      expect(issuedChanges(draft, approved), isEmpty);
      expect(
        approved.codes.map((CodeRecord c) => c.code),
        draft.codes.map((CodeRecord c) => c.code),
      );
      expect(approved.codes.every((CodeRecord c) => !c.draft), isTrue);
      expect(approved.books.single.draft, isFalse);
      // A final record removed or changed, a final book changed, a printed
      // place of a final book gone, a withdrawn code given back.
      final changed = BookCodeDb(
        books: <BookRecord>[
          const BookRecord(
            volume: 1,
            edition: 1,
            mode: 'detective',
            cases: 'vol001_ed001.dart',
            frozen: '2027-01-11',
          ),
        ],
        codes: approved.codes.skip(1).toList(),
        appearances: approved.appearances.skip(1).toList(),
      );
      final withWithdrawn = BookCodeDb(
        books: approved.books,
        codes: approved.codes,
        withdrawn: const <String>['313131'],
        appearances: approved.appearances,
      );
      expect(
        issuedChanges(approved, changed),
        containsAll(<String>[
          '${approved.codes.first.code}: an issued code was changed or removed',
          'volume 1 edition 1: a final book changed',
          '${approved.codes.first.code}: a printed place of a final book changed',
        ]),
      );
      expect(issuedChanges(withWithdrawn, approved), <String>[
        '313131: a withdrawn code came back',
      ]);
      // A draft code dropped without being withdrawn.
      final dropped = BookCodeDb(
        books: draft.books,
        codes: draft.codes.skip(1).toList(),
        appearances: draft.appearances,
      );
      expect(issuedChanges(draft, dropped), <String>[
        '${draft.codes.first.code}: a draft code was dropped, not withdrawn',
      ]);
    });

    test('the baseline: a final line may never go, a draft line may', () {
      const before = '111 a h final\n222 b h draft\n';
      expect(baselineChanges(before, before), isEmpty);
      expect(baselineChanges(before, '111 a h final\n'), isEmpty);
      expect(baselineChanges(before, '222 b h draft\n'), <String>[
        '111 a h final',
      ]);
      expect(baselineChanges(before, '111 a x final\n'), <String>[
        '111 a h final',
      ]);
    });
  });

  group('GEN-083 the freeze', () {
    test('each case gets a code; frozen again, an unchanged case keeps its '
        'code and a changed one gets a new code, the old one withdrawn', () {
      final first = freezeEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[freezeCase(1), freezeCase(2)],
        random: math.Random(5),
        today: '2026-12-09',
        draft: true,
      );
      expect(first.drawn, hasLength(2));
      expect(first.withdrawn, isEmpty);
      expect(first.warning, isNull);
      expect(dbProblems(first.db), isEmpty);
      final again = freezeEdition(
        first.db,
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[
          freezeCase(1),
          freezeCase(2, extra: 'x\n'),
        ],
        random: math.Random(6),
        today: '2026-12-10',
        draft: true,
      );
      expect(again.drawn, hasLength(1));
      expect(again.withdrawn, <String>[first.drawn[1]]);
      expect(again.db.record(first.drawn[0]), first.db.record(first.drawn[0]));
      expect(again.db.record(first.drawn[1]), isNull);
      expect(again.db.withdrawn, <String>[first.drawn[1]]);
      expect(again.db.taken, containsAll(<String>[...first.drawn]));
      expect(dbProblems(again.db), isEmpty);
      expect(issuedChanges(first.db, again.db), isEmpty);
      expect(
        codeFault(again.drawn.single, <String>{first.drawn[1]}, <String>[]),
        isNull,
      );
    });

    test('a reprint in a new edition keeps the code of an unchanged case, '
        'even under another number; the card names the first edition', () {
      final first = freezeEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[freezeCase(1), freezeCase(2)],
        random: math.Random(7),
        today: '2026-12-09',
        draft: false,
      );
      final moved = CaseToFreeze(
        number: 5,
        tier: 'easy',
        text: freezeCase(2).text,
      );
      final second = freezeEdition(
        first.db,
        volume: 1,
        edition: 2,
        mode: 'detective',
        cases: <CaseToFreeze>[
          freezeCase(1, extra: 'y\n'),
          moved,
        ],
        random: math.Random(8),
        today: '2027-02-01',
        draft: false,
      );
      expect(second.drawn, hasLength(1));
      expect(
        second.db.appearances
            .where((Appearance a) => a.code == first.drawn[1])
            .map((Appearance a) => (a.edition, a.number)),
        <(int, int)>[(1, 2), (2, 5)],
      );
      expect(dbProblems(second.db), isEmpty);
      expect(issuedChanges(first.db, second.db), isEmpty);
      expect(second.db.books.map((BookRecord b) => b.edition), <int>[1, 2]);
    });

    test('a final edition is never frozen again; nothing frozen from no '
        'case or a number twice', () {
      final first = freezeEdition(
        const BookCodeDb(),
        volume: 2,
        edition: 1,
        mode: 'cat',
        cases: <CaseToFreeze>[freezeCase(1)],
        random: math.Random(9),
        today: '2026-12-09',
        draft: false,
      );
      Freeze again(List<CaseToFreeze> cases, {int edition = 1}) =>
          freezeEdition(
            first.db,
            volume: 2,
            edition: edition,
            mode: 'cat',
            cases: cases,
            random: math.Random(10),
            today: '2026-12-10',
            draft: true,
          );
      expect(() => again(<CaseToFreeze>[freezeCase(1)]), throwsStateError);
      expect(
        () => again(const <CaseToFreeze>[], edition: 2),
        throwsArgumentError,
      );
      expect(
        () => again(<CaseToFreeze>[freezeCase(1), freezeCase(1)], edition: 2),
        throwsArgumentError,
      );
    });

    test('the freeze warns when less than the share is free', () {
      final made = freezeEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[freezeCase(1)],
        random: math.Random(11),
        today: '2026-12-09',
        draft: true,
        warnBelow: 1.01,
      );
      expect(made.warning, contains('7 digits'));
      expect(freeWarning, 0.2);
    });

    test('a case to freeze knows its id and size; the frozen file holds it '
        'as stored, and says whether it is a draft', () {
      final c = freezeCase(48);
      expect(c.id, 'book-detective-01-48');
      expect(c.size, '5x4');
      expect(frozenFileName(1, 1), 'vol001_ed001.dart');
      expect(frozenListName(12, 3), 'vol012Ed003');
      final draft = renderFrozenCases(
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[c],
        draft: true,
      );
      expect(draft, startsWith('// FROZEN by '));
      expect(draft, contains('DRAFT of edition 1'));
      expect(draft, contains("sha256: '${sha256Hex(c.text)}'"));
      expect(draft, contains("text: '''\n${c.text}''',"));
      final done = renderFrozenCases(
        volume: 1,
        edition: 1,
        mode: 'detective',
        cases: <CaseToFreeze>[c],
        draft: false,
      );
      expect(done, contains('Final: never written again.'));
      for (final bad in <String>[
        "x'''y\n",
        'a\$b\n',
        'a\\b\n',
        'x',
      ]) {
        expect(
          () => renderFrozenCases(
            volume: 1,
            edition: 1,
            mode: 'detective',
            cases: <CaseToFreeze>[
              CaseToFreeze(number: 1, tier: 'easy', text: 'case a\n$bad'),
            ],
            draft: true,
          ),
          throwsArgumentError,
          reason: bad,
        );
      }
    });
  });

  group('GEN-083 the frozen sweep', () {
    test('a frozen case is held to its hash, its parse, its one solution and '
        'the logic solver', () {
      final real = bookEditions.first.cases.first;
      expect(frozenFault(real.text, real.sha256), isNull);
      expect(frozenFault(real.text, sha256Hex('x')), contains('not the one'));
      String keep(String t) => t;
      String? fault(String Function(String) edit) {
        final t = edit(real.text);
        return frozenFault(t, sha256Hex(t));
      }

      expect(fault(keep), isNull);
      expect(
        fault((t) => t.replaceFirst('grid ', 'grod ')),
        contains('no longer parses'),
      );
      expect(
        fault((t) => t.replaceFirst(RegExp('solution .*\n'), '')),
        'has no stated solution',
      );
      // Every statement taken away: more than one solution.
      expect(
        fault((t) => t.replaceAll(RegExp('clue .*\n'), '')),
        'no longer has exactly its stated solution',
      );
    });

    test('the registry, the frozen cases and the database agree; a fault is '
        'named', () {
      final db = BookCodeDb.parse(bookCodesJsonForTest);
      expect(sweepFrozen(db, const <BookEdition>[]), isNotEmpty);
      final e = bookEditions.first;
      final one = BookEdition(
        volume: e.volume,
        edition: e.edition,
        mode: 'cat',
        cases: <FrozenBookCase>[
          e.cases.first,
          FrozenBookCase(
            number: 99,
            id: 'x',
            tier: 'easy',
            size: '4x4',
            sha256: sha256Hex('x'),
            text: 'x',
          ),
        ],
        draft: e.draft,
      );
      final faults = sweepFrozen(db, <BookEdition>[one]);
      expect(
        faults,
        containsAll(<String>[
          'volume 1 edition 1: the registry and the database disagree',
          'volume 1 edition 1 case 99: not the case its code records',
        ]),
      );
      expect(
        faults,
        contains(startsWith('volume 1 edition 1 case 99: no longer parses')),
      );
      expect(
        sweepFrozen(db, <BookEdition>[
          one,
          const BookEdition(volume: 9, edition: 1, mode: 'cat', cases: []),
        ]),
        contains(startsWith('the registry lists')),
      );
    });

    test('the typo audit counts what lands on another code', () {
      final audit = typoAudit(<String>['507261', '507262', '057261', '517362']);
      expect(audit.oneWrong, 2);
      expect(audit.neighboursSwapped, 2);
      expect(audit.anySwapped, 2);
      expect(audit.twoWrong, greaterThan(0));
      expect(audit.threeApartPairs, greaterThan(0));
    });
  });
}

/// The database as the app's generated file has it, written back as JSON:
/// the sweep is run on the real frozen books without reading a file.
String get bookCodesJsonForTest {
  final codes = <CodeRecord>[
    for (final e in bookEditions)
      for (final c in e.cases)
        CodeRecord(
          code: bookAppearances
              .firstWhere(
                (BookAppearance a) =>
                    a.volume == e.volume &&
                    a.edition == e.edition &&
                    a.number == c.number,
              )
              .code,
          id: c.id,
          mode: e.mode,
          sha256: c.sha256,
          issued: '2026-12-09',
          draft: e.draft,
        ),
  ];
  return BookCodeDb(
    books: <BookRecord>[
      for (final e in bookEditions)
        BookRecord(
          volume: e.volume,
          edition: e.edition,
          mode: e.mode,
          cases: frozenFileName(e.volume, e.edition),
          frozen: '2026-12-09',
          draft: e.draft,
        ),
    ],
    codes: codes,
    appearances: <Appearance>[
      for (final a in bookAppearances)
        Appearance(
          volume: a.volume,
          edition: a.edition,
          number: a.number,
          code: a.code,
        ),
    ],
  ).encode();
}
