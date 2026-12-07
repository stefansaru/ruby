# Books: the printed and downloadable editions

**Status: first draft built 2026-11-27, made again on 2026-12-01 after the game changed
and after the owner's four rulings of that evening (section "The books of 2026-12-01"),
and on 2026-12-02 after the owner's rulings of that day (section "The books of
2026-12-02": KDP in A4 with the owner's margins, a practice grid, portraits without a
circle, a running head with mode and place), and in the ruby round of that day (a
stolen ruby, no victim; the title "Ruby Detective Sudoku").
English only. Every word of the books themselves (titles, headings, tips, the pictures
for the shop) is proposed copy, not approved. Nothing has been uploaded anywhere.**

**The books are not for sale** (owner, 2026-12-01) until all of these hold: no map shows
an object without its drawing (the count is printed by every run of
`tool/make_book.py`), the vehicles on the maps are the drawings from the front and above
of 2026-12-01, and a copyright page, a cover and the final title (TODO 49) exist. The
first two hold since the final run of 2026-12-01 (`output/20261201_192835/`); the
copyright page, the cover and the final title do not exist.

Three books, one per story: **detective**, **cats and mouse**, **Christmas**. Each is made
as a Word file and a PDF: in A4 for a paperback at Amazon KDP (owner, 2026-12-02; until
then also in US Letter), in A4 and in US Letter as a download for Etsy, plus square
pictures for the Etsy listing (owner, 2026-11-26).

## What the owner asked for

- Three books, each in English and German, in A4 and Letter, for Etsy and for KDP
  (2026-11-26).
- Full colour everywhere (2026-11-27).
- Word and PDF both, each ready to print for its use, written to
  `output/<yyyymmdd_hhmmss>/` in the folders `kdp_docx`, `kdp_pdf`, `etsy_docx`,
  `etsy_pdf`, `etsy_promo_docx`, `etsy_promo_pdf` (2026-11-27).
- A case is two facing pages: the statements on one, the grid on the other (2026-11-27,
  after a spread of a book of the genre). Since 2026-12-07 only from 6x6: a case up to
  5x5 is one page (section "The books of 2026-12-07").
- The structure of a download the owner liked (`input/ideas/v1`, not in git): how to
  play, a page of small grids that show what the statements mean, chapters by place with
  the objects of the place, the cases, the solutions (2026-11-27).
- The explanations of "beside", "above", "left" and the rest are small grids with the
  allowed squares lit, and the key words of a statement are links to them, drawn bold and
  not blue or underlined (2026-11-27). See [Glossary.md](Glossary.md).

## What was taken from the examples and what was not

`input/ideas` holds the listing pictures of three downloads by other sellers and
`input/` holds photographs of a book of the genre. Taken: the **order of the parts** and
the idea of **a picture per word**. Not taken: any puzzle, name, sentence, drawing, page
design, colour scheme or title. Our maps are the app's own maps, our words are the
engine's own sentences (`docs/GameRules.md`), and the pictures of the words are computed
from our own rules.

**The first example is sold under a name that is our working title with its two words
swapped.** *Why this matters:* a shopper would confuse the two, and the seller could
complain to Etsy. The books must not go on sale under "Detective Sudoku"; the name is
open anyway (TODO 49).

## The parts of a book

The books say **grid**, never "map", and **case** for a puzzle (owner, 2026-12-07, ruling
"'Grid' and 'Case'"): one word for one thing, the word the game's rules use.

