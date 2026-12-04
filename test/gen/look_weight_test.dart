// GEN-042 as amended on 2026-12-04 (owner: "Keep 15, fix the generator"):
// at Christmas, from Hard on, a statement that counts a look is drawn twice
// as often. `countsLook` says which statements those are; the share in the
// packs is held by test/data/christmas_test.dart.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_clues.dart';

void main() {
  test('GEN-042 a statement counts a look when it counts people with or '
      'without a hat, glasses or a scarf, and no other', () {
    expect(countsLook(const Others(0, Selector.trait('hat'), 1)), isTrue);
    expect(
      countsLook(const Others(0, Selector.trait('scarf', negate: true), 0)),
      isTrue,
    );
    expect(
      countsLook(const Group(Selector.trait('glasses'), InArea(<int>{0}))),
      isTrue,
    );
    expect(countsLook(const Others(0, Selector.any(), 2)), isFalse);
    expect(
      countsLook(const Others(0, Selector.gender(Gender.male), 1)),
      isFalse,
    );
    expect(countsLook(const Is(0, InArea(<int>{1}))), isFalse);
  });
}
