// Exploratory campaign B (2026-12-08): a read of the whole Cats pack in
// German, French and Italian. For every case: no cat and no find on
// anything holding water (GEN-081), the rule lines, every statement, the
// solved sentence, the title, the object lines and the area notes, written
// to output/explore_campaign/B/scan_<lang>.md for a person to read, with a
// list of words that look like English left over. Runs only when
// RUBY_EXPLORE is set:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/cats_b_scan_test.dart
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/settings.dart' show waterKinds;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/packs.dart';

import '../support/languages.dart';

const String _out = '../../../output/explore_campaign/B';

final RegExp _english = RegExp(
  r'\b(the|and|was|were|with|cat|cats|nobody|there|than|not|room|in the|'
  'next to|row|column|left|right|above|below|she|he|her|his|alone|'
  r'found|mouse|water|bathtub)\b',
  caseSensitive: false,
);

void main() {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];

  test('cats pack: water, GEN-081, for every case', () {
    if (explore == null) return;
    final faults = <String>[];
    var bath = 0;
    for (final entry in packsFor(Mode.cat).entries) {
      for (final t in entry.value) {
        final c = parseCase(t);
        final sol = c.solution!;
        for (var p = 0; p < sol.length; p++) {
          final k = c.cells[sol[p]].kind;
          if (k >= 0 && waterKinds.contains(c.kinds[k].name)) {
            faults.add('${c.id}: ${c.people[p].name} on ${c.kinds[k].name}');
          }
          if (c.isClosed(sol[p])) faults.add('${c.id}: ${c.people[p].name} in water');
        }
        for (final k in c.climb) {
          if (waterKinds.contains(c.kinds[k].name)) {
            faults.add('${c.id}: climb has ${c.kinds[k].name}');
          }
        }
        for (var k = 0; k < c.kinds.length; k++) {
          if (waterKinds.contains(c.kinds[k].name) && c.canBeOnKind(k)) {
            faults.add('${c.id}: ${c.kinds[k].name} open to cats');
          }
          if (c.kinds[k].name == 'bathtub') bath++;
        }
      }
    }
    File('$_out/scan_water.md')
      ..createSync(recursive: true)
      ..writeAsStringSync('# water scan\n\ncases with a bathtub kind: $bath\n\n'
          '${faults.isEmpty ? 'no fault' : faults.join('\n')}\n');
    expect(faults, isEmpty);
  });

  for (final language in <Language>[Language.de, Language.fr, Language.it]) {
    test('cats pack read in ${language.code}', () {
      if (explore == null) return;
      final here = speak(language);
      final rules = <String, List<String>>{};
      final clues = <String, List<String>>{};
      final solved = <String, List<String>>{};
      final titles = <String, List<String>>{};
      final uses = <String, List<String>>{};
      final barred = <String, List<String>>{};
      void add(Map<String, List<String>> m, String s, String id) =>
          (m[s] ??= <String>[]).add(id);
      for (final entry in packsFor(Mode.cat).entries) {
        for (final t in entry.value) {
          final c = parseCase(t);
          for (final r in describeRules(c, Mode.cat)) {
            add(rules, plainText(r), c.id);
          }
          for (final clue in <Clue>[...c.clues, ...c.extras]) {
            add(clues, plainText(here.clue(c, clue, Mode.cat)), c.id);
          }
          add(solved, plainText(describeSolved(c, c.solution!, Mode.cat)),
              c.id);
          add(titles, here.caseTitle(c.id, c.title), c.id);
          for (var k = 0; k < c.kinds.length; k++) {
            for (final l in here.objectUseLines(c, k, Mode.cat)) {
              add(uses, plainText(l), c.id);
            }
          }
          for (var a = 0; a < c.areas.length; a++) {
            for (final l in barredHereLines(c, a, Mode.cat)) {
              add(barred, plainText(l), c.id);
            }
          }
        }
      }
      final out = StringBuffer('# Cats pack in ${language.code}\n');
      void section(String name, Map<String, List<String>> m) {
        out.writeln('\n## $name (${m.length} different)\n');
        final keys = m.keys.toList()..sort();
        for (final k in keys) {
          out.writeln('- $k  [${m[k]!.length}x, ${m[k]!.first}]');
        }
      }

      final suspects = <String>[];
      for (final m in <Map<String, List<String>>>[
        rules, clues, solved, titles, uses, barred,
      ]) {
        for (final k in m.keys) {
          if (_english.hasMatch(k)) suspects.add('$k  [${m[k]!.first}]');
        }
      }
      out.writeln('\n## English-looking words (${suspects.length})\n');
      for (final s in suspects) {
        out.writeln('- $s');
      }
      section('rule lines', rules);
      section('object lines', uses);
      section('area notes', barred);
      section('titles', titles);
      section('solved sentences', solved);
      section('statements', clues);
      File('$_out/scan_${language.code}.md')
        ..createSync(recursive: true)
        ..writeAsStringSync(out.toString());
    });
  }
}
