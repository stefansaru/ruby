// Numbers the cases of a printed book in its page order and gives each slot
// its code (docs/features/BookCodes.md; GEN-082, GEN-083).
//
//   dart run tool/number_book.dart --book=all
//   dart run tool/number_book.dart --check
//
// --book       detective (volume 1), cat (2), christmas (3), or all
// --edition    the edition, 1 when not given
// --order      the folder of <book>.txt, the page order one id a line
//              (`py -3 tool/make_book.py --order-only` writes
//              output/book/order), output/book/order when not given
// --today      the day to record, today when not given
// --check      writes nothing: the Dart file made again from the JSON must
//              be the one in git, the database sound, and nothing issued in
//              the last two commits changed
//
// A slot keeps its code from one numbering to the next, whatever its case
// becomes: the book's cases are made again with the packs (owner,
// 2026-12-11: "no need to freeze anything. I will tell you when the
// release happens"). Until then this was tool/freeze_book.dart, which froze
// the cases' text as well.
//
// It reads and writes lib/data/books/book_codes.json and book_codes.dart,
// and test/golden/books/issued_codes.txt. The rules are in
// lib/gen/book_codes.dart.

import 'dart:io';
import 'dart:math' as math;

import 'package:ruby/gen/book_codes.dart';
import 'package:ruby/gen/gen_book.dart';

const String jsonPath = 'lib/data/books/book_codes.json';
const String dartPath = 'lib/data/books/book_codes.dart';
const String baselinePath = 'test/golden/books/issued_codes.txt';

void main(List<String> args) {
  final options = <String, String>{};
  for (final a in args) {
    final m = RegExp(r'^--([a-z]+)(?:=(.*))?$').firstMatch(a);
    if (m == null) {
      _usage('not an option: $a');
      return;
    }
    options[m.group(1)!] = m.group(2) ?? '';
  }
  const known = <String>{'book', 'edition', 'order', 'today', 'check'};
  final unknown = options.keys.where((String k) => !known.contains(k));
  if (unknown.isNotEmpty) {
    _usage('unknown: ${unknown.join(', ')}');
    return;
  }
  if (options.containsKey('check')) {
    exitCode = check() ? 0 : 1;
    return;
  }
  final which = options['book'] ?? '';
  final chosen = which == 'all' ? books : <String>[which];
  if (chosen.any((String b) => !bookVolumes.containsKey(b))) {
    _usage('--book: one of ${books.join(', ')} or all');
    return;
  }
  final edition = int.tryParse(options['edition'] ?? '1');
  if (edition == null || edition < 1) {
    _usage('--edition: a number from 1');
    return;
  }
  final today = options['today'] ?? _today();
  // The page order the books are printed in (TODO 289, 2026-12-09): one
  // id a line, written by `make_book.py --order-only` for every language
  // at once. A case is numbered by its place in it, so "Case 48" is the
  // same case in the book, in every language, and in the app.
  final orderFolder = options['order'] ?? 'output/book/order';
  final jsonFile = File(jsonPath);
  final before = jsonFile.existsSync() ? jsonFile.readAsStringSync() : null;
  var db = before == null ? const BookCodeDb() : BookCodeDb.parse(before);
  for (final book in chosen) {
    final slots = <String>{for (final s in bookCampaign(book)) s.id};
    final orderFile = File('$orderFolder/$book.txt');
    if (!orderFile.existsSync()) {
      stderr.writeln(
        'No ${orderFile.path}: the page order of the $book book, written by '
        "`py -3 tool/make_book.py --order-only` after the books' pictures "
        'and words are made for every language (docs/features/Books.md).',
      );
      exitCode = 1;
      return;
    }
    final order = <String>[
      for (final line in orderFile.readAsLinesSync())
        if (line.trim().isNotEmpty && !line.startsWith('#')) line.trim(),
    ];
    final strange = order.where((String id) => !slots.contains(id)).toList();
    if (strange.isNotEmpty || order.toSet().length != slots.length) {
      stderr.writeln(
        '${orderFile.path} names ${order.length} cases'
        '${strange.isEmpty ? '' : ', of no slot: ${strange.join(', ')}'}; '
        'the $book book has ${slots.length}: nothing numbered',
      );
      exitCode = 1;
      return;
    }
    final volume = bookVolumes[book]!;
    final made = numberEdition(
      db,
      volume: volume,
      edition: edition,
      mode: book,
      places: <BookPlace>[
        for (var i = 0; i < order.length; i++) (number: i + 1, id: order[i]),
      ],
      random: math.Random.secure(),
      today: today,
    );
    db = made.db;
    stdout.writeln(
      'volume $volume ($book) edition $edition: ${order.length} cases, '
      '${made.drawn.length} codes drawn, ${made.withdrawn.length} withdrawn',
    );
    if (made.warning != null) stdout.writeln('WARNING: ${made.warning}');
  }
  final problems = dbProblems(db);
  if (problems.isNotEmpty) {
    stderr.writeln('The database would not be sound:\n${problems.join('\n')}');
    exitCode = 1;
    return;
  }
  // Checked again just before writing: another run may have written the
  // database meanwhile (one at a time).
  final now = jsonFile.existsSync() ? jsonFile.readAsStringSync() : null;
  if (now != before) {
    stderr.writeln('$jsonPath changed while numbering: nothing written');
    exitCode = 1;
    return;
  }
  jsonFile.writeAsStringSync(db.encode());
  File(dartPath).writeAsStringSync(renderBookCodesDart(db));
  File(baselinePath)
    ..createSync(recursive: true)
    ..writeAsStringSync(db.baseline());
  stdout
    ..writeln('wrote $jsonPath, $dartPath, $baselinePath')
    ..writeln('Run `dart format lib/data/books` before committing.');
}

