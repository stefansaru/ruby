# Book codes: a printed case opened in the game

Every case of a printed book (docs/features/Books.md) carries a 6-digit code, printed
`482-913`. Typed into the game's **Book door**, it opens that very case, in its own story,
with the game's hints. Built on 2026-12-09 from the concept the owner approved on the
night of 2026-12-08 (`output/concepts/book_codes/concept.md`, v4 and its decisions) and the
rulings of 2026-12-09 (`output/progress/rulings_20261209.md`, "Book codes").
Requirements: GEN-082 (the code), GEN-083 (the frozen books), APP-UX-035 (the Book door),
APP-L10N-005 (the code in the book).

**The codes of today are DRAFTS** (2026-12-09): volumes 1, 2 and 3, edition 1, were frozen
from the books of that night so that their codes can be printed in the proofs. They are
frozen again when a case changes (a changed case gets a new code, the old one is
withdrawn) and become final when the owner approves the final PDFs. From then on nothing
of an edition changes. *Why:* rulings of 2026-12-09, "Draft codes are printed in tonight's
books and re-drawn only if a case changes before the owner's freeze."

## The code

- **Random, 6 digits, at least 3 digits from every code ever issued** (owner, 2026-12-08
  night, decisions 1 and 3). *Why 3:* any two codes then differ in 3 places or more, so
  one or two wrong digits and any swap of two digits never open another case, and the
  game can tell a typing mistake from the code of a newer book. On the 180 codes of
  2026-12-09: 0 wrong digits, 0 swaps and 0 double errors open another case; a triple
  error opens one 486 times in 2 624 400 (0.0185%, `test/data/book_codes_test.dart`
  prints it).
- **Never issued:** `482913`, the example of the box and these docs; one digit six
  times, `123456`, `654321` (decision 5). *Why:* a reader might type them by chance.
- **Drawn with a secure source of chance** (`Random.secure()` in the freeze tool); a draw
  at fault is thrown away; after 10 000 in a row the free numbers are listed exactly and
  one is drawn from them; none left is an error, never an endless loop.
- **A case reprinted unchanged keeps its code** (decision 2): a later edition points at the
  same code when the case's text has the same hash, whatever its number there. The card
  names the first place it was printed; a solved case is solved in every edition.
