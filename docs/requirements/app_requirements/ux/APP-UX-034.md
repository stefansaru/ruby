# APP-UX-034 — The Books Are Laid Out in HTML, Every Grid Square at Least 10 mm

**Tags:** UX, Books, Print, Look
**Status:** 🟡 Built, not judged on paper (written 2026-12-08; every book of every language made this way since the evening of 2026-12-08; no printed proof yet)
**Checked by tests:** no (checked by the run itself: `tool/book_html_check.py` fails a book whose pages break a criterion below)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The printed books (`docs/features/Books.md`) are laid out in HTML and CSS and printed to PDF by headless Chrome. The design (colours, faces, sizes) lives in one stylesheet, `tool/book_style.css`, with its variables at the top; the renderer writes structure and the words of `book.json` only.

The page plan follows the grid's size, so that every grid square is at least 10 mm on the KDP A4 text area (16.9 x 26.4 cm):

- 4x4 to 6x6: one page, the cards on top, the coloured grid and the grey practice grid side by side under them, the same size. A 6x6 case whose cards do not fit moves to a spread, and the run names it.
- 7x7 to 9x9: a spread from a left (even) page: the cards on the left; on the right the coloured grid, the answer line and the grey practice grid, stacked, the same size. A ruled Notes page fills a gap.
- 10x10 and larger: three pages, the cards, the coloured grid, the grey grid.

The type is measured in Chrome. The cards have one size a book for every one-page case and one for every spread's left page, the largest that fits the wordiest case of the kind and never under 14 points; a one-page case that would need less becomes a spread (owner, 2026-12-08, rulings on the proof). The pages of words hold six pictures in every target and size. Pages have the exact size of their target: KDP A4 with mirrored margins (top 1.5 cm, bottom 1.8, inside 2.4, outside 1.7), Etsy A4 and US Letter with 0.6 inch, the promo squares 8 inches. Nothing is printed outside the margins. The links (contents, key words, case and solution) and the page numbers stay.

## Why
Owner, 2026-12-08: a batch of ten languages took about 85 minutes, most of it Word's export, and Word limits the layout; the owner wants new layouts, colours, faces and sizes, and ruled the page plan by grid size with the 10 mm rule and the stacked grids of a spread. The review of the en-US book (`output/translation/ai/book_en-us_vol1_chatgpt.md`) found practice squares of 0.32 inch on the expert pages (finding 6) and small, light functional type (finding 7).

## Acceptance Criteria
- [x] One stylesheet holds the design; the renderer holds no printed word
- [x] Every book's check passes: page size, margins, the game's four faces embedded, every grid square at least 10 mm, every page's type fits, an Etsy file under 20 MB
- [x] The owner approved the proof's design, with the rulings of 2026-12-08
- [x] Every book of every language made this way; the Word path retired
- [ ] Judged on a printed proof

## Implementation
`tool/make_book.py` (plan, pages, Chrome, the batch and the proof), `tool/book_style.css` (the design), `tool/book_fit.js` (the measuring of each page's type), `tool/book_html_check.py` (the check of the PDF and the contact sheet), `tool/book_promo.py` (the promo squares).

## Related Requirements
- [APP-L10N-004](../l10n/APP-L10N-004.md) — The Books in Every Language of the Game
- [APP-UX-025](APP-UX-025.md) — No Case Titles: the Number, and the Find Once Solved
