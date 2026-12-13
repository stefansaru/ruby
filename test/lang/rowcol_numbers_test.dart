// The "Row and column" card and the books' page say where the numbers are:
// below the grid and on its left, as the board and the small pictures draw
// them (owner, 2026-12-14, approved copy: "written below and to the left of
// the grid"; "written round the grid" until then), in every language.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/story.dart';

void main() {
  test('APP-L10N-001 the Row and column card: the numbers below and to the '
      'left of the grid, in English', () {
    final en = wordingOf(Language.enGb);
    final text = en.termText('rowcol', Mode.detective).replaceAll('**', '');
    expect(
      text,
      startsWith(
        'Columns and rows carry numbers, written below and to the left of '
        'the grid: columns from the left, rows from the top.',
      ),
    );
    for (final mode in Mode.values) {
      expect(
        en.plainTermText('rowcol', mode),
        contains('written below and to the left of the grid'),
      );
    }
  });

  test('APP-L10N-001 no language says the numbers are all round the grid', () {
    // The phrase each language had, gone from its card and its book page.
    const was = <Language, String>{
      Language.enGb: 'round the grid',
      Language.enUs: 'around the grid',
      Language.es: 'alrededor',
      Language.fr: 'autour',
      Language.it: 'intorno',
      Language.pl: 'okół',
      Language.ptBr: 'em volta',
      Language.ptPt: 'à volta',
      Language.ro: 'marginea',
    };
    for (final MapEntry(key: language, value: phrase) in was.entries) {
      final w = wordingOf(language);
      for (final mode in Mode.values) {
        expect(
          w.termText('rowcol', mode),
          isNot(contains(phrase)),
          reason: '${language.code} card',
        );
        expect(
          w.plainTermText('rowcol', mode) ?? '',
          isNot(contains(phrase)),
          reason: '${language.code} book',
        );
      }
    }
  });
}
