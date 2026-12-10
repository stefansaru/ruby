// Counts every family of statement over every shipped case of every pack
// (lib/gen/clue_census.dart; TODO 5) and prints the table that
// docs/testing/ClueCensus.md holds: how often each family is drawn, on the
// cards and as extras, by mode; the rare ones; the ones never drawn.
//
//   dart run tool/clue_census.dart              the table on stdout
//   dart run tool/clue_census.dart --out FILE   written to FILE

import 'dart:io';

import 'package:ruby/data/cases.dart';
import 'package:ruby/gen/clue_census.dart';

void main(List<String> args) {
  final census = ClueCensus(<String>[
    for (final pack in casePacks.values) ...pack,
    ...catPackCases,
    ...christmasPackCases,
  ]);
  final table = renderCensus(census);
  final at = args.indexOf('--out');
  if (at >= 0 && at + 1 < args.length) {
    File(args[at + 1]).writeAsStringSync(table);
    stdout.writeln('written to ${args[at + 1]}');
  } else {
    stdout.write(table);
  }
}
