/// The book icon on a case of a printed book, and the card it opens
/// (owner, 2026-12-09, TODO 285; APP-UX-036; docs/features/BookCodes.md).
///
/// The owner's words: "a book icon should appear at the top, in the area
/// with the rectangle containing the per-location design"; tapped, "a popup
/// with an X, 'this level is available in the book ... volume/edition/case
/// ... Find out more on our website', a link to jini.solutions/ruby". The
/// case screen finds the book case by the text of the case it plays
/// (`BookCases.ofText`), so the icon shows whether the case was opened
/// from a level list, from the Book door or by code, and never on a case of
/// no book. The bar lays the icon out (`CaseBar.bookMark`); this file draws
/// it and its card.
library;

import 'package:flutter/material.dart';

import '../engine/wording.dart' show words;
import '../services/book_cases.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/ui_art.dart';
import 'about_card.dart' show openLink;

/// The page about the game on the studio's site. An address, not a word:
/// it reads the same in every language (as `studioSite` of the About card).
final Uri bookSite = Uri.parse('https://jini.solutions/ruby');

/// What the card shows of [bookSite]: the address without its scheme.
const String bookSiteText = 'jini.solutions/ruby';

/// The side of the icon's drawing, in logical pixels: the bar's icons are
/// 28 (`barIconSize`), and the band it stands in is 45 tall on a phone 360
/// wide (`placeTopHeight`), so the drawing and its disc fit inside it.
const double bookMarkSize = 28;

/// The drawing of the icon: the menu's bookshelf (`objects/bookshelf`, the
/// "Book code" entry's picture) until the owner's art exists (TODO 270 (d)).
const String bookMarkDrawing = 'objects/bookshelf';

/// The small book icon: a bookshelf drawing on a cream disc, 48 pixels of
/// touch round it (as every bar button), its tooltip and its name for a
/// screen reader `Wording.bookMarkButton`. A tap opens [BookMarkCard]
/// over the screen. While the art is not loaded, Material's book in the
/// disc's place.
class BookMark extends StatelessWidget {
  const BookMark({required this.book, this.size = bookMarkSize, super.key});

  final BookCase book;
  final double size;

  @override
  Widget build(BuildContext context) => IconButton(
    key: const ValueKey<String>('book-mark'),
    tooltip: words.bookMarkButton,
    // 48 pixels of touch round the disc.
    padding: EdgeInsets.all((48 - size - 4) / 2),
    onPressed: () {
      Sounds.play(Sfx.tap);
      showBookMarkCard(context, book);
    },
    icon: ValueListenableBuilder<Art?>(
      valueListenable: Art.loaded,
      builder: (context, art, _) {
        final image = art?.drawing(bookMarkDrawing);
        // The disc: the card's cream with a thin ink rim, so that the
        // drawing reads on the light band of a place's strip and on the
        // dark wood of the mode's top alike.
        return Container(
          key: const ValueKey<String>('book-mark-drawing'),
          width: size + 4,
          height: size + 4,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: UiArt.card,
            shape: BoxShape.circle,
            border: Border.all(color: UiArt.ink, width: 1.5),
          ),
          child: image == null
              ? Icon(Icons.menu_book, size: size * 0.8, color: UiArt.ink)
              : RawImage(
                  image: image,
                  // Whole in the disc: the drawing is larger than it.
                  fit: BoxFit.contain,
                  filterQuality: UiArt.iconFilter,
                ),
        );
      },
    ),
  );
}

/// Shows the card of [book] over the screen.
Future<void> showBookMarkCard(BuildContext context, BookCase book) =>
    showDialog<void>(
      context: context,
      builder: (context) => BookMarkCard(book: book),
    );

/// The card the book icon opens: the title line "Volume 1 · Edition 1 ·
/// Case 48" with an X at its right that closes the card, the sentence
/// under it, and the address of the site, underlined, which opens it in
/// the browser (`openLink`, the About card's; where nothing can open it the
/// address stays, and can be selected and copied). On the drawn paper card
/// when the art is there (APP-UX-012), else a plain dialog.
class BookMarkCard extends StatelessWidget {
  const BookMarkCard({required this.book, super.key});

  final BookCase book;

  static const Color linkBlue = Color(0xFF1F5FA8);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final body = Column(
      key: const ValueKey<String>('book-mark-card'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  words.bookMarkTitle(book.volume, book.edition, book.number),
                  key: const ValueKey<String>('book-mark-title'),
                  style: boldOf(theme.textTheme.titleMedium)
                      .copyWith(color: ink),
                ),
              ),
            ),
            IconButton(
              key: const ValueKey<String>('book-mark-close'),
              tooltip: words.closeButton,
              icon: Icon(Icons.close, color: ink),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          words.bookMarkBody(book.volume, book.edition, book.number),
          key: const ValueKey<String>('book-mark-body'),
          style: theme.textTheme.bodyLarge?.copyWith(color: ink),
        ),
        const SizedBox(height: 12),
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
        const SizedBox(height: 4),
      ],
    );
    if (!hasPanel(UiArt.panelCard)) {
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 12, 16),
          child: body,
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
