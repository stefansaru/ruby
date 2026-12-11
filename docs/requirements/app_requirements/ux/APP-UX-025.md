# APP-UX-025 — No Case Titles: the Number, and the Find Once Solved

**Tags:** UX, Lists, Progression, Books
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
No screen and no book shows a case's title ("The Peculiar Ruby in the Bakery").

- **A row of a level's list** (owner's ruling "Number only"): its number on the mode's disc and the line it had under the title ("Home · 5x5 · 4 people", `packLine`), now its only line; **nothing at its right while unsolved** (the arrow of before is gone).
- **A solved row shows its find** where the seal with the green tick was: the drawing of the thing found in that case, as the case told it (`findFor`, `findDrawing`): the lost thing in Detective (`things/<key>`), the cats' find in Cats (`things/<key>`, the mouse its own figure `cats/victim`), what was lost in Christmas (`christmas/lost_<key>`). 40 pixels, drawn crisp; read aloud as "Solved" (`solvedMark`). While the art is not loaded, the seal of before.
- **The Tutorial tab keeps its lessons' titles** ("The First Case", "Rows and Columns"; the agent's reading, 2026-12-05): they name what each lesson teaches and are written by hand, not made up. A solved lesson shows its find too.
- **The case bar** says "Case 12 · Easy" where the title was (APP-UX-022).
- **The books** (tool/make_book.py, docs/features/Books.md): a case's pages and its solution are headed "Case 12" (`Wording.bookCase`, in the book's language since 2026-12-08); the contents name the case's place where its title was.
- **The titles are gone from the data too** since 2026-12-11, night (owner, batch 6: "retire the case titles"; GEN-033): the generator writes none and no case text of a pack has a `title` line; only a lesson keeps its title. From 2026-12-05 until then the generator still wrote one per case that nothing showed.

## Why
Owner, 2026-12-05: "please remove the level titles, they are nonsense anyway. Instead of the medal with green tick, we should put the image of the actual object that was found in the level select windows." Ruled the same day: "The things that are found are shown instead of the medal when a level is solved. The titles leave the books too. The level list will look cleaner."; the row "Number only"; the case bar "Case 12 · Easy". *Why keep them in the data* (the brief of 2026-12-05): GEN-033 and the packs are left as they are rather than regenerated; a later round may drop them.

## Acceptance Criteria
- [x] A row has no title and nothing at its right while unsolved; solved, the find of its case in its mode, the tick only while the art is not loaded (`test/screens/play_test.dart`, `test/screens/find_rows_test.dart`)
- [x] The find of a row is the find of its case, in each mode, and each has a drawing (`test/screens/find_rows_test.dart`)
- [x] The bar says "Case 12 · Easy" (`test/screens/case_bar_test.dart`)
- [x] The books print no title (`test/book/book_titles_test.dart`)
- [x] Seen in pictures of the three modes at 411x914 (`output/round_1205/`)
- [ ] Judged on a phone by the owner

## Implementation
`_rowEnd`, `findRowSize`, `_PackList` in `lib/screens/home_screen.dart`; `findDrawing` in `lib/widgets/art.dart`; `findFor` in `lib/engine/story.dart`; `CaseHeader.lost` in `lib/engine/case_text.dart`; `caseBarLine` in `lib/screens/case_bar.dart`; `tierInId` in `lib/engine/tier.dart`; `Book.case_head` in `tool/make_book.py` (from `caseHeads` of book.json).

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — the lists behind the doors
- [APP-UX-022](APP-UX-022.md) — the line under the case bar
- [GEN-033](../../gen/GEN-033.md) — a case has no title, a lesson its own

## Related Docs
- [features/Books.md](../../../features/Books.md)
