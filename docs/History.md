# History

What is no longer true, and decisions that were reversed, newest first. The other
docs describe the present; this one keeps the reasons from being lost.

## 2026-12-19

### 2026-12-19: the waterfall in the Lake and the Pond (2026-12-11 to 2026-12-19), and two squares lying across (2026-12-12 to 2026-12-19)

From 2026-12-11 the waterfall stood in the Forest's Lake (`AreaSpec('Lake', 'bkaijsq0')`)
and the Park's Pond (`'bdiqvx2'`), one to a room (a landmark, GEN-045), anywhere in it.
*Why it came:* the owner, 2026-12-11, by multiple choice: "the waterfall in the Forest and
the Park"; the plan of the waiting objects (docs/Art.md 12.11) made it one to a pond or a
lake. From 2026-12-12 it had a second shape, two squares in a line lying only across
(`KindSpec('0', 'waterfall', sit: false, also: Shape.two)`, in `acrossOnly`, GEN-046 as
amended that day). *Why it came:* the owner, 2026-12-12: "Make a wider waterfall too if
possible"; a wide fall reads as a waterfall seen from the front. Its two-square drawings
never reached `assets/`: the grid laid the one-square drawing over both squares
(`awaitedLong` in `test/widgets/art_test.dart`).

The owner, 2026-12-19, of a waterfall in the corner of the Forest's Lake in the draft book:
it "doesn't make any sense"; "A waterfall would make more sense to be ... in the 1-square
wide 'Stream' column". Ruled by multiple choice: "Anywhere on the stream", "No, one square
only", "No, stream only". Since then the waterfall is one square on a stream (GEN-109), the
Lake and the Pond hold none, and the eight frozen book cases that held one were made again
with their codes (GEN-108).

## 2026-12-13

### 2026-12-13: people behind the counters where staff stand (2026-12-11 to 2026-12-13)

From 2026-12-11 the counters where staff stand (the shop, till, bar and bank teller
counters, the reception desk, the coffee bar and the corner café counter; `behindKinds`)
were a third kind class in Detective and Christmas cases, `behind` in the case text
(`ObjectKind.behind`): a person or a Christmas character could stand on their squares, and
the statements said "behind" where they say "on" ("Bea is behind the till counter.",
"Nobody is behind the bar counter.", "... but was not behind it."), in ten languages
(Romanian "în spatele tejghelei", owner batch 8); the object card said "People can stand
behind it."; the glossary had a card **Behind** with its own picture (Anna's head over the
counter); the board drew such a counter lower in its squares, lifted the head behind it and
drew the counter's front again over the chin (`behindDrop`, `behindLift`, `behindFront`,
`lowCounter`); `behindFault` held every shipped case to it (GEN-099). *Why it came:* the
owner, 2026-12-11, in the audit of every drawing: "Counters should have space for people to
be behind them or in front too if it's a bank counter", then by multiple choice "Only some
counters", worded "behind the counter".

The owner, 2026-12-13: "Let's drop the "behind counter" and replace it with "beside counter"
because it is too confusing", then, on a screenshot of a person on a bar counter's square:
"Make sure nobody can be placed behind, only beside. It looks weird." Since then those
counters block their squares like every counter (`staffCounterKinds`, `staffCounterFault`),
statements say "beside the bar counter", and GEN-099 is retired. Kept from the round: the
straight ones lie only across (GEN-046), the tills and screens on them face the staff's
side (`kindTops`), and their drawings. The two lessons with a bar counter (8 and 9) wrote
it `behind`; nobody stood on it, so their text, statements and solutions are unchanged
(the kind is `block` now). Every pack and the book cases were made again.

## 2026-12-11

### 2026-12-11, night: the case titles (2026-11-25 to 2026-12-11)

