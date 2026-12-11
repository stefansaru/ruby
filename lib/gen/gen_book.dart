/// The printed books (docs/features/Books.md): which cases each holds.
///
/// A book has its own cases, with seeds no pack uses, so a book is not a
/// copy of what the app gives away. A chapter is one place; a book goes
/// from the easiest level to the hardest, chapter by chapter.
library;

import '../data/cats.dart';
import '../data/christmas.dart';
import '../data/settings.dart';
import '../engine/model.dart' show drawnLostThings, lostThings;
import '../engine/story.dart' show catFinds;
import 'gen_config.dart';

/// The books: the id is the story it is told as.
const List<String> books = <String>['detective', 'cat', 'christmas'];

/// One case of a chapter: its level and shape. No book case has a liar or
/// the no-touching rule since 2026-12-09 (owner: a book goes up to Hard).
class _Slot {
  const _Slot(this.tier, this.side, {this.traits = false});
  final Tier tier;
  final int side;
  final bool traits;
}

/// The ten cases of chapter [chapter] (from 0) of a book of twelve chapters,
/// in the order they are played: the progression the owner ruled on
/// 2026-12-09 (`output/concepts/progression/proposal_2026-12-09.md`, version
/// 2, after ChatGPT's and Gemini's reviews; owner: "for each of the twelve
/// places an increase in complexity ... like on a gauss bell, more of the
/// easy levels, and less of the hard levels"). Across the book 6 Very easy,
/// 47 Easy, 44 Normal and 23 Hard; the top is Hard (owner: no Expert, so
/// no liar, no no-touching, no 9x9 in a book). The rules the table keeps:
/// a grid size appears first at the level below (6x6 on Easy before
/// Normal, 7x7 on Normal before Hard, 8x8 on Hard after three 7x7 Hards);
/// 5x5 retires after chapter 3; every chapter opens below Normal, from
/// chapter 4 with two or more 6x6 Easy cases; the first two Hard cases
/// (chapters 4 and 5) have no looks, so counting and subsets arrive alone,
/// and the looks (GEN-042: glasses, hats, at Christmas the cast) arrive in
/// chapter 6 on a known level. Until 2026-12-09 a chapter had five cases and
/// a book went up to Expert (docs/History.md).
List<_Slot> _everyday(int chapter) {
  const t = Tier.tutorial;
  const e = Tier.easy;
  const n = Tier.normal;
  const h = Tier.hard;
  _Slot hard(int side, {bool looks = true}) => _Slot(h, side, traits: looks);
  switch (chapter) {
    case 0:
      return const <_Slot>[
        _Slot(t, 4), _Slot(t, 4), _Slot(t, 4), _Slot(t, 4), //
        _Slot(e, 5), _Slot(e, 5), _Slot(e, 6), _Slot(e, 6),
        _Slot(n, 6), _Slot(n, 6),
      ];
    case 1:
      return const <_Slot>[
        _Slot(t, 4), _Slot(t, 4), //
        _Slot(e, 5), _Slot(e, 5), _Slot(e, 5), _Slot(e, 6), _Slot(e, 6),
        _Slot(e, 6),
        _Slot(n, 6), _Slot(n, 6),
      ];
    case 2:
      return const <_Slot>[
        _Slot(e, 5), _Slot(e, 5), _Slot(e, 6), _Slot(e, 6), _Slot(e, 6), //
        _Slot(e, 6),
        _Slot(n, 6), _Slot(n, 6), _Slot(n, 7), _Slot(n, 7),
      ];
    case 3:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6),
        const _Slot(n, 6), const _Slot(n, 6), const _Slot(n, 7),
        hard(7, looks: false),
      ];
    case 4:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(e, 6), const _Slot(e, 6),
        const _Slot(n, 6), const _Slot(n, 7), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7, looks: false),
      ];
    case 5:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(e, 6),
        const _Slot(n, 6), const _Slot(n, 6), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7), hard(7),
      ];
    case 6:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(e, 6),
        const _Slot(n, 6), const _Slot(n, 6), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7), hard(8),
      ];
    case 7:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(n, 6), const _Slot(n, 7), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7), hard(7), hard(8),
      ];
    case 8:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(n, 6), const _Slot(n, 7), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7), hard(8), hard(8),
      ];
    case 9:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(n, 7), const _Slot(n, 7), const _Slot(n, 7),
        const _Slot(n, 7), const _Slot(n, 7),
        hard(7), hard(8), hard(8),
      ];
    case 10:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(n, 7), const _Slot(n, 7), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7), hard(7), hard(8), hard(8),
      ];
    case 11:
      return <_Slot>[
        const _Slot(e, 6), const _Slot(e, 6), //
        const _Slot(n, 7), const _Slot(n, 7), const _Slot(n, 7),
        const _Slot(n, 7),
        hard(7), hard(8), hard(8), hard(8),
      ];
  }
  throw RangeError.range(chapter, 0, bookChapters - 1, 'chapter');
}

