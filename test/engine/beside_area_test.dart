// "Beside" counts its own area only, and the wording says so where it
// matters (GEN-106; owner, 2026-12-14 00:26, input/beside_same_area.png:
// "Why is 'beside the plank bridge' not valid on the Path?").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/en/en_gb.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart' show lessonSquare;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';

import 'objects_test.dart' show farm;

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  // The farm with its tractor and bed taken for a plank bridge and a
  // footbridge: since 2026-12-15 only a crossing says its area (owner,
  // input/46.jpeg).
  final c = parseCase(
    farm
        .replaceAll('kind a sit tractor', 'kind a sit plank bridge')
        .replaceAll('kind b sit bed', 'kind b sit footbridge'),
  );
  int at(String square) => lessonSquare(c, square);
  int kind(String name) => c.kinds.indexWhere((ObjectKind k) => k.name == name);
  const en = WordingEnGb();
  final tractor = kind('plank bridge');
  final stool = kind('stool');
  final adam = c.people.indexWhere((Person p) => p.name == 'Adam');

  test('GEN-106 an object that borders another area one can stand in needs '
      'its area said; one that does not, not', () {
    // The tractor on A3 and A4 (Yard) has A2 of the House above it.
    expect(besideCrossesAreas(c, tractor), isTrue);
    // The bed on B1 and B2 (House) has B3 of the Yard below it.
    expect(besideCrossesAreas(c, kind('footbridge')), isTrue);
    // The stool on C1 has only House squares round it.
    expect(besideCrossesAreas(c, stool), isFalse);
  });

  test('GEN-106 the squares across the border are named by their area', () {
    // A2 (House) is next to the tractor on A3 (Yard) and beside none.
    expect(besideOtherAreas(c, tractor, <int>[at('A2')]), <int>[
      c.cells[at('A2')].area,
    ]);
    // B3 (Yard) is beside the tractor in its own area: not named.
    expect(besideOtherAreas(c, tractor, <int>[at('B3')]), isEmpty);
    // The tractor's own square is on it, not beside it: said elsewhere.
    expect(besideOtherAreas(c, tractor, <int>[at('A3')]), isEmpty);
  });

  test('GEN-106 a statement says ", in the same area as" only where it '
      'matters', () {
    final beside = plain(
      en.clue(c, Is(adam, BesideKind(tractor)), Mode.detective),
    );
    expect(
      beside,
      endsWith('beside a plank bridge, in the same area as the plank bridge.'),
    );
    final not = plain(
      en.clue(c, Is(adam, Not(BesideKind(tractor))), Mode.detective),
    );
    expect(not, endsWith(', in the same area as the plank bridge.'));
    final sides = plain(
      en.clue(c, Is(adam, BesideKind(tractor, exactly: 1)), Mode.detective),
    );
    expect(sides, contains('on exactly 1 side, in the same area as the'));
    final stoolSaid = plain(
      en.clue(c, Is(adam, BesideKind(stool)), Mode.detective),
    );
    expect(stoolSaid, isNot(contains('same area')));
  });

  test('GEN-106 the hint names the other area, in every language', () {
    final house = c.cells[at('A2')].area;
    expect(
      plain(en.hintOtherArea(c, house, tractor, Mode.detective)),
      'The House is another area, so its squares are not beside it.',
    );
    for (final w in wordings.values) {
      final said = plain(w.hintOtherArea(c, house, tractor, Mode.detective));
      expect(said, isNotEmpty, reason: w.language.name);
      expect(w.besideSameArea(c, tractor), matches('^[ ,]'));
    }
  });

  test('GEN-106 where the statement says "the" object, ", in its area"; '
      'with "a", ", in the same area as the" object (owner, 2026-12-14)', () {
    final bed = kind('footbridge');
    final said = plain(en.clue(c, Is(adam, BesideKind(bed)), Mode.detective));
    expect(said, endsWith('beside the footbridge, in its area.'));
    expect(
      plain(en.besideSameArea(c, tractor)),
      ', in the same area as the '
      'plank bridge',
    );
    expect(
      plain(en.besideSameArea(c, bed, several: true)),
      ', in the same '
      'area as the footbridges',
    );
    expect(
      plain(wordings[Language.ro]!.besideSameArea(c, bed)),
      ', în zona lui',
    );
    for (final w in wordings.values) {
      final one = plain(w.besideSameArea(c, bed));
      final two = plain(w.besideSameArea(c, tractor));
      expect(one, matches('^[ ,]'), reason: w.language.name);
      expect(one, isNot(two), reason: w.language.name);
    }
  });

  test('GEN-106 a lamp, a bed or any object but a crossing says no area '
      '(owner, 2026-12-15, input/46.jpeg)', () {
    final f = parseCase(farm);
    final t = f.kinds.indexWhere((ObjectKind k) => k.name == 'tractor');
    expect(besideCrossesAreas(f, t), isFalse);
    expect(
      plain(en.clue(f, Is(adam, BesideKind(t)), Mode.detective)),
      endsWith('beside a tractor.'),
    );
  });
}
