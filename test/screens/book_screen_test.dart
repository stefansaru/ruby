// The Book door, its page and the menu's "Book code" (APP-UX-035;
// docs/features/BookCodes.md): the door last on the main page; nothing
// under six digits; the card at six; the typing mistake, the unknown code
// and the letter; a case played in its own story without changing the
// doors' mode; only "Back" once solved, back to the box with the card
// ticked; the last three opened; and the question before "Book code"
// leaves a case with someone placed.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/book_code.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/book_screen.dart';
import 'package:ruby/screens/case_bar.dart' show caseName;
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../support/doors.dart';
import '../support/taps.dart';

/// The code of case [number] of [volume], edition 1.
String codeOf(int volume, int number) => bookAppearances
    .firstWhere(
      (BookAppearance a) =>
          a.volume == volume && a.edition == 1 && a.number == number,
    )
    .code;

final Finder box = find.byKey(const ValueKey<String>('book-code-box'));
final Finder message = find.byKey(const ValueKey<String>('book-code-message'));
Finder card(String code) => find.byKey(ValueKey<String>('book-card-$code'));

void tallPhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// The Book page on top of an empty page, as a door or the menu opens it.
Future<void> openBookPage(WidgetTester tester) async {
  tallPhone(tester);
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          key: const ValueKey<String>('start'),
          onPressed: () => BookScreen.open(context),
          child: const Text('start'),
        ),
      ),
    ),
  );
  await tester.tap(find.byKey(const ValueKey<String>('start')));
  await tester.pumpAndSettle();
}

Future<void> chooseMenu(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip(words.menuLabel).last);
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

