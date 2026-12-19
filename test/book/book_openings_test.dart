// APP-AST-007: the books show the drawings the app shows, the doors and
// windows too (owner, 2026-12-19: "Latest pictures of objects/windows/doors
// must be used, not old drawings"). Each picture of a door or window on a
// chapter's "What you will see" page is a piece of one of the chapter's own
// maps (book_openings.dart), so the board draws it; this checks that every
// place of the books has, for each kind of opening its cases hold, a piece
// that shows it alone: no object on the two squares it joins (the map is
// drawn as a scene, without the names' tabs).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/frozen_cases.dart';
import 'package:ruby/engine/case_text.dart';

import 'book_openings.dart';

/// The kinds of opening a place's book cases hold only beside an object:
/// the piece still shows the board's drawing, with the object by it. The
/// Camp's one closed door (book-detective-09-87, beside an object on
/// 2026-12-19).
const Set<String> _crowded = <String>{'camp closeddoor'};

void main() {
  testWidgets('APP-AST-007 every door and window kind of every book place '
      'has a clean piece of a map to show it', (WidgetTester tester) async {
    final best = <String, int>{};
    for (final text in frozenBookCases.values) {
      final c = parseCase(text);
      for (final o in c.openings) {
        final key = '${c.setting} ${openingId(o)}';
        final cut = openingCut(c, o);
        expect(cut.cut.isEmpty, isFalse, reason: '${c.id} $key');
        if (cut.score > (best[key] ?? -1000)) best[key] = cut.score;
      }
    }
    expect(best, isNotEmpty);
    expect(<String>[
      for (final MapEntry(:key, :value) in best.entries)
        if (value < 0 && !_crowded.contains(key)) key,
    ], isEmpty);
  });
}