/// The check of CI and the gates: the Dart file is the JSON's, the database
/// is sound, and nothing issued in HEAD or HEAD~1 was changed.
bool check() {
  final db = BookCodeDb.parse(File(jsonPath).readAsStringSync());
  var ok = true;
  for (final p in dbProblems(db)) {
    stdout.writeln('  $jsonPath: $p');
    ok = false;
  }
  if (_unformatted(File(dartPath).readAsStringSync()) !=
      _unformatted(renderBookCodesDart(db))) {
    stdout.writeln('  $dartPath is not the one made from $jsonPath');
    ok = false;
  }
  // Line ends as git stores them, whatever the checkout wrote.
  final baseline = File(baselinePath)
      .readAsStringSync()
      .replaceAll('\r\n', '\n');
  if (baseline != db.baseline()) {
    stdout.writeln("  $baselinePath is not the database's");
    ok = false;
  }
  for (final rev in <String>['HEAD', 'HEAD~1']) {
    final oldJson = gitShow(rev, jsonPath);
    if (oldJson != null) {
      for (final p in issuedChanges(BookCodeDb.parse(oldJson), db)) {
        stdout.writeln('  since $rev: $p');
        ok = false;
      }
    }
    final oldBaseline = gitShow(rev, baselinePath);
    if (oldBaseline != null) {
      for (final line in baselineChanges(oldBaseline, baseline)) {
        stdout.writeln('  since $rev the baseline lost: $line');
        ok = false;
      }
    }
  }
  stdout.writeln(ok ? 'Book codes: sound.' : 'Book codes: FAILED.');
  return ok;
}

/// White space aside: `dart format` may lay the generated file out.
String _unformatted(String s) => s.replaceAll(RegExp(r'\s+'), '');

/// [path] as commit [rev] has it, or null (no such commit, a shallow
/// clone, no git, or the file did not exist then).
String? gitShow(String rev, String path) {
  try {
    final r = Process.runSync('git', <String>['show', '$rev:$path']);
    return r.exitCode == 0 ? r.stdout as String : null;
  } on ProcessException {
    return null;
  }
}

String _today() => DateTime.now().toIso8601String().substring(0, 10);

void _usage(String why) {
  stderr.writeln(
    '$why\n'
    'usage: number_book --book=<detective|cat|christmas|all> '
    '[--edition=N] [--order=<folder>] [--today=YYYY-MM-DD]\n'
    '       number_book --check',
  );
  exitCode = 64;
}
