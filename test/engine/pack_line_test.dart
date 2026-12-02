// The case list counts the same pieces in every story (owner, 2026-12-02:
// "3 cats" on the list where detective said "4 people" for one case).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/story.dart';

void main() {
  test('the list counts those who speak, never the find, in every story and '
      'every language', () {
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (final mode in Mode.values) {
        // Five pieces on the grid: four who speak and the silent one.
        final line = plainText(w.packLine('home', '5x5', 5, mode));
        final counted = RegExp(r'(\d+)').allMatches(line).last.group(1);
        expect(counted, '4', reason: '${language.name} ${mode.name}: $line');
      }
    }
  });
}
