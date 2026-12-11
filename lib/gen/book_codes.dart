/// The database of book codes and the drawing of new ones (GEN-082,
/// GEN-083; docs/features/BookCodes.md).
///
/// `lib/data/books/book_codes.json` is the one record of every code ever
/// issued (owner, 2026-12-08 night, decision 1: "a database of codes in a
/// json"). This file reads and writes it, checks it, draws new codes into
/// it, and writes from it the Dart file the app reads
/// (`lib/data/books/book_codes.dart`). The numbering tool
/// (`tool/number_book.dart`) only reads and writes the files; the rules are
/// here so that the tests cover them.
///
/// A code names a place of a book, its slot's id (`book-detective-03-11`),
/// not a text: the book's cases are made again with the packs on every
/// regeneration (owner, 2026-12-11: "no need to freeze anything. I will
/// tell you when the release happens"), and the slot keeps its code. From
/// 2026-12-09 until then a code named the SHA-256 of a frozen text, and a
/// changed case got a new code.
///
/// No clock and no chance of its own (GEN-016): the day and the source of
/// chance are given. The tool gives a secure one; a test a seeded one.
library;

import 'dart:convert';
import 'dart:math' as math;

import '../data/books/books.dart';
import '../engine/book_code.dart';

// ---------------------------------------------------------------------
// The records
// ---------------------------------------------------------------------

/// One volume and edition of a printed book, numbered in the app.
class BookRecord {
  const BookRecord({
    required this.volume,
    required this.edition,
    required this.mode,
    required this.day,
    this.draft = false,
  });

  final int volume;
  final int edition;

  /// The story it is told in: `detective`, `cat` or `christmas`.
  final String mode;

  /// The day its codes were last numbered, `2026-12-11`.
  final String day;

  /// A draft of the edition (2026-12-09): numbered before the owner
  /// approved the final PDFs. A draft may be numbered again, and its codes
  /// may be withdrawn while it is; once final, nothing of it ever changes.
  final bool draft;