- **About 3 400 codes fit** under the rule (one drawing run, the concept's measure). The
  freeze warns when less than 20% of the million is free; from then on new books get
  7-digit codes (decision 4; not built: no 7-digit code exists, and the game answers 7
  digits as a code it does not know).
- A guessed code opens a case about 1 time in 2 778 with the 360 codes of the three
  120-case books (1 in 5 556 with the 180 of the morning of 2026-12-09). The cases ship in
  the paid game anyway: the code is a typing check, not a lock.

## Where it lives

| File | What |
|---|---|
| `lib/data/books/book_codes.json` | The record of every code ever issued: `books` (volume, edition, story, frozen file, day, `draft`), `codes` (code as a string, frozen id, story, SHA-256 of the case text as stored, day, `draft`), `withdrawn`, `appearances` (volume, edition, case, code). One record a line. |
| `lib/data/books/book_codes.dart` | GENERATED from the JSON: what the app reads. |
| `lib/data/books/vol<vvv>_ed<eee>.dart` | FROZEN cases of one volume and edition: number, id, level, size, hash, text. |
| `lib/data/books/books.dart` | Hand-written: each volume and edition with its story and its frozen file. |
| `test/golden/books/issued_codes.txt` | The baseline: code, id, hash, `draft` or `final`, one line each. |
| `lib/engine/book_code.dart` | Reading what is typed, the distance, found / typing mistake / unknown. |
| `lib/gen/book_codes.dart` | The database, the drawing rule, the freeze, the frozen sweep, the typo audit, SHA-256. |
| `tool/freeze_book.dart` | Freezes a book and draws its codes; `--check`. |
| `lib/services/book_cases.dart` | A code to its case and its labels. |
| `lib/screens/book_screen.dart` | The Book door's page and its cards. |
| `lib/screens/book_mark.dart` | The book icon on the bar of a case that is in a book, and its card (APP-UX-036, 2026-12-09). |

## Freezing

```
dart run tool/make_book_cases.dart --force         # the books' cases, output/book/cases
dart run tool/freeze_book.dart --book=all --draft  # a draft: may be frozen again
dart run tool/freeze_book.dart --book=detective --final   # the owner approved the PDFs
dart format lib/data/books
```

`--cases=<folder>` reads the cases from elsewhere (a worktree reads the main checkout's
`output/book/cases`). Each case must pass the honest check of a shipped case first. The
tool checks the database again just before writing and stops if another freeze wrote it
meanwhile; a `--final` freeze runs only on an up-to-date main. *Why (ChatGPT's review of
v4):* two freezes on two branches could each pass against the same old database and draw
codes closer than 3 apart, and a clean merge would not show it.

## The checks

- **Gate 2** (`flutter test`): `test/data/book_codes_test.dart` holds the JSON sound, the
  Dart file its own, the baseline its own, and nothing final of HEAD or HEAD~1 changed
  (against git, not two current files: a test comparing them would miss an edit of
  both); the frozen sweep; the typo audit.
- **Gate 4** (`tool/check_cases.dart`, CI): the database sound, the Dart file its own, the
  frozen sweep. The CI checkout fetches two commits for the test above.
- **The frozen sweep**, with the engine of the day, for every frozen case: its hash; its
  parse; exactly its stated solution with the statements on its cards (GEN-065); the
  logic solver finishing it. Not the generator's rules of the day. Not yet: the concept's
  "meaning print" (each clue allows the same squares as at the freeze).

## In the game (APP-UX-035)

The Book door stands last on the main page, under Christmas, in the main page's colours,
with a bookshelf and the three stories' first finds until the owner's art exists. Its page
has the box with the number pad: nothing under 6 digits; at 6, the card (empty map, title,
"Volume 1 · Detective · Case 48", a tick once solved) or one line; under the empty box the
last three opened. The case plays in its own story without changing the doors' mode;
solved, only "Back". "Book code" in the three-dots menu leads to the page; from an
unsolved case with someone placed it first asks "Leave this case? The people you placed
will be lost." Ticks under `solved.books` by code; the last three under `book.recent`.

What is typed: digits of any script by value; spaces, no-break spaces, hyphens, every
dash, the minus, dots and slashes dropped; O and o read as 0, I, i, L and l as 1; any
other character says "A book code has only digits."; more than 6 digits is never cut.

## The book icon on a book case (APP-UX-036, 2026-12-09)

A case whose text is a frozen book case wears a small book icon at the right end of the
case bar's drawn top (the place's strip or the mode's top), over no button; at the top of
the side bar in landscape. `BookCases.ofText` finds the book by the case's text, trailing
whitespace dropped, so the icon shows **however the case was opened**: by code, from the
Book door's cards, or from a level list once the book cases are in the packs (TODO 284);
never on a case of no book or a lesson. *Why by the text:* a reader who meets a book case
in a list should learn it is in the book as much as one who typed its code (owner,
2026-12-09, TODO 285: "a book icon should appear at the top, in the area with the
rectangle containing the per-location design"). The bar's line, the mode and the solved
tick still follow the way the case was opened (`CaseScreen.book`, APP-UX-035).

A tap opens a card on the drawn paper with an X: the title line **"Volume 1 · Edition 1 ·
Case 48"** (the first place the case was printed, `BookEdition.volume` and `edition`,
`FrozenBookCase.number`), the sentence **"This level is in the printed book: Volume 1,
Edition 1, Case 48. Find out more on our website."** and the underlined address
**jini.solutions/ruby**, which opens `https://jini.solutions/ruby` in the browser
(url_launcher, the About card's `openLink`); where nothing can open it the address stays
and can be selected. Tooltip and screen-reader name: **"In the printed book"**. The words
`bookMarkButton`, `bookMarkTitle`, `bookMarkBody` and `bookEdition` ("Edition 1", said by
no book yet) are in every language: **the English is PROPOSED copy** awaiting the owner,
the other eight agent drafts nobody has read (TODO 142). The icon is the menu's bookshelf
(`objects/bookshelf`) on a cream disc until the owner's art exists (TODO 270 (d)). Checked
by `test/screens/book_mark_test.dart` with the art at 360x780, 412x915 and 915x412.

## In the book (APP-L10N-005)

`test/book/book_test.dart` writes `code` (formatted `482-913`) per case into `book.json`,
taken from the frozen case with the same text by its hash: a book never prints the code
of a case that changed after the freeze (the run fails and says to freeze again). The line
`appCode` ("App code {code}") is in `words.lines`. The book maker prints the code
right-aligned on the case's heading line (rulings of 2026-12-09, B8) and over the solution
("Case 35 · page 62 · App code 840-339", TODO 297, 2026-12-10). The tip `stuckCode`
("Stuck? In the game, open the Book door ...") of 2026-12-09 gave way on 2026-12-10 to
`stuckApp`, which names the app's hint and the website (owner, TODO 296; docs/History.md).

## The words (English approved by the owner, 2026-12-09)

Door "Book"; "Play a case from the printed books."; "Cases from the books"; "Type the
6-digit code printed under a case in the book."; example "482-913"; "Opened before"; card
"Volume 1 · Detective · Case 48"; "That code has a typing mistake. Check each digit."; "No
book case has this code. Check the code, or update the game."; "A book code has only
digits."; menu "Book code"; bar "Volume 1 · Case 48"; "Back"; "Leave this case? The people
you placed will be lost." (Leave / Stay, the lesson's words); in the book "App code
482-913" and the "Stuck?" line. The other languages are agent drafts checked by ChatGPT
(`output/translation/ai/book_codes_copy_chatgpt.md`); its corrections that keep the
English meaning were taken, those that would change the approved English (where the code
is printed, "might be a typo", "the game doesn't recognise", "placements won't be saved")
wait for the owner. No native speaker has read them (TODO 142).
