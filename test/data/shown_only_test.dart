// GEN-065: every case is one puzzle with only the statements on its
// cards. Over every case of the eight packs, the lessons and the books
// (output/book/cases, when they have been made): one answer and a logic
// solve without the extras, and every hint along a whole play-through the
// same with the extras taken away, its walk citing only shown statements
// and rules.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart' show noTouchRule, silentRule;
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/lessons/lessons.dart';

/// Every case with the tier it is held to and the mode it is told in.
List<(String, Tier, Mode)> everyCase() {
  final out = <(String, Tier, Mode)>[];
  for (final tier in Tier.values) {
    for (final t in casePacks[tier.name]!) {
      out.add((t, tier, Mode.detective));
    }
  }
  final xmas = christmasCampaign();
  for (var i = 0; i < christmasPackCases.length; i++) {
    out.add((christmasPackCases[i], xmas[i].tier, Mode.christmas));
  }
  final cats = catCampaign();
  for (var i = 0; i < catPackCases.length; i++) {
    out.add((catPackCases[i], cats[i].tier, Mode.cat));
  }
  return out;
}

/// The cases of the books, when `tool/make_book_cases.dart` has made them
/// (output/ is not in git), each with its slot's tier.
List<(String, Tier, Mode)> bookCases() {
  final out = <(String, Tier, Mode)>[];
  for (final book in books) {
    final file = File('output/book/cases/$book.txt');
    if (!file.existsSync()) continue;
    final slots = bookCampaign(book);
    final texts = file
        .readAsStringSync()
        .split('\n====\n')
        .where((String t) => t.trim().isNotEmpty)
        .toList();
    final mode = Mode.values.firstWhere((Mode m) => m.name == book);
    for (final t in texts) {
      final id = t.trimLeft().split('\n').first.substring(5).trim();
      final slot = slots.firstWhere((GenConfig s) => s.id == id);
      out.add((t, slot.tier, mode));
    }
  }
  return out;
}

String _walkKey(HintWalk w) => <String>[
  '${w.person} ${w.cell} ${w.wrong} ${w.closing}',
  for (final s in w.steps) '${s.clue} ${s.removed.toList()..sort()} ${s.text}',
].join('\n');

/// Null when every hint of a play-through of [c], from the empty board to
/// the full one, placing each hinted person where the hint says, is the
/// same with [c]'s extras taken away, and every step of its walk cites a
/// shown statement or a rule (GEN-065); otherwise what is wrong.
String? hintsFault(CaseDef c, Mode mode, {bool whole = true}) {
  final bare = c.copyWith(extras: const <Clue>[]);
  final full = CaseSession(c);
  final less = CaseSession(bare);
  for (var guard = 0; guard <= c.people.length; guard++) {
    final h = full.hint();
    final g = less.hint();
    if (h == null || g == null) {
      return h == g ? null : 'a hint with the extras and none without';
    }
    // The same hint: person, square and the solver's steps it is told
    // from. A walk is made from these, the case and the board alone
    // (hint_story.dart reads no extra), so on the first board the two
    // walks are compared whole, and after it the steps.
    if (h.person != g.person ||
        h.cell != g.cell ||
        h.wrong != g.wrong ||
        stepsKey(h.steps) != stepsKey(g.steps)) {
      return 'the hint for ${c.people[h.person].name} changes without the '
          'extras';
    }
    final walk = hintWalk(c, full.pos, h, mode: mode);
    if (guard == 0 &&
        _walkKey(walk) != _walkKey(hintWalk(bare, less.pos, g, mode: mode))) {
      return 'the walk for ${c.people[h.person].name} changes without the '
          'extras';
    }
    for (final s in walk.steps) {
      final cited = s.clue;
      if (cited == null || cited == silentRule || cited == noTouchRule) {
        continue;
      }
      // A rule that keeps people out of areas (GEN-071) is shown too.
      if (barredOfIndex(cited) >= 0 && barredOfIndex(cited) < c.barred.length) {
        continue;
      }
      if (cited < 0 || cited >= c.clues.length) {
        return 'a step of the hint for ${c.people[h.person].name} cites '
            'no shown statement';
      }
    }
    if (h.wrong) return 'a hint calls a placement of the hints wrong';
    if (!whole) return null;
    full.place(h.person, h.cell);
    less.place(g.person, g.cell);
  }
  return 'the hints never finish the case';
}

