# Books: the printed and downloadable editions

**Status: first draft built 2026-11-27, made again on 2026-12-01 after the game changed
and after the owner's four rulings of that evening (section "The books of 2026-12-01"),
and on 2026-12-02 after the owner's rulings of that day (section "The books of
2026-12-02": KDP in A4 with the owner's margins, a practice grid, portraits without a
circle, a running head with mode and place), and in the ruby round of that day (a
stolen ruby, no victim; the title "Ruby Detective Sudoku"). Since 2026-12-08 in all ten
languages of the game's menu (section "The books in every language"); the eight beside
English are agent drafts read by ChatGPT only. Every word of the books themselves
(titles, headings, tips, the pictures for the shop) is proposed copy, not approved.
Nothing has been uploaded anywhere.**

**The books are not for sale** (owner, 2026-12-01) until all of these hold: no map shows
an object without its drawing (the count is printed by every run of
`tool/make_book.py`), the vehicles on the maps are the drawings from the front and above
of 2026-12-01, and a copyright page, a cover and the final title (TODO 49) exist. The
first two hold since the final run of 2026-12-01 (`output/20261201_192835/`); the
copyright page, the cover and the final title do not exist.

Three books, one per story: **detective**, **cats and mouse**, **Christmas**. Each is made
as a PDF: in A4 for a paperback at Amazon KDP (owner, 2026-12-02; until then also in US
Letter, and in Letter again on request since 2026-12-10, `--sizes letter`, for KDP's
Expanded Distribution, TODO 202), in A4 and in US Letter as a download for Etsy, plus square pictures for the
Etsy listing (owner, 2026-11-26). The pages are HTML and CSS printed by headless Chrome
since 2026-12-08 (next section); no Word file is made any more.

**Changed on 2026-12-09, afternoon:** the solutions' heads, the cases in page order with
one-page cases in place of Notes pages, a chapter's list at the body's size, the pages of
words at even spacing with three more pictures, the objects of a place on two pages
(TODO 278-281, 286; section "The owner's layout requests of 2026-12-09, afternoon").
Not yet made in every language: the English books of `output/20261209_175500/` show it,
with the evening's six solutions a page and the one page order (nine PDFs, every check
passed; Detective 151 pages, Cats 155, Christmas 153).

**Changed on 2026-12-08:** the owner moved the layout from Word to HTML and CSS printed
to PDF by headless Chrome and changed the page plan with it (next section); after the
proof of the key pages the owner ruled on its design the same evening ("The owner's
rulings on the proof"), and every book of every language is made this way since. What
the Word layout did is in docs/History.md (2026-12-08, "The books leave Word").

## The books match the app (owner, 2026-12-12)

**The books match the app.** A book prints the cases of the app's packs as they are (GEN-085:
the book tool takes them from the packs and never makes its own), so a book is made from the
same commit as an app release, after it: the app is released first, then its books, and each
book names the app version it matches. *Why:* the owner, 2026-12-12: "the books must match
the app. When the app is released, the books get released afterwards, and should reference
the compatible app version at the time of their release." A reader who types a book's app
code or looks for a book case in the app must find the same grid; a regeneration between the
two would change it.

**The copyright page prints the version** since 2026-12-12, and since 2026-12-13 right above
the website's address: "The cases match version {version} of the app. Find more about the app
on our website." (`BookLine.appVersion`; the owner's words, 2026-12-13 midday, so that the
line points the reader to the address under it; from 2026-12-12 to 2026-12-13 only the first
sentence, under the edition line; the other nine languages agent drafts read by nobody
fluent), with `{version}` the version of `pubspec.yaml`
without its build number (`app_version` in `tool/make_book.py`; 1.1.0 today). Until then no
book named the app's version. The step in the release workflow is TODO's (docs/process/
Releases.md, "Books after the app").

## The freeze (owner, 2026-12-18)

**The book cases are frozen, and each code keeps its case** (GEN-108; owner, by multiple
choice before bravo, "Codes and cases"). `lib/data/books/frozen_cases.dart` holds the 360
cases of the three books (120 a volume), each text exactly as the packs held it on the day
of the freeze, with its certified solution; `tool/generate_cases.dart` carries each one into
its pack verbatim and makes only the slots that have none. *Why:* a printed book must match
the app of every later build, not only of the build it was made from; until then (from
2026-12-11) every regeneration made the 360 cases again and the codes opened new grids.

```
dart run tool/generate_cases.dart          # the packs; a frozen case is carried, never made
dart run tool/freeze_books.dart            # the freeze from the packs (a new slot's case added)
dart run tool/freeze_books.dart --check    # compare only
```

**The packs keep the book's own order** (GEN-085 as amended; owner, 2026-12-18, "Cut the
loop"): a pack's book slots stand in the plan order of `bookCampaign`, no longer in the
printed numbers. *Why:* the printed numbers come from the page order, which depends on the
lengths of the texts in ten languages; renumbering a book moved its slots in the packs,
which changed the books again. Renumbering (`tool/number_book.dart`) now changes no pack.

