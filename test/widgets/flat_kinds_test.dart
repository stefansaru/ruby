// What casts no shadow (docs/ArtStyle.md 10; owner, 2026-12-14: "The dune
// should have no shadow underneath"): everything lying flat on the floor and
// the mounds of the ground itself, listed.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/board_life.dart';

void main() {
  test('APP-UX-038 the kinds with no shadow: the flat ones and the mounds '
      'of the ground', () {
    expect(flatKinds, <String>{
      'round rug',
      'long rug',
      'mat',
      'picnic blanket',
      'towel',
      'air mattress',
      'ice hole',
      'plank bridge',
      'lane rope',
      'skylight',
      'rock pool',
      'cargo net',
      'footbridge',
      'deck hatch',
      'dune',
      'snow bank',
      'snow pile',
    });
  });
}
