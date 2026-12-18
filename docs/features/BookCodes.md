# Book codes: a printed case opened in the game

Every case of a printed book (docs/features/Books.md) carries a 6-digit code, printed
`482-913`. Typed into the game's **Book door**, it opens that very case, in its own story,
with the game's hints. Built on 2026-12-09 from the concept the owner approved on the
night of 2026-12-08 (`output/concepts/book_codes/concept.md`, v4 and its decisions) and the
rulings of 2026-12-09 (`output/progress/rulings_20261209.md`, "Book codes").
Requirements: GEN-082 (the code), GEN-083 (the books in the app), GEN-085 (the books' cases
in the packs), APP-UX-035 (the Book door), APP-L10N-005 (the code in the book).

**The cases are frozen since 2026-12-18** (GEN-108; owner, by multiple choice before
bravo, "Codes and cases"): each code keeps its case and the 360 book cases stay as they
are through every later regeneration (`lib/data/books/frozen_cases.dart`, written by
`tool/freeze_books.dart`; docs/features/Books.md, "The freeze"), so a printed code opens the
grid printed beside it in every later build. The packs keep the book's own order, so the
numbering below changes no pack (GEN-085 as amended on 2026-12-18, "Cut the loop"). What
follows was the rule from 2026-12-11 until then.

