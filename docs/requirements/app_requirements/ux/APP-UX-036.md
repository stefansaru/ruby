# APP-UX-036 — A Book Icon on the Bar of a Case That Is in a Printed Book, Opening a Card That Names the Volume, Edition and Case

**Tags:** UX, Books, Case screen, Copy, Navigation
**Status:** 🟡 Built, not judged on a phone (2026-12-09; the tables and the new icon 2026-12-13; the English copy is PROPOSED, the other languages agent drafts; the icon is the agent's drawing until the owner's art)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
When the case being played is one of a printed book (its text is a book case, `lib/data/books/`: since 2026-12-11 a case of the packs that a book prints, frozen text until then), a **small book icon** stands on the case bar's **drawn top**: at the right end of the band that carries the place's strip or the mode's top (APP-UX-012, APP-UX-015), **over no button**, upright; in landscape at the **top of the side bar**, the buttons centred in the room under it (APP-UX-033). It shows **whether the case was opened from a level list, from the Book door or by code** (the screen finds the book case by the case's text, `BookCases.ofText`), and **never on a case of no book** or on a lesson. While the bar has no band (the art not loaded) it stands at the right end of the buttons' row, the buttons sharing out the rest.

**The icon** (since 2026-12-13): **one closed book** drawn in the bar icons' style (`ui/icon_book`: cream face, near-black outline, 32 x 32 art pixels drawn 4 x 4, drawn by the agent with `tool/draw_book_icon.py` until the owner's own exists), **28 logical pixels, on no disc**, its centre where the disc's was; the menu's "Book code" entry shows the same drawing. From 2026-12-09 to 2026-12-13 it was the menu's bookshelf (`objects/bookshelf`) on a cream disc.

A tap opens a **small card** in the game's style (the drawn paper card, APP-UX-012), since 2026-12-13 **two tables**, each row a label at the left and its value at the right between thin ink rules, the values of both tables in one column:

- the heading **"Book"** with an **X** at its right that closes the card, then the rows **Title** (the book's title as the books print it, `appTitle`: today "Ruby Detective Sudoku"), **Volume**, **Edition** (the book the case was first printed in, `BookEdition.volume`, `edition`), **Case** (its number there, `PrintedCase.number`) and **App code** (the code a reader types in "Book code", "482-913");
- the heading **"App"**, then **Mode** (Detective, Cats or Christmas), **Difficulty** (the level's name) and **Case** (its number in that level's list, `casePlace`); the last two only where the case stands in a list;
- the line **"Find out more on our website."** and the link **jini.solutions/ruby**, underlined, which opens `https://jini.solutions/ruby` in the browser (url_launcher, as the About card's link, APP-UX-023); where nothing can open it the address stays on the card and can be selected;
- in a case, the button "Play a grid from a book" (APP-UX-039).

**No Page row**, although the owner listed it: the app records no page. Each language's book lays out its own pages (`tool/make_book.py` fits the words' pages and the 6x6 spreads per language and per print size), so one case has a different page in each, and nothing the app ships says which. Until 2026-12-13 the card had a title line "Volume 1 · Edition 1 · Case 48", the case's name, its app code and the sentence "This level is in the printed book: Volume 1, Edition 1, Case 48. Find out more on our website.", which said the volume, edition and case twice.

The icon's tooltip and its name for a screen reader: **"In the printed book"**. Every word of it is in every language of the menu through the wording layer (`bookMarkButton`, `bookFact`, `bookMoreOnSite`); the address and the title are not translated. **The English labels are PROPOSED copy** (the owner named them; "Find out more on our website" is the owner's), the other languages agent drafts nobody has read (TODO 142).

## Why
Owner, 2026-12-09 (TODO 285): "a book icon should appear at the top, in the area with the rectangle containing the per-location design"; tapped, "a popup with an X, 'this level is available in the book ... volume/edition/case ... Find out more on our website', a link to jini.solutions/ruby". Owner, 2026-12-13 (the answers on the mockups, TODO): "I want a new icon, in the exact same place, no circle around it. Also please revise the information shown, after the book icon is pressed. I think it contains duplicate information. Please present the information in tabular form with rows for table Book: Title (Ruby Detective Sudoku), volume, edition, case, page, app code. and a table App mode (e.g. detective), difficulty, case. Then "find out more on our website" and the button." *Why no disc:* the drawing's own outline reads on the light strip and on the dark wood alike. *Why by the case's text and not by the way it was opened:* the book cases are to join the game's lists (TODO 284), and a reader who finds a case in a list should learn it is in the book as much as one who typed its code. *Why over no button:* the owner's rule for the bar, "already too crowded" (APP-UX-012).

## Acceptance Criteria
- [x] The icon on a book case opened by code, and on the same case opened from a pack of one with no book given; none on a pack case
- [x] The icon is the drawn closed book on no disc, centred where the disc was; the menu's "Book code" shows the same drawing (2026-12-13)
- [x] A tap opens the card with the table Book (title, volume, edition, case, app code) and the table App (mode, difficulty, case), the line and the address, no repeated line; the address opens the site; the X closes it (2026-12-13)
- [ ] A Page row (needs the books' page of each case per language recorded for the app)
- [x] With the art, at 360x780, 412x915 and 915x412: the icon inside the bar, above the buttons' row (portrait) or over it (landscape), covering no button
- [x] Every word in every language of the menu (agent drafts; the catalogue and `where_seen` know them)
- [ ] The English copy approved by the owner
- [ ] Seen on a phone
- [ ] The owner's art for the icon

## Implementation
`lib/screens/book_mark.dart` (`BookMark`, `BookMarkCard`, `FactTable`, `bookRows`, `appRows`, `showBookMarkCard`, `bookSite`), `UiArt.book` and `assets/art/ui/icon_book.png` (`tool/draw_book_icon.py`), the menu's entry in `lib/screens/app_menu.dart`, `CaseBar.bookMark` in `lib/screens/case_bar.dart`, `inBook` in `lib/screens/case_screen.dart`, `BookCases.ofText` in `lib/services/book_cases.dart`; the words `bookMarkButton`, `bookFact` (`BookFact`) and `bookMoreOnSite` of `Wording` (`bookMarkTitle` and `bookMarkBody` until 2026-12-13).

## Related Tests
`test/screens/book_mark_test.dart`, `test/screens/case_names_test.dart`.

## Related Requirements
- [APP-UX-035](APP-UX-035.md) — the Book door and a case opened by its code
- [APP-UX-012](APP-UX-012.md) — the drawn bar and its top
- [APP-UX-033](APP-UX-033.md) — the bar on the left in landscape
- [APP-UX-023](APP-UX-023.md) — the About card's link to the studio's site