| Pages | Part |
|---|---|
| 1 | Title: name, a grid, how many cases and places. |
| 2 | Contents: on each line the page first, then the part: "3 How to play", "8 1. Home (very easy, easy)", "152 Solutions"; with links (owner, 2026-12-07, problem 130). |
| 3 | How to play: the three steps of the story, three first pictures, "When you are stuck". |
| 4 onwards | What the words mean: nine pictures a page, only the words this book uses. |
| 2 per chapter | First: "Chapter 1", place, levels, and a line per case: "page 10 4×4 Case 1" (owner, 2026-12-07, problem 131: the page first, then the size, then the case; no place, it is the chapter's). Next: the objects of the place (which hold someone, which fill their square, how many squares a long one covers) and its areas, under "What you will see on the grid". On any page. |
| 1 per case up to 5x5 | Number, level, size, cast; the lines of where one may be and the case's rules; the statements about everyone in a box; on the left the cards stacked, with smaller portraits; on the right the grid and under it the practice grid, "Try ideas here"; the answer line and links to the words and the solution. On any page. |
| 2 per case from 6x6 | Left (even) page: number, level, size, cast; the same lines and box; a card per person, two to a row, with their head, their letter, name and statements; the practice grid centred in the room under the cards. Right: the grid, the line to write the answer on, links to the words and to the solution. |
| (some) | "Notes": a ruled page, put in where a two-page case would start on a right page. |
| last | Solutions: nine solved grids a page, each with its sentence. |

Every page after the title carries a running head in small grey capitals: "Ruby
Detective Sudoku · Cat", and on a chapter's and a case's pages the place as well, "Ruby
Detective Sudoku · Cat · Train" (owner, 2026-12-02). The case's number and title
stay under it.

In the PDF and the Word file every bold key word of a statement jumps to its picture,
every case jumps to its solution and back, and the contents jump to the chapters.

## Which cases

A book has **its own cases**, made by the same generator with seeds no pack uses
(`lib/gen/gen_book.dart`), and checked like every shipped case. *Why (proposed
2026-11-26, not yet ruled on by the owner):* a book that repeats the free cases of the app
gives a buyer nothing new.

| Book | Chapters | Cases | Levels |
|---|---|---|---|
| Detective | the 12 everyday places | 60 | 2 very easy chapters (4x4, one 5x5), 3 easy (5x5, 6x6), 3 normal (6x6, 7x7), 2 hard (7x7, 8x8), 2 expert (8x8, 9x9, one "no touching", one liar) |
| Cats and mouse | the cats' own twelve places (`catSettings`, since 2026-12-03) | 60 | the same plan, other cases |
| Christmas | the 12 Christmas places, one per chapter (four, each three times, until 2026-12-03) | 60 | the detective book's plan case for case, 4x4 to 9x9 |

**The Christmas book has the detective book's twelve chapters and levels** (owner,
2026-12-01: "grow to 60 cases across all levels like the detective book"; until then it
had 40 cases in four chapters, 4x4 to 8x8). Its four places come in turn, so each is met
once easy, once in the middle and once hard. The Christmas pack of the game has six
levels and grids up to 12x12; the book stops at **9x9, the detective book's largest
grid**, because that is the largest grid looked at in print (a square 0.73 inches wide).
From "hard" on the cast have looks (hat, glasses, scarf; GEN-042), the four reindeer
included. What is lost is always a thing that has a drawing: the first
`drawnLostThings` of `lostThings` (`lib/engine/model.dart`), each under one adjective,
so no two cases share a title.

`test/book/book_plan_test.dart` holds the plan to this table and makes every case of
every book afresh in the gates (ten seconds). *Why (2026-12-01):* the cases are kept as
text in `output/book/cases/`, outside git, and those of 2026-11-27 no longer parsed four
days later; nothing had noticed.

## How it is made

```
dart run tool/make_book_cases.dart                       cases -> output/book/cases/
RUBY_BOOK=output/book flutter test test/book/book_test.dart   pictures and words
py -3 tool/make_book.py                                  pages -> output/<stamp>/
```

1. `tool/make_book_cases.dart` generates the cases as text. A book whose file exists is
   kept; `--force` makes it again, and is needed after every change to the generator
   or the rules (2026-12-01: kept files had stopped parsing).
2. `test/book/book_test.dart` draws every map with the game's own `CaseGrid` (nobody
   placed, so no crosses and no ring), every solved map with `CaseGrid(onPaper: true)`
   (people as lettered discs), the head of everyone on a card bare, with no circle
   (`_Portrait`: the drawing and its looks as `PieceView` lays them, without its edges;
   `PieceView` only for whoever has no drawing, a lettered disc), the
   pictures of the words with `TermPictureView`, and writes one `book.json` per book with
   every sentence, taken from the engine's wording and `glossary.dart`. It loads the
   game's four font files from `assets/fonts/` with `FontLoader` under the names the
   game uses (`lib/theme/faces.dart`) and fails when one is missing. It does nothing
   unless `RUBY_BOOK` is set. *Why a test:* only the Flutter test runner can draw the
   app's widgets without a phone.
3. `tool/make_book.py` lays the pages out with `python-docx`, then has **Word** open each
   file, fill in the page numbers and export the PDF, so the two files always show the
   same pages. It needs Word on the machine. While Word works, the two faces of the
   pages are made known to Windows from `assets/fonts/` for that session only
   (`AddFontResourceW`, nothing installed, nothing in the registry). The layout counts its
   own pages (`Book.at`, `Book.fillers`), and `check_pdf` holds every PDF to that plan
   (since 2026-12-07): as many pages as planned; every case, chapter and Notes page on its
   planned page; a one-page case with its head, practice grid and answer line on its page;
   a two-page case opening on an even page with its practice grid, its grid and answer
   line on the facing page; each contents line "page, part" ("8 1. Home"); each line of a
   chapter's page "page 10 4×4 Case 1". It then measures, on every left page, where the
   cards end and how far the practice grid sits off the middle of the room under them,
   **lays the book out a second time** with each grid sized to that room (up to 3.4
   inches) and centred in it, exports again and checks again; a grid more than 0.15
   inches off the middle fails the run. *Why two layouts:* the estimate of the cards'
   height (`left_height`) errs on the large side by up to 0.7 inches on a 6x6 page, and
   Word cannot centre something in the room that is left. Every face in a PDF must be one
   of the game's and embedded; the run lists the faces of each PDF and fails otherwise.
   It also prints, per book, how many grids show an object that has no drawing.

`--sample N` keeps N cases a chapter for a quick look; `--books`, `--sizes`, `--no-pdf`
narrow the run.

