// Sweeps every shipped case through the honest check (lib/gen/gen_check.dart):
// parses, exactly one solution, solved by logic in its tier, no clue to spare.
// The tutorial lessons are checked with their steps (lib/engine/lesson.dart).
//
//   dart run tool/check_cases.dart
//
// Exits with 1 when any case fails.

import 'dart:io';

import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/gen/book_codes.dart';
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/lessons/lessons.dart';

void main() {
  var bad = 0;
  var total = 0;
  for (final tier in Tier.values) {
    final pack = casePacks[tier.name]!;
    final watch = Stopwatch()..start();
    for (var i = 0; i < pack.length; i++) {
      total++;
      final wrong = checkShipped(pack[i], tier);
      if (wrong == null) continue;
      bad++;
      stdout.writeln('  ${tier.name} #${i + 1}: $wrong');
    }
    stdout.writeln(
      '${tier.name}: ${pack.length} cases, ${watch.elapsed.inSeconds}s',
    );
  }
  // The Christmas pack mixes levels: each case is held to its slot's.
  final slots = christmasCampaign();
  if (slots.length != christmasPackCases.length) {
    bad++;
    stdout.writeln(
      '  christmas: ${christmasPackCases.length} cases, ${slots.length} slots',
    );
  }
  for (var i = 0; i < christmasPackCases.length && i < slots.length; i++) {
    total++;
    final text = christmasPackCases[i];
    final wrong = text.contains(RegExp('^lost ', multiLine: true))
        ? checkShipped(text, slots[i].tier)
        : 'does not say what is lost';
    if (wrong == null) continue;
    bad++;
    stdout.writeln('  christmas #${i + 1}: $wrong');
  }
  stdout.writeln('christmas: ${christmasPackCases.length} cases');
  // The Cats pack (GEN-061), each case held to its slot's level.
  final catSlots = catCampaign();
  if (catSlots.length != catPackCases.length) {
    bad++;
    stdout.writeln(
      '  cat: ${catPackCases.length} cases, ${catSlots.length} slots',
    );
  }
  for (var i = 0; i < catPackCases.length && i < catSlots.length; i++) {
    total++;
    final wrong = checkShipped(catPackCases[i], catSlots[i].tier);
    if (wrong == null) continue;
    bad++;
    stdout.writeln('  cat #${i + 1}: $wrong');
  }
  stdout.writeln('cat: ${catPackCases.length} cases');
  // The books' cases, when tool/make_book_cases.dart has made them (they are
  // in output/, not in git), each held to its slot's level (GEN-065).
  for (final book in books) {
    final file = File('output/book/cases/$book.txt');
    if (!file.existsSync()) continue;
    final slots = <String, Tier>{
      for (final s in bookCampaign(book)) s.id: s.tier,
    };
    final texts = file
        .readAsStringSync()
        .split('\n====\n')
        .where((String t) => t.trim().isNotEmpty);
    for (final text in texts) {
      total++;
      final id = text.trimLeft().split('\n').first.substring(5).trim();
      final tier = slots[id];
      final wrong = tier == null
          ? 'is no slot of the $book book'
          : checkShipped(text, tier);
      if (wrong == null) continue;
      bad++;
      stdout.writeln('  book $id: $wrong');
    }
    stdout.writeln('book $book: ${texts.length} cases');
  }
  // The tutorial lessons: sound cases whose walkthrough steps fit them.
  for (var i = 0; i < lessons.length; i++) {
    total++;
    final wrong = lessonProblems(lessons[i]);
    if (wrong.isEmpty) continue;
    bad++;
    stdout.writeln('  lesson #${i + 1}: ${wrong.join('; ')}');
  }
  stdout.writeln('lessons: ${lessons.length} cases');
  // The frozen books and their codes (GEN-082, GEN-083): the database is
  // sound, the app's Dart file is made from it, and every frozen case is
  // the case its code records and still plays with today's engine.
  final codes = BookCodeDb.parse(
    File('lib/data/books/book_codes.json').readAsStringSync(),
  );
  final flat = RegExp(r'\s+');
  final codeFaults = <String>[
    ...dbProblems(codes),
    if (File('lib/data/books/book_codes.dart')
            .readAsStringSync()
            .replaceAll(flat, '') !=
        renderBookCodesDart(codes).replaceAll(flat, ''))
      'book_codes.dart is not the one made from book_codes.json',
    ...sweepFrozen(codes, bookEditions),
  ];
  for (final e in bookEditions) {
    total += e.cases.length;
  }
  for (final f in codeFaults) {
    bad++;
    stdout.writeln('  book codes: $f');
  }
  stdout.writeln(
    'frozen books: ${bookEditions.length} editions, ${codes.codes.length} '
    'codes',
  );
  stdout.writeln(
    bad == 0 ? 'All $total cases are sound.' : '$bad of $total FAILED.',
  );
  if (bad > 0) exitCode = 1;
}
