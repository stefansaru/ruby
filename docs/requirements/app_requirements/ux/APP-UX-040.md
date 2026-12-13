# APP-UX-040 — A Filter on Each Mode's List: Location and Size Inside Each Level Tab, and "Hide Grids"

**Tags:** UX, Lists, Modes, Navigation, Persistence, Copy
**Status:** 🟡 Built, not judged on a phone (2026-12-12; the English PROPOSED, the other languages agent drafts; the funnel icon drawn by the agent)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**The icon.** The bar of each mode's list (Detective, Cats, Christmas; APP-UX-017) has a **filter icon** left of the menu: a drawn funnel in the bar icons' style (`ui/icon_filter`, cream face, near-black outline, 32 x 32 art pixels drawn 4 x 4; `FilterButton`), its tooltip "Filter". While a filter is on, a **dot** of the mode's accent with a dark rim sits on its top right corner.

**The sheet.** The icon opens a sheet from the bottom on the cards' paper with a 2-pixel line of the mode's ink round it (`showFilterSheet`): the heading "Filter", **Clear** (greyed while nothing is chosen), the switch **"Hide grids"**, and a row of chips per field, each chip on or off (several may be on at once):

- **Location**: the places of the cases of the level on show, by their names in the language in use, alphabetical.
- **Size**: the grid sizes of that level ("6x6", "6x6 + 6x6" for a case of two grids), smallest first.
- **Book** (since 2026-12-13, owner: "the filter should be able to filter based on 'From book' check, similar to hide grids", then three options, not a switch): directly under "Hide grids", three chips of which **one** is always chosen: **"Any"** (the default, every case), **"From the book"** (only the cases printed in the books, those with the book icon, GEN-085, `BookCases.ofText`) and **"Not from the book"** (the others). A tap on the chosen chip changes nothing; Clear sets it back to Any; the dot shows while it is not Any. Kept with the rest of the mode's filter (`book=yes` / `book=no` in `filter.<mode>`, nothing for Any; `BookOrigin`).

A chip chosen in one level that the level on show lacks is still offered there, so that it can be let go. On the Tutorial tab the sheet offers the places and sizes of every level. A tap on a chip changes the list at once; the sheet closes by a drag down or a tap outside.

