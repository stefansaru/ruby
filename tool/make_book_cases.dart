// Writes the cases of the printed books into output/book/cases/<book>.txt
// (cases in the text format of docs/Levels.md, separated by a line "====").
// They are the packs' cases of the book's slots, in the book's own order
// (GEN-085): since 2026-12-11 the generator makes them with the packs, so
// the books and the app show the same grids (owner: "We should have an
// homogenous set of grids for both the books and the app"). Until then this
// tool made the books' cases itself.
//
//   dart run tool/make_book_cases.dart [--only=<book>]
//
// --force, which made a book again when its file existed, is still read and
// changes nothing: the file is always written from the packs.

import 'dart:io';

import 'package:ruby/data/cases.dart';
import 'package:ruby/gen/gen_book.dart';

void main(List<String> args) {
  String? only;
  for (final a in args) {
    if (a.startsWith('--only=')) only = a.substring(7);
  }
  final known = RegExp(r'^--(force|only=\w+)$');
  if (args.any((String a) => !known.hasMatch(a)) ||
      (only != null && !books.contains(only))) {
    stderr.writeln(
      'usage: make_book_cases [--only=<book>]\n'
      'books: ${books.join(', ')}',
    );
    exitCode = 64;
    return;
  }
  final byId = <String, String>{
    for (final pack in <List<String>>[
      ...casePacks.values,
      christmasPackCases,
      catPackCases,
    ])
      for (final text in pack)
        text.trimLeft().split('\n').first.substring('case '.length).trim():
            text,
  };
  final dir = Directory('output/book/cases')..createSync(recursive: true);
  for (final book in books) {
    if (only != null && book != only) continue;
    final texts = <String>[];
    for (final cfg in bookCampaign(book)) {
      final text = byId[cfg.id];
      if (text == null) {
        stderr.writeln('  ${cfg.id}: in no pack (run generate_cases.dart)');
        exitCode = 1;
        continue;
      }
      texts.add(text.trimRight());
    }
    final file = File('${dir.path}/$book.txt')
      ..writeAsStringSync('${texts.join('\n====\n')}\n');
    stdout.writeln('$book: ${texts.length} cases, wrote ${file.path}');
  }
}
