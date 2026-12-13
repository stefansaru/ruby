# APP-UX-041 — A Filter on the Book Page: Book, Edition, Difficulty, Location

**Tags:** UX, Books, Lists, Persistence, Copy
**Status:** 🟡 Built, not judged on a phone (2026-12-12; the English PROPOSED, the other languages agent drafts)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The Book page (APP-UX-035) has the same **filter icon** on its bar as the mode lists (APP-UX-040), with its dot while a filter is on, opening the same sheet with four fields of chips, several on at once, and Clear:

- **Book**: each volume with its story, "Volume 1 · Detective", "Volume 2 · Cats", "Volume 3 · Christmas" (`Wording.bookFilterName`).
- **Edition**: "Edition 1" (one edition of each volume so far).
- **Difficulty**: the levels the printed cases have, easiest first.
- **Location**: the places of the printed cases, alphabetical.

No "Hide grids" here: a book case's card always shows its map.

**What it lists.** With nothing typed in the box and a filter on, the page lists under the box every printed case the filter lets through (`BookCases.printed`: each volume and edition in page order), as the cards of APP-UX-035 (its map, "Case 26 · Easy", "Volume 1 · Detective · Case 48", its app code, the tick once solved); a tap plays it as a book case. They take the place of "Opened before" while the filter is on. A filter that lets nothing through shows "No case matches this filter." and Clear. With no filter, since 2026-12-13, the page lists every printed case the same way, under the last three opened (owner, 2026-12-13 morning: the book page lists all the book's cases until a filter is set); before, the box and the last three opened only. Typing a code still shows that code's card, whatever the filter.

**Remembered** on the device (`filter.book`).

## Why
Owner, 2026-12-12 night, TODO "Filters and Recent": "The book page should also have a filter, and allow you to filter by book, edition, difficulty, location similar to how you filter in the modes." Answer: the book page's sheet has book, edition, difficulty, location.

The agent's choice (2026-12-12, replaced by the owner's answer of 2026-12-13 above): the cases were listed only while a filter was on, so the page a reader opens is still the box of APP-UX-035 (whose concept hid the cases behind their codes); a reader who asks for "Volume 2, Easy" gets that list. The book cases also stand in the level lists with a book icon (GEN-085), so the list hides nothing a player could not already see.

## Acceptance Criteria
- [x] The icon, the sheet with Book, Edition, Difficulty and Location, the cards of the cases it lets through, the dot (`test/screens/filters_recent_test.dart`)
- [x] Nothing let through: the line and Clear; Clear brings the page back as it was (`test/screens/filters_recent_test.dart`)
- [x] Kept on the device (`test/screens/filters_recent_test.dart`)
- [ ] Seen on the emulator (`output/scratch/more64/`)
- [ ] The English approved by the owner
- [ ] Judged on a phone

## Implementation
`_openFilter` and the list in `lib/screens/book_screen.dart`; `BookCases.printed` in `lib/services/book_cases.dart`; `BookFilter` and `ListFilters.book` in `lib/services/list_filter.dart`; the sheet of `lib/screens/filter_sheet.dart`; the words `filterBook`, `filterEdition`, `filterDifficulty`, `bookFilterName`.

## Related Tests
`test/screens/filters_recent_test.dart`.

## Related Requirements
- [APP-UX-035](APP-UX-035.md) — the Book door and its page
- [APP-UX-040](APP-UX-040.md) — the mode lists' filter
