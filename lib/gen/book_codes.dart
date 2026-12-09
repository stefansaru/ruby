/// The database of book codes and the drawing of new ones (GEN-082,
/// GEN-083; docs/features/BookCodes.md).
///
/// `lib/data/books/book_codes.json` is the one record of every code ever
/// issued (owner, 2026-12-08 night, decision 1: "a database of codes in a
/// json"). This file reads and writes it, checks it, draws new codes into
/// it, and writes from it the Dart file the app reads
/// (`lib/data/books/book_codes.dart`) and the frozen cases of a volume and
/// edition (`lib/data/books/vol<vvv>_ed<eee>.dart`). The freeze tool
/// (`tool/freeze_book.dart`) only reads and writes the files; the rules are
/// here so that the tests cover them.
///
/// No clock and no chance of its own (GEN-016): the day and the source of
/// chance are given. The freeze tool gives a secure one; a test a seeded
/// one.
library;

import 'dart:convert';
import 'dart:math' as math;

import '../data/books/books.dart';
import '../engine/book_code.dart';
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/exact_solver.dart';
import '../engine/logic_solver.dart';
import '../engine/model.dart';

// ---------------------------------------------------------------------
// The records
// ---------------------------------------------------------------------

/// One volume and edition of a printed book, frozen in the app.
class BookRecord {
  const BookRecord({
    required this.volume,
    required this.edition,
    required this.mode,
    required this.cases,
    required this.frozen,
    this.draft = false,
  });

  final int volume;
  final int edition;

  /// The story it is told in: `detective`, `cat` or `christmas`.
  final String mode;

  /// The frozen file under lib/data/books/: `vol001_ed001.dart`.
  final String cases;

  /// The day it was frozen, `2026-12-09`.
  final String frozen;

  /// A draft of the edition (2026-12-09): frozen before the owner approved
  /// the final PDFs. A draft may be frozen again, and its codes may be
  /// withdrawn while it is; once final, nothing of it ever changes.
  final bool draft;

  Map<String, Object?> toJson() => <String, Object?>{
    'volume': volume,
    'edition': edition,
    'mode': mode,
    'cases': cases,
    'frozen': frozen,
    if (draft) 'draft': true,
  };

  @override
  bool operator ==(Object other) =>
      other is BookRecord && jsonEncode(other.toJson()) == jsonEncode(toJson());

  @override
  int get hashCode => jsonEncode(toJson()).hashCode;
}

/// One issued code: never changed, never reused, never drawn again
/// (GEN-082).
class CodeRecord {
  const CodeRecord({
    required this.code,
    required this.id,
    required this.mode,
    required this.sha256,
    required this.issued,
    this.draft = false,
  });

  /// The code as a string: its length is its kind, a leading zero kept.
  final String code;

  /// The frozen case it opens: `book-detective-10-48`.
  final String id;
  final String mode;

  /// The SHA-256 of the frozen case's text as stored, in hex.
  final String sha256;

  /// The day it was issued.
  final String issued;

  /// Issued in a draft edition (2026-12-09): it may still be withdrawn,
  /// should its case change before the owner's freeze.
  final bool draft;

  Map<String, Object?> toJson() => <String, Object?>{
    'code': code,
    'id': id,
    'mode': mode,
    'sha256': sha256,
    'issued': issued,
    if (draft) 'draft': true,
  };

  /// The record as the baseline lists it: code, id, hash, status.
  String get baselineLine => '$code $id $sha256 ${draft ? 'draft' : 'final'}';

  @override
  bool operator ==(Object other) =>
      other is CodeRecord && jsonEncode(other.toJson()) == jsonEncode(toJson());

  @override
  int get hashCode => jsonEncode(toJson()).hashCode;
}

/// Where a code is printed: case [number] of [volume], [edition].
class Appearance {
  const Appearance({
    required this.volume,
    required this.edition,
    required this.number,
    required this.code,
  });

  final int volume;
  final int edition;
  final int number;
  final String code;

  Map<String, Object?> toJson() => <String, Object?>{
    'volume': volume,
    'edition': edition,
    'case': number,
    'code': code,
  };

  @override
  bool operator ==(Object other) =>
      other is Appearance &&
      other.volume == volume &&
      other.edition == edition &&
      other.number == number &&
      other.code == code;

  @override
  int get hashCode => Object.hash(volume, edition, number, code);
}