The first freeze was made on 2026-12-18 from the packs regenerated that day (with the rule
of no opening on the board's bottom edge, GEN-107). A new edition and a rule that a frozen
case breaks: docs/process/Releases.md, "Freezing the books".

## "What you will see": the objects of the cases, the doors and windows apart (owner, 2026-12-19)

On the draft books of 2026-12-19 (page 15 of the Romanian Detective book) the owner found
the doors and the window among "Nobody can be on these", in drawings the board no longer
shows, and asked for multiple choice (output/scratch/more125/openings_options.png):

- **Only the objects of the chapter's cases.** "Only those in the cases": a chapter lists
  the objects that stand on at least one of its grids (`kindsUsed` in
  test/book/book_test.dart). *Why:* every object of the place was listed until then, and 7
  to 24 a chapter were met on no grid of the book.
- **The doors and windows in a small part of their own**, "shown inside the walls, in a
  small sub section of their own. Latest pictures of objects/windows/doors must be used,
  not old drawings". After the objects nobody can be on: the heading "Doors and windows"
  and the line "They sit in the walls. Whoever stands on the square beside one is in front
  of it." (copy approved by the owner the same day, ten languages, `BookLine.doorsTitle`,
  `doorsNote`), then the closed door, the open door and the window, each only where the
  chapter's cases hold one, named by the glossary's cards (`closeddoor`, `opendoor`,
  `window`, GEN-097). Each picture is a piece of one of the chapter's own maps cut round
  the opening (test/book/book_openings.dart), drawn as a scene (`CaseGrid.scene`: no
  name's tab, faint lines), the piece with no object on the squares it joins and in a wall
  across where one is; so it is the board's drawing in the place's own wall (APP-AST-007,
  test/book/book_openings_test.dart).

From 2026-12-11 ("The doors and windows should be explained in the books as objects too")
until 2026-12-19 three tiles stood among the objects nobody can be on, in the board's
fallback drawings `objects/door_open`, `door` and `window` (docs/History.md).

## A word's example: "Example:", the lightbulb, the quotes (owner, 2026-12-19)

Every example sentence of a glossary word reads **Example:**, the game's lightbulb, then
the sentence in the language's own quote marks: Example: 💡 “She was on the **stool**.”
The owner asked for it on the books' "What the words mean" on 2026-12-19 ("Example:
[lightbulb] "She was on the stool" instead of She was on the stool"), chose look A of three
in a mockup, approved the label words and asked for it on the books' small word cards and
in the app's glossary too. APP-UX-087 owns it.

## The pencil over the practice grid (owner, 2026-12-19)

"Instead of 'Try ideas here' could we please use a pencil image, e.g. a horizontal image of
a pixel-style classical pencil": of three drafts (output/scratch/more125/pencil_options.png)
the owner chose "C: PixelLab 2", "Pencil alone": a pencil (`tool/book_art/pencil.png`, the
books' own, not shipped with the app) over every practice grid, no words. *Why:* the owner's
request; it reads the same in every language. The words "Try ideas here" stood there until
then (`BookLine.practice`, kept in the wording).

## The owner's requests of 2026-12-10, mid-morning (TODO 302 to 309)

Asked with three screenshots in `input/` and a second note the same hour.

1. **No line twice on a case's statements page (TODO 302, `input/1`):** the cats'
   climbing line ("Cats can also sit on the wardrobes, the shelf and the washer.") named
   objects the line "Cats can be on:" already lists, so the books leave it out
   (`book_test.dart`, `'rules'`); the game keeps it, having no such list. **The statements
   about everyone** ("No cat was on the bed, and the sock wasn't there either.") stand
   behind a lightbulb like the rule lines, not in a yellow box (`case_top`; the box from
   2026-12-07 until then, `.general` gone from the stylesheet).
2. **The bath's word is a chip (TODO 304, `input/3`):** "Pisicile nu intră în cadă." links
   "cadă" to the bath's card, as the climbing line links its objects; every language has
   its word (`catsBathWord`; `catsWaterLine` in base.dart links it beside the water).
3. **Cats, Normal, case 12 (TODO 303, `input/2`)** has one solution by both solvers
   (`book-cat-02-19`, "The Lost Sardine Tin in the Barn"). The last step hangs on the
   find taking a column of its own: with the cats placed, the tin has two squares in the
   Field in row 2, and Adam's column rules one out. The game says this only as "look for
   it on the square left over" (How to play) and "No two cats share a row or a column"
   (glossary); a clearer sentence is proposed to the owner (TODO 310).
4. **The hint walks (TODO 305):** a statement of the person's own that takes nothing the
   taken lines and the other told statements do not is no longer told
   ([Hints.md](Hints.md), "The order of the reasons", 2).
5. **The area tags (TODO 312, `input/2.png`, the Cats book's cases 3, 4, 7, 8, 9, 11; the
   owner first wrote "Detective"):** "Living Room" and "Bathroom" looked narrow because a
   tab took the fewest squares that held its name, squeezed to 60% of the face. Ruled
   "Full width first, then the bottom wall" (APP-UX-008): a tab runs across its top row at
   full width; when the row is too short (case 8's Living Room, case 11's Orchard), it
   stands on the area's bottom wall at its left; only then squeezed, then down the column.
   Ruled too: **printed tabs half opaque** (solid since 2026-12-02; the game's 35%).
6. **The float words (TODO 313, case 17):** "raft", "boat" and "canoe" in the water line
   are chips that open the object's card, in every language (`catsFloatWord`), as the
   water and the bath are.
8. **The Cats book's subtitle (TODO 315, noon):** "Enigme de logică cu pisici" in the
   owner's words; English "Logic puzzles with cats" (proposed) and every other language
   likewise, the mouse no longer named ("It's not only about the mouse, but also other
   things"). `BookModeLine.sub` for Mode.cat: the title page, the cover, the PDF's title,
   the settings sheet's subtitle.
9. **A QR code on the cover (TODO 316):** `https://jini.solutions/` as a 24 mm code in the
   lower left of the back cover, above the website line (`qr_data_uri` in
   `tool/book_cover.py`, drawn by the `segno` package: `py -3 -m pip install segno`;
   without it the cover prints with no code and the run reports a problem).
7. **Room sizes (TODO 314, GEN-086):** "the bathroom should be the smaller room, and the
   livingroom the bigger room": the generator rejects a home whose bathroom or hall is
   larger than a bedroom or a kitchen, or whose living room is not the largest room. Every
   pack and the three draft books made again the same day.

### The shade in the pictures (2026-12-10, late afternoon)

Since the rooms indoors are drawn in shade (APP-UX-037), every case picture of a book
carries it, and the cover too (its picture is the title page's map): the books of
`output/20261210_172135/` are the first (owner: "make sure that the lighting effects
appears in the books as well, and also on the book covers"). A batch made with
`--reuse-pictures` keeps older pictures, so after a change of the grid's look the batch
runs without it. Since the evening of 2026-12-10 the shade has three levels (8% in the
open, 20% under half a roof, 32% indoors) and every generated room its windows (GEN-087);
since 2026-12-11 the books' cases too, made with the packs (GEN-085; until then they were
frozen and showed the new shade on their old windows).

### The cover and KDP's settings (TODO 306 to 309, 2026-12-10)

*Why (owner, 2026-12-10):* "generate a pdf with the exact sizes for KDP containing the
cover for the paperback", "generated together with the books"; "a txt in the output with
the book settings, fields required, and what to fill in, including sizes and also
descriptions, tags"; the KDP pages read by subagents, the algorithm reviewed by ChatGPT
and Gemini.

- **KDP's numbers** were read from kdp.amazon.com on 2026-12-10 by two web agents
  (`output/kdp/kdp_facts_2026-12-10.md`): cover width = bleed + back + spine + front +
  bleed, height = bleed + trim + bleed, bleed 0.125 in; spine = pages x 0.002347 in for
  premium colour on white paper, the one colour option KDP offers for A4 (standard colour
  "is not available for the A4 paper size"); spine text from 79 pages, 0.0625 in from the
  folds; the barcode KDP's own, in the lower right of the back cover; 650 MB a file at
  most, 40 advised; CMYK recommended, no colour profile, flattened, 300 dpi.
- **`tool/book_cover.py`** computes the geometry from KDP's trim in inches (A4 is 8.27 x
  11.69 in there, 210.06 x 296.93 mm) and the even page count (KDP adds a blank page to an
  odd book), lays the cover out in HTML (back, spine, front; the book's colours and faces;
  the title page's picture at 66 % of the front, over 300 dpi from the KDP map; text 0.25
  in inside the trim; a white box 2 x 1.2 in for the barcode, 0.25 in from the spine and
  the bottom trim; the back's text stopped above it) and prints it with the same headless
  Chrome at `@page` = the cover's size, then checks the PDF's page size and count. A
  **guide PNG** draws the trim, the folds, the safe areas and the barcode box over the
  same cover, for the eye, not for upload. The **settings sheet** lists KDP's three tabs
  with proposed answers, the sizes, the printing cost (1.00 + 0.080 USD a page on
  amazon.com for a large trim in premium colour) and the lowest list price at 60 %.
- **Where:** `make_one` writes them beside the KDP PDF, `out/<lang>/kdp_cover/<base>_a4_cover.pdf`,
  `..._cover_guide.png` and `..._kdp_settings.txt`; a `--proof` of the KDP target writes
  the same three into `output/book_proof/`.
- **ChatGPT and Gemini (2026-12-10, `output/translation/ai/kdp_cover_review_*`)** agreed
  with the formula and the barcode place and corrected four things, all taken: the
  large-trim price (0.080, not the help page's 0.065 example), no CSS opacity (live
  transparency in the PDF), a stop for the back's text above the barcode box, KDP's trim
  inches and the even page count. Both: an RGB PDF from Chrome is accepted; spine text top
  to bottom is the English convention, continental Europe runs it bottom to top, KDP takes
  either (open for the owner, per language); the cover's words must match the listing
  (series and volume); AI-drawn art and AI-drafted translations are to be declared;
  "Low-content book" stays unchecked; a free KDP ISBN sets the imprint to "Independently
  published"; expanded distribution is not offered for A4 premium colour.
- **Proposed design, not approved:** there is no cover and no final title (TODO 49). The
  author's name, the finish, the price, the reading age and the AI declaration are the
  owner's (marked OWNER DECIDES in the sheet).

### Letter for KDP and the books measured (TODO 202, 203, 2026-12-10, evening)

- **KDP in US Letter (TODO 202).** KDP's Expanded Distribution takes 8.5 x 11 in and not
  A4 ("The two targets"). `tool/make_book.py` makes the KDP paperback in Letter when
  `--sizes` names `letter` (`extra_sizes` of the KDP target, `sizes_of`): the A4 margins
  in millimetres on the Letter page, the cover at KDP's 8.5 x 11 in trim and the settings
  sheet saying "= US Letter", why premium colour is kept (the A4 paperback's paper, so
  both trims print alike) and that this trim is on the Expanded Distribution list. A run
  without `--sizes` makes KDP in A4 only, as before. KDP Letter is in neither the union of
  spreads nor the shared layout, so the one page order of the frozen codes stays the A4
  and Etsy editions'; a 6x6 case that would not fit the Letter page at the floor is
  reported as "not in the page order", not moved. *Sample:* the English Cats book in
  2.9 min: 251 pages as the A4 edition, 115.9 MB, cards 16.4 and 15.3 points, no
  problem; cover 453.17 x 285.75 mm, spine 15.02 mm; its grid squares 13.3 mm (8x8) to
  21.1 (4x4), the map and the practice grid alike. Whether it is wanted is the owner's
  (TODO 202).
- **Measured, not estimated (TODO 203).** The nine English PDFs of
  `output/20261210_172135/` measured with PyMuPDF (`output/books_measure_2026-12-10.md`):
  cards 17 to 79 mm high; the room under them 9.3 to 17.2 mm on a one-page case and 2.7
  to 39 mm on a spread's cards page (no page has 1.5 to 2 in free since Chrome measures
  every page and the spreads' right page gives both grids the whole height); the smallest
  grid square 13.2 mm (Etsy Letter 8x8; 14.3 on KDP A4), map and practice grid alike,
  none under the 10 mm floor, which `check_pdf` measures on both grids of every page.
  The books hold 4x4 to 8x8 only. Etsy files 18.2 to 18.9 MB in all ten
  languages, KDP 111 to 116 MB. Nothing in the layout had to change.

## The owner's requests of 2026-12-10 (TODO 295 to 300)

Asked on the morning of 2026-12-10, after the phone install, on the books of
`output/20261209_194922/`; the open points ruled by multiple choice the same morning.
What the pages did before is in docs/History.md (2026-12-10).

1. **"How to play": three examples, no word cards (TODO 295).** The cards "Row and
   column", "On" and "Beside" under the example are gone (the words keep their rows on
   the pages of words); after step 3, on the same page, a heading "Examples"
   (`BookLine.examples`) and three boxed examples numbered as the steps, **one per
   step** (owner's ruling): *Read*, Anna's "She was in column 2" with the three squares
   of column 2 ticked (`example_read.png`, a `GridPicture` as the pictures of the words);
   *Place*, Anna on the one square of column 2 in the Kitchen, the rest of her row and
   column crossed out (`example_place.png`); *Find*, the solved 3×3 of 2026-12-08
   (`example.png`). The lines are `BookModeLine.exampleRead`, `examplePlace` and
   `example` (the first two new, PROPOSED COPY), per story (Juniper at Christmas); the
   pictures under `examples` in `book.json`. The measure no longer drops anything from
   the page: it is fitted as a whole (`FIT_MIN['howto']`).
2. **"When you are stuck": the app's hint and the website (TODO 296).** The last tip is
   `BookLine.stuckApp` (owner's ruling "Short"): "In the app, a hint walks you through
   the case on the grid, one step at a time, with the reason for each step. This book
   shows only the solved grids, from page {page}. Find out more on jini.solutions/ruby."
   The page maker puts the first page of the solutions in place of `{page}` and makes
   the address a link (`linked`, `WEBSITE`). The tip of 2026-12-09 that told how to type
   the case's code (`stuckCode`) went with it; the code is explained by its line on every
   case.
3. **The pages of solutions (TODO 297).** The solved maps carry **no numbers** round them
   (`CaseGrid(numbers: false)`) and the **magnifying glass over the find**, drawn as in
   the game (`glass:`); over each grid one centred line, **"Case 35 · page 62 · App code
   840-339"** (the first two a link to the case; it wraps to a second line in a language
   whose code line is long), and nothing under the grid. And **no two area tags side by
   side**: rule 5 of `tabPlace` (R45, a name off a square where someone stands) no
   longer stands a name on a wall from which another area's name hangs, and rule 2 (one
   square wide, an object on top) hangs the name over the object rather than stand it
   over another's (`hung`, `test/widgets/tab_spot_test.dart`). *Why:* case 35 of the
   English detective book (page 234): the find stood on the Street's top-left square, so
   "Street" went to the wall over "Shop" and the two tags touched. The rule is the
   game's too.
4. **A copyright page (TODO 298)**, the verso of the title page (`page_copyright`,
   `k-copyright`), no band and no page number, set low on the page: the book's name,
   "First edition, 2026", "© 2026 Jini Solutions. All rights reserved." (the holder by
   the owner's ruling), the rights sentence ("Except as permitted by law, no part of
   this book ..."), on the Etsy download only the personal-use licence ("This PDF is
   licensed for your personal, non-commercial use. ..."), the app version line (above) and,
   right under it, the website as a link. The
   first batch of the day also had the engine's note ("Every case in this book was
   generated and checked by the game's own engine: each has exactly one solution."), the
   faces' credit (the copyright lines of docs/Licences.md) and "Published by Jini
   Solutions, Bucharest, Romania."; the owner struck all three on reading the PDFs (TODO
   301, 2026-12-10). The faces' licences stay in docs/Licences.md and on the game's
   Licences page. The year is `YEAR` in `tool/make_book.py`, put in place of
   `{year}`. Drafted by the agent and read by ChatGPT and Gemini the same day
   (`output/translation/ai/copyright_review_{chatgpt,gemini}_2026-12-10.md`; both: the
   OFL asks for no credit in a document or a print, the credit is a courtesy; no ISBN
   line until KDP assigns one; "First edition, 2026" rather than "Edition 1"; the rights
   sentence with "Except as permitted by law"; the PDF licence worded as they advised).
   PROPOSED COPY until the owner approves the page. The contents page is page 3 since
   (the bookmarks follow `at['contents']`).
5. **KDP pictures back to full size (TODO 299):** maps 1600 pixels at JPEG quality 92,
   the practice grid 1300, the solved maps 700, as from the HTML layout of 2026-12-08
   until the evening of 2026-12-09 (item 7 of "The owner's layout requests of
   2026-12-09, afternoon"). *Why (owner):* "Amazon KDP has a 650 MB maximum file size
   limit so i think there's no need to reduce the image quality for the KDP". A KDP file
   is about 110 MB again; the Etsy sizes stay.
6. **The books made again (TODO 300)** with all of it and the standing washing line
   drawn anew (docs/Art.md 12.57, cut 2026-12-10).

## The owner's book rulings of 2026-12-09

The owner ruled on the pages of the batch of 2026-12-08 night (B1 to B8; B6, the bath
line, is the wording layer's, in the app and the books alike). What the pages did before
is in docs/History.md (2026-12-09).

1. **B1, Notes:** "in the Notes pages, please remove the additional 4 objects besides the
   heading". A Notes page keeps the chapter's banner and the place in its foot. *Why:* the
   banner already shows the place; the drawings crowded the heading.
2. **B2, Contents:** "in the Contents page, please remove the second column with designs,
   and the numbering before each location". A line is the page number, then the part:
   "14 Home (very easy, easy)". The PDF's bookmarks too: "Home", not "1. Home" (owner,
   2026-12-09, on the first proof). *Why:* the page reads as a plain list, and the
   bookmarks say what the contents say.
3. **B3, What the words mean:** "please make the grids slightly wider (as wide as each of
   the 3 columns are), and then put the text to the right of the grid, so that the grids
   appear one atop the other". Each word is a row: its picture on the left; its title,
   example and explanation on the right, the explanation at the ruled 15 points (never
   fitted). The run tries four words a page, then three, then two, for all editions of a
   book together (`shared_layout`: the fewest any edition holds).
   **Four words a page, the pictures 40 mm wide** (owner, 2026-12-09, on the first proof:
   "smaller pictures, so FOUR words fit a page on A4"; Letter could have stayed at three,
   but the editions of a book share their page numbers). *Why:* a picture a third of the
   text width (54 to 60 mm) fitted three a page, and a book grew by two to four pages. At
   46 mm some books still took three (German cats on KDP A4, German cats and Romanian
   Christmas on Letter), at 42 mm the German cats on Letter, at 40 mm the Italian cats on
   Letter; at 40 mm with 4 mm between two words (5 until then) every book of every
   language takes four in KDP A4, Etsy A4 and Letter (measured 2026-12-09).
4. **B4, the mode's words:** the Cats book says "Cats can be on:" / "No cat can be on:",
   the Christmas book "Characters can be on:" / "No character can be on:", the detective
   keeps "You can be on:" / "Nobody can be on:". The words come from the wording layer as
   per-mode book lines; `tool/make_book.py` takes a line of book.json whose name starts
   with `canBeOnLead` or `nobodyOnLead` and names the book's mode (or the one such line
   naming no other mode), else the plain `canBeOnLead` / `nobodyOnLead`.
5. **B5, the lightbulb:** "in all modes, please prefix the 'You can be on' / 'Nobody can be
   on' each with a lightbulb" (as the app's rule lines). Both lines and the case's own
   rules have the app's lightbulb (`assets/art/ui/icon_hint.png`) at the same size, a
   wrapped line starting under the words, not under the bulb. *Why:* they are all rules of
   the case, and look alike.
6. **B7, a cards page with room to spare:** "for cases that have empty space like Cats #26
   on the hints page, we should center the hints vertically". On a spread's cards page the
   gaps (1) heading line to lightbulb lines, (2) lightbulb lines (and, until 2026-12-10,
   the box) to the
   cards, (3) cards to the answer line are equal and share the room the cards leave; the
   answer line and the rules line stay at the bottom; the cards keep their own height. A
   one-page case has the same equal gaps over its top part (heading, lines, cards, grids),
   each at most 10 mm, the rest at the bottom as before (cap confirmed by the owner,
   2026-12-09, on the first proof; *why:* ruling 6 of the design review, three floating
   blocks on a 4x4 page). Every gap is at least 2.5 mm.
7. **B8, the code on the heading line:** "the code should appear on the same line as the
   Case heading, and the difficulty, size, number of characters, but in the top right
   corner": "Case 48" on the left, the level line centred, the case's code for the app
   right-aligned, in the book's words ("App code 482-913", a book line holding `{code}`),
   in VT323 at most 14 points. Its size is measured per book on the faces' widths so that
   it never reaches the centred level line: half of what the widest level line of the book
   leaves, less the 4 mm gap (a stand-in "888-888" keeps the room while book.json has no
   code; nothing is printed then). A wording of 34 characters on the widest Portuguese
   level line comes to 11 points; "App code 482-913" stays at 14. The tips page ("When you
   are stuck") ends with the "Stuck? …" line when book.json has it (a book line named
   `stuck…`, other than the heading).

### The owner's layout requests of 2026-12-09, afternoon (TODO 278-281, 286)

Asked in the owner's words on the books of `output/20261209_085026/` and built the same
day (DoneLog, "The book layout requests of 2026-12-09"). What the pages did before is in
docs/History.md ("The pages of a book before the afternoon of 2026-12-09").

1. **The solutions (278):** "put the Case number and Page number close together side by
   side, centered horizontally; underneath on the bottom side the app code, without
   writing the 'App code', just the 'nnn-nnn'". Over each solved grid "Case 48" and
   "page 98" side by side, centred (both links back to the case); under the grid the
   case's code as bare digits, "482-913" (`code` of book.json; nothing while a case has
   none). This replaces ruling 8 of 2026-12-08 night (Case left, page right). The code's
   line takes 6 mm of a tile's height. **Six a page, two columns of three** (owner,
   2026-12-09, later the same day; `SOLUTIONS_PER_PAGE`, `SOLUTION_COLUMNS`). *Why:* the
   nine a page of 2026-11-27 were cramped for the 7x7 and 8x8 grids (Gemini's review);
   the nine-a-page rule is in docs/History.md. A book's solutions take ten pages.
2. **No Notes pages (279):** "Instead of the Notes pages ... add at convenient places where
   Notes pages used to be, simply the one-page puzzles." Within a chapter the cases are
   printed in the order with the fewest gaps before a spread, and among those the order
   nearest the generator's (`Book.in_page_order`: a search over the chapter's cases as a
   set and the side of the page; at each step the earliest case still to come that leaves
   the fewest gaps). So a one-page case fills the page before a spread, or follows a
   spread that would otherwise start on a right page. **The cases are numbered in page
   order** ("Case 12" is the twelfth case a reader meets; the generator's id,
   `book-detective-04-20`, keeps the generator's number): a book's `caseHeads`, its
   chapter lists, bookmarks and solutions all follow. The run prints the cases printed out
   of the generator's order. **Where every order leaves a gap, a Notes page still fills
   it**, and the run names it ("Notes pages: 3 (before case 46, 51, 56)"). *Why it
   happens:* a chapter of spreads only (hard and expert, 7x7 to 9x9; and any chapter whose
   6x6 cases all became spreads) has three first pages and five two-page cases, 13 pages:
   its first spread lands on a left page only if the chapter opens on a right page, and
   the next such chapter then opens on a left page. In the books of 2026-12-09 that leaves
   3 Notes pages in the English books (chapters 10 to 12; 4 in the English Cats book) and
   3 to 7 in the others (German Cats, with ten 6x6 spreads, 7). What would end it is the
   owner's to choose: a fourth page in the opener of such a chapter (or the Notes page at
   the chapter's end, so that every chapter opens on a right page), one page of objects
   again for those chapters, or the progression of TODO 282 (10 cases a place, the bell
   topped at Hard), which mixes the sizes of every chapter.
   **One page order for every language** (owner, 2026-12-09, later the same day: "Volume
   1 · Case 48" has to be the same case in every language and in the app). The first
   build of 279 let each language decide its 6x6 spreads (`shared_layout` is per
   language), so the page order and the numbers differed by language (English Detective
   printed the generator's cases 19 and 20 the other way round, German 14 and 15). Since
   that evening **a one-page case that needs a spread in any language built is a spread in
   all** (`union_spreads`: the union over every language whose `book.json` is under
   `output/book/<lang>/<book>/`, measured on the one-page case pages alone, one Chrome
   pass per language and edition; a language that has no fit problem of its own prints a
   few more spreads for it), and **the order is computed once from that union**
   (`page_order`) and written to **`output/book/order/<book>.txt`**: a header line "# page
   order, union of 6x6 spreads over: de,en-GB,..." and then one generator case id a line
   (`book-detective-03-11`) in page order, for `tool/number_book.dart` to number the
   cases the same way (`tool/freeze_book.dart` until 2026-12-11). Where only one language
   is built, the union is that language and the header says so. Every book of a batch is
   checked against the file (a book whose cases are not in its order fails), and a batch
   fails on a case without a code (not the app's case, or not numbered). `py -3 tool/make_book.py --order-only` writes the files from the
   book.json present, lays nothing out and needs no code ("How it is made"); a full run
   computes the order with the same function on the same inputs. *Why the union and not
   the first language:* the order follows which cases are spreads, and a spread cannot be
   un-made where its cards do not fit; the union is the only choice every language can
   print.
3. **A chapter's list of cases at the body's size (280):** "the table of contents should
   have the similar or same font size as most of the rest of the text": `--t-body`, 16
   points, with 3 mm between lines (24 points since ruling 3 on the proof of 2026-12-08).
4. **What the words mean (281):** "distribute evenly the terms and descriptions at even
   spaces vertically" and "add some examples for 'Statements about everyone', 'No
   touching', 'One false statement'". The rows of a page share the page's room at even
   spacing (`justify-content: space-evenly`), and the words are shared out over the pages
   so that no page is nearly empty (26 words in 7 pages: 5, 4, 4, 4, 3, 3, 3; until then
   4, 4, 4, 4, 4, 4, 2). The three words have a picture and a line each, drawn by the books
   themselves (`bookPictures` in test/book/book_test.dart; the game's glossary shows them
   without a picture still): *Statements about everyone*, two areas and three chairs,
   nobody placed, the chairs crossed out and every other square open, under the engine's
   own sentence "**No one** was on a **chair**, and the ruby wasn't there either."; *No
   touching*, a 5x5 grid with Ben on B2 and the find on E5, the four squares left to Anna
   lit and the five a newcomer would count (touching one of them at a corner) crossed
   out, under the engine's rule line "No two people were next to each other, **not even
   diagonally**, and the ruby was next to nobody."; *One false statement*, Anna on A1,
   the find on D2, Ben on C3 and row 4 lit, under the books' own line (`BookLine.
   liarExample`, **proposed copy, not approved**): "Ben said he was in **row 4**. He is in
   row 3, so his statement is the **false** one." The other nine languages carry agent
   drafts of that line. At Christmas the lines name the Christmas lost thing, as the
   glossary's do.
5. **"What you will see on the grid" on two pages (286):** "so that the images would appear
   slightly larger. Some of the images have two variants and they appear quite small".
   The first page the objects one can be on, the second the objects that fill their
   square and the areas; a drawing 26 mm (15 until then), a tile with two drawn variants
   as wide as two tiles with each variant at the full size (they shared one tile until
   then); the columns of a page by how many drawings it holds (`SEE_COLUMNS`: 4 up to 20,
   5 up to 30, else 7), and a drawing never wider than its share of the tile. A chapter is
   three pages before its first case, which is why 279 reorders the cases of every
   chapter.

6. **The Etsy files under 20 MB with 120 cases (TODO 291, 2026-12-09 evening).** The
   first build of the 120-case books (`output/20261209_183048/`) made Etsy PDFs of 32.6 to
   33.9 MB (the 60-case books were about 18 MB): the maps alone were 13 MB (120 JPEGs of
   900 pixels at quality 72, 109 KB each), the practice grids 7 MB (720 pixels in sixteen
   greys, which Chrome stores as raw pixels packed with Flate, 57 KB each), the solved
   maps 4 MB, the twelve place strips 1.7 MB, everything else about 8 MB. **For the Etsy
   target only** (the KDP pictures and files are untouched, byte for byte): maps 560
   pixels at quality 60, the practice grid 520 pixels in eight greys, the solved maps 300
   pixels, the place strips at their own pixels (enlarged three times they were 1.7 MB,
   enlarged twice no less). *The trade, measured on the English Cats book in A4:* a map
   is printed at 114 dots an inch on a 9x9 spread and 164 on a one-page case (183 to 264
   before), the practice grid at 111 to 152, a solved map at 116 (155 before); the maps
   5.5 MB, the practice grids 2.8, the solved maps 2.1. *The files (English, A4 and
   Letter alike):* Detective 18.2 MB (32.6 before), Cats 18.8 (33.9), Christmas 18.9
   (32.9); the margin under 20 MB is about 1.1 MB. *Why these and not
   fewer pages:* the page plan is the owner's; a download is read on a screen, where 560
   pixels show a map at about its printed size, and printed at home. The sizes are in
   `TARGETS['etsy']` in `tool/make_book.py`; the pictures are made again under a cache
   folder named by them.
7. **The KDP files well under 100 MB (TODO 292, 2026-12-09 evening).** With 120 cases a
   KDP file was 107 to 111 MB (57 with 60): a map 1600 pixels at JPEG quality 92 was
   459 KB, the practice grid (1300, grey) 230 KB, a solved map (700) 142 KB, 100 MB of
   pictures a book. Since that evening maps 1300 pixels at quality 88, the practice grid
   1000, the solved maps 640 (the heads 320 and the drawings as before). *The trade,
   measured:* a map is printed 8 to 12.5 cm wide, so 1300 pixels are 265 to 410 dots an
   inch (measured in the PDF: 279 to 405; 340 to 500 before), the practice grid 214 to
   312, a solved map 251 to 407 on its tile; all about or above the 250 to 300 a print
   resolves, and quality 88 on flat pixel art shows no ringing at that size (a 300 dpi
   crop of a 9x9 map was looked at). *The files (English, A4):* Detective 74.3 MB
   (108 before), Cats 77.0 (112), Christmas 75.1 (108); 72 MB of the 77 are pictures,
   so the next step down would be the pictures again. The owner's ruling 6 on the proof of
   2026-12-08 ("about 59 MB, the best print quality") is kept in spirit: a print cannot
   tell the two apart, and a 110 MB upload is slow and near KDP's 650 MB limit for a
   series of volumes. **Undone on 2026-12-10** (owner, TODO 299: KDP's limit is 650 MB
   a file, so the quality need not go down): 1600, 1300 and 700 at quality 92 again.

Found on the way (2026-12-09): since the book codes of that morning `book_test.dart`
named the case's code `code`, the name of the language, so the maps and solved maps of
every language were filed under the case's code (`output/book/639966/detective/maps/`)
and drawn once, in the first language's words: the books of `output/20261209_085026/`
show English area names on every map. Fixed (`caseCode`); the maps of every language
must be drawn again (`py -3 tool/make_books.py` without `--reuse-pictures`, or after
deleting `output/book/<lang>/<book>/maps` and `solved`).

## The layout in HTML (owner, 2026-12-08)

The owner ruled on 2026-12-08:

1. **The pages are HTML and CSS, printed to PDF by headless Chrome** (`chrome.exe
   --headless=new --no-pdf-header-footer --print-to-pdf`), not laid out in Word. *Why:* a
   batch of ten languages took about 85 minutes, most of it Word's export; Word limits
   the layout; the owner wants new page layouts, colours, faces and sizes. **The design
   lives in one place**: one stylesheet, `tool/book_style.css`, with every colour, face
   and size as a variable at its top; `tool/make_book.py` writes only structure and
   words from `book.json`, never a word of its own. No Word file is made.
2. **The page plan follows the grid's size, by the rule "every grid square at least
   10 mm, measured on the KDP A4 text area (16.9 x 26.4 cm)"**. *Why:* a square under
   10 mm does not take a pencilled letter and a cross; the review found 0.32 inch
   (8 mm) practice squares on the expert pages (finding 6).
   - **4x4, 5x5, 6x6: one page.** The cards on top; under them the coloured grid and
     the grey practice grid (under the pencil since 2026-12-19) side by side, the same size (about 18,
     15 and 12 mm a square). A 6x6 case whose cards do not fit on its page at the
     smallest size moves to a spread by itself, and the run names it.
   - **7x7, 8x8, 9x9: a spread that always starts on a left-hand (even) page.** Left:
     the cards. Right: the coloured grid on top, the answer line, then the grey practice
     grid under it, the same size (the owner's idea: the grids stacked). A one-page case
     of the chapter fills any gap so that the spreads align (owner, 2026-12-09, TODO 279;
     a ruled Notes page until then, and still where the chapter has no one-page case
     left). The Etsy PDFs keep the same order of pages.
   - **10x10 and larger** (later volumes; none in volume 1): three pages, the cards,
     the coloured grid, the grey grid.
   - **The practice grid is always as large as the coloured one.** *Why:* the review's
     finding 6 (the expert practice grids were 0.32 inch a square).
3. **Bigger cards and text** (owner's choice; the review scored readability 5 of 10),
   one size a book for each kind of case page since the rulings on the proof (below).
   Small functional type (the explanations of the words, "2 squares", the line under a
   grid, the solution captions, the contents' page numbers) is larger and darker, and the
   explanations of the words are left-aligned (the review's finding 7).
4. **Exact page sizes** through CSS: KDP A4 with mirrored margins, top 1.5 cm, bottom
   1.8, inside 2.4, outside 1.7 (as ruled on 2026-12-02); Etsy A4 and US Letter with
   0.6 inch all round; the promo squares as before, 8 inches. Nothing is printed outside
   the margins, the running head and the page number included. The links stay (the
   contents to the chapters, every key word to its explanation, a case to its solution
   and back) and so do the page numbers. *Why:* KDP checks the margins, and a reader
   finds a case by its page.

### The owner's rulings on the proof (2026-12-08)

The owner looked at the proof of the key pages (en-US KDP A4, en-US Etsy Letter,
Romanian KDP A4) and ruled the same evening, by multiple choice:

1. **One card size for every one-page case of a book, and one for every spread's left
   page**, not each page filled on its own. *Why (owner):* the book reads consistently.
   The size is the largest that fits the book's wordiest case of the kind, and never under
   14 points of VT323; a one-page case that would need less becomes a spread (the run
   names it). The sizes are measured per book, target and size, and printed by the run.
   On a spread's page of cards the lines under the head ("You can be on", the case's
   rules, the statements about everyone) give way with the cards, to 13.5 points at the least, and a head is
   2.3 times the type (2.5 in the proof): the French cats book's case 59 (9x9, nine
   cards) did not fit at 14 points otherwise, and its size would have set every spread of
   that book smaller.
2. **The same number of words a page in every target and size** (six until B3 of
   2026-12-09, four since), so that every edition of a book has the same page numbers
   (the proof had nine on Etsy A4 and six elsewhere). Fewer a page where they do not fit
   in one edition (none so far).
   For the same reason **a 6x6 case is a spread in every edition of a book when its
   cards do not fit one page in any of them** (`shared_layout`: the run measures the
   book in KDP A4, Etsy A4 and Letter first). *Why:* the first whole batch of the evening
   had Letter books two to eight pages longer than the A4 ones of the same language,
   their 6x6 cases moved where A4 kept them on one page. A batch fails when two editions
   of a book differ in pages.
3. **Larger type on the contents and on a chapter's page** (the review's finding 10:
   pages mostly empty), and under a chapter's list of cases **a row of six drawings of
   the place**, the first one-square objects of the chapter that have one (the art the
   books already use; no new art).
4. **The cards as shown are approved:** a card tinted with its person's colour, a
   coloured left edge, the letter badge on the head, the statements about everyone in a
   yellow box (behind a lightbulb like the rule lines since 2026-12-10, TODO 302).
5. **Etsy under 20 MB, 9x9 on Letter and the running head** (the coordinator's defaults,
   not objected to): the practice grid of a download is a lighter grey JPEG (560 pixels),
   the maps 960 pixels at quality 72, the heads 150 pixels; the 10.4 mm squares of a 9x9
   grid on Letter are accepted; the running head is 7.5 points (6.6 in the proof).
6. **KDP files stay at about 59 MB** (owner: the best print quality; with 120 cases they
   came to 107 to 111 MB, and since the evening of 2026-12-09 the KDP pictures are smaller
   with nothing a print shows: TODO 292, "The owner's layout requests of 2026-12-09,
   afternoon", item 7). The even centring
   of a one-page case ruled with it (reason: "a wide empty band between cards and grids
   on Case 1") was replaced the same evening (next section, ruling 6; docs/History.md).

### The owner's layout rulings of 2026-12-08 night

Confirmed by the owner the same night: the detective's slim oxblood band outside the
chapters, the floor of 13.5 points for a spread's cards, Etsy files of up to 19.5 MB
("The chapter banner", below). And ruled:

1. **The rules line at the bottom of every page that carries the cards**, one-page cases
   and a spread's left page alike, just above the page's foot: "At most one person per
   row and column. What the words mean: page 5. Solution: page N."
2. **The answer line directly above it** (owner: "The 'Who found the .......' line should
   be one line above the 'At most one .....' at the bottom"), its dots across the text
   width. It leaves the grids: a one-page case has its two grids with nothing under them,
   a spread's right page only the banner, the coloured grid, the pencil (2026-12-19; "Try ideas here" before) and the
   grey grid. This replaces the evening's ruling that kept the answer line under the coloured
   grid (docs/History.md).
3. **The foot of a page:** the page number in the outer corner (left on a left page,
   right on a right page) and in the middle the place, as the game names it (book.json's
   chapter name); outside a chapter the section's own heading from book.json ("Contents",
   "How to play", the tips' heading, "What the words mean", "Solutions"); nothing on the
   title page.
4. **No arrows between the two pages of a spread** ("-> 95", "<- 94" go; BookLine
   `gridsLink` and `statementsLink` leave the wording). The page range in a chapter's list
   ("pages 50-51", `pagesRange`) and the PDF's bookmarks stay.
5. **No head on the grids page of a spread** ("Case 48 · HARD · 8×8 · 7 PEOPLE" goes):
   the grids grow into its room, the 10 mm rule measured again, and the fit decides again
   which 6x6 cases need a spread.
6. **A chapter's list of cases names each case's level** after it: "page 12   4×4
   Case 1   Very easy", the words of the case's own level line (book.json's `tier`).

7. **The level line on the heading's line** (owner: "can you put the text e.g. 'HARD 8x8 7
   PEOPLE' on the same line as 'Case #'? but centered in the middle, as Case # is
   left-aligned"): "Case 48" on the left, "HARD · 8×8 · 7 PEOPLE" centred on the text
   width on the same baseline; the line under the heading goes and the cards take its
   room. Should a heading ever be wider than its side of the line, the level line moves
   right of it with a 4 mm gap rather than over it (two equal side columns of a grid;
   checked with "Caso 59", "Cazul 59", "Fall 60": none needed it).

8. **The solutions** (owner: "In the solutions chapter, above each solution on the left
   there is 'Case #'. Above and on the right should be 'page #'. Please remove the text
   under each solved case solution, it doesn't need to be there."): over each solved grid
   "Case 48" and "page 98" (the book's own `page` word, the case's first page: a spread is
   found by where it opens, and one word reads the same on every tile), both links back
   to the case; no caption under the grid. Nine a page stayed (in three columns a tile is
   as wide as its column, so it cannot grow into the room the captions left) until the
   owner's six a page of 2026-12-09. **Since the
   afternoon of 2026-12-09 the two stand side by side, centred, with the case's code
   under the grid** (TODO 278, "The owner's layout requests of 2026-12-09"); until then
   "Case 48" on the left and "page 98" on the right (docs/History.md).

*Why (owner):* the statements and everything a reader writes belong together on the
cards page, the grids page is for the grids; the foot tells where one is in the book.

### The chapter banner (owner, 2026-12-08 night)

The game's strip of a place, the band it lays over the bar of a case
(`assets/art/ui/place_tops/<place>.png`, `placeTopOf` in `lib/widgets/ui_art.dart`: the
file is named by the place's id, and so is a chapter), **replaces the running head on
every page of a chapter**: the chapter's page, "What you will see", both pages of a case
and the Notes pages. Owner: "in the whole chapter in the case and everywhere"; a full
band in place of the running head, chosen over the mockups in `output/chapter_art/`.
*Why:* a chapter is a place, and the book takes the game's look. The rules:

- **As wide as the text area, pixel for pixel**: enlarged three times by nearest
  neighbour before Chrome embeds it (one picture a place for the whole PDF), drawn with
  `image-rendering: pixelated`. It reaches up into the top margin to 8 mm from the
  paper's edge (KDP's least margin without bleed, 0.25 inch, and 1.65 mm more); what
  follows starts under it and never above the text area. The check lets pictures reach
  up to that line and nothing else.
- **Outside the chapters** (title page excepted) the mode's own top from the game
  (`lib/theme/mode_look.dart`): the cats' roof tiles, the Christmas snow, repeated along
  the band at 9 mm; **the detective, which has none, a slim band of its oxblood (#6B1A22)**
  (the coordinator's default, the owner may change it).
- **The contents** showed a small strip beside each chapter's line until B2 of 2026-12-09
  (the owner's book rulings of that day).
- **The Etsy promo**: the square of a spread has the strip of its place under its title
  (the pages in every square carry their banners anyway).
- The chapter's page has the same banner as its other pages (it cannot be wider than the
  text area); the page numbers, links and bookmarks are unchanged.
- **Every chapter must have its strip**: a run fails on a place without one (all 36 of
  the three books have one).
- **The line of page numbers under a case stays on one line** in every language (the
  coordinator saw "...Solution: / page 129." wrap): its size is measured on the faces'
  widths per book, at most 13 points (about 10.7 in Romanian, the longest), and the link
  to the grids has a line of its own above it.

*What it cost* (proofs of 2026-12-08): the band takes about 11 mm more of every chapter
page than the running head did. More 6x6 cases became spreads: en-US detective 5 (none
before), en-GB cats 8, Romanian Christmas 10, one Portuguese (Portugal) 5x5 cats case too;
a book grows by 4 to 8 pages (130-136 before, 134-146 now). A spread's cards may go to
13.5 points ("about 14"), as the wordiest Portuguese and German 9x9 cases on Letter did
not fit at 14 with the band. The Etsy maps are 900 pixels and the practice grids 720 (960
and 800 before): the cats download had come to 20.7 MB; the heaviest measured now are
19.5 MB. The squares of a 9x9 grid on Letter are 10.3 mm.

### The owner's rulings on the design review (2026-12-08)

ChatGPT and Gemini reviewed the design of the first whole HTML batch
(`output/translation/ai/book_design_summary.md`, the answers beside it, the screenshots
in `output/review/book_design/`), and the owner ruled the same evening:

1. **The page plan stays:** 4x4 to 6x6 on one page, 7x7 to 9x9 a spread from a left page.
   *Why:* both reviewers ranked it first.
2. **Both grids stay the same size everywhere** (the owner's idea of a larger coloured
   grid, 55/45, is declined). *Why:* the grey grid is where people write, and on a Letter
   9x9 even 55/45 brings its squares under the 10 mm rule.
3. **The cards of a spread stand at their own height**, from the top, the two of a row
   as tall as each other (since B7 of 2026-12-09 the room left is shared out above and
   below them in equal gaps; until then it stayed white below them). *Why:* the stretched cards
   were "the clearest sign of automated layout" (ChatGPT).
4. **A spread's right page loses only its line of page numbers**, which goes to the foot
   of the cards page. The answer line stays under the coloured grid, no wider than the
   grid; "Try ideas here" stands over the grey grid; the grids take the room gained, and
   the 10 mm check stays. *Why:* the question stays with its grid (both reviewers), and
   the answer line no longer reaches past the grid.
5. **A one-page case: the answer line runs the full width under both grids, and "Try
   ideas here" stands above the grey grid**, as on a spread. *Why:* a question that wraps
   ("Who found the pocket / watch?", "Wer hat die Krone / gefunden?") left the dotted line
   short beside its first line.
6. **One-page spacing** (equal gaps of at most 10 mm over the top part since B7 of
   2026-12-09)**: at most 10 mm above the cards and 12 mm before the grids, the rest
   of the room at the bottom.** This replaces the even centring of ruling 6 on the proof.
   *Why:* both reviewers saw three floating blocks on the 4x4 pages.
7. **The Etsy practice grid is a greyscale PNG of 800 pixels in sixteen greys** (a JPEG of 560 until then),
   kept while every Etsy file stays under 20 MB on whole books; the KDP floors unchanged.
   *Why:* Gemini saw the 560-pixel JPEG blur the numbers and names of a 9x9 grid.
8. **Navigation:** a case of more than one page shows its page range in the chapter's
   list ("pages 50-51"); the PDF has bookmarks for the main parts, each chapter and its
   cases. The words are approved (owner, 2026-12-08: "pages 50–51") and come from the
   wording layer, BookLine `pagesRange` ("pages {from}–{to}") in every language. The links
   between the two pages of a spread ("Grids → 95", "← Statements 94", BookLine `gridsLink`
   and `statementsLink`) were dropped the same night (owner: no page arrows between the
   pages of a spread); their words left the wording layer. *Why:* a tablet reader in
   single-page view scored lowest (ChatGPT: 6 of 10).
9. **Long prose in VT323 at 15 points** with more leading (1.32): How to play, the tips,
   the explanations of the words (owner's choice of Gemini's option B; until then fitted
   to the page, down to about 12 points). Until B3 of 2026-12-09 (a word a row, four a
   page): a page of words kept six pictures where they
   fit at 15 points, else four in two columns, else three; the rules page drops its three
   first pictures of words (they are on the pages of words too) where they do not fit;
   both are decided for all editions of a book together (`shared_layout`). *Accepted by
   the owner (2026-12-08, "A: accept 15 pt everywhere")* after the measure of all thirty
   books on Letter: 23 take four words a page, and 26 rules pages drop the pictures; a book
   grows by about two to four pages.
10. **A Notes page carries the chapter in its running head** like the pages around it,
    no subtitle (owner, 2026-12-08; its four drawings of the place went with B1 of
    2026-12-09). *Why:* its running head said only the mode in the middle of a
    chapter (Gemini; the agent saw the same). Since the afternoon of 2026-12-09 a Notes
    page stands only where a chapter has no one-page case left to fill the gap before a
    spread (TODO 279).
11. **The Etsy promo leads with a whole one-page case** (cards and grids, a 5x5 where
    there is one) in front of the spread. *Why:* a page of cards alone led until then.
12. **The sign × of "3×3" and "4×4" in running text is set in Jersey 15**, which draws a
    real ×; VT323 draws it as a capital X. No word changes.

**How the HTML layout works** (`tool/make_book.py`). Every page is a box of the page's
exact size, so the run knows every page's number and side itself (Chrome cannot print
"page 143" of an anchor) and mirrors the margins page by page. It plans the whole book
(title, contents, how to play, the tips, the pages of words, three pages per chapter, the
cases in page order with a one-page case before a spread that would start on a right
page, else a Notes page, the solutions),
then has Chrome lay out the whole book once without its pictures (`--dump-dom`), where
`tool/book_fit.js` sets each page's type as large as fits between the design's largest
and smallest and reports a page that does not fit even at the smallest. A 6x6 case that
does not fit becomes a spread and the plan is made again; a page of words that does not
fit takes four in two columns, then three, and a rules page that does not fit drops its first
pictures of words; all editions of a book take the fewest any of them needs (`shared_layout`). The cards of each kind then take the smallest size any
page of the kind needs (ruling 1). Chrome prints the pages with those sizes. The
practice grid is made with Pillow from the case's unlit map (`maps_plain/`, drawn by
`book_test.dart` with `CaseGrid(lit: false)`: no shade indoors, no light of lamps or
windows, APP-UX-037): grey, stretched to full contrast, sharpened (unsharp mask, radius
1, 120%, threshold 2, at its printed width), then inked: what is as dark as 90 keeps all
its ink, a floor of 170 or lighter 45%, linear between (owner, 2026-12-18/19, style "A:
grey, more contrast": from the lit map with floors at 22% the grid was "too high
brightness such that the details can no longer be seen" and blurry after the PDF's
downsizing; the ink curve of 2026-12-08, 0.85 and 0.22, until then). Only the grey grid
is sharpened (owner's choice); the maps and solved maps are as before. The Etsy files
hold it in six greys and not eight: sharpened, it packs worse (estimated from the en-GB
Detective proof, 120 grids 7.0 MB in eight greys against 4.9 before, 20.4 MB a file; 5.9
MB in six, about 19.3 MB). The pictures are made
once into `output/book_cache/` (outside any batch) and kept, under a folder named by
their widths and quality. Every PDF is checked (`tool/book_html_check.py`, PyMuPDF): the
size of every page, nothing outside the margins, only the game's four faces and every
one embedded, every grid square at least 10 mm, the grids a page should show, every
page's type fitting; an Etsy file of 20 MB or more fails the run. Since 2026-12-11 it
also reads every app code the PDF prints, on each case's heading line and with each
solution, and holds it to the code list, `lib/data/books/book_codes.json` (the newest
edition of the book's volume: its appearances by case number, and the slot each code
names): a code missing, another code, codes in another order on a solutions page, a case
the list does not hold or a code of another slot fail the run (`check_codes`; owner,
2026-12-11, TODO 270 (b): "yes, print the App code on each book case's heading line
(right-aligned, and with the solution) and check it against the code list"). *Why:* the
code is printed from `book.json`, which finds it by the case's text; the check reads it
back from the printed page and asks the record the app opens it by, so a stale
`book.json`, a renumbered book or a layout that drops the code cannot reach a PDF. Its
first runs (2026-12-11, night) caught two: a build from an `output/book` holding English
alone puts the cases in another page order (the one-page cases that are spreads are the
union over the languages built), so its "Case 8" was the list's case 10; and even with
all ten languages, the page order of that night's packs and words is no longer the one
the code list was numbered in on 2026-12-10 (detective 20, cat 237, christmas 160
problems: the right code for its slot, under another case number than the app gives
it). With the page order that run wrote (`output/book/order`) numbered by `dart run
tool/number_book.dart --book=all` in a scratch worktree all three English books passed (240 codes each); that
renumbering is not committed: it is book work, left for after the app's design.

**The proof**: `py -3 tool/make_book.py --proof --lang en-US,ro --book detective
--target kdp --size a4` prints the key pages only, with their page numbers in the whole
book: title, contents, how to play and the tips, the first and the last page of words,
the first chapter's three pages, a 4x4 case, the 6x6 case with the most words, the first
one-page case printed before a spread and the page before it, the first Notes page if
any, an 8x8 spread, the 9x9 spread with the most words, the page of solutions that holds
it, and one promo square. It writes `output/book_proof/<lang>_<book>_<target>_<size>.pdf`, a
PNG of each page in a folder of that name, and one contact sheet `..._sheet.png` with
the pages side by side as spreads, in 5 to 9 seconds. *Why:* a change of the design is
judged on these pages in seconds, before a batch. `--case 26,40` adds those cases of the
book (2026-12-09, for the owner's example of B7); `RUBY_BOOK_SRC` points the run at
another `output/book`, as a git worktree's proof at the main checkout's.

*First proof (2026-12-08, detective, en-US and ro, KDP A4, Etsy A4 and Letter):* every
check passed. A book is 130 pages (142 in Word). The smallest grid squares: 17.7 mm on a
4x4 page, 12.3 on a 6x6, 11.2 to 12.8 on a 9x9 and 8x8 spread in A4, 10.4 on a Romanian
9x9 spread in Letter (the shortest text area).

## What the owner asked for

- Three books, each in English and German, in A4 and Letter, for Etsy and for KDP
  (2026-11-26).
- Full colour everywhere (2026-11-27).
- Word and PDF both (PDF only since the HTML layout of 2026-12-08), each ready to print for its use, written to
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
| 2 | Contents: on each line the page first, then the part: "3 How to play", "14 Home (very easy, easy)", "138 Solutions"; with links (owner, 2026-12-07, problem 130; no chapter number and no strip since B2, 2026-12-09). |
| 3 | How to play: the three steps, the worked example on a small 3×3 grid, three first pictures (since 2026-12-08). |
| 4 | "When you are stuck": the tips, on a page of their own since 2026-12-08. |
| 5 onwards | What the words mean, only the words this book uses: each word a row, its picture 40 mm wide on the left and its explanation on the right, four a page (B3, 2026-12-09), the rows at even vertical spacing and the words shared out so that no page is nearly empty (TODO 281, 2026-12-09); the three case-rule words with the books' own pictures. |
| 3 per chapter | First: "Chapter 1", place, levels, and a line per case at the body's size: "page 10 4×4 Case 1 Very easy" (owner, 2026-12-07, problem 131: the page first, then the size, then the case; no place, it is the chapter's; 16 points since TODO 280, 2026-12-09). Then two pages under "What you will see on the grid" (TODO 286, 2026-12-09; one until then): the objects of the place one can be on, then those that fill their square (how many squares a long one covers) and the areas. On any page. |
| 1 per case up to 6x6 | Number, level, size, cast; the lines of where one may be, the case's rules and the statements about everyone, each behind a lightbulb (the statements in a box until 2026-12-10, TODO 302); the cards two to a row, filling the room; under them the grid and the practice grid, "Try ideas here", side by side and the same size; the answer line and links to the words and the solution. On any page (owner, 2026-12-08). |
| 2 per case 7x7 to 9x9 | Left (even) page: the head as above and the cards, as large as the page allows. Right: the grid, the answer line, the practice grid under it as large as the grid, links to the words and to the solution (owner, 2026-12-08). |
| 3 per case from 10x10 | The cards, the grid, the practice grid, from a left page (owner, 2026-12-08; no such case in volume 1). |
| 10 | Solutions, six a page in two columns of three (owner, 2026-12-09; nine until then): over each solved grid "Case 48" and "page 98" side by side, centred; under it the case's code as bare digits (TODO 278, 2026-12-09). |
| (few) | "Notes": a ruled page, put in where a two-page case would start on a right page and the chapter has no one-page case left to print before it (owner, 2026-12-09, TODO 279; before that day wherever a spread would start on a right page). The run names them. |

The plan of 2026-12-07, which the Word books laid out, is in docs/History.md (2026-12-08).

Every page after the title carries a running head in small grey capitals: "Ruby
Detective Sudoku · Cat", and on a chapter's and a case's pages the place as well, "Ruby
Detective Sudoku · Cat · Train" (owner, 2026-12-02). The case's number and title
stay under it.

In the PDF every bold key word of a statement jumps to its picture,
every case jumps to its solution and back, and the contents jump to the chapters.

## Which cases

A book has **its own slots**, with seeds no other slot uses (`lib/gen/gen_book.dart`).
*Why (proposed 2026-11-26, not yet ruled on by the owner):* a book that repeats the free
cases of the app gives a buyer nothing new. Since 2026-12-09 those cases also stand in the
app's packs (GEN-085: "We should include all the book levels in the app"), and since
2026-12-11 the generator makes them with the packs, under every rule of the day, and the
book tool takes them from there (owner: "We should have an homogenous set of grids for both
the books and the app, so it's ok to keep working on them, no need to freeze anything. I
will tell you when the release happens"): the books and the app show the same grids.

| Book | Chapters | Cases | Levels |
|---|---|---|---|
| Detective | the 12 everyday places (from 2026-12-11 to 2026-12-12 the Steam Train, the Ocean Liner and the Grand Hotel had the chapters of the Train, the Ship and the Hotel) | 60 | 2 very easy chapters (4x4, one 5x5), 3 easy (5x5, 6x6), 3 normal (6x6, 7x7), 2 hard (7x7, 8x8), 2 expert (8x8, 9x9, one "no touching", one liar) |
| Cats and mouse | the cats' own twelve places (`catSettings`, since 2026-12-03; no Vintage place, 2026-12-11) | 60 | the same plan, other cases |

**No Vintage chapter since 2026-12-12.** From 2026-12-11 (owner, by multiple choice:
"Replace three chapters") the Detective book's chapters 7, 8 and 10 were the Steam Train,
the Ocean Liner and the Grand Hotel; on 2026-12-12 the owner took the three Vintage places
out of every pack before bravo, to come back in a fourth mode, History, after it (GEN-095).
`bookSettings` (`lib/gen/gen_book.dart`) gives the Detective book its twelve places of
today (`todaySettings`) and the Cats book the cats' own twelve (`catSettings`; no Vintage
place was ever a Cats chapter but for a few hours on 2026-12-11). *The codes:* a book
slot's id (`book-detective-07-61`) names its book, chapter and number, never its place, so
every slot keeps its id and its code (GEN-082: a code names its slot); only the case behind
it is made again, in its new place, as on every regeneration.
| Christmas | the 12 Christmas places, one per chapter (four, each three times, until 2026-12-03) | 60 | the detective book's plan case for case, 4x4 to 9x9 |

**120 cases a book, ten a chapter, up to Hard, since 2026-12-09** (owner: "In total
let's do 120 levels, 10 per location"; "for each of the twelve places an increase in
complexity ... like on a gauss bell, more of the easy levels, and less of the hard
levels, while keeping the game fun"; by multiple choice the same day: the top is Hard, all
three books, the people's looks from chapter 6). The table is version 2 of
`output/concepts/progression/proposal_2026-12-09.md`, reviewed by ChatGPT and Gemini
(`output/translation/ai/progression_review_*_2026-12-09.md`), coded in `_everyday` of
`lib/gen/gen_book.dart` and held by `test/book/book_plan_test.dart`: per chapter (Very
easy / Easy / Normal / Hard) 4/4/2/0, 2/6/2/0, 0/6/4/0, 0/6/3/1, 0/5/4/1, 0/4/4/2,
0/4/4/2, 0/3/4/3, 0/3/4/3, 0/2/5/3, 0/2/4/4, 0/2/4/4; in all 6 Very easy, 47 Easy, 44
Normal, 23 Hard. The rules it keeps: a grid size appears first at the level below (6x6 on
Easy before Normal, 7x7 on Normal before Hard, 8x8 on Hard after three 7x7 Hards); 5x5
retires after chapter 3; every chapter opens below Normal, from chapter 4 with two or more
6x6 Easy cases (the breather); the Hard cases of chapters 4 and 5 have no looks, so
counting and subsets arrive alone and the looks arrive in chapter 6 on a known level. No
liar, no no-touching and no 9x9 in a book; the worked examples of "One false statement"
and "No touching" in "What the words mean" wait for an Expert volume (they show only when
a book has such a case). *Why the shape:* the owner's words above; the reviews' two
findings taken (a new size and a new level never in one case; the long Easy runs of the
middle chapters shortened). The plan of 60 cases, five a chapter, up to Expert, is in
docs/History.md.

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

## The codes of the cases (2026-12-09)

**No case title, and the game names a case as the book does** (owner, 2026-12-11: "remove
these titles, and just use the Case number and the difficulty level and the App Code";
APP-UX-039). The books print no title since 2026-12-05 (`test/book/book_titles_test.dart`)
and head a case "Case 12", its level line and "App code 482-913"; nothing in the books
changed that day. The game now names the same case "Case 26 · Easy" (its number in the
game's level list, which is not its number in the book) with the same "App code 482-913",
the books' own line `appCode` (`Wording.appCodeLine`); the book icon's card gives the
book's "Volume 1 · Edition 1 · Case 48" beside it.

Every case carries a 6-digit code, printed "App code 482-913" right-aligned on its heading
line and with its solution, that opens it in the game's Book door (owner, the concept of
2026-12-08 night and the rulings of 2026-12-09). The codes, the numbering of a book and
the checks are in [BookCodes.md](BookCodes.md) (GEN-082, GEN-083, GEN-085, APP-UX-035,
APP-L10N-005). `book.json` gives each case its `code` ("482-913"), the code of the app's
book case with the same text, and `words.lines` the lines `appCode` ("App code {code}")
and `stuckApp`. The codes are DRAFTS until the release, and since 2026-12-11 **a code names a book
slot**; since 2026-12-18 the slot's case is frozen ("The freeze", GEN-108), from
2026-12-11 until then it was made again with the packs on every regeneration and kept its
code (owner, 2026-12-11: "no need to freeze anything").
A case that is not the app's (a book made from older packs) or not numbered has no code
(`code` null in book.json; `book_test.dart` names such cases), so a code is never printed
beside a grid the app would not open with it, and a batch of PDFs with a case without a
code fails (`make_one`). The cases are numbered in the books' page order, read from
`output/book/order/<book>.txt` ("The owner's layout requests of 2026-12-09, afternoon",
item 2; TODO 287). Until 2026-12-11 the cases were frozen into the game
(`tool/freeze_book.dart`) and a changed case got a new code.

## How it is made

One command makes every book in every language of the menu (owner, 2026-12-08: "please
implement the tooling to produce the books in all supported languages"):

```
py -3 tool/make_books.py                      all ten languages, every PDF
py -3 tool/make_books.py --lang ro,en-US      one language, or a list
py -3 tool/make_books.py --force-cases        the cases made again first
py -3 tool/make_books.py --reuse-pictures     after a change of the books' words only
```

It runs three steps, each of which can also be run alone:

```
dart run tool/make_book_cases.dart                                      cases -> output/book/cases/
RUBY_BOOK=output/book RUBY_BOOK_LANGS=ro flutter test test/book/book_test.dart   pictures and words
py -3 tool/make_book.py --lang ro                                       pages -> output/<stamp>/ro/
```

**Since 2026-12-09 the numbering stands between the words and the pages** (owner: the
cases are numbered in page order, and the PDFs print the codes; the freeze until
2026-12-11): the build is the cases, then the pictures and words of all languages (a case
not yet numbered gets no code), then

```
py -3 tool/make_book.py --order-only          output/book/order/<book>.txt, nothing laid out
dart run tool/number_book.dart --book=all     numbered from those files (TODO 287); a new slot gets a code
```

A slot keeps its code, so after a regeneration of the packs alone the numbering changes
nothing unless the page order moved; the cases must be taken from the packs again
(`make_book_cases.dart`) before the pictures.

then the pictures and words again with `RUBY_BOOK_REUSE` (the codes into book.json, a
minute or two), then `py -3 tool/make_book.py` for the PDFs. `--order-only` reads every
`<lang>/<book>/book.json` under `output/book/`, decides the one-page cases that are
spreads by the union over those languages, computes the page order once and writes it; a
full run computes it with the same function on the same inputs and checks every book
against the file.

1. `tool/make_book_cases.dart` writes the cases as text: since 2026-12-11 it takes them
   from the packs (frozen there since 2026-12-18, GEN-108), the book's slots in the book's
   own order (GEN-085), and always writes
   (`--force` changes nothing). Until then it made them itself and kept a file that
   existed (2026-12-01: kept files had stopped parsing). **The same 120 cases in every
   language** (owner, 2026-12-08): the cases are taken once, before any language.
2. `test/book/book_test.dart` draws, for each language (`RUBY_BOOK_LANGS`, a comma list
   of codes in any case; every language of the menu when it is empty), every map with the
   game's own `CaseGrid` (nobody placed, so no crosses and no ring), every solved map with
   `CaseGrid(onPaper: true)` (people as lettered discs), the pictures of the words with
   `TermPictureView`, and writes `output/book/<lang>/<book>/book.json` with every word a
   page prints: the engine's sentences and, since 2026-12-08, the books' own words
   (`words` in the JSON, `bookWords` in the test). **A picture with words on it is drawn
   per language** (a map and a solved map carry the names of the areas, a picture of a
   word its objects' names), under `output/book/<lang>/`; **a picture without words is
   drawn once for all** (the head of everyone on a card, bare, with no circle: `_Portrait`;
   `PieceView` only for whoever has no drawing, a lettered disc), under
   `output/book/<book>/faces/` (owner, 2026-12-08, agreed: about 180 to 200 MB of PDFs a
   language). It writes `output/book/langs.json`, the languages it made. It loads the
   game's four font files from `assets/fonts/` with `FontLoader` under the names the
   game uses (`lib/theme/faces.dart`) and fails when one is missing. It does nothing
   unless `RUBY_BOOK` is set; `RUBY_BOOK_REUSE` keeps the pictures already drawn and
   writes the words afresh (minutes instead of most of an hour; never after a change of
   the art, the grids or a name on a map). *Why a test:* only the Flutter test runner can
   draw the app's widgets without a phone.
3. `tool/make_book.py` lays the pages out in HTML and has headless Chrome print them
   (since 2026-12-08, "The layout in HTML"), several books side by side (`--jobs`, 4 by
   default, each book in a process and a Chrome profile of its own), checks every PDF
   (`tool/book_html_check.py`) and makes the promo squares of each book from its Etsy
   Letter PDF (`tool/book_promo.py`, with Pillow; their PDF with PyMuPDF). It prints,
   per book, its pages, its card sizes, the 6x6 cases moved to a spread, how many grids
   show an object that has no drawing, and the size of each file and language.
   `tool/book_files.py` holds the languages to make and the tidy of the batches.

`--targets kdp` (or `etsy`) makes one target: `--lang ro --targets kdp --sizes a4` is
the Romanian paperback alone, the smallest run that makes a whole book; `--proof` (above)
the key pages only. `--lang` makes the languages it names (those of
`output/book/langs.json` without it); `--books`, `--sizes` narrow the run; `--keep` keeps
`_work` and the older batches.

*How long (2026-12-08, this machine):* the pictures and words of all ten languages 10 to
14 minutes (a minute or two with `RUBY_BOOK_REUSE`); the pages of all ten languages,
all three books in every target, 8 to 9 minutes (`--jobs 4` or 6) (about 85 minutes with Word,
most of it the export); a proof 5 to 12 seconds.

**The first whole batch in HTML** (2026-12-08, `output/20261208_195157/`): 90 PDFs, every
check passed; 294 to 295 MB a language (KDP PDFs 58 to 60 MB, Etsy PDFs 16.8 to 17.2 MB,
the largest the Portuguese (Portugal) cats book in A4). A book is 130 to 138 pages, the
same in its three editions. Cards: 14.4 to 18.2 points on the spreads' left pages, 14.0
to 16.7 on one-page cases. English and the Italian, Polish and Romanian detective books
keep every 6x6 case on one page; the other books move one to six of them to a spread
(the run names them). Four older batches could not be deleted completely: Windows held
one or two of their PDFs open in another program (`tidy` names them).

### What a run writes, and what it deletes

`output/<yyyymmdd_hhmmss>/<lang>/` for each language, with `kdp_pdf/` (A4), `etsy_pdf/`
(A4 and Letter) and `etsy_promo_pdf/` (the promo PDF and its square JPG pictures in
`images/`). A file is `<book>_<lang>_vol<N>_<size>.pdf`, the language in small letters:
`christmas_ro_vol3_a4.pdf`, `cat_en-us_vol2_letter.pdf`, `detective_pt-br_vol1_promo.pdf`
(owner, 2026-12-08). **The volumes** (owner, 2026-12-08 night): "Ruby Detective Sudoku
Volume 1 should be Detective, Volume 2 should be Cats, Volume 3 should be Christmas, and
each volume can get its own separate editions". *Why:* one numbering for the series, which
the book codes (output/concepts/book_codes/) carry as volume and edition. The number comes
from `bookVolumeOf` in test/book/book_test.dart into book.json (`volume`, `volumeNumber`).
Until then all three books were "Volume 1" (`_vol1_`). The HTML of each book and Chrome's profile are made in `_work/`.

After a run that went well, `_work` is deleted; after a **whole** run that went well
(every language of `langs.json`, every book, every target and size), every
older batch is deleted too: a folder of `output/` whose name is a time stamp
(`yyyymmdd_hhmmss`) and that holds books (`kdp_pdf` or `etsy_pdf`, at its top or in a
language folder). Nothing else in `output/` is touched (`book/`, `book_cache/`,
`book_proof/`, `play/`, `translation/`, `prompts/`, `progress/`). *Why (owner,
2026-12-08):* "We should keep only the latest
generated batch of books in a timestamped folder, and remove the older folder after
that. We can remove the intermediate _work after the books are generated." *Why only a
whole run deletes the older batches:* a run of one language, or a sample, would otherwise
delete the only copy of the other languages. A failed run deletes nothing. `--keep`
keeps both.

**The room on the drive comes first (2026-12-09 evening, TODO 292).** `tool/make_books.py`
prints the free space of the drive and refuses to start with under 15 GB (`FREE_GB`); a
whole run (no `--lang`, `--books`, `--sizes` or `--targets`) removes the older batches
BEFORE it builds (`remove_batches` in `tool/book_files.py`; the tidy after the run then
finds nothing older). *Why:* a batch of the 120-case books in ten languages is about 9 GB
(the KDP files were 107 to 111 MB each), and with the morning's batch still there the
drive ran out of space in the middle of the build of 2026-12-09 evening ("No space left on
device"; the last languages failed). A run of one language still keeps the older batches,
for the reason above. `tool/make_book.py` makes `--into` absolute (a relative folder made
every Chrome run fail without a word).

**Chrome leaves nothing behind, and a book's work files go when its PDF is checked
(2026-12-09 night, TODO 293).** Every headless Chrome run (`chrome` in `tool/make_book.py`)
gets `--disable-component-update`, `--disable-extensions`, `--disable-background-networking`,
`--disable-sync`, `--disable-default-apps` and `--no-pings`, and its TEMP/TMP/TMPDIR point at
a `chrome_tmp` folder beside its profile, removed after the run. *Why:* Chrome's component
updater fired on every fresh profile and downloaded an 8.5 MB component into `%TEMP%`
(`scoped_dir<pid>_*` with a `CRX_INSTALL` tree, and a `.tmp` file), and the process ended
before it tidied up: two days of builds left 3562 folders and 7727 files, 57 GB, found when
the drive ran out on 2026-12-09 (owner: "Can we please address the following issue with
priority?"). And `make_one` removes its own `_work` folder as soon as the book's PDF is
checked and had no problem (`--keep` keeps it, a problem keeps it to be looked at), so a
batch's `_work` no longer grows to 6 GB before the tidy at the end.

## The review of the en-US book (2026-12-08)

ChatGPT reviewed the en-US Detective book in Letter of the batch `output/20261208_120356/`
(`output/translation/ai/book_en-us_vol1_chatgpt.md`, brief
`output/review/book_en-us_vol1_review_prompt.md`), and the owner ruled the same day by
multiple choice:

1. **"Take all, with the 3x3 example."** The rules page and the words say what the review
   proposed, as the books' own lines in every language (`BookModeLine.step1` to `step3`,
   `example`, `onePerLine`, `lastTip`; `BookLine.tip3`, `tip4`, `tip6`; and
   `Wording.plainTermText` (`bookTermText` for an hour) for "Row and column", "Others in the area", "The only one",
   "Statements about everyone"). The three steps are the books' own since that day, no
   longer the game's `howToPlay`: "A dark object blocks its square; a light one can be
   stood on" is gone (untrue since 2026-12-06), the step says "Check the case's object
   lists". **Step 3** says "Once everyone is placed, one row and one column are left with
   nobody in them: it is where they cross." *Why it is true:* every book case is one
   square grid with as many pieces as rows, the lost thing included (`test/book/
   book_plan_test.dart` holds it), so each row and column holds exactly one piece. A grid
   with empty rows (two grids, a cut shape; `docs/GameRules.md`) would make the sentence
   untrue, and the test would fail first. The line under every grid says "At most one
   person per row and column." The four glossary texts are the game's too since the
   same day (owner: "Yes, game too, every language"): each language's `termText`
   answers with `plainTermText` first, so the cards on the screen and the books say one
   text in every language. **The worked
   example** is a solved 3×3 grid of two areas drawn by the game's `CaseGrid` as the
   solutions are (`exampleCase` in `book_test.dart`, `output/book/<lang>/<book>/
   example.png`), with Anna and Ben (Juniper and Tinsel at Christmas) and the book's
   first find: it is no case of a book and spoils none. The tips moved to a page of their
   own (page 4), to give the example its room; a book is one page longer.
2. **"All of them" for layout and print.** The practice grid of an 8x8 or 9x9 case is
   at least 0.34 inches a column (0.3 until then) and may grow to 4.2 inches (3.4) where
   the page has room, its floors lighter and its walls, lines and numbers darker
   (`Pictures.practice`: what is darker than a floor keeps 0.85 of its ink, a floor 0.22;
   0.53 for all until then; since 2026-12-19 the unlit map, sharpened, lines at full
   ink and floors 0.45, "How it is made"). The small type is larger and darker: the explanations of the
   words 9.5 points (9), near black and left-aligned (centred grey until then); "2
   squares" 9 points (8); the line under a grid 9.5 (9); the solution captions 9 (8.5);
   the contents' page numbers and what someone wears darker. The Etsy maps are 1050
   pixels wide and saved at JPEG quality 74 (1150 and 80 until then): the Christmas
   downloads had come to 20.2-20.4 MB, over Etsy's 20 MB a file (the coordinator's
   decision, 2026-12-08; quality alone took only 0.2 MB off). The cards of a two-page case
   are 0.2 inches narrower together (`CARD_SLACK`): Word's cell spacing and padding had
   put them 0.09 inches into each margin, 0.51 inches from the edge of a Letter page
   (measured on the PDF). The picture of **Grid** is the whole board and the picture of
   **Area** draws the book's find in place of a circled V (docs/features/Glossary.md; the
   game's glossary shows the same). **The two rock drawings**: the case data has one kind,
   "rock", drawn in two variants (APP-UX-013) so that two rocks side by side read as two;
   a reader took the second for the chapter's "big rock". A chapter's page of objects
   now shows every drawing a grid may show of a one-square object side by side under its
   one name (`more` in book.json).
3. The case-rule lines and the generated statements the review named are another
   agent's (lib/engine/lang statements, story and ui); the books print them from the
   wording as they are.

## The books in every language (2026-12-08)

The owner asked on 2026-12-08 for the books "in all supported languages" and ruled by
multiple choice the same day (APP-L10N-004):

1. **All ten languages of the menu:** English (UK), English (US), French, German,
   Italian, Polish, Portuguese (Brazil), Portuguese (Portugal), Romanian, Spanish. A
   normal run makes all ten; `--lang` makes one or a list.
2. **The books' own words are in the wording layer** ("Game wording + ChatGPT review"):
   every line `tool/make_book.py` and `book_test.dart` wrote in English is a member of
   `Wording` (`bookLine` with the `BookLine` enum, `bookModeLine` with `BookModeLine`,
   and `bookCase`, `bookChapter`, `bookPage`, `bookPageAfter`, `bookCast`,
   `bookSquares`, `bookTitleCounts`, `bookAsk`, `bookVolume`, `bookLanguage`,
   `bookLevel`, `bookPromoCover`, `bookPromoPages`, `bookPromoCases`, `bookFromTo`), each
   language's in its own `<code>_book.dart` (`en/en_book.dart` for English; American
   English and Portugal's Portuguese override what they say differently). They are
   entries of the catalogue (group `book`), so `test/lang/` names a language that lacks
   one, and `test/lang/book_words_test.dart` holds English (UK) to the words the books
   printed before. **English (UK) is unchanged**, word for word. The other languages are
   agent drafts reviewed by ChatGPT only (owner, 2026-12-07: "Use only Chatgpt for
   review"); what ChatGPT and the agent agreed on is applied, the rest is for the owner
   in `output/translation/ai/book_words_owner_list.md`. *Why the wording layer:* a
   sentence with a number needs the language's plural ("60 de cazuri", "5 spraw"), a
   question needs the find in the language's case ("Kto znalazł rubin?"), and the game's
   terminology must be the books' too. The count under a case's head is the case list's
   own (`bookCast` reads `packLine`), so a book counts as the game does.
3. **The same 60 cases everywhere**, and each book is named "Volume 1" in its language:
   the title page says "Ruby Detective Sudoku" and under it "Christmas · Volume 1 ·
   English" ("Crăciun · Volumul 1 · Română"); the Word and PDF title is the whole name.
   The mode is the game's door label (`modeLabel`). The agent chose "English" for the
   British book and "English (US)" for the American one, "Tome 1" in French (where
   "Volume" reads as English), "Band 1", "Tom 1", "Volumen 1", "Volumul 1".
4. **All PDFs** (Word files on request until the HTML layout of the same day).
5. **Size** (owner, agreed): pictures without words are drawn once and shared (above);
   the target is about 180 to 200 MB of PDFs a language.
6. **Only the latest batch is kept** (above).

**A longer language keeps the plan of its pages** (2026-12-08): Chrome measures every
page of every language before it prints ("The layout in HTML"), so a longer language
gets smaller type within the design's range, never a page more; until the HTML layout
the pages were sized by estimates and laid out again (docs/History.md).

The game's four faces cover every letter of the ten languages but one: the narrow
no-break space French sets before a colon or a question mark (`frTypo`, U+202F) is in
none of them, and Chrome would set it in a face of its own, which the run fails on. The
book maker prints it as a no-break space (`printable`). Jersey 15 lacks only the
cedilla ţ, which the game does not use (it writes the comma-below ț).

## The two targets

| | KDP paperback | Etsy download |
|---|---|---|
| Page | A4, 21 x 29.7 cm (owner, 2026-12-02) | A4 and Letter in one listing |
| Margins | mirrored: top 1.5 cm, bottom 1.8, inside 2.4, outside 1.7 (owner, 2026-12-02, after advice) | 0.6 in all round |
| Bleed | none: nothing reaches the edge of the page | none |
| Maps | 1600 pixels wide at JPEG quality 92, the practice grid 1300, the solved maps 700, the heads 320 (from the HTML layout of 2026-12-08, 2200 until then; 1300, 1000 and 640 at quality 88 for the evening of 2026-12-09 only, TODO 292, undone on 2026-12-10 by the owner's TODO 299: KDP takes 650 MB a file) | 560 pixels wide at JPEG quality 60, the practice grid 520 in six greys (PNG; eight from 2026-12-09 to 2026-12-18: the sharpened grid of 2026-12-19 in eight came to about 20.4 MB a file), the solved maps 300, the heads 150, the place strips at their own pixels (since the 120-case books of 2026-12-09 evening, TODO 291; 900, 720 in sixteen greys, 400 and strips enlarged three times from 2026-12-08 night; 960 and 560 that morning, 1050 and 74 before, 1150 and 80 at first), to stay under Etsy's 20 MB a file |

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
recorded:* if Expanded Distribution is wanted, the paperback is made again in Letter.
**Since 2026-12-10 (TODO 202) `tool/make_book.py` makes it** when `--sizes` names
`letter` (`extra_sizes` of the KDP target; the margins the A4 ones, in millimetres; the
cover and the settings sheet at KDP's 8.5 x 11 in trim); a run without `--sizes` makes
KDP in A4 only, as before. See "Letter for KDP and the books measured" above.

The promo pictures are seven square pages a book (2000 pixels): cover, a case spread, how
to play, the words, the levels, the solutions, what the download holds. They are made
from the pages of the finished Etsy Letter PDF, as JPG files and a PDF of them (a Word
file and a PDF exported by Word until 2026-12-08).

## Decided since the first draft

- **White pages with coloured cards stay** (owner, 2026-11-27). *Why:* a page coloured
  to the edge needs bleed at KDP and uses a lot of ink for someone printing at home.
- The languages of the books are those of the game (owner, 2026-11-27): all ten of the
  menu since 2026-12-08 (owner: "All 10 on the menu"; "The books in every language").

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
   bush." (on the grid's page until then; per story since 2026-12-09, owner, B4: Cats
   "Cats can be on:" / "No cat can be on:", Christmas "Characters can be on:" / "No
   character can be on:", Detective as before; `BookModeLine.canBeOnLead` and
   `nobodyOnLead`, which were `BookLine`s until then, so the keys of `book.json`'s
   `lines` did not change), then the case's rules behind the lightbulb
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
  statements say "character" ("friend" until 2026-12-08); the running head says "CAT" while the main page says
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
  while the engine says "characters" ("the only character who was beside a workbench"; "friends" until 2026-12-08).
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
- **The title-page verso** is the copyright page since 2026-12-10 (TODO 298, above):
  no ISBN line yet (KDP assigns one), no line on how the pictures were made. The PDF's
  author field is empty.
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

- **The code on the page** (APP-L10N-005): in `book.json` since 2026-12-09, printed on
  the heading line (B8) and over the solved grid (TODO 297; under it on 2026-12-09);
  checked against the code list since 2026-12-11 (above, "The layout in HTML"). The
  codes are drafts until the owner approves the final PDFs
  ([BookCodes.md](BookCodes.md)); their numbers follow the generator's order, the printed
  numbers the page order (TODO 279, above).
- **A native reader** of any language but English (TODO 142): the books' own words and
  the game's are agent drafts read by ChatGPT only.
- **Covers** for KDP are made since 2026-12-10 ("The cover and KDP's settings"), a
  proposed design; not yet seen by KDP's previewer.
- **The store rules were read from summaries, not from the stores' own pages** until
  2026-12-10, when KDP's were read live (`output/kdp/kdp_facts_2026-12-10.md`): margins
  by page count, A4 in premium colour only, the AI declaration. Still from summaries:
  whether KDP prints A4 in every marketplace, Etsy's rules on AI-made and machine-made
  listings, Etsy's file size limit. To be read on etsy.com before uploading.
- **No printed proof.** Whether a 9x9 map reads on paper is judged on paper.
- The books use the places of their mode's pack (twelve each, `bookSettings`; the sixteen of the first packs until 2026-12-02). More places: `docs/Settings.md`,
  "Proposed places".
- A worked first case step by step on the "How to play" page, a black and white edition
  and blank grids to print are in the examples and not in the draft. A black and white
  edition is more than a switch: the areas are told apart by their floors and the
  people by the colour of their discs, and neither was looked at in grey.
- The books in another language are made since 2026-12-08 ("The books in every
  language"); until then English only (docs/History.md).
