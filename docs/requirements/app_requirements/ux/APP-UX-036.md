# APP-UX-036 — A Book Icon on the Bar of a Case That Is in a Printed Book, Opening a Card That Names the Volume, Edition and Case

**Tags:** UX, Books, Case screen, Copy, Navigation
**Status:** 🟡 Built, not judged on a phone (2026-12-09; the English copy is PROPOSED, the other languages agent drafts; the icon is a stand-in until the owner's art)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
When the case being played is one of a printed book (its text is a book case, `lib/data/books/`: since 2026-12-11 a case of the packs that a book prints, frozen text until then), a **small book icon** stands on the case bar's **drawn top**: at the right end of the band that carries the place's strip or the mode's top (APP-UX-012, APP-UX-015), **over no button**, upright; in landscape at the **top of the side bar**, the buttons centred in the room under it (APP-UX-033). It shows **whether the case was opened from a level list, from the Book door or by code** (the screen finds the book case by the case's text, `BookCases.ofText`), and **never on a case of no book** or on a lesson. While the bar has no band (the art not loaded) it stands at the right end of the buttons' row, the buttons sharing out the rest.

A tap opens a **small card** in the game's style (the drawn paper card, APP-UX-012) with an **X** at the top right that closes it, and:

- the title line **"Volume 1 · Edition 1 · Case 48"**: the volume and edition of the book the case was first printed in (`BookEdition.volume`, `edition`) and its number there (`PrintedCase.number`);
- the sentence **"This level is in the printed book: Volume 1, Edition 1, Case 48. Find out more on our website."**;
- the link **jini.solutions/ruby**, underlined, which opens `https://jini.solutions/ruby` in the browser (url_launcher, as the About card's link, APP-UX-023); where nothing can open it the address stays on the card and can be selected.

The icon's tooltip and its name for a screen reader: **"In the printed book"**. Every word of it is in every language of the menu through the wording layer (`bookMarkButton`, `bookMarkTitle`, `bookMarkBody`, `bookEdition`); the address is not translated. **The English is PROPOSED copy** awaiting the owner's approval; the other languages are agent drafts nobody has read (TODO 142). The icon is the menu's bookshelf drawing (`objects/bookshelf`, the "Book code" entry's picture) on a cream disc, until the owner's art exists (TODO 270 (d)).

## Why
Owner, 2026-12-09 (TODO 285): "a book icon should appear at the top, in the area with the rectangle containing the per-location design"; tapped, "a popup with an X, 'this level is available in the book ... volume/edition/case ... Find out more on our website', a link to jini.solutions/ruby". *Why by the case's text and not by the way it was opened:* the book cases are to join the game's lists (TODO 284), and a reader who finds a case in a list should learn it is in the book as much as one who typed its code. *Why over no button:* the owner's rule for the bar, "already too crowded" (APP-UX-012).

## Acceptance Criteria
- [x] The icon on a book case opened by code, and on the same case opened from a pack of one with no book given; none on a pack case
- [x] A tap opens the card with the title line, the sentence and the address; the address opens the site; the X closes it
- [x] With the art, at 360x780, 412x915 and 915x412: the icon inside the bar, above the buttons' row (portrait) or over it (landscape), covering no button
- [x] Every word in every language of the menu (agent drafts; the catalogue and `where_seen` know them)
- [ ] The English copy approved by the owner
- [ ] Seen on a phone
- [ ] The owner's art for the icon

## Implementation
`lib/screens/book_mark.dart` (`BookMark`, `BookMarkCard`, `showBookMarkCard`, `bookSite`), `CaseBar.bookMark` in `lib/screens/case_bar.dart`, `inBook` in `lib/screens/case_screen.dart`, `BookCases.ofText` in `lib/services/book_cases.dart`; the words `bookMarkButton`, `bookMarkTitle`, `bookMarkBody` and `bookEdition` of `Wording`.

## Related Tests
`test/screens/book_mark_test.dart`.

## Related Requirements
- [APP-UX-035](APP-UX-035.md) — the Book door and a case opened by its code
- [APP-UX-012](APP-UX-012.md) — the drawn bar and its top
- [APP-UX-033](APP-UX-033.md) — the bar on the left in landscape
- [APP-UX-023](APP-UX-023.md) — the About card's link to the studio's site