  Map<String, Object?> toJson() => <String, Object?>{
    'volume': volume,
    'edition': edition,
    'mode': mode,
    'day': day,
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
    required this.issued,
    this.draft = false,
  });

  /// The code as a string: its length is its kind, a leading zero kept.
  final String code;

  /// The book slot it opens: `book-detective-10-48`.
  final String id;
  final String mode;

  /// The day it was issued.
  final String issued;

  /// Issued in a draft edition (2026-12-09): it may still be withdrawn,
  /// should its slot leave the book before the owner's freeze.
  final bool draft;

  Map<String, Object?> toJson() => <String, Object?>{
    'code': code,
    'id': id,
    'mode': mode,
    'issued': issued,
    if (draft) 'draft': true,
  };

  /// The record as the baseline lists it: code, id, status.
  String get baselineLine => '$code $id ${draft ? 'draft' : 'final'}';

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
    this.format = 2,
    this.minDistance = bookCodeMinDistance,
    this.reserved = const <String>[reservedExample],
    this.books = const <BookRecord>[],
    this.codes = const <CodeRecord>[],
    this.withdrawn = const <String>[],
    this.appearances = const <Appearance>[],
  });

  /// Reads [text]; a file that is not the database throws a
  /// [FormatException]. Format 1 (2026-12-09 to 2026-12-11, a code to a
  /// frozen text) reads too, its hashes and frozen files left aside, so
  /// that the check against an older commit can read the database it had.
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
            day: field<String>(b, b.containsKey('day') ? 'day' : 'frozen'),
            draft: b['draft'] == true,
          ),
      ],
      codes: <CodeRecord>[
        for (final c in list('codes'))
          CodeRecord(
            code: field<String>(c, 'code'),
            id: field<String>(c, 'id'),
            mode: field<String>(c, 'mode'),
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

  /// Draft codes whose slot left its book before the owner's freeze
  /// (2026-12-09): no case opens them, they are never drawn again, and they
  /// count for the distance (ChatGPT's review of v4: "withdrawn codes
  /// count").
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

/// Below this share of free numbers the tool warns: new books then get 7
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
  if (db.format != 2) out.add('format ${db.format} is not 2');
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
  final ids = <String>{};
  for (final c in db.codes) {
    if (!c.id.startsWith('book-${c.mode}-')) {
      out.add('${c.code}: ${c.id} is no slot of the ${c.mode} book');
    }
    if (!ids.add(c.id)) out.add('${c.code}: ${c.id} has two codes');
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
/// back, a draft code gone without being withdrawn, a draft code moved to
/// another slot. Empty when nothing.
List<String> issuedChanges(BookCodeDb before, BookCodeDb after) {
  final out = <String>[];
  for (final c in before.codes) {
    final now = after.record(c.code);
    if (!c.draft) {
      if (now != c) out.add('${c.code}: an issued code was changed or removed');
    } else if (now == null && !after.withdrawn.contains(c.code)) {
      out.add('${c.code}: a draft code was dropped, not withdrawn');
    } else if (now != null && now.id != c.id) {
      out.add('${c.code}: a code now opens another slot');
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
// Numbering a volume and edition
// ---------------------------------------------------------------------

/// One slot of a book where it is printed: its number in the book (page
/// order) and its id.
typedef BookPlace = ({int number, String id});

/// What a numbering made: the database after it, the codes it drew and
/// withdrew, and a warning when room runs short.
typedef Numbering = ({
  BookCodeDb db,
  List<String> drawn,
  List<String> withdrawn,
  String? warning,
});

/// Numbers [places] as [volume], [edition] of the [mode] book (GEN-082):
/// each slot keeps the code its id has, if one was issued, else gets a new
/// code drawn with [random]; the edition's printed places are those of
/// [places]. A final edition is never numbered again; a draft one may be,
/// and its codes no place uses any more are withdrawn. Every code it
/// issues is a draft until the owner's freeze at the release (owner,
/// 2026-12-11).
Numbering numberEdition(
  BookCodeDb db, {
  required int volume,
  required int edition,
  required String mode,
  required List<BookPlace> places,
  required math.Random random,
  required String today,
  double warnBelow = freeWarning,
}) {
  final old = db.book(volume, edition);
  if (old != null && !old.draft) {
    throw StateError(
      'volume $volume edition $edition is final: never numbered again',
    );
  }
  if (places.isEmpty) throw ArgumentError.value(places, 'places', 'empty');
  if (<int>{for (final p in places) p.number}.length != places.length) {
    throw ArgumentError.value(places, 'places', 'a case number twice');
  }
  if (<String>{for (final p in places) p.id}.length != places.length) {
    throw ArgumentError.value(places, 'places', 'a slot twice');
  }
  final share = freeShare(db.taken, db.reserved);
  final warning = share < warnBelow
      ? 'only ${(share * 100).toStringAsFixed(1)}% of the 6-digit codes are '
            'free: new books get 7 digits (decision 4)'
      : null;
  final byId = <String, CodeRecord>{for (final c in db.codes) c.id: c};
  final taken = db.taken;
  final codes = <CodeRecord>[...db.codes];
  final drawn = <String>[];
  final placed = <Appearance>[];
  for (final p in places) {
    var record = byId[p.id];
    if (record == null) {
      final code = drawBookCode(random, taken, db.reserved);
      taken.add(code);
      drawn.add(code);
      record = CodeRecord(
        code: code,
        id: p.id,
        mode: mode,
        issued: today,
        draft: true,
      );
      codes.add(record);
      byId[p.id] = record;
    }
    placed.add(
      Appearance(
        volume: volume,
        edition: edition,
        number: p.number,
        code: record.code,
      ),
    );
  }
  final appearances = <Appearance>[
    for (final a in db.appearances)
      if (a.volume != volume || a.edition != edition) a,
    ...placed,
  ]..sort((Appearance a, Appearance b) => _place(a).compareTo(_place(b)));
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
    day: today,
    draft: true,
  );
  final books = <BookRecord>[
    for (final b in db.books)
      if (b.volume == volume && b.edition == edition) record else b,
    if (old == null) record,
  ];
  return (
    db: BookCodeDb(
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

/// An appearance's place as one number, for the order of the file.
int _place(Appearance a) =>
    a.volume * 100000000 + a.edition * 100000 + a.number;

/// The Dart source the app reads (`lib/data/books/book_codes.dart`),
/// generated from [db]: every issued code with the slot it opens, every
/// place it is printed, and the withdrawn codes.
String renderBookCodesDart(BookCodeDb db) {
  final b = StringBuffer()
    ..writeln(
      '// GENERATED by `dart run tool/number_book.dart` from '
      'book_codes.json - do not',
    )
    ..writeln(
      '// edit by hand (GEN-082). A test fails when this file and '
      'the JSON differ.',
    )
    ..writeln()
    ..writeln("import 'book_case.dart';")
    ..writeln()
    ..writeln('/// Every issued code: the book slot it opens.')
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
// The books against the packs, and the typo audit
// ---------------------------------------------------------------------

/// The printed books of the app held to [db] (GEN-082, GEN-083): the
/// registry lists the books of the database with their story and draft
/// state, and every place a code is printed is a case of the packs, the
/// slot its code records, told in the book's story. Each case is held to
/// every rule of the day by the pack sweep, as any other case of its pack.
/// Empty when nothing is wrong.
List<String> bookProblems(BookCodeDb db, List<BookEdition> editions) {
  final out = <String>[];
  final listed = <(int, int)>{for (final b in db.books) (b.volume, b.edition)};
  final named = <(int, int)>{for (final e in editions) (e.volume, e.edition)};
  if (listed.length != named.length || !listed.containsAll(named)) {
    out.add('the registry lists $named, the database $listed');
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
      out.add(
        '$where: ${e.cases.length} cases in the packs, '
        '${printed.length} codes',
      );
    }
    for (final c in e.cases) {
      final code = printed[c.number];
      final r = code == null ? null : db.record(code);
      if (r == null || r.id != c.id) {
        out.add('$where case ${c.number}: not the slot its code records');
      }
      if (!c.id.startsWith('book-${e.mode}-')) {
        out.add('$where case ${c.number}: ${c.id} is not of its story');
      }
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