/// How many cases every book has: ten a chapter (owner, 2026-12-09: "In
/// total let's do 120 levels, 10 per location"; five a chapter, 60, until
/// then).
const int bookCases = 120;

/// How many chapters every book has.
const int bookChapters = 12;

/// The place of every chapter of [book], in chapter order. The cat book
/// visits the cats' twelve places (`catSettings`) in the order the Cats
/// pack gives them turns (owner, 2026-12-03, TODO 215). The Christmas book has the same twelve chapters and
/// levels as the detective book (owner, 2026-12-01: "Match the detective
/// book"); since 2026-12-02 it has twelve places (GEN-061), one a
/// chapter.
///
/// The Vintage places take their bases' chapters (owner, 2026-12-11, by
/// multiple choice: "Replace three chapters"): the books keep twelve
/// chapters, and the Train, the Ship and the Hotel step out for the Steam
/// Train, the Ocean Liner and the Grand Hotel in the Detective book. The
/// Cats book keeps its own twelve: no Vintage place is a Cats place (owner,
/// the same day: "We shouldn't have cats neither in the Ocean Liner, nor
/// the train, nor the hotel"). A chapter's slots keep their ids, and so
/// their codes (GEN-082): a code names its slot, whatever the slot's place.
List<SettingDef> bookSettings(String book) {
  switch (book) {
    case 'detective':
      return _withTwins(todaySettings);
    // The cats' own places, as the Cats pack has them (owner, 2026-12-03,
    // TODO 215; GEN-061): until then the cat book went round the Detective
    // places in another order.
    case 'cat':
      return catSettings;
    case 'christmas':
      return <SettingDef>[
        for (var i = 0; i < bookChapters; i++)
          christmasSettings[i % christmasSettings.length],
      ];
  }
  throw ArgumentError.value(book, 'book', 'one of ${books.join(', ')}');
}

/// [places] with each place that has a Vintage twin ([vintageTwins]) in
/// its twin's stead, in the same order.
List<SettingDef> _withTwins(List<SettingDef> places) => <SettingDef>[
  for (final s in places)
    if (vintageTwins[s.id] case final String twin)
      vintagePlaces.firstWhere((SettingDef v) => v.id == twin)
    else
      s,
];

/// Every slot of [book], in the generator's order (the order played, chapter
/// by chapter; the printed page order may move a one-page case before a
/// spread, TODO 279 and 289). Ids are `book-<book>-<chapter>-<n>`, where n is
/// the case's number in the whole book (1 to [bookCases]), not in its
/// chapter: `findOf` takes a case's find from the id's last number, so the
/// book has all ten finds of its mode in equal turn, twelve times each (six
/// while a book had 60; owner, 2026-12-02: "All things in equal turn").
/// Numbered within the chapter a book had only five of them.
List<GenConfig> bookCampaign(String book) {
  final places = bookSettings(book);
  final b = books.indexOf(book);
  final out = <GenConfig>[];
  for (var ch = 0; ch < places.length; ch++) {
    final slots = _everyday(ch);
    for (var i = 0; i < slots.length; i++) {
      final s = slots[i];
      final n = out.length;
      out.add(
        GenConfig(
          id:
              'book-$book-${'${ch + 1}'.padLeft(2, '0')}-'
              '${'${n + 1}'.padLeft(2, '0')}',
          tier: s.tier,
          setting: places[ch].id,
          grids: <(int, int)>[(s.side, s.side)],
          // No pack seed is this large (the packs stay below 1.4 million).
          seed: 5000000 + b * 1000000 + n * 7919,
          // The title names the find with an adjective that fits it
          // (GEN-033): each find six times, under six adjectives.
          titleIndex: book == 'christmas'
              ? n ~/ drawnLostThings
              : n ~/ catFinds.length,
          find: book == 'cat' ? catFinds[n % catFinds.length].name : null,
          traits: s.traits,
          lost: book == 'christmas'
              // The things with drawings, each once under one adjective:
              // no two cases of the book share a title.
              ? lostThings[n % drawnLostThings]
              : null,
        ),
      );
    }
  }
  return out;
}