/// The database of codes, as `book_codes.json` holds it.
class BookCodeDb {
  const BookCodeDb({
    this.format = 1,
    this.minDistance = bookCodeMinDistance,
    this.reserved = const <String>[reservedExample],
    this.books = const <BookRecord>[],
    this.codes = const <CodeRecord>[],
    this.withdrawn = const <String>[],
    this.appearances = const <Appearance>[],
  });

  /// Reads [text]; a file that is not the database throws a
  /// [FormatException].
  factory BookCodeDb.parse(String text) {
    final Object? json = jsonDecode(text);
    if (json is! Map<String, Object?>) {
      throw const FormatException('the database is not an object');
    }
    T field<T>(Map<String, Object?> m, String key) {
      final v = m[key];
      if (v is! T) throw FormatException('"$key" is not a $T: $v');
      return v;
    }

    List<Map<String, Object?>> list(String key) => <Map<String, Object?>>[
      for (final e in field<List<Object?>>(json, key))
        if (e is Map<String, Object?>)
          e
        else
          throw FormatException('an entry of "$key" is not an object: $e'),
    ];
    List<String> strings(String key) => <String>[
      for (final e in field<List<Object?>>(json, key))
        if (e is String)
          e
        else
          throw FormatException('an entry of "$key" is not a string: $e'),
    ];

    return BookCodeDb(
      format: field<int>(json, 'format'),
      minDistance: field<int>(json, 'minDistance'),
      reserved: strings('reserved'),
      books: <BookRecord>[
        for (final b in list('books'))
          BookRecord(
            volume: field<int>(b, 'volume'),
            edition: field<int>(b, 'edition'),
            mode: field<String>(b, 'mode'),
            cases: field<String>(b, 'cases'),
            frozen: field<String>(b, 'frozen'),
            draft: b['draft'] == true,
          ),
      ],
      codes: <CodeRecord>[
        for (final c in list('codes'))
          CodeRecord(
            code: field<String>(c, 'code'),
            id: field<String>(c, 'id'),
            mode: field<String>(c, 'mode'),
            sha256: field<String>(c, 'sha256'),
            issued: field<String>(c, 'issued'),
            draft: c['draft'] == true,
          ),
      ],
      withdrawn: strings('withdrawn'),
      appearances: <Appearance>[
        for (final a in list('appearances'))
          Appearance(
            volume: field<int>(a, 'volume'),
            edition: field<int>(a, 'edition'),
            number: field<int>(a, 'case'),
            code: field<String>(a, 'code'),
          ),
      ],
    );
  }

  final int format;
  final int minDistance;

  /// Numbers never issued: the example the app's box and the concept show.
  final List<String> reserved;
  final List<BookRecord> books;
  final List<CodeRecord> codes;

  /// Draft codes whose case changed before the owner's freeze (2026-12-09):
  /// no case opens them, they are never drawn again, and they count for the
  /// distance (ChatGPT's review of v4: "withdrawn codes count").
  final List<String> withdrawn;
  final List<Appearance> appearances;

  /// The JSON text, one record a line, so that a change reads as one line
  /// in review.
  String encode() {
    String lines(Iterable<Object?> items) {
      final all = items.map(jsonEncode).toList();
      return all.isEmpty ? '[]' : '[\n    ${all.join(',\n    ')}\n  ]';
    }

    return '{\n'
        '  "format": $format,\n'
        '  "minDistance": $minDistance,\n'
        '  "reserved": ${jsonEncode(reserved)},\n'
        '  "books": ${lines(books.map((BookRecord b) => b.toJson()))},\n'
        '  "codes": ${lines(codes.map((CodeRecord c) => c.toJson()))},\n'
        '  "withdrawn": ${jsonEncode(withdrawn)},\n'
        '  "appearances": '
        '${lines(appearances.map((Appearance a) => a.toJson()))}\n'
        '}\n';
  }

  /// Every code no new code may come near: the issued and the withdrawn.
  Set<String> get taken => <String>{
    for (final c in codes) c.code,
    ...withdrawn,
  };

  /// The record of [code], or null.
  CodeRecord? record(String code) {
    for (final c in codes) {
      if (c.code == code) return c;
    }
    return null;
  }

  /// The book record of [volume], [edition], or null.
  BookRecord? book(int volume, int edition) {
    for (final b in books) {
      if (b.volume == volume && b.edition == edition) return b;
    }
    return null;
  }

