// A case is named by its number, its level and its app code, never by its
// title, and "Book code" in a case's menu opens the book icon's card (owner,
// 2026-12-11, the phone review of the Detective redraw: "In the Detective
// case 'The lost pocket watch in the cafe' please remove these titles, and
// just use the Case number and the difficulty level and the App Code";
// "When clicking book code from the menu, during a game, we should show the
// same window as when you click the book icon. In that window we should
// show the App code too. We should have a button 'Play a grid from a book'
// ..."; APP-UX-039).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/book_code.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_theme.dart';
import 'package:ruby/screens/book_screen.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../support/taps.dart';

final Finder cardFinder = find.byKey(const ValueKey<String>('book-mark-card'));
final Finder toast = find.byKey(const ValueKey<String>('title-toast'));

/// The first book case of the Easy list, and its index there.
(int, BookCase) firstBookCase() {
  final pack = casePacks['easy']!;
  final i = pack.indexWhere((String t) => BookCases.ofText(t) != null);
  return (i, BookCases.ofText(pack[i])!);
}

void phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// Case [index] of the Easy list, as the list opens it, above a page with a
/// button that opens it again.
Future<void> openEasy(WidgetTester tester, int index) async {
  final pack = casePacks['easy']!;
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          key: const ValueKey<String>('start'),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => CaseScreen(pack: pack, index: index),
            ),
          ),
          child: const Text('start'),
        ),
      ),
    ),
  );
  await tester.tap(find.byKey(const ValueKey<String>('start')));
  await tester.pumpAndSettle();
}

Future<void> menuBookCode(WidgetTester tester) async {
  await tester.tap(find.byTooltip(words.menuLabel).last);
  await tester.pumpAndSettle();
  await tester.tap(find.text(words.bookCodeMenu).last);
  await tester.pumpAndSettle();
}

