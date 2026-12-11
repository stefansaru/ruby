// GEN-085: every case of every printed book is a case of its mode's pack of
// its level (owner, 2026-12-09: "We should include all the book levels in
// the app"), made with the packs since 2026-12-11.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';

void main() {
  test("GEN-085 every book case is in its mode's pack of its level, and the "
      'packs by level sort it right', () {
    var found = 0;
    for (final e in bookEditions) {
      final packs = switch (e.mode) {
        'detective' => casePacks,
        'cat' => catPacks,
        'christmas' => christmasPacks,
        _ => throw StateError(e.mode),
      };
      for (final c in e.cases) {
        final pack = packs[c.tier];
        expect(pack, isNotNull, reason: '${c.id}: no pack ${c.tier}');
        expect(
          pack,
          contains(c.text),
          reason: '${c.id} not in ${e.mode} ${c.tier}',
        );
        found++;
      }
    }
    // 120 a book (owner, 2026-12-09), every slot in a pack.
    expect(found, 360);
    expect(bookLevels, hasLength(360));
  });

  test("GEN-085 a pack holds two hundred a level, the books' cases among "
      'them (owner, 2026-12-09: 200 per difficulty level)', () {
    for (final MapEntry(key: tier, value: pack) in casePacks.entries) {
      expect(pack, hasLength(200), reason: 'detective $tier');
    }
    for (final MapEntry(key: tier, value: pack) in catPacks.entries) {
      expect(pack, hasLength(200), reason: 'cat $tier');
    }
    for (final MapEntry(key: tier, value: pack) in christmasPacks.entries) {
      expect(pack, hasLength(200), reason: 'christmas $tier');
    }
    expect(catPackCases, hasLength(1200));
    expect(christmasPackCases, hasLength(1200));
  });
}
