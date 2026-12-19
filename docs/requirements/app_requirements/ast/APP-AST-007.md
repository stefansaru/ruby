# APP-AST-007 — The Books Show the Drawings the App Shows

**Tags:** Assets, Art, Books
**Status:** ✅ Done (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every drawing in a printed book is a drawing the app shows for the same thing. The maps, the solved maps, the pictures of the words and the heads on the cards are drawn by the app's own widgets (`CaseGrid`, `TermPictureView`, `GridPictureView`, `pieceOf` and `PieceView`, in `test/book/book_test.dart`); no drawing of the board is read by the book run from its file. The picture of an object in a book's list of a place's objects is named by the app (`Art.bookArt`) and is the drawing the board of that place lays first for that kind: lying across (an L with its empty quarter top right), else its one-square drawing, the place's period's own where it has one. The glossary's picture of a kind is the board's first shared drawing. The first drawing of a long or cornered kind, `wide/<name>.png`, is the same file as the board's `wide/<name>_h1` (or `_ne1`) wherever that is drawn.

## Why
Owner, 2026-12-18, on page 14 of a draft book: the corner bench and the corner sofa on the glossary page showed old drawings, of a wrong perspective, that the board no longer used. Eight leftover `wide/<name>.png` files had survived the move of 2026-12-13 and were replaced that day. The owner asked to "ensure we have some requirements and tests to ensure that the same images used by the app, are reaching the same images in the book". Writing the test found one more: the Snow Train's list showed the shared train nose where its board (Storybook period) lays its own; since 2026-12-19 the books name the period's drawing.

## Acceptance Criteria
- [x] `wide/<name>.png` is byte-identical to the board's first drawing wherever that is drawn (`test/widgets/wide_base_test.dart`)
- [x] For every kind of every place of the packs, the file the books print is byte-identical to the board's first drawing in the place's period, and the glossary's picture to the board's first shared drawing (`test/widgets/book_drawings_test.dart`)
- [x] The book run draws with the app's widgets and reads no board drawing from its file (`test/widgets/book_drawings_test.dart`)
- [x] The doors and windows of a chapter's "What you will see" page are pieces of the chapter's own maps, as the board draws them in its walls, never the fallback drawings `objects/door*`, `window` (owner, 2026-12-19: "Latest pictures of objects/windows/doors must be used, not old drawings"; `test/book/book_openings_test.dart`)

## Implementation
`Art.bookArt` and `Art.wideName` (`lib/widgets/art.dart`); `drawingsOfObject` (`lib/widgets/term_picture.dart`); the `art` and `more` names of a chapter's objects in `test/book/book_test.dart`, read by `Pictures.thing` in `tool/make_book.py`.

## Related Tests
`test/widgets/wide_base_test.dart`, `test/widgets/book_drawings_test.dart`, `test/widgets/art_files_test.dart`, `test/book/book_openings_test.dart`.

## Related Requirements
APP-AST-006 (the art in periods), APP-L10N-004 (the books in every language).

## Related Docs
- [Books.md](../../../features/Books.md)