/// Taps the bar between Start again and X: the case's line shows.
Future<void> tapBarTop(WidgetTester tester) async {
  final restart = tester.getRect(
    find.ancestor(
      of: find.byTooltip(words.restartButton),
      matching: find.byType(IconButton),
    ),
  );
  final x = tester.getRect(xButton);
  await tester.tapAt(Offset((restart.right + x.left) / 2, x.center.dy));
  await tester.pump();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-UX-039 the words: "App code 482-913" is the books\' own line, '
      'and the new ones read as proposed', () {
    expect(words.appCodeLine('482-913'), 'App code 482-913');
    expect(words.bookPlayFromBook, 'Play a grid from a book');
    expect(words.bookNotInBook, 'This case is not in a printed book.');
    expect(words.bookQuitAsk, 'Quit the current case?');
    expect((words.yesButton, words.noButton), ('Yes', 'No'));
  });

  testWidgets('APP-UX-039 a book case of a level list: the bar says "Case 26 '
      '· Easy" and its app code, never its title; solved, the card names no '
      'title either', (tester) async {
    phone(tester);
    final (i, book) = firstBookCase();
    final c = parseCase(book.text);
    await openEasy(tester, i);
    await tapBarTop(tester);
    expect(
      find.descendant(
        of: toast,
        matching: find.text(
          'Case ${i + 1} · Easy\nApp code ${formatBookCode(book.code)}',
        ),
      ),
      findsOneWidget,
    );
    expect(c.title, isEmpty);
    await tester.pumpAndSettle(const Duration(seconds: 4));
    for (var p = 0; p < c.people.length; p++) {
      final person = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
      await tester.ensureVisible(person);
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getTopLeft(person) + const Offset(30, 30));
      await tester.pumpAndSettle();
      await tapSquare(tester, c, c.solution![p]);
      await tester.pumpAndSettle();
    }
    expect(find.text(words.caseSolved), findsOneWidget);
    // No title since 2026-12-11 (GEN-033).
    expect(c.title, isEmpty);
  });

  testWidgets('APP-UX-039 APP-UX-036 "Book code" in the menu of a book case '
      "opens the book icon's card: the tables Book and App, the line, the "
      'address and "Play a grid from a book"; the icon opens the same card', (
    tester,
  ) async {
    phone(tester);
    final (i, book) = firstBookCase();
    await openEasy(tester, i);
    await menuBookCode(tester);
    expect(find.byType(BookScreen), findsNothing);
    expect(cardFinder, findsOneWidget);
    String textOf(String key) =>
        tester.widget<Text>(find.byKey(ValueKey<String>(key))).data!;
    List<String> seen() => <String>[
      for (final key in <String>[
        'book-value-book-title',
        'book-value-book-volume',
        'book-value-book-edition',
        'book-value-book-caseNumber',
        'book-value-book-appCode',
        'book-value-app-mode',
        'book-value-app-difficulty',
        'book-value-app-caseNumber',
        'book-mark-body',
      ])
        textOf(key),
    ];
    final first = seen();
    expect(first, <String>[
      'Ruby Detective Sudoku',
      '${book.volume}',
      '${book.edition}',
      '${book.number}',
      formatBookCode(book.code),
      'Detective',
      'Easy',
      '${i + 1}',
      'Find out more on our website.',
    ]);
    expect(
      find.byKey(const ValueKey<String>('book-mark-link')),
      findsOneWidget,
    );
    expect(find.text(words.bookPlayFromBook), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('book-mark-close')));
    await tester.pumpAndSettle();
    expect(cardFinder, findsNothing);
    // The icon: the same card.
    await tester.tap(find.byKey(const ValueKey<String>('book-mark')));
    await tester.pumpAndSettle();
    expect(seen(), first);
    expect(find.text(words.bookPlayFromBook), findsOneWidget);
  });

  testWidgets('APP-UX-039 on a case of no book the card names the case, says '
      'it is in no printed book, has no code and no address, and still offers '
      '"Play a grid from a book"', (tester) async {
    phone(tester);
    final pack = casePacks['easy']!;
    final n = pack.indexWhere((String t) => BookCases.ofText(t) == null);
    await openEasy(tester, n);
    expect(find.byKey(const ValueKey<String>('book-mark')), findsNothing);
    await menuBookCode(tester);
    expect(cardFinder, findsOneWidget);
    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey<String>('book-mark-title')))
          .data,
      'Case ${n + 1} · Easy',
    );
    expect(find.text(words.bookNotInBook), findsOneWidget);
    expect(find.byKey(const ValueKey<String>('book-mark-code')), findsNothing);
    expect(find.byKey(const ValueKey<String>('book-mark-name')), findsNothing);
    expect(find.byKey(const ValueKey<String>('book-mark-link')), findsNothing);
    expect(find.textContaining('App code'), findsNothing);
    // Play: the question, Yes: the page with the box, in the case's place.
    await tester.tap(find.byKey(const ValueKey<String>('book-mark-play')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('case-quit-ask')), findsOneWidget);
    expect(find.text(words.yesButton), findsOneWidget);
    expect(find.text(words.noButton), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('case-quit-yes')));
    await tester.pumpAndSettle();
    expect(find.byType(CaseScreen), findsNothing);
    expect(find.byType(BookScreen), findsOneWidget);
  });

  testWidgets('APP-UX-039 a row of a level list: its number and line, its '
      'app code under them when it is a book case, never a title', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (i, book) = firstBookCase();
    final c = readHeader(book.text);
    await tester.pumpWidget(
      MaterialApp(
        theme: themeFor(),
        home: const ModeListScreen(mode: Mode.detective),
      ),
    );
    await tester.pumpAndSettle();
    // A row of no book, in sight: no code.
    final plain = readHeader(
      casePacks['easy']!.firstWhere((String t) => BookCases.ofText(t) == null),
    );
    expect(find.byKey(ValueKey<String>(plain.id)), findsOneWidget);
    expect(find.byKey(ValueKey<String>('row-code-${plain.id}')), findsNothing);
    final code = find.byKey(ValueKey<String>('row-code-${c.id}'));
    await tester.scrollUntilVisible(
      code,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(
      tester.widget<Text>(code).data,
      'App code ${formatBookCode(book.code)}',
    );
    expect(c.title, isEmpty);
    expect(
      caseName(parseCase(book.text), 0, lesson: false),
      'Case ${i + 1} · Easy',
    );
  });
}
