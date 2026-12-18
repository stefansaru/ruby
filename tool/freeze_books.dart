// Freezes the printed books' cases (GEN-108; owner, 2026-12-18, "Codes and
// cases"): writes lib/data/books/frozen_cases.dart, the case of every slot of
// every book exactly as the packs hold it now. From then on
// tool/generate_cases.dart carries each one into its pack verbatim and never
// makes it again, so a printed book always matches the app.
//
//   dart run tool/freeze_books.dart            write the freeze from the packs
//   dart run tool/freeze_books.dart --check    compare, write nothing
//
// Run it after `dart run tool/generate_cases.dart`, once the packs hold the
// cases to print (docs/process/Releases.md, "Freezing the books"). The
// packs carry the frozen cases verbatim, so freezing again keeps every
// frozen case and adds the cases of new slots. All the logic is in
// lib/gen/gen_packs.dart; this file only reads arguments and files.

import 'dart:io';

import 'package:ruby/data/cases.dart';
import 'package:ruby/gen/gen_packs.dart';

const String path = 'lib/data/books/frozen_cases.dart';

void main(List<String> args) {
  final check = args.contains('--check');
  if (args.any((String a) => a != '--check')) {
    stderr.writeln('usage: freeze_books [--check]');
    exitCode = 64;
    return;
  }
  final now = DateTime.now();
  String two(int n) => n.toString().padLeft(2, '0');
  final file = File(path);
  final old = file.existsSync()
      ? file.readAsStringSync().replaceAll('\r\n', '\n')
      : '';
  // The day of the freeze stays as it was when nothing else changes.
  final day =
      RegExp(r'frozen on (\d{4}-\d{2}-\d{2})').firstMatch(old)?.group(1) ??
      '${now.year}-${two(now.month)}-${two(now.day)}';
  final packs = <String>[
    for (final pack in casePacks.values) ...pack,
    ...christmasPackCases,
    ...catPackCases,
  ];
  final String text;
  try {
    text = renderFrozenBooks(packs, day: day);
  } on StateError catch (e) {
    stderr.writeln(e.message);
    exitCode = 1;
    return;
  }
  if (check) {
    final same = text == old;
    stdout.writeln(same ? '$path: unchanged' : '$path: DIFFERS');
    if (!same) exitCode = 1;
    return;
  }
  file.writeAsStringSync(text);
  stdout.writeln('wrote $path');
}
