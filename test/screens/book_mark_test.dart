// The book icon on a case of a printed book (owner, 2026-12-09, TODO 285;
// APP-UX-036; docs/features/BookCodes.md): on the bar's drawn top of a case
// whose text is a book case, however it was opened; not on a pack
// case; a tap opens the card with the volume, the edition and the case
// number, the sentence and the link to the site; the X closes it; with the
// art, at 360x780, 412x915 and 915x412, it covers no button and stays in
// the bar.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/book_code.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_theme.dart';
import 'package:ruby/screens/book_mark.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';

final GlobalKey _boundary = GlobalKey();

/// The code of case [number] of [volume], edition 1.
String codeOf(int volume, int number) => bookAppearances
    .firstWhere(
      (BookAppearance a) =>
          a.volume == volume && a.edition == 1 && a.number == number,
    )
    .code;

final Finder mark = find.byKey(const ValueKey<String>('book-mark'));
final Finder drawing = find.byKey(const ValueKey<String>('book-mark-drawing'));
final Finder card = find.byKey(const ValueKey<String>('book-mark-card'));
final Finder buttonsRow = find.byKey(
  const ValueKey<String>('case-bar-buttons'),
);

void sized(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> pumpCase(
  WidgetTester tester,
  String text, {
  BookCase? book,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      // Keyed by the case: a new screen each time, not the first one's
      // state with another case's text.
      home: CaseScreen(
        key: ValueKey<String>('${book?.code}:$text'),
        pack: <String>[text],
        index: 0,
        book: book,
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('APP-UX-036 the icon shows on a book case opened by code and '
      'on the same case opened as a pack of one, with no book given; not on '
      'a case of no book', (tester) async {
    sized(tester, const Size(360, 780));
    final book = BookCases.of(codeOf(1, 48))!;
    await pumpCase(tester, book.text, book: book);
    expect(mark, findsOneWidget);
    expect(find.byTooltip(words.bookMarkButton), findsOneWidget);
    // As a level list would open it: by its text alone.
    await pumpCase(tester, book.text);
    expect(mark, findsOneWidget);
    // With a trailing newline more, still the same case.
    await pumpCase(tester, '${book.text}\n');
    expect(mark, findsOneWidget);
    // A case of the packs is in no book.
    await pumpCase(tester, casePacks['tutorial']!.first);
    expect(mark, findsNothing);
    expect(BookCases.ofText(casePacks['easy']!.first), isNull);
  });

  testWidgets('APP-UX-036 the icon is the drawn closed book on no disc, '
      'the same drawing as the menu\'s "Book code"', (tester) async {
    sized(tester, const Size(360, 780));
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final book = BookCases.of(codeOf(1, 48))!;
    await pumpCase(tester, book.text, book: book);
    await tester.pump();
    final icon = tester.widget<UiIcon>(
      find.descendant(of: mark, matching: find.byType(UiIcon)),
    );
    expect(icon.name, UiArt.book);
    expect(Art.loaded.value!.ui_(UiArt.book), isNotNull);
    expect(
      find.descendant(of: mark, matching: find.byType(RawImage)),
      findsOneWidget,
    );
    // No circle: nothing in the button is decorated, round or not.
    final decorated = find.descendant(
      of: mark,
      matching: find.byWidgetPredicate(
        (Widget w) =>
            (w is Container && w.decoration != null) || w is DecoratedBox,
      ),
    );
    expect(decorated, findsNothing);
    // The drawing stands where the disc stood: centred in the 48 of touch.
    expect(tester.getSize(drawing), const Size(bookMarkSize, bookMarkSize));
    expect(tester.getCenter(drawing), tester.getCenter(mark));
  });

  testWidgets('APP-UX-036 a tap opens the card: the table Book (title, '
      'volume, edition, case, app code), the table App (mode), the line and '
      'the address; the address opens the site; the X closes the card', (
    tester,
  ) async {
    sized(tester, const Size(360, 780));
    final before = openLink;
    addTearDown(() => openLink = before);
    Uri? opened;
    openLink = (Uri uri) async {
      opened = uri;
      return true;
    };
    final book = BookCases.of(codeOf(1, 48))!;
    expect((book.volume, book.edition, book.number), (1, 1, 48));
    await pumpCase(tester, book.text, book: book);
    expect(card, findsNothing);
    await tester.tap(mark);
    await tester.pumpAndSettle();
    expect(card, findsOneWidget);
    String textOf(String key) =>
        tester.widget<Text>(find.byKey(ValueKey<String>(key))).data!;
    expect(textOf('book-head-book'), 'Book');
    expect(textOf('book-head-app'), 'App');
    final rows = <(String, String)>[
      for (final f in <String>[
        'title',
        'volume',
        'edition',
        'caseNumber',
        'appCode',
      ])
        (textOf('book-label-book-$f'), textOf('book-value-book-$f')),
    ];
    expect(rows, <(String, String)>[
      ('Title', 'Ruby Detective Sudoku'),
      ('Volume', '1'),
      ('Edition', '1'),
      ('Case', '48'),
      ('App code', formatBookCode(book.code)),
    ]);
    expect(
      find.byKey(const ValueKey<String>('book-label-book-page')),
      findsNothing,
    );
    expect(
      (textOf('book-label-app-mode'), textOf('book-value-app-mode')),
      ('Mode', 'Detective'),
    );
    // The repeated lines of before 2026-12-13 are gone.
    expect(find.textContaining('Volume 1 · Edition 1'), findsNothing);
    expect(
      find.textContaining('This level is in the printed book'),
      findsNothing,
    );
    expect(find.text('Find out more on our website.'), findsOneWidget);
    expect(find.text('jini.solutions/ruby'), findsOneWidget);
    expect(bookSite, Uri.parse('https://jini.solutions/ruby'));
    await tester.tap(find.byKey(const ValueKey<String>('book-mark-link')));
    await tester.pumpAndSettle();
    expect(opened, Uri.parse('https://jini.solutions/ruby'));
    await tester.tap(find.byKey(const ValueKey<String>('book-mark-close')));
    await tester.pumpAndSettle();
    expect(card, findsNothing);
    expect(mark, findsOneWidget);
  });

  testWidgets('APP-UX-036 the card of a case with its place in the app: the '
      'table App says its mode, its level and its number', (tester) async {
    sized(tester, const Size(412, 915));
    final book = BookCases.of(codeOf(2, 6))!;
    await tester.pumpWidget(
      MaterialApp(
        home: BookMarkCard(book: book, place: (number: 26, tier: Tier.easy)),
      ),
    );
    String textOf(String key) =>
        tester.widget<Text>(find.byKey(ValueKey<String>(key))).data!;
    expect(textOf('book-value-book-volume'), '2');
    expect(textOf('book-value-book-caseNumber'), '6');
    expect(
      <String>[
        for (final f in <String>['mode', 'difficulty', 'caseNumber'])
          '${textOf('book-label-app-$f')}: ${textOf('book-value-app-$f')}',
      ],
      <String>['Mode: Cats', 'Difficulty: Easy', 'Case: 26'],
    );
  });

  for (final size in <Size>[
    const Size(360, 780),
    const Size(412, 915),
    const Size(915, 412),
  ]) {
    final tag = '${size.width.toInt()}x${size.height.toInt()}';
    testWidgets('APP-UX-036 with the art, at $tag, the icon stands in the bar '
        'and covers no button', (tester) async {
      sized(tester, size);
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      final book = BookCases.of(codeOf(1, 48))!;
      await pumpCase(tester, book.text, book: book);
      await tester.pump();
      expect(mark, findsOneWidget);
      final icon = tester.getRect(drawing);
      final row = tester.getRect(buttonsRow);
      expect(icon.overlaps(row), isFalse, reason: 'over the buttons at $tag');
      final landscape = size.width > size.height;
      final bar = tester.getRect(
        landscape
            ? find.byKey(const ValueKey<String>('side-bar'))
            : find.byType(PixelAppBar),
      );
      expect(bar.contains(icon.topLeft), isTrue, reason: 'out of the bar');
      expect(
        bar.contains(icon.bottomRight - const Offset(0.01, 0.01)),
        isTrue,
        reason: 'out of the bar',
      );
      if (landscape) {
        expect(icon.bottom, lessThanOrEqualTo(row.top));
      } else {
        // In the band, the bar's drawn top, above the buttons' row.
        expect(icon.bottom, lessThanOrEqualTo(row.top));
        expect(icon.right, lessThan(bar.right));
      }
      // Every button whole in the bar still.
      for (final element
          in find
              .descendant(of: buttonsRow, matching: find.byType(IconButton))
              .evaluate()) {
        final r = tester.getRect(find.byWidget(element.widget));
        expect(bar.overlaps(r), isTrue);
        expect(icon.overlaps(r), isFalse);
      }
      // The card opens here too.
      await tester.tap(mark);
      await tester.pumpAndSettle();
      expect(card, findsOneWidget);
    });

    // Pictures to be looked at, written only when RUBY_SHOTS names a folder:
    //   RUBY_SHOTS=output/shots/book_mark flutter test test/screens/book_mark_test.dart
    // writes <folder>/<size>_bar.png (the case with the icon) and
    // <folder>/<size>_card.png (its card open), with the art and the fonts.
    testWidgets('APP-UX-036 pictures of the icon and its card at $tag, when '
        'RUBY_SHOTS is set', (tester) async {
      final root = Platform.environment['RUBY_SHOTS'];
      if (root == null) return;
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      await loadGameFonts(tester);
      tester.view.physicalSize = size * 2.625;
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.reset);
      Future<void> save(String name) async {
        await tester.runAsync(() async {
          final boundary =
              _boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 1);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$root/${tag}_$name.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }

      final book = BookCases.of(codeOf(1, 48))!;
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            // The debug ribbon would lie over the icon's corner.
            debugShowCheckedModeBanner: false,
            // The game's faces, as on the phone.
            theme: themeFor(),
            home: CaseScreen(pack: <String>[book.text], index: 0, book: book),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await save('bar');
      await tester.tap(mark);
      await tester.pumpAndSettle();
      await save('card');
    });
  }
}
