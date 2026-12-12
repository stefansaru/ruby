// GEN-071 as amended on 2026-12-06 (owner, TODO 250 d, ruled "Hint lights
// the rooms"): a hint step that cites a rule of the case lights the rooms
// its line names, the barred ones or, when the line says "only", the open
// ones (docs/features/Hints.md rule 8).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart' show christmasPackCases;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lang/base.dart' show barredLine;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';

/// A small Christmas case in the Cabin: Blitzen, a reindeer, is kept out
/// of the Parlour (A) and the Kitchen (C); the Snowy Yard (B) is open.
String cabin({String barred = 'barred animals B A C'}) =>
    'case christmas-tutorial-001\n'
    'title The Missing Present in the Snowy Yard\n'
    'setting cabin\nlost present\n'
    'area A Parlour\narea B Snowy Yard\narea C Kitchen\n'
    'kind f block fireplace\nkind l block lantern\n'
    'kind j block kitchen worktop\n'
    'grid Cabin 4 4\n'
    'B.. A.. A.. C..\nBl. B.. Af. C..\nB.. Bl. C.. C..\nC.. C.. Cj1 Cj1\n'
    'person B Blitzen m\nperson J Juniper f\nperson M Mrs_Claus f\n'
    'silent ? Present m\n'
    '$barred\n'
    'clue B is row 2\nclue J is in A\nclue M is beside j\n'
    'solution B=1:2:2 J=1:1:3 M=1:3:4 ?=1:4:1\n';

int at(CaseDef c, int row, int col) => c.grids[0].cellAt[row - 1][col - 1];

/// The steps of the walks of [c] that cite one of its rules: from the empty
/// board, and for each person a rule keeps out of somewhere, from that
/// person standing alone on each square the rule bars.
List<WalkStep> ruleSteps(CaseDef c) {
  final out = <WalkStep>[];
  void walk(CaseSession s) {
    final hint = s.hint();
    if (hint == null) return;
    for (final w in hintWalk(c, s.pos, hint, mode: Mode.christmas).steps) {
      final i = w.clue;
      if (i != null && barredOfIndex(i) >= 0) out.add(w);
    }
  }

  walk(CaseSession(c));
  for (final b in c.barred) {
    for (final p in b.people) {
      for (var x = 0; x < c.cells.length; x++) {
        if (!c.canOccupy(x) || !b.areas.contains(c.cells[x].area)) continue;
        final s = CaseSession(c);
        if (s.place(p, x)) walk(s);
      }
    }
  }
  return out;
}

void main() {
  test('GEN-071 a hint step that cites the rule lights the open rooms its '
      '"only" line names', () {
    final c = parseCase(cabin());
    final s = CaseSession(c);
    // Blitzen in the Kitchen, row 2: his own statement holds there, so the
    // rule is what rules the square out.
    s.place(0, at(c, 2, 4));
    final walk = hintWalk(c, s.pos, s.hint()!, mode: Mode.christmas);
    final rule = walk.steps.firstWhere(
      (WalkStep w) => w.clue == barredRuleIndex(0),
    );
    expect(rule.text, 'Reindeer stay only in the Yard.');
    // The Snowy Yard (B, area 1): the room the line names.
    expect(rule.areas, <int>{1});
    expect(barredLine(c, c.barred.single).only, isTrue);
  });

  test('GEN-071 a hint step that cites the rule lights the barred rooms '
      'its line names', () {
    // Blitzen kept out of the Parlour only: the line names the Parlour.
    // No fireplace: the Parlour has a free square in row 2.
    final c = parseCase(
      cabin(barred: 'barred animals B A')
          .replaceFirst('Bl. B.. Af. C..', 'Bl. B.. A.. C..'),
    );
    expect(barredLine(c, c.barred.single).only, isFalse);
    final s = CaseSession(c);
    // Blitzen in the Parlour, row 2: his statement holds there, the rule
    // rules it out.
    expect(s.place(0, at(c, 2, 3)), isTrue);
    final walk = hintWalk(c, s.pos, s.hint()!, mode: Mode.christmas);
    final rule = walk.steps.firstWhere(
      (WalkStep w) => w.clue == barredRuleIndex(0),
    );
    // Owner, 2026-12-12 (the gameplay audit C-21): "never goes".
    expect(rule.text, 'Reindeer never go in the Parlour.');
    expect(rule.areas, <int>{0});
    expect(ruleSteps(c), isNotEmpty);
  });

  test('GEN-071 over the Christmas pack: every step that cites a rule '
      'lights the rooms of its line, in both forms', () {
    var only = 0;
    var listed = 0;
    for (final text in christmasPackCases.take(150)) {
      final c = parseCase(text);
      if (c.barred.isEmpty) continue;
      for (final w in ruleSteps(c)) {
        final line = barredLine(c, c.barred[barredOfIndex(w.clue!)]);
        // Exactly the line's rooms: none it does not name.
        expect(w.areas, line.areas.toSet(), reason: '${c.id} ${w.text}');
        if (line.areas.isEmpty) continue;
        if (line.only) {
          only++;
        } else {
          listed++;
        }
      }
    }
    // ignore: avoid_print
    print('GEN-071 rule steps lit: $only "only" lines, $listed lists');
    expect(only, greaterThan(0));
    expect(listed, greaterThan(0));
  });
}