**Nothing was frozen until the release** (owner, 2026-12-11: "We should have an homogenous
set of grids for both the books and the app, so it's ok to keep working on them, no need to
freeze anything. I will tell you when the release happens, so that we can consider that
thing too."). A book's cases are the packs' cases of its slots (`book-detective-03-11`),
made again on every regeneration (GEN-085), and **a code names a slot**, not a text: the
slot keeps its code whatever its case becomes. A book and the app from the same build show
the same grid under the same code; a book printed from older packs shows an older grid
under a code that now opens the new one, which the ruling accepts until the release. Every
code is a DRAFT. *Until 2026-12-11* (from 2026-12-09) the books were frozen text in the
app, a code named the SHA-256 of its case's text, and a changed case got a new code, the
old one withdrawn (rulings of 2026-12-09: "Draft codes are printed in tonight's books and
re-drawn only if a case changes before the owner's freeze"); docs/History.md. *Why a code
names the slot now (the agent's reading of the ruling, for the owner to confirm):* a
regeneration remakes all 360 cases, and drawing 360 new codes each time would spend the
about 3 400 that fit in some ten regenerations; a code per slot costs nothing and keeps
every printed code opening its slot.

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
- **Drawn with a secure source of chance** (`Random.secure()` in the numbering tool); a draw
  at fault is thrown away; after 10 000 in a row the free numbers are listed exactly and
  one is drawn from them; none left is an error, never an endless loop.
- **A slot keeps its code** (decision 2, "a reprinted case keeps its code", read by slot
  since 2026-12-11 rather than by the hash of a frozen text): a later edition prints the
  same code for the same slot, whatever its number there. The card names the first place it
  was printed; a solved case is solved in every edition.
- **About 3 400 codes fit** under the rule (one drawing run, the concept's measure); 655
  are taken (360 issued, 295 withdrawn by the drafts of 2026-12-09 and 2026-12-10). The
  numbering warns when less than 20% of the million is free; from then on new books get
  7-digit codes (decision 4; not built: no 7-digit code exists, and the game answers 7
  digits as a code it does not know).
- A guessed code opens a case about 1 time in 2 778 with the 360 codes of the three
  120-case books (1 in 5 556 with the 180 of the morning of 2026-12-09). The cases ship in
  the paid game anyway: the code is a typing check, not a lock.

## Where it lives

| File | What |
|---|---|
| `lib/data/books/book_codes.json` | The record of every code ever issued, format 2 since 2026-12-11: `books` (volume, edition, story, day numbered, `draft`), `codes` (code as a string, the slot's id, story, day, `draft`), `withdrawn`, `appearances` (volume, edition, case, code; in page order). One record a line. Format 1 also held each case's SHA-256 and frozen file. |
| `lib/data/books/book_codes.dart` | GENERATED from the JSON: what the app reads. |
| `lib/data/books/books.dart` | Hand-written: each volume and edition with its story; its cases found in the packs by the codes (`bookCasesOf`). Until 2026-12-11 the frozen `vol<vvv>_ed<eee>.dart` held them. |
| `lib/data/cases_*.dart` | The packs, each with the level of its book cases (`<pack>BookLevels`, GEN-085). |
| `test/golden/books/issued_codes.txt` | The baseline: code, id, `draft` or `final`, one line each. |
| `lib/engine/book_code.dart` | Reading what is typed, the distance, found / typing mistake / unknown. |
| `lib/gen/book_codes.dart` | The database, the drawing rule, the numbering, the books held to the packs, the typo audit. |
| `tool/number_book.dart` | Numbers a book in page order and draws codes for new slots; `--check`. `tool/freeze_book.dart` until 2026-12-11. |
| `lib/data/books/frozen_cases.dart` | GENERATED by `tool/freeze_books.dart` (2026-12-18, GEN-108): the 360 frozen book cases, which the generator carries into the packs verbatim. |
| `lib/services/book_cases.dart` | A code to its case and its labels. |
| `lib/screens/book_screen.dart` | The Book door's page and its cards. |
| `lib/screens/book_mark.dart` | The book icon on the bar of a case that is in a book, and its card (APP-UX-036, 2026-12-09). |

## Numbering

```
dart run tool/generate_cases.dart                  # the packs, the books' cases among them
dart run tool/make_book_cases.dart                 # the books' cases from the packs, output/book/cases
py -3 tool/make_book.py --order-only               # the page order, output/book/order (after the pictures and words)
dart run tool/number_book.dart --book=all          # numbers in page order; a new slot gets a code
dart format lib/data/books
```

A regeneration alone needs no numbering: the slots and their codes stay, and the app finds
each slot's new case in the packs. The numbering is needed only when the page order
changes (a case that becomes a spread) or a slot is added. The tool checks the database
again just before writing and stops if another run wrote it meanwhile. *Why (ChatGPT's
review of v4):* two runs on two branches could each pass against the same old database
and draw codes closer than 3 apart, and a clean merge would not show it. There is no
`--final`; the cases are frozen by `tool/freeze_books.dart` since 2026-12-18 (GEN-108), the
codes stay drafts until the release (until 2026-12-11 `tool/freeze_book.dart --final` froze
the texts, only on an up-to-date main). The numbering changes no pack since 2026-12-18.

## The checks

- **Gate 2** (`flutter test`): `test/data/book_codes_test.dart` holds the JSON sound, the
  Dart file its own, the baseline its own, and nothing final of HEAD or HEAD~1 changed and
  no draft code moved to another slot (against git, not two current files: a test
  comparing them would miss an edit of both); every printed place a case of the packs; the
  typo audit.
- **Gate 4** (`tool/check_cases.dart`, CI): the database sound, the Dart file its own,
  every printed place a case of the packs, the slot its code records (`bookProblems`). The
  CI checkout fetches two commits for the test above.
- **The printed books** (`tool/book_html_check.py`, `check_codes`, run on every PDF
  `tool/make_book.py` prints; owner, 2026-12-11, TODO 270 (b): "yes, print the App code
  on each book case's heading line (right-aligned, and with the solution) and check it
  against the code list"): the text of each case's heading page and of each solutions
  page is read back from the PDF, and the codes found there must be, in order, those
  `appearances` gives the cases printed there (the newest edition of the book's volume,
  by case number), each code the one `codes` gives that case's slot. A missing or other
  code fails the run. *Why:* the PDF is the thing sold; the check reads what it prints,
  not what was meant to be printed.
- **The cases themselves** are held to every rule of the day as cases of their packs
  (`checkShipped`, GEN-085). Until 2026-12-11 a frozen sweep held the frozen texts to the
  engine only (hash, parse, one solution, the logic solver).

## In the game (APP-UX-035)

The Book door stands last on the main page, under Christmas, in the main page's colours,
with a bookshelf and the three stories' first finds until the owner's art exists. Its page
has the box with the number pad: nothing under 6 digits; at 6, the card (empty map, the
case's name "Case 26 · Easy", "Volume 1 · Detective · Case 48", "App code 482-913", a tick
once solved; its title until 2026-12-11, APP-UX-039) or one line; under the empty box the
last three opened. The case plays in its own story without changing the doors' mode;
solved, only "Back". "Book code" in the three-dots menu leads to the page; in a case it
opens the book icon's card instead, whose button "Play a grid from a book" asks "Quit the
current case?" and on Yes goes to the page in the case's place (owner, 2026-12-11;
APP-UX-039; from 2026-12-09 it went to the page at once, asking "Leave this case? The
people you placed will be lost." with someone placed). Ticks under `solved.books` by code;
the last three under `book.recent`.

What is typed: digits of any script by value; spaces, no-break spaces, hyphens, every
dash, the minus, dots and slashes dropped; O and o read as 0, I, i, L and l as 1; any
other character says "A book code has only digits."; more than 6 digits is never cut.

What the box shows (owner, 2026-12-16, the player audit's F7, multiple choice: "Dash while
typing"; until then the digits as typed, "904855", while the hint and every card said
"904-855"): the code as printed, its hyphen put in with the fourth digit ("904", then
"904-8") and gone again with it; a code pasted with its hyphen, without it, or with spaces or
another dash shows as "904-855"; deleting the hyphen alone deletes the digit before it, so
the hyphen does not come straight back; the cursor stays after the same digits. Text with
any other character (a letter, a look-alike O) is left as typed, under its message. The
engine says what the box holds (`bookCodeAsTyped`, `lib/engine/book_code.dart`); the box's
`BookCodeFormatter` (`lib/screens/book_screen.dart`) only applies it.

## The book icon on a book case (APP-UX-036, 2026-12-09)

A case whose text is a book case wears a small book icon at the right end of the
case bar's drawn top (the place's strip or the mode's top), over no button; at the top of
the side bar in landscape. `BookCases.ofText` finds the book by the case's text, trailing
whitespace dropped, so the icon shows **however the case was opened**: by code, from the
Book door's cards, or from a level list, where the book cases stand (TODO 284, GEN-085);
never on a case of no book or a lesson. *Why by the text:* a reader who meets a book case
in a list should learn it is in the book as much as one who typed its code (owner,
2026-12-09, TODO 285: "a book icon should appear at the top, in the area with the
rectangle containing the per-location design"). The bar's line, the mode and the solved
tick still follow the way the case was opened (`CaseScreen.book`, APP-UX-035). Since
2026-12-11 the bar's line does not: it is the case's name and its app code however it was
opened ("Case 26 · Easy" / "App code 482-913"; "Volume 1 · Case 48" for a case opened by
its code until then; APP-UX-039).

**The icon** (owner, 2026-12-13: "I want a new icon, in the exact same place, no circle
around it"): one closed book in the bar icons' style (`ui/icon_book`, drawn by the agent
with `tool/draw_book_icon.py` until the owner's own exists), 28 logical pixels on no disc,
centred where the disc was; the menu's "Book code" shows the same drawing. From 2026-12-09
to 2026-12-13 the menu's bookshelf (`objects/bookshelf`) on a cream disc.

**The card** (owner, 2026-12-13: "I think it contains duplicate information. Please
present the information in tabular form with rows for table Book: Title (Ruby Detective
Sudoku), volume, edition, case, page, app code. and a table App mode (e.g. detective),
difficulty, case. Then 'find out more on our website' and the button"): on the drawn paper,
the heading **Book** with an X at its right, a table of label and value: **Title** (the
books' own title, `appTitle`, as `book.json` takes it), **Volume**, **Edition** (the first
place the case was printed, `BookEdition.volume` and `edition`), **Case**
(`PrintedCase.number`), **App code** ("482-913"); the heading **App** and **Mode**
("Detective"), **Difficulty** ("Easy") and **Case** (its number in that level's list,
`casePlace`; these two only where the case stands in a list); then **"Find out more on our
website."**, the underlined address **jini.solutions/ruby**, which opens
`https://jini.solutions/ruby` in the browser (url_launcher, the About card's `openLink`;
where nothing can open it the address stays and can be selected), and in a case the button
**"Play a grid from a book"** (APP-UX-039). **No Page row**: the app records no page, and
a case's page differs from language to language (`tool/make_book.py` fits each language's
pages of words and its 6x6 spreads on its own); recording it would need the book build to
write each case's page per language for the app. From 2026-12-09 to 2026-12-13 the card
had the title line "Volume 1 · Edition 1 · Case 48", since 2026-12-11 the case's name and
its app code, and the sentence "This level is in the printed book: Volume 1, Edition 1,
Case 48. Find out more on our website." (`bookMarkTitle`, `bookMarkBody`), which named the
volume, the edition and the case twice. The menu's "Book code" opens the same card during
a case, and on a case of no book a card with the case's name, "This case is not in a
printed book.", no table and no address (owner, 2026-12-11; APP-UX-039,
docs/features/Screens.md). Tooltip and screen-reader name: **"In the printed book"**. The
words `bookMarkButton`, `bookFact` (Book, Title, Volume, Edition, Case, App code, App,
Mode, Difficulty) and `bookMoreOnSite` are in every language: **the English is PROPOSED
copy** awaiting the owner (the labels and the line his own words), the other languages
agent drafts nobody has read (TODO 142). Checked
by `test/screens/book_mark_test.dart` with the art at 360x780, 412x915 and 915x412.

## In the book (APP-L10N-005)

`test/book/book_test.dart` writes `code` (formatted `482-913`) per case into `book.json`,
the code of the app's book case with the same text (since 2026-12-11; by the hash of the
frozen text before): a book never prints a code beside a grid the app would not open with
it. A case from older packs gets none, and the run names it and says to take the cases
from the packs again (`tool/make_book_cases.dart`) or to number the book. The line
`appCode` ("App code {code}") is in `words.lines`. The book maker prints the code
right-aligned on the case's heading line (rulings of 2026-12-09, B8) and over the solution
("Case 35 · page 62 · App code 840-339", TODO 297, 2026-12-10). Since 2026-12-11 every
printed code is checked against the code list ("The checks", above; owner, TODO 270
(b): "yes, print the App code on each book case's heading line (right-aligned, and with
the solution) and check it against the code list"). The tip `stuckCode`
("Stuck? In the game, open the Book door ...") of 2026-12-09 gave way on 2026-12-10 to
`stuckApp`, which names the app's hint and the website (owner, TODO 296; docs/History.md).

## The words (English approved by the owner, 2026-12-09)

Door "Book"; "Play a case from the printed books."; "Cases from the books"; "Type the
6-digit code in the case heading in the book."; example "482-913"; "Opened before"; card
"Volume 1 · Detective · Case 48"; "There might be a typo in that code. Check each digit.";
"The game doesn't recognise this book code. Check the code or update the game." (en-US
"recognize"); "A book code has only digits."; menu "Book code"; bar "Volume 1 · Case 48"; "Back"; "Leave this case? The people
you placed will be lost." (Leave / Stay, the lesson's words); in the book "App code
482-913" and the "Stuck?" line. The other languages are agent drafts checked by ChatGPT
(`output/translation/ai/book_codes_copy_chatgpt.md`); its corrections that keep the
English meaning were taken. Of those that changed the approved English, the owner took
three on 2026-12-18 ("Take all three": where the code is printed, "might be a typo", "the
game doesn't recognise"), in all ten languages with ChatGPT's corrected line for each;
"placements won't be saved" was not among them. *Why:* the code is printed in the case's
heading, a near code is only maybe a typo, and an unknown code may be a newer book's. No native speaker has read them (TODO 142).