## The two targets

| | KDP paperback | Etsy download |
|---|---|---|
| Page | A4, 21 x 29.7 cm (owner, 2026-12-02) | A4 and Letter in one listing |
| Margins | mirrored: top 1.5 cm, bottom 1.8, inside 2.4, outside 1.7 (owner, 2026-12-02, after advice) | 0.6 in all round |
| Bleed | none: nothing reaches the edge of the page, so a Word file is accepted | none |
| Maps | 2200 pixels wide | 1150 pixels wide, to stay under Etsy's 20 MB a file |

**No bleed** (decided 2026-12-02 from the design): the pages are white, the cards, maps
and practice grids sit inside the margins, and nothing is printed to the edge of the
page. With bleed the page would be 21.32 x 30.33 cm (0.3175 cm added on three sides);
it is needed only if a later design (a coloured page, a picture to the edge) prints to
the edge. The margins are well above KDP's least (0.5 in inside for 151 to 300 pages,
0.25 in outside without bleed; read from summaries, see "Not done, and not checked").

**A4 is probably not eligible for KDP's Expanded Distribution** (bookshops and
libraries through KDP), which takes a list of trim sizes on which 8.5 x 11 in stands
and A4 (8.27 x 11.69 in) does not, as far as summaries say; to be read on
kdp.amazon.com before uploading. A4 is sold on Amazon itself either way. *Why it is
recorded:* if Expanded Distribution is wanted, the paperback is made again in Letter,
which `tool/make_book.py` still lays out for Etsy (TARGETS: add `'letter'` to KDP's
sizes; the margins in centimetres fit Letter too).

The promo pictures are seven square pages a book (2000 pixels): cover, a case spread, how
to play, the words, the levels, the solutions, what the download holds. They are made
from the pages of the finished Etsy PDF, as JPG files and as a Word file and a PDF.

## Decided since the first draft

- **White pages with coloured cards stay** (owner, 2026-11-27). *Why:* a page coloured
  to the edge needs bleed at KDP and uses a lot of ink for someone printing at home.
- The languages of the books are those of the game (owner, 2026-11-27). Since 2026-12-01
  that list is English (UK and US), French, Polish, Portuguese (Brazil and Portugal),
  Romanian and Spanish, and German is no longer on it (`Translation.md`). Whether the
  books follow the new list, German included or not, has not been asked.

## The books of 2026-12-02

