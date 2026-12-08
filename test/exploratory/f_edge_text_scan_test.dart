// Exploratory campaign of 2026-12-08, agent F (edge cases): a machine scan
// of the edge cases in every language. For the Very hard cases, the
// two-grid cases, the liar cases and the cases with a statement about
// everyone, of all three modes, in all ten languages: every statement,
// rule, solved line, wrong-square reason and the walks of two hints
// (from the empty board, and about a wrong placement) are said and
// scanned for leftover marks, double spaces, stray English and the like;
// every wrong-square reason is checked true; every area tab of every
// case is laid out at phone size and counted when it is cut or turned.
// Only when RUBY_EXPLORE is set:
//
//   RUBY_EXPLORE=1 flutter test test/exploratory/f_edge_text_scan_test.dart
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/engine/wrong_square.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import '../support/languages.dart';

const String outDir =
    'C:/Users/stefa/github/ruby/output/explore_campaign/F/scan';

final RegExp _english = RegExp(
  r'\b(the|and|row|column|square|squares|with|statement|wrong|nobody|'
  r'everyone|area|lost|found|alone|beside|between|left|right)\b',
);
final RegExp _twice = RegExp(r'\b(\p{L}+) \1\b', unicode: true);

void main() {
  tearDown(dropTestWordings);
  final on = Platform.environment['RUBY_EXPLORE'] != null;

  testWidgets('F edge text scan', (WidgetTester tester) async {
    if (!on) return;
    await loadGameFonts(tester);
    Directory(outDir).createSync(recursive: true);
    final findings = StringBuffer();
    final longest = <String, List<(int, String, String)>>{};
    final counts = <String, int>{};
    var said = 0;

    void find(
      String kind,
      Language l,
      String id,
      String text, [
      String d = '',
    ]) {
      counts[kind] = (counts[kind] ?? 0) + 1;
      if (counts[kind]! <= 400) {
        findings.writeln(
          jsonEncode(<String, String>{
            'kind': kind,
            'lang': l.code,
            'case': id,
            'text': text,
            'detail': d,
          }),
        );
      }
    }

    void scan(Language l, String id, String where, String marked) {
      said++;
      final t = plainText(marked);
      final stars = '**'.allMatches(stripLinks(marked)).length;
      if (stars.isOdd) find('odd bold marks', l, id, t, where);
      if (RegExp(r'[{}]|\?form|\bnull\b|Instance of|\$').hasMatch(t)) {
        find('leftover placeholder', l, id, t, where);
      }
      if (t.contains('  ')) find('double space', l, id, t, where);
      if (t != t.trim()) find('space at an end', l, id, t, where);
      if (RegExp(' [.,]').hasMatch(t)) {
        find('space before . or ,', l, id, t, where);
      }
      if (l != Language.fr && RegExp(' [:;!?]').hasMatch(t)) {
        find('space before : ; ! ?', l, id, t, where);
      }
      if (RegExp(r'[^.]\.\.(?!\.)').hasMatch(t)) {
        find('two full stops', l, id, t, where);
      }
      if (RegExp(r'^\p{Ll}', unicode: true).hasMatch(t)) {
        find('starts lower case', l, id, t, where);
      }
      if (RegExp(r'[.!?:] \p{Ll}', unicode: true).hasMatch(t)) {
        find('lower case after a full stop', l, id, t, where);
      }
      final two = _twice.firstMatch(t);
      if (two != null) find('word twice', l, id, t, '$where: ${two[0]}');
      if (!isEnglish(l)) {
        final e = _english.firstMatch(t);
        if (e != null) find('English word', l, id, t, '$where: ${e[0]}');
      }
      final list = longest.putIfAbsent('${l.code} $where', () => []);
      list.add((t.length, id, t));
      if (list.length > 40) {
        list.sort((a, b) => b.$1.compareTo(a.$1));
        list.removeRange(5, list.length);
      }
    }

    // The cases of the slice.
    final chosen = <(Mode, String, CaseDef)>[];
    for (final mode in Mode.values) {
      for (final MapEntry(key: tier, value: texts) in packsFor(mode).entries) {
        for (final text in texts) {
          final c = parseCase(text);
          final everyone = c.clues.any((Clue x) => x.subject == null);
          if (tier == 'huge' || c.grids.length > 1 || c.liar || everyone) {
            chosen.add((mode, tier, c));
          }
        }
      }
    }
    final kinds = <String, int>{};
    for (final (_, tier, c) in chosen) {
      if (tier == 'huge') kinds['huge'] = (kinds['huge'] ?? 0) + 1;
      if (c.grids.length > 1) {
        kinds['two grids'] = (kinds['two grids'] ?? 0) + 1;
      }
      if (c.liar) kinds['liar'] = (kinds['liar'] ?? 0) + 1;
      if (c.clues.any((Clue x) => x.subject == null)) {
        kinds['everyone'] = (kinds['everyone'] ?? 0) + 1;
      }
    }

    var wrongChecked = 0;
    var walks = 0;
    for (final language in Language.values) {
      speak(language);
      for (final (mode, _, c) in chosen) {
        final id = '${mode.name}/${c.id}';
        final answer = c.solution!;
        for (final clue in c.clues) {
          scan(language, id, 'statement', words.clue(c, clue, mode));
        }
        for (final clue in c.extras) {
          scan(language, id, 'extra', words.clue(c, clue, mode));
        }
        for (final r in words.rules(c, mode)) {
          scan(language, id, 'rule', r);
        }
        scan(language, id, 'solved', words.solvedLine(c, answer, mode));
        for (var p = 0; p < c.people.length; p++) {
          final title = words.pieceTitle(c, p, mode);
          if (title.trim().isEmpty) {
            find('empty card title', language, id, '$p');
          }
        }
        for (final a in c.areas) {
          final n = words.name(NameKind.area, a.name, place: c.setting);
          if (!isEnglish(language) && n == a.name && a.name.contains(' ')) {
            find('area name left in English', language, id, n);
          }
        }
        // Wrong-square reasons: the first half of the people placed right,
        // then each other person on up to three wrong squares.
        final n = c.people.length;
        final fixedPeople = <int>[for (var p = 0; p < n ~/ 2; p++) p];
        for (var p = 0; p < n; p++) {
          if (c.people[p].isSilent) continue;
          final wrongs = <int>[
            for (var x = 0; x < c.cells.length; x++)
              if (x != answer[p] && c.canOccupy(x)) x,
          ];
          final picks = <int>[
            if (wrongs.isNotEmpty) wrongs.first,
            if (wrongs.length > 2) wrongs[wrongs.length ~/ 2],
            if (wrongs.length > 1) wrongs.last,
          ];
          for (final at in picks) {
            final pos = List<int>.filled(n, -1);
            for (final q in fixedPeople) {
              if (q != p && answer[q] != at) pos[q] = answer[q];
            }
            // No one else may stand on [at].
            pos[p] = at;
            final why = wrongWhyOf(c, pos, p);
            if (why == null) continue;
            wrongChecked++;
            final fixed = placedRight(c, pos);
            final line = words.wrongSquare(c, p, why, mode);
            scan(language, id, 'wrong square', line);
            final t = plainText(line);
            final me = plainText(words.pieceTitle(c, p, mode));
            switch (why.reason) {
              case WrongReason.statement:
                if (c.clues[why.clue!].subject != p ||
                    !breaks(c, c.clues[why.clue!], p, at, fixed)) {
                  find(
                    'FALSE wrong-square reason (statement)',
                    language,
                    id,
                    t,
                    'person $p at ${c.cellLabel(at)}',
                  );
                }
              case WrongReason.clash:
                final q = why.other!;
                if (!fixed.containsKey(q) ||
                    c.clashOf(at, fixed[q]!) != why.clash) {
                  find(
                    'FALSE wrong-square reason (clash)',
                    language,
                    id,
                    t,
                    'person $p at ${c.cellLabel(at)}',
                  );
                }
                if (why.line != null &&
                    !RegExp('\\b${why.line! + 1}\\b').hasMatch(t)) {
                  find('clash reason without its line number', language, id, t);
                }
                final other = plainText(words.pieceTitle(c, q, mode));
                if (!t.toLowerCase().contains(
                  other.toLowerCase().split(' ').last,
                )) {
                  find(
                    'clash reason does not name the other',
                    language,
                    id,
                    t,
                    other,
                  );
                }
              case WrongReason.walk:
                break;
            }
            if (why.reason != WrongReason.walk &&
                !t.toLowerCase().contains(me.toLowerCase().split(' ').last)) {
              find(
                'wrong-square reason does not name the person',
                language,
                id,
                t,
                me,
              );
            }
          }
        }
        // Two walks: the first hint, and the hint about a wrong placement.
        if (language == Language.enGb ||
            c.grids.length > 1 ||
            c.liar ||
            chosen.indexWhere((e) => e.$3.id == c.id) % 3 == 0) {
          final s = CaseSession(c);
          final h = s.hint();
          if (h != null) {
            final walk = hintWalk(c, s.pos, h, mode: mode);
            walks++;
            for (final step in walk.steps) {
              scan(language, id, 'hint step', step.marked);
            }
            if (walk.closing.isNotEmpty) {
              scan(language, id, 'hint closing', walk.closing);
            }
            final last = walk.steps.last.left;
            if (last.length != 1 || last.first != answer[h.person]) {
              find('hint does not end on the answer', language, id, '');
            }
          }
          final p = c.people.indexWhere((Person x) => !x.isSilent);
          final at = List<int>.generate(
            c.cells.length,
            (i) => i,
          ).firstWhere((int x) => x != answer[p] && c.canOccupy(x));
          final w = CaseSession(c)..place(p, at);
          final hw = w.hint();
          if (hw == null || !hw.wrong) {
            find('no wrong hint for a wrong placement', language, id, '');
          } else {
            final walk = hintWalk(c, w.pos, hw, mode: mode);
            walks++;
            for (final step in walk.steps) {
              scan(language, id, 'wrong hint step', step.marked);
            }
            final why = wrongWhyOf(c, w.pos, p)!;
            if (walk.reason != why.reason) {
              find(
                'card reason and hint reason differ',
                language,
                id,
                plainText(words.wrongSquare(c, p, why, mode)),
                '${why.reason} vs ${walk.reason}',
              );
            }
          }
        }
      }
    }

    // The tabs of the area names, every case of every pack, at the size
    // of a 12x12 grid on a phone of 392 points (the board is the width).
    final tabs = <String, int>{};
    final tabFindings = StringBuffer();
    for (final language in Language.values) {
      speak(language);
      for (final mode in Mode.values) {
        for (final texts in packsFor(mode).values) {
          for (final text in texts) {
            final c = parseCase(text);
            for (var g = 0; g < c.grids.length; g++) {
              final width = c.grids.length > 1 ? 196.0 : 392.0;
              final geo = GridGeometry(c.grids[g], Size(width, width));
              for (final tab in areaTabs(c, geo, tinyFace)) {
                final k = tab.most != null
                    ? 'cut'
                    : tab.turned
                    ? 'turned'
                    : tab.narrow < 100
                    ? 'narrowed'
                    : 'whole';
                tabs['${language.code} $k'] =
                    (tabs['${language.code} $k'] ?? 0) + 1;
                if (k != 'whole') {
                  tabFindings.writeln(
                    jsonEncode(<String, Object>{
                      'lang': language.code,
                      'mode': mode.name,
                      'case': c.id,
                      'grid': '${c.grids[g].rows}x${c.grids[g].cols}',
                      'kind': k,
                      'name': tab.name,
                      'narrow': tab.narrow,
                    }),
                  );
                }
              }
            }
          }
        }
      }
    }
    File('$outDir/tabs.jsonl').writeAsStringSync(tabFindings.toString());

    final summary = StringBuffer()
      ..writeln('cases chosen: ${chosen.length} $kinds')
      ..writeln(
        'texts said: $said; wrong-square reasons checked: '
        '$wrongChecked; walks: $walks',
      )
      ..writeln('findings: $counts')
      ..writeln('tabs: $tabs')
      ..writeln('\n# longest per language and place');
    final keys = longest.keys.toList()..sort();
    for (final k in keys) {
      final list = longest[k]!..sort((a, b) => b.$1.compareTo(a.$1));
      for (final (len, id, t) in list.take(2)) {
        summary.writeln('$k $len $id: $t');
      }
    }
    File('$outDir/summary.txt').writeAsStringSync(summary.toString());
    File('$outDir/findings.jsonl').writeAsStringSync(findings.toString());
  }, timeout: const Timeout(Duration(hours: 2)));
}