Every case of a pack and of a book had a title, written in its case text (`title` line):
from 2026-12-03 "The", an adjective that fits the find, the find, "in the" and one of the
case's areas that is not the find's ("The Peculiar Ruby in the Bakery"; GEN-033 as amended
that day, owner, problem46: "make sure they make sense to what is depicted", then "Keep,
but add a place word"); before that a word of the setting's own list (`SettingDef.titles`,
twelve per place). No title read the same twice anywhere in the game, in any language
(owner, 2026-12-03, problem 61: "no two level names may be the same anywhere in the
game"): `distinctTitles` moved a taken title to another area or adjective, after the
lessons and every pack before it, and a title aimed at 42 characters in every language
(`titleMostChars`, 49 at most). The words lived in `lib/data/title_words.dart` (the
adjectives, `titleAdjectivesFor`, `findTitleNoun`, `lostTitleNoun`) and in every language
(`NameKind.titleNoun` and `titleAdjective`, `titleFrom`, `titleIn`, the files
`de_titles.dart`, `es_titles.dart`, `it_titles.dart`, `pl_titles.dart`, `ro_titles.dart`
and the title tables of English (US), French and Portuguese). No screen showed a case
title after 2026-12-05 (owner: "please remove the level titles"; APP-UX-025) and the books
printed none. The owner, 2026-12-11, night, by multiple choice (batch 6, item 344(a)):
**retire the case titles** at the next remake; the packs were made again without them the
same night (GEN-033 now says a case has none; a lesson keeps its hand-written title). With
them went the leave-the-case question `caseLeaveAsk` ("Leave this case? The people you
placed will be lost."), unused since "Book code" asks "Quit the current case?" (batch 6,
(b)).

### 2026-12-11, night: the service, praline and toy counters (the same day)

From the afternoon of 2026-12-11 the service counter (the post office's and the shops'),
the praline counter and the toy counter were counters where staff stand, `behind` kinds a
person could stand at (GEN-099, the rules branch's choice, put to the owner). The owner,
the same night by multiple choice (batch 3): "behind the counter only for the shop, sales,
bar, bank teller, reception, coffee bar and corner café counters": the three are blocked
again, and the packs were made again.

### 2026-12-11, night: Romanian "după tejghea" (the same day)

The Romanian statements and the glossary's card said "behind" a counter as "după"
("Bea era după tejghea"; agent draft of 2026-12-11, GEN-099). The owner, the same night
(batch 8): "în spatele tejghelei" everywhere, statements and card, with the genitive
(`roBehindGenitives`).
### 2026-12-11, night: the walk of a wrong placement (2026-12-01 to 2026-12-11)

When a piece stood on a square that broke none of its own statements and shared no line
with anybody placed right (reason (c), docs/features/Hints.md), the hint took the piece
off in thought and walked the solver's steps that rule that square out, from the people
placed right, until one took it away; from 2026-12-09 (R11 a, campaign D F08) the walk
opened "This square breaks none of **Cora**'s statements; here is why it is still
wrong:", and it closed "So this square is not one of those left for **Cora**." A step of
that walk could say where somebody not yet placed stands ("**Ben** is on **column 2,
row 3**, so ..."; TODO 130). The owner, the night of 2026-12-11 by multiple choice
(batch 1): "a hint about a wrong placement says only that other statements rule the
square out, never another person's square". Since then the hint says "This square
does not fit: other statements rule it out." and the take-off line, with no marks
(`Wording.hintRuledOut`; `hintBreaksNone` and `hintNotAmong` left every language).

### 2026-12-11: the printed books' cases frozen in the app (2026-12-09 to 2026-12-11)

From 2026-12-09 the cases of each printed book were frozen into
`lib/data/books/vol001_ed001.dart` to `vol003_ed001.dart` by `tool/freeze_book.dart`, each
with the SHA-256 of its text; a code named that hash, and a case whose text changed got a
new code, the old one withdrawn (GEN-082, GEN-083; the concept v4 of 2026-12-08 night:
"frozen data per volume and edition"; *why:* a printed code had to open the same case for
as long as the app exists). The packs carried the frozen texts byte for byte (GEN-085), and
every newer rule exempted them: the extras of GEN-062 (10 frozen cases had extras that gave
the square away), the windows of GEN-087, the lamps of GEN-088, the backed objects of
GEN-079, the plans of GEN-090 to GEN-093, the stream of GEN-094; the trains' First Class
listed the clothes rack only for them (`retiredKinds`). A frozen sweep held them to the
engine, not to the generator's rules. 295 draft codes were withdrawn on the way (2026-12-09
and 2026-12-10). On 2026-12-11 the owner: "We should have an homogenous set of grids for
both the books and the app, so it's ok to keep working on them, no need to freeze
anything. I will tell you when the release happens, so that we can consider that thing
too." The book slots are made with the packs since, and a code names its slot
(docs/features/BookCodes.md).

## 2026-12-10

### 2026-12-10: every rule of a mode on its door (2026-12-08 to the afternoon of 2026-12-10)

From 2026-12-08 each door of the main page showed every rule line of its mode under its
heads, four or five lines with a head beside each (owner, 2026-12-08: "the panels should
contain the rules inline below the characters"; before that day the rules were three
entries of the three-dots menu, each opening a card, from 2026-12-05). On 2026-12-10 the
owner asked to "reduce the text on the main window, in each door we should leave only one
bullet, for perspective only": the first Detective line, the cats' water line and the
Frosty line stay, one per door (`Wording.doorRule`), and the other rules are shown nowhere
(the owner's ruling, asked where they should live): the lessons and a case's own rule lines
teach them. `Wording.modeRules` keeps every line in every language. APP-UX-028, APP-UX-017.

### 2026-12-10: the books' rules page, stuck tip, solutions and KDP sizes (until the morning)

What the books of `output/20261209_194922/` did, undone by the owner's requests of
2026-12-10 (docs/features/Books.md, "The owner's requests of 2026-12-10"):

- **The rules page printed the cards of three words** ("Row and column", "On", "Beside")
  under its one example, since the review of the en-US book (2026-12-08); the measure
  dropped them when the page did not hold them (`howto_terms`). *Why they went:* the
  owner asked for three examples, one per step, under a heading "Examples"; the words
  stay on their pages.
- **The last tip of "When you are stuck" told how to type the case's code** into the
  Book door (`BookLine.stuckCode`, 2026-12-09, B8). *Why:* the owner asked for a tip
  that names the app's hint and the website; the code's own line on every case says what
  it is.
- **The solved maps carried the numbers round them and the bare code under the grid**
  ("Case 48" and "page 98" over it; TODO 278, 2026-12-09). *Why:* "remove all numbers
  from rows and columns", "Case # page # and App Code nnn-nnn" on top, the magnifying
  glass over the find.
- **A name moved off a square where someone stands could stand on a wall another name
  hung from** (R45, 2026-12-09): "Street" over "Shop" on page 234 of the English
  detective book. *Why:* "avoid having adjacent labels, even in the solution".
- **The KDP pictures were 1300 pixels at quality 88** for the evening of 2026-12-09
  (TODO 292). *Why:* the owner: KDP takes 650 MB a file, no need to lower the quality.
- **A book's statements page said the cats' climbing line beside "Cats can be on:"**, and
  put the statements about everyone in a yellow box (2026-12-07 to 2026-12-10, TODO 302).
  *Why:* "ensure no duplicates"; a lightbulb "too (not yellow background)".
- **The bath lines linked nothing** ("Pisicile nu intră în cadă." plain; TODO 304,
  2026-12-10). *Why:* "cada should be bolded/highlighted/clickable too".
- **A hint walk told every statement of the person's own that took a square** (2026-12-01
  to 2026-12-10, TODO 305), even one whose squares the taken lines took too. *Why:* "the
  minimum steps necessary".
- **A tab took the fewest squares that held its name, squeezed down to 60% of the face**
  (2026-12-09 to 2026-12-10, TODO 312): "Living Room" condensed on one square while its row
  had four. *Why:* the owner, on the Cats book: "They should look like bedroom". Now the
  full width first, then the bottom wall at its left, then squeezed.
- **A printed tab was solid ink** (2026-12-02 to 2026-12-10). *Why:* "slightly more
  transparency"; half opaque now (`tabPrinted`).
- **The float words of the water line were plain** ("they can sit on a raft"; until
  2026-12-10, TODO 313). *Why:* "please make the 'raft' bolded too".
- **A home's rooms had any sizes** (until 2026-12-10, GEN-086): a Bathroom of 12 squares
  by a Living Room of 6 (the Cats book's case 8). *Why:* "the bathroom should be the
  smaller room, and the livingroom the bigger room".
- **No cover and no KDP settings sheet** were made; the store rules came from summaries
  (until 2026-12-10, TODO 306 to 309).
- **No copyright page**; the contents page was page 2. The page made that morning carried,
  under the licence, the engine's note ("Every case in this book was generated and checked
  by the game's own engine: each has exactly one solution."), the credit of the four faces
  with their copyright lines and "Published by Jini Solutions, Bucharest, Romania."; the
  owner struck the three on reading the PDFs the same day (TODO 301). *Why:* the owner's
  wish; the faces' licences stay in docs/Licences.md and on the game's Licences page.

## 2026-12-09

### 2026-12-09: books of 60 cases up to Expert, packs of a hundred a level (until the afternoon)

- **A book had 60 cases, five a chapter**, and climbed by chapter: two Very easy chapters
  (4x4 and one 5x5), three Easy (5x5, 6x6), three Normal (6x6, 7x7), two Hard (7x7, 8x8)
  and two Expert (8x8, 9x9, one liar, one no-touching); people had looks from the first
  Hard. *Why it went:* the owner (2026-12-09): "In total let's do 120 levels, 10 per
  location", an increase in complexity inside every chapter and a bell leaning to the
  easy side; the top ruled Hard, so no liar, no no-touching and no 9x9 in a book
  (docs/features/Books.md, "120 cases a book").
- **A level had a hundred cases** in every mode (600 a mode, 1800 in all, since 2026-12-01;
  sixty Very hard before). *Why it went:* the owner: "in the game let's increase the count
  to 200 per difficulty level", all six levels in all three modes.
- **The books' cases were reachable only by code** through the Book door (2026-12-09,
  morning). *Why it went:* the owner the same afternoon: "We should include all the book
  levels in the app", ruled "Inside the 200 of their level" (GEN-085).

### 2026-12-09: no cat in a canoe or a cart (until the cat table of that afternoon)

- **The canoe blocked a cat** from 2026-12-04 (owner: "No canoe", a narrow, tippy boat)
  while a boat and a raft held one. *Why it went:* the owner, R16: "Cats go in boat but not
  canoe which doesn't make sense"; the tippiness does not show in a picture.
- **The cart blocked a cat** while the wagon beside it held one. *Why it went:* the same
  mismatch, found by the audit of the whole table (`output/cat_rules/audit_2026-12-09.md`),
  ruled "yes, do the cat table".
- **The water line knew a boat, a raft, or both** (`CatFloat.both`). Since then it names
  every boat, raft and canoe of the case in one list (GEN-070).

### 2026-12-09: the book pages before the owner's rulings B1 to B8

Until the owner's book rulings of 2026-12-09 (docs/features/Books.md, "The owner's book
rulings of 2026-12-09"):

- **A Notes page** had four drawings of the place on the right of its "Notes" heading
  (design review of 2026-12-08, ruling 10). *Why it went (B1):* the owner asked to remove
  them; the banner already shows the place.
- **The contents** had a second column with a small strip of each chapter's place, and a
  chapter's line read "8 1. Home (very easy, easy)". *Why it went (B2):* the owner asked
  for neither the strips nor the numbers.
- **A page of words** held six words in three columns, a picture over its explanation
  (four in two columns or three where six did not fit at 15 points; ruling 2 on the proof
  and ruling 9 of the design review, 2026-12-08), and the page's type could shrink to 0.6.
  *Why it went (B3):* the owner wanted the pictures as wide as a column and the text beside
  them, the pictures one atop the other.
- **"You can be on:" / "Nobody can be on:"** under a case's head were bold leads without a
  lightbulb, in the same words in every mode; only the case's own rules had the lightbulb.
  *Why it went (B4, B5):* the owner wanted the mode's own words ("Cats can be on", "No
  character can be on") and a lightbulb before each line, as in the app.
- **A spread's cards page** had its cards under the lines at their own height and the room
  left white below them, above the answer line (design review of 2026-12-08, ruling 3: the
  stretched cards read as an automatic layout). A one-page case had at most 10 mm over the
  cards and 12 mm over the grids. *Why it went (B7):* the empty band at the bottom (the
  Cats book's case 26); the cards keep their own height, the room is shared out above and
  below them.

### 2026-12-09: tablets, the lists and the glossary (the owner's rulings on the campaign report)

Until the owner's rulings of 2026-12-09 (output/explore_campaign/REPORT.md, R04 b, R23 a,
R25 a, R49 a; APP-ACC-002, APP-UX-017, APP-UX-004):

- **A tablet had a phone's type.** Every screen set its text at the phone's sizes whatever
  the screen: about 14 px statements on a 1024x1366 tablet. *Why it went:* R04 b, a type
  scale from the shorter side (`lib/theme/scale.dart`).
- **A list was one column on every screen**, a 1280x800 tablet's rows about 70% empty.
  *Why it went:* R23 a, two or three columns of tiles from 700 pixels wide.
- **A level's row too long for its width was shrunk whole** by a `FittedBox`, at 360 wide
  "School at Christmas · 6x6 · 5 characters" to about 70% of its neighbours. *Why it
  went:* R25 a, the count is dropped instead (`PackLine`).
- **Every drawing of an object's card was fitted into 72 by 56 pixels**, so a long object
  (a washing line, a fence) was drawn about 75 by 20, a third of the height of the rest.
  *Why it went:* R49 a, every drawing 56 high, a long one wider.

### 2026-12-09: where an area's tag went, and the case screen before the morning rulings

Until the owner's rulings of 2026-12-09 (N2, N3, N5, N6 and the campaign's R05, R09,
R15, R20, R21, R45 to R48; `output/progress/rulings_20261209.md`):

- **Where a tab went** (2026-12-08, input/5, "prefer empty squares", and "under the
  area's own wall" that night): the whole name at its full width on the first run of
  the area's squares in one row, top to bottom and left to right, that held no object
  and had the area's wall above it; else the first run with no object anywhere in the
  area (so "Lane" hung under the sleigh and "Post Office" in the fourth row, input/8b,
  and "Șelărie" from the middle of the Tack Room, input/8a); else one over objects
  (`tabSpot`). Failing that, the rule of 2026-12-07: set narrower on the top rows, the
  bottom rows (standing on the bottom wall), the other rows; **turned up the area's
  longest stretch of left wall, reading upwards**; cut with "…" on whichever was longer
  (about 60 names cut in it, pl, pt, ro, es, R27). Counted then over every pack case at a
  phone's width: English (UK) 9502 flat, 87 turned, 0 cut; Romanian 9463, 118, 8.
- **A tag in a lesson** lay under the walkthrough's dim and under the white outline of
  what a step lit ("Living R□om", lessons 3, 10, 14; R45), and over a head on its square.
- **A tap on a tag** said the lines of every rule that kept somebody out of the room ("No
  reindeer can be here. Frosty cannot be here." whoever was selected, R47), and in a room
  no rule spoke of fell through to the square under it: in Cats it dropped the selected
  cat there (R15, APP-UX-026 of 2026-12-05).
- **The card's lightbulb** (one more statement) stood at the card's right edge (since
  2026-12-01), and the head line "Anna (hat, glasses)  ·  column 1, row 1" could break
  inside the square or before the "·" (R46).
- **In landscape** the grids had three fifths of the width whatever their size (R09); a
  notice stood beside an open hint and shared its column (R05); the solved card had the
  rosette and the "Case solved" stamp in a short row beside the sentence (2026-12-08 to
  2026-12-09, N2).
- **The X button** looked the same on and off on the wine-red bar: only its small x
  turned red (R20).
- **In Letters**, what is to be found was "V" in Detective and Cats, the victim's letter
  of before GEN-059 (from 2026-12-01, problem 32; R21).
- **The glass's handle** pointed away from the nearest edge only, and could cover the
  finder's face on the square it crossed (R48).

## 2026-12-09 (engine, hints, generator, lessons)

### Until 2026-12-09: what the owner's rulings on the exploratory campaign changed

From the owner's rulings of 2026-12-09 on `output/explore_campaign/REPORT.md` (R ids there):

- **R01.** An object's card said "Reindeer and Frosty can't be here." whenever either
  Christmas rule kept its people off the object (since 2026-12-05, GEN-078); Frosty is kept
  off vehicles only, so 44 shipped cases had Frosty on a kind whose card said he could not
  be there. Now each rule its own line, the combined one only when both rules bar it.
- **R02.** The generator had no gate on a liar case's lie: 11 of the 66 liar cases gave it
  away by the case's rule or a statement about everyone (GEN-084 since).
- **R14.** Extras were judged only against the statements before them (GEN-062): one a
  later extra made useless ("in the Square or the Shop", then "in the Shop") or one the
  case's rule settled stayed in the packs.
- **R10.** A liar case's hint opened with "Exactly one statement is false: try each one as
  the lie. The false statement is X's: ..." at step 1 of every walk; it is the last step
  now.
- **R11.** The walk of a square that breaks none of the person's statements began straight
  with somebody else's statement.
- **R12.** A counting step said the count and then the square ("... exactly 1 was on a log.
  Column 2, row 8 has no log, so Frosty cannot be there.") without "Only Frosty can still be
  on a log."
- **R13.** A statement told again later in a walk was merged with its earlier use only when
  nothing told in between rested on the earlier one (2026-12-02); the other way, too, since.
- **R03.** The lessons' blocking objects were a table and a shelf (lessons 1, 2, 3, 7, 10,
  13, 14): "Others block their square: a table, a shelf." Since 2026-12-05 a cat sits on
  tables and shelves (GEN-073), so the Cats telling taught what no Cats case does. Now a
  fireplace and a potted plant (an umbrella in lesson 2, on the beach).
- **R06.** Lesson 8 step 11 read "Count the {ones} and {V}. The total in the Garden was
  **greater** than the total in the Lobby. Nobody is left for the Lobby, so someone was in
  the Garden. {TheV} is with {D}, so it is {A}." (backwards: Alex was not placed yet).
- **R19.** Lesson 2 said "The lightbulb on a card gives one more true statement. ..." three
  steps after the hint's lightbulb, without saying the two differ.
- **R30.** GEN-070 said a cat sits on "every seat people have but the bus"; a cat may be on
  the bus since 2026-12-05.

## 2026-12-08

### 2026-12-08: the Christmas cast were "friends" (until the owner's ruling of that day)

From the owner's ruling of 2026-12-01 ("Who is counted, in each story") until 2026-12-08
the Christmas cast were counted and named as friend(s) in the game and the books: "Never
two friends in one row or one column.", "The friend alone in an area with the lost thing
found it.", "Friends can be inside it.", "He was the only friend who was beside a sack",
"Cabin · 5x5 · 4 friends", the books' "At most one friend per row and column." The other
languages said Freund/Freundin (de), ami/amie (fr), amico/amica (it), amigo/amiga (es,
pt), prieten/prietenă (ro); Polish already said "postać". *Why it went:* the owner asked
for "characters" in every language, game and books (docs/features/Translation.md, "The
Christmas cast are characters"). The picture key `'friend'` of the rules card stays.

### 2026-12-08: the rule lines of the menu said "alone in an area with"

Until the owner's rulings on the ChatGPT review of the "characters" change (2026-12-08,
docs/features/Translation.md), the last rule line of each mode was: "The one who found the
ruby was the only person in its area." (from 2026-12-07), "The cat alone in an area with
the mouse found it.", "The friend (then character) alone in an area with the lost thing
found it.", in each language its own shape (German "Wer den Rubin gefunden hat, war die
einzige Person im selben Bereich wie der Rubin.", French "La personne qui a trouvé le rubis
était la seule dans la zone du rubis.", Spanish "El gato que estaba a solas con el ratón en
una zona lo encontró.", Polish "Kot, który był sam w obszarze z myszką, znalazł ją."...).
*Why it went:* "alone in an area with" was hard to parse; one pattern now serves all three.
The same day: the pt-BR book said "O cartão de cada personagem traz as afirmações dele.";
Romanian lesson 4 "exact unul dintre ei"; French group statements ended "... dans sa zone."
("Elle était avec exactement 2 autres personnages qui portaient une écharpe dans sa
zone."); the Spanish counting hint said "así que en la zona de la estrella están la
estrella y exactamente un personaje"; the Romanian glossary "{theTwo} sunt pe una și
aceeași grilă"; the store listing draft "friends looking for something lost".

### 2026-12-08 night: the place strips and the layout rulings

Until the owner's rulings of 2026-12-08 night (docs/features/Books.md, "The owner's
layout rulings of 2026-12-08 night" and "The chapter banner"):

- **A running head** of small grey capitals ("RUBY DETECTIVE SUDOKU · DETECTIVE · HOME")
  over a hairline topped every page but the title; the foot held the page number alone.
- **The answer line stood under the coloured grid** (a spread's right page, as wide as
  the grid; under both grids on a one-page case), and the rules line under the cards of a
  spread, under the answer line on a one-page case.
- **A spread's grids page had a head** ("Case 48 · HARD · 8×8 · 7 PEOPLE") and the
  pages of a spread linked each other ("Grids -> 95", "<- Statements 94").
- A chapter's list of cases named no level.
- **A solution had a caption** under its solved grid, the case's answer ("Faye found the
  pocket watch in the Playground."), and over it "Case 48" alone.

### 2026-12-08: the design review of the HTML books

Until the owner's rulings on the ChatGPT and Gemini design review (2026-12-08 evening;
docs/features/Books.md, "The owner's rulings on the design review"):

- **A spread's cards were stretched** to fill the left page (every row as tall as the
  page allowed), and **its right page carried the line of page numbers** under the grey
  grid, with the answer line across the page's whole width between the two grids.
- **A one-page case was centred** (since the evening's first ruling: the room shared evenly
  above the cards, between cards and grids, and below), **its answer line stood under the
  coloured grid only**, half the width, and "Try ideas here" under the grey grid.
- **Long prose was fitted to its page**: the steps of How to play from 19 points and the
  tips from 22 down to the room, the explanations of the words 15 points down to 12.
- **The Etsy practice grid was a JPEG of 560 pixels** (quality 72).
- **A Notes page had no place in its running head**, nothing under its head; the chapter
  lists showed a spread's first page only ("page 50"); the PDF's bookmarks were Chrome's,
  from every heading; "×" in running text was VT323's, which reads as a capital X.
- **The Etsy promo cover led with a spread's page of cards.**

### 2026-12-08: the rules leave the menu for the doors; the main page scrolls

The owner asked on 2026-12-08, for release bravo, that the main page's three panels show
each mode's rules inline below the characters and that the whole page scroll up and down
(rulings "Door + rules card", "The three panels stacked"; APP-UX-017, APP-UX-028). Until
then:

- **The rules were three menu entries** (owner, 2026-12-05, problem 87, "Three menu
  entries"): "Detective rules", "Cat rules", "Christmas rules" (`Wording.rulesMenuLabel`),
  before the glossary on every screen, each with the game's lightbulb as its icon, each
  opening a card (`RulesCard`, `showRules`, `lib/screens/rules_card.dart`) on the drawn
  paper card with the entry's name as its title, the lines and a Close button; the lines
  scrolled inside the card when they did not fit (a Romanian Christmas card at 411 by 914).
  *Why one entry per mode then:* the menu is the same on the main page, where no mode is
  in play. *Why it went:* the owner wants the rules where a mode is chosen.
- **The doors spread to fill the screen and never scrolled** (owner, 2026-12-04, night:
  "Spread to fill the screen", then "4 equidistant spaces"): each door had a fixed height
  (`ModeDoor.height`, 194 pixels: its bar, its heads with room round them, its frame) and
  the page's room left went into four equal gaps, never under 28 (`HomeScreen.spread`); on
  a phone too short the doors shrank. *Why it went:* a door with its rules is too tall to
  share one screen.
- **On its side the doors stood side by side** (the agent's choice, 2026-12-07,
  APP-UX-033; `HomeScreen.row`): 28 apart, as tall as the page less 28 above and below,
  at most one and a half times a door's portrait height. *Why it went:* the page scrolls,
  so the doors stand one under the other on its side too, no wider than 600 pixels.

### 2026-12-08: the books leave Word (the HTML layout, phase 1)

The owner ruled on 2026-12-08 that the books are laid out in HTML and CSS and printed by
headless Chrome, with a new page plan (docs/features/Books.md, "The layout in HTML").
Until then, and in the Word books `tool/make_book.py` still makes until phase 2:

- **The page plan of 2026-12-07:** a case up to 5x5 on one page, its cards stacked in the
  left half with portraits at 0.8 of their size, the grid above the practice grid in the
  right half (3.25 to 3.4 inches); from 6x6 a spread, the cards and the practice grid on
  the left page, the grid alone on the right.
- **The practice grid of a spread was under the cards, centred in the room they left**,
  2.4 to 3.4 inches wide (4.2 for 8x8 and 9x9 since the morning of 2026-12-08), at least
  0.3 inch a column (0.34 from 8x8), and beside the last card when the room under odd
  cards was too small. *Why it went:* it was smaller than the grid it copied, down to
  0.32 inch (8 mm) a square on case 54 (the review's finding 6).
- **The cards' size was estimated before Word laid the page out** (`left_height`,
  `card_heights`, 14 down to 10 points), and the book was laid out a second time from the
  cards' measured height in a first PDF; the front pages were sized by estimates with a
  retry (`words_plan`, `howto_sizes`, `see_layout`). *Why it went:* Word decides where a
  page ends, so the run could only estimate and check; Chrome measures the page itself.
- **Every book was a Word file first** and Word exported the PDF; the faces were made
  known to Windows for the session (`AddFontResourceW`). A batch of ten languages took
  about 85 minutes, most of it the export. `--docx` kept the Word files
  (`kdp_docx/`, `etsy_docx/`, `etsy_promo_docx/`); `--jobs` ran a Word per process
  (`run_jobs`, `export_pdfs`, `GameFonts` in `tool/book_files.py`); `tool/book_check.py`
  held each PDF to the plan Word was given (every case, chapter and Notes page on its
  page, the contents and chapter lines, the practice grid within 0.15 inch of the middle
  of its room). The promo PDF was a Word file of the square pictures.
- **A longer language was sized by estimate** (the morning of 2026-12-08): the pages of
  words took as many rows of three as fit by an estimate (`words_plan`: nine a page in
  English, six on a Romanian page), the rules page smaller steps and tips where it would
  run over (`howto_sizes`), a chapter's page of objects six smaller pictures a row
  (`see_layout`); a book whose pages still ran over in its first PDF was laid out again,
  at most twice, with a case's cards planned for a tenth less of the page (`card_room`).
- **The pictures of the print** were 2200 pixels a map for KDP (1050 at quality 74 for
  Etsy), the practice grid 1210 (480), a head on a card 480 (300) with its letter badge
  drawn into the picture with Pillow; since the HTML layout the badge is text in the
  page and the sizes are those of docs/features/Books.md, "The two targets".
- **The proof of the HTML layout** (phase 1, the afternoon of 2026-12-08) set each page's
  cards as large as that page allowed (23 points on a one-page case, 27 on a spread, down
  to the room), nine pictures of words a page on Etsy A4 and six elsewhere, and a
  running head of 6.6 points. The owner ruled the same evening: one card size a book for
  each kind of case page, six words a page everywhere, 7.5 points
  (docs/features/Books.md, "The owner's rulings on the proof").

### 2026-12-08: the cleanup pass (TODO.md, the paid app, the store and reel lines)

- Until 2026-12-08 **the store listing (draft 3) spoke of a theft**: headline "Someone
  took the ruby. Work out who."; body "Whoever was alone with it in the same room is
  your thief."; help "When only the stolen thing is left, a magnifying glass shows you
  where to look."; three stories "Detectives and a stolen ruby, cats and a hidden mouse,
  ..."; the search phrase "find the thief"; the App Store keyword "thief". Since then the
  lost-and-found lines proposed on 2026-12-07, approved by the owner on 2026-12-08 (TODO
  263; docs/marketing/StoreListing_Draft.md, draft 4).
- Until 2026-12-08 **the reel endings spoke of a theft**: E1 "Who took the ruby? Answer
  in the comments."; E2 the thief's piece and "Ben was the only person with the ruby in
  the Garden. Ben took the ruby." Since then "Who found the ruby? ..." and "Ben found the
  ruby on the rug in the Garden." (approved 2026-12-08; docs/marketing/ReelScripts.md).
- Until 2026-12-08 **Monetisation.md's "Price" recommended USD 4.99 / EUR 5.49 / GBP
  4.49** (low 3.99 / 4.49 / 3.49, high 6.99 / 7.99 / 5.99) for an unlock inside a free
  app, with regional tiers at 100%, about 70% and 35–50%; its **"Revenue sketch per
  10,000 installs"** assumed $3.50 net per sale and 1%, 3% or 6% of installs buying
  ($350, $1,050, $2,100), on conversion anchors of 2012 and 2013. Since then the price is
  the owner's USD 3.49 for the app itself (2026-12-07) and the sketch is per 1,000 sales.
  Its open list also asked whether extra statements or hints would ever be sold (the
  owner, 2026-11-25: "perhaps these hints could be purchased at some point, for now they
  could be free"); since the ruling of 2026-12-07 nothing is sold inside the game.
- Until 2026-12-08 **APP-PAY-001 to APP-PAY-003** (one in-app unlock, a free part,
  restore and the price before the gate) were pending requirements, and STRAT-MIS-001
  read "Free to Try, One Purchase". Retired and rewritten with the owner's ruling of
  2026-12-07; the files are kept as history.
- Until 2026-12-08 **TODO.md opened with "Resume here (2026-12-01, after the docs
  audit)"** and ended with **"Waiting on the owner right now"** as the docs audit of
  2026-12-01 wrote them (plug in the phone, judge items 127, 137, 148 ..., generate the
  sounds, the price and what is free). Both were rewritten in the cleanup pass, and the
  thirty-odd "judge on a phone" and "approve the copy" items of 2026-11-25 to 2026-12-07
  were merged into items 268 and 269 (docs/process/DoneLog.md, 2026-12-08).

### 2026-12-08: the owner's walkthrough of the open decisions (docs/features/Translation.md)

- From 2026-12-07 to 2026-12-08 **six names agreed by every reviewer were undone**
  because each changed a shipped title (GEN-033) and the round of 2026-12-07 made no
  pack again: Spanish Tents "Acampada" (not "Campamento", also the Caravan Camp's and
  the camp's name, so a Detective title read twice), Snowy Yard "Patio nevado" and Snowy
  Garden "Jardín nevado" (not "Patio", "Jardín": about ten Christmas titles moved);
  Polish Stairwell "Podest" (not "Klatka schodowa": cat titles of 46 to 48 letters);
  Brazil Department Store "Grande Loja" (not "Loja de Departamentos", 44) and Fishing Hut
  "Cabana" (not "Cabana de Pesca", 43); Portugal's wreath "grinalda" (not "coroa de
  Natal", Christmas titles of 43 to 46). Since then they are applied and the packs made
  again (owner: "Apply all, remake packs"); 27 titles changed.
- Until 2026-12-08 **the 22 Romanian open rows and the one English (US) row waited for
  the owner**; Romanian said "Numărând și rubinul, ...", "Sală sport", "Târg festiv",
  "Alei", "mănușă cu deget mare", "Majuscule și minuscule", the glossary heading "În
  fața", and the area and object rule line "Frosty nu intră în bucătărie, niciodată pe
  sanie.". Ruled on 2026-12-08.
- Until 2026-12-08 **the cake stand was named as a stand**: "cake stand",
  "Tortenständer", "présentoir à gâteaux", "alzata per torte", "soporte para tartas",
  "patera z ciastem", "boleira", "platou cu tort". Since then "cake" in every language.
- Until 2026-12-08 **Winter City's upper grid was "Uptown"** in English ("Oberstadt",
  "Ville haute", "Quartiere alto", "Parte alta", "Górne miasto", "Cidade Alta"; Romanian
  "Centrul vechi" already). Since then the "Old Town" in every language.
- Until 2026-12-08 **the Cats place "flats" was the "Apartment Building" in British
  English** too; since then the "Block of Flats" (US English keeps "Apartment
  Building").
- Until 2026-12-08 **the hint step of a deduced placement said "is on"** ("**Cora** is on
  **column 10, row 1**, so ..."), **a wrong square with a chain for a reason said only
  "Wrong square."**, **the Area card ended "Everyone in the same area shares it."**, **a
  kind a cat is in said "Cats can sit on top of it."** on its card (but in French and
  Spanish), **the Cats "On" card said "a bookcase" and "In a tree, a box or a basket
  counts as on it."**, and **the Christmas rules card had four lines**. Since then "must
  be on", "Wrong square: the hint shows why.", one sentence, "Cats can be in it.", "a tall
  bookcase ... Being in ... counts as being on it", and a fifth line, in every language.
- Until 2026-12-08: Italian "Durissimo" (Very hard), "Sala nanna" (Nap Room) and a rule
  line ", mai sulle panchine né ..." with no verb; Spanish crate "caja" and the Cats line
  "subirse a ... las cajas de cartón"; Polish "Jeśli policzyć X jak ..." and "na tym" on
  every object card; Portuguese Cats line "ficar na máquina, nas caixas, ...", Brazil's
  hints "então", the Row and column card "Só uma das pessoas fica em cada linha, e só
  uma em cada coluna."; German "können darauf stehen" and the lessons tab "Anleitung".

## 2026-12-07

### 2026-12-07, night: where an area's name goes, the board's clicks, the jingle, the label (problems 124, 125, 128)

- Until 2026-12-07 **an area's name hung from the area's longest stretch of top wall**,
  or was turned up its longest stretch of left wall when the name did not fit across and
  that wall was longer; then set narrower, then cut. A Garage in an L had its name on the
  third row ("Garaj", problem 124), a Kitchen two squares wide had its name turned, and
  "Acoperișuri" was cut on its one square of top wall while its bottom row had two
  (problem 125). Since then the whole name goes flat at the best spot: top rows, bottom
  rows (the tab standing on the bottom wall), other rows; turned or cut only when no flat
  spot holds it (owner, "Whole name, flat, best spot"; APP-UX-008). Until then the
  slanted end of a tab could reach past the grid's edge or over a neighbour's wall.
- From 2026-12-05 to 2026-12-07 **the board's pops were "few clean pops"**: at most one
  every 250 ms and four a board (`CaseMotion.popGapMs`, `maxPops`), on two players; on
  most boards two or three were heard. Since then one click per object, in step, on
  sixteen players of Android's SoundPool, outside the cap of three at once (owner, "One
  click per object, in step"; APP-UX-011, APP-UX-030).
- Until 2026-12-07 **the case-solved jingle could be dropped**: by the cap of three
  effects at once (the last placement's `place`, `target_found`, `case_solved` over the
  `place` and `right` of a quick placement before it), for being more than 150 ms late on
  its first play (its player was not got ready at start), or when solved again within
  1.4 s (one player). Since then it always plays (APP-UX-011).
- Until 2026-12-07 **the name under the app's icon was "Ruby Detective Sudoku"**, which a
  launcher cut to "Ruby Dete..." (owner, problem 128). Since then "Ruby" on Android and
  iOS; the working title stays (APP-AST-005, TODO 49).

### 2026-12-07, evening: crosses on the water, the water link, the statue, cut tabs (problems 120 to 123)

- From 2026-12-05 (problem 97: "please do not show the X on the water, i mean we already
  give the hint", ruled "Say the rule") until the evening of 2026-12-07 **the water of a
  Cats case took no cross**: not the game's crosses of a placed cat's row and column
  (`CaseSession.crossedOut` took only squares a piece could take), not the player's
  (`toggleNote` refused them). Since then it takes both as any square (owner, problem
  120: "The x's should be shown normally because they help you to narrow down the
  missing thing", ruled "X on water too"; `CaseDef.takesCross`, GEN-070). Before
  2026-12-05 every water square was crossed from the start.
- From the afternoon of 2026-12-07 until the evening the **word for the water in the
  cats' water line was an `area:` link** and lit the whole closed area, a raft or a boat
  on it too. Since then a `water:` link lights only the bare water (owner, problem 121).
- From 2026-12-04 until 2026-12-07 **a statue blocked a cat** (`catCanBeOn`: "statue":
  false); the cats' climbing line of a case with a statue could read "Cats can sit on
  every object except the statue." Since then a cat sits on it (owner, problem 122: "Why
  can't cats stand on statues? I think they should be able to stand on statues"); people
  still cannot. 29 cases of the Cats pack changed.
- Until 2026-12-07 **some area tabs were a room's last word alone**, the word of what it
  holds or what is done there: Romanian "Somn" (Nap Room), "Joacă", "Lectură", "Odihnă",
  "Scrisori", "Colinde", "Dinozauri", "Suveniruri", "Jucării", "Lalele", "Împachetare"
  (and the places in no pack: "Ședințe", "Servere", "Audieri", "Probe", "Antrenament",
  "Relaxare", "Mirodenii", "Covoare", "Lămpi", "Ceai"), the statement saying the whole
  name with only that word bold ("în camera de **somn**"); Spanish "Siesta", "Juegos"
  (Play Room and Playground), "Lectura", "Dinosaurios", "Villancicos", "Descanso",
  "Envoltorios", "Correo", "Monturas", without an article ("en Siesta"), shortened on
  2026-12-04 by the ruling "Only where it overflows"; French "Emballage" and "Courrier"
  ("à l'Emballage"); Italian "Cerchio" (Fire Ring) and "Posta" ("alla Posta");
  Portuguese "Embrulhos" and "Montagem". Since then a tab is the room's whole name (owner,
  problem 123: "Let's use 'camera de somn' because it makes more sense than 'somn'";
  docs/features/Translation.md).

### 2026-12-07: German comes back

- From 2026-12-01 until 2026-12-07 **German was not planned** ("German left the plan",
  docs/features/Translation.md; the entry of 2026-12-01 below). The owner brought it back
  on 2026-12-07 ("please translate to German and Italian"): an agent draft in
  `lib/engine/lang/de/`, on the menu as the other drafts, read by ChatGPT only.

### 2026-12-07, afternoon: area names plain bold in statements (problem 111)

- From 2026-12-02 until the afternoon of 2026-12-07 the **name of an area in a statement
  was plain bold**, a word that opened nothing ("He was in the **Barn**."): the map writes
  the name on the area's wall, so it was thought to explain itself, and the word "area"
  opened the card of an area. The solved line's area, the cats' climbing line ("Cats can
  sit on every object except the clothes rack.") and water line ("Cats don't go in the
  water.") linked nothing either. Since then each opens its card, the area's squares lit
  (owner, problem 111, "Everywhere tappable"; docs/features/Glossary.md, "Links").

### 2026-12-07: lost and found, not stolen; the tall bookcase (problems 109, 110, 112)

- From 2026-12-02 until 2026-12-07 a **Detective case was a theft**: one of ten things
  was stolen and the one person alone with it was the thief, who took it. The card read
  "The stolen ruby. Exactly one person is in its area."; the solved line "Ben took the
  ruby from the rug in the Hall." (Romanian "a luat rubinul în hol, de pe covor": a theft
  took the thing "from" its object); How to play "What was stolen ... The one person in the
  same area as it is the thief: they took it."; the rules sheet "The thief was the only
  person in an area with the ruby."; the counting hint "Only one person took the ruby,
  ..."; a lesson's `{culprit}` "the thief"; the glossary "what was stolen"; the books
  "Stolen treasure logic puzzles", "Something was stolen. ... One of them took it.", "The
  thief is". Each language said the same (fr "volé", "a pris", "le voleur"; es "robado",
  "se llevó", "el ladrón"; pl "skradziony", "zabrał", "złodziej"; pt "roubado", "pegou" /
  "levou", "o ladrão"; ro "furat", "a luat", "hoțul"). Since then the thing is lost and
  the one with it found it, in every language (owner, problems 109 and 110: "This shifts
  the game perspective over on a more positive side"; GEN-059, GEN-060).
- Until 2026-12-07 the **title adjective "Stolen"** was a word of every language and the
  first word of each Detective find's own list (`titleExtras`); sixteen titles of the
  Normal and Very hard levels used it ("The Stolen Ruby in the Hall"). Since then it is
  gone, and in each list a word that fits the thing took its place ("The Bright Ruby in
  the Hall"; GEN-033).
- From 2026-12-04 until 2026-12-07 the **bookcase was "wide"** in every language (en "wide
  bookcase", ro "bibliotecă lată" from 2026-12-06, "dulap lat cu cărți" before; es
  "estantería ancha", fr "bibliothèque large", pl "szeroka biblioteczka", pt "estante
  larga"). It is drawn standing up, so since then its name says "tall": en "tall
  bookcase", ro "bibliotecă înaltă", es "estantería alta", fr "bibliothèque haute", pl
  "wysoka biblioteczka", pt "estante alta" (owner, problem 112: "Every language").
  Replaced on 2026-12-18 by the "large bookcase" in every language (owner: "a person
  looking at the map could tell that one is small and the other big"; docs/features/Translation.md).

## 2026-12-04

### 2026-12-04 afternoon: the spotlight, the find in the lens, the way in (problems 71, 72, 75)

- Until 2026-12-04 afternoon the **objects of an open object card** were ringed in orange
  on the grid under the sheet's grey (problem 67, the same morning); since then they show
  through the grey with no ring (owner, problem 72: "please remove the red border";
  APP-UX-004). `withObjectLit` is gone.
- Until 2026-12-04 afternoon the **find under the glass of a solved board** was drawn at
  1.2 times its piece's size whatever its shape, and a tall one (the feather toy) ran out
  under the ring; since then it is sized by its visible drawing to fit inside the lens, and
  the glass pulses against it (owner, problem 75; APP-GAM-016).
- Until 2026-12-04 afternoon the **doors** began to land on the first frame, before their
  art was decoded ("3 blank boxes"), and the phone's launch screen was Flutter's white or
  black; since then they wait for their art and any splash, and the launch screen is the
  paper with the icon (owner, problem 71; APP-UX-021).

### 2026-12-04 night: the modern Engine, motion, the glass, hint explanations, long press, crowded drawings (owner's rulings in `output/round_1203/decisions.md`, "Sprite audit" to "Hint sentences and long press")

- Until 2026-12-04 **both trains' Engines** had the stove, the log pile and the coal heap
  (the coal heap in every place); since then the control desk, the driver's seat and the
  long control console (owner, problem 66: "Modern in both trains"); the codes i, p, q now
  mean those three (GEN-064, docs/Settings.md).
- Until 2026-12-04 a **one-square object** had at most two drawings (`variantsOf` 0/1);
  since then three (`oneSquareDrawings`, APP-UX-013), for the control desk.
- Until 2026-12-04 the **doors** of the home page shared the page's height with 28 px
  gaps; since then they spread to fill the screen (owner: "an even bigger gap"; APP-UX-017).
- Until 2026-12-04 the **detective's hat and glass on a striped band** were drawn on the
  bar and the Detective door; since then nowhere in Detective (owner: "ditch the
  hat+magnifying glass completely"; ruled "Everywhere in Detective"; APP-UX-015). A brass
  rule stands on the Detective door instead; the file and its code are unused (TODO 232).
- Until 2026-12-04 **nothing moved**: doors, lists and boards appeared at once. Since then
  the motions of APP-UX-020 (short, a tap finishes them, none with reduced motion).
- Until 2026-12-04 the **glass of APP-GAM-016** moved inward when the find was at an edge;
  since then the lens stays centred on the find and the glass is drawn smaller there
  (about 0.82 in a corner) (owner, problem 68).
- Until 2026-12-04 the **hint's Close** stood beside the sentence; since then in the top
  right corner of the note, on the "Step n of m" line (owner, problems 69b-d).
- Until 2026-12-04 a **lesson's last hint step** showed a row with only a greyed Previous;
  since then the row is left out there (the taller hint bar was cut by about 10 px on a
  360x780 phone, APP-GAM-008 A1).
- Until 2026-12-04 a **hint step** citing a statement about others gave no reason for the
  person's squares it took away; since then it names each (one to three) and says why, and
  a "beside" step names the squares that are on such an object, "on is not beside"
  (GEN-068, problem 69). The first version of that sentence (the same day) stripped the
  links from its phrase, so "grid" and "area" were not tappable in it; fixed the same day.
- Until 2026-12-04 a **long press on an empty chair or towel** crossed it (APP-GAM-017);
  since then a long press on any square holding an object opens that object's card with
  all its squares ringed, and a drag of crosses never starts there (owner: "Long press
  opens the card"; APP-UX-004). A tap still says "Nobody can stand there."
- Until 2026-12-04 the **buzzes** went through Flutter's `HapticFeedback`, which obeys
  the phone's "touch feedback" setting, off on many phones (owner: "vibration doesn't
  work"); since then through the game's own Android channel
  (`com.jinisolutions.ruby/vibration` in `MainActivity.kt`, amethyst's way: the view's
  haptic feedback with FLAG_IGNORE_GLOBAL_SETTING; the VIBRATE permission), so the game's
  "Vibration" switch decides (APP-UX-018).
- Since 2026-12-04 `assets/art/wide/fallen_tree_v1.png` is **edited by hand** (changed in
  the working tree on 2026-12-03 at 22:15; a fresh cut equals the committed file) and is
  in `HAND_EDITED` (`tool/cut_sheets_extra.py`) beside the reeds, so no cut writes over it.
- 2026-12-04: the **crowded drawings** found (a clutter measure and by eye at 40 px a
  square: 51 drawings of 15 kinds) and five simpler sheets asked; the rule "a top holds two
  or three big things" refines `docs/Art.md` 12.3's "whole top taken up" (12.38).
- 2026-12-04: `tool/normalise_art.py` written and tried on a copy
  (`output/normalise_try/`, 28.9 MB to 5.0 MB); `assets/` unchanged. The owner: "Yes, at
  the end, as tried" (TODO 231). Choices then: own grid only under 60 art pixels a square
  (the brief said 80; within 60 to 80 the 128 file cannot give the grid back), ball
  baskets kept at 128, floors not colour-snapped, no zopfli.
- Until 2026-12-05 every drawing under `assets/art` (but `ui/`) was 128 pixels a square;
  since the normalise run each is stored at its own resolution (docs/Art.md 12.44). The
  128 files are in `output/art_backup_2026-12-05/`.

### 2026-12-04: the sprite audit, the pixel trial, the train's second objects, the new icon, "C Deep mode colour" (owner's rulings in `output/round_1203/decisions.md`, "Problem 64 and new19" to "Sprite audit")

- Until 2026-12-04 the **STYLE line of every sprite prompt** (`tool/write_sprite_prompts.py`)
  said "Crisp, low-resolution retro RPG pixel art, like a classic 16-bit game."; since the
  lowres audit (owner: "Change it") it says "Crisp, detailed pixel art at about 80 pixels
  per map square, clean hard edges, in the spirit of a classic 16-bit RPG." Accepted
  prompts in `sprites/prompts/` are kept as they were (docs/Art.md 12.37).
- 2026-12-04: `docs/Art.md` 12.36 said a new drawing could be asked at the facing seats'
  pixel (34 art pixels a square); replaced the same day by 12.37: new sheets are asked at
  80 a square (band 60 to 120). The pixel pass (`tool/pixel_pass.py`, every drawing shrunk
  to 34 a square) was tried and not applied (owner: "Don't apply"); its trial copy stays
  in `output/pixel_try/`. Its measure has the table pair backwards and is unreliable on
  128-pixel files.
- Until 2026-12-04 the **margin numbers** were 0.82 x max(0.22 of a square, 10 px) and the
  **area names** max(0.17 of a square, the numbers), both finer than the art's pixel;
  since then one Tiny pixel is one art pixel: 0.235 of a square for both, with an 8.2 px
  floor on big grids (owner: "+38%, on the pixel grid"; APP-UX-019, APP-UX-008, 010).
- Until 2026-12-04 **grid art, pieces and icons** were drawn with `FilterQuality.medium`
  (smoothed); since then nearest-pixel (`artFilter`; owner: "Yes, crisp"; APP-UX-019).
- Until 2026-12-04 the **heads on the statement cards** were 48 px; since then 68 (owner:
  the portraits were "too small"; APP-UX-014).
- Until 2026-12-04 the **app icon** was `icon_ruby` (a 3 x 3 map, two detectives, a ruby
  under a lens; 2026-12-03), and before it `icon` (2026-11-25); the Android launcher had
  only the legacy square icons, no adaptive icon. Since then the question mark and ruby
  of `sprites/icon_question.png`, cut by `tool/cut_icon.py` (APP-AST-005). The old icons
  are in `output/old/icon_ruby_launcher/`.
- Until 2026-12-04 the **Luggage Cars** were among the rooms with fewer than three long
  kinds; since then they have the pile of trunks and the mail bags too, and the Dining
  Cars the bar counter and the serving trolley (docs/Art.md 12.33).
- Until 2026-12-04 the **hat** on the detective's band was 0.9 of the band, centred; the
  **cat** peeked from the band's foot; each **door** showed three heads. Since then the
  hat is 1.5x the band, standing on its foot; the cat sits on the roof's ridge; five heads
  per door (owner, problem 64; APP-UX-015, APP-UX-017).
- Until 2026-12-04 the **mode colours** were those of 2026-12-03 (carmine bars and selected
  tab, the plaid band and blue buttons in Detective; caramel #935A33 with rim #B8794A,
  peach tab, apricot buttons for Cats; pine #1F5A3A with a gold rim, berry tab and buttons
  at Christmas) and the selected statement card had a bright red frame. The owner: "the
  detective red is too bright, and the checkered pattern looks awful". Three directions
  were drawn (A warm wood and oxblood, B paper and ink, C deep mode colour); the owner
  chose C: each mode one deep muted colour (oxblood, caramel-brown, pine), a quiet stripe
  instead of the plaid, one brass for tabs and buttons, a muted selection frame
  (APP-UX-015). A, B and their switch (`lib/theme/ui_style.dart`, RUBY_STYLE) were deleted.

## 2026-12-03

### 2026-12-03 night: mode colours, the hat, the door gap, the opening tab, the small icons (owner's rulings in `output/round_1203/decisions.md`, "Home page and mode colours"; problem 63)

- Until 2026-12-03 the **lists opened on Tutorial** (Very easy once all lessons were
  ticked); since then on Easy the first time, then on the tab last used, per mode
  (APP-UX-017).
- Until 2026-12-03 the **doors** of the home page stood 14 px apart; since then 28
  (APP-UX-017).
- Until 2026-12-03 the **bars, tabs and buttons** were the same brown, cream and blue in
  every mode; since then each mode has its own colours, made by recolouring the drawn
  panels in code: carmine in Detective, caramel and peach in Cats, pine and berry at
  Christmas (APP-UX-015). The cats' bar is #935A33, not the owner's #B8794A, because cream
  text on #B8794A has a contrast of 3.1, below 4.5; #B8794A is the bar's rim.
- Until 2026-12-03 the **detective's hat** on the bar was drawn from its whole file (about
  14 px of the 32 px band); since then its drawn part fills 0.9 of the band (APP-UX-015).
- 2026-12-03: the prompt for the **vibration (on, off) and undo icons**, sheet
  `ui_icons_3`, was added to `output/prompts/all_prompts.txt` after the train sheets
  (owner: "The other small icons please add them to the all_prompts"; docs/Art.md 12.32).

### 2026-12-03 evening: the generator's speed (owner: "a code robustness and algorithm optimization to hopefully decrease level generation time"; "Yes, new puzzles are fine")

- Until 2026-12-03 the **Very hard levels of all three modes had tables of seeds moved on
  by hand** (`_hugeReseed` 31, `_christmasReseed` 25, `_catReseed` 25 of a hundred, in
  `lib/gen/gen_campaign.dart`), searched again with `tool/try_slot.dart` under a 40 s limit
  whenever a rule changed; after the rule changes of that afternoon the Very hard level
  stalled for over 36 minutes until its seeds were searched again. Replaced by a count of
  squares per draw and per round of adding statements (GEN-067): a time limit cannot be
  part of a build that must come out byte for byte the same (GEN-022), a count can. Every
  slot now uses its own seed; `tool/try_slot.dart` still tries one slot with its seed
  moved on, but nothing in the packs comes from it.
- Until 2026-12-03 a **full build took 644 s** under the profiling conditions (eight packs
  in eight processes at once, `tool/profile_gen.dart`), four fifths of it the exact solver
  while statements were added; since then 111 s, and the real `dart run
  tool/generate_cases.dart` 88 s (`docs/Performance.md`, 2026-12-03).
- Until 2026-12-03 the **exact solver** was the plain search only; since then a faster
  solver with the same answers in the same order (`lib/engine/exact_solver.dart`), the
  plain one kept as `solveExactPlain` (fallback past 30 people, areas or filled lines, and
  the tests' witness).
- The packs were made again because the cap on a round of adding changes some choices:
  cases changed (titles aside) tutorial 0, easy 0, normal 9, hard 16, expert 8, Very hard
  50, Christmas 78, Cats 87; the guarantees are the same (GEN-010, GEN-014, GEN-015,
  GEN-065, the map rules, unique titles).
- From the afternoon of 2026-12-03 to that night `one_free_square_test` **skipped the
  large Very hard boards** with statements left out (they were checked only as shipped),
  because the full check ran over 50 minutes; since then every board is checked again,
  bounded by a `SearchBudget` of 5 million squares, and the Cats pack too.
- **The Cats glossary (APPFIX, audit item 8):** until 2026-12-03 the glossary showed the
  Detective places' objects in Cats too, against its doc; since then each mode's own
  places (`placesOfMode`, APP-UX-004). Until then too, an everyday tick of before was
  copied into Cats; since then it stays with Detective only (owner: "Drop the old ticks";
  APP-UX-017).

### 2026-12-03 evening: the docs audit (owner's rulings in `output/round_1203/decisions.md`, "Evening, after the commit a7b26ca")

The owner on the audit's questions: "Docs follow the code", except where said. What the
docs said until then:

- **APP-UX-008, APP-UX-014:** "The silent piece of the case (the victim, the mouse, the
  thing to find) has a gold ring in every mode and both views, because a victim's head is
  an ordinary person's." Since then: a gold edge while it waits on its lettered disc and on
  the mouse's head; a thing drawn as itself has nothing round it (owner, 2026-12-02).
- **APP-GAM-001:** "Placing two people in one row or column is allowed but marked as a
  conflict", criterion "A row or column conflict is shown on both people", and
  "`case_grid.dart` marks the clashing people". The owner: "Drop it from the spec": the
  corner X and "Wrong square: Bea shares row 2 with Anna." say it.
- **APP-GAM-002:** "If it is right, the solved screen names the murderer and the area. If
  it is wrong, the game says so without revealing which placement is wrong; finding the
  fault is a hint." Since 2026-12-01 every wrong piece shows at once (APP-GAM-015).
- **APP-GAM-016:** criterion "Pop in with a little overshoot, linger, pop out, then the
  pulse"; "the screen may still run that pop-out". The glass stays over the find since
  2026-12-03.
- **docs/features/Notes.md:** "Restart clears the board and the notes after a
  confirmation". Start again asks nothing since 2026-12-02.
- **docs/features/Tutorial.md:** "every lesson uses the same few names, Anna, Bea, Cora
  and Dan for its first four". Only the look-alikes were renamed.
- **docs/Sound.md:** the story sounds played "when that story is chosen in the menu";
  `magnifier_out` "goes after the target is found" (no call site). The owner for
  `magnifier_out`: "Find a use for it": when the idle glass hides again.
- **GEN-033** did not say that `titleAreas` leaves out rooms of water; **GEN-046** gave no
  exception for the train rooms (the rule waits for their drawings, TODO 221).
- **RiskAnalysis R4, STRAT-RSK-003, APP-PRV-003, TargetAudience:** "a murder theme".
- **TODO 207:** the old everyday ticks copied into Cats stayed; the owner: "Drop the old
  ticks".

### 2026-12-03 afternoon and evening: the board, the bars, the words, the trains (owner's rulings in `output/round_1203/decisions.md`)

- Until 2026-12-03 a **placed piece** had a green or red outline with white outside and
  gold inside, and a wrong one a red badge with a white cross; a placed letter's disc was
  green on its square and red on a wrong one. Heads on objects were 0.58 of a square and
  elsewhere 0.76. The selected piece had a white ring with a dark edge, and reduced motion
  gave the found piece a steady gold ring. Since then pieces are bare, letters sit on one
  neutral disc, a wrong piece has a small red X in its corner, and every head is 90% of
  the square (problem 47, owner: "No outlines at all"; APP-GAM-015, APP-UX-014).
- Until 2026-12-03 the **player's crosses** were thinner and longer than the game's; the
  **grid lines** were black at 26% and one pixel, under the objects, with the walls drawn
  after the objects; the **tabs** were under the people. Since then one cross style, a
  dark grey grid line over the floors, and the board's order of APP-UX-008 (problems 50,
  51, audit A3).
- Until 2026-12-03 a **solved board** put a white disc round the find; since then the
  magnifying glass rings it, its handle away from the nearest edge (problem 46,
  APP-GAM-016).
- Until 2026-12-03 a **male cat's head** had the number of its letter (A = 01), as a
  female's still has, so Anna and Ben could look alike; since then a man's head is one
  further along (audit A5).
- From 2026-12-02 to 2026-12-03 the **corner ornaments** of the cards rose 14 px above
  their card; since then they sit on the panel's corners (problems 48, 53). Until
  2026-12-03 the Christmas band showed brown wood above the garland; since then snow
  (problems 55, 56). From 2026-12-02 to 2026-12-03 the cats' paw prints sat on the solved
  card's top corners; since then the trail is in the stamp's row and the prints under the
  button (problem 63).
- Until 2026-12-03 the **last case of a level** had no button on its solved card; since
  then "Generate another" (problem 65, APP-GAM-018).
- Until 2026-12-03 **cat statements** left out the noun ("Exactly 2 were in the
  Kitchen.") and the mouse was called by the silent piece's name; since then "Counting the
  mouse, ..." as in the other modes (owner: "Cat cards say it"). "Wrong square: she was not
  in row 3 there." became "Wrong square: this square is not in row 3." Santa and Mrs Claus
  stopped being English in every language. "plant" became "potted plant" (problem 49).
- Until 2026-12-03 **"had X in her column"** meant "an X elsewhere in her column", true
  for someone on one X with a second further along; since then it is false on any X, and
  the sentence says "but was not on it" (problem 54, owner: "Not on it; say so"; GEN-066).
- Until 2026-12-03 the **trains** had beds, sofas, rugs and long benches; removed
  (problems 52, 60). The hotel Lobby used the service counter until the reception desk
  was drawn the same day.
- Until 2026-12-03 the game's **ruby** was drawn unlike the icon's; since then it is the
  icon's cut square gem (problem 58, `docs/Art.md` 12.28).
- Until 2026-12-03 **titles** were unique only within a mode; since then no two read the
  same anywhere in the game, lessons included, in any language (problem 61, GEN-033).
- Until 2026-12-03 the **cat book** visited the Detective places; since then the cats' own
  (TODO 215, GEN-061). The store's "bloodless" became "gentle", the Christmas book's
  "suspects" "friends", the running head "CAT" "CATS" (TODO 212).

### 2026-12-03: the tutorial's strip (owner's rulings on input/problem40 to 45)

- From 2026-12-02 to 2026-12-03 a lesson's step was a **card laid over the screen**, put in
  a band of the screen that no lit place crossed (right under or over the lit part, else
  the tallest band, its text scrolling when the band was short; before that, above or
  below the holes by a fixed guess of 170 pixels). On the phone it still lay over the map
  and the cards it spoke of (problems 40, 43, 45). Since 2026-12-03 the step is a strip
  under the top bar and the page scrolls under it (APP-GAM-008).
- Until 2026-12-03 the card had **Skip**, which ended the walkthrough for the visit with no
  way back but leaving the lesson, no step back, and on a step that waited the words "Your
  move" in place of the Next button. Since then: Previous, Next ("Your move", off, while it
  waits), an X, and "Resume tutorial" / "Start tutorial" at the bottom. The key `walkSkip`
  is gone from the wording in all eight languages.
- From 2026-12-01 to 2026-12-03 the **random-case button was under the Tutorial tab too**,
  making a Very easy case; the owner took it off that tab.
- Until 2026-12-03 a **right placement scrolled the list at once** to the next person's
  card, and nothing marked the piece placed; since then the piece pulses (twice when
  right, once when wrong) and the list scrolls when the pulses end (APP-GAM-015; the
  owner's ruling that this scroll, after a right placement only, overrides the "no
  auto-scroll" of 2026-12-01).

## 2026-12-02

### 2026-12-02 night: the ruby round

- Until 2026-12-02 the everyday cases were a murder story (a victim, a murderer, a gun among
  the finds); since then every case is about a thing stolen and the thief (GEN-059, GEN-060),
  and the game is called "Ruby Detective Sudoku". The cat and Christmas cases were the
  everyday cases retold (cats) or four places (Christmas); since then each mode has its own
  600 cases on 12 places, chosen behind three doors on the main page (APP-UX-017); the
  menu's mode switch is gone. The solver found "one free square" only by "what if"; it is now
  its own technique. Lesson 9's old case counted the victim as a man and was replaced.
- Books: subtitle "Murder mystery logic puzzles" -> "Stolen treasure logic puzzles"; answer
  line "The murderer is" -> "Who took the ruby?". Store listing draft 2 -> 3, reel scripts
  draft 1 -> 2.

### 2026-12-02: books

- KDP Letter dropped (KDP is A4 only, owner's mirror margins); portraits on cards lose the
  circle and the find its gold ring; tabs of printed maps solid through `solidTabs` (game tabs
  see-through); the books of 2026-12-01 (`output/20261201_192835/`) are superseded by
  `output/20261202_203125/`.

### 2026-12-02: the Tutorial grew to 15 lessons

- Until 2026-12-02 the Tutorial had 13 lessons; lessons 14 and 15 were added for the owner's
  "teach also the topics of problem38/39" (subset, last in line, one free square, crossing
  squares), on boards of our own.

### The map viewers' round (2026-12-02 evening; the generator agent)

- The areas of a case of two grids were dealt to the grids at random, so "Upstairs" could
  hold the Garden, a Porch or the Kitchen and the grid "Paddock" lack the Paddock (TODO
  7); since then rooms are pinned to grids (GEN-057).
- The Camp's Field shared the Farm's ploughed soil, which Settings.md called intended; it
  is grass since (`placeFloorOfArea`).
- The footbridge was listed on the dry Paths of the Forest and the Park, and nothing
  checked its ends; it crosses water from land to land since (GEN-053).
- The Ice Rink listed the long bench, the corner bench and the fence, the Frozen Pond the
  long bench (GEN-058). The Hotel had the school pupil's desk in the Lobby, the Suite and
  the Attic.
- A Pier needed one square beside water (GEN-051); two since.
- A room could hold any number of one kind and two long objects of a kind could touch
  (GEN-056); outdoor rooms could be courtyards (GEN-054) and rooms of water two squares
  (GEN-055).
- The second drawing of the long bench (the green park bench) was shown indoors, of the
  corner bench (a teal booth) outdoors, of the hedge (in flower) in the snow; and a
  one-square object between two of its kind could repeat one's drawing (APP-UX-013).
- The service counter waited for its lying drawing in no room of the packs (TODO 182).

### The hint order round (2026-12-02; the hint agent, TODO 184 to 186)

- A walk chose the solver's steps to tell by people: every step that took a square of
  the hinted person, and of anybody a told step "rested on" (`_restsOn`: the two people
  of a relation, the person of a crossing or a group); and, for "must hold someone",
  the one latest step that took each other person's square in that line. Statements
  about company ("alone", "no other man"), "the only one" and counts rested on nobody,
  so they used squares never shown (the campaign sweep: 1296 walks in 330 cases), and
  the latest step alone left earlier ones untold (1569 walks in 455 cases). Replaced by
  exact supports, square by square (`hint_support.dart`, GEN-052).
- The marks shown for somebody else were the solver's own; now what the walk has shown.
- The walk of a wrong placement (reason (c)) first told the person's own statements
  and the taken rows and columns, which never rule that square out; now only what the
  square rests on.
- "One square for **Anna** leads to a dead end, so it is ruled out." is gone: the owner
  ruled the same day that "dead end" is never said to a player; when the walk cannot
  name what goes wrong it says "One square for **Anna** cannot work, so it is ruled
  out." "A few people can only be in as many rows or columns as there are of them, so
  nobody else can be in those lines." is said only for a group with no lines; a group is
  named: first "...can only be in **rows 4, 5 and 6**, as many as there are of them, so
  nobody else can be in those rows.", the same evening the owner's simpler "**Ben**,
  **Cora** and the **wallet** fill **rows 4, 5 and 6**, so nobody else can be there."; "...so that area holds..." became "...so the
  victim's area holds..." / "its area".
- "Wrong square." alone for a broken statement about others (APP-GAM-015, the agent's
  decision of the same morning) became "Wrong square: that breaks her statement (about
  **Cora**)."
- "The Wrong Birdsong" (problems 24 to 26): its walk no longer has the crossing step
  ("in the same row or column as column 4, row 2"); Eva's statement rules the square
  out from Cora's two marks alone.
- Lesson 2: "Every mark is a square where {C} can still be. The bar under the grid
  gives the reason. Tap the lamp again for the next reason." and "One mark is left, and
  it is green. Tap it." shortened (owner: nothing may scroll on a small phone); the
  lesson card 4 px tighter at top and bottom.

### The play round (2026-12-02; the play-screen agent)

- Area names are no longer drawn last; people, doors and windows go over the tab, and a
  long name is cut with an ellipsis instead of shrunk (APP-UX-008).
- "Incorrectly placed." and "Place on a different square that meets these criteria."
  replaced by one line, "Wrong square: <reason>" (APP-GAM-015).
- The detective list counted the find ("4 people" beside "3 cats"); every list now
  counts those who make a statement.
- Two grids each drew their own row numbers between them ("1 1"); now drawn once
  (APP-UX-010).

### The generator's misfits round (2026-12-02; the generator agent)

- The counter (with a till) stood in Kitchens, the Galley and the Pantry; ladders, park
  benches, street bins and banquet tables stood in rooms their drawings contradict; a
  Pier could stand away from the Sea (24 of 47 cases). Superseded by GEN-029 (sweep
  rulings) and GEN-051.
- For a few hours of 2026-12-02 rooms kept a stretch to reach three long kinds (a
  wardrobe and a canoe in the Hold, a surfboard in the Pool, a fallen tree in the Cave,
  the computer desk in the Christmas Workshop and the Post Office, driftwood on the Rocks,
  a boat on the Sand, and more). The owner: "Please remove all the misfits"; the rooms
  that fall short now wait for drawings (TODO 181). The Bank's bookcase went with them;
  the Kitchens' must became the corner counter or the new kitchen worktop.

### The lessons round (owner's rulings of 2026-12-02, after the emulator run)

- **A lesson ended with a "Solved" step** (eleven of them, each a card that said who,
  where and who did it, with Done), and a "tip for later" after it: two cards on top
  of each other, and the tip over "Next lesson" (L01_14, L08_13). Now the solving move
  closes the walkthrough and the tips are in the solved card. Lesson 10's "Solved" line
  ("{D} was in the Shed, another area") became the tip "Another area" (proposed copy);
  lesson 11's last step, "More in one area", became a tip.
- **The lesson card went above or below the lit places by a fixed guess** (170 pixels
  of room), and lay over them at the bottom when neither side had it; it covered the
  barrel of lesson 4 (L04_02). Now it is measured and never covers a lit place.
- **Back left a lesson without a word**; now it asks "Leave the lesson?".
- **A tap off the lit square was ignored silently**; now the lit place pulses and the
  card shakes.
- Lesson 9's "Two on a chair" named three chairs as used ("by {V} in the Lobby, by {B}
  in the Bar, by {C} in the Garden") under "two of the three chairs were used"; its next
  step said "{V} counts as a {man}", which read like a special rule. Retold as approved.
- Lesson 11's "Where {A} was" lit the two squares of row 1 it rules out as well as the
  one left.

## 2026-12-01

Newest first, by the round of the day. Quoted words are the owner's.

### Evening of 2026-12-01: the hint round (problems 24 to 29; the hint agent)

- The hint's crossing step no longer says "in one line" (1374 crossing steps in the
  packs were told so, though the squares only crossed); a statement's steps for several
  people are one step; the hint bar gains Previous and the owner's layout; a "must hold
  someone" step is told after the steps that took everyone else out of the line ("The
  Wrong Parasol" looked like a guess).

### Evening of 2026-12-01: the view round (problems 24 to 32)

- **The silent piece was its drawing in the letters view too** (a wallet, a kitten, a
  star), and `?` when it had none. Ruling (problem 32): "Viola the lost kitten should be
  depicted as "V" not as picture icon". Now a letter like everyone else in the letters
  view: its id (`V`; `?` for what is lost at Christmas). The printed books keep the
  drawing.
- **The button for one more statement was a "+"**; ruling: "please use the lightbulb
  instead of plus sign for the panels in the bottom half of the screen".
- **The object card said "Someone on one of them is on it, not beside it."** Replaced by
  the owner's words for the bed, with each object's name.

- **A placed piece had a badge for right too**: a white tick on green at its lower
  right (APP-GAM-015, morning). Ruling: "We should not show the green ticks on the
  characters placed". The tick went; the cross on a wrong piece stayed (the agent's
  decision, APP-ACC-001; TODO 167).
- **A head stood in a disc**: a cream disc inside a ring, thin and dark while waiting,
  thick green or red once placed, gold for the silent piece; a thing to find on a faint
  tint of the person's colour. Ruling (problem 31): the whole face, no disc, no circle,
  no white ground; right and wrong as "Outline hugging the face". Now APP-UX-014: the
  ring of each meaning became an edge of the drawing's shape.
- **A letter's disc on a card was of the person's colour**, and the letter was placed by
  its text box, which in Geist Pixel puts capitals high; the disc stood 0.06 of a square
  below the middle of its square (problem 30). Now: black on the cards, the ink centred,
  the disc in the middle.
- **The game's crosses were red** (`0xCCB3261E` with a pale edge). Ruling: "The x on the
  map should be black, in the same colour as the border in case we change border
  colours". Now `boardInk`, the one colour of walls, tabs and crosses.
- **The numbers round the grid were placed by their text box**, at 0.46 of the margin
  from the outer edge above and 0.5 below; Tiny5 draws its digits high in the box and
  the wall reaches half its width into the margin, so the numbers under the grid nearly
  touched its border (problem 24). Now their ink is the same distance from the border
  on all four sides (APP-UX-010).
- **The solved card had "Next case" (or "Generate another") and "Back to the list"**
  side by side. Ruling (problem 31): one button across the card; the back arrow of the
  bar leaves.
- **Sound played on the ringtone stream on Android** (`respectSilence: true`, meant for
  the iPhone's silent switch), so a phone on vibrate muted every effect; and in the
  low-latency mode, a pool of four players given a new file on each play, which drops a
  first play while the file loads; errors were swallowed. Now the media stream on
  Android, ambient on iOS, one player per effect, failures logged in debug (APP-UX-011).

### Late on 2026-12-01: ticks among the placed, two drawings of a kind

- **GEN-036 said a statement waits for everyone it depends on** ("A statement is open
  while its speaker is not placed and while it depends on someone not yet placed ...
  statements that count people wait until everyone is placed"), and the explorer's P6
  said "A tick or a cross on a part-filled board is final: no way of placing the others
  changes it". So "She was the only person who was beside a chair." stayed an empty ring
  with Cora placed (input/problem22.jpeg). Ruling: "Tick this kind of checks considering
  only the characters placed on the grid. A tick can turn into a cross later". A tick of
  a statement about everybody else is no longer final; crosses still are. The victim's
  line followed: it was open until the board was full unless two shared the area; now it
  is ticked with one companion.
- **The variant of a long object was a hash** of the case's id and its first square
  (`variantPick`, morning of 2026-12-01), so two beds side by side had the same drawing
  about half the time, and one-square objects had one drawing. Ruling: "when having
  multiple objects of the same kind in the same room, it is preferred to use both
  variants" and "two objects of the same kind side by side ... drawn in different
  variants so they read as two things". `variantsOf` replaces it (APP-UX-013).
- **`tool/plant_bugs.py` planted "a tick before everyone it depends on is placed"** and
  "counting statements ticked early": the first is now the rule for most forms. Replaced
  by two bugs of the new rule.

### Late on 2026-12-01: the owner's rulings by multiple choice

- **APP-L10N-002 said a language is offered only after a fluent reader has reviewed
  it** ("Another language is offered only when every template, name and UI string in
  it is complete and reviewed by a fluent reader"; criterion "A language is offered
  only after a fluent reader has reviewed it"). The build of that evening offered six
  unreviewed drafts. Ruling "Keep them on the menu": they stay as drafts while the
  owner tests; the review is required before a release, not before the menu.
- **The Christmas cast's names in other languages were an open choice** (TODO 143:
  English names, translated shown names, or letters per language). Ruling "Keep English
  names (for now)": as built; to be asked again after the native review.
- **APP-UX-007 asked for a tick that is the player's own mark and is saved** ("lets the
  player tick a clue as used"; criterion "Ticking a clue is the player's own mark and is
  saved"). GEN-036 (2026-11-25) made the mark follow the placements, and the file was
  Partial with the contradiction named. Ruling "Automatic ticks": APP-UX-007 is retired;
  the marks stay the game's (GEN-036).
- **Start again cleared the board at once, without asking** (2026-11-25 to 2026-12-01),
  though APP-GAM-005 asked for a confirmation. Ruling "Ask first": "Clear the board?"
  with "Clear" and "Cancel".
- **APP-GAM-002 asked for a submit step** ("When everyone is placed the player can
  submit"; criterion "Submit is enabled only when everyone is placed"). The draft never
  had one: the check ran on the last placement. Ruling "No submit": the automatic check
  is the requirement; the submit step is retired.
- **APP-GAM-009 asked for cases to open in order** ("A case opens when the one before
  it in its pack is solved; the first case of every pack in the easy tier is open from
  the start"; "Order gives a learning curve"; criterion "The unlock rule is shown to
  the player"). Every case had been open since 2026-11-25. Ruling "All open": any order;
  the purchase alone decides what is free.
- **Polish kept "pan/pani" and "postać" at Christmas against the ruling of friend, boy
  and girl** (TODO 145, open for the native reader). Ruling "Accept": they stay.
- **A case made on request ended with "Back to the list" only** (a pack of one has no
  next case). The owner asked for "Generate another" beside it.

### Night of 2026-12-01: the diving board (problem 33)

- Until then a diving board could lie anywhere in the pool and was always drawn
  plate-first (left or top); 10 of 17 boards in the packs had no end on the edge or both,
  5 were drawn the wrong way round. GEN-050 now keeps the plate on the pool's edge.

### Late on 2026-12-01: problems 20 to 23

- Until then the counter (drawn as a kitchen counter) stood in the Bank, Shop, Gift Shop,
  Mail Room, Post Office and Market, and the shelf (drawn as a pantry shelf) in 16
  non-food rooms including the Library and the Halls. The Bank had to show a counter
  (GEN-048), and 66 rooms had a must set (now 65).
- The packs could say "beside a hay bale" of someone on a hay bale, true only through a
  second bale standing next to it (input/problem20); 43 such statements shipped in 40
  cases. GEN-049 forbids them.
- A statement about other people stayed open until everyone it depends on was placed
  (GEN-036 as of 2026-11-25); it is now judged on the people placed (owner, 2026-12-01).

### Late on 2026-12-01: the store listing rewritten

- The store listing's full description (draft 1, 2026-11-24) promised "Columns have
  letters and rows have numbers, so 'column C' is column C", "Tap any clue to see exactly
  which squares it allows", notes for each suspect, and undo that keeps notes. None of
  that matched the game: columns are numbered, and the clue preview, notes and undo are
  not built. At the owner's request it was rewritten as draft 2 to describe the game as
  built (docs/marketing/StoreListing_Draft.md); the screenshot plan follows it.

### The night of 2026-12-01 (the shared wording layer after the translations; the screens in pixel art)

- **(Night.) Everything round the board was stock Material** (APP-UX-012): a pink-tinted
  bar from the seed colour, Material tabs and cards with rounded corners, filled
  buttons, Material icons, a plain pale background, a solved card that was a tinted
  card with a title. Since the sixth round the screens are drawn with the game's own
  pixel art on paper; the Material drawing remains only as the fallback when a file is
  missing. The "+" and the close buttons of the hint and the notices were 40 px
  (compact density); they are 48. The notices took at most 30% of the height; a
  solved case's take 42%, as the framed card with its stamp did not fit in a long
  language.

- **(Night.) Every story counted "people", "men" and "women".** The owner ruled that the
  cats are cats, males and females and the Christmas cast friends, boys and girls, in
  every language: "a penguin is no woman". The English copy changed with it (approved).
  French had said "homme/femme/personne" at Christmas and Polish "kocur/kotka" for the
  cats and "Żaden kot" in the rule against touching; Polish counted every piece of a case
  in the list ("5 pionków").
- **(Night.) A room had one name in every place.** "Cabin" was one word for a forest hut
  and a ship's cabin, "Hall" for the hall of a home and of a museum; the translators
  wrote compromises ("Cabane", "Caseta", "Alojamento", "Dormitor", "Kwatera"). Since that
  night a language may name a room per place.
- **(Night.) Translators shortened words to fit the buttons** ("Fim", "Al final"). The
  buttons wrap now and the words are whole.
- **(Night.) `letterSpot` was kept for the books**; it was used by nothing (the books are
  drawn in Python) and is gone. **`drawnLostThings` was 9** while the toy drum was
  already drawn; it is 10.

- **(Docs audit.)** Architecture.md said that only English (UK) and English (US) were
  built and that `wording.dart` held `describeHint` and the "How to play" words; by that
  night all eight languages were written and offered, `describeHint` was removed, and
  every sentence lived in `lib/engine/lang/`. Levels.md and Techniques.md named squares
  with lettered columns (B2, D4, C4) in worked examples and proposed hints; they were
  renamed to "column 2, row 2" (APP-GAM-014). Techniques.md placed `Tier` in
  `lib/gen/gen_config.dart` (it moved to `lib/engine/tier.dart` on 2026-11-25) and left
  out the Very hard tier. CLAUDE.md's "State" said the screens' art was not switched in
  (TODO 139, closed that night) and that the books had not been made again since
  2026-11-27 (they were made again on 2026-12-01); TODO items 44, 45, 115 said the six
  languages were not built.

- **(Night.) The Christmas cast wore drawn-in hats.** From the afternoon until late
  that night the Christmas heads were cut from the whole figures, and five had a hat
  drawn in (Santa's cap, the caps of Tinsel and Juniper, Frosty's top hat, Noel's tall
  hat). The game cannot take a drawn hat off, so those five wore a hat in every case
  (`CastMember.wears`; "Santa (hat)" even in an Easy case), and a statement about hats
  counted them. The reindeer had no head and were lettered discs. The bare cast
  (`heads_christmas_2`, TODO 121) was cut late that night: `wears` was emptied and the
  Christmas pack made again.
- **(Night.) Drawings that came last.** Until that night the toy drum showed as a dark
  disc with "?" and `drawnLostThings` was 9; every victim had one head of its folder
  (`people_heads/victim.png`, `cats_heads/victim.png`) until `heads_victims` and
  `heads_mice`; the she-cats wore a pink bow until `heads_cats_3/4`; the overlays were
  two hats, three glasses and one scarf; the 27 long and cornered objects of the
  evening were plain boxes on their glossary cards.
- **(Evening, for a few hours.) Christmas counted the cast as men and women** ("She had
  exactly 2 other women in her area"), and the translators' guide kept "person", "man"
  and "woman" for the cats, until the owner's ruling: person/man/woman,
  cat/male/female, friend/boy/girl, in every language.
- **(Night.) Mode entries inside a case.** Choosing Christmas inside an everyday case told
  it as the detective story, and another mode inside a Christmas case changed only the
  list; a lesson's menu had no mode entries. The entries that cannot apply are greyed
  now (owner, 2026-12-01).
- **(Night.) The zoom's "Show the whole grid" button** was a small round button in the
  top left corner of the enlarged grid; once the margin became narrow (APP-UX-010) it
  lay over the first square. It is in the case's bar.
- **(Docs audit.) Art.md, Sound.md and Settings.md described the morning.** Art.md's
  "State" said twelve images were asked for and not drawn, with prompts in
  `output/prompts/new_2026-12-01.txt`, and the `places_*` sheets owed; its sections
  12.8 and 12.9 listed 23 and 12 images "still awaited"; 12.10 said the `ui/` folder was
  not listed in `pubspec.yaml` nor used. All was drawn, cut and in the game by the night
  (`objects_long_24` superseded). Art.md section 5 described the letter on the pawn
  (`letterSpot`, `letterSpotRadius` 0.19 in `lib/widgets/art.dart`, a spot of the
  person's colour below the chin), used last by the books and removed that day. Its
  floor table named "Room 1" and "Room 2" (the hotel's Suite and Attic) and put the
  Dunes on meadow (sand in `lib/data/floors.dart`). Sound.md said no code played a
  sound; the plumbing was built that day, with WAV (an iPhone plays no Ogg). Settings.md
  said the nine room-audit objects, the fence and hedge corners and 28 objects of
  several squares had no drawing, and that the waiting places needed three images.
- **(Docs audit.)** Books.md said the game's sentences were English code in
  `lib/engine/wording.dart` and that only English UK and US existed; an earlier run of the
  books had the cat book say "the only person" of a cat (the final run counts cats).

### The fifth round of 2026-12-01 (the magnifying glass, sound)

- **The game was silent** and had no setting for sound. It has twenty-seven named
  effects, a "Sound" switch and a player; the files are the owner's to make
  (APP-UX-011).
- **The button that shows the whole grid lay inside the grids' room**, top left, where
  the wide margin of the lettered grid kept a corner free. With the narrow margin it
  covered the first square; it is in the bar of the case while the grid is enlarged.
- **"Step n of m", Next and Close stood in a row** in the bar of a hint; they are a
  Wrap now, with "Last step" for a long hint, so that nothing runs out of the card.
- **A solved board stood still.** The last piece pulses slowly for about a minute
  (APP-GAM-016).

### The night of 2026-12-01: rooms that show their thing

Written by the app agent from the generator agent's note
(`output/progress/round3_gen_2026-12-01.md`).

- **A room only listed what may stand in it** (GEN-029), so a Playground could come out
  as two benches, a Bedroom without a bed, and the Pines with a berry bush and no pine.
  The owner: "If it's called 'Pines' then it should be a pine tree." Since that night a
  room named after a thing shows at least one of it (GEN-048), and the packs were made
  again.
- **One object name had one shape** (GEN-046 as first written): a fence was three squares
  in a line. A fence may now turn a corner and a hedge covers two squares or three.
- **The hotel had "Room 1" and "Room 2"**: they are "Suite" and "Attic".
- **The Christmas cast had hats and scarves drawn into their heads**
  (`CastMember.wears`, "an interim"): the cast is cut bare and every look is laid on.
- **The object card said "Someone on one of them is on it, not beside it." of every long
  object**, a fence included, which nobody can be on; and gave one number of squares.
- **A series of drawings of a look ended at the first missing number**: `hat_04` was
  never used while `hat_03` was not drawn.
- **The packs of the evening** are gone with their ids' contents: ticks saved on a phone
  point at other cases.

### Earlier that night (the owner's fourth round: fonts, numbers, right and wrong, hints on the grid)

After the owner played the afternoon's build and sent `input/problem12` to `problem19`.
Quoted words are the owner's. The requirements are APP-UX-009, APP-UX-010, APP-GAM-014,
APP-GAM-015 and APP-GAM-006.

- **The hint was a page of its own** (2026-11-29; `lib/screens/hint_screen.dart`,
  `hintStory`, `HintStory`, `HintPanel`): "Look at Cora", then one card per step, each a
  sentence over a small plain map with green squares, red crosses, rings, ghosts and
  arrows, and the last step covered until "Show the square", which then said "Cora was on
  B3". It is gone. The hint is told on the game's own grid, as marks that are taken away
  one reason at a time: "the hint should progressively show on the map [...] the
  remaining places where that character can be, by gradually removing from the available
  options, using respective justifications"; "we should simply show the grid around the
  boat, with letters 'C'". Nothing shows the square by a button: the last mark turns
  green and the player taps it ([features/Hints.md](features/Hints.md)).
- **A hint about a wrong placement said only "Cora was not on B3."** It says why (a
  statement of theirs, a row or column that is taken, or the steps that rule the square
  out) and then "Take Cora off this square and place her elsewhere": "we should tell in
  the hint why the character is wrongly placed".
- **Columns were lettered** (A from the left) and a square was written "B3"; a statement
  said "in column B". Columns are numbered like rows, a square is "column 2, row 3"
  (`Wording.square`) and a statement says "in column 2": "let's use numbers instead of
  letters for columns". `colLabel` and `CaseDef.cellLabel` still give "B" and "B3", as a
  notation of the tools, of error messages and of the keys of lesson steps that no player
  reads. APP-UX-001 is superseded in that part by APP-UX-010.
- **The grid had a margin of 0.6 of a square on the left and on the top**, with a large
  bold letter over each column and a number beside each row. It has a margin of about a
  fifth of a square (0.22, never under 10 logical pixels) on all four sides with small
  numbers in Tiny5, and none at all when "Grid numbers" is off in the menu: "small
  numbers all around the grid, closer to the grid so they don't use up too much space".
  The grid widget was an `AspectRatio`; it sizes itself from `GridGeometry` now.
- **The menu had a "Font" entry** (the afternoon of 2026-12-01): "Device default",
  "Jersey 15" or "VT323", saved as `Progress.font`, with `themeFor(family)` and
  `deviceFont`. It lasted some hours: "please let's remove the font configuration. The
  font should be fixed." Text is VT323, bold is Jersey 15 at normal weight, letters on the
  grid are Geist Pixel, area names and grid numbers Tiny5. A font saved by that build is
  not read. The letters painted on the grid were named "Roboto"; only the maps of the
  printed books still are (`paperFace`).
- **Bold was a weight** (`FontWeight.bold` in `ClueText`, in the painters and on the
  "Incorrectly placed." line). Neither pixel face has a bold weight; bold is the other
  face, made in one place (`boldOf`, `lib/theme/faces.dart`). The example statement under
  a glossary picture was italic; it is upright, because a slant laid on a pixel face by
  the engine is hard to read (the agent's choice).
- **On the grid a head had a thin dark ring, a shared head a ring of the person's colour,
  the silent piece a gold ring, and a lettered disc the person's colour.** Once placed, a
  piece is green or red, disc or ring, with a white outline and a tick or cross badge:
  "if a character is correctly placed, it should be shown using green background. If
  however it's incorrectly placed it should be shown using red background". The dark ring,
  the person's colour and the gold ring are seen only while a piece waits, that is on the
  card of somebody not placed (and in the books). The card of somebody placed shows the
  same green or red (the agent's choice; APP-GAM-015).
- **Two people in one row or column each got a red ring on the grid.** No ring marks a
  clash any more: one of the two is wrong and is red already, and a green piece inside a
  red ring said two things at once (the agent's decision). `CaseSession.conflicts` remains
  in the engine.
- **After any placement the next waiting person was selected and the list scrolled to
  their card.** After a wrong placement the selection stays on that person and nothing
  scrolls: "we shouldn't scroll automatically to the next available square". After a
  right one, as before.
- **Everybody placed crossed out their row and column.** Only people on their own square
  do: a wrong piece crossed out squares that are in fact free (the agent's decision; it
  gives nothing away that the red piece has not).
- **Members of `Wording` removed:** `hint`, `hintStart`, `wrong`, `hintTitle`,
  `hintLegend`, `hintShowSquare`, `hintStepLabel` (the hint page), `fontLabel`,
  `fontDeviceLabel` (the font choice); with them `describeHint`, `describeHintStart`,
  `describeWrong` of `wording.dart` and `WordingBase.squareLabel`. New ones are listed in
  [process/AddingALanguage.md](process/AddingALanguage.md).
- **`GridPicture` could draw ghosts, a lit line, arrows and rings** for the hint page.
  It draws the glossary's pictures only and lost those.
- **Lesson texts named squares as "D3" and columns by letter**, lesson 2's lamp opened the
  hint page ("Tap the square the hint named."), and lesson 4 showed "a red ring". The
  texts name a square through `{sq:D3}` or, more often, speak of "the lit square"; lesson
  2 walks the hint on the grid; lesson 4 says the piece turns red.
- **`Art` took the drawings of a look as `hat_01`, `hat_02`... up to the first number
  missing.** A sheet came back with gaps (hats 01, 02, 04); the series is the files that
  exist.

### The late evening of 2026-12-01 (the owner's third round of rulings)

The owner looked at the art that came back that day and ruled the modes alike. What the
afternoon's entries below say about Christmas held for some hours.

- **An everyday case had hats and glasses, a Christmas case glasses and scarves**
  (`looksOf`). The three looks are the same in every mode: "Hat, glasses and scarf in
  every mode" (`allLooks`).
- **No Christmas statement counted men or women** (since 2026-11-26: "odd for a penguin
  or a snowman"). They do now, by each character's "he" or "she": "Own pack, same
  mechanics". What is lost is a thing and is counted by no such statement (GEN-042).
- **The Christmas cast was eight and the pack had five levels, 500 cases, and no Very
  hard** (a grid of side n needs n - 1 of the cast). Four reindeer joined, Dasher, Comet,
  Blitzen and Vixen: twelve, six levels, 600 cases.
- **A reindeer could be lost**; it was the first of the ten things. A toy drum took its
  place ("Replace it"), at the end of the list. `lost_reindeer.png` stays on disk,
  unused. There were fifty title adjectives; there are sixty.
- **Mrs Claus always had glasses, Frosty and Pebble always a scarf** (`CastMember.wears`,
  the afternoon's rule), because the whole figures show them so. The heads cut that
  evening show neither; they show the hats of Santa, Tinsel, Juniper, Frosty and Noel,
  and those five now always have a hat, until the bare cast is drawn.
- **The lessons and the books lost only the first four things** (`firstLostThings`),
  the ones with drawings. Nine are drawn now (`drawnLostThings`); only the toy drum is
  kept out.
- **A head was cut out of the upper part of the whole figure of a person's look**, so two
  people of a case could share one, and its ring had the person's colour to tell them
  apart; the victim's head was cut from the lying figure and turned upright; each of the
  eight Christmas heads had its own place for the looks (`_faceOf`). Every person, cat
  and character has a head file of their own on one chart (`docs/Art.md` section 12),
  used whole, with a thin dark ring. The cut-out is only what the game falls back to
  without a head file, and at Christmas it falls back to the letter.
- **The victim was told by a black ring and its lilac head.** The owner: "the victim
  should not be the purple dude, just use a regular person". The silent piece has a gold
  ring in every mode and both views (the agent's choice, TODO 122).
- **A look was one drawing per kind and group** (`overlays/people_hat`,
  `cats_glasses`, `christmas_scarf`), and a cat's hat had a wider crown. A look is one
  of a numbered series shared by all (`hat_01`, `hat_02`, ...), chosen by the person's
  letter. The files under the older names are still in `assets/art/overlays/` and the
  game no longer reads them.
- **A long object was one drawing, lying left to right, turned by the game** for an
  object that stands, and a corner piece was turned to its place. The game now looks for
  a drawing of its own for each way an object lies, in one of two variants (`Art.long`),
  and turns the first drawing only where that is missing, which today is every standing
  object and three of the four ways of a corner piece.
- **The tile floor was drawn three times smaller** (`denseFloors`), a stopgap for tiles
  as large as a square of the game. It came back with small tiles; the set is empty.
- **An area was furnished with any two kinds of its list.** With three or more long
  objects in every area that made half of all objects long: one long kind and one
  one-square kind now, more in large areas (GEN-046).
- **Nine long and cornered objects, each in a few areas.** Forty-five, at least three
  in every area; twenty-seven of them have no drawing yet.
- **A kind of object had a one-letter code.** Four places have more than twenty-six
  kinds and use digits too.
- **The menu ended with "Glossary".** It has "Font" (the device's own, Jersey 15, VT323)
  and "Licences" since that evening, and the names of the areas on the grid are set in
  Tiny5. TODO 79 ("No special font for now", owner, 2026-11-25) is thereby overtaken.
- **`themeFor` enlarged the text of a pixel font by scaling the sizes of a bare
  `ThemeData`**, which has none: a debug build failed an assertion and a release build
  enlarged nothing. Found by the first test of the font choice, the same evening, and
  mended: the sizes come from the theme's typography.

What `docs/Art.md` section 12 said on the morning of 2026-12-01 and no longer holds
(moved here from its section 12.7, as its author asked):

- The victim had one head for all four name pairs: upright, pale lilac, bald, eyes
  closed. Replaced the same evening by eight ordinary people (12.1).
- Every she-cat wore a pink bow under her chin and no tom-cat wore anything; that was
  how a she-cat was told. Replaced by faces, because the scarf lies where the bow was
  (12.1). The mouse was one head, on `heads_cats_2`.
- The Christmas heads kept their own hats, and so there was no hat for Christmas: its
  looks were glasses and scarf, and the scarf was Christmas only. Replaced by all three
  looks in every telling and a bare cast of twelve (12.1, 12.2).
- The pieces were six, one per kind and group: `people_hat`, `cats_hat` (a wider crown,
  to hide two ears), `people_glasses`, `cats_glasses`, `christmas_glasses`,
  `christmas_scarf`. Now numbered series shared by all (12.2).
- The chart: eye line y 0.55, eyes 0.13 from the centre, face a circle 0.60 across
  round (0.50, 0.58), glasses 0.46 wide with lenses of 0.20, hat brim on y 0.30 and 0.70
  wide with its top at 0.08, scarf from y 0.82 to 0.96 and 0.60 wide.
- Heads and pieces were to be DRAWN at the chart's places and the cutter kept each where
  it was in its cell (`cell_tile`: the whole cell became the tile; white inside a lens
  was cleared). What was off was to go into a table of offsets per head in
  `lib/widgets/art.dart`. Replaced by moving everything onto the chart at cut time; no
  such table is needed (12.2).
- An object of several squares was one drawing, lying left to right, turned by the game
  for the other direction (12.6).

### The evening of 2026-12-01 (the wording layer)

- **"Nothing of either plan is built"** (the entry above) was true until the evening:
  the Language entry and the wording layer are built, in English (UK) and (US).
- **German is no longer planned.** Reason: the owner's list of 2026-12-01, which names
  eight languages and not German. The German column of the brief of 2026-11-27 is not
  used; the books asked for in German (TODO 102) wait for the owner's word.
- **The links of a statement were found by regular expressions** (`linkClue`,
  `linkObjects`, and a `bold:` and a `plain:` pattern on each glossary term, until
  2026-12-01). They searched the English sentence for the term's words, which no other
  language could use. The wording now marks its own words (`[[term|words]]`,
  `lib/engine/lang/marks.dart`). For English the links are the same ones, word for
  word (compared on every statement of every shipped case).
- **`lib/engine/wording.dart` held the English sentences** (until 2026-12-01). They are
  in `lib/engine/lang/en/`; `wording.dart` forwards to the wording in use. `Mode`,
  `Find` and `findOf` moved to `lib/engine/story.dart`.
- **The glossary's titles and explanations were fields of `Term`**; they are the
  wording's (`termTitle`, `termText`).
- **A screen wrote some of its own words** ("Case solved", "Next case", "Skip",
  "Hint", "Start again", the traits in a card's title, "5 people"). All are members of
  `Wording` now.
- **The title adjectives were private to the generator** (`_adjectives`,
  `_christmasAdjectives` in `gen_scene.dart`). They are `titleAdjectives` and
  `christmasTitleAdjectives` in `lib/data/title_words.dart`, in the same order.
- **One brief for all languages** (2026-11-27), brought up to date by hand: replaced by
  a prompt per language written by `tool/write_review.dart` from what the game says.
- **The engine was one flat folder** and the architecture test allowed it only files
  beside each other. It has `lang/` and its folders; the test follows a relative import
  and requires it to stay under `lib/engine/`.

### The afternoon of 2026-12-01 (the owner's second round of rulings)

- **Expert held 36 cases and Very hard 60.** Each holds 100: 600 everyday cases in six
  tiers. (TODO 65 asked whether expert should hold a hundred; the owner said yes.)
- **The Christmas pack held 100 cases on four levels (24, 28, 28, 20) and had no
  Expert**, "whose shapes need hats, glasses or a liar". It holds 500 on five levels of a
  hundred, each with the shapes of the everyday level of its name, liar and no-touch
  cases included. Still no Very hard: the cast is eight.
- **Four things could be lost and twenty-five adjectives named the cases.** Ten things
  and fifty adjectives: 500 different titles.
- **No Christmas statement spoke of a look** (GEN-042 of 2026-11-26: "no statement
  counts men, women, hats or glasses", and `GenConfig` refused traits with a lost
  thing). The cast now wear glasses and scarves and the Hard and Expert levels tell of
  them. Men, women and hats are still never counted there.
- **Every statement read each square on its own**, so someone on one square of a tractor
  was "beside a tractor", "saw" it and had it "in his row" (rule 3 of
  `docs/GameRules.md`, rewritten that very morning to say so; the object card said "Each
  square counts on its own."). The owner met such a case and found it contradictory. The
  object someone is on is not beside them (GEN-047), and all seven packs were made again
  because cases that rested on the old reading no longer parsed.
- **A liar could say "beside a sofa" while on that sofa** (one expert case after
  GEN-047): false only by the new rule. No lie is drawn about the kind of object the liar
  is on.
- **The card of anyone placed was greyed.** The card of someone on a wrong square is not
  greyed and ends "Incorrectly placed." (owner). Until then nothing said a placement was
  wrong before the last person was placed.
- **Every head had a thick ring of the person's colour.** A head that is one person's own
  has a thin dark ring; only a head several people share keeps the coloured one.
- **The victim's head lay on its side**, cut as it is drawn. It is turned upright.
- **A lettered disc showed no hat and no glasses**: in the letters view of that morning a
  look could be read only in the card's title. A disc carries small marks.
- **A head was looked up by the look of its figure** (`people_heads/woman_hat`). Each
  person is to have a head of their own, drawn bare, by name (`people_heads/anna`), each
  cat one of twelve by the person's letter, and the game lays the looks on.
- **The phone waited on one seed for a Very hard case however long it took**, and a test
  that drew such seeds ran for over forty minutes. A seed is given up after 30 seconds.
- **`christmasTiers` was worked out from the plan and `randomChristmasConfig` drew only a
  grid side.** The levels are a list, and a random Christmas case takes a shape of its
  level like an everyday one.

### The morning of 2026-12-01 (after the owner played the build of 2026-11-30)

- **The random-case button was the last row of each list**, reached by scrolling past a
  hundred cases, and was missing on the Tutorial tab and on Very hard. It is pinned under
  every tab in every mode: "it should always be seen in the bottom row". On the Tutorial
  tab it makes a Very easy case.
- **The phone made no random Very hard case** (`RandomCases.canMake`), because one takes
  up to two minutes on a desktop. It makes one now, says that it can take a few minutes
  and offers "Cancel". The time on a phone has not been measured.
- **The menu was on the case list only, and held "How to play" and "What the words
  mean".** It is one menu on the list and in a case. "How to play" is gone from the app:
  the menu "should not contain the How to play", and the Tutorial tab teaches the game.
  The function `howToPlay` remains for the printed books. "What the words mean" is called
  "Glossary" in the app; the books keep both headings.
- **A pawn carried its letter on a spot on its chest, over a faint disc** (APP-UX-008 of
  2026-11-26, itself the fix for a badge in the corner). "Showing both is hard to read":
  a person is now a head in a ring of their colour, or a disc with their letter, as
  chosen in the menu. `letterSpot` and the rules of `docs/Art.md` section 5 about the
  letter on the pawn were then kept for the printed books; `letterSpot` was removed
  that night (see the night's first section).
- **The whole figure of a person stood on a square.** The screen shows the head. That
  morning it was cut out of the whole figure; the head sheets arrived that evening.
- **A floor was always drawn once per square.** The white and blue tile floor has one
  tile per square, so "the square white-blue tiles are too big and make me confuse the
  game tiles with the kitchen tiles". The tile floor is drawn three by three per square
  until a floor with small tiles replaces it (that floor arrived the same evening,
  TODO 111).
- **The glossary had 27 terms and explained no "in".** It has 28.
- **Only words with a written term were links in a statement; an object's name was plain
  bold.** Object words open a card of the object ("just like the other keywords"). Area
  names and people's names stay plain bold.
- **"The guide to a case's objects is not in the game"** (`features/Glossary.md`,
  APP-UX-004). Objects have cards and a list on the Glossary page since today; a guide to
  the objects of the open case is still not built.
- **The snowman was called Frost.** He is Frosty. The Christmas title adjective "Frosty"
  became "Icy" so that no title reads as his (the agent's proposal, not yet approved).
- **An area could hold two fireplaces**, or two of any object; seven Christmas cases had
  two. "It rarely is the case when there are multiple such objects in the same room": a
  landmark stands once in an area (GEN-045).
- **An object covered one square, or two if it was a bed, a car, a sofa or a boat, and
  only objects a person can be on were wide.** Objects now also cover three squares in a
  line or round a corner, and blocking ones can be long too (GEN-046), "for more
  variety".
- **A wide object that found no room was put on one square**, and drawn whole on half its
  size (TODO 69). The generator now draws another kind there, and `checkShipped` refuses
  an object that has not its shape.
- **The instance mark of a square was "for drawing only".** The check of a shipped case
  reads it too, and the parser refuses an object of more than three squares. The format
  itself did not change.
- **Every case of the packs of 2026-11-29 is gone**: all seven packs were made again
  under GEN-045 and GEN-046, so ticks saved on a phone point at other cases.
- **The languages were to be English, French, German, Spanish and Romanian**
  (2026-11-27), with one review brief for all. The owner's list of 2026-12-01 replaces
  it: English (UK), English (US), French, Polish, Portuguese (Brazil), Portuguese
  (Portugal), Romanian and Spanish, chosen in a "Language" entry of the menu, with a
  review prompt per language. German leaves the plan; its first drafts in the brief of
  2026-11-27 are not used. Nothing of either plan was built that morning (all eight
  were written by the night)
  ([features/Translation.md](features/Translation.md)).
- **Christmas cases showed lettered discs and labelled tiles** (`features/Modes.md` and
  MT-17.6 still said so). That was true only on the morning of 2026-11-26; the Christmas
  art has been in the game since that evening. Corrected today.

## 2026-11-29 — after the owner played normal-001 and a beach case

- **A case could be told almost wholly by other people's rows and columns.** "In a row
  above" and "exactly N rows above" counted as two clue families, so five such statements
  in six passed the variety gate. They are one kind now and at most a third of a case
  (GEN-025). Every pack was made again; no case is the one it was.
- **A door could stand between any two areas**, so there were doors between the Rocks and
  the Sea. A door needs an indoor area on one side and never opens onto water (GEN-044).
- **The hint was a card of sentences on the case screen, in two taps.** It is a page of
  pictured steps (`docs/features/Hints.md`). The card remained inside a lesson's
  walkthrough until 2026-11-30, when lesson 2 was rewritten ("Stuck? Tap the lamp for
  hints.") and the card was removed.

## 2026-11-26 — after the first build with art

- **Cat mode was a missing kitten that one cat was hiding.** It is cats finding a hidden
  mouse; the cat "found" it (owner).
- **A pawn's letter was on a badge in the corner of its square**, over a strong disc of
  the person's colour. The letter is on the pawn's chest and the disc is a faint tint.
- **Area names were painted before the people**, so a pawn could cover one. They are
  painted last.
- **The victim stood under three stars.** It lies on the floor, no stars.
- **Floors could be any tone.** Every floor is light (mean brightness 115 or more); the
  first forest floor, soil, metal and carpet were too dark.
- **There were two modes on one set of cases.** Christmas mode adds a pack of its own.
- **Every shipped victim had the letter V** (GEN-030). In a Christmas case what is lost
  has the letter `?` (GEN-042).

## 2026-11-25 — the audit

- **Area names were grey text straight on the floor**, hard to read over a colour. They
  are white on a tab in the colour of the wall, hanging from the wall (owner, with a
  sketch).
- **The case screen decided what a tap meant and who was next.** That is in
  `CaseSession` now.
- **A tap on an empty square after the case was solved moved the last person and
  un-solved the board.** A solved board no longer changes.
- **The grid was sized from its width only**, so on a phone on its side or a short
  window its bottom rows were cut off and could not be tapped.
- **A hint in a liar case quoted the false statement as "Ben said: ...".** It now names
  it as the false one.
- **A hint took its square from the stored answer.** It takes it from the solver.
- **On two grids a hint said "A4" and "Row 4"** though both grids have them.
- **Liar cases had extra statements.** A true one beside the lie named the liar.
- **The random-case button could spin for ever** (an error, or a tier that yields
  nothing) and was not checked like a shipped case.
- **Clues carried a `scope` nothing read.** Removed.
- **`generateCase` caught a case its own writer could not read back and drew again.**
  That would hide a fault in the writer; it is no longer caught.

## 2026-11-25 — after the second play on a phone

- **The game was going to have ads** (a banner and a rewarded video for hint coins, the
  "4 Pics 1 Word" model). Owner ruling: no ads. The plan is a free tutorial and easy pack
  and one purchase for the rest ([strategy/Monetisation.md](strategy/Monetisation.md)).
  The ad design and its requirements are retired, not deleted: APP-ADS-001 to 004,
  APP-PRV-001 (consent before the ad SDK) and APP-GAM-007 (hint coins) are retired and
  APP-PAY-001 to 003 replace them. Hints are free.
- **"No purchase ever locks a case"** (APP-GAM-009, STRAT-VAL-002) no longer holds: the
  packs beyond the free ones are to be unlocked by the one purchase. Still true: no
  timers, energy or keys.
- **Risk R10 (ads) is retired**; R13 (a paid unlock converts few players) and R14 (billing
  mistakes) were added to the risk analysis.
- **The app never imported the generator.** It does now, through one service, to make a
  case on request. The reason for the old rule was that the generator is a build tool;
  the owner asked for a "generate random" button and the generator is fast enough.
- **Titles came from one list for every place** ("The Muddy Matchbox" on a train). Each
  setting now has its own words (GEN-033).
- **Scenes used to keep every door and window drawn**, used or not. Unused ones are removed
  (GEN-034); tutorial and easy cases have none.
- **A lamp blocked squares on the Train.** It is a suitcase now.
- **Placing on an occupied square used to replace the person there.** Now a tap on a
  placed person only lifts them.
- **The hint listed every step**, including the person's own statement, and could not be
  closed. It now names the person, adds only steps that cannot be read off the grid, and
  has a close button.
- **The Christmas pack was one list of 48 cases with no random case** (2026-11-26,
  morning). The owner asked the same day for the levels of the other modes: now 100 cases
  under four tabs, ids `christmas-<level>-NNN`; the ticks of the first 48 are not carried
  over (they were a day old).
- **Every detective case was a murder and every cat case a mouse.** Since 2026-11-26 a
  case takes its turn through four finds per mode (GEN-043). The Christmas hint line read
  "so that area holds exactly two"; it now reads "holds the star and exactly one of them".
- **Packs held 6, 48, 48, 48 and 36 cases.** Now 100, 100, 100, 100 and 36. Every case of
  the second build is gone again: all packs were regenerated.
- **Progress was lost when the app closed.** It is saved on the device.
- **The area legend was the only place area names appeared.** They are on the grid now;
  the legend is gone.

## 2026-11-24 — after the first play on a phone

- **Objects used to be placed by "inside" or "outside" only**, so boats stood in the
  Pines and on the Path. Each area now lists its objects (GEN-029).
- **The victim could have any later initial** (Will, Zoe). Now always a V (GEN-030).
- **The solver used to place the victim as soon as one square was left**, and the hint
  said so. The victim is now placed last (GEN-031).
- **Easy used to allow "last in line"** (a row that must hold someone). That step ran
  through the victim's squares and the owner could not follow it. Easy is now clue and
  single only; last in line starts the normal tier (GEN-032). All packs were
  regenerated, so every case from the first build is gone.
- **The hint used to give the square at once and no reason.** It now says who and why
  first, and the square on a second tap.

## 2026-11-24 — first round

- **Compass words dropped.** The puzzle books this genre comes from say "north of"
  and "two columns east of". The game says "in a row above" and "2 columns to the
  right of", and letters the columns and numbers the rows. Reason: wording that can
  be read two ways is the most reported fault in the existing apps.
- **"With two women" became "exactly 2 other women".** The loose form does not say
  whether anyone else was there. Every count in the game is exact.
- **Empty rows are stated by the game.** In a non-square scene the books print
  "three empty rows" as a clue. Here it follows from the grid and is shown as a rule
  sentence automatically, so it cannot be forgotten or wrong.
- **The either-area clue used to give itself away.** "In the Kitchen or the Hall"
  always named the true area first. Areas are now listed in a fixed order. Found by
  review the same day, before any pack shipped.
- **Titles used to be drawn at random** and could repeat within a pack. Each slot now
  has its own title index.
- **The first exact solver was too slow** for the expert tier; see
  [Performance.md](Performance.md).
- **The plan listed the well-formed gate first.** In the code the order is scene,
  unique, wellFormed, logic, tier, variety, because a case has to exist before it can
  be written out and parsed back. The docs follow the code.
- **Planned but not built this round:** grid capacities with empty grids, partly
  usable large objects (vehicle seats), "someone who..." clues, and the later rules
  listed at the end of [GameRules.md](GameRules.md). They are in
  [../TODO.md](../TODO.md).

## The tier called "Tutorial" (until 2026-11-26)

The easiest tier of generated cases was shown as "Tutorial" and TODO 18 planned to guide
its first cases with steps taken from the logic solver. The owner asked instead for a
separate Tutorial of hand-written lessons, each showing one thing, and for the tier to be
called "Very easy". The tier keeps its id `tutorial` in the code, the packs and the saved
progress.

## The look of the modes (2026-12-02)

- **Until 2026-12-02** every mode drew the screens alike: the same cream paper, the
  same ink, no ornament; only the board (floors, objects, heads) changed with the mode.
  Since then Christmas and cat mode have their own paper, ink, accent and ornaments
  (APP-UX-015). Detective is unchanged.
- **The theme followed the language only**: `MaterialApp` listened to
  `Progress.language`; it now listens to the mode and the art too.

## The play screen of 2026-12-02 (the owner's list)

- **The case bar until 2026-12-02** read back, the title, hint, Start again, menu: Start
  again sat between the hint and the menu. The owner asked for it beside the back arrow;
  since then `[back][start again]` title `[undo][hint][menu]` (APP-UX-012).
- **No undo until 2026-12-02**: a placement was taken back by tapping the piece, a cross
  by a second long press, and Start again could not be taken back (only its question
  stood between a slip and a lost board). Since then the session keeps a full history
  and Start again can be undone (APP-GAM-005).
- **One cross per long press until 2026-12-02**: a long press crossed or uncrossed one
  square; the finger moved after it did nothing. Since then a drag crosses, or erases,
  every square it passes (APP-GAM-017).
- **Solid tabs over bare floor until 2026-12-02**: only a tab lying over an object was
  see-through (35 %); the others were the solid ink of the walls, and the name's edge went
  four ways. Since the owner's problem 35 every tab is see-through on the screen, with an
  edge of eight ways; a printed map's tabs are solid (they were see-through over objects).
- **White and gold round a thing to find until 2026-12-02**: a placed thing had the same
  white halo outside its green or red as a head; a waiting silent thing (the find) had a
  gold edge with a dark line outside. Grown round the pearls of the necklace they made a
  blotchy ground (problem 35). Since then a thing has only the thin green or red, placed.

## Objects with a back (2026-12-02)

- Until 2026-12-02 furniture faced the way it was drawn wherever it stood (Art.md 12.17:
  "a piece of furniture out in a room is ordinary; the facing does not depend on a
  wall"). Since problem 36 an object with a back is mirrored to put its back to the
  nearer wall (APP-UX-016).

## The glossary's area and grid (2026-12-02; B4)

- The glossary term `grid` (the card "Two grids") was renamed `twogrids`; `grid` is now
  the plain card "Grid".
- The object card showed only the first drawing of an object until 2026-12-02.
- `describeStep` and `WalkStep.text` carried no links until 2026-12-02; the hint bar now
  shows `WalkStep.marked`.

## Start again asked first (2026-12-01 to 2026-12-02)

- From the owner's ruling "Ask first" (2026-12-01) Start again on a board with someone
  on it showed a card, "Clear the board?", with "Clear" and "Cancel" (`askClearBoard`;
  the words `restartAsk`, `restartClear`, `restartCancel` in eight languages; sounds
  `menu_open` and `menu_close`), except on an empty board and at lesson 2's step. Once
  undo existed the owner ruled, 2026-12-02: "No question, Undo is enough". The card and
  its three words are gone; Start again clears at once and Undo brings the board back
  (APP-GAM-005). The lesson's "Leave the lesson?" stays.

## The mode in the menu (2026-11-26 to 2026-12-02)

- From 2026-11-26 the menu's first three entries chose the mode: Detective mode, Cat
  mode, Christmas mode, saved under `mode`. From 2026-12-01 the same menu stood in a case,
  where an entry the case could not be told in was greyed (Christmas over an everyday
  case; all three in a Christmas case or a lesson), and choosing the cats inside a case
  told it again at once. Detective and Cats shared one list of ticks (`solved`), so a case
  solved as cats was ticked as detective too. The owner, 2026-12-02: "we should have the
  Detective / Cat / Christmas selection from the main menu page. We should therefore not
  allow the user to change the mode"; "3 big doors". Since then the main page has three
  doors, the menu no mode, the mode is not saved, and the ticks are kept per mode
  (APP-UX-017). The list's titles were "Detective Sudoku" and "Christmas cases".

## Held back until drawn, and book cases numbered by chapter (2026-12-02 to 2026-12-03)

- From 2026-12-02 (GEN-064) sixteen kinds waited outside the packs in `awaited`: the
  toboggan, snow bank, ice sculpture, feed bin, tool bench, coal heap, cat tree, window
  seat, cat tunnel, skylight, washing line, scratching post, cat bed, food bowl, cardboard
  box and chimney; the Cat Cafe's Nap Room waited in `awaitedAreas` with the Play Room and
  the Roofs. While the Nap Room waited the Cat Cafe had two rooms upstairs, too few for a
  grid of four by four, so its turn at a case of two grids went to the Rooftops
  (`holdsShape`). The night of 2026-12-02 brought nine of the kinds drawn in every way
  they lie (`docs/Art.md` 12.25); on 2026-12-03 they joined their rooms, the Nap Room its
  place, the tool bench Detective's Home Garage and the drying rack the Workshop's Paint
  Room, and the packs of the places concerned were made again. The cats' and Grandma's
  Garages, both Frozen Ponds and the Open Ice were below the minimums until then.
- Until 2026-12-03 a book case's id ended in its number within its chapter
  (`book-detective-03-02`), and `findOf` takes the find from that number, so a book had
  only the first five of its mode's ten finds. Since then the last number runs through
  the whole book (1 to 60).

## Titles from a place's words and one list of adjectives (2026-11-25 to 2026-12-03)

- From 2026-11-25 (GEN-033) a Detective title was "The", one of 24 adjectives and one of
  its setting's twelve title words ("The Last Ticket" on the Train), and no title came
  twice across the shipped packs; Christmas and Cats titles took one of sixty adjectives
  for every lost thing or find. The owner, 2026-12-03 (`input/problem46`): "some titles
  don't make sense 'Perna stricata' [The Broken Pillow] ... make sure they make sense to
  what is depicted in the map"; ruling "Audit all titles". The audit (`output/ruby_data/
  title_audit_before.txt`): 592 Detective titles named a thing on no map, 8 more an
  object with an adjective that did not fit it, 283 Cats and 267 Christmas titles an
  adjective that did not fit their find ("The Sleepy Sock"). Since then every title names
  the find with an adjective that fits it, and no title comes twice in a level.

## Fences upright and round a corner (2026-12-01 to 2026-12-03)

- From the evening of 2026-12-01 (GEN-046, owner: "Same name, several shapes") a fence
  ran three squares in a line either way or turned a corner. Its upright drawings read as
  a row of poles ("railroad tracks"), and so did the upright arm of its corner drawings;
  the last try at drawing it upright failed (`docs/Art.md` 12.27). The owner, 2026-12-03:
  "Hedge instead". Since then a fence lies only across.
- Until the evening of 2026-12-03 a title was "The <adjective> <find>" alone, unique only
  within a level; the owner: "Keep, but add a place word". Since then it ends "in the
  <area>", an area of the map that is not the find's, and no title comes twice in a mode.

## The long press crossed, and the title stood in the case bar (2026-12-01 to 2026-12-04)

- From 2026-12-01 (APP-GAM-017) a long press on an empty square put the player's own
  cross on it, and from 2026-12-02 the finger held and dragged crossed or erased every
  square it passed. Earlier on 2026-12-04 a long press on an object that blocks opened
  that object's card instead ("Long press opens the card", "Only blocking objects"),
  and on a chair, a bed, a towel it still crossed. The owner, later on 2026-12-04: "when
  longpressing on any cell of the grid we should describe what the object in that cell
  is, if there is an object, if not then nothing should happen"; "we should have a
  different way to add Xs perhaps an "X" mode that can be toggled on or off from the top
  menu, to the left of the Undo". Since then a long press opens the card of any object
  and does nothing elsewhere, and the crosses are put in X mode.
- From 2026-12-02 the case bar read `[back][start again]` title `[undo][hint][menu]`,
  the title whole on up to three lines (`BarTitle`). The owner, 2026-12-04: "we should
  remove the title from the top menu, because it is already too crowded. the buttons
  should be distributed evenly at even distances". Since then the bar has no title and
  its six buttons stand at equal distances; the title shows under the bar when its top is
  tapped (APP-UX-022). `BarTitle` is no longer used by the case screen.

## "Rule:" before a case rule, and the display case in the shops (until 2026-12-05)

- Until 2026-12-05 every rule of a case above its statements read "Rule: ..." in English
  and the same word in each language ("Regulă:", "Règle :", "Regla:", "Zasada:",
  "Regra:"), through `Wording.ruleLine`; the cats' water read "No cat goes in the water."
  (Romanian "Nicio pisică nu intră în apă."), and the books set "Rule: " before each. The
  owner, 2026-12-05, problem 86: "please simplify the rules text in all languages instead
  of 'Regula: Nicio pisica nu intra in apa' we should have simply 'Pisicile nu intra in
  apa', same goes for the other rules. We should have a lightbulb before the rule text, to
  the left of it". Since then a rule is a plain sentence behind the game's lightbulb
  (APP-UX-027), "Cats don't go in the water.", and `ruleLine` is gone.
- Until 2026-12-05 the museum display case (a vase and a crown on velvet) stood in the City
  Shop, the Paris and Rooftops Bakeries (a must), the Winter Town Toy Shop (its must; it
  kept it after problem 84, which named only the Chocolate Shop's) and the Winter City
  Department Store (a must). The owner, 2026-12-05, problem 85: "The museum display case
  for the toy store still doesn't make sense"; ruled "Out now + toy counter". Since then it
  stands in the Museum only (docs/Settings.md, "The display case leaves the shops").

## General rule lines, the reindeer in the train, the water crossed, the Fire Escape (until the night of 2026-12-05)

- Until the night of 2026-12-05 a case's Christmas rules said the general lines "Reindeer
  stay out of houses, shops and halls." and "Frosty never goes indoors.", and a Cats case
  with furniture tops "Cats can also sit on tables, shelves and other furniture." The
  owner, problem 102, asked for the case's own names; since then the lines name its areas
  and objects (GEN-071, GEN-073). The menu's rules cards keep general lines.
- Until then the Snow Train's Luggage Car was a room for animals, so a reindeer could
  stand in it, and a reindeer could be on a chair, a bench, a sofa or any other seat but a
  vehicle. The owner, problems 105 and 106: "renii nu are sens sa intre nici in
  tren/vagoane, nici pe scaun nu are sens"; ruled "Ground-like things only" (GEN-071).
- Until then the bare water of a Cats case was crossed from the start, and the game's
  crosses of a placed cat's row and column fell on it too. The owner, problem 97: "please
  do not show the X on the water, i mean we already give the hint" (GEN-070, APP-UX-032).
- Until then a corner bench could stand free in the middle of a room (74 cases) and a
  window seat anywhere in its room (22 of 33 off an outer wall); GEN-079 and GEN-080 since.
- Until then the Rooftops had a "Fire Escape" (Polish "Wyjście", an exit; Spanish
  "Escalera de incendios"; Portuguese "Escada de Incêndio"), the Romanian Attic was "Pod"
  (also "bridge"), the Boat House Romanian "Hangar", and the kind `clock` a wall clock
  ("ceas de perete", "relógio de parede"). Since then the Balcony, "Mansardă", "Hambar"
  and a street clock (problems 101, 103, 108).
- Until then the spotlight of an object's card measured each grid from its top-left corner
  at its unzoomed size, so on a zoomed grid its holes fell beside the objects (problem 107,
  APP-UX-004).

## The window seat with its window on the wall line (2026-12-06, morning)

On the morning of 2026-12-06 a window seat on an outer wall was drawn moved until its window's outer edge lay on the wall line's outer edge (owner: "my expectation was that the wall in the object coincides with the wall in the grid"; ruled "Move drawing onto the wall"). Seen on the phone pictures, the couch then stood a window's depth from the wall. Replaced the same day (owner: "not the window must be touching the wall but the couch itself must be touching the wall"; "Spill past the wall"): the couch's back touches the line's inner edge and the window lies over the line and past it (APP-UX-016).

From 2026-12-06 until 2026-12-13 the window seat's own drawn pane lay over the wall line and past it, and the board drew no window of its own on that wall (owner, 2026-12-10: "the seat's own drawn window is enough"). Replaced on 2026-12-13 (owner, the audit's B-12, option B of output/scratch/more75/B-12.png): the pane is cut at the wall line's inner edge and the wall carries the board's window as every other window. The same day the train seats stopped turning each to its nearer wall when two or more share a row of their area: they face each other in turn (B-19 option B), and the Sledge Hill lost its decor snow mounds (they could read as the "snow pile" kind).

## The English before the review walkthrough (until 2026-12-06)

The owner's answers to the ChatGPT + Gemini reviews (2026-12-06, walkthrough,
`output/translation/ai/owner_decisions_2026-12-06.md`, "English" 1 to 15) replaced these
lines in every language:

- Rules card and books: "One person (cat, friend) in each row and column." / "There is
  **one** in every row and every column, never two." Wrong with an empty column (lesson 4);
  now "Never two people (cats, friends) in one row or one column."
- Books: "Every suspect says where they were" (a crime word), now "Every person"; "Nothing
  is said about what was stolen: it is on the square that is left" (statements about
  everyone count it), now "What was stolen has no statement of its own: look for it on the
  square left over."
- Solved line: "**Ben** took the ruby in the **Hall**, on the rug." (the rug read as where
  Ben stood), now "**Ben** took the ruby from the rug in the **Hall**." (GEN-075).
- Glossary: the cats' "On" card gave a table as an object no cat is on (cats sit on tables
  since 2026-12-05, GEN-073), now a fireplace; the cats' cards said "what was hidden", now
  "what was hidden or lost"; Steps "count the rows apart plus the columns apart" (could read
  as the lines between), now "how many rows up or down plus how many columns left or right
  it takes to go from one square to the other"; "It counts what was stolen like anyone
  else." (wider than the "Others" card), now "When it counts everyone, what was stolen
  counts too."; the title "Exactly N rows or columns", now "Exact distance".
- Cats' object card: "the reeds's other square", now "the reeds' other square".
- Lessons: 2 "The bar says why" (now "The hint says why"); 3 "Diagonals never count." (not
  true of the no-touching rule; now "For beside, ..."); 4's tip "look along rows and
  columns. One with a single free square must hold someone" (not true of the empty column;
  now the rows that must hold someone, "has someone, or {V}, there"); 8's subtitle "... more
  in one area, and how the silent one counts" (now "... more, and how {V} counts"); 11 "two
  of the four squares around" (now "above, below, left and right of that square"); 13 "a
  rose bush blocks column 4" (now "the square in column 4").

## Blocking objects drawn darker (until 2026-12-06)

Until the owner's ruling of 2026-12-06 ("As light as the rest", docs/Art.md 12.56; the
owner's reason, 2026-12-07: "because we have catmode that has non-blocking objects"),
`docs/Art.md` section 1 said that an object that blocks "is drawn tall, dark and solid,
filling its square", and the prompts asked every blocking object "draw it DARKER, solid and
heavy" (long objects), "a strong DARK silhouette" (objects of one square, second variants,
the train's control desk, the anchor winch: "Heavy, dark and full ... Light and low for one,
dark and full for the other"), "what blocks is darker and full" (final checks), and the
drafts README "objects that block look dark and full". Many came back near-black, deep
maroon or dark walnut, and stood out in the map as dark blots; now a blocking object is
solid and full in the same medium warm colours as the rest of the furniture.

## The pages of a book before the owner's rulings of 2026-12-07

Until the owner's rulings of 2026-12-07 (problems 130 to 132, docs/features/Books.md, "The
books of 2026-12-07"):

- Every case was two facing pages, a 4x4 too; a single "Notes" page (a heading on a blank
  page) came after the pages of words only when the first chapter would otherwise open on a
  right page, and every chapter was a spread of two pages.
- The contents put the chapter's number on the left, "Home (very easy, easy)" in the
  middle and the page on the right; the front matter and the solutions had no number on
  the left.
- A chapter's page listed each case as "1  Home  4×4  page 10": the case's number, the
  place (where its title had been until 2026-12-05), the size, the page.
- The practice grid stood beside the last card whenever the cards were odd in number (5,
  7, 9 people: every 5x5, 7x7 and 9x9 case), else under the cards with 10 points above it
  and the rest of the page empty below.
- "You can be on: ..." and "Nobody can be on: ..." stood under the grid on its page, and the
  case's rules in the box of statements on the left page. The rules were the detective's
  (`describeRules(c)` without the mode), so no cat case printed its climbing or water
  line, and a rule's links printed as raw marks. "You can be on" went by `canOccupy`
  alone, so a cat case could say "Nobody can be on: bookshelf" beside "Cats can sit on
  every object". Those lines and a chapter's page of objects and areas printed the keys
  of the data ("Nobody can be on: fir tree") where the statements said "Christmas tree".
- The line under a case's head counted everyone but the silent piece, the kitten too
  ("3 cats" where four cats stand).
- The books' own words said "map": "What you will see on the map", "Not every map has all
  of them", the promo square "One page of statements, one page of map".

## The books in English only (until 2026-12-08)

Until the owner's request of 2026-12-08 ("please implement the tooling to produce the
books in all supported languages"; docs/features/Books.md, "The books in every language";
APP-L10N-004):

- The books were printed in English (UK) only: `test/book/book_test.dart` set
  `Language.enGb` and wrote `output/book/<book>/book.json`, the maps, solved maps and
  pictures of words under `output/book/<book>/` and `output/book/terms/`.
- About fifty lines of the books were English written in `tool/make_book.py` (`BOOKS`:
  title, mode, sub, who, line, tips_last; `TIPS`; `BRAND`; `PRACTICE_LABEL`; `case_head`
  "Case %d"; `squares_note`; the headings, the chapter page, the answer foot, the promo
  squares) and in `book_test.dart` (the answer line "Who found the ruby?", built from the
  English `Find.did` and `Find.name`; a book's "It was found by", read by nothing). A
  person's looks printed as their English keys ("(hat, glasses)") and a chapter's name as
  the setting's English name. GEN-060's test read `BOOKS` from the Python file.
- A batch was `output/<yyyymmdd_hhmmss>/` with `kdp_docx`, `kdp_pdf`, `etsy_docx`,
  `etsy_pdf`, `etsy_promo_docx` and `etsy_promo_pdf`, files named `<book>_en_<size>`, the
  Word files always kept, `_work` kept, and every earlier batch kept.

## The pages of a book before the afternoon of 2026-12-09

Replaced by the owner's layout requests of 2026-12-09, afternoon (TODO 278-281, 286;
docs/features/Books.md, "The owner's layout requests of 2026-12-09, afternoon"):

- **The solutions' heads** (ruling 8 of 2026-12-08 night): over each solved grid "Case 48"
  on the left and "page 98" on the right, nothing under the grid. Since 2026-12-09 the two
  stand side by side, centred, and the case's code is under the grid as bare digits.
- **The Notes pages** (owner, 2026-12-07; ruled since; four drawings of the place until B1
  of 2026-12-09): a ruled page wherever a two-page case would have started on a right
  page, the cases in the generator's order. Since 2026-12-09 a one-page case of the
  chapter is printed before the spread instead, the cases are numbered in page order,
  and a Notes page stands only where the chapter has no one-page case left (the run
  names it).
- **A chapter's list of cases at 24 points** (ruling 3 on the proof of 2026-12-08, "larger
  type on the contents and on a chapter's page"): the body's 16 points since 2026-12-09.
- **The pages of words stacked from the top**, the rows 4 mm apart and the room left under
  them, the words four a page and the last page with what was left (two words): since
  2026-12-09 the rows share the page at even spacing and the words are shared out over
  the pages (5, 4, 4, 4, 3, 3, 3). The words "Statements about everyone", "No touching" and
  "One false statement" had no picture and no example line in the books (the game's
  glossary still has none).
- **"What you will see on the grid" on one page**, six columns, drawings 15 mm, the two
  drawn variants of an object sharing one tile's width: two pages since 2026-12-09, 26 mm
  drawings, a variant tile as wide as two.
- **The Etsy pictures of 2026-12-08 night** (maps 900 pixels at JPEG quality 72, the
  practice grid 720 pixels in sixteen greys, the solved maps 400, the place strips
  enlarged three times): with 120 cases a book an Etsy file came to 33 to 34 MB; since
  the evening of 2026-12-09 (TODO 291) 560 at quality 60, 520 in eight greys, 300, and
  the strips at their own pixels (docs/features/Books.md, "The owner's layout requests
  of 2026-12-09, afternoon", item 6).
- **The KDP pictures of 2026-12-08** (maps 1600 pixels, the practice grid 1300, the
  solved maps 700, JPEG quality 92; "KDP files stay at about 59 MB", ruling 6 on the
  proof): 107 to 111 MB a file with 120 cases; since the evening of 2026-12-09 (TODO 292)
  1300, 1000 and 640 at quality 88, still 265 to 410 dots an inch on a map. And the older
  batches of books were removed after a whole run; since that evening before it, and a
  build refuses to start with under 15 GB free (the drive ran out of space mid-build).
- **Nine solutions a page** in three columns of three (since the first draft of
  2026-11-27): six a page in two columns of three since the evening of 2026-12-09 (owner:
  the nine were cramped for 7x7 and 8x8; Gemini's review). A book's solutions grew from
  seven pages to ten.
- **Each language decided its own 6x6 spreads, and so its own page order and case
  numbers** (the first build of TODO 279, the afternoon of 2026-12-09): since the evening
  the spreads are the union over every language built and the order is one for all,
  written to `output/book/order/<book>.txt` for the freeze. `test/book/book_test.dart`
  failed on a case not frozen as printed (the morning of 2026-12-09); since the evening it
  writes the case without a code and names it, so the words can be made before the
  freeze.

## Wording before the owner's rulings of 2026-12-09

Until the rulings on the campaign report (`output/explore_campaign/REPORT.md`, R07 to
R44, B4, B6; `output/progress/rulings_20261209.md`), in English (every language said the
same in its own words; the before lines per language are in
`output/translation/rulings_20261209_lines.md` with the after):

- Where an area's name is: lesson 1 "Each area's name hangs on a tab."; the glossary's
  **In** "... and its name is written on its wall."; **Same area** "...; its name is
  written on it."; the books "The name of an area is written on it." (R07).
- A vehicle's glossary card "Someone can be on it." (R08); "She was on the tent." and the
  tent's card "People can stand on it." (R08).
- A Cats case with a boat or a raft on its water said only "Cats don't go in the water."
  (R16); a Cats case with a bathtub and no water "Cats don't go in the water, not even the
  bathtub." (B6, from 2026-12-08).
- "Cats can sit on every object except the pigs." (R17).
- The last rule line of the Christmas door "Each case may add its own rule, shown under the
  grid.", and none on the Detective and Cats doors (R18).
- A hint "Row 3 must hold someone, and only the sardine can can still be there." (R28); "...
  is on the **chair**, and **on** is not **beside**." with the square first: "**Column
  10, row 8** is on the **chair**, ..." (R42).
- Cats: "No one was on a towel, and the sardine tin wasn't there either." (R29).
- The card of a long object "It covers 2 squares. If someone is standing on one of the
  squares, it is considered "on" the bed, not "beside" the adjacent bed square." (R41).
- The books' leads "You can be on:" and "Nobody can be on:" in every story (B4).
- One language each: de "der Weihnachtsmann, Comet und Ginger füllen ..." (R31) and "Also
  stimmt bei dem Weihnachtsmann „in Zeile 1“." (R44); it "sulla scatola di cartone" in the
  climbing line (R32), "Tetto" and "Pianerottolo" for the Roof Terrace and the Stairwell
  (R33); fr "caisse" for the shop counter (R34); es "Cuenta a los personajes y ..." in a
  statement (R35); pl "Jeśli policzyć gwiazdkę jako postać, w jej obszarze były dokładnie
  3 inne postacie." (R36); pt-PT "As renas e Frosty" (R37); ro "a fi pe el" for every
  object in a hint (R38), "Alege alt personaj" (R39); pt-BR "mas não estava nela", es "sin
  estar en ella" (R40).

## A cat in the bath, a squeezed tab and the hint lines (until 2026-12-08, evening)

Until the owner's rulings on the phone screenshots `input/1.jpeg` to `input/6.jpeg`
(2026-12-08):

- **A cat could be in the bathtub** (from 2026-12-07, problem 118, "Everyone, every
  mode"): the cat table said `true` for it, a Cats case wrote it `sit`, and a Cats case
  whose only objects were seats and furniture tops said "Cats can sit on every object."
  with the bath in the room (input/1). Since then nothing holding water holds a cat
  (GEN-081); people and characters keep the bath.
- **Romanian "în hol"**: the Hall and the Lobby were "în hol" ("Adam a găsit șoricelul în
  hol.", input/2); the Toy Bench "în atelier de jucării" and the Crowd Field "în public".
- **"Wrong square: the hint shows why."** (earlier that day; "Wrong square." before) in
  every language, for a square only a hint's walk rules out: ro «Căsuță greșită: indiciul
  arată de ce.», fr « Mauvaise case : l'indice montre pourquoi. », de "Falsches Feld: Der
  Tipp zeigt, warum.", it "Casella sbagliata: l'indizio mostra perché.", es "Casilla
  equivocada: la pista muestra por qué.", pl "Złe pole: podpowiedź pokazuje, dlaczego.",
  pt "Quadrado errado: a dica mostra por quê." (Portugal "a pista ... porquê"). The
  lightbulb beside the checklist only adds a statement; it does not show why (input/3).
- **The crossing step** (Technique.intersection, squares named): "Every square left for
  **Anna** is in the same row or column as **column 5, row 5** and **column 3, row 6**,
  so nobody else can be on those squares." (ro «Fiecare căsuță rămasă pentru Anna este pe
  același rând sau pe aceeași coloană cu fiecare dintre căsuțele … Așa că nimeni
  altcineva nu poate sta în niciuna dintre cele două căsuțe.», input/4), each language in
  the same shape.
- **Where a tab goes** (2026-12-07 to 2026-12-08): every name went first on the area's
  top rows, then its bottom rows (standing on the bottom wall), then its other rows, set
  narrower (to 60%) if that made it fit there, so "Loc de joacă" was squeezed into the
  Playground's one square under its top wall (input/5). Since then the whole name at full
  width on the first empty squares comes first (APP-UX-008).
- **The card of an area** was headed with the bare name («Casă») over the text of the
  word "area": "A room or zone of the grid, inside thick walls, with its name on a tag."
  (ro «O parte a grilei, mărginită de pereți groși…», input/6); de "Ein Raum oder Teil
  des Rasters, umgeben von dicken Wänden, mit seinem Namen auf einem Schild.", fr « Une
  pièce ou un espace de la grille… », es "Una zona es una habitación o un espacio del
  tablero…", it "Una zona è una stanza o uno spazio della griglia…", pl "Obszar to pokój
  albo inna część planszy…", pt-PT "Uma divisão ou zona da grelha…".
- **The find's rule lines**: German Christmas "Die einzige Figur im selben Bereich wie das
  Verlorene hat es gefunden."; Portuguese "… foi quem o achou." (Portugal "… foi quem o
  encontrou."), in all three modes.

## One level of shade on the rooms indoors, windows only where a clue used them (until 2026-12-10, evening)

- **The shade** (APP-UX-037) began at noon on 2026-12-10 as a 15% dim on the rooms indoors
  alone, with wall shadows at 28% and a cream glow of 22% round a lamp; the owner could
  not see it on an all-indoor grid and chose 35% (shadows 52%, glow 42%) from three
  strengths drawn side by side. The outdoors was not dimmed at all. In the evening the
  board went to three levels: 8% in the open, 20% in the half-open rooms, 32% indoors
  (drawn first at 8 / 16 / 24), lamps and windows lifting to the open air's level only,
  the daylight without its pale glow, the street lamps given a small halo. *Why:* "The
  light from the outside should not make things brighter on the inside, just to bring
  them as bright as they were on the outside"; the balconies "at 'B' level".
- **Windows** (GEN-034, 2026-11-25 to 2026-12-10): a window stayed on the map only when a
  clue said "in front of a window" or looked through it, and the generator drew at most
  one per room indoors, with a 45% chance, on the grid's outline only, never on a wall to
  the garden; the tutorial and easy cases had none. Measured on the packs that evening:
  79% of the rooms indoors had no light at all. Since then every room indoors has its
  windows, kept always (GEN-087), and the window seat's window is written into its wall
  (GEN-080); doors alone still need a clue.
- **The light kinds** lived in the view (`lightKinds` in `lib/widgets/grid_light.dart`)
  until the generator needed them for the lamp rule (GEN-088); they are place data now.

## The standing washing line spread both ways (until 2026-12-07)

Until the owner's ruling of 2026-12-07 (problem 129, docs/Art.md 12.57), the second try of
the washing line (`objects_long_62`, 2026-12-03, `LINE_REFERENCE` in
`tool/sprite_prompts_round6.py`) asked the STANDING line with each piece of washing "pegged
to the line at its middle and spreading a little to its left and right ... nothing hanging
off to one side", because the first try's standing lines read as a coat stand. Variant 1
came back so and was accepted; on a page of the Cats book the owner read it as clothes on
both sides of the line, and since then the standing washing line hangs all its washing on
one side.

## Free to try, one purchase for the rest (until 2026-12-07)

Until the owner ruled on 2026-12-07 that the game is paid once, upfront ("This is not a
free game"), docs/strategy/Monetisation.md recommended this model (never built):

The model that replaces ads is below. **It is a recommendation from research and
the owner has not yet confirmed the price or the free part.** Until 2026-11-24 this
page described a banner plus rewarded video for hint coins; that model is retired
(see [History.md](../History.md) and [Ads.md](../architecture/ads/Ads.md)).

**Nothing about purchasing is built** (2026-11-25): no billing code, no unlock gate.
Every pack is open in the draft.

## The model (recommended, owner to confirm)

| Element | Decision | Why |
|---|---|---|
| Ads | **None, of any kind** (owner ruling 2026-11-25) | The owner's decision. Intrusive ads are the genre's second-ranked complaint |
| Download | Free | A player must be able to test fairness before paying; every direct rival is free to install |
| Free part | The tutorial pack and the easy pack, complete | Enough to learn the game and to know whether it is worth paying for. As of 2026-11-25 that is 200 cases (100 tutorial, 100 easy); the packs in `lib/data/` are the source for the counts |
| Paid part | **One one-time purchase** unlocks everything else: the normal, hard and expert packs (100, 100 and 36 cases as of 2026-11-25) and future packs unless stated otherwise | One decision, made once. The pattern of the premium puzzle apps this audience already pays for (comparables below) |
| Subscription | None | Out of proportion for a puzzle with no server; a subscription for a puzzle draws distrust |
| Energy, keys, timers | None | A competitor's daily keys draw complaints; a logic player gated from logic leaves |
| Coin packs, consumables | None | They need an economy to balance and they read as a trap next to a one-time price |
| Hints | Free in the current draft | See [Hints.md](../features/Hints.md). Whether anything hint-like is ever sold is open (below) |
| Play Pass, Apple Arcade | Not planned | Play Pass is by invitation with an interest form; Apple Arcade is pitched and has historically taken unreleased games. Neither can be planned on. Apply after launch |

## Rules

1. **No ads, anywhere, ever shown by this app.** No ad SDK is linked. *Why:* owner
   ruling 2026-11-25.
2. **One purchase.** There is a single product and it unlocks everything that is
   locked. *Why:* the player decides once and is never asked again.
3. **The free part is really playable.** Every tutorial and easy case is complete,
   with the same tools, hints and notes as a paid case, and with no timer, energy,
   key or daily limit. *Why:* a crippled trial is a dark pattern, and the free
   part is the only advertisement the game has.
4. **The price is shown before the gate.** A locked pack is marked as locked in
   the case list, and the screen that offers the purchase shows the store's
   localised price before the player taps buy. *Why:* nobody should discover the
   price by trying to pay.
5. **The purchase is restorable.** A player who reinstalls or changes phone gets
   it back from the store account, with a visible "Restore purchase" action.
   *Why:* store policy requires it for non-consumables, and a lost purchase is a
   one-star review.
6. **The purchase works offline once made.** The unlock is remembered on the
   device; a paid pack never waits on a network call. *Why:* the game plays
   offline (APP-QAL-003) and a puzzle is played on trains.
7. **No dark patterns.** No countdown offers, no fake discounts, no pop-up that
   interrupts a case, no purchase prompt after every solve, no pre-ticked
   anything. The offer appears when the player opens something locked, and in
   one fixed place in the menu. *Why:* value V3, respect for the player's time
   and attention.
8. **No energy, no keys, nothing locked by a timer.** *Why:* gates are a quoted
   reason for leaving a competitor.
9. **No rating prompt before a set number of solved cases, and never twice in a
   row.** *Why:* "Asks you to rate after every puzzle. Including the first."
   (APP-UX-006).

Requirements: [APP-PAY-001](../requirements/app_requirements/pay/APP-PAY-001.md),
[APP-PAY-002](../requirements/app_requirements/pay/APP-PAY-002.md),
[APP-PAY-003](../requirements/app_requirements/pay/APP-PAY-003.md),
[STRAT-MIS-001](../requirements/strategy_requirements/STRAT-MIS-001.md).

## The Train as a row of cars with the outdoors beside it (until 2026-12-12)

Replaced by the station (GEN-100; GEN-092 retired). From docs/Settings.md:

**Arrangement (GEN-092, night of 2026-12-10):** a row of cars across the grid's longer
side, two squares deep (three on a grid of seven or more), the Engine two squares at one
end, each car a rectangle; beside the train the outside, new areas that night: the
Platform (paved; lamp, suitcase, trunk stack, mail sacks, hedge: no bench, as no long
wooden bench rides a train, problems 52 and 60) on one side,
and on the other the Pine Wood (shown as "Woods"; pine tree, fallen tree, log pile, hedge,
rock), the Shore (sand; rock, pine tree, fallen tree, log pile, hedge) or the Meadow
(hedge, hay bale, rock, fence, log pile), two of them side by side when the train is long.
Doors join consecutive cars, one door leads from a car onto the Platform, none onto the
countryside (GEN-091). The clothes rack is laid no more in First Class since that night
(owner: "the clothing rack makes less sense for a train"): until 2026-12-11 the room still
listed it for the frozen book cases that held one (`retiredKinds`); since the books are made
with the packs (GEN-085) it is gone from the room and the place. The Snow Train has the same plan with a snowy Platform, the
Pine Wood, the Shore and a Snowy Field, and so casts Frosty and the reindeer again
(GEN-071). *Why (owner, 2026-12-10, evening):* "The train arrangement should be
representative of the train, e.g. we can have long rectangular 'train cars' that start
with the engine, and outside we can have trainstation, or forest or something on the
exterior, like sea, beach"; by multiple choice all four of Platform, Forest / Pine Wood,
Shore / Sea and Fields / Meadow.

| Area | Indoor | Must have (at least one of) | Objects that belong there |
|---|---|---|---|
| Engine | yes | control desk | seat, crate, control desk, driver seat, control console |
| First Class | yes | seat, seat pair table | seat, table, suitcase, clothes rack, seat pair table, luggage rack |
| Second Class | yes | seat, corner bench, seat pair table | seat, suitcase, corner bench, seat pair table, luggage rack |
| Dining Car | yes | table, long table, dining table | seat, table, counter, long table, corner counter, corner bench, dining table, bar counter, serving trolley |
| Sleeper | yes | bunk berth | bunk berth, suitcase, wardrobe, luggage rack |
| Luggage Car | yes | trunk, suitcase, luggage rack | trunk, suitcase, ladder, clothes rack, luggage rack, trunk stack, mail sacks |

| Object | Code | Can be on it | Squares |
|---|---|---|---|
| seat | c | yes | 1 |
| table | t | no | 1 |
| trunk | k | no | 1 |
| suitcase | l | no | 1 |
| counter | u | no | 2 in a line |
| long table | g | no | 2 in a line |
| corner counter | e | no | 3 round a corner |
| wardrobe | w | no | 2 in a line |
| ladder | d | no | 3 in a line |
| clothes rack | h | no | 2 in a line |
| corner bench | j | yes | 3 round a corner |
| crate | m | no | 1 |
| bunk berth | x | yes | 2 in a line |
| seat pair table | y | yes | 2 in a line |
| luggage rack | z | no | 1 |
| dining table | r | no | 1 |
| trunk stack | a | no | 2 in a line |
| mail sacks | n | yes | 2 in a line |
| bar counter | b | no | 2 in a line |
| serving trolley | f | no | 1 |
| control desk | i | no | 1 |
| driver seat | p | yes | 1 |
| control console | q | no | 2 in a line |

## The train's sway (2026-12-11 until 2026-12-12)

Retired with the station (GEN-100): a train standing at its platform does not sway. The code
is kept, unused (`trainCars` lays no car). What docs/ArtStyle.md 11 and
docs/features/BoardLife.md said of it:

| train sway (2026-12-11, owner: "perhaps gentler" than a boat; the second phone review: "trains should have less bobbing") | the cars of a train, whole | each car moves across the track, at most 0.4 of a pixel, each a little behind the one before | a sine of 5 s |

| sway | the cars of a train | section 9: the whole car, at most 0.4 of an art pixel, 5 s, each car a little behind the one before (a pixel over 4 s until the second phone review: "trains should have less bobbing") |

- **The train's cars swayed** ("the train area that is linear could bob, similar to how a boat
  bobs, perhaps gentler"; ruled: the whole cars at once, gently, slower than a boat): on a place
  laid out as a `TrainLayout` (the Train, the Snow Train, the Steam Train) every area indoors is
  a car (`trainCars`, ordered along the train); each car's floor, grid lines, walls (a wall
  between a car and the outdoors goes with the car), doors and windows on its walls, shadows,
  objects and people move together across the track by `sin(2 pi t / 4 s - 0.7 n)` art pixels
  (`swayOf`): at most 1, smooth, each car 0.7 rad behind the one before. The platform, the field
  and the shore stay still; the shade of the rooms and the names stay put (the car's moved wall
  covers its edge).

## The station's engine by the building, and the board before its review (2026-12-12)

From the station's first build (the night of 2026-12-11 to 2026-12-12, GEN-100) until the
board review of the morning of 2026-12-12:

- **The train stood on its track from the building's end with the Engine first**: its nose on
  the square by the building, the cab behind it, then the cars, the rest of the track bare
  beyond the last car. The nose, drawn heading away from its cab, faced straight into the
  building's wall (Very hard 52, Christmas Expert 74). Since the review the train stands as at
  a terminus: its last car at the buffer stops by the building, the Engine at the far end, its
  nose facing out along the open track; a buffer stop is drawn at the train's building end too.
- **A tall thing always rose into the square above it** (docs/ArtStyle.md 9), past the grid's
  top edge into the column numbers (Easy 127: two street lamps and the Ticket Hall's plant),
  into a car's shell (Hard 7, Very hard 52) and over the object above it (a street lamp's
  head under a bin, Very hard 52).
- **The Engine's name took the nose's square** where the nose was the area's first square or
  its lowest (Easy 127, Christmas Expert 74).
- **Under a car only its 3 pixels of ballast showed beside its shell**, no sleeper and no rail:
  the car read as a pink or wooden box, not a train on rails.
- **The train seat was drawn from the front**, its back upright the height of the square
  (an AI draft of 2026-12-11): on the board it read as a blue standing figure (Hard 7). Since
  the review it is drawn from the side, a low back and its cushion.
- **The roll cage** (`wide/mail_sacks_*`, the Parcels' and the Baggage Van's) had a wire mesh
  of thin ink lines inside its frame, which cluttered it under the crosses (Very hard 52).


## The station's cars one square wide (2026-12-11, night, until 2026-12-12)

From the station's first build (GEN-100) until the owner's option A of the afternoon of
2026-12-12 (`output/scratch/more48/`; "only one makes it hard to distinguish the objects
within each car"):

- **The tracks were one square wide**, the train's and an empty one alike; each car an area
  one square wide and two squares long, three on a grid whose shorter side was nine or more
  (`StationLayout.carLength` 2, `longCars` 3, `longFrom` 9). The Engine was two squares: the
  cab with the driver's seat, and the `train nose` (one square) on its front square.
- **A car could be filled from end to end** by what it was (a bunk berth, a seat pair table),
  so long as one square held a person; two of a kind could stand side by side along it.
- **The nose drawings** were 32 x 32, `objects/train_nose_{n,s,e,w}` (docs/Art.md 12.74).
- **The cars stood still**: the sway of 2026-12-11 (the section above) returned no car. Since
  then each car bobs up and down, a device pixel at most (docs/features/BoardLife.md 9).

## The sound effects on the audioplayers package (2026-12-01 until 2026-12-12)

From the first sound (2026-12-01) until the switch to one live engine (2026-12-12; owner:
the effects come "a fraction of a second" after what is seen, then "yes, switch the sounds
to flutter_soloud now"; docs/Sound.md section 7):

- **The package was `audioplayers`** (6.x, MIT), chosen on 2026-12-01 as small and
  maintained, with one API for every platform; `flutter_soloud` was set aside then for its
  native engine built from C++ on every platform.
- **Each effect had its own players of the phone's**, in the package's ordinary mode
  (Android's MediaPlayer, a decoder and audio track each), made and given their file once,
  in `ReleaseMode.stop` so that a rung-out player started again with one `resume()`. Only
  thirteen effects were got ready at start (`Sounds.warmed`); the others were made on
  their first play, which was dropped when more than 150 ms late.
- **The board's clicks and the doors' pops** (`board_land`, sixteen players, and
  `door_land`, three; `Sfx.lowLatency`) were on Android's SoundPool, the package's
  low-latency mode, from 2026-12-07: one loaded file per pool, each play a new stream,
  `stop()` then `resume()` on a rung-out stream; SoundPool could not say how long a file
  rang, so the length was read from the WAV header (`wavLength`).
- **The audio context** was the package's `AudioContext` (`soundContext()`): on Android
  usage "game", content "sonification", no audio focus; on iOS the category "ambient".
  The engine since then sets no usage on Android (AAudio's default, media) and leaves the
  iPhone's category to `ios/Runner/AppDelegate.swift`.
- **Each play started through a player of the phone's**, with that player's own start
  delay, and no output was kept running between sounds: the likely source of the lag the
  owner heard (not measured).

## The Vintage places in the packs (2026-12-11 until 2026-12-12)

- **The Steam Train, the Ocean Liner and the Grand Hotel took turns in Detective mode**
  after the twelve places of today (`settings`, fifteen places, `settings[(n - 1) % 15]`),
  and for a few hours on 2026-12-11 in Cats mode too (the owner: "We shouldn't have cats
  neither in the Ocean Liner, nor the train, nor the hotel").
- **They took three chapters of the Detective book** (owner, 2026-12-11: "Replace three
  chapters"): chapters 7, 8 and 10, in the stead of the Train, the Ship and the Hotel
  (`_withTwins` in `bookSettings`); for a few hours the Ocean Liner had the Cats book's
  chapter 6.
- Ended 2026-12-12 (owner): out of every pack before bravo, to come back in a fourth mode,
  History, after it (GEN-095).

## The creatures' three slots and the painted water (2026-12-11 until 2026-12-12)

- **The creatures came in three slots** (`LifePlan`): the areas with plants dealt round three
  slots, each showing one creature at a time for 8 to 20 s and then none for 10 to 30 s, at
  most one an area and three a board. Since 2026-12-12 one critter at a time, a new one every
  20 to 40 s for a few seconds (owner; docs/features/BoardLife.md 14).
- **The water was painted**: one plain colour with the living waves and the lit shore of
  BoardLife.md sections 9 to 11. Since 2026-12-12 it is laid from PixelLab's nine drawn
  frames where they are loaded; the painting stays behind `drawnWater`.
- **The narrow salt and pepper** (`tops/narrow_salt_pepper`, a white and a brown shaker drawn
  by hand on 2026-12-12, then PixelLab's drawing of two cups under that name) is the coffees
  since that day.
- 2026-12-09 to 2026-12-12 (APP-UX-017, R25 a): a list row dropped its "· 5 characters"
  count only when its whole line did not fit its width, and a tile showed the count under
  the place. Ended 2026-12-12 (owner, the gameplay audit A-16): the count is dropped
  everywhere, as some rows kept it and others did not.
- Until 2026-12-12 (owner's answers on the gameplay audit): English "in the Bus Stop",
  "in the Roofs", "in the Landing", "in the Canal Side", "in the Boulevard / Avenue", "in
  the Base Station", "in the Fire Circle", "the Parcels", the object "steps", en-US
  "canteen counter", the card line "People can stand on it.", the hint "Clue:", "Column 4
  of the Downstairs", "Frosty doesn't go in the Bakery, never on the toboggan." Their
  successors in docs/features/Translation.md, "The owner's answers on the gameplay audit".

## The cats' bath lines and climbing line forms (2026-12-05 until 2026-12-12)

From 2026-12-08 a Cats case with a bathtub said "Cats don't go in the water, not even the
bathtub." (GEN-081), and from 2026-12-09 "Cats don't go in the bathtub." when it had no water
(B6); from the night of 2026-12-05 (problem 102) the climbing line listed the furniture tops
("Cats can also sit on the small table."), said "Cats can sit on everything except the tide
pool." for one kind closed to cats, or "Cats can sit on every object.", and said nothing in a
case with no furniture top. On 2026-12-12 (owner, input/8 and input/10) the water rule came to
cover every object that holds water (GEN-101) and one line names every object a cat cannot sit
on, nothing when all allow one (GEN-102). The water link lit only the bare water squares from
problem 121 (2026-12-07) until the same day; it lights the ducks and the objects that hold
water since.

## No drawing on an art grid (2026-12-11 until 2026-12-12)

From 2026-12-11 the board knew the art grid of 32 (`gridRise`, docs/features/BoardLife.md 2),
but no drawing of `assets/art` was on it: the rise and the whole art pixel showed only in the
tests, and every drawing kept its old fit at 80 a square. On 2026-12-12 a few redrawn drawings
went in on the grid of 32 and the PixelLab art on its grid of 64 (`artGridOf`, docs/Art.md 13;
owner: "so I can see it on the phone"). Moved here 2026-12-13 (stage 4, the docs sync).

## CLAUDE.md's "State" of 2026-12-03 (rewritten 2026-12-13)

The State section of CLAUDE.md was dated 2026-12-03 until the docs sync of 2026-12-13. What it
said that is no longer true: three mode doors on the main page (five doors since 2026-12-12:
Recent, the three modes, Book); the printed books' cases frozen (made with the packs since
2026-12-11, GEN-085); the art target at 80 pixels a square (the PixelLab grid of 64 since
2026-12-12, docs/Art.md 13); eight languages with Italian (ten since 2026-12-08, German
included); twenty-seven sound effects on audioplayers, not heard on a phone (31 made by code,
on flutter_soloud since 2026-12-12); the phone holding the build from before the languages.

## The transition aliases and other dead code (until 2026-12-13)

The silent piece was the victim until 2026-12-02 (GEN-059). Its old names stayed in the
engine as TRANSITION aliases until no file read them: `Person.isVictim` (and the
constructor's `isVictim:`), `CaseDef.victim`, `CaseDef.murdererIn`, `victimRule`,
`CaseSession.victimMark` and `murderer`, `describeVictim`, `Wording.victimLine`,
`linkedVictim`. Only `tool/show_case.dart` still read three of them; it says
`isSilent`, `describeSilent`, `answerIn` and "silent-piece rule" since. Removed with them
on 2026-12-13 (stage 5, docs/process/ArchitectureReview_2026-12-13.md), each with no
caller: `detectiveFindOfId` (`gen_scene.dart`), `WordingBase.denied` and `unbold`,
Romanian `aSuspect`, `BarTitle` (`lib/widgets/bar_title.dart`; no case has a title since
2026-12-11), `StationWay` (`gen_station.dart`), `indoorAreas` (`grid_light.dart`) and the
empty `catAwaitedFloorOfArea` (`cats.dart`). The case text still reads the old keyword
`victim` beside `silent` (`case_text.dart`): many test cases are written with it.

## Recent counted a case once a piece was placed (2026-12-12 to 2026-12-13)

From 2026-12-12 a case entered the Recent door's list only once a piece was put on its board,
so that a case only looked at would not push a played one out (the agent's choice). On
2026-12-13 the owner ruled on the phone: "opening a map should push it to the last played
queue": a case counts when it is opened (APP-UX-042).

## Where a tall thing might not rise, and the corner's inner square (2026-12-02 to 2026-12-13)

From the board review of 2026-12-12 a tall thing did not rise past the grid's top edge into the
column numbers, over a square the grid lacks, over an object standing above it or into a
station car from outside it: a one-square one was drawn smaller on its own square (`mayRise`,
`shrunkPixel`), a longer one cut at its squares' top. From the gameplay audit of the same day
(A-09, A-03) a rise over the wall at the top of its room stopped at the wall's far edge, and
under the wall where a standing object of the other room stood beyond it (`riseOverWall`,
`wallKeptClear`); from the second audit of 2026-12-13 a long thing kept every wall of its top
row so. Why then: street lamps in the column numbers (Easy 127), the Hotel's piano half a
square into the Lobby, the Hall's wardrobe reading as one cabinet with the Kitchen's worktop.
From 2026-12-02 an object round a corner was clipped to its own three squares (a towel on the
inner square). On 2026-12-13 the owner ruled on the phone: "The tall objects on the top row
shouldn't be cut at the top of the border", "draw them as they are overlapping the top part on
top of the column numbers", and "The corner object should be drawn on top of the square from
row 2 col 5": every drawing is whole (docs/ArtStyle.md 9).

## The person with one square left was next (2026-12-12 to 2026-12-13; APP-GAM-019)

From 2026-12-12 a placement on its square moved the selection to the first person waiting
when the board, counted from itself alone (rows and columns taken, objects that block, the
player's crosses; never the statements), left exactly one square open (owner, 2026-12-12:
"the game moves to that person next"; `boardOpenSquares`, `oneSquareLeft` in
`lib/engine/session.dart`). On 2026-12-13 the owner dropped it: counted from the board
alone it almost never changed the selection, as a placement rarely leaves one square
open. The next person waiting in the list's order is selected again (APP-GAM-015); the
requirement is retired.

## The solved line said "the" for one of two (2026-12-05 to 2026-12-13; GEN-074)

From 2026-12-05 the solved line ("**Dan** found the diamond ring on the hatch on the
**Pier**") and the hint "The **swim ring** stands on ..., and **on** is not **beside**"
named the object on the square with the definite article always, as that one object,
while the statements said "a hatch" when the board had two. The owner, 2026-12-13 11:18
(input/solved_a_hatch.png): "... found the ring on [a] hatch ..." because there are more
than one hatches". Since then they ask `onlyOne` as the statements do, in every language.
Until then too the Spanish hint said "tiene la **silla**" always (ChatGPT and Gemini,
2026-12-06).

## The wall shadows, the split caps and the tabs over heads (until 2026-12-13)

From 2026-12-10 every square under a roof had a shadow strip, 7% of a square, along its top under
a wall and along its left beside one (APP-UX-037, item 4), and every drawn wall face and lip cast
two pixels of shadow on the floor below it. Beside the drawn walls of docs/Borders.md the strips
read as a second wall; the owner ruled on 2026-12-13 "Walls cast NO shadows at all". Until the same
day a room's wall down the board stood 7 px inside the room against the outdoors and a wall between
two buildings was split 4 + 4 px in their two materials ("the walls are somehow doubled"); a tab of
an area's name that hung over a head moved only to the area's bottom wall, else stayed, drawn faint
(2104 of them over the solved packs); the corner bench showed its own `_nw1` and `_ne1`, mirrors of
its downward drawings. docs/Borders.md 13.

## A window's pane took the head behind it out (2026-12-14 to 2026-12-18)

From the heads in depth (docs/Borders.md 12.3, 2026-12-14) the walls in front of a head were
drawn again in its lowest quarter whole, their windows too: a top wall's pane with the floor of
the square behind and its copy (12.4) took the head out like the wall, so the pane showed the
floor where the chin and neck stood; a front wall's or a side wall's glass took a little of it.
The owner, 2026-12-18, on easy-068 (the Deck's head over the Cabin's window): "the window shows
the floor, where it should show part of her chin and neck". Since then the pane is a hole there,
the head under the glass.

## The bottom edge's wall and the chin under a see-through wall (until 2026-12-18)

From 2026-12-13 (round 5) a room on the board's bottom row had its bottom wall on the edge,
drawn in front of the row's objects; from round 7 its window was an opaque pane with a glint
(`edgePane`: "the wall simply covers the objects' lowest strip", the car's wheels having shown
through the hole). It covered the lowest quarter of the heads there. And a top wall against the
outdoors, drawn again to cut a head standing above it, laid the opaque floor of the area behind
under its face, so the chin went whole. The owner, 2026-12-18, on the mockups of
output/scratch/more108/: "B, no bottom wall" and "B, faint chin" (docs/Borders.md 12.4, 13).

## The side walls under the objects, the critters over them, the window's floor (until 2026-12-15)

The z-order of docs/Borders.md 12 as written on 2026-12-13, superseded on 2026-12-14 and
2026-12-15 (the audit of 2026-12-15 brought the section up to date):

- **The walls down the board under every object** (2026-12-12 to 2026-12-15). Drawn with the grid
  lines before any object (docs/ArtStyle.md 9), and with the drawn borders with the top line of
  their row; an object whose drawing reached over a wall down the board covered its cap. The owner
  chose this on 2026-12-13 ("side walls A", on `output/scratch/more80/side_walls.png`), B
  (`sideWallsInFront`) kept off for the mockup. Turned round on 2026-12-15 01:43, on a town's
  Square: "The garden bench appears to be overlaping the wall. It should be displayed behind the
  wall": B, the wall after the objects of its row.
- **The critters over every object and wall** (2026-12-12 to 2026-12-15): item 6 of the order,
  after the front walls, under the crosses and the heads; a mouse stood over a room's front wall
  (input/26). R26-2 (owner, 2026-12-14): drawn in depth order among the objects.
- **A window showed the floor only** (until 2026-12-15): through a top wall the ground beyond,
  through a lip from 2026-12-14 the room's own floor (before that the pale daylight, and on the
  board's edge an opaque pane, as still now), through a wall down the board a solid sill, then a
  pale sheen and streaks over a fill (2026-12-14), which read as opaque. In the first build of
  R26-1 on 2026-12-15 the objects and critters of the square behind a top wall were drawn in its
  pane shifted down as its floor is; the owner, by pictures (output/scratch/more98/unshifted_*.png):
  "Nothing shifted ... should appear directly behind".
- **A lamp's light through a door** (2026-12-10 to 2026-12-14): every light, a lamp's included,
  went on into the room beyond an open door (owner, 2026-12-10: "Yes, through a door"). R26-13
  (2026-12-14): a lamp's light and glow stay in its own area; only the day goes through.
- **A window in the lip on the board's bottom edge showed what is behind it** (2026-12-13, round
  6, until round 7 the same day): "the room, the foot of what stands against the wall"; since
  round 7 an opaque pane (docs/Borders.md 13).

- **Until 2026-12-16 the copy of an object behind a window was drawn unridden and unmoved**
  (`paintOnSquare`, R26-1 of 2026-12-15): in a bobbing train car or on a ridden seesaw the pane
  could differ from the board by a pixel or a tilt. The z-order audit of 2026-12-15 found it; the
  owner, 2026-12-16 (multiple choice): "fix before bravo". Now docs/Borders.md 12.4.
- **Until 2026-12-16 every case left half done showed the hourglass over the question mark** in
  its list (APP-GAM-012, 2026-12-13). Since the owner's choice of 2026-12-16 ("only the last
  played, but pulsating magnifying glass over the question mark") the case played last shows a
  magnifying glass there instead.
- **Until 2026-12-16 a table's tops were cut at a wall between two areas and at the table's own
  drawing** (stepped down below the wall since 2026-12-15, "These should not be cropped", but a
  card reader and a till on a Cafe's shallow counter were still cut). The owner, 2026-12-16
  (multiple choice): "Let it rise over the wall". Now docs/Borders.md 12.1, item 10.
- **From 2026-12-13 to 2026-12-16 a case counted as played (the Recent door, the case played
  last and its magnifying glass) as soon as it was opened** (owner, 2026-12-13 morning: "opening
  a map should push it to the last played queue"). The player audit of 2026-12-16 (F1) found
  that opening a case without a move, or looking at a solved one, took the glass off every row.
  The owner, 2026-12-16 (multiple choice): "Only after a move" (APP-UX-042, APP-GAM-012).
- **Until 2026-12-16 a half-done case's board picture was the bare board** on the Recent page
  and in the lists ("solved when solved"). The owner, 2026-12-16 (audit F2): the pieces placed so
  far (APP-UX-042, APP-GAM-012).
- **Until 2026-12-16 an area's tab standing on a bottom wall stood on the wall's line**, so in a
  room it lay over the lip drawn inside its squares since the walls of 2026-12-13, and over the
  board's bottom wall when rule 6 moved it to a bottom corner ("Cave" on Detective Very easy 3
  solved, the player audit's F6). The owner, 2026-12-16: "Tag stays in its area"; now on top of
  the wall (APP-UX-008, docs/Borders.md 13).
- **Until 2026-12-16 the Book page's box showed a code as typed** ("904855") while its hint and
  every card printed "904-855". The owner, 2026-12-16 (audit F7): "Dash while typing"
  (APP-UX-035, docs/features/BookCodes.md).

## An object in front of a head covered only its lowest quarter (2026-12-14 to 2026-12-18)

From the heads in depth (docs/Borders.md 12.3, owner 2026-12-13, "capped") every wall and object in
front of a head was drawn again in its lowest quarter only: above it the head went over them, so a
street lamp or a longcase clock of the row below rising past that quarter was cut at its top by the
head. The owner, 2026-12-18, on output/scratch/more108/q2_bottom_book-detective-07-61.png ("the
lamp appears trimmed at the top"), by multiple choice: "Object in front wins" (APP-UX-062). The
walls keep the quarter (APP-UX-063).

## A campfire gave no light (2026-12-10 to 2026-12-18)

On the evening of 2026-12-10 the light kinds were the lamp, the lantern, the fireplace, the
stove and the fir tree; a campfire was ruled no light, so the Camp's Fire Ring stood unlit and
the Forest's Cave took only its candle as its light (GEN-088). The owner, 2026-12-18, by
multiple choice: every campfire glows, "Everywhere", before bravo (docs/Settings.md).

## A critter's shadow on a fixed ground line (2026-12-12 to 2026-12-18)

Until 2026-12-18 a critter's drawing stood on its foot by its canvas's bottom edge, and its
shadow lay on its way's ground line (a walker's at 22 of 32, the frog's at 28, the snail's at
31), centred on the canvas, 0.7 of the canvas wide. The PixelLab frames have up to seven empty
rows under their feet (the mouse's gallop), so a critter could float over its shadow; a flier
had a faint shadow on the ground that faded as it rose, gone a third of a square up, and the
sparrow none. The owner, 2026-12-18 (phone, the mouse in the Hall): "the mouse shadow is too far
under the mouse so the mouse looks like it's floating"; no shadow for flyers (APP-UX-077).

## The walls round of 2026-12-13 to 2026-12-18: top walls on their line, side walls over their row, tops cut at the board's top frame (until 2026-12-18)

- **Top walls.** From 2026-12-13 (walls round 3, the farm: "the wall at row 4 belongs on the
  line between rows 3 and 4, overlapping row 3 a little") a room's top wall stood centred on
  its line, 10 art pixels of 19 above it between two rooms and 15 of 29 against the outdoors,
  and the board's top wall hung its whole 29 pixels into row 1 (R6 as amended), over the floor
  of the area behind (R4). A bed on row 1 rose over that wall and seemed to climb it. The
  owner, 2026-12-18 (phone, book-detective-01-09): "the top wall on the top row should be at
  the top row line, and slightly overflowing above the whole grid"; on the mockups
  output/scratch/more116/top_walls_*.png, "C": every top wall wholly above its line
  (APP-UX-078).
- **Side walls.** From 2026-12-15 01:43 (a town's Square: "The garden bench appears to be
  overlaping the wall. It should be displayed behind the wall"; option B of
  output/scratch/more80/side_walls.png, `sideWallsInFront`) a wall down the board was drawn
  after the objects of its own row, so an object two rows tall was under the side walls of its
  bottom row and over those of its upper row. The owner, 2026-12-18, on a corner sofa that
  "appears behind the wall on row 3, but in front of the wall in row 2", by multiple choice on
  output/scratch/more116/side_walls_explained.png: "G, everywhere": every object in front of
  the side walls of every row it covers, the one-row bench too (APP-UX-051). This reverses the
  ruling of 2026-12-15.
- **Tops at the board's top frame.** From the gameplay audit of 2026-12-12 (A-18: the worktop's
  bowls drawn over the board's top frame on Easy 1) a table's tops on row 1 were cut half a
  wall down under the board's top frame (over a wall between two areas they rose since
  2026-12-16). The owner, 2026-12-18, on a blue bowl cut on normal-106's worktop
  (output/scratch/more116/bowl_options.png): "Rise over the top wall, add a requirement and
  test for it" (APP-UX-079).

## The books' doors and windows among the objects (2026-12-11 to 2026-12-19)

A chapter of a place with a room indoors listed, after its objects on the page of those
nobody can be on, three tiles: the open door (`objects/door_open`, or the door's drawing
while that one was not drawn), the closed door and the window (`objects/door`, `window`),
marked `"opening": true` in book.json (owner, 2026-12-11: "The doors and windows should be
explained in the books as objects too"). Replaced on 2026-12-19 by a part of their own cut
from the board's maps (docs/features/Books.md).
