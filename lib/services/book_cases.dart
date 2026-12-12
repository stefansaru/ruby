import 'package:flutter/foundation.dart';

import '../data/books/books.dart';
import '../engine/book_code.dart';
import '../engine/wording.dart';

/// A case of a printed book, found by its code (docs/features/BookCodes.md;
/// APP-UX-035): the case of the packs and where it is printed first, "Volume 1 ·
/// Detective · Case 48". The code alone cannot know which edition the
/// reader holds; a slot reprinted keeps its code (GEN-082), so
/// the first place it was printed names it.
class BookCase {
  const BookCase({
    required this.code,
    required this.volume,
    required this.edition,
    required this.number,
    required this.mode,
    required this.text,
  });

  /// Six digits: `507261`.
  final String code;
  final int volume;
  final int edition;
  final int number;

  /// The story it is told in, whatever door is in use.
  final Mode mode;

  /// The case text, as its pack holds it.
  final String text;

  /// "Volume 1 · Detective · Case 48", in the language in use.
  String get cardLine => words.bookCardLine(volume, mode, number);

  /// "Volume 1 · Case 48", the case bar's line.
  String get barLine => words.bookBarLine(volume, number);
}

/// What the box of the Book door says of what was typed.
typedef BookLookup = ({
  /// The digits read, as typed.
  String digits,

  /// A character that is no digit or too many digits, when there is one.
  BookCodeFault? fault,

  /// A finished code (6 digits): found, a typing mistake or unknown; null
  /// while fewer are in.
  BookCodeMatch? match,

  /// The case, when found.
  BookCase? found,
});

/// The codes of the printed books the app knows (GEN-082), read from the
/// generated `lib/data/books/book_codes.dart` and the books' cases in the
/// packs.
abstract final class BookCases {
  /// Every known code and its case.
  static final Map<String, BookCase> byCode = index(
    bookCodeEntries,
    bookAppearances,
    bookEditions,
  );

  /// The cases of [entries], each named by its first appearance in
  /// [appearances] (the lowest volume, then edition, then case), its text
  /// taken from [editions].
  @visibleForTesting
  static Map<String, BookCase> index(
    List<BookCodeEntry> entries,
    List<BookAppearance> appearances,
    List<BookEdition> editions,
  ) {
    final texts = <String, String>{
      for (final e in editions)
        for (final c in e.cases) c.id: c.text,
    };
    final first = <String, BookAppearance>{};
    for (final a in appearances) {
      final had = first[a.code];
      if (had == null ||
          (
                a.volume,
                a.edition,
                a.number,
              ).compareTo((had.volume, had.edition, had.number)) <
              0) {
        first[a.code] = a;
      }
    }
    return <String, BookCase>{
      for (final e in entries)
        if ((first[e.code], texts[e.id]) case (
          final BookAppearance a,
          final String text,
        ))
          e.code: BookCase(
            code: e.code,
            volume: a.volume,
            edition: a.edition,
            number: a.number,
            mode: Mode.values.byName(e.mode),
            text: text,
          ),
    };
  }

  /// The case of [code], or null.
  static BookCase? of(String code) => byCode[code];

  /// Every case as each book prints it, by volume, edition and page order:
  /// the list the Book page's filter shows (owner, 2026-12-12; APP-UX-041).
  /// A case reprinted unchanged is listed under every printing, with the
  /// same code.
  static final List<({BookCase book, String tier})> printed = printings(
    bookEditions,
    bookAppearances,
  );

  /// The cases of [editions] as printed, each with its code from
  /// [appearances], its story from its edition, and its level.
  @visibleForTesting
  static List<({BookCase book, String tier})> printings(
    List<BookEdition> editions,
    List<BookAppearance> appearances,
  ) {
    final codeAt = <(int, int, int), String>{
      for (final a in appearances) (a.volume, a.edition, a.number): a.code,
    };
    final sorted = <BookEdition>[...editions]
      ..sort(
        (BookEdition a, BookEdition b) =>
            a.volume != b.volume ? a.volume - b.volume : a.edition - b.edition,
      );
    return <({BookCase book, String tier})>[
      for (final e in sorted)
        for (final c in e.cases)
          if (codeAt[(e.volume, e.edition, c.number)] case final String code)
            (
              book: BookCase(
                code: code,
                volume: e.volume,
                edition: e.edition,
                number: c.number,
                mode: Mode.values.byName(e.mode),
                text: c.text,
              ),
              tier: c.tier,
            ),
    ];
  }

  /// Every known case by its text, trailing whitespace dropped
  /// (TODO 285; APP-UX-036): a case being played is a book case when its
  /// text is one of them, whether it was opened from a level list, from the
  /// Book door or by code. The case's text names it, not its id: a pack's
  /// copy of a book case (TODO 284) is the same text.
  static final Map<String, BookCase> byText = <String, BookCase>{
    for (final b in byCode.values) b.text.trimRight(): b,
  };

  /// The book case whose text is [text], or null for a case of no
  /// printed book.
  static BookCase? ofText(String text) => byText[text.trimRight()];

  /// Reads what the player typed (APP-UX-035): nothing to say while fewer
  /// than six digits are in; at six, the case or why there is none; a
  /// character that is no digit at once; more than six digits are a code of
  /// no book this app knows.
  static BookLookup lookup(String typed) {
    final read = normaliseBookCode(typed);
    if (read.fault != null) {
      return (digits: read.digits, fault: read.fault, match: null, found: null);
    }
    if (read.digits.length < bookCodeLength) {
      return (digits: read.digits, fault: null, match: null, found: null);
    }
    final match = classifyBookCode(read.digits, byCode.keys);
    return (
      digits: read.digits,
      fault: null,
      match: match,
      found: match == BookCodeMatch.found ? byCode[read.digits] : null,
    );
  }
}

extension on (int, int, int) {
  int compareTo((int, int, int) other) {
    if ($1 != other.$1) return $1.compareTo(other.$1);
    if ($2 != other.$2) return $2.compareTo(other.$2);
    return $3.compareTo(other.$3);
  }
}
