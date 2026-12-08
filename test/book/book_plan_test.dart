// The plan of the printed books (lib/gen/gen_book.dart,
// docs/features/Books.md): which cases a book holds, and that every one of
// them can be made by the generator as it is today.
//
// Why the second half: the books keep their cases as text in output/book,
// outside git, and a case made by last week's generator need not parse
// under this week's rules (found on 2026-12-01: "an extra statement is
// false"). This test makes them afresh, so a change that leaves a book
// without one of its cases fails a gate and not a print run.

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart'
    show Mode, catFinds, detectiveFinds, findOf;
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_config.dart';

/// The first case of the easiest pack, under the id [id]: `findOf` reads
/// only the id and the `lost` line.
CaseDef _idOnly(String id) => parseCase(
  casePacks['tutorial']!.first.replaceFirst(
    RegExp(r'^case \S+', multiLine: true),
    'case $id',
  ),
);

void main() {
  test('GEN-061 a book has its chapters and cases in page order, the cat '
      "book in the cats' own places", () {
    expect(books, <String>['detective', 'cat', 'christmas']);
    for (final book in books) {
      final places = bookSettings(book);
      final plan = bookCampaign(book);
      // Every book has the same plan: twelve chapters of five cases, the
      // Christmas book too since 2026-12-01 (owner: "Match the detective
      // book").
      const per = 5;
      expect(places.length, bookChapters, reason: book);
      expect(plan.length, 60, reason: book);
      expect(
        <String>{for (final cfg in plan) cfg.id}.length,
        plan.length,
        reason: '$book: an id twice',
      );
      for (var n = 0; n < plan.length; n++) {
        expect(plan[n].setting, places[n ~/ per].id, reason: plan[n].id);
        expect(plan[n].grids.length, 1, reason: plan[n].id);
      }
      // Never easier than the chapter before it opens.
      for (var ch = 1; ch < places.length; ch++) {
        expect(
          plan[ch * per].tier.index,
          greaterThanOrEqualTo(plan[(ch - 1) * per].tier.index),
          reason: '$book chapter ${ch + 1}',
        );
      }
    }
    expect(bookSettings('detective'), settings);
    // The cat book visits the cats' own places, as the Cats pack does
    // (owner, 2026-12-03, TODO 215; GEN-061).
    expect(bookSettings('cat'), catSettings);
    expect(bookSettings('cat'), hasLength(bookChapters));
    // The Christmas places in turn: twelve since 2026-12-02 (GEN-061).
    for (var ch = 0; ch < bookChapters; ch++) {
      expect(
        bookSettings('christmas')[ch],
        christmasSettings[ch % christmasSettings.length],
      );
    }
    expect(() => bookSettings('dogs'), throwsArgumentError);
  });

  test('GEN-059 a book has all ten finds of its mode in equal turn', () {
    // Owner, 2026-12-02: "All things in equal turn". `findOf` takes the
    // find from the id's last number, which is the case's number in the
    // whole book: numbered within a chapter (1 to 5), a book had only five
    // of the ten (TODO 209). A Christmas case is about its `lost` line.
    for (final book in <String>['detective', 'cat']) {
      final finds = book == 'cat' ? catFinds : detectiveFinds;
      final mode = book == 'cat' ? Mode.cat : Mode.detective;
      final plan = bookCampaign(book);
      final counts = <String, int>{};
      for (var n = 0; n < plan.length; n++) {
        final cfg = plan[n];
        expect(cfg.id, endsWith('-${'${n + 1}'.padLeft(2, '0')}'));
        expect(int.parse(cfg.id.split('-')[2]), n ~/ 5 + 1, reason: cfg.id);
        final find = findOf(_idOnly(cfg.id), mode).name;
        counts[find] = (counts[find] ?? 0) + 1;
      }
      expect(counts.keys.toSet(), <String>{for (final f in finds) f.name});
      expect(counts.values.toSet(), <int>{plan.length ~/ finds.length});
    }
    final lost = <String, int>{};
    for (final cfg in bookCampaign('christmas')) {
      lost[cfg.lost!] = (lost[cfg.lost!] ?? 0) + 1;
    }
    expect(lost.length, drawnLostThings);
    expect(lost.values.toSet(), <int>{60 ~/ drawnLostThings});
  });

  test('a book shares no seed with a pack or with another book', () {
    final packs = <int>{
      for (final tier in Tier.values)
        for (final cfg in campaign(tier)) cfg.seed,
      for (final cfg in christmasCampaign()) cfg.seed,
    };
    final seen = <int>{};
    for (final book in books) {
      for (final cfg in bookCampaign(book)) {
        expect(packs.contains(cfg.seed), isFalse, reason: cfg.id);
        expect(seen.add(cfg.seed), isTrue, reason: cfg.id);
      }
    }
  });

  test('the three books have the same levels and sizes, case for case', () {
    final plans = <List<GenConfig>>[for (final b in books) bookCampaign(b)];
    for (var n = 0; n < plans.first.length; n++) {
      for (final plan in plans) {
        expect(plan[n].tier, plans.first[n].tier, reason: plan[n].id);
        expect(plan[n].grids, plans.first[n].grids, reason: plan[n].id);
        expect(plan[n].traits, plans.first[n].traits, reason: plan[n].id);
        expect(plan[n].liar, plans.first[n].liar, reason: plan[n].id);
        expect(plan[n].noTouch, plans.first[n].noTouch, reason: plan[n].id);
      }
    }
    final tiers = <Tier>{for (final cfg in plans.first) cfg.tier};
    expect(tiers, <Tier>{
      Tier.tutorial,
      Tier.easy,
      Tier.normal,
      Tier.hard,
      Tier.expert,
    });
    // The largest grid a page holds readably, as far as it was looked at.
    final sides = <int>{for (final cfg in plans.first) cfg.grids.single.$1};
    expect(sides.reduce((int a, int b) => a > b ? a : b), 9);
    expect(sides.reduce((int a, int b) => a < b ? a : b), 4);
  });

  test('the Christmas book loses only things that have a drawing', () {
    final drawn = lostThings.take(drawnLostThings).toSet();
    for (final cfg in bookCampaign('christmas')) {
      expect(drawn, contains(cfg.lost), reason: cfg.id);
    }
    for (final book in <String>['detective', 'cat']) {
      for (final cfg in bookCampaign(book)) {
        expect(cfg.lost, isNull, reason: cfg.id);
      }
    }
  });

  test(
    'every case of every book can be made today, and no title comes twice',
    () {
      // The reindeer of the Christmas cast, who wear looks in the book's
      // hard cases like everyone else (owner, 2026-12-01).
      final reindeer = <String>{
        for (final m in christmasCast)
          if (m.what == 'reindeer') m.name,
      };
      var reindeerWithLooks = 0;
      for (final book in books) {
        final titles = <String>{};
        for (final cfg in bookCampaign(book)) {
          final made = generateCase(cfg).result;
          expect(made, isNotNull, reason: '${cfg.id}: no case');
          // Read back as the book reads it: the parser is the validator,
          // and it checks the solution and every extra statement.
          final read = parseCase(writeCase(made!));
          expect(read.id, cfg.id);
          expect(read.setting, cfg.setting, reason: cfg.id);
          expect(read.grids.single.rows, cfg.grids.single.$1, reason: cfg.id);
          expect(read.solution, isNotNull, reason: cfg.id);
          expect(read.liar, cfg.liar, reason: cfg.id);
          expect(read.noTouch, cfg.noTouch, reason: cfg.id);
          // APP-L10N-004: every row and every column holds one piece, the
          // lost thing included, so the rules page may say "one row and
          // one column are left with nobody in them: it is where they
          // cross" (owner, 2026-12-08, the en-US book review).
          final grid = read.grids.single;
          expect(grid.rows, grid.cols, reason: cfg.id);
          expect(read.people, hasLength(grid.rows), reason: cfg.id);
          expect(
            titles.add(read.title),
            isTrue,
            reason: '$book: ${read.title}',
          );
          if (book == 'christmas') {
            reindeerWithLooks += read.people
                .where((p) => reindeer.contains(p.name) && p.traits.isNotEmpty)
                .length;
          }
        }
      }
      expect(reindeer, hasLength(4));
      expect(reindeerWithLooks, greaterThan(0));
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
