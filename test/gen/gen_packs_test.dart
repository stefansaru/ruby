// GEN-085: the printed books' cases stand among the game's cases of their
// level (owner, 2026-12-09: "We should include all the book levels in the
// app", ruled "Inside the 200 of their level"), made by the generator with
// the packs since 2026-12-11 (owner: "no need to freeze anything").
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';

/// A book slot of [tier], numbered [n].
GenConfig _book(int n, Tier tier) => GenConfig(
  id: 'book-detective-01-$n',
  tier: tier,
  setting: campaign(Tier.easy).first.setting,
  grids: const <(int, int)>[(5, 5)],
  seed: 5000000 + n,
);

void main() {
  test("GEN-085 bookSlotsFor gives the book slots of the pack's story and "
      'level, each once, in the order the book prints them', () {
    expect(packMode('easy'), 'detective');
    expect(packMode(catPack), 'cat');
    expect(packMode(christmasPack), 'christmas');
    final names = <String>[
      for (final t in Tier.values) t.name,
      catPack,
      christmasPack,
    ];
    for (final name in names) {
      final got = bookSlotsFor(name);
      expect(
        got.every((GenConfig c) => c.id.startsWith('book-${packMode(name)}-')),
        isTrue,
        reason: name,
      );
      if (Tier.values.any((Tier t) => t.name == name)) {
        expect(got.every((GenConfig c) => c.tier.name == name), isTrue);
      }
    }
    // Every slot of the three books is in exactly one pack.
    final placed = <String>[
      for (final name in names)
        for (final c in bookSlotsFor(name)) c.id,
    ];
    expect(placed.toSet(), <String>{
      for (final b in books)
        for (final c in bookCampaign(b)) c.id,
    });
    expect(placed, hasLength(360));
    // In the book's own fixed order, the plan's (GEN-085 as amended on
    // 2026-12-18, "Cut the loop"): never the printed numbers.
    for (final b in books) {
      final name = b == 'detective' ? null : b;
      final got = name != null
          ? bookSlotsFor(name)
          : <GenConfig>[for (final t in Tier.values) ...bookSlotsFor(t.name)];
      final plan = <String>[for (final c in bookCampaign(b)) c.id];
      final at = <int>[for (final c in got) plan.indexOf(c.id)];
      if (name != null) {
        expect(at, List<int>.generate(plan.length, (int i) => i), reason: b);
      }
      for (final t in Tier.values) {
        final level = <int>[
          for (final c in got)
            if (c.tier == t) plan.indexOf(c.id),
        ];
        expect(level, List<int>.of(level)..sort(), reason: '$b ${t.name}');
      }
    }
  });

  test('GEN-085 the packs do not depend on the numbering of the books: the '
      'generator reads no printed number, so renumbering a book changes no '
      'pack', () {
    // Owner, 2026-12-18, "Cut the loop": `tool/number_book.dart` writes
    // lib/data/books/book_codes.*, which no file of the generator but the
    // numbering's own (book_codes.dart) may read.
    for (final f in Directory('lib/gen').listSync().whereType<File>()) {
      if (f.path.replaceAll(r'\', '/').endsWith('/book_codes.dart')) continue;
      expect(
        f.readAsStringSync(),
        isNot(contains('data/books/book_codes')),
        reason: f.path,
      );
    }
    final names = <String>[
      for (final t in Tier.values) t.name,
      catPack,
      christmasPack,
    ];
    // Shuffling every printed number would leave every pack's slots where
    // they are: bookSlotsFor is the plan, whatever the codes say.
    for (final name in names) {
      final mode = packMode(name);
      expect(
        <String>[for (final c in bookSlotsFor(name)) c.id],
        <String>[
          for (final c in bookCampaign(mode))
            if (mode != 'detective' || c.tier.name == name) c.id,
        ],
        reason: name,
      );
    }
  });

  test("GEN-085 layOut spreads a level's book slots evenly through its run, "
      "in the books' order, keeping the pack's length", () {
    final slots = campaign(Tier.easy);
    expect(slots, hasLength(200));
    final book = <GenConfig>[for (var n = 1; n <= 47; n++) _book(n, Tier.easy)];
    // A book slot of a level these slots do not have is never dropped
    // quietly: the pack would lack a book case (GEN-085).
    expect(
      () => layOut(slots, <GenConfig>[...book, _book(120, Tier.hard)]),
      throwsStateError,
    );
    final out = layOut(slots, book);
    expect(out, hasLength(200));
    final at = <int>[
      for (var i = 0; i < out.length; i++)
        if (out[i].id.startsWith('book-')) i,
    ];
    expect(at, hasLength(47));
    expect(
      <String>[for (final i in at) out[i].id],
      <String>[for (var n = 1; n <= 47; n++) 'book-detective-01-$n'],
    );
    // Evenly spread: every gap between two book slots is 3 to 5 slots.
    for (var k = 1; k < at.length; k++) {
      expect(at[k] - at[k - 1], inInclusiveRange(3, 5));
    }
    expect(at.first, lessThan(5));
    expect(at.last, greaterThan(195));
    // The pack's own slots keep their order; the ones under a book slot are
    // left out, their ids leaving gaps.
    final kept = <GenConfig>[
      for (final c in out)
        if (!c.id.startsWith('book-')) c,
    ];
    expect(kept, hasLength(153));
    var last = -1;
    for (final cfg in kept) {
      final i = slots.indexOf(cfg);
      expect(i, greaterThan(last));
      last = i;
    }
    // No book slot: the pack as it is.
    expect(layOut(slots, const <GenConfig>[]), slots);
  });

  test('GEN-085 layOut refuses more book slots than a level has slots', () {
    final slots = campaign(Tier.tutorial).take(5).toList();
    expect(
      () => layOut(slots, <GenConfig>[
        for (var n = 1; n <= 6; n++) _book(n, Tier.tutorial),
      ]),
      throwsStateError,
    );
  });

  test('GEN-085 renderLaidOutPack writes every case as written, and the '
      'level of each book case', () {
    final slots = campaign(Tier.tutorial).take(3).toList();
    final book = _book(1, Tier.tutorial);
    final entries = <GenConfig>[slots[0], book, slots[2]];
    final text = renderLaidOutPack('tutorial', entries, <GenConfig, String>{
      slots[0]: 'case tutorial-001\n',
      book: 'case book-detective-01-1\n',
      slots[2]: 'case tutorial-003\n',
    });
    expect(text, contains('const List<String> tutorialCases = <String>['));
    expect(text, contains("  '''\ncase book-detective-01-1\n''',"));
    expect(text, contains("  '''\ncase tutorial-001\n''',"));
    expect(text, contains('GEN-085'));
    expect(
      text,
      contains(
        'const Map<String, String> tutorialBookLevels = <String, String>{\n'
        "  'book-detective-01-1': 'tutorial',\n};",
      ),
    );
    expect(
      text.indexOf('tutorial-001'),
      lessThan(text.indexOf('book-detective-01-1')),
    );
    expect(
      text.indexOf('book-detective-01-1'),
      lessThan(text.indexOf('tutorial-003')),
    );
  });
}
