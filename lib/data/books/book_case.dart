/// The shapes of the books' data in the app (docs/features/BookCodes.md;
/// GEN-082, GEN-083): a case of a book, an issued code, the place a code is
/// printed, and one volume and edition. Hand-written; the lists of codes
/// and places are written by `tool/number_book.dart` (`book_codes.dart`),
/// the books by hand (`books.dart`).
library;

/// One case of a printed book: a case of the packs, made again with them
/// (owner, 2026-12-11: "no need to freeze anything"), at its place in the
/// book. Until 2026-12-11 a frozen text (`FrozenBookCase`).
class PrintedCase {
  const PrintedCase({
    required this.number,
    required this.id,
    required this.tier,
    required this.text,
  });

  /// Its number in the book: "Case 48".
  final int number;

  /// The id on its first line, its book slot: `book-detective-10-48`.
  final String id;

  /// The level it is made for: `tutorial` to `huge`.
  final String tier;

  /// The case in the text format of docs/Levels.md, as its pack holds it.
  final String text;
}

/// An issued code and the book slot it opens (GEN-082).
class BookCodeEntry {
  const BookCodeEntry({
    required this.code,
    required this.id,
    required this.mode,
  });

  /// Six digits, as a string: `507261`.
  final String code;

  /// The book slot's id.
  final String id;

  /// The story it is told in: `detective`, `cat` or `christmas`.
  final String mode;
}

/// Where a code is printed: case [number] of [volume], [edition].
class BookAppearance {
  const BookAppearance({
    required this.volume,
    required this.edition,
    required this.number,
    required this.code,
  });

  final int volume;
  final int edition;
  final int number;
  final String code;
}

/// One volume and edition of a printed book in the app.
class BookEdition {
  const BookEdition({
    required this.volume,
    required this.edition,
    required this.mode,
    required this.cases,
    this.draft = false,
  });

  final int volume;
  final int edition;

  /// The story it is told in: `detective`, `cat` or `christmas`.
  final String mode;

  /// Its cases, in page order.
  final List<PrintedCase> cases;

  /// Numbered before the owner's freeze at the release (2026-12-09).
  final bool draft;
}