**The level tabs stay** (owner's answer: "the level tabs stay in the modes, the filter inside each tab offers location and size"): the difficulty is the tab. The filter applies in every level tab of the mode; the Tutorial tab's lessons are not filtered. A case shows when it passes every field (an empty field lets all through). The rows keep their numbers ("12", the case's number in its level), so a filtered list has gaps in its numbers, and a case opened from it still has "Next case" through the whole level.

**"Generate a random case" follows the filter** (since 2026-12-14, owner: "'Generate a random case' uses the filter's location (and size) when a filter is set in that mode's list, otherwise as today"): while the mode's filter has places or sizes, the button under a level tab (and "Generate another" on a random case of that mode) makes a case whose place is one of the chosen places and whose grids one of the chosen sizes of that level (GEN-105); a chosen field that leaves nothing in that level is let go. The Book field plays no part (a case made on request is never printed). A case made ahead (APP-GAM-018) is taken only when it passes the filter; otherwise one is made then, with the line that says so.

**Nothing left.** A level the filter leaves empty shows one line, "No case matches this filter.", and a **Clear** button (the drawn button) that clears the mode's filter.

**Remembered.** Each mode's filter (its Book choice too) is kept on the device (`filter.<mode>`, `ListFilters`), read again at the next start; the three modes' filters are separate.

**"Hide grids"** (owner: "Add a button "Hide grids" that hides (default, currently) the maps"): on by default, the rows as they were. Off, each row of a level shows a **small board picture** beside its number, 80 x 80 (`rowPictureSize`), as the Book page's cards show their map (`CasePicture`, which those cards now use too): the first grid without the numbers round it, nobody placed; a **solved** case is drawn **solved**, everyone where the solution puts them. Beside it the place over the size and count (and a book case's app code), and the find once solved. In tiles (a wider screen) the same row. The choice is one for all the lists, kept on the device (`hide_grids`).

## Why
Owner, 2026-12-12 night, TODO "Filters and Recent": "Add a filter in each window of the mode (detective mode, cat mode, christmas mode) that shows a filter icon in the same style as the rest of our UI. Please allow filtering by location, difficulty and size. Add a button "Hide grids" that hides (default, currently) the maps. The interface of the modes should be similar to the one with the book. ... Ensure it's specified implemented and tested." Owner, 2026-12-14: "'Generate a random case' uses the filter's location (and size) when a filter is set in that mode's list, otherwise as today." Answers to the multiple choice: a pixel filter icon on the bar opens a bottom sheet with chips per field (multi-select) and Clear, a dot on the icon while a filter is on; the level tabs stay, the filter inside each tab offers location and size; "Hide grids" on by default; grids shown = a small board picture beside each case's name, as on the book page (solved ones solved).

The agent's choices (2026-12-12): "Hide grids" stands in the filter sheet, not as a second icon on the bar, so that the bar keeps two icons and the History mode's door has the room it needs later; the chips are the level's own places and sizes (with any chosen ones), so that a chip never leads to an empty list by itself; the filter is per mode, not per level, so that "Cabin" stays chosen from Easy to Hard; the rows keep their numbers because the number is the case's name ("Case 12 · Easy", APP-UX-039); 80 pixels for the picture, by looking at pictures at 360 wide: the place still fits on the row's first line beside it.

## Acceptance Criteria
- [x] The icon on each mode's bar, the sheet with Location, Size and "Hide grids", chips multi-select, the list filtered at once, the dot while on, Clear (`test/screens/filters_recent_test.dart`)
- [x] A level left empty: the line and Clear (`test/screens/filters_recent_test.dart`)
- [x] Each mode's filter and "Hide grids" kept on the device, read again at the next start (`test/screens/filters_recent_test.dart`)
- [x] "Hide grids" on by default; off, the board picture in every row, a solved case solved; no overflow at 360x640 (`test/screens/filters_recent_test.dart`)
- [x] The Book field: its three chips under "Hide grids", each keeping its cases, the dot while not Any, Clear back to Any, kept per mode (`test/screens/book_origin_filter_test.dart`, 2026-12-13)
- [x] "Generate a random case" asks for the filter's places and sizes; a case made ahead that does not pass is kept, not taken (`test/screens/filters_recent_test.dart`, `test/services/ready_cases_test.dart`, `test/gen/random_filter_test.dart`, 2026-12-14)
- [x] Every new word in every language of the menu (`test/lang/`)
- [ ] Seen on the emulator in English, Romanian and Polish, upright and on its side (`output/scratch/more64/`)
- [ ] The English approved by the owner; each language read by a native speaker (TODO 142)
- [ ] The owner's drawing of the filter icon, if he wants another
- [ ] Judged on a phone

## Implementation
`FilterButton`, `showFilterSheet`, `FilterField`, `NoMatch` in `lib/screens/filter_sheet.dart`; `_openFilter`, `_PackList`, `_PictureRow`, `sortedSizes`, `rowPictureSize` in `lib/screens/home_screen.dart`; `CaseFilter`, `ListFilters` in `lib/services/list_filter.dart` (read by `Progress.init`); `headersOf` in `lib/services/packs.dart`; `CasePicture` in `lib/widgets/case_picture.dart`; `UiArt.filter`, `assets/art/ui/icon_filter.png`; the words `filterButton`, `filterLocation`, `filterSize`, `filterClear`, `filterNoMatch`, `hideGrids`, `filterBook`, `filterAnyBook`, `filterFromBook`, `filterNotFromBook` of `Wording` (the three chips' English PROPOSED 2026-12-13, the other languages agent drafts); `BookOrigin` in `lib/services/list_filter.dart`.

## Related Tests
`test/screens/filters_recent_test.dart`, `test/screens/book_origin_filter_test.dart`, `test/widgets/case_picture_cache_test.dart`.

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — the doors and their lists
- [APP-UX-025](APP-UX-025.md) — a row's number, and the find once solved
- [APP-UX-035](APP-UX-035.md) — the Book page's card and its map
- [APP-UX-041](APP-UX-041.md) — the Book page's filter
- [APP-UX-042](APP-UX-042.md) — the Recent door