  /// The baseline (`test/golden/books/issued_codes.txt`): one line per
  /// issued code, in the order issued.
  String baseline() =>
      '${codes.map((CodeRecord c) => c.baselineLine).join('\n')}\n';
}

/// The volume of each book (owner, 2026-12-08 night: "Volume 1 should be
/// Detective, Volume 2 should be Cats, Volume 3 should be Christmas").
const Map<String, int> bookVolumes = <String, int>{
  'detective': 1,
  'cat': 2,
  'christmas': 3,
};

/// The example of the app's grey hint and of the concept: never issued.
const String reservedExample = bookCodeExample;

// ---------------------------------------------------------------------
// The rules
// ---------------------------------------------------------------------

/// A number a reader might type by chance, never issued (owner, 2026-12-08
/// night, decision 5): one digit six times, 123456 and 654321.
bool isExcludedBookCode(String code) =>
    code.length == 6 &&
    (code == '123456' ||
        code == '654321' ||
        code.split('').every((String d) => d == code[0]));

/// Why [code] may not be issued next to [taken] and [reserved], or null
/// when it may: the length, a pattern, a reserved number, or a code fewer
/// than [bookCodeMinDistance] digits from one already taken.
String? codeFault(String code, Set<String> taken, Iterable<String> reserved) {
  if (code.length != bookCodeLength || !RegExp(r'^\d+$').hasMatch(code)) {
    return 'not $bookCodeLength digits';
  }
  if (isExcludedBookCode(code)) return 'a pattern';
  if (reserved.contains(code)) return 'reserved';
  for (final t in taken) {
    if (t.length == code.length &&
        digitDistance(code, t) < bookCodeMinDistance) {
      return 'within ${bookCodeMinDistance - 1} digits of $t';
    }
  }
  return null;
}

/// How many draws in a row may be thrown away before the free numbers are
/// listed exactly (the concept: never an endless loop).
const int drawTries = 10000;

/// The numbers of [bookCodeLength] digits still free: not within
/// `bookCodeMinDistance - 1` of a taken code, not reserved, not a pattern.
/// Exact: every number is marked once per taken code's neighbourhood.
List<int> freeCodes(Set<String> taken, Iterable<String> reserved) {
  const size = 1000000;
  final shut = List<bool>.filled(size, false);
  for (final t in taken) {
    if (t.length != bookCodeLength) continue;
    _shutAround(t, shut);
  }
  for (final r in reserved) {
    final n = int.tryParse(r);
    if (r.length == bookCodeLength && n != null) shut[n] = true;
  }
  return <int>[
    for (var n = 0; n < size; n++)
      if (!shut[n] && !isExcludedBookCode(_six(n))) n,
  ];
}

String _six(int n) => n.toString().padLeft(bookCodeLength, '0');

/// Marks every number fewer than [bookCodeMinDistance] digits from [code].
void _shutAround(String code, List<bool> shut) {
  final digits = code.split('').map(int.parse).toList();
  int value(List<int> d) => d.fold(0, (int v, int x) => v * 10 + x);
  void walk(int from, int left, List<int> d) {
    shut[value(d)] = true;
    if (left == 0) return;
    for (var i = from; i < d.length; i++) {
      final keep = d[i];
      for (var x = 0; x < 10; x++) {
        if (x == keep) continue;
        d[i] = x;
        walk(i + 1, left - 1, d);
      }
      d[i] = keep;
    }
  }

  walk(0, bookCodeMinDistance - 1, digits);
}

/// The share of the million still free, from 0 to 1.
double freeShare(Set<String> taken, Iterable<String> reserved) =>
    freeCodes(taken, reserved).length / 1000000;

/// Below this share of free numbers the freeze warns: new books then get 7
/// digits (owner, 2026-12-08 night, decision 4).
const double freeWarning = 0.2;

/// Draws a new code with [random] (GEN-082): a draw that [codeFault] finds
/// at fault is thrown away; after [tries] thrown away in a row the free
/// numbers are listed exactly and one is drawn from them; none free throws
/// a [StateError]. [scan] lists the free numbers ([freeCodes]; a test
/// gives its own).
String drawBookCode(
  math.Random random,
  Set<String> taken,
  Iterable<String> reserved, {
  int tries = drawTries,
  List<int> Function(Set<String>, Iterable<String>) scan = freeCodes,
}) {
  for (var i = 0; i < tries; i++) {
    final code = _six(random.nextInt(1000000));
    if (codeFault(code, taken, reserved) == null) return code;
  }
  final free = scan(taken, reserved);
  if (free.isEmpty) {
    throw StateError('no $bookCodeLength-digit code is left free');
  }
  return _six(free[random.nextInt(free.length)]);
}

