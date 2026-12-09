// GEN-085: every frozen case of every printed book is in its mode's pack of
// its level, byte for byte (owner, 2026-12-09: "We should include all the
// book levels in the app").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';

void main() {
  test("GEN-085 every frozen book case is in its mode's pack of its level, "
      'as frozen, and the packs by level sort it right', () {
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
        expect(pack, contains(c.text), reason: '${c.id} not in ${e.mode} ${c.tier}');
        found++;
      }
    }
    expect(found, greaterThan(0));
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
