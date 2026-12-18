// The printed books' cases are frozen (GEN-108; owner, 2026-12-18, by
// multiple choice, "Codes and cases"): each book code keeps its case, and
// the 360 book cases stay as they are through every later regeneration, so
// a printed book always matches the app.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/books/frozen_cases.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';

List<String> get _allPacks => <String>[
  for (final pack in casePacks.values) ...pack,
  ...christmasPackCases,
  ...catPackCases,
];

void main() {
  test('GEN-108 every slot of the three books has a frozen case, 360 in '
      'all, and its pack holds it verbatim', () {
    final slots = <String>[
      for (final b in books)
        for (final c in bookCampaign(b)) c.id,
    ];
    expect(slots, hasLength(360));
    expect(frozenBookCases.keys.toSet(), slots.toSet());
    final byId = <String, String>{for (final t in _allPacks) caseIdOf(t): t};
    for (final id in slots) {
      expect(byId[id], frozenBookCases[id], reason: id);
    }
  });

  test('GEN-108 every book code opens its frozen case, and every printed '
      'case is its frozen text', () {
    for (final e in bookCodeEntries) {
      expect(frozenBookCases, contains(e.id), reason: e.code);
    }
    var printed = 0;
    for (final edition in bookEditions) {
      for (final c in edition.cases) {
        expect(c.text, frozenBookCases[c.id], reason: c.id);
        printed++;
      }
    }
    expect(printed, 360);
  });

  test('GEN-108 a regeneration carries a frozen case verbatim and makes only '
      'the slots with none', () {
    String made(GenConfig c) => 'made ${c.id}';
    for (final name in <String>[
      for (final t in Tier.values) t.name,
      catPack,
      christmasPack,
    ]) {
      for (final cfg in bookSlotsFor(name)) {
        expect(isFrozen(cfg), isTrue, reason: cfg.id);
        expect(slotText(cfg, made), frozenBookCases[cfg.id]);
      }
    }
    final own = campaign(Tier.easy).first;
    expect(isFrozen(own), isFalse);
    expect(slotText(own, made), 'made ${own.id}');
  });

  test('GEN-108 the freeze is what tool/freeze_books.dart writes from the '
      'packs, and every frozen case passes the honest check', () {
    final onDisk = File(
      'lib/data/books/frozen_cases.dart',
    ).readAsStringSync().replaceAll('\r\n', '\n');
    final day = RegExp(
      r'frozen on (\d{4}-\d{2}-\d{2})',
    ).firstMatch(onDisk)!.group(1)!;
    expect(renderFrozenBooks(_allPacks, day: day), onDisk);
    final tierOf = <String, String>{
      for (final b in books)
        for (final c in bookCampaign(b)) c.id: c.tier.name,
    };
    for (final e in frozenBookCases.entries) {
      final tier = Tier.values.byName(tierOf[e.key]!);
      expect(checkShipped(e.value, tier), isNull, reason: e.key);
    }
  });
}
