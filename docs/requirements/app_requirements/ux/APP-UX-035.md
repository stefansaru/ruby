# APP-UX-035 — The Book Door: a Printed Case Opened by Its Code

**Tags:** UX, Books, Main page, Navigation, Copy
**Status:** 🟡 Built, not judged on a phone (2026-12-09; the codes are drafts until the owner approves the final PDFs)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A fourth door on the main page, **last, under Christmas**, labelled "Book" with the line "Play a case from the printed books.", in the main page's own colours (the Detective look) with pictures from the existing art (a bookshelf and the three stories' first finds) until the owner's art exists. It lands with the last mode's door, without a pop of its own.

Its page, "Cases from the books": "Type the 6-digit code in the case heading in the book." (owner, 2026-12-18; until then "printed under a case"), and a box with the number pad, its grey example `482-913` (reserved, never a code). The box shows the code as printed while it is typed: its hyphen comes with the fourth digit ("904-8"), and a code pasted with or without its hyphen shows "904-855" (owner, 2026-12-16, the player audit's F7: "Dash while typing"; until then the digits as typed; docs/features/BookCodes.md).

- While fewer than 6 digits are in: nothing (matching a part of a code would list hidden cases).
- At 6 digits that are a code: a card with the case's **empty map**, its title in the language in use and "Volume 1 · Detective · Case 48" (a tick once solved). A tap plays it.
- At 6 digits within 2 of a known code: "There might be a typo in that code. Check each digit." Any other 6 digits, or more than 6: "The game doesn't recognise this book code. Check the code or update the game." (owner, 2026-12-18, "Take all three": a near code is only maybe a typo, an unknown one may be a newer book's; until then "That code has a typing mistake." and "No book case has this code.") A character that is no digit: "A book code has only digits."
- Under the empty box, "Opened before" and the **last three book cases opened** as the same cards; they give way while anything is typed.

A book case is played **in its own story** (a Cats case with cats) **without changing the mode of the doors**, with hints as any case, with only that case: no "Next case". Its bar's line (a tap on the bar's top) is "Volume 1 · Case 48". **After solving: only "Back"**, to the page with the code still in the box and its card, now ticked. Ticks are kept by code under `solved.books`, so a case reprinted unchanged (the same code, GEN-082) is solved in every edition, and no door's list counts them.

**"Book code" in the three-dots menu** leads to the same page with the keyboard in the box; from the page itself or from a book case, back to that page. From a case that is unsolved and has someone placed it first asks "Leave this case? The people you placed will be lost." (Stay / Leave, the words of the lesson's question); with nobody placed, or solved, it goes at once, the page taking the case's place.

## Why
Owner, 2026-12-08 night, the approved concept v4 (`output/concepts/book_codes/concept.md`): the Book door last on the main page with a search box, the cases hidden otherwise; "Book code" in the menu leading there; the last three book cases under the box; the card with the empty map, the title and "Volume 1 · Detective · Case 48"; the main page's colours and an icon from existing art; after solving, "Back" to the Book door; the leave question approved. Owner, 2026-12-09 (`output/progress/rulings_20261209.md`): "Build NOW", and the English copy approved as proposed, translated into every language with ChatGPT's check. *Why its own story without the doors' mode:* a reader of the cat book opens a cat case from any door; the doors' ticks and lists must not change because of it.

## Acceptance Criteria
- [x] The door last on the main page, the page, the box with the number pad, the card at 6 digits, the three lines, the last three opened
- [x] The case in its own story, the doors' mode unchanged; only "Back" once solved, back to the box with the card ticked
- [x] "Book code" in the menu; the question from an unsolved case with someone placed
- [x] Every word in every language of the menu (ChatGPT's check: `output/translation/ai/book_codes_copy_chatgpt.md`)
- [x] The hyphen shown while typing, deleting and pasting (2026-12-16; `test/screens/book_screen_test.dart`, `test/engine/book_code_test.dart`)
- [ ] Seen on a phone
- [ ] The owner's art for the door and the menu entry

## Implementation
`lib/screens/book_screen.dart` (the page, `BookCaseCard` and the box's `BookCodeFormatter`, which applies `bookCodeAsTyped` of `lib/engine/book_code.dart`, 2026-12-16), `lib/services/book_cases.dart` (the lookup), the door in `lib/screens/home_screen.dart`, the entry and `leaveFirst` in `lib/screens/app_menu.dart`, `CaseScreen.book` in `lib/screens/case_screen.dart`, `askLeaveCase` in `lib/screens/ask_dialog.dart`, `Progress.bookSolved` and `Progress.bookRecent` in `lib/services/progress.dart`; the words `book*` and `caseLeaveAsk` of `Wording`.

## Related Tests
`test/screens/book_screen_test.dart`; `test/services/book_cases_test.dart`; `test/screens/book_shots_test.dart` (pictures, with RUBY_SHOTS).

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — the doors of the main page
- [APP-L10N-005](../l10n/APP-L10N-005.md) — the code printed in the book
