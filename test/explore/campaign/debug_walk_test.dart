// Prints one hint walk in full, for checking a finding of the campaign
// sweep by hand. Skipped unless RUBY_CAMPAIGN_DEBUG is "case-id;Name@C1 ...".
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';

import 'sweep.dart';

void main() {
  test('print one walk, when RUBY_CAMPAIGN_DEBUG is set', () {
    final ask = Platform.environment['RUBY_CAMPAIGN_DEBUG'];
    if (ask == null) return;
    final parts = ask.split(';');
    final (_, text, mode) = sweepCases().firstWhere(
      (e) => parseCase(e.$2).id == parts[0],
    );
    final c = parseCase(text);
    final s = CaseSession(c);
    for (final put in parts.length > 1 ? parts[1].split(' ') : <String>[]) {
      if (put.isEmpty) continue;
      final [name, at] = put.split('@');
      final p = c.people.indexWhere((Person x) => x.name == name);
      final x = c.cells.indexWhere((Cell y) => c.cellLabel(y.index) == at);
      s.place(p, x);
    }
    String sq(Iterable<int> xs) =>
        [for (final x in xs) c.cellLabel(x)].join(',');
    final h = s.hint()!;
    final walk = hintWalk(c, s.pos, h, mode: mode);
    final b = StringBuffer()
      ..writeln(
        '${c.id} hint for ${c.people[h.person].name} -> ${c.cellLabel(h.cell)}',
      )
      ..writeln(
        'answer: ${[for (var p = 0; p < c.people.length; p++) '${c.people[p].name}@${c.cellLabel(c.solution![p])}'].join(' ')}',
      )
      ..writeln('start: ${sq(walk.start)}');
    for (final (i, st) in walk.steps.indexed) {
      b
        ..writeln(
          '${i + 1}. [${st.cause.name}/${st.technique?.name}] ${st.text}',
        )
        ..writeln('   removed: ${sq(st.removed)}  left: ${sq(st.left)}');
      st.gone.forEach(
        (q, xs) => b.writeln('   gone ${c.people[q].name}: ${sq(xs)}'),
      );
      st.others.forEach(
        (q, xs) => b.writeln('   shown ${c.people[q].name}: ${sq(xs)}'),
      );
    }
    b.writeln('solver steps before the placement:');
    for (final st in h.steps) {
      b.writeln(
        '   ${st.technique.name} p=${st.person == null ? '' : c.people[st.person!].name} clue=${st.clue} removed=${[for (final r in st.removed) '${c.people[r.$1].name}:${c.cellLabel(r.$2)}'].join(' ')}',
      );
    }
    // ignore: avoid_print
    print(b);
  });
}
