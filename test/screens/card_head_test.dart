// The heads on the cards under the grid (owner, 2026-12-04: "please also
// increase the head sizes of the portraits in the bottom half of the
// screen, they are currently too small"; APP-UX-014): 68 logical pixels,
// about 40% more than 48, letters and heads alike, the text beside them
// still wide enough at 360 wide.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/piece.dart';

import '../support/taps.dart';

void main() {
  testWidgets('APP-UX-014 the head on every card is 68 pixels, and the '
      'statements beside it keep two thirds of a phone 360 wide', (
    tester,
  ) async {
    Progress.init(MemoryStore());
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    expect(cardPieceSize, 68);
    final pack = casePacks['easy']!;
    final c = parseCase(pack.first);
    for (final heads in <bool>[true, false]) {
      Progress.heads.value = heads;
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey<bool>(heads),
          theme: themeFor(),
          home: CaseScreen(pack: pack, index: 0),
        ),
      );
      await tester.pumpAndSettle();
      final card = find.byKey(ValueKey<String>('person-${c.people[0].id}'));
      expect(card, findsOneWidget);
      final piece = find.descendant(of: card, matching: find.byType(PieceView));
      expect(tester.widget<PieceView>(piece).size, cardPieceSize);
      expect(tester.getSize(piece), const Size.square(68));
      // The room the statements have: from the head's right to the card's.
      final room = tester.getRect(card).right - tester.getRect(piece).right;
      expect(room, greaterThan(240), reason: 'heads: $heads');
    }
    Progress.heads.value = true;
  });

  testWidgets('APP-UX-014 the square on a placed card keeps each number '
      'with its word, so "row" never ends a line with its "2" on the next', (
    tester,
  ) async {
    // Exploratory campaign E, 2026-12-08 (F05): "Weihnachtsmann · Spalte
    // 2, Zeile" and then "2" alone, beside the lamp, at 412 wide.
    Progress.init(MemoryStore());
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pack = casePacks['easy']!;
    final c = parseCase(pack.first);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: CaseScreen(pack: pack, index: 0),
      ),
    );
    await tester.pumpAndSettle();
    final card = find.byKey(ValueKey<String>('person-${c.people[0].id}'));
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await tester.pumpAndSettle();
    await tapSquare(tester, c, c.solution![0]);
    await tester.pumpAndSettle();
    final head = find.descendant(
      of: card,
      matching: find.byWidgetPredicate(
        (Widget w) => w is Text && (w.data ?? '').contains('·'),
      ),
    );
    final text = tester.widget<Text>(head).data!;
    expect(text, contains('\u00A0'));
    expect(RegExp(r' \d').hasMatch(text), isFalse, reason: text);
  });
}
