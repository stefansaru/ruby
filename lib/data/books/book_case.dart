/// The shapes of the books' data in the app (docs/features/BookCodes.md;
/// GEN-082, GEN-083): a frozen case, an issued code, the place a code is
/// printed, and one volume and edition. Hand-written; the lists of them
/// are written by `tool/freeze_book.dart` (the frozen cases and
/// `book_codes.dart`) and by hand (`books.dart`).
library;

/// One case of a printed book as it was frozen: never changed after the
/// owner's approval of the final PDFs (GEN-083).
class FrozenBookCase {
  const FrozenBookCase({
    required this.number,
    required this.id,
    required this.tier,
    required this.size,
    required this.sha256,
    required this.text,
  });

  /// Its number in the book: "Case 48".
  final int number;

  /// The id on its first line: `book-detective-10-48`.
  final String id;

  /// The level it was made for: `tutorial` to `huge`.
  final String tier;

  /// Its first grid's size: "8x8".
  final String size;

  /// The SHA-256 of [text], as recorded in `book_codes.json`.
  final String sha256;

  /// The case in the text format of docs/Levels.md, as stored.
  final String text;
}

/// An issued code and the case it opens (GEN-082).
class BookCodeEntry {
  const BookCodeEntry({
    required this.code,
    required this.id,
    required this.mode,
  });

  /// Six digits, as a string: `507261`.
  final String code;

  /// The frozen case's id.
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

  /// Its frozen cases, in page order.
  final List<FrozenBookCase> cases;

  /// Frozen before the owner approved the final PDFs (2026-12-09).
  final bool draft;
}
