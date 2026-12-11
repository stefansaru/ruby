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
      // Every book has the same plan: twelve chapters of ten cases (five
      // until 2026-12-09), the Christmas book too since 2026-12-01 (owner:
      // "Match the detective book").
      const per = 10;
      expect(places.length, bookChapters, reason: book);
      expect(plan.length, bookCases, reason: book);
      expect(bookCases, bookChapters * per);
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
    // Twelve chapters, the Vintage twins in their bases' chapters (owner,
    // 2026-12-11, by multiple choice: "Replace three chapters").
    List<String> ids(List<SettingDef> l) => <String>[for (final s in l) s.id];
    expect(ids(bookSettings('detective')), <String>[
      'home', 'beach', 'forest', 'city', 'farm', 'school', //
      'train_vintage', 'ship_vintage', 'camp', 'hotel_vintage', 'park', //
      'museum', //
    ]);
    // The cat book visits the cats' own places, as the Cats pack does
    // (owner, 2026-12-03, TODO 215; GEN-061); no Vintage place is a Cats
    // place (owner, 2026-12-11: "We shouldn't have cats neither in the Ocean
    // Liner, nor the train, nor the hotel"), so it keeps its own twelve.
    expect(ids(bookSettings('cat')), <String>[
      'home_cat', 'farm_cat', 'park', 'city', 'school', 'ship', //
      'beach', 'flowers', 'paris', 'flats', 'catcafe', 'rooftops', //
    ]);
    for (final book in <String>['detective', 'cat']) {
      expect(bookSettings(book), hasLength(bookChapters), reason: book);
    }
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
        expect(int.parse(cfg.id.split('-')[2]), n ~/ 10 + 1, reason: cfg.id);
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
    expect(lost.values.toSet(), <int>{bookCases ~/ drawnLostThings});
  });

  test('the progression of 2026-12-09: 6 Very easy, 47 Easy, 44 Normal and '
      '23 Hard; a size first at the level below; every chapter opens below '
      'Normal; the first two Hard cases have no looks', () {
    // Owner, 2026-12-09, version 2 of
    // output/concepts/progression/proposal_2026-12-09.md, after ChatGPT's
    // and Gemini's reviews.
    final plan = bookCampaign('detective');
    final counts = <Tier, int>{};
    for (final cfg in plan) {
      counts[cfg.tier] = (counts[cfg.tier] ?? 0) + 1;
    }
    expect(counts, <Tier, int>{
      Tier.tutorial: 6,
      Tier.easy: 47,
      Tier.normal: 44,
      Tier.hard: 23,
    });
    // A grid size is met at a level before it is met at the next: the
    // first 6x6 is Easy, the first 7x7 Normal, the first 8x8 Hard after
    // three 7x7 Hards (principle "one new thing at a time").
    int firstAt(int side, Tier tier) => plan.indexWhere(
      (GenConfig c) => c.grids.single.$1 == side && c.tier == tier,
    );
    expect(firstAt(6, Tier.easy), lessThan(firstAt(6, Tier.normal)));
    expect(firstAt(7, Tier.normal), lessThan(firstAt(7, Tier.hard)));
    expect(
      plan
          .where((GenConfig c) => c.tier == Tier.hard)
          .take(3)
          .every((GenConfig c) => c.grids.single.$1 == 7),
      isTrue,
    );
    // 5x5 retires after chapter 3.
    expect(
      plan.lastIndexWhere((GenConfig c) => c.grids.single.$1 == 5),
      lessThan(30),
    );
    for (var ch = 0; ch < bookChapters; ch++) {
      final chapter = plan.sublist(ch * 10, ch * 10 + 10);
      // Opens below Normal, and never gets easier inside.
      expect(chapter.first.tier.index, lessThan(Tier.normal.index));
      for (var i = 1; i < chapter.length; i++) {
        expect(
          chapter[i].tier.index,
          greaterThanOrEqualTo(chapter[i - 1].tier.index),
          reason: chapter[i].id,
        );
      }
    }
    // The Hard cases of chapters 4 and 5 have no looks; every later one has.
    for (final cfg in plan.where((GenConfig c) => c.tier == Tier.hard)) {
      final chapter = int.parse(cfg.id.split('-')[2]);
      expect(cfg.traits, chapter >= 6, reason: cfg.id);
    }
    // No Expert in a book (owner: the top is Hard).
    for (final cfg in plan) {
      expect(cfg.liar, isFalse, reason: cfg.id);
      expect(cfg.noTouch, isFalse, reason: cfg.id);
    }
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
    // Up to Hard since 2026-12-09 (owner); Expert until then.
    expect(tiers, <Tier>{Tier.tutorial, Tier.easy, Tier.normal, Tier.hard});
    // The largest grid of a book: 8x8 since 2026-12-09 (9x9 until then).
    final sides = <int>{for (final cfg in plans.first) cfg.grids.single.$1};
    expect(sides.reduce((int a, int b) => a > b ? a : b), 8);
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
