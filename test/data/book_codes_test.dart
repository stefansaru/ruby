// The real database of book codes and the frozen books (GEN-082, GEN-083;
// docs/features/BookCodes.md): the JSON is sound, the Dart file the app
// reads is made from it, the baseline is its own, nothing issued in the
// last two commits changed, every frozen case is the case its code records
// and still plays, and no one- or two-digit typo of a code opens another.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/gen/book_codes.dart';

const String jsonPath = 'lib/data/books/book_codes.json';
const String dartPath = 'lib/data/books/book_codes.dart';
const String baselinePath = 'test/golden/books/issued_codes.txt';

String _flat(String s) => s.replaceAll(RegExp(r'\s+'), '');

/// [path] as commit [rev] has it, or null.
String? gitShow(String rev, String path) {
  try {
    final r = Process.runSync('git', <String>['show', '$rev:$path']);
    return r.exitCode == 0 ? r.stdout as String : null;
  } on ProcessException {
    return null;
  }
}

void main() {
  final json = File(jsonPath).readAsStringSync();
  final db = BookCodeDb.parse(json);

  test('GEN-082 the database is sound: codes are strings of six digits, '
      'unique, at least three digits apart, no pattern and nothing reserved '
      'issued, each printed once per place', () {
    expect(db.codes, isNotEmpty);
    expect(dbProblems(db), isEmpty);
    expect(db.reserved, contains('482913'));
    // Written as the tool writes it.
    expect(db.encode(), json.replaceAll('\r\n', '\n'));
  });

  test('GEN-082 the Dart file the app reads is made from the JSON', () {
    expect(
      _flat(File(dartPath).readAsStringSync()),
      _flat(renderBookCodesDart(db)),
    );
    expect(
      bookCodeEntries.map((BookCodeEntry e) => e.code).toList(),
      db.codes.map((CodeRecord c) => c.code).toList(),
    );
    expect(bookAppearances.length, db.appearances.length);
  });

  test('GEN-082 the baseline lists every issued code as the database has '
      'it', () {
    expect(
      File(baselinePath).readAsStringSync().replaceAll('\r\n', '\n'),
      db.baseline(),
    );
  });

  test('GEN-082 nothing issued in the last two commits changed: no final '
      'code, book or printed place, no baseline line', () {
    final baseline = File(baselinePath).readAsStringSync();
    for (final rev in <String>['HEAD', 'HEAD~1']) {
      final old = gitShow(rev, jsonPath);
      if (old != null) {
        expect(issuedChanges(BookCodeDb.parse(old), db), isEmpty, reason: rev);
      }
      final oldBaseline = gitShow(rev, baselinePath);
      if (oldBaseline != null) {
        expect(
          baselineChanges(
            oldBaseline.replaceAll('\r\n', '\n'),
            baseline.replaceAll('\r\n', '\n'),
          ),
          isEmpty,
          reason: rev,
        );
      }
    }
  });

  test('GEN-083 the frozen books: Detective is volume 1, Cats 2, Christmas '
      '3, all edition 1, drafts until the owner approves the final PDFs; '
      'each case is the case its code records, and still plays', () {
    expect(
      bookEditions.map((BookEdition e) => (e.volume, e.edition, e.mode)),
      <(int, int, String)>[
        (1, 1, 'detective'),
        (2, 1, 'cat'),
        (3, 1, 'christmas'),
      ],
    );
    expect(bookEditions.every((BookEdition e) => e.draft), isTrue);
    for (final e in bookEditions) {
      // 120 a book since the afternoon of 2026-12-09 (owner), 60 before;
      // numbered in page order (TODO 289), which need not be the id's.
      expect(e.cases, hasLength(120));
      expect(
        e.cases.map((FrozenBookCase c) => c.number).toList(),
        List<int>.generate(120, (int i) => i + 1),
      );
      expect(
        e.cases.every((FrozenBookCase c) => c.id.startsWith('book-${e.mode}-')),
        isTrue,
      );
      for (final c in e.cases) {
        expect(c.size, matches(RegExp(r'^\d+x\d+$')));
        expect(<String>[
          'tutorial',
          'easy',
          'normal',
          'hard',
          'expert',
          'huge',
        ], contains(c.tier));
      }
    }
    expect(sweepFrozen(db, bookEditions), isEmpty);
  }, timeout: const Timeout(Duration(minutes: 5)));

  test('GEN-082 the typo audit of every issued code: no wrong digit, no two '
      'wrong digits and no swap opens another case', () {
    final codes = <String>[for (final c in db.codes) c.code, ...db.withdrawn];
    final audit = typoAudit(codes);
    expect(audit.oneWrong, 0);
    expect(audit.neighboursSwapped, 0);
    expect(audit.anySwapped, 0);
    expect(audit.twoWrong, 0);
    // The rate at which a three-digit typo opens another case, for the
    // docs: ordered pairs exactly 3 apart over N x 14 580.
    final rate = audit.threeApartPairs / (codes.length * 14580);
    // ignore: avoid_print
    print(
      'book codes: ${codes.length}; three-digit typos that open another '
      'case: ${audit.threeApartPairs} of ${codes.length * 14580} '
      '(${(rate * 100).toStringAsFixed(4)}%)',
    );
    expect(rate, lessThan(0.001));
  });
}
