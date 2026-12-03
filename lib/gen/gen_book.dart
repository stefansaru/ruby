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

/// One case of a chapter: its level and shape.
class _Slot {
  const _Slot(
    this.tier,
    this.side, {
    this.traits = false,
    this.liar = false,
    this.noTouch = false,
  });
  final Tier tier;
  final int side;
  final bool traits;
  final bool liar;
  final bool noTouch;
}

/// The five cases of chapter [chapter] (from 0) of a book of twelve
/// chapters: two very easy chapters, three easy, three normal, two hard and
/// two expert. The largest grid is nine by nine: on a page a square of it
/// is 0.73 inches wide, and a larger grid was not tried in print. From
/// "hard" on people have looks, at Christmas the cast (GEN-042).
List<_Slot> _everyday(int chapter) {
  if (chapter < 2) {
    return const <_Slot>[
      _Slot(Tier.tutorial, 4),
      _Slot(Tier.tutorial, 4),
      _Slot(Tier.tutorial, 4),
      _Slot(Tier.tutorial, 4),
      _Slot(Tier.easy, 5),
    ];
  }
  if (chapter < 5) {
    return const <_Slot>[
      _Slot(Tier.easy, 5),
      _Slot(Tier.easy, 5),
      _Slot(Tier.easy, 6),
      _Slot(Tier.easy, 6),
      _Slot(Tier.normal, 6),
    ];
  }
  if (chapter < 8) {
    return const <_Slot>[
      _Slot(Tier.normal, 6),
      _Slot(Tier.normal, 6),
      _Slot(Tier.normal, 7),
      _Slot(Tier.normal, 7),
      _Slot(Tier.hard, 7, traits: true),
    ];
  }
  if (chapter < 10) {
    return const <_Slot>[
      _Slot(Tier.hard, 7, traits: true),
      _Slot(Tier.hard, 7, traits: true),
      _Slot(Tier.hard, 8, traits: true),
      _Slot(Tier.hard, 8, traits: true),
      _Slot(Tier.expert, 8, traits: true),
    ];
  }
  return const <_Slot>[
    _Slot(Tier.expert, 8, traits: true),
    _Slot(Tier.expert, 8, noTouch: true),
    _Slot(Tier.expert, 7, liar: true),
    _Slot(Tier.expert, 9, traits: true),
    _Slot(Tier.expert, 9, traits: true),
  ];
}

/// How many chapters every book has.
const int bookChapters = 12;

/// The place of every chapter of [book], in chapter order. The cat book
/// visits the cats' twelve places (`catSettings`) in the order the Cats
/// pack gives them turns (owner, 2026-12-03, TODO 215). The Christmas book has the same twelve chapters and
/// levels as the detective book (owner, 2026-12-01: "Match the detective
/// book"); since 2026-12-02 it has twelve places (GEN-061), one a
/// chapter.
List<SettingDef> bookSettings(String book) {
  switch (book) {
    case 'detective':
      return settings;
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

/// Every slot of [book], in page order. Ids are `book-<book>-<chapter>-<n>`,
/// where n is the case's number in the whole book (1 to 60), not in its
/// chapter: `findOf` takes a case's find from the id's last number, so the
/// book has all ten finds of its mode in equal turn, six times each (owner,
/// 2026-12-02: "All things in equal turn"). Numbered within the chapter
/// (1 to 5) a book had only five of them.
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
          liar: s.liar,
          noTouch: s.noTouch,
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
