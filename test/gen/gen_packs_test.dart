// GEN-085: the printed books' cases stand among the game's cases of their
// level (owner, 2026-12-09: "We should include all the book levels in the
// app", ruled "Inside the 200 of their level").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';

FrozenBookCase _frozen(String id, String tier, [String? text]) =>
    FrozenBookCase(
      number: int.parse(id.split('-').last),
      id: id,
      tier: tier,
      size: '4x4',
      sha256: id,
      text: text ?? 'case $id\ntitle T\n',
    );

void main() {
  test("GEN-085 frozenFor gives the book cases of the pack's story and "
      'level, each once', () {
    expect(packMode('easy'), 'detective');
    expect(packMode(catPack), 'cat');
    expect(packMode(christmasPack), 'christmas');
    for (final name in <String>[
      for (final t in Tier.values) t.name,
      catPack,
      christmasPack,
    ]) {
      final got = frozenFor(name);
      final hashes = <String>{for (final c in got) c.sha256};
      expect(hashes, hasLength(got.length), reason: '$name: a case twice');
      for (final c in got) {
        final edition = bookEditions.firstWhere(
          (BookEdition e) => e.cases.contains(c),
        );
        expect(edition.mode, packMode(name), reason: c.id);
        if (Tier.values.any((Tier t) => t.name == name)) {
          expect(c.tier, name, reason: c.id);
        }
      }
    }
    // Every frozen case of the three stories is in exactly one pack.
    final all = <String>{
      for (final e in bookEditions)
        for (final c in e.cases) c.sha256,
    };
    final placed = <String>[
      for (final name in <String>[
        for (final t in Tier.values) t.name,
        catPack,
        christmasPack,
      ])
        for (final c in frozenFor(name)) c.sha256,
    ];
    expect(placed.toSet(), all);
    expect(placed, hasLength(all.length));
  });

  test("GEN-085 layOut spreads a level's book cases evenly through its run, "
      "in the books' order, keeping the pack's length", () {
    final slots = campaign(Tier.easy);
    expect(slots, hasLength(200));
    final frozen = <FrozenBookCase>[
      for (var n = 1; n <= 47; n++) _frozen('book-detective-01-$n', 'easy'),
    ];
    // A book case of a level these slots do not have is never dropped
    // quietly: the pack would lack a book case (GEN-085).
    expect(
      () => layOut(slots, <FrozenBookCase>[
        ...frozen,
        _frozen('book-detective-12-120', 'hard'),
      ]),
      throwsStateError,
    );
    final out = layOut(slots, frozen);
    expect(out, hasLength(200));
    final books = <int>[
      for (var i = 0; i < out.length; i++)
        if (out[i].frozen != null) i,
    ];
    expect(books, hasLength(47));
    expect(
      <String>[for (final i in books) out[i].frozen!.id],
      <String>[for (var n = 1; n <= 47; n++) 'book-detective-01-$n'],
    );
    // Evenly spread: every gap between two book cases is 3 to 5 slots.
    for (var k = 1; k < books.length; k++) {
      expect(books[k] - books[k - 1], inInclusiveRange(3, 5));
    }
    expect(books.first, lessThan(5));
    expect(books.last, greaterThan(195));
    // The generator's slots keep their order; the ones under a book case
    // are left out, their ids leaving gaps.
    final kept = <GenConfig>[
      for (final e in out)
        if (e.slot != null) e.slot!,
    ];
    expect(kept, hasLength(153));
    var last = -1;
    for (final cfg in kept) {
      final at = slots.indexOf(cfg);
      expect(at, greaterThan(last));
      last = at;
    }
    // Nothing of another level: an empty run places nothing and complains
    // of nothing.
    expect(layOut(slots, const <FrozenBookCase>[]), hasLength(200));
    expect(
      layOut(slots, const <FrozenBookCase>[]).every((PackEntry e) => e.slot != null),
      isTrue,
    );
  });

  test('GEN-085 layOut refuses more book cases than a level has slots', () {
    final slots = campaign(Tier.tutorial).take(5).toList();
    final frozen = <FrozenBookCase>[
      for (var n = 1; n <= 6; n++) _frozen('book-detective-01-$n', 'tutorial'),
    ];
    expect(() => layOut(slots, frozen), throwsStateError);
  });

  test('GEN-085 renderLaidOutPack writes a frozen case as it is, byte for '
      'byte, and a made case as written', () {
    final slots = campaign(Tier.tutorial).take(3).toList();
    const frozenText = 'case book-detective-01-01\ntitle The Lost Ruby in the X\n';
    final entries = <PackEntry>[
      PackEntry.slot(slots[0]),
      PackEntry.frozen(_frozen('book-detective-01-01', 'tutorial', frozenText)),
      PackEntry.slot(slots[2]),
    ];
    final text = renderLaidOutPack('tutorial', entries, <GenConfig, String>{
      slots[0]: 'case tutorial-001\n',
      slots[2]: 'case tutorial-003\n',
    });
    expect(text, contains('const List<String> tutorialCases = <String>['));
    expect(text, contains("  '''\n$frozenText''',"));
    expect(text, contains("  '''\ncase tutorial-001\n''',"));
    expect(text, contains('GEN-085'));
    expect(
      text.indexOf('tutorial-001'),
      lessThan(text.indexOf('book-detective-01-01')),
    );
    expect(
      text.indexOf('book-detective-01-01'),
      lessThan(text.indexOf('tutorial-003')),
    );
  });
}