/// What is wrong with [db] as a whole (GEN-082): empty when nothing.
List<String> dbProblems(BookCodeDb db) {
  final out = <String>[];
  if (db.format != 1) out.add('format ${db.format} is not 1');
  if (db.minDistance != bookCodeMinDistance) {
    out.add('minDistance ${db.minDistance} is not $bookCodeMinDistance');
  }
  if (!db.reserved.contains(reservedExample)) {
    out.add('$reservedExample is not reserved');
  }
  final seen = <String>{};
  final all = <String>[
    ...db.codes.map((CodeRecord c) => c.code),
    ...db.withdrawn,
  ];
  for (final code in all) {
    if (!RegExp(r'^\d{6,7}$').hasMatch(code)) {
      out.add('$code: not 6 or 7 digits');
    }
    if (!seen.add(code)) out.add('$code: issued twice');
    if (isExcludedBookCode(code)) out.add('$code: a pattern');
    if (db.reserved.contains(code)) out.add('$code: reserved');
  }
  for (var i = 0; i < all.length; i++) {
    for (var j = i + 1; j < all.length; j++) {
      final a = all[i];
      final b = all[j];
      if (a.length == b.length) {
        if (a != b && digitDistance(a, b) < db.minDistance) {
          out.add('$a and $b: fewer than ${db.minDistance} digits apart');
        }
      } else {
        // A 7-digit code never reads as a 6-digit one with a digit added
        // (ChatGPT's review of v4).
        final (long, short) = a.length > b.length ? (a, b) : (b, a);
        for (var k = 0; k < long.length; k++) {
          if (long.replaceRange(k, k + 1, '') == short) {
            out.add('$long is $short with a digit added');
            break;
          }
        }
      }
    }
  }
  final hashes = <String>{};
  for (final c in db.codes) {
    if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(c.sha256)) {
      out.add('${c.code}: the hash is not SHA-256 hex');
    }
    if (!hashes.add(c.sha256)) out.add('${c.code}: a case with two codes');
  }
  final editions = <(int, int)>{};
  for (final b in db.books) {
    if (!editions.add((b.volume, b.edition))) {
      out.add('volume ${b.volume} edition ${b.edition}: listed twice');
    }
  }
  final places = <(int, int, int)>{};
  final printed = <String>{};
  for (final a in db.appearances) {
    if (!places.add((a.volume, a.edition, a.number))) {
      out.add(
        'volume ${a.volume} edition ${a.edition} case ${a.number}: '
        'two codes',
      );
    }
    if (db.record(a.code) == null) out.add('${a.code}: printed, not issued');
    final book = db.book(a.volume, a.edition);
    if (book == null) {
      out.add(
        '${a.code}: printed in volume ${a.volume} edition '
        '${a.edition}, which is not listed',
      );
    } else if (db.record(a.code) case final CodeRecord r
        when r.mode != book.mode) {
      out.add('${a.code}: a ${r.mode} case in a ${book.mode} book');
    }
    printed.add(a.code);
  }
  for (final c in db.codes) {
    if (!printed.contains(c.code)) {
      out.add('${c.code}: issued, printed nowhere');
    }
  }
  return out;
}

/// What [after] changed of what [before] had issued (the check against
/// the previous commit, GEN-082): a final code record removed or changed,
/// a final book changed, a final appearance gone, a withdrawn code given
/// back, a draft code gone without being withdrawn. Empty when nothing.
List<String> issuedChanges(BookCodeDb before, BookCodeDb after) {
  final out = <String>[];
  for (final c in before.codes) {
    final now = after.record(c.code);
    if (!c.draft) {
      if (now != c) out.add('${c.code}: an issued code was changed or removed');
    } else if (now == null && !after.withdrawn.contains(c.code)) {
      out.add('${c.code}: a draft code was dropped, not withdrawn');
    }
  }
  for (final w in before.withdrawn) {
    if (!after.withdrawn.contains(w)) out.add('$w: a withdrawn code came back');
  }
  for (final b in before.books.where((BookRecord b) => !b.draft)) {
    if (after.book(b.volume, b.edition) != b) {
      out.add('volume ${b.volume} edition ${b.edition}: a final book changed');
    }
    for (final a in before.appearances) {
      if (a.volume == b.volume &&
          a.edition == b.edition &&
          !after.appearances.contains(a)) {
        out.add('${a.code}: a printed place of a final book changed');
      }
    }
  }
  return out;
}