Future<void> tapPerson(WidgetTester tester, String id) async {
  final person = find.byKey(ValueKey<String>('person-$id'));
  await tester.ensureVisible(person);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(person) + const Offset(30, 30));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-035 the Book door stands last on the main page, under '
      'Christmas, and opens the page of the box', (tester) async {
    tallPhone(tester);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    final book = find.byKey(const ValueKey<String>('door-book'));
    expect(book, findsOneWidget);
    expect(
      tester.getRect(book).top,
      greaterThan(tester.getRect(door(Mode.christmas)).bottom),
    );
    expect(find.text(words.bookDoorLabel), findsOneWidget);
    expect(find.text(words.bookDoorLine), findsOneWidget);
    await tester.ensureVisible(book);
    await tester.pumpAndSettle();
    await tester.tap(book);
    await tester.pumpAndSettle();
    expect(find.byType(BookScreen), findsOneWidget);
    expect(find.text(words.bookPageTitle), findsOneWidget);
    expect(find.text(words.bookCodePrompt), findsOneWidget);
    expect(find.text('482-913'), findsOneWidget);
    expect(Progress.mode.value, Mode.detective);
  });

  testWidgets('APP-UX-035 nothing shows under six digits; at six the card, '
      'or why there is none', (tester) async {
    await openBookPage(tester);
    final code = codeOf(1, 48);
    await tester.enterText(box, code.substring(0, 5));
    await tester.pump();
    expect(message, findsNothing);
    expect(card(code), findsNothing);
    // Typed as printed, with its dash.
    await tester.enterText(box, '${code.substring(0, 3)}-${code.substring(3)}');
    await tester.pump();
    expect(card(code), findsOneWidget);
    expect(find.text('Volume 1 · Detective · Case 48'), findsOneWidget);
    // Named "Case 26 · Easy" and its app code, never its title (owner,
    // 2026-12-11; APP-UX-039; its title until then).
    final c = parseCase(BookCases.of(code)!.text);
    expect(find.text(words.caseTitle(c.id, c.title)), findsNothing);
    expect(find.text(caseName(c, 0, lesson: false)), findsOneWidget);
    expect(caseName(c, 0, lesson: false), startsWith('Case '));
    expect(
      find.text('App code ${code.substring(0, 3)}-${code.substring(3)}'),
      findsOneWidget,
    );
    // One digit wrong, then three.
    final d = code.split('');
    d[5] = '${(int.parse(d[5]) + 1) % 10}';
    await tester.enterText(box, d.join());
    await tester.pump();
    expect(find.text(words.bookCodeTypo), findsOneWidget);
    expect(card(code), findsNothing);
    // A code three or more digits from every known one.
    var n = 100003;
    while (BookCases.lookup('$n').match != BookCodeMatch.unknown) {
      n += 7919;
    }
    final far = '$n';
    await tester.enterText(box, far);
    await tester.pump();
    expect(find.text(words.bookCodeUnknown), findsOneWidget);
    await tester.enterText(box, '${code}1');
    await tester.pump();
    expect(find.text(words.bookCodeUnknown), findsOneWidget);
    await tester.enterText(box, '48x');
    await tester.pump();
    expect(find.text(words.bookCodeNotDigit), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('book-code-clear')));
    await tester.pump();
    expect(message, findsNothing);
  });

  testWidgets('APP-UX-035 the box shows the code as printed while it is '
      'typed: the hyphen with the fourth digit, gone with it; pasted with or '
      'without its hyphen, the same (owner, 2026-12-16, audit F7)', (
    tester,
  ) async {
    await openBookPage(tester);
    final code = codeOf(1, 48);
    String shown() => tester.widget<TextField>(box).controller!.text;
    for (var n = 1; n <= code.length; n++) {
      final d = code[n - 1];
      // A key at a time, as the keyboard sends it: the box as it is, one
      // digit more at its end.
      await tester.enterText(box, '${shown()}$d');
      await tester.pump();
      expect(shown(), formatBookCode(code.substring(0, n)));
    }
    expect(shown(), '${code.substring(0, 3)}-${code.substring(3)}');
    expect(card(code), findsOneWidget);
    // Deleting back to three digits takes the hyphen away.
    for (var i = 0; i < 3; i++) {
      final now = shown();
      await tester.enterText(box, now.substring(0, now.length - 1));
      await tester.pump();
    }
    expect(shown(), code.substring(0, 3));
    expect(card(code), findsNothing);
    // Pasted with its hyphen, without it, with a space.
    for (final paste in <String>[
      code,
      '${code.substring(0, 3)}-${code.substring(3)}',
      '${code.substring(0, 3)} ${code.substring(3)}',
    ]) {
      await tester.enterText(box, paste);
      await tester.pump();
      expect(shown(), formatBookCode(code), reason: paste);
      expect(card(code), findsOneWidget, reason: paste);
    }
    // A letter stays as typed, and the box says why.
    await tester.enterText(box, '48x');
    await tester.pump();
    expect(shown(), '48x');
    expect(find.text(words.bookCodeNotDigit), findsOneWidget);
  });

  testWidgets('APP-UX-035 a card plays its case in its own story without '
      'changing the doors; solved, only "Back", to the box and the card '
      'ticked; the last three opened under the empty box', (tester) async {
    await openBookPage(tester);
    Progress.setMode(Mode.detective);
    // A Cats case: told with cats, ticked by its code.
    final code = codeOf(2, 1);
    await tester.enterText(box, code);
    await tester.pump();
    await tester.tap(card(code));
    await tester.pumpAndSettle();
    final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(screen.book!.mode, Mode.cat);
    expect(Progress.mode.value, Mode.detective);
    // The bar's line: "Case 26 · Easy" and the app code (owner,
    // 2026-12-11; APP-UX-039; "Volume 2 · Case 1" until then).
    final restart = tester.getRect(
      find.ancestor(
        of: find.byTooltip(words.restartButton),
        matching: find.byType(IconButton),
      ),
    );
    final x = tester.getRect(xButton);
    await tester.tapAt(Offset((restart.right + x.left) / 2, x.center.dy));
    await tester.pump();
    final c = parseCase(BookCases.of(code)!.text);
    expect(
      find.text(
        '${caseName(c, 0, lesson: false)}\n'
        'App code ${code.substring(0, 3)}-${code.substring(3)}',
      ),
      findsOneWidget,
    );
    await tester.pumpAndSettle();
    for (var p = 0; p < c.people.length; p++) {
      await tapPerson(tester, c.people[p].id);
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }
    expect(find.text(words.caseSolved), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('solved-next')), findsNothing);
    expect(find.byKey(const ValueKey<String>('solved-another')), findsNothing);
    final back = find.byKey(const ValueKey<String>('solved-back'));
    expect(
      find.descendant(of: back, matching: find.text(words.bookBack)),
      findsOneWidget,
    );
    expect(Progress.bookSolved.value, <String>{code});
    expect(Progress.solvedIn(Mode.cat), isNot(contains(c.id)));
    await tester.ensureVisible(back);
    await tester.pumpAndSettle();
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    // The box as it was left, the code with its hyphen (F7, 2026-12-16).
    expect(find.text(formatBookCode(code)), findsOneWidget);
    expect(
      find.descendant(
        of: card(code),
        matching: find.byKey(const ValueKey<String>('book-card-solved')),
      ),
      findsOneWidget,
    );
    // Two more opened: the three under the empty box, the latest first.
    for (final other in <String>[codeOf(1, 2), codeOf(3, 3)]) {
      await tester.enterText(box, other);
      await tester.pump();
      await tester.tap(card(other));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
    await tester.enterText(box, '');
    await tester.pump();
    expect(find.text(words.bookRecentHeading), findsOneWidget);
    final tops = <double>[
      for (final c in <String>[codeOf(3, 3), codeOf(1, 2), code])
        tester.getRect(card(c)).top,
    ];
    expect(tops, orderedEquals(<double>[...tops]..sort()));
    await tester.enterText(box, '1');
    await tester.pump();
    expect(find.text(words.bookRecentHeading), findsNothing);
  });

  testWidgets('APP-UX-035 "Book code" in the menu goes to the page with the '
      'box ready, from the main page', (tester) async {
    tallPhone(tester);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await chooseMenu(tester, words.bookCodeMenu);
    expect(find.byType(BookScreen), findsOneWidget);
    final field = tester.widget<TextField>(box);
    expect(field.autofocus, isTrue);
    expect(field.keyboardType, TextInputType.number);
    // From the page itself: the same page, no other.
    await chooseMenu(tester, words.bookCodeMenu);
    expect(find.byType(BookScreen), findsOneWidget);
  });

  // From 2026-12-09 to 2026-12-11 "Book code" in a case's menu left the case
  // for the page, asking "Leave this case?" with someone placed. Since
  // 2026-12-11 it opens the book icon's card (owner; APP-UX-039), and its
  // button "Play a grid from a book" asks "Quit the current case?".
  testWidgets('APP-UX-039 in a case, "Book code" opens the card; "Play a '
      'grid from a book" asks first: No keeps the case, Yes goes to the page '
      'in its place, the box ready', (tester) async {
    tallPhone(tester);
    final pack = casePacks['easy']!;
    final c = parseCase(pack.first);
    final play = find.byKey(const ValueKey<String>('book-mark-play'));
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            key: const ValueKey<String>('start'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CaseScreen(pack: pack, index: 0),
              ),
            ),
            child: const Text('start'),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey<String>('start')));
    await tester.pumpAndSettle();
    await tapSquare(tester, c, c.solution![0]);
    await tester.pumpAndSettle();
    await chooseMenu(tester, words.bookCodeMenu);
    // The card, not the page.
    expect(find.byType(BookScreen), findsNothing);
    expect(
      find.byKey(const ValueKey<String>('book-mark-card')),
      findsOneWidget,
    );
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(find.text(words.bookQuitAsk), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('case-quit-no')));
    await tester.pumpAndSettle();
    // No: the card stays, over the case.
    expect(find.text(words.bookQuitAsk), findsNothing);
    expect(
      find.byKey(const ValueKey<String>('book-mark-card')),
      findsOneWidget,
    );
    expect(find.byType(CaseScreen), findsOneWidget);
    expect(find.byType(BookScreen), findsNothing);
    await tester.tap(play);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('case-quit-yes')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('book-mark-card')), findsNothing);
    expect(find.byType(CaseScreen), findsNothing);
    expect(find.byType(BookScreen), findsOneWidget);
    expect(tester.widget<TextField>(box).autofocus, isTrue);
    // The page took the case's place: back goes where the case came from.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('start')), findsOneWidget);
    // Nobody placed: the question still comes (owner, 2026-12-11: "which
    // would ask you if you want to quit the current game").
    await tester.tap(find.byKey(const ValueKey<String>('start')));
    await tester.pumpAndSettle();
    await chooseMenu(tester, words.bookCodeMenu);
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(find.text(words.bookQuitAsk), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('case-quit-yes')));
    await tester.pumpAndSettle();
    expect(find.byType(BookScreen), findsOneWidget);
  });

  testWidgets('APP-UX-039 from a book case, "Play a grid from a book" goes '
      'back to the page under it', (tester) async {
    await openBookPage(tester);
    final code = codeOf(1, 1);
    await tester.enterText(box, code);
    await tester.pump();
    await tester.tap(card(code));
    await tester.pumpAndSettle();
    await chooseMenu(tester, words.bookCodeMenu);
    await tester.tap(find.byKey(const ValueKey<String>('book-mark-play')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('case-quit-yes')));
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    expect(find.byType(BookScreen), findsOneWidget);
    expect(find.text(formatBookCode(code)), findsOneWidget);
  });
}
