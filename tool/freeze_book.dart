// Freezes the cases of a printed book into the app and gives each its code
// (docs/features/BookCodes.md; GEN-082, GEN-083).
//
//   dart run tool/freeze_book.dart --book=all --draft --cases=<folder>
//   dart run tool/freeze_book.dart --book=detective --edition=1 --final
//   dart run tool/freeze_book.dart --check
//
// --book       detective (volume 1), cat (2), christmas (3), or all
// --edition    the edition, 1 when not given
// --draft      a draft of the edition: may be frozen again (2026-12-09)
// --final      the owner approved the final PDFs: never frozen again; only
//              on an up-to-date main (one freeze at a time)
// --cases      the folder of <book>.txt (tool/make_book_cases.dart writes
//              output/book/cases), output/book/cases when not given
// --today      the day to record, today when not given
// --check      writes nothing: the Dart file made again from the JSON must
//              be the one in git, the database sound, and nothing issued in
//              the last two commits changed
//
// It reads and writes lib/data/books/book_codes.json, book_codes.dart and
// vol<vvv>_ed<eee>.dart, and test/golden/books/issued_codes.txt. The rules
// are in lib/gen/book_codes.dart.

import 'dart:io';
import 'dart:math' as math;

import 'package:ruby/gen/book_codes.dart';
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';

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
  const known = <String>{
    'book',
    'edition',
    'draft',
    'final',
    'cases',
    'order',
    'today',
    'check',
  };
  final unknown = options.keys.where((String k) => !known.contains(k));
  if (unknown.isNotEmpty) {
    _usage('unknown: ${unknown.join(', ')}');
    return;
  }
  if (options.containsKey('check')) {
    exitCode = check() ? 0 : 1;
    return;
  }
  final draft = options.containsKey('draft');
  if (draft == options.containsKey('final')) {
    _usage('give --draft or --final');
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
  if (!draft && !onMain()) {
    stderr.writeln('A final freeze runs only on an up-to-date main.');
    exitCode = 1;
    return;
  }
  final today = options['today'] ?? _today();
  final folder = options['cases'] ?? 'output/book/cases';
  // The page order the books are printed in (TODO 289, 2026-12-09): one
  // id a line, written by `make_book.py --order-only` for every language
  // at once. A frozen case is numbered by its place in it, so "Case 48"
  // is the same case in the book, in every language, and in the app.
  final orderFolder = options['order'] ?? 'output/book/order';
  final jsonFile = File(jsonPath);
  final before = jsonFile.existsSync() ? jsonFile.readAsStringSync() : null;
  var db = before == null ? const BookCodeDb() : BookCodeDb.parse(before);
  final frozen = <String, String>{};
  for (final book in chosen) {
    final file = File('$folder/$book.txt');
    if (!file.existsSync()) {
      stderr.writeln('No ${file.path}: make it with tool/make_book_cases.dart');
      exitCode = 1;
      return;
    }
    final tiers = <String, Tier>{
      for (final s in bookCampaign(book)) s.id: s.tier,
    };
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
    final cases = <CaseToFreeze>[];
    final seen = <String>{};
    for (final t in file.readAsStringSync().split('\n====\n')) {
      if (t.trim().isEmpty) continue;
      final text = '${t.trim()}\n';
      final id = text.split('\n').first.substring('case '.length).trim();
      final tier = tiers[id];
      final at = order.indexOf(id);
      // Nothing that would not ship goes into a book (GEN-065).
      final wrong = tier == null
          ? 'is no slot of the $book book'
          : at < 0
          ? 'is not in ${orderFile.path}'
          : checkShipped(text, tier);
      if (wrong != null) {
        stderr.writeln('$id $wrong: nothing frozen');
        exitCode = 1;
        return;
      }
      seen.add(id);
      cases.add(CaseToFreeze(number: at + 1, tier: tier!.name, text: text));
    }
    if (seen.length != order.length || cases.length != tiers.length) {
      stderr.writeln(
        '${orderFile.path} names ${order.length} cases, ${file.path} holds '
        '${cases.length}, the $book book has ${tiers.length}: nothing frozen',
      );
      exitCode = 1;
      return;
    }
    // In page order: "Case 48" is the 48th in the book.
    cases.sort((CaseToFreeze a, CaseToFreeze b) => a.number - b.number);
    final volume = bookVolumes[book]!;
    final made = freezeEdition(
      db,
      volume: volume,
      edition: edition,
      mode: book,
      cases: cases,
      random: math.Random.secure(),
      today: today,
      draft: draft,
    );
    db = made.db;
    frozen[frozenFileName(volume, edition)] = renderFrozenCases(
      volume: volume,
      edition: edition,
      mode: book,
      cases: cases,
      draft: draft,
    );
    stdout.writeln(
      'volume $volume ($book) edition $edition${draft ? ' (draft)' : ''}: '
      '${cases.length} cases, ${made.drawn.length} codes drawn, '
      '${made.withdrawn.length} withdrawn',
    );
    if (made.warning != null) stdout.writeln('WARNING: ${made.warning}');
  }
  final problems = dbProblems(db);
  if (problems.isNotEmpty) {
    stderr.writeln('The database would not be sound:\n${problems.join('\n')}');
    exitCode = 1;
    return;
  }
  // Checked again just before writing: another freeze may have written
  // the database meanwhile (one freeze at a time).
  final now = jsonFile.existsSync() ? jsonFile.readAsStringSync() : null;
  if (now != before) {
    stderr.writeln('$jsonPath changed while freezing: nothing written');
    exitCode = 1;
    return;
  }
  jsonFile.writeAsStringSync(db.encode());
  File(dartPath).writeAsStringSync(renderBookCodesDart(db));
  for (final MapEntry(:key, :value) in frozen.entries) {
    File('lib/data/books/$key').writeAsStringSync(value);
  }
  File(baselinePath)
    ..createSync(recursive: true)
    ..writeAsStringSync(db.baseline());
  stdout.writeln(
    'wrote $jsonPath, $dartPath, ${frozen.keys.join(', ')}, '
    '$baselinePath',
  );
  stdout.writeln('Run `dart format lib/data/books` before committing.');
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
  final baseline = File(
    baselinePath,
  ).readAsStringSync().replaceAll('\r\n', '\n');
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

/// On main, with main up to date with its upstream.
bool onMain() {
  try {
    final branch = Process.runSync('git', <String>[
      'rev-parse',
      '--abbrev-ref',
      'HEAD',
    ]);
    if ((branch.stdout as String).trim() != 'main') return false;
    Process.runSync('git', <String>['fetch', '--quiet']);
    final behind = Process.runSync('git', <String>[
      'rev-list',
      '--count',
      'HEAD..@{u}',
    ]);
    return behind.exitCode == 0 && (behind.stdout as String).trim() == '0';
  } on ProcessException {
    return false;
  }
}

String _today() => DateTime.now().toIso8601String().substring(0, 10);

void _usage(String why) {
  stderr.writeln(
    '$why\n'
    'usage: freeze_book --book=<detective|cat|christmas|all> '
    '(--draft|--final) [--edition=N] [--cases=<folder>] [--order=<folder>] '
    '[--today=YYYY-MM-DD]\n'
    '       freeze_book --check',
  );
  exitCode = 64;
}
