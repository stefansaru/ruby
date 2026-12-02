// Lists every kind of sentence the shipped cases say, for translators
// (docs/features/Translation.md). Names, areas, objects and numbers are
// replaced by placeholders, so each line is one pattern; the number in
// front is how many statements use it.
//
//   dart run tool/list_sentences.dart            patterns, most used first
//   dart run tool/list_sentences.dart --words    also the areas, objects,
//                                                places and title words
//
// The sentences are English (UK), whatever language the game is set to: the
// wording is in lib/engine/lang/en/; this file only prints it. For a language
// beside its English, see tool/write_review.dart.

import 'dart:io';

import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';

String pattern(CaseDef c, String sentence) {
  var s = sentence;
  String swap(Iterable<String> names, String mark) {
    final sorted = names.toSet().toList()
      ..sort((String a, String b) => b.length.compareTo(a.length));
    for (final n in sorted) {
      if (n.isEmpty) continue;
      s = s.replaceAll(
        RegExp('(?<![A-Za-z])${RegExp.escape(n)}(?![A-Za-z])'),
        mark,
      );
    }
    return s;
  }

  swap(<String>[for (final g in c.grids) g.label], '{GRID}');
  swap(<String>[for (final a in c.areas) a.name], '{AREA}');
  swap(<String>[for (final p in c.people) p.name], '{NAME}');
  for (final k in c.kinds) {
    s = s.replaceAll(
      RegExp('\\ban? ${RegExp.escape(k.name)}\\b'),
      k.canOccupy ? '{a SEAT}' : '{an OBSTACLE}',
    );
    s = s.replaceAll(
      RegExp('\\b${RegExp.escape(k.name)}s?\\b'),
      k.canOccupy ? '{SEAT}' : '{OBSTACLE}',
    );
  }
  s = s.replaceAll(RegExp(r'\b\d+\b'), '{N}');
  s = s.replaceAll(RegExp(r'\bcolumn \*?\*?[A-Z]\b'), 'column {L}');
  return s;
}

void main(List<String> args) {
  final counts = <String, int>{};
  final example = <String, String>{};
  void add(CaseDef c, String sentence) {
    final p = pattern(c, sentence);
    counts.update(p, (int n) => n + 1, ifAbsent: () => 1);
    example.putIfAbsent(p, () => sentence);
  }

  final cases = <CaseDef>[
    for (final pack in casePacks.values)
      for (final text in pack) parseCase(text),
    for (final text in christmasPackCases) parseCase(text),
    for (final l in lessons) parseCase(l.text),
  ];
  for (final c in cases) {
    final mode = c.lost != null ? Mode.christmas : Mode.detective;
    for (final clue in <Clue>[...c.clues, ...c.extras]) {
      add(c, describeClue(c, clue, mode));
    }
    for (final rule in describeRules(c)) {
      add(c, rule);
    }
  }
  final keys = counts.keys.toList()
    ..sort((String a, String b) => counts[b]!.compareTo(counts[a]!));
  stdout.writeln('${keys.length} patterns in ${cases.length} cases');
  for (final k in keys) {
    stdout.writeln('${counts[k].toString().padLeft(5)}  $k');
    stdout.writeln('       e.g. ${example[k]}');
  }
  if (!args.contains('--words')) return;
  stdout.writeln('\nPLACES');
  for (final s in allSettings) {
    stdout.writeln('${s.name} | grids: ${s.gridNames.join(', ')}');
  }
  stdout.writeln('\nAREAS');
  stdout.writeln(
    (<String>{
      for (final s in allSettings)
        for (final a in s.areas) a.name,
    }.toList()..sort()).join(', '),
  );
  stdout.writeln('\nOBJECTS (on = someone can be on it)');
  final kinds = <String, bool>{
    for (final s in allSettings)
      for (final k in s.kinds) k.name: k.sit,
  };
  stdout.writeln(
    (kinds.keys.toList()..sort())
        .map((String k) => kinds[k]! ? '$k (on)' : k)
        .join(', '),
  );
  stdout.writeln('\nTITLE WORDS');
  for (final s in allSettings) {
    if (s.titles.isNotEmpty) {
      stdout.writeln('${s.name}: ${s.titles.join(', ')}');
    }
  }
  stdout.writeln('\nEXPLANATIONS');
  for (final t in glossary) {
    stdout.writeln('${t.title}: ${termText(t, Mode.detective)}');
  }
}
