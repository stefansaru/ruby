/// The printed books in the app (docs/features/BookCodes.md; GEN-083): per
/// volume and edition its story and its cases. Hand-written: a new volume
/// or edition is added here once `tool/number_book.dart` has numbered it.
/// Volume 1 is Detective, 2 Cats, 3 Christmas (owner, 2026-12-08 night); a
/// later volume can be any story.
///
/// A book's cases are the packs' cases of its slots (`book-cat-03-11`),
/// made again with the packs on every regeneration (owner, 2026-12-11: "We
/// should have an homogenous set of grids for both the books and the app,
/// so it's ok to keep working on them, no need to freeze anything. I will
/// tell you when the release happens"), in the page order the codes record.
/// From 2026-12-09 until then they were frozen text in
/// `vol<vvv>_ed<eee>.dart`. All three editions are DRAFTS until the
/// owner's freeze at the release. A test holds this list to
/// `book_codes.json`.
library;

import '../cases.dart';
import 'book_case.dart';
import 'book_codes.dart';

export 'book_case.dart';
export 'book_codes.dart';

final List<BookEdition> bookEditions = <BookEdition>[
  BookEdition(
    volume: 1,
    edition: 1,
    mode: 'detective',
    cases: bookCasesOf(1, 1),
    draft: true,
  ),
  BookEdition(
    volume: 2,
    edition: 1,
    mode: 'cat',
    cases: bookCasesOf(2, 1),
    draft: true,
  ),
  BookEdition(
    volume: 3,
    edition: 1,
    mode: 'christmas',
    cases: bookCasesOf(3, 1),
    draft: true,
  ),
];

/// The cases of [volume], [edition] in page order: each place the codes
/// record (`bookAppearances`), the slot its code opens
/// (`bookCodeEntries`), and that slot's case in the packs. A place whose
/// slot no pack holds is left out (a test counts them).
List<PrintedCase> bookCasesOf(int volume, int edition) {
  final idOf = <String, String>{for (final e in bookCodeEntries) e.code: e.id};
  final places =
      bookAppearances
          .where(
            (BookAppearance a) => a.volume == volume && a.edition == edition,
          )
          .toList()
        ..sort((BookAppearance a, BookAppearance b) => a.number - b.number);
  return <PrintedCase>[
    for (final a in places)
      if (idOf[a.code] case final String id)
        if (_packed[id] case final String text)
          PrintedCase(
            number: a.number,
            id: id,
            tier: bookLevels[id]!,
            text: text,
          ),
  ];
}

/// Every book case of the packs by its id.
final Map<String, String> _packed = <String, String>{
  for (final pack in <List<String>>[
    ...casePacks.values,
    christmasPackCases,
    catPackCases,
  ])
    for (final text in pack)
      if (_idOf(text) case final String id when bookLevels.containsKey(id))
        id: text,
};

/// The id on the first line of [text].
String? _idOf(String text) {
  final first = text.trimLeft().split('\n').first.trim();
  return first.startsWith('case ') ? first.substring(5).trim() : null;
}
