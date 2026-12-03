// Generates the cases of the printed books into output/book/cases/<book>.txt
// (cases in the text format of docs/Levels.md, separated by a line "====").
// A book whose file exists is skipped unless --force is given.
//
//   dart run tool/make_book_cases.dart [--only=<book>] [--force]

import 'dart:io';

import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart' show CaseDef;
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_scene.dart' show distinctTitles;

void main(List<String> args) {
  final force = args.contains('--force');
  String? only;
  for (final a in args) {
    if (a.startsWith('--only=')) only = a.substring(7);
  }
  final known = RegExp(r'^--(force|only=\w+)$');
  if (args.any((String a) => !known.hasMatch(a)) ||
      (only != null && !books.contains(only))) {
    stderr.writeln(
      'usage: make_book_cases [--only=<book>] [--force]\n'
      'books: ${books.join(', ')}',
    );
    exitCode = 64;
    return;
  }
  final dir = Directory('output/book/cases')..createSync(recursive: true);
  for (final book in books) {
    if (only != null && book != only) continue;
    final file = File('${dir.path}/$book.txt');
    if (file.existsSync() && !force) {
      stdout.writeln('$book: kept ${file.path}');
      continue;
    }
    final watch = Stopwatch()..start();
    final made = <CaseDef>[];
    for (final cfg in bookCampaign(book)) {
      final out = generateCase(cfg);
      if (out.result == null) {
        stdout.writeln('  ${cfg.id}: NO CASE after ${out.draws} draws');
        exitCode = 1;
        continue;
      }
      made.add(out.result!);
    }
    // No title twice in a book (GEN-033).
    final texts = <String>[
      for (final c in distinctTitles(made, <String>{}))
        writeCase(c).trimRight(),
    ];
    for (final t in texts) {
      stdout.writeln('  ${t.split('\n').take(2).join(' ')}');
    }
    file.writeAsStringSync('${texts.join('\n====\n')}\n');
    stdout.writeln(
      '$book: ${texts.length} cases, ${watch.elapsed.inSeconds}s, '
      'wrote ${file.path}',
    );
  }
}
