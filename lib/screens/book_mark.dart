/// The book icon on a case of a printed book, and the card it opens
/// (owner, 2026-12-09, TODO 285; APP-UX-036; docs/features/BookCodes.md).
///
/// The owner's words: "a book icon should appear at the top, in the area
/// with the rectangle containing the per-location design"; tapped, "a popup
/// with an X, 'this level is available in the book ... volume/edition/case
/// ... Find out more on our website', a link to jini.solutions/ruby". On
/// 2026-12-13: "I want a new icon, in the exact same place, no circle around
/// it. Also please revise the information shown, after the book icon is
/// pressed. I think it contains duplicate information. Please present the
/// information in tabular form with rows for table Book: Title (Ruby
/// Detective Sudoku), volume, edition, case, page, app code. and a table App
/// mode (e.g. detective), difficulty, case. Then 'find out more on our
/// website' and the button." The case screen finds the book case by the
/// text of the case it plays (`BookCases.ofText`), so the icon shows whether
/// the case was opened from a level list, from the Book door or by code,
/// and never on a case of no book. The bar lays the icon out
/// (`CaseBar.bookMark`); this file draws it and its card.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../engine/book_code.dart' show formatBookCode;
import '../engine/tier.dart';
import '../engine/wording.dart' show BookFact, modeLabel, tierLabel, words;
import '../services/book_cases.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';
import 'about_card.dart' show openLink;

/// The page about the game on the studio's site. An address, not a word:
/// it reads the same in every language (as `studioSite` of the About card).
final Uri bookSite = Uri.parse('https://jini.solutions/ruby');

/// What the card shows of [bookSite]: the address without its scheme.
const String bookSiteText = 'jini.solutions/ruby';

/// The side of the icon's drawing, in logical pixels: the bar's icons are
/// 28 (`barIconSize`), and the band it stands in is 45 tall on a phone 360
/// wide (`placeTopHeight`), so the drawing fits inside it.
const double bookMarkSize = 28;

/// The small book icon: one closed book (`ui/icon_book`, drawn by the agent
/// on 2026-12-13 in the bar icons' style until the owner's own exists), on
/// no disc (owner, 2026-12-13: "a new icon, in the exact same place, no
/// circle around it"; from 2026-12-09 the menu's bookshelf on a cream
/// disc), 48 pixels of touch round it (as every bar button), its tooltip
/// and its name for a screen reader `Wording.bookMarkButton`. A tap opens
/// [BookMarkCard] over the screen. While the art is not loaded, Material's
/// book in its place. The drawing's cream face and near-black outline read
/// on the light band of a place's strip and on the dark wood alike.
class BookMark extends StatelessWidget {
  const BookMark({
    required this.book,
    this.size = bookMarkSize,
    this.onOpen,
    super.key,
  });

  final BookCase book;
  final double size;

  /// What a tap does: the case screen opens the card with the case's name
  /// and its button (APP-UX-039); null, the card of [book] alone.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) => IconButton(
    key: const ValueKey<String>('book-mark'),
    tooltip: words.bookMarkButton,
    // 48 pixels of touch round the drawing, its centre where the disc's
    // was.
    padding: EdgeInsets.all((48 - size) / 2),
    onPressed: () {
      Sounds.play(Sfx.tap);
      final open = onOpen;
      if (open != null) {
        open();
      } else {
        showBookMarkCard(context, book);
      }
    },
    icon: SizedBox.square(
      key: const ValueKey<String>('book-mark-drawing'),
      dimension: size,
      child: UiIcon(
        UiArt.book,
        fallback: Icons.menu_book,
        size: size,
        fallbackSize: size * 0.9,
        color: UiArt.card,
      ),
    ),
  );
}

