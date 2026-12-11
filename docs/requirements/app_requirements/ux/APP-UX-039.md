# APP-UX-039 — A Case Named by Its Number, Level and App Code, Never Its Title; "Book Code" During a Case Opens the Book Icon's Card, With "Play a Grid From a Book"

**Tags:** UX, Books, Case screen, Lists, Copy, Navigation
**Status:** 🟡 Built, not judged on a phone (2026-12-11; "Play a grid from a book" is the owner's English, the other new English PROPOSED, the other languages agent drafts)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**The name.** Everywhere the game names a case it says **"Case 26 · Easy"**: its number in its level's list and the level's shown name (`Wording.caseLine`), found by the case's id in the packs of every door (`casePlace`, `lib/services/packs.dart`), so that a book case says the same whether it was opened from a level list, from the Book door or by its code. A case of a printed book adds **"App code 482-913"** (`Wording.appCodeLine`, the books' own `BookLine.appCode`). A case's **title is never shown**: the generator still writes one into the packs, and nothing reads it for the player (TODO, its retirement would remake every pack). A case made on request says its level alone ("Easy"); a lesson keeps its title, which names what it teaches (APP-UX-025); a case that says no level (a test's own) is "Case 1".

- *Under the case bar* (APP-UX-022), when its top is tapped: "Case 26 · Easy" and, on a book case, "App code 482-913" on a second line. Until 2026-12-11 a book case showed its title there (its id, `book-detective-10-48`, names no level), and one opened by its code "Volume 1 · Case 48".
- *A level's list*: the row's number and line as before (APP-UX-025); a book case's row has "App code 482-913" under its line (in a tile, under the size and count).
- *The Book door's card*: "Case 26 · Easy" in bold where the title was, then "Volume 1 · Detective · Case 48", then "App code 482-913".
- *The solved card*: no name and no title (as before).
- *The printed books*: unchanged, they print no title since 2026-12-05 and head a case "Case 12" (its number in the book), its level line and its app code (docs/features/Books.md).

**"Book code" during a case.** In the three-dots menu of a case, "Book code" opens **the same card as the book icon** (APP-UX-036), and the icon's card is that card too: the title line "Volume 1 · Edition 1 · Case 48"; under it the case's name "Case 26 · Easy" and "App code 482-913"; the sentence; the address; and a full-width button **"Play a grid from a book"**. On a case of no book the card's title is the case's name, its sentence "This case is not in a printed book.", with no code and no address, and the same button. The button asks **"Quit the current case?"** with **No** and **Yes** (not asked on a solved case); No keeps the card over the case; Yes closes it and goes to the **Book door's page, the box ready**, in the case's place (back from it goes where the case came from), or back to that page when the case was opened from it. On the main page, a list and the Book page itself "Book code" still opens the page at once (APP-UX-035).

Every word is in every language of the menu through the wording layer: `appCodeLine` (from `BookLine.appCode`, already in every language), `bookNotInBook`, `bookPlayFromBook`, `bookQuitAsk`, `yesButton`, `noButton`.

## Why
The owner, 2026-12-11, the phone review of the Detective redraw: "In the Detective case 'The lost pocket watch in the cafe' please remove these titles, and just use the Case number and the difficulty level and the App Code", settled by multiple choice as everywhere a case is named. "When clicking book code from the menu, during a game, we should show the same window as when you click the book icon. In that window we should show the App code too. We should have a button 'Play a grid from a book' which would ask you if you want to quit the current game. If so, then navigate to the page where you input the book code." *Why by the id and not the index the screen was given:* a case opened by its code is played as a pack of one, and its number in its list is still its name. *Why the question even with nobody placed:* the owner's words ask it; from 2026-12-09 until 2026-12-11 the menu left the case for the page asking "Leave this case? The people you placed will be lost." only with someone placed (`caseLeaveAsk`, kept in the languages until the owner rules on it).

## Acceptance Criteria
- [x] The bar's line, the Book door's card and a list's row name a book case "Case N · Level" with its app code, and never its title
- [x] The solved card shows no title
- [x] "Book code" in a case's menu opens the card with the code on a book case, the "not in a book" card on another; the icon opens the same card
- [x] "Play a grid from a book" asks; No keeps the case, Yes goes to the page with the box ready, in the case's place
- [x] Every new word in every language (agent drafts; the catalogue and `where_seen` know them)
- [ ] The proposed English approved by the owner
- [ ] Seen on a phone

## Implementation
`caseName` and `caseBarLine` in `lib/screens/case_bar.dart`; `casePlace` in `lib/services/packs.dart`; `BookMarkCard`, `showBookMarkCard` and `BookMark.onOpen` in `lib/screens/book_mark.dart`; `_bookCard` in `lib/screens/case_screen.dart`; `AppMenu.onBookCode` in `lib/screens/app_menu.dart`; `askQuitCase` in `lib/screens/ask_dialog.dart`; `BookCaseCard` in `lib/screens/book_screen.dart`; the list rows in `lib/screens/home_screen.dart`.

## Related Tests
`test/screens/case_names_test.dart`, `test/screens/case_bar_test.dart`, `test/screens/book_screen_test.dart`.

## Related Requirements
- [APP-UX-022](APP-UX-022.md) — the line under the bar
- [APP-UX-025](APP-UX-025.md) — no case titles in the lists
- [APP-UX-035](APP-UX-035.md) — the Book door and a case opened by its code
- [APP-UX-036](APP-UX-036.md) — the book icon and its card