The three books were made again on 2026-12-02, end to end (cases with `--force`,
pictures, pages), after the owner's rulings of that day, and looked at in pictures of
the PDF at print size. Their files are in `output/20261202_203125/` (current until the ruby round's run of
the same evening, `output/20261202_225136/`). The maps
and solved maps are drawn with `CaseGrid(solidTabs: true)`: the game's area tabs are
see-through since 2026-12-02, the printed ones stay solid wall ink because a thin edge
of a letter is lost in print (B1's decision of that day). The maps also show the objects
with a back turned to the nearer wall (APP-UX-016), as the game does.

### The owner's rulings of 2026-12-02

1. **The paperback is A4 with mirror margins** of 1.5 cm top, 1.8 bottom, 2.4 inside,
   1.7 outside, no bleed (see "The two targets"). KDP is no longer made in Letter.
2. **A practice grid on the first page of every case**: "a smaller grid, grayed out for
   trying out ideas without messing the big design". It is the case's own map in light
   grey (walls, area names and numbers a mid grey, floors and objects pale), under the
   line "Try ideas here" (proposed copy). *Where:* since 2026-12-07 under the cards and
   centred in the room left (section
   "The books of 2026-12-07"; where it stood until then is in docs/History.md). *Size:* the cards are set at the largest size
   that leaves the grid at least 2.4 inches wide (0.3 inch a column on larger grids, so
   that a pencilled letter fits a square; 0.34 at first set every 9x9 case's cards at the
   smallest size) and the grid takes the room left, up to 3.4
   inches or the width of a card. The run prints the cases where even the smallest size
   leaves less (`practice grid narrower than practice_min`).
3. **Portraits without the circle** (problem 37): a card shows the head bare, enlarged
   round its drawing to about the size the circle had (`PORTRAIT_ZOOM` 1.22; a head with
   a hat and a scarf is enlarged only as far as it fits, so it is a little smaller).
   The thing to find is shown the same way, without its gold ring (its grey card and its
   sentence say it is silent). **The letter badge stays**, at the lower right: the reader
   writes letters on the map, and two people may share a head, so the badge is what
   ties a card to a letter (ruling 1 of 2026-12-01). Whoever has no drawing stays a
   lettered disc.
4. **The running head** is "RUBY DETECTIVE SUDOKU · CAT · TRAIN": the name, the
   story (Detective, Cat, Christmas) and, on a chapter's and a case's pages, the place.
   The case's number stays under it, "Case 12" (its title too until 2026-12-05, when
   the titles left the game and the books, owner; APP-UX-025; the contents name the
   case's place where its title was). The title page said "Detective Sudoku"
   until the ruby round of the same day (next section).

## The books of 2026-12-07

The owner looked at the pages of the afternoon of 2026-12-07 (problems 130 to 132) and
ruled on eight things the same day. The books were made again after them, end to end
(cases with `--force`, pictures, pages): **the current files are in
`output/20261207_184129/`**, pictures of pages in its `_look/`. All three books 142 pages
(158 until then) in every target: 16 one-page cases, 44 spreads, one Notes page each
(before the first two-page case of chapter 3). KDP A4 PDFs 20.1 to 21.6 MB, Etsy PDFs 18.4
to 19.8 MB. Practice grids 2.45 to 3.4 inches wide; beside the last card in 1 to 4 cases a
book (Etsy Letter the most); two Letter grids (cat and Christmas 12-59) stay under
`practice_min`. Every check of `check_pdf` passed, every grid under the cards within
0.01 inches of the middle.

Looked at (KDP A4 and Etsy Letter, all three books): the contents, chapter 1's page, a
one-page 4x4 and 5x5 case, the Notes page, a 9x9 spread (case 54), the last page of
solutions, and a spread with the grid beside the last card (cat Letter, case 59).

1. **Contents** (problem 130): "should start with the page number on the left side,
   followed by the chapters. The number in the chapter should appear beside the area
   name e.g. instead of 'Home' should be '1. Home'". Every line is the page, then the
   part; the front matter and the solutions too. *Why:* the page is what a reader looks
   for.
2. **Notes pages are ruled** ("should have horizontal grid lines"): lines 0.32 inches
   apart (about the 8 mm of ruled paper), light grey, to the foot of the page. They are
   the filler that makes every two-page case a spread: "We can use notes pages to make
   sure that the grid has exactly two pages, on the left the hints, and on the right the
   map." *Why a table of rows:* paragraphs with a line under each are drawn by Word as one
   box round them all.
3. **A chapter's page** (problem 131): "start with the page on the first column, followed
   by size, e.g. 4x4, and followed by the number prefixed with [case], e.g. 'Case 1'. We
   can remove the place, because it's the same everywhere". The word is **Case**, not
   "Puzzle" (owner).
4. **The practice grid of a two-page case is centred** in the room between the cards and
   the foot of the page, and that page is always a left one (problem 132: "These kind of
   pages should always be on the left side when you open the book"). Under the cards,
   sized and centred in a second layout from the cards' measured height ("How it is
   made"). Until 2026-12-07 it went beside the last card whenever the cards were odd in
   number, small, with the foot of the page empty. **One exception:** where the room under
   the cards leaves a grid narrower than `practice_min` (0.3 inches a column; a few 8x8
   and 9x9 cases whose cards are at the smallest size) and the cards are odd in number,
   the grid stands beside the last card, which gains it that card's height, and is not
   centred. *Why:* a build of that evening centred every grid, and the smallest came out
   1.7 inches wide on a 9x9 grid in Letter, under 5 mm a square, too small for a pencil.
   The run names these cases ("practice grid beside the last card").
5. **The lines of where one may be and the rules come right under the head** ("the
   additional hints should be in the books directly after the case heading and subtitle
   e.g 'VERY EASY 4x4 ...'"): "You can be on: bed.", "Nobody can be on: bookshelf, rose
   bush." (on the grid's page until then), then the case's rules behind the lightbulb
   (the cats' climbing and water lines, the Christmas barred lines, no touching, the
   liar; in the box of statements until then). The box keeps the statements about
   everyone. *Found on the way:* the books had asked the engine for the detective's rules
   (`describeRules(c)` without the mode), so no cat case printed its climbing or water
   line, and a rule's links printed as raw marks ("[[area:0|Porch]]"); `book_test.dart`
   now asks in the book's own mode and cuts the links to plain words. "You can be on"
   follows the engine's `canBeOnKind`, so a cat book no longer says "Nobody can be on" of
   an object its climbing line lets cats sit on. And these lines, like the chapter's page
   of objects and areas, now print the names as the statements say them ("Christmas
   tree"), not the keys of the data ("fir tree"), through the engine's `words.name`.
6. **The kitten is counted with the cats** ("there are actually +1 cats, so instead of 3
   cats, should be 4 cats"): the line under the head counts everyone but a thing, and
   the kitten is a cat (`counted` in `book.json`, `catFind` in `book_test.dart`, which
   checks every case of every book).
7. **Cases up to 5x5 are one page** (ruling "Any page, no filler"): the cards stacked on
   the left with portraits at 0.8 of their size, the grid above the practice grid on the
   right, both as wide as their column (3.25 to 3.4 inches); on any page, left or right.
   From 6x6 a case keeps its two facing pages, and a ruled Notes page goes before one that
   would start on a right page. *Why:* a 4x4 or 5x5 case left half its left page and most
   of its grid's page empty; a book of 60 now has 16 one-page cases.
   *Seen on the pages (of item 4):* where the practice grid is not beside the last card, the cards of
   the largest cases are now often at the smallest size (10, VT323 12.5 points), because
   the first layout chooses the size from the cautious estimate; the second only moves
   and sizes the grid. Measuring the cards at more than one size is not built.
8. **"Grid" and "Case"**: the books' own words say grid ("What you will see on the grid",
   "Not every grid has all of them", the promo square "Statements on the left, the grid
   on the right"). The glossary's **area**, which the books print from the engine, said
   "A room or zone of the map" until 2026-12-07 and now says "of the grid"
   (`lib/engine/lang/en/en_glossary.dart`); the other languages are checked in the review
   round of 2026-12-07.

Kept: "N people" (owner, 2026-12-07) and no word of theft. The subtitles "Lost treasure
logic puzzles" and the rest keep "puzzles" as the name of the genre.

### Lost and found (2026-12-07)

The owner ruled on 2026-12-07 (problems 109 and 110) that nothing is stolen, in the game
and so in the books: the detective's thing is lost, and the one person alone with it found
it (GEN-059, GEN-060). *Why:* the owner: "This shifts the game perspective over on a more
positive side." The books follow (proposed copy, after the approved copy of 2026-12-02
below): detective sub **Lost treasure logic puzzles**; line **Something is lost. Everyone
says where they were. One of them found it.**; tips_last **Nobody says where the lost
thing was. It goes last, on the only square left.**; the answer line "Who found the
ruby?" and, at the foot of the answers, "It was found by" ("The thief is" until then). The
How to play page and the cards follow the engine: "What is lost has no statement of its
own: look for it on the square left over. The one person in the same area found it.",
"The lost ruby. ...". The books are not made again yet: the next build carries the words.
The table and paragraph below tell the words of 2026-12-02 to 2026-12-07.

### The ruby round (2026-12-02)

The owner ruled on 2026-12-02 that nothing is murdered: a thing is stolen, and the one
person alone with it is the thief (GEN-059); no word of the books speaks of a crime of
violence (GEN-060, whose test reads `BOOKS` in `tool/make_book.py`). *Why:* the owner:
"no murder keyword anywhere, this would help the rating, and make the book more child
friendly". The books follow:

| Field (`BOOKS`) | Before | After |
|---|---|---|
| title, all three books | Detective Sudoku | **Ruby Detective Sudoku** (the working name, owner 2026-12-02; TODO 49) |
| detective sub | Murder mystery logic puzzles | **Stolen treasure logic puzzles** (approved) |
| detective line | Everyone says where they were. One of them was alone with the victim. | **Something was stolen. Everyone says where they were. One of them took it.** (approved) |
| detective tips_last | The victim says nothing and goes last, on the only square left. | Nobody says where the stolen thing was. It goes last, on the only square left. (spec 4.10, taken by the owner) |
| answer line of a case | "The murderer is" on a case about a victim, else "Who took the wallet?" | "Who took the ruby?", "Who found the mouse?": every case is about a thing (proposed) |

The cat and Christmas books keep their sub, line and tips. The "How to play" page is
the engine's `howToPlay`, so it says what the game says: "What was stolen has no
statement of its own: look for it on the square left over. The one person in the same
area as it is the thief: they took it." (since 2026-12-06, owner, review walkthrough;
"Nothing is said about what was stolen: it is on the square that is left" until then, too
broad as statements about everyone count it; "Every person", no longer "Every suspect";
"Never two people in one row or one column", as a grid may have an empty column) The detective book's cases are about the ten stolen things in
turn, as the game's are (`findOf`); the silent piece's card is grey with its sentence
("The stolen ruby. ..."). `book.json` names the silent piece `silent` (was `victim`).
The three books are still one per story: detective (the ruby and nine other stolen
things), cats, Christmas.

**Made again on the evening of 2026-12-02**, end to end, after DATA's final packs of the
ruby round (cases with `--force`, pictures, pages): **the current files are in
`output/20261202_225136/`**, pictures of pages in its `_look/`. All three books 158 pages;
KDP A4 PDFs 20.2 to 21.6 MB, Etsy PDFs 18.6 to 19.9 MB (the Christmas Etsy files are
within 0.1 MB of the 20 MB read as Etsy's limit); 0 maps show an object without a
drawing; one practice grid under `practice_min` (Christmas 11-04). No word of GEN-060's
list is in the text of any of the three KDP PDFs (scanned with PyMuPDF).

Looked at: the three title pages ("Ruby Detective Sudoku" fits on one line at 40
points; the detective sub and line as approved), the detective "How to play" (the
engine's new third step and the new last tip), case 31 of each book (detective "The
Third Berth", Train; cat "The Wrong Reservation", Hotel; Christmas "The Vanishing
Present", Ski Slope, one of the new Christmas places) on both pages, and the detective
book's last page of solutions ("Finn was the only person with the ruby in the Dino
Room. Finn took the ruby."). Found:

- **Three of the five detective finds in the book had no drawing** (ruby, crown,
  pocket watch): their card and their solved map showed a black disc with "V", 36 of 60
  cases. The cat book's toy bird likewise (12 cases). *Since fixed:* all four are drawn
  (`assets/art/things/`, checked by the docs audit of 2026-12-03).
- **A book used five of the ten finds, not ten.** *Since fixed (2026-12-03, GEN-059):* a
  book case's id ends in its number in the whole book (1 to 60, `bookCampaign` in
  `lib/gen/gen_book.dart`), so every book has all ten finds six times each. Until then
  `findOf` took its turn from the last number of the case id, and a book case's id ended
  in its number inside its chapter (1 to 5): the detective book has 12 each of ruby, wallet, necklace, crown, pocket watch,
  and none of painting, gold coin, diamond ring, keys, piggy bank; the cat book likewise
  stops at the toy bird. The Christmas book names its lost thing itself and has all ten.
- The necklace on the cards is still the drawing with a red jewel the owner asked to
  have redrawn (it can be read as the ruby).
- The Christmas book still calls its cast "suspects" under a case's head while its
  statements say "friend"; the running head says "CAT" while the main page says
  "Cats". Both are the books' own words, unchanged, for the owner.

### What was looked at (2026-12-02)

Pictures of the KDP A4 PDFs at 100 dots an inch, in `output/20261202_203125/_look/`:
the first spread of each book's first case, the 9x9 spreads (detective 55, Christmas
60, cat 60), the cat book's "The Second Whistle" (17), a page of solutions (detective
156), and Etsy Letter page 138. Every run checks that each case opens on a left page
with its practice grid on it and that the PDFs hold only the game's faces, embedded.

- **Sizes:** all three books 158 pages (the practice grid takes no page). KDP A4 PDFs
  20.4 to 21.1 MB, Word files 78 to 90 MB; Etsy PDFs 18.7 to 19.6 MB, Word files 26 to
  31 MB. *Why Etsy's pictures are smaller:* the first run of the day, with the practice
  grids and portraits at KDP's share, made Etsy PDFs of 20.0 to 20.8 MB, over the 20 MB
  a file (still read from summaries). The margin under 20 MB is now small.
- **The margins** read well: the wider inside margin of 2.4 cm leaves the cards and the
  map clear of the spine; the map of the right page is 6.65 inches wide (6.92 before).
- **The practice grid** reads as a scratch area: pale, clearly not the map, with walls,
  area names and numbers still to be made out. The numbers round it are small (about
  5 points on a 9x9 grid); a pencil does not need them.
- **The 9x9 cases are crowded.** Nine cards and the grid beside the last one: the
  statements are set at the smallest size (10, VT323 12.5 points), as before for the
  largest cases, and the grid is 2.9 inches (6.5 mm a square). The cat book's cases
  11-04, 12-04, 12-05 and the Christmas case 12-04 get a grid under `practice_min`.
  Yet the left page keeps 1.5 to 2 inches free at its foot, because the estimate of the
  cards' height (`left_height`) errs on the large side by up to half an inch on a page
  of nine cards; a measure from a first PDF would let the cards grow, and is not built.
- **The pages of easy cases** keep a third of the page free under the practice grid.
  Not changed: the grid is already at its largest (3.4 inches, or a card's width).
- **Sofas along a top or bottom wall** still have their back to the room (cat book
  page 49, "The Second Whistle": the long sofa on row 5 against the bottom wall). The
  mirroring of APP-UX-016 turns a drawing left to right, and a horizontal sofa is drawn
  with its back at the top; it needs a drawing from the other side or a generator rule.

**How long a run takes** (this machine, 2026-12-02, other runs going on): the cases 2 to
7 seconds, the pictures and words 4 to 5 minutes, the pages about 12 minutes (the
intermediate pictures are no longer optimised PNG files, which had taken half the time
of a book).

## The books of 2026-12-01

The three books were made again on 2026-12-01, end to end, after the owner's rulings of
that evening and after the art and the wording of that evening were finished, and were
looked at in pictures of the PDF. Their files are in `output/20261201_192835/`
(current until 2026-12-02).
Earlier runs of the day: `output/20261201_175610/` (before the rulings: Trebuchet MS and
Arial, Christmas 40 cases) and `output/20261201_183726/` (pixel faces, Christmas 60, but
drawn before the last art and with nine lost things). The files of 2026-11-27 stay in
`output/20261127_001714/`, with the cases they were made from.

**How long a run takes** (this machine): the cases 7 seconds, the pictures and words
4 minutes 20 seconds, the pages about 13 minutes for all twelve files and the promo
squares, most of it Word.

### The owner's rulings of 2026-12-01

1. **People in print: as made.** A card shows the person's own head with their looks and
   their letter on a disc of their colour at its corner; a solved map shows lettered
   discs. *Why:* the reader writes letters on the map, so the letter must be on the card;
   the head ties the card to the game.
2. **The game's four pixel fonts, in the jobs they have in the game**
   (`lib/theme/faces.dart`): VT323 for text, Jersey 15 for bold and headings, Tiny5 for
   the names of the areas and the numbers on a map, Geist Pixel (Square) for the letter
   on a disc or a badge. No other face anywhere: not in the DOCX or the PDF, not in the
   pictures. *Why:* one look for game and books, and all four are under the SIL Open
   Font License, which allows embedding them in a book for sale.
3. **The Christmas book has 60 cases across all levels**, like the detective book (see
   "Which cases").
4. **Wait for the art; do not leave objects out.** The books are not for sale until no
   map shows an undrawn object (see the status at the top).

### Fonts in print

- **Where each face is.** VT323 and Jersey 15 are text in the PDF, embedded as subsets
  by Word. Tiny5 and Geist Pixel are inside pictures: Tiny5 in the maps, drawn by the
  game's `CaseGrid` in `test/book/book_test.dart`; Geist Pixel in the discs of the solved
  maps (same test) and in the letter badge of a card (`Pictures.avatar` in
  `tool/make_book.py`, drawn with Pillow from `assets/fonts/GeistPixel-Square.ttf`).
- **Checked on 2026-12-01** with pypdf on all fifteen PDFs of `output/20261201_192835/`:
  every book PDF holds VT323-Regular (twice, as two subsets) and Jersey15-Regular, every
  promo PDF VT323-Regular only (its pages are pictures); every one embedded, no other
  face. `tool/make_book.py` fails a run otherwise.
- **Sizes, chosen by looking at pages.** Every size the pages ask for is set 1.25 times
  larger in VT323 (the game uses 1.3; on paper 1.25 kept the page counts), bold is
  Jersey 15 at 0.92 of that, and a space of VT323 is 0.16 of the size narrower, as in
  the game. *Why:* VT323 is drawn small for its size and is monospaced, with spaces as
  wide as a letter. A pixel face has no italic: what was italic is set upright.
- **A case's cards are set as large as the page allows** (2026-12-01): 14 points (17.5
  once enlarged) down to 10, the largest at which the cards fill at most nine tenths of
  the page, measured beforehand from the faces' own widths and line heights
  (`Book.left_height`). The estimate errs on the large side (it was compared with the
  PDFs: never more than 0.2 inches short); `check_pdf` still checks that every case opens
  on a left page. Until that day the size went by the number of people only, and a page
  of nine people was set at 12.5 points with a third of it empty; and every row of cards
  ended in two empty lines (0.3 inches), which are gone.
- **What to write on a copyright or credits page** (proposed; the OFL does not require
  it in a document, it is a courtesy and tells a reader where the faces come from):

  > Set in VT323 (Copyright 2011, The VT323 Project Authors), Jersey 15 (Copyright 2023
  > The Soft Type Project Authors), Tiny5 (Copyright 2022-2024 The Tiny5 Project
  > Authors) and Geist Pixel (Copyright 2026 The Geist-Pixel-Font.Git Project Authors),
  > all under the SIL Open Font License, Version 1.1 (openfontlicense.org).

  *Why it is enough:* the OFL (section "Permissions" and its FAQ) allows embedding the
  fonts in a document, and a document made with them is not itself under the OFL; the
  licence text travels with the font files, not with the book. The books do not sell
  or hand out the font files.

### What was found

- **The books could not be made at all.** The case files of 2026-11-27 no longer parse
  ("an extra statement is false: C is beside b": "on" is not "beside" since GEN-047).
  `tool/make_book_cases.dart` keeps a file that exists, so nothing made new ones.
  *Rule (2026-12-01):* after any change to the generator or the rules, the cases of the
  books are made with `--force`; `test/book/book_plan_test.dart` now fails in the gates
  when a book case can no longer be made.
- **The pictures of the words showed black boxes** where a number or a letter belongs:
  they ask for the game's own fonts, which the test runner does not have. The test loads
  the four font files under the game's names, and the run fails when one is missing.
- **Cases started on right-hand pages.** A place has up to 34 objects now, and the
  chapter's page of objects ran onto a second page in 4 of the 12 chapters of the
  detective book, and in the other books too; at KDP's Letter margins the first page of words ran over too. The page of
  objects has five or six columns now and each picture one box; the pictures of the
  words give way on a short page.
- **The cards showed people as the game no longer does:** the whole pawn of 2026-11-26
  with the letter on its body. The pawns have no scarf, show the Christmas cast with
  looks no case gave them, and do not exist for the four reindeer, who were plain
  discs. A card now shows **the person's own head with their looks laid over it**,
  drawn by the game's own painter (`PieceView`, `pieceOf`), and **the letter beside it**
  on a disc of the person's colour. Ruled by the owner the same evening.
- **The Christmas book had no looks.** Its hard and expert cases give the cast hats,
  glasses and scarves now, the reindeer included, as the Christmas pack does (GEN-042);
  `test/book/book_plan_test.dart` checks that a reindeer wears looks somewhere in the
  book. It keeps to the lost things that are drawn: `drawnLostThings` was 10 (the toy
  drum included) at the final run of 2026-12-01.

### What the books show now

- **Maps:** the game's own grid with nobody placed: the floors and objects, long and
  cornered objects in their own drawings (the vehicles in the drawings from the front
  and above of 2026-12-01), doors and windows, the names of the areas, and **numbers**
  on all four sides. **Every object on every map of the three books has its drawing**
  (0 of 180 maps show a labelled shape; 71 of 160 on the afternoon of 2026-12-01).
- **Solved maps:** people as **lettered discs** with the small marks for hat, glasses
  and scarf, the silent piece with its gold ring, a thing to find as its drawing. The
  grid draws letters whenever it is on paper (`heads: heads && !onPaper`), so a solved
  map never showed heads; what this document said on the morning of 2026-12-01 was
  read from the code wrongly.
- **Statements** are the engine's sentences in British English, mixed kinds (GEN-025),
  with "column 3" and "row 2"; the solutions name a square "column 2, row 3" in the
  JSON, which the pages do not print.
- **The pages of words** hold the terms each book uses, nine to a page.
- **The page of objects** of a chapter says how many squares a long object covers.
- **Sizes on 2026-12-01** (for 2026-12-02 see "The books of 2026-12-02"): all three
  books 158 pages, in A4 and in Letter, KDP and Etsy (60 cases:
  title, contents, how to play, three pages of words, a notes page, 12 chapter spreads,
  60 case spreads, 7 pages of solutions). PDFs: KDP 17.9 to 19.4 MB, Etsy 16.7 to 17.9 MB
  (Etsy's limit read as 20 MB, not checked); the KDP Word files are 59 to 65 MB.

### What waits

- **Not for sale** until a copyright page, a cover and the final title exist (the
  drawings and the vehicles are done; see the status at the top).
- **The books' own words (owner):** all of `tool/make_book.py`, with "2 squares" under
  a long object. The Christmas book calls the cast "suspects" in the line under a title
  while the engine says "friends" ("the only friend who was beside a workbench").
- **The Christmas titles repeat their adjective ten times in a row** ("The Wandering
  Present", "The Wandering Star" ...): the adjective changes every `drawnLostThings`
  cases so that no title comes twice. Correct, and monotonous; another scheme is the
  owner's to ask for.
- **The size of a case's cards varies** from case to case (14 for most, down to 11.5
  for a full page with a rules box). Whether that is noticed on paper is not known.
- **An engine sentence that reads oddly in a book** (not the books' to change):
  "A dark object blocks its square; a light one can be stood on" (`howToPlay`) is true
  of the shapes without art and not of the drawings. (The cat book no longer says "the
  only person" of a cat: the final run's statements count cats, `output/book/cat/book.json`.)
- **Solved maps of 8x8 and 9x9 are small** at nine to a page (2.1 inches): the discs can
  be read in the PDF, on paper it is not known.
- **No title-page verso:** no copyright line, no publisher, no year, no ISBN place, no
  line on how the pictures were made. The PDF's author field is empty.
- **The pixel faces on paper** are judged on a printed proof, not on a screen: VT323
  at 17.5 points reads well in the PDF at 150 to 200 dots per inch; its thin strokes in
  grey (page numbers, "page 46" in a chapter list) are the first thing to check on
  paper.
- **Resolution.** A drawing is 128 pixels a square. On a 4x4 map a square is 1.56 inches
  wide (82 pixels an inch of real detail), on a 9x9 map 0.73 inches (175). The map
  picture itself is 2200 pixels wide for KDP (about 320 an inch) and 1150 for Etsy
  (about 160), so a checker counts those; the drawings inside are enlarged and
  smoothed. Whether that reads as intended pixel art or as blur is judged on a proof.
- Everything in "Not done, and not checked" below.

## Not done, and not checked

- **German** (asked for on 2026-11-26). The game's sentences are written per language
  in `lib/engine/lang/`; there is no German wording, and German left the game's plan on
  2026-12-01 (TODO 44, 115).
- **Covers** for KDP (front, spine, back, with bleed) are a separate file KDP asks for.
- **The store rules were read from summaries, not from the stores' own pages**: KDP's
  margins by page count, whether KDP prints A4 in every marketplace, KDP's duty to
  declare AI-made pictures and text, Etsy's rules on AI-made and machine-made listings,
  Etsy's file size limit. To be read on kdp.amazon.com and etsy.com before uploading.
- **No printed proof.** Whether a 9x9 map reads on paper is judged on paper.
- The books use the places of their mode's pack (twelve each, `bookSettings`; the sixteen of the first packs until 2026-12-02). More places: `docs/Settings.md`,
  "Proposed places".
- A worked first case step by step on the "How to play" page, a black and white edition
  and blank grids to print are in the examples and not in the draft. A black and white
  edition is more than a switch: the areas are told apart by their floors and the
  people by the colour of their discs, and neither was looked at in grey.
- **A book in another language.** The engine's sentences exist in eight languages since
  the evening of 2026-12-01 (`lib/engine/lang/`), but the six beside English are agent
  drafts no native speaker has read (TODO 142), so no book is made from them. It also
  needs the books' own words moved out of `tool/make_book.py` into a table per
  language; the test sets `Language.enGb` in one line.