/// The lines of [before]'s baseline that [after]'s no longer has as they
/// were: a final line removed or rewritten. Draft lines may go.
List<String> baselineChanges(String before, String after) {
  final now = after.split('\n').toSet();
  return <String>[
    for (final line in before.split('\n'))
      if (line.endsWith(' final') && !now.contains(line)) line,
  ];
}

// ---------------------------------------------------------------------
// Freezing a volume and edition
// ---------------------------------------------------------------------

/// One case to freeze: its number in the book, its level, its text.
class CaseToFreeze {
  const CaseToFreeze({
    required this.number,
    required this.tier,
    required this.text,
  });

  final int number;

  /// The level's id: `tutorial` to `huge`.
  final String tier;

  /// The case text as it will be stored, ending with a line end.
  final String text;

  /// The id on its first line: `book-detective-10-48`.
  String get id => text.split('\n').first.substring('case '.length).trim();

  /// The size of its first grid, rows by columns: "8x8".
  String get size {
    final grid = text
        .split('\n')
        .firstWhere((String l) => l.startsWith('grid '))
        .split(' ');
    return '${grid[grid.length - 2]}x${grid[grid.length - 1]}';
  }
}

/// What a freeze made: the database after it, the codes it drew and
/// withdrew, and a warning when room runs short.
typedef Freeze = ({
  BookCodeDb db,
  List<String> drawn,
  List<String> withdrawn,
  String? warning,
});

/// Freezes [cases] as [volume], [edition] of the [mode] book (GEN-082,
/// GEN-083): each case keeps the code of a case with the same hash, if
/// one was issued (decision 2: "a case reprinted unchanged keeps its
/// code"), else gets a new code drawn with [random]. A final edition is
/// never frozen again; a [draft] one may be, and its codes no case uses
/// any more are withdrawn.
Freeze freezeEdition(
  BookCodeDb db, {
  required int volume,
  required int edition,
  required String mode,
  required List<CaseToFreeze> cases,
  required math.Random random,
  required String today,
  required bool draft,
  double warnBelow = freeWarning,
}) {
  final old = db.book(volume, edition);
  if (old != null && !old.draft) {
    throw StateError(
      'volume $volume edition $edition is final: never frozen '
      'again',
    );
  }
  if (cases.isEmpty) throw ArgumentError.value(cases, 'cases', 'empty');
  final numbers = <int>{for (final c in cases) c.number};
  if (numbers.length != cases.length) {
    throw ArgumentError.value(cases, 'cases', 'a case number twice');
  }
  final share = freeShare(db.taken, db.reserved);
  final warning = share < warnBelow
      ? 'only ${(share * 100).toStringAsFixed(1)}% of the 6-digit codes are '
            'free: new books get 7 digits (decision 4)'
      : null;
  final byHash = <String, CodeRecord>{for (final c in db.codes) c.sha256: c};
  final taken = db.taken;
  final codes = <CodeRecord>[...db.codes];
  final drawn = <String>[];
  final placed = <Appearance>[];
  for (final c in cases) {
    final hash = sha256Hex(c.text);
    var record = byHash[hash];
    if (record == null) {
      final code = drawBookCode(random, taken, db.reserved);
      taken.add(code);
      drawn.add(code);
      record = CodeRecord(
        code: code,
        id: c.id,
        mode: mode,
        sha256: hash,
        issued: today,
        draft: draft,
      );
      codes.add(record);
      byHash[hash] = record;
    } else if (record.draft && !draft) {
      // Approved: the draft code becomes final as it is.
      final i = codes.indexOf(record);
      record = CodeRecord(
        code: record.code,
        id: record.id,
        mode: record.mode,
        sha256: record.sha256,
        issued: record.issued,
      );
      codes[i] = record;
    }
    placed.add(
      Appearance(
        volume: volume,
        edition: edition,
        number: c.number,
        code: record.code,
      ),
    );
  }
  final appearances = <Appearance>[
    for (final a in db.appearances)
      if (a.volume != volume || a.edition != edition) a,
    ...placed,
  ];
  // A draft code printed nowhere now goes: withdrawn, never drawn again.
  final printed = <String>{for (final a in appearances) a.code};
  final gone = <String>[
    for (final c in codes)
      if (c.draft && !printed.contains(c.code)) c.code,
  ];
  final record = BookRecord(
    volume: volume,
    edition: edition,
    mode: mode,
    cases: frozenFileName(volume, edition),
    frozen: today,
    draft: draft,
  );
  final books = <BookRecord>[
    for (final b in db.books)
      if (b.volume == volume && b.edition == edition) record else b,
    if (old == null) record,
  ];
  return (
    db: BookCodeDb(
      format: db.format,
      minDistance: db.minDistance,
      reserved: db.reserved,
      books: books,
      codes: <CodeRecord>[
        for (final c in codes)
          if (!gone.contains(c.code)) c,
      ],
      withdrawn: <String>[...db.withdrawn, ...gone],
      appearances: appearances,
    ),
    drawn: drawn,
    withdrawn: gone,
    warning: warning,
  );
}

