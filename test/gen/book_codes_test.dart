// The database of book codes, the drawing of a code and the numbering of a
// book (GEN-082, GEN-083; docs/features/BookCodes.md), on small databases
// made here. Only the tests seed the source of chance.
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/gen/book_codes.dart';

/// The slot of case [number] of the Detective book's first chapter.
String slot(int number) => 'book-detective-01-${'$number'.padLeft(2, '0')}';

/// Case [number] printed as case [at] (its own number when not given).
BookPlace place(int number, {int? at}) =>
    (number: at ?? number, id: slot(number));

void main() {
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
    BookCodeDb sample() => numberEdition(
      const BookCodeDb(),
      volume: 1,
      edition: 1,
      mode: 'detective',
      places: <BookPlace>[place(1), place(2), place(3)],
      random: math.Random(99),
      today: '2026-12-11',
    ).db;

    /// [db] with every record final, as the owner's freeze at the release
    /// would leave it.
    BookCodeDb finalOf(BookCodeDb db) => BookCodeDb(
      books: <BookRecord>[
        for (final b in db.books)
          BookRecord(
            volume: b.volume,
            edition: b.edition,
            mode: b.mode,
            day: b.day,
          ),
      ],
      codes: <CodeRecord>[
        for (final c in db.codes)
          CodeRecord(code: c.code, id: c.id, mode: c.mode, issued: c.issued),
      ],
      withdrawn: db.withdrawn,
      appearances: db.appearances,
    );

    test('written and read back the same, codes as strings with their '
        'leading zeros', () {
      const db = BookCodeDb(
        books: <BookRecord>[
          BookRecord(
            volume: 1,
            edition: 1,
            mode: 'detective',
            day: '2026-12-11',
          ),
        ],
        codes: <CodeRecord>[
          CodeRecord(
            code: '007042',
            id: 'book-detective-01-01',
            mode: 'detective',
            issued: '2026-12-09',
          ),
        ],
        appearances: <Appearance>[
          Appearance(volume: 1, edition: 1, number: 1, code: '007042'),
        ],
      );
      final text = db.encode();
      expect(text, contains('"code":"007042"'));
      expect(text, contains('"format": 2'));
      final back = BookCodeDb.parse(text);
      expect(back.encode(), text);
      expect(back.codes.single, db.codes.single);
      expect(back.books.single, db.books.single);
      expect(back.appearances.single, db.appearances.single);
      expect(back.codes.single.hashCode, db.codes.single.hashCode);
      expect(back.books.single.hashCode, db.books.single.hashCode);
      expect(back.appearances.single.hashCode, db.appearances.single.hashCode);
      expect(dbProblems(back), isEmpty);
      expect(back.baseline(), '007042 book-detective-01-01 final\n');
      expect(renderBookCodesDart(back), contains("code: '007042'"));
      expect(const BookCodeDb().encode(), contains('"codes": []'));
    });

    test('a database of format 1 (a code to a frozen text, 2026-12-09 to '
        '2026-12-11) still reads, for the check against an older commit', () {
      final old = BookCodeDb.parse(
        '{"format": 1, "minDistance": 3, "reserved": ["482913"], '
        '"books": [{"volume":1,"edition":1,"mode":"detective",'
        '"cases":"vol001_ed001.dart","frozen":"2026-12-10","draft":true}], '
        '"codes": [{"code":"405641","id":"book-detective-01-03",'
        '"mode":"detective","sha256":"e73a","issued":"2026-12-09",'
        '"draft":true}], "withdrawn": [], "appearances": '
        '[{"volume":1,"edition":1,"case":3,"code":"405641"}]}',
      );
      expect(old.format, 1);
      expect(old.books.single.day, '2026-12-10');
      expect(old.codes.single.id, 'book-detective-01-03');
      expect(dbProblems(old), <String>['format 1 is not 2']);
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
      CodeRecord recode(String code, {String? id}) => CodeRecord(
        code: code,
        id: id ?? r.id,
        mode: r.mode,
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
            recode('${r.code}9', id: slot(9)),
          ]),
        ),
        containsAll(<String>[
          '${r.code}9 is ${r.code} with a digit added',
          '${r.code}9: issued, printed nowhere',
        ]),
      );
      expect(
        dbProblems(withCodes(<CodeRecord>[...db.codes, recode('999990')])),
        contains('999990: ${r.id} has two codes'),
      );
      expect(
        dbProblems(
          withCodes(<CodeRecord>[
            ...db.codes,
            recode('999990', id: 'book-cat-01-01'),
          ]),
        ),
        contains('999990: book-cat-01-01 is no slot of the detective book'),
      );
      final odd = BookCodeDb(
        format: 1,
        minDistance: 2,
        reserved: const <String>[],
        books: <BookRecord>[...db.books, db.books.first],
        codes: <CodeRecord>[
          ...db.codes,
          const CodeRecord(
            code: '999990',
            id: 'book-cat-01-01',
            mode: 'cat',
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
          'format 1 is not 2',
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
        'draft code goes only by being withdrawn and never opens another '
        'slot', () {
      final draft = sample();
      expect(issuedChanges(draft, draft), isEmpty);
      // The owner's freeze at the release: final, the same codes.
      final approved = finalOf(draft);
      expect(issuedChanges(draft, approved), isEmpty);
      // A final record removed or changed, a final book changed, a printed
      // place of a final book gone, a withdrawn code given back.
      final changed = BookCodeDb(
        books: const <BookRecord>[
          BookRecord(
            volume: 1,
            edition: 1,
            mode: 'detective',
            day: '2027-01-11',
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
      // A draft code moved to another slot.
      final first = draft.codes.first;
      final moved = BookCodeDb(
        books: draft.books,
        codes: <CodeRecord>[
          CodeRecord(
            code: first.code,
            id: slot(9),
            mode: first.mode,
            issued: first.issued,
            draft: true,
          ),
          ...draft.codes.skip(1),
        ],
        appearances: draft.appearances,
      );
      expect(issuedChanges(draft, moved), <String>[
        '${first.code}: a code now opens another slot',
      ]);
    });

    test('the baseline: a final line may never go, a draft line may', () {
      const before = '111 a final\n222 b draft\n';
      expect(baselineChanges(before, before), isEmpty);
      expect(baselineChanges(before, '111 a final\n'), isEmpty);
      expect(baselineChanges(before, '222 b draft\n'), <String>['111 a final']);
      expect(baselineChanges(before, '111 x final\n'), <String>['111 a final']);
    });
  });

  group('GEN-082 the numbering', () {
    test('each slot gets a code; numbered again, a slot keeps its code '
        'under any number, and a slot gone from the book has its code '
        'withdrawn', () {
      final first = numberEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        places: <BookPlace>[place(1), place(2), place(3)],
        random: math.Random(5),
        today: '2026-12-11',
      );
      expect(first.drawn, hasLength(3));
      expect(first.withdrawn, isEmpty);
      expect(first.warning, isNull);
      expect(dbProblems(first.db), isEmpty);
      expect(first.db.codes.every((CodeRecord c) => c.draft), isTrue);
      expect(first.db.books.single.draft, isTrue);
      final again = numberEdition(
        first.db,
        volume: 1,
        edition: 1,
        mode: 'detective',
        places: <BookPlace>[place(2, at: 1), place(1, at: 2), place(4, at: 3)],
        random: math.Random(6),
        today: '2026-12-12',
      );
      expect(again.drawn, hasLength(1));
      expect(again.withdrawn, <String>[first.drawn[2]]);
      expect(again.db.record(first.drawn[0]), first.db.record(first.drawn[0]));
      expect(
        again.db.appearances
            .where((Appearance a) => a.code == first.drawn[0])
            .single
            .number,
        2,
      );
      // In page order in the file.
      expect(again.db.appearances.map((Appearance a) => a.number), <int>[
        1,
        2,
        3,
      ]);
      expect(again.db.record(first.drawn[2]), isNull);
      expect(again.db.withdrawn, <String>[first.drawn[2]]);
      expect(again.db.books.single.day, '2026-12-12');
      expect(dbProblems(again.db), isEmpty);
      expect(issuedChanges(first.db, again.db), isEmpty);
    });

    test('a new edition prints a slot under the code it has', () {
      final first = numberEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        places: <BookPlace>[place(1), place(2)],
        random: math.Random(7),
        today: '2026-12-11',
      );
      final second = numberEdition(
        first.db,
        volume: 1,
        edition: 2,
        mode: 'detective',
        places: <BookPlace>[place(2, at: 5), place(3, at: 6)],
        random: math.Random(8),
        today: '2027-02-01',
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

    test('a final edition is never numbered again; nothing numbered from no '
        'place, a number twice or a slot twice', () {
      final first = numberEdition(
        const BookCodeDb(),
        volume: 2,
        edition: 1,
        mode: 'cat',
        places: <BookPlace>[(number: 1, id: 'book-cat-01-01')],
        random: math.Random(9),
        today: '2026-12-11',
      ).db;
      final done = BookCodeDb(
        books: <BookRecord>[
          for (final b in first.books)
            BookRecord(
              volume: b.volume,
              edition: b.edition,
              mode: b.mode,
              day: b.day,
            ),
        ],
        codes: first.codes,
        appearances: first.appearances,
      );
      Numbering again(List<BookPlace> places, {int edition = 1}) =>
          numberEdition(
            done,
            volume: 2,
            edition: edition,
            mode: 'cat',
            places: places,
            random: math.Random(10),
            today: '2026-12-12',
          );
      const one = (number: 1, id: 'book-cat-01-01');
      expect(() => again(<BookPlace>[one]), throwsStateError);
      expect(() => again(const <BookPlace>[], edition: 2), throwsArgumentError);
      expect(
        () => again(<BookPlace>[
          one,
          (number: 1, id: 'book-cat-01-02'),
        ], edition: 2),
        throwsArgumentError,
      );
      expect(
        () => again(<BookPlace>[one, (number: 2, id: one.id)], edition: 2),
        throwsArgumentError,
      );
    });

    test('the numbering warns when less than the share is free', () {
      final made = numberEdition(
        const BookCodeDb(),
        volume: 1,
        edition: 1,
        mode: 'detective',
        places: <BookPlace>[place(1)],
        random: math.Random(11),
        today: '2026-12-11',
        warnBelow: 1.01,
      );
      expect(made.warning, contains('7 digits'));
      expect(freeWarning, 0.2);
    });
  });

  group('GEN-083 the books against the packs', () {
    test('the registry, the packs and the database agree; a fault is '
        'named', () {
      final db = BookCodeDb.parse(bookCodesJsonForTest);
      expect(bookProblems(db, bookEditions), isEmpty);
      expect(bookProblems(db, const <BookEdition>[]), isNotEmpty);
      final e = bookEditions.first;
      final one = BookEdition(
        volume: e.volume,
        edition: e.edition,
        mode: 'cat',
        cases: <PrintedCase>[
          e.cases.first,
          const PrintedCase(number: 99, id: 'x', tier: 'easy', text: 'x'),
        ],
        draft: e.draft,
      );
      final faults = bookProblems(db, <BookEdition>[one]);
      expect(
        faults,
        containsAll(<String>[
          'volume 1 edition 1: the registry and the database disagree',
          'volume 1 edition 1: 2 cases in the packs, 120 codes',
          'volume 1 edition 1 case 99: not the slot its code records',
          'volume 1 edition 1 case 99: x is not of its story',
        ]),
      );
      expect(
        bookProblems(db, <BookEdition>[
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
/// the books are held to it without reading a file.
String get bookCodesJsonForTest {
  final idOf = <String, String>{for (final e in bookCodeEntries) e.code: e.id};
  return BookCodeDb(
    books: <BookRecord>[
      for (final e in bookEditions)
        BookRecord(
          volume: e.volume,
          edition: e.edition,
          mode: e.mode,
          day: '2026-12-11',
          draft: e.draft,
        ),
    ],
    codes: <CodeRecord>[
      for (final e in bookCodeEntries)
        CodeRecord(
          code: e.code,
          id: idOf[e.code]!,
          mode: e.mode,
          issued: '2026-12-09',
          draft: true,
        ),
    ],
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
