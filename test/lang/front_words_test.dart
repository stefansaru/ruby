// Two rulings of the owner, 2026-12-18: the "door" and the "window" of "in
// front of a door / window" open their cards as "in front of" does, in
// every language; and the bookcase is the "large" one ("a person looking
// at the map could tell that one is small and the other big"), "tall"
// from 2026-12-07 until then.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/story.dart';

import '../support/languages.dart';

const String _home = '''
case openings
setting home
area K Kitchen
area G Garden
grid Home 3 3
K.. G.. G..
K.. G.. G..
K.. G.. G..
open Home 1 1 E door
open Home 3 1 W window
person A Anna f
person B Ben m
silent V Vera f
clue A is front door
clue B is front window''';

/// The bookcase's name alone, by language code.
const Map<String, String> _bookcase = <String, String>{
  'en-GB': 'large bookcase',
  'en-US': 'large bookcase',
  'de': 'großes Bücherregal',
  'fr': 'grande bibliothèque',
  'it': 'libreria grande',
  'es': 'estantería grande',
  'pt-BR': 'estante grande',
  'pt-PT': 'estante grande',
  'ro': 'bibliotecă mare',
  'pl': 'duża biblioteczka',
};

void main() {
  tearDown(dropTestWordings);
  final c = parseCase(_home);

  for (final language in languagesToTest()) {
    final code = language.code;

    test('APP-UX-004 [$code] the door and the window of "in front of" are '
        'terms that open their cards, said or denied', () {
      speak(language);
      for (final door in <bool>[true, false]) {
        final id = door ? 'door' : 'window';
        final front = FrontOf(door: door);
        for (final clue in <Clue>[
          Is(door ? 0 : 1, front),
          Is(door ? 0 : 1, Not(front)),
          Negated(Is(door ? 0 : 1, front)),
        ]) {
          final spans = linkedClue(c, clue, Mode.detective);
          final said = spans.map((ClueSpan s) => s.text).join();
          final noun = spans.where((ClueSpan s) => s.term == id).toList();
          expect(noun, hasLength(1), reason: '$code "$said"');
          expect(noun.single.text.trim(), isNotEmpty);
          expect(noun.single.bold, isTrue);
          expect(
            spans.where((ClueSpan s) => s.term == 'front'),
            hasLength(1),
            reason: '$code "$said"',
          );
          expect(termsOfClue(clue, c), containsAll(<String>['front', id]));
        }
      }
    });

    test('[$code] the bookcase is the large one (owner, 2026-12-18)', () {
      final w = speak(language);
      expect(
        w.name(NameKind.object, 'bookcase'),
        _bookcase[code],
        reason: code,
      );
    });
  }
}
