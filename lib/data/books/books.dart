/// The printed books in the app (docs/features/BookCodes.md; GEN-083): per
/// volume and edition its story and its frozen cases. Hand-written: a new
/// volume or edition is added here once `tool/freeze_book.dart` has frozen
/// it. Volume 1 is Detective, 2 Cats, 3 Christmas (owner, 2026-12-08
/// night); a later volume can be any story.
///
/// All three editions are DRAFTS of edition 1 (2026-12-09): frozen from the
/// books of that night so that their codes can be printed in the proofs;
/// frozen again if a case changes, and final when the owner approves the
/// final PDFs. A test holds this list to `book_codes.json`.
library;

import 'book_case.dart';
import 'vol001_ed001.dart';
import 'vol002_ed001.dart';
import 'vol003_ed001.dart';

export 'book_case.dart';
export 'book_codes.dart';

const List<BookEdition> bookEditions = <BookEdition>[
  BookEdition(
    volume: 1,
    edition: 1,
    mode: 'detective',
    cases: vol001Ed001,
    draft: true,
  ),
  BookEdition(
    volume: 2,
    edition: 1,
    mode: 'cat',
    cases: vol002Ed001,
    draft: true,
  ),
  BookEdition(
    volume: 3,
    edition: 1,
    mode: 'christmas',
    cases: vol003Ed001,
    draft: true,
  ),
];