/// `vol001_ed001.dart`.
String frozenFileName(int volume, int edition) =>
    'vol${_three(volume)}_ed${_three(edition)}.dart';

/// `vol001Ed001`, the list the frozen file holds.
String frozenListName(int volume, int edition) =>
    'vol${_three(volume)}Ed${_three(edition)}';

String _three(int n) => n.toString().padLeft(3, '0');

/// The Dart source of a frozen volume and edition (GEN-083): its cases as
/// the freeze stored them, each with its number, level, size and hash.
String renderFrozenCases({
  required int volume,
  required int edition,
  required String mode,
  required List<CaseToFreeze> cases,
  required bool draft,
}) {
  final b = StringBuffer()
    ..writeln(
      '// FROZEN by `dart run tool/freeze_book.dart` - never edit by '
      'hand.',
    )
    ..writeln('//')
    ..writeln(
      '// Volume $volume, edition $edition: the $mode book '
      '(docs/features/BookCodes.md, GEN-083).',
    );
  if (draft) {
    b
      ..writeln(
        '// DRAFT of edition $edition (2026-12-09): frozen before the '
        'owner approved the',
      )
      ..writeln(
        '// final PDFs; frozen again while it is a draft, then never '
        'again.',
      );
  } else {
    b.writeln('// Final: never written again.');
  }
  b
    ..writeln()
    ..writeln("import 'book_case.dart';")
    ..writeln()
    ..writeln(
      'const List<FrozenBookCase> ${frozenListName(volume, edition)} = '
      '<FrozenBookCase>[',
    );
  for (final c in cases) {
    // Stored as the packs are, in a plain string: nothing in it may be read
    // as Dart (no three quotes, no dollar, no backslash).
    if (c.text.contains("'''") ||
        c.text.contains(r'$') ||
        c.text.contains(r'\') ||
        !c.text.endsWith('\n')) {
      throw ArgumentError.value(c.id, 'cases', 'cannot be stored as it is');
    }
    b
      ..writeln('  FrozenBookCase(')
      ..writeln('    number: ${c.number},')
      ..writeln("    id: '${c.id}',")
      ..writeln("    tier: '${c.tier}',")
      ..writeln("    size: '${c.size}',")
      ..writeln("    sha256: '${sha256Hex(c.text)}',")
      ..writeln("    text: '''")
      ..write(c.text)
      ..writeln("''',")
      ..writeln('  ),');
  }
  b.writeln('];');
  return b.toString();
}

/// The Dart source the app reads (`lib/data/books/book_codes.dart`),
/// generated from [db]: every issued code with the case it opens and the
/// place it is printed first, every place it is printed, and the withdrawn
/// codes.
String renderBookCodesDart(BookCodeDb db) {
  final b = StringBuffer()
    ..writeln(
      '// GENERATED by `dart run tool/freeze_book.dart` from '
      'book_codes.json - do not',
    )
    ..writeln(
      '// edit by hand (GEN-082). A test fails when this file and '
      'the JSON differ.',
    )
    ..writeln()
    ..writeln("import 'book_case.dart';")
    ..writeln()
    ..writeln('/// Every issued code: the case it opens.')
    ..writeln('const List<BookCodeEntry> bookCodeEntries = <BookCodeEntry>[');
  for (final c in db.codes) {
    b.writeln(
      "  BookCodeEntry(code: '${c.code}', id: '${c.id}', "
      "mode: '${c.mode}'),",
    );
  }
  b
    ..writeln('];')
    ..writeln()
    ..writeln('/// Where each code is printed: volume, edition, case.')
    ..writeln('const List<BookAppearance> bookAppearances = <BookAppearance>[');
  for (final a in db.appearances) {
    b.writeln(
      '  BookAppearance(volume: ${a.volume}, edition: ${a.edition}, '
      "number: ${a.number}, code: '${a.code}'),",
    );
  }
  b
    ..writeln('];')
    ..writeln()
    ..writeln(
      '/// Draft codes withdrawn before the freeze: no case opens them.',
    )
    ..writeln('const List<String> bookCodesWithdrawn = <String>[');
  for (final w in db.withdrawn) {
    b.writeln("  '$w',");
  }
  b.writeln('];');
  return b.toString();
}

// ---------------------------------------------------------------------
// SHA-256 (FIPS 180-4), for the hash of a frozen case
// ---------------------------------------------------------------------

const List<int> _k = <int>[
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, //
  0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, //
  0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, //
  0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da, //
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, //
  0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, //
  0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b, //
  0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, //
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, //
  0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, //
  0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
];

/// The SHA-256 of [text]'s UTF-8 bytes, in lower-case hex: the hash of a
/// frozen case as stored (no trimming: a change of white space is a change).
String sha256Hex(String text) {
  const mask = 0xFFFFFFFF;
  int rotr(int x, int n) => ((x >> n) | (x << (32 - n))) & mask;
  final bytes = <int>[...utf8.encode(text)];
  final bits = bytes.length * 8;
  bytes.add(0x80);
  while (bytes.length % 64 != 56) {
    bytes.add(0);
  }
  for (var i = 7; i >= 0; i--) {
    bytes.add((bits >> (8 * i)) & 0xFF);
  }
  final h = <int>[
    0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, //
    0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
  ];
  final w = List<int>.filled(64, 0);
  for (var start = 0; start < bytes.length; start += 64) {
    for (var t = 0; t < 16; t++) {
      final i = start + 4 * t;
      w[t] =
          (bytes[i] << 24) |
          (bytes[i + 1] << 16) |
          (bytes[i + 2] << 8) |
          bytes[i + 3];
    }
    for (var t = 16; t < 64; t++) {
      final s0 = rotr(w[t - 15], 7) ^ rotr(w[t - 15], 18) ^ (w[t - 15] >> 3);
      final s1 = rotr(w[t - 2], 17) ^ rotr(w[t - 2], 19) ^ (w[t - 2] >> 10);
      w[t] = (w[t - 16] + s0 + w[t - 7] + s1) & mask;
    }
    var a = h[0], b = h[1], c = h[2], d = h[3];
    var e = h[4], f = h[5], g = h[6], hh = h[7];
    for (var t = 0; t < 64; t++) {
      final s1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
      final ch = (e & f) ^ (~e & mask & g);
      final t1 = (hh + s1 + ch + _k[t] + w[t]) & mask;
      final s0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
      final maj = (a & b) ^ (a & c) ^ (b & c);
      final t2 = (s0 + maj) & mask;
      hh = g;
      g = f;
      f = e;
      e = (d + t1) & mask;
      d = c;
      c = b;
      b = a;
      a = (t1 + t2) & mask;
    }
    h[0] = (h[0] + a) & mask;
    h[1] = (h[1] + b) & mask;
    h[2] = (h[2] + c) & mask;
    h[3] = (h[3] + d) & mask;
    h[4] = (h[4] + e) & mask;
    h[5] = (h[5] + f) & mask;
    h[6] = (h[6] + g) & mask;
    h[7] = (h[7] + hh) & mask;
  }
  return h.map((int x) => x.toRadixString(16).padLeft(8, '0')).join();
}

// ---------------------------------------------------------------------
// The frozen sweep and the typo audit
// ---------------------------------------------------------------------

/// What is wrong with a frozen case of [text] recorded with [sha256], with
/// the engine of today (GEN-083): its hash, its parse, exactly its stated
/// solution with the statements on its cards (GEN-065), and the logic
/// solver finishing it. Not the generator's rules of the day: a printed
/// case stays playable whatever they become. Null when nothing.
String? frozenFault(String text, String sha256) {
  if (sha256Hex(text) != sha256) return 'its text is not the one frozen';
  final CaseDef c;
  try {
    c = parseCase(text);
  } on CaseFormatException catch (e) {
    return 'no longer parses: $e';
  }
  final answer = c.solution;
  if (answer == null) return 'has no stated solution';
  final bare = c.copyWith(extras: const <Clue>[]);
  final found = solveExact(bare);
  if (found.length != 1 || found.single.join(',') != answer.join(',')) {
    return 'no longer has exactly its stated solution';
  }
  final logic = solveLogic(bare);
  if (!logic.solved || logic.pos.join(',') != answer.join(',')) {
    return 'the logic solver no longer finishes it';
  }
  return null;
}

/// The frozen books of the app held to [db] (GEN-082, GEN-083): the
/// registry lists the books of the database with their story and draft
/// state; each place a code is printed is a frozen case with the record's
/// id and hash; and every frozen case passes [frozenFault]. Empty when
/// nothing is wrong.
List<String> sweepFrozen(BookCodeDb db, List<BookEdition> editions) {
  final out = <String>[];
  final listed = <(int, int)>{for (final b in db.books) (b.volume, b.edition)};
  final frozen = <(int, int)>{for (final e in editions) (e.volume, e.edition)};
  if (listed.length != frozen.length || !listed.containsAll(frozen)) {
    out.add('the registry lists $frozen, the database $listed');
  }
  for (final e in editions) {
    final where = 'volume ${e.volume} edition ${e.edition}';
    final record = db.book(e.volume, e.edition);
    if (record == null) continue;
    if (record.mode != e.mode || record.draft != e.draft) {
      out.add('$where: the registry and the database disagree');
    }
    final printed = <int, String>{
      for (final a in db.appearances)
        if (a.volume == e.volume && a.edition == e.edition) a.number: a.code,
    };
    if (printed.length != e.cases.length) {
      out.add('$where: ${e.cases.length} cases, ${printed.length} codes');
    }
    for (final c in e.cases) {
      final code = printed[c.number];
      final r = code == null ? null : db.record(code);
      if (r == null || r.id != c.id || r.sha256 != c.sha256) {
        out.add('$where case ${c.number}: not the case its code records');
      }
      final fault = frozenFault(c.text, c.sha256);
      if (fault != null) out.add('$where case ${c.number}: $fault');
    }
  }
  return out;
}

/// The typos of a set of codes that land on another of them (GEN-082),
/// counted over every code: one wrong digit, two neighbours swapped, any
/// two swapped, two wrong digits; and the ordered pairs exactly three
/// digits apart, whose share of the N x 14 580 three-digit errors is the
/// rate at which a three-digit typo opens another case.
typedef TypoAudit = ({
  int oneWrong,
  int neighboursSwapped,
  int anySwapped,
  int twoWrong,
  int threeApartPairs,
});

/// The [TypoAudit] of [codes].
TypoAudit typoAudit(List<String> codes) {
  final known = codes.toSet();
  var one = 0;
  var two = 0;
  var neighbours = 0;
  var any = 0;
  var three = 0;
  for (final code in codes) {
    final d = code.split('');
    String changed(Map<int, String> at) {
      final t = List<String>.of(d);
      at.forEach((int i, String x) => t[i] = x);
      return t.join();
    }

    for (var i = 0; i < d.length; i++) {
      for (var x = 0; x < 10; x++) {
        if ('$x' == d[i]) continue;
        if (known.contains(changed(<int, String>{i: '$x'}))) one++;
        for (var j = i + 1; j < d.length; j++) {
          for (var y = 0; y < 10; y++) {
            if ('$y' == d[j]) continue;
            if (known.contains(changed(<int, String>{i: '$x', j: '$y'}))) {
              two++;
            }
          }
        }
      }
      for (var j = i + 1; j < d.length; j++) {
        if (d[i] == d[j]) continue;
        if (known.contains(changed(<int, String>{i: d[j], j: d[i]}))) {
          any++;
          if (j == i + 1) neighbours++;
        }
      }
    }
    for (final other in codes) {
      if (other.length == code.length && digitDistance(code, other) == 3) {
        three++;
      }
    }
  }
  return (
    oneWrong: one,
    neighboursSwapped: neighbours,
    anySwapped: any,
    twoWrong: two,
    threeApartPairs: three,
  );
}