void main() {
  final cases = everyCase();

  test('GEN-065 there are 3600 cases in the packs (1800 until 2026-12-09)', () {
    expect(cases, hasLength(3600));
  });

  // One answer and a logic solve with only the shown statements, the same
  // as with the extras: `shownOnlyFault`, part of `checkShipped`, which
  // test/data/packs_test.dart and christmas_test.dart run over every case
  // of every pack (their tests cite GEN-065).
  test('GEN-065 the honest check refuses a case whose answer needs an '
      'extra', () {
    final c = parseCase(casePacks['easy']!.first);
    expect(shownOnlyFault(c, Tier.easy), isNull);
    // Take away the statements, keep the extras: no longer one answer.
    final thin = c.copyWith(clues: <Clue>[c.clues.first]);
    expect(shownOnlyFault(thin, Tier.easy), contains('answers'));
  });

  test('GEN-065 the first hint of every case of every pack, and every hint '
      'of a play-through of every seventh and of every lesson, is the same '
      'without the extras and cites only shown statements', () {
    // Every walk of every case, from many boards, is checked by the
    // campaign sweep (test/explore/campaign, RUBY_CAMPAIGN): here a share
    // that the suite runs in minutes, as GEN-052 does.
    final bad = <String>[];
    for (final (i, (text, _, mode)) in cases.indexed) {
      final c = parseCase(text);
      final fault = hintsFault(c, mode, whole: i % 7 == 0);
      if (fault != null) bad.add('${c.id}: $fault');
    }
    for (final l in lessons) {
      final c = parseCase(l.text);
      final fault = hintsFault(c, Mode.detective);
      if (fault != null) bad.add('${c.id}: $fault');
    }
    expect(bad, isEmpty);
  }, timeout: const Timeout(Duration(minutes: 30)));

  test('GEN-065 every case of the books, when made, is as sound', () {
    final bad = <String>[];
    final made = bookCases();
    final files = books
        .where((String b) => File('output/book/cases/$b.txt').existsSync())
        .length;
    expect(made, hasLength(files * bookCampaign(books.first).length));
    for (final (text, tier, mode) in made) {
      final c = parseCase(text);
      final fault =
          checkShipped(text, tier) ??
          shownOnlyFault(c, tier) ??
          hintsFault(c, mode);
      if (fault != null) bad.add('${c.id}: $fault');
    }
    expect(bad, isEmpty);
  }, timeout: const Timeout(Duration(minutes: 10)));

  test('GEN-065 the case of problem 57 has one answer without its extras, '
      'and the hint that placed Eli rests on a statement on a card', () {
    // normal-001 of the packs of 2026-12-02, "Fotoliul curios".
    const text = '''
case normal-001
title The Curious Armchair
setting home
area A Living Room
area B Bedroom
area C Bathroom
area D Hall
area E Garage
kind f sit corner sofa
kind r sit round rug
kind b sit bed
kind z block bathtub
kind p block plant
kind a sit car
grid Home 6 6
Bb2 B.. B.. A.. A.. Af1
Bb2 A.. A.. A.. Af1 Af1
E.. E.. A.. A.. Ar. A..
E.. E.. C.. C.. D.. C..
Ea4 Ea4 C.. C.. Dp. C..
C.. C.. C.. Cz3 Cz3 C..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Vince m
clue A is beside a
clue B only beside r
clue C only beside b
clue D is line col f
clue E is row 3
extra B is not border
extra D is in C
extra D is areacorner
extra E is in A
extra E is line row r
solution A=1:4:1 B=1:2:5 C=1:1:2 D=1:6:6 E=1:3:3 V=1:5:4
''';
    final c = parseCase(text);
    expect(shownOnlyFault(c, Tier.normal), isNull);
    // The board of the picture: Anna, Bea, Cora and Dan placed.
    final s = CaseSession(c);
    for (final p in <int>[0, 1, 2, 3]) {
      s.place(p, c.solution![p]);
    }
    final h = s.hint()!;
    expect(c.people[h.person].name, 'Eli');
    expect(c.cellLabel(h.cell), 'C3');
    final walk = hintWalk(c, s.pos, h);
    // The statement that leaves Eli one square is Bea's, on her card.
    expect(walk.steps.map((WalkStep w) => w.clue), contains(1));
    expect(c.clues[1], isA<OnlyOne>());
    expect(hintsFault(c, Mode.detective), isNull);
  });
}