/// Shows the card of [book] over the screen; [book] null, the card of a
/// case of no printed book. [name] is the case's name ("Case 26 · Easy"),
/// [place] its number and level in the app's lists (`casePlace`). With
/// [askQuit], the card has the button "Play a grid from a book", which asks
/// [askQuit] first (owner, 2026-12-11; APP-UX-039): the future is true when
/// the player chose it and said yes, and the card is closed then.
Future<bool> showBookMarkCard(
  BuildContext context,
  BookCase? book, {
  String? name,
  ({int number, Tier tier})? place,
  Future<bool> Function(BuildContext context)? askQuit,
}) async {
  final play = await showDialog<bool>(
    context: context,
    builder: (context) => BookMarkCard(
      book: book,
      name: name,
      place: place,
      onPlayFromBook: askQuit == null
          ? null
          : () async {
              Sounds.play(Sfx.button);
              final quit = await askQuit(context);
              if (quit && context.mounted) Navigator.of(context).pop(true);
            },
    ),
  );
  return play ?? false;
}

/// The rows of the table "Book" of [book]: its title as the books print it
/// (`appTitle`, the `title` of every book's words), its volume, edition and
/// case number, and its app code. No page: each language's book lays out
/// its own pages (the words of a language take more pages or fewer,
/// `tool/make_book.py`), and the app records none.
List<(BookFact, String)> bookRows(BookCase book) => <(BookFact, String)>[
  (BookFact.title, words.appTitle),
  (BookFact.volume, '${book.volume}'),
  (BookFact.edition, '${book.edition}'),
  (BookFact.caseNumber, '${book.number}'),
  (BookFact.appCode, formatBookCode(book.code)),
];

/// The rows of the table "App" of [book]: its story, and where [place]
/// knows it, its level and its number in that level's list.
List<(BookFact, String)> appRows(
  BookCase book,
  ({int number, Tier tier})? place,
) => <(BookFact, String)>[
  (BookFact.mode, modeLabel(book.mode)),
  if (place != null) ...<(BookFact, String)>[
    (BookFact.difficulty, tierLabel(place.tier)),
    (BookFact.caseNumber, '${place.number}'),
  ],
];

/// The card the book icon opens, and "Book code" in the menu during a case
/// (owner, 2026-12-11: "the same window as when you click the book icon";
/// APP-UX-039). Since 2026-12-13 (owner: "present the information in
/// tabular form"): the heading "Book" with an X at its right that closes
/// the card, the table of [bookRows]; the heading "App" and the table of
/// [appRows]; "Find out more on our website." and the address of the site,
/// underlined, which opens it in the browser (`openLink`, the About card's;
/// where nothing can open it the address stays, and can be selected and
/// copied). Until 2026-12-13 a title line "Volume 1 · Edition 1 · Case 48",
/// the case's name, its app code and a sentence that named the volume, the
/// edition and the case again. On a case of no book ([book] null) the title
/// is the case's name and the sentence says it is in no printed book, with
/// no table and no address. Then the button "Play a grid from a book" when
/// [onPlayFromBook] is given. On the drawn paper card when the art is
/// there (APP-UX-012), else a plain dialog.
class BookMarkCard extends StatelessWidget {
  const BookMarkCard({
    required this.book,
    this.name,
    this.place,
    this.onPlayFromBook,
    super.key,
  });

  final BookCase? book;

  /// "Case 26 · Easy", or null where the card does not know it: the title
  /// of the card of a case of no book.
  final String? name;

  /// The case's number and level in the app's lists, or null.
  final ({int number, Tier tier})? place;

  final VoidCallback? onPlayFromBook;

  static const Color linkBlue = Color(0xFF1F5FA8);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final book = this.book;
    final heading = boldOf(theme.textTheme.titleMedium).copyWith(color: ink);
    final close = IconButton(
      key: const ValueKey<String>('book-mark-close'),
      tooltip: words.closeButton,
      icon: Icon(Icons.close, color: ink),
      onPressed: () => Navigator.of(context).pop(),
    );
    Widget titleRow(String text, Key key) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(text, key: key, style: heading),
          ),
        ),
        close,
      ],
    );
    final body = Column(
      key: const ValueKey<String>('book-mark-card'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (book == null) ...<Widget>[
          titleRow(name ?? '', const ValueKey<String>('book-mark-title')),
          const SizedBox(height: 6),
          Text(
            words.bookNotInBook,
            key: const ValueKey<String>('book-mark-body'),
            style: theme.textTheme.bodyLarge?.copyWith(color: ink),
          ),
        ] else ...<Widget>[
          titleRow(
            words.bookFact(BookFact.book),
            const ValueKey<String>('book-head-book'),
          ),
          FactTable(
            table: 'book',
            rows: bookRows(book),
            ink: ink,
            alongside: <BookFact>[for (final r in appRows(book, place)) r.$1],
          ),
          const SizedBox(height: 14),
          Text(
            words.bookFact(BookFact.app),
            key: const ValueKey<String>('book-head-app'),
            style: heading,
          ),
          const SizedBox(height: 6),
          FactTable(
            table: 'app',
            rows: appRows(book, place),
            ink: ink,
            alongside: <BookFact>[for (final r in bookRows(book)) r.$1],
          ),
          const SizedBox(height: 14),
          Text(
            words.bookMoreOnSite,
            key: const ValueKey<String>('book-mark-body'),
            style: theme.textTheme.bodyLarge?.copyWith(color: ink),
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: SelectableText(
              bookSiteText,
              key: const ValueKey<String>('book-mark-link'),
              onTap: () {
                Sounds.play(Sfx.tap);
                openLink(bookSite);
              },
              style: theme.textTheme.titleMedium?.copyWith(
                color: linkBlue,
                decoration: TextDecoration.underline,
                decorationColor: linkBlue,
              ),
            ),
          ),
        ],
        if (onPlayFromBook != null) ...<Widget>[
          const SizedBox(height: 12),
          PixelButton(
            key: const ValueKey<String>('book-mark-play'),
            label: words.bookPlayFromBook,
            onPressed: onPlayFromBook,
          ),
        ],
        const SizedBox(height: 4),
      ],
    );
    if (!hasPanel(UiArt.panelCard)) {
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 12, 16),
          // Scrolls on a short screen, as the drawn card does.
          child: SingleChildScrollView(child: body),
        ),
      );
    }
    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      child: NineSlice(
        UiArt.panelCard,
        extra: const EdgeInsets.fromLTRB(16, 6, 8, 12),
        child: SingleChildScrollView(child: body),
      ),
    );
  }
}

/// One table of the card, on its paper: a row a fact, its label at the
/// left and its value at the right, between thin ink rules (owner,
/// 2026-12-13). The label of row `volume` of table `book` is keyed
/// `book-label-book-volume`, its value `book-value-book-volume`. The
/// labels' column is as wide as the widest of [alongside] (the labels of
/// both tables), so that the values of the two tables stand in one column,
/// at most half the table's width.
class FactTable extends StatelessWidget {
  const FactTable({
    required this.table,
    required this.rows,
    required this.ink,
    this.alongside = const <BookFact>[],
    super.key,
  });

  /// `book` or `app`: the keys' middle part.
  final String table;
  final List<(BookFact, String)> rows;
  final Color ink;

  /// The labels whose widest sets the labels' column, with this table's.
  final List<BookFact> alongside;

  /// The gap between a label and its value.
  static const double gap = 16;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyLarge?.copyWith(color: ink);
    final rule = BorderSide(color: ink.withValues(alpha: 0.35));
    final scaler = MediaQuery.textScalerOf(context);
    var widest = 0.0;
    for (final fact in <BookFact>{...alongside, for (final r in rows) r.$1}) {
      final painter = TextPainter(
        text: TextSpan(text: words.bookFact(fact), style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    return Padding(
      // Clear of the X's column at the right, as the heading is.
      padding: const EdgeInsets.only(right: 8),
      child: LayoutBuilder(
        builder: (context, box) => Table(
          key: ValueKey<String>('book-table-$table'),
          columnWidths: <int, TableColumnWidth>{
            0: FixedColumnWidth(
              math.min(widest.ceilToDouble() + gap, box.maxWidth / 2),
            ),
            1: const FlexColumnWidth(),
          },
          border: TableBorder(top: rule, bottom: rule, horizontalInside: rule),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: <TableRow>[
            for (final (fact, value) in rows)
              TableRow(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 5, gap, 5),
                    child: Text(
                      words.bookFact(fact),
                      key: ValueKey<String>('book-label-$table-${fact.name}'),
                      style: style?.copyWith(
                        color: ink.withValues(alpha: 0.75),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Text(
                      value,
                      key: ValueKey<String>('book-value-$table-${fact.name}'),
                      style: boldOf(style),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
