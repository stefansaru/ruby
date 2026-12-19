# Glossary: what the words mean, with pictures

**Status: built 2026-11-27; the term "In", the linked object words and the list of objects
added 2026-12-01; "Area" and "Grid", links in the find's card and in hints, and an object
card with every drawing on the grid added 2026-12-02. The explanations are proposed copy,
not approved, except "Area" and "Grid" (the owner's own, 2026-12-02).**

Every word of a statement that has one fixed meaning (`docs/GameRules.md`, section 4) has
a term: a heading, a short explanation and, for most, a small picture. The same terms are
shown in the game and printed in the books (`docs/features/Books.md`). In the game the
page is called **Glossary** (owner, 2026-12-01; until then "What the words mean", which
the books keep as a heading).

## What the owner asked for

2026-11-27:

- "Beside", "above", "below", "left", "right" are explained by a small grid with the
  squares lit, not by words alone.
- The key words of a statement on the case page are links to these explanations.
- A link is drawn **bold**, not blue and not underlined (since 2026-12-07 on a soft
  shade: below).

2026-12-01:

- The menu entry is called "Glossary", and the menu is the same on the case list and in a
  case.
- The word "in" of "in the Kitchen" is a link with its own explanation.
- Object words (chair, rug, tree) can be tapped "just like the other keywords".

2026-12-07 (problem 111, `input/problem111.jpeg`, a Romanian rule line under the grid):

- "Let's highlight the keywords in the general hints, above the hint panels and below the
  grid. We should be able to click those as well. Actually let's have a simple highlight
  background behind the clickable keywords that indicate the clickable areas." Asked which
  words of a rule line: "Objects and areas". Asked where the shade goes: "Everywhere
  tappable"; its colour: "Same color, only slightly darker", "~12% darker, square".

2026-12-02 (looking at the two-grid case "The Lost Axe", and at `input/problem34`):

- Wherever a statement, the find's card, a hint or a lesson says "area" or "grid" ("in her
  area", "edge of the grid", "Exactly one person is in its area", "on the same grid"), the
  word is tappable and opens a card with a computed picture. Approved copy: "Area: A room
  or zone of the grid, inside thick walls, with its name on a tag. Everyone in the same
  area shares it." and "Grid: The whole board of squares. There is one person in each row
  and each column. Some cases have two grids, each with its own rows and columns."
- "When pressing over the name of an object, e.g. pig and there are two kinds of pigs
  depicted on the grid, both pig images should appear."

## A picture cannot be wrong

A term's picture is a tiny scene in the case text format (`docs/Levels.md`) with one clue
whose speaker is A, plus where the other people stand. **The lit squares are not written
down.** `TermPicture.of` asks the clue itself, through `Clue.holds`, on which free squares
A could stand, leaving out the row and column of everyone shown. *Why:* a hand-drawn
picture of "beside" that forgot the wall would teach the rule wrongly; this one changes
when the rule changes.

The red crosses are written down (`Term.no`): the squares a newcomer would wrongly count
(the diagonal, the square across the wall). A test refuses a cross on a square the clue
allows.

**Two exceptions since 2026-12-08** (owner, rulings on ChatGPT's review of the en-US book):
the picture of **Grid** is the whole board, every square lit, nobody on it, nothing crossed
out and no statement under it (`Term.whole`). *Why:* it told the edge clue of "Edge" again
with a person and crosses that nothing on the card explained. And what is lost is drawn as
the story's own find (the ruby, the mouse, the star: `TermPictureView(mode:)`, the find of
the card's example), not as a disc with V. *Why:* V was the letter of the victim of the
first drafts, and a reader could not tell what the circled V was.

**Four texts said plainer since 2026-12-08** (owner, rulings on the review of the en-US
book, then "Yes, game too, every language"): "Row and column" ("At most one person can be
in each row and each column"), "Others in the area", "The only one" and "Statements about
everyone", in every language, the same on the cards and in the books
(`Wording.plainTermText`, written in each `<code>_book.dart`; `termText` answers with it
first).

People in these pictures are discs with a letter, also when the game shows heads: a
picture is a diagram (2026-12-01). The letter is set in Geist Pixel like every letter on
a grid, and the numbers round a picture's grid in Tiny5, small, under the grid and on its left (four sides until 2026-12-13)
(APP-UX-009, APP-UX-010).

**The pictures follow "Grid numbers" in the menu** (2026-12-01): with the switch off they
have no numbers, like the game's own grid. The picture of "Row and column" always has
them: it is the one that explains them. Its text reads "Columns and rows carry
**numbers**, written round the grid: columns from the left, rows from the top. A square
is named by both: **column 3, row 2**. ..." (proposed copy, TODO 128; until that day it
spoke of letters along the top and square C2). "Same position" speaks of "the same column
number and the same row number".

The example statement under a picture is upright, not italic (2026-12-01): the pixel face
has no italic, and a slant laid on it by the engine is hard to read (the agent's choice).

## The terms

Thirty words, and since 2026-12-12 ten ways of thinking (below) after them (28 until 2026-12-02, 27 until 2026-12-01; the list is `glossary` in
`lib/engine/glossary.dart`):

Row and column; grid; area; in; on; beside; on exactly N sides; in front of; edge; corner of the grid;
corner of an area; in the row, in the column; see; above, below; left, right; above and to
the right; exactly N rows or columns; diagonal; steps; same area; alone; alone with;
others in the area; the only one; two grids (id `twogrids`, `grid` until 2026-12-02);
same position; everyone except; statements
about everyone; no touching; one false statement ("one liar" until 2026-12-08, owner). The last four have no picture
in the game; the printed books draw their own for the last three since 2026-12-09 (owner,
TODO 281; `bookPictures` in test/book/book_test.dart, docs/features/Books.md).

**The ways of thinking of a hint** (2026-12-12; owner, 2026-12-11, night, batch 9: "a label
per hint step with a glossary card per technique"): ten cards with no picture and no
statement that says them, ids `tech_clue`, `tech_single`, `tech_lastInLine`,
`tech_oneFreeSquare`, `tech_intersection`, `tech_pair`, `tech_subset`, `tech_counting`,
`tech_whatIf`, `tech_liarSplit` (`techniqueTerm`), titled as the labels of
[Hints.md](Hints.md) ("Statement", "One square left", "Last in the line", "One free
square", "Every square in one line", "Two people together", "Shared rows", "Counting",
"Try it and see", "One statement is false"), each two or three sentences from the examples
of [Techniques.md](../Techniques.md). They come after the words in the glossary's list; the
label of a hint step opens them. Proposed copy; the other languages are agent drafts that
no native speaker has read.

**In** (id `in`, added 2026-12-01) reads: "**In** an area means on any square of that
area. The thick walls show where an area ends, and its name is on a tag." ("written on
its wall" until 2026-12-09: the owner's ruling R07, one word for where an area's name is,
"on a tag", in the glossary, lesson 1 and the books; "Same area" says it too.) Its
picture is a Kitchen and a Garden with the Kitchen lit and two Garden squares next to the
wall crossed.

**In / on / at** since 2026-12-12 (owner: "then I think we can explain in or at the same way,
e.g. when you tap the highlighted 'at' should appear 'in / at'"; "In / at" until the owner
approved "In / on / at" the same day, built after the gameplay audit's C-02, where "on the
Deck" opened a card that named neither). The word before an area
is the term `in` whatever it is: "in the Kitchen", "**at** Platform 2", "**at** the
Campsite", "**on** the Deck" (`term('in', prep)` in each language's statements). The card
is titled "In / on / at" and reads: "**In**, **on** or **at** an area means on any square of
that area: in the Kitchen, on the Deck, at Platform 2. The thick walls show where an area
ends, and its name is on a tag." Each language names its own words: French "Dans / sur / à",
German "In / auf / an", Italian "In / su / a", Polish "W / na", Romanian "În / pe / la"
(each text already taught the middle word); Spanish "En" and
Portuguese "Em uma área" / "Numa área" keep one word, theirs serving every area. The
area "on" (the Deck, the Pier, the Terrace: `enOnAreas`) opens this same card. The object "on"
("on a chair") is its own term, `on`. Tested in `test/data/glossary_test.dart`
("at Platform 2" and "in the Cloakroom" open one card).

Since 2026-12-12, night, a long object lying across one row in a glossary picture is drawn
once over its squares (`art.long`, as the game's grid lays it); until then each square drew
the object's one-square drawing, which a long counter has not, so two labels overlapped
(owner, 2026-12-12 22:18, input/behind_1.png). The card **Behind** (2026-12-11 to
2026-12-13, GEN-099) is retired with the rule (docs/History.md).

**Grid** (id `grid`, 2026-12-02) and **Area** (id `area`) carry the owner's copy (above).
Since 2026-12-11, night, the Grid card says the find's row and column too (TODO 310, owner,
batch 9: the line approved): "The whole board of squares. No two people share a row or a
column, and the lost thing has a row and a column of its own. Some cases have two grids,
each with its own rows and columns." (Cats: "cats" and "the hidden thing"; Christmas:
"characters" and "the lost thing"; `{thing}` in every language, agent drafts, TODO 142).
*Why:* the game never said outright that the find takes a row and a column of its own.
The grid's picture: Ben on column 2, row 2 and "She was on the edge of the grid." lit on
the edge squares outside his row and column, two of them crossed; it shows the board and
its one-per-row-and-column rule at once. The area's picture: three rooms of odd shapes,
Ben in the Kitchen and the ruby in the Garden (the victim until 2026-12-02), and "She had
**nobody** else in her area; the ruby was not there." lit on the Hall only, with a Garden
square far from the ruby crossed: everyone
inside the same walls shares the area, however far apart. "Same grid", "on the Upstairs
grid", "on another grid" and, with two grids, "row 2 of her grid" open **Two grids**;
"same area" keeps its own card. *Why two ids for the grid:* the two-grid card explains
what only a two-grid case needs, and the owner asked to keep it for "same grid".

`{V}` in an explanation is "what was lost" (Detective; "what was stolen" from 2026-12-02 until 2026-12-07, owner, problems 109 and 110), "what was hidden or lost" or "what is lost" ("the victim" and "the mouse" until 2026-12-02; "what was hidden" until 2026-12-06, owner, review walkthrough: the kitten, the wool and the bell are lost), `{ones}` is
"people", "cats" or "characters" and `{one}` "person", "cat" or "character", by the story (`termText` in
`lib/engine/lang/en/en_glossary.dart`).

## Links

`termsOfClue(clue, [c])` lists the terms a clue uses, from the clue object and not from its
sentence; the case `c` tells it when a row or a column is said "of her grid" (two grids). **The wording that writes the sentence marks the words itself**
(`lib/engine/lang/marks.dart`, since 2026-12-01):

    She was [[beside|beside]] a **[[obj:block:table|table]]**.

`[[id|words]]` is a link to the term `id`; a link is drawn bold, so "beside", "on", "in
front of", the "door" or "window" after it (since 2026-12-18) and the "in" before "the
Kitchen" become bold by being links. A term is linked
once in a sentence, where it is first said. *Why marks and not a search:* until
2026-12-01 `linkClue` found each term's words by an English regular expression; with
eight languages every language says which of its own words is the link.

An object's name is a link too. Its id is `obj:sit:chair` or `obj:block:table`, always
with the English name (the key of the object, whatever the language), and `objectOfLink`
reads the name and the kind back. The card then shows the name in the language in use.

A term's title and explanation are the wording's (`termTitle`, `termText`); the scenes
of the pictures are data and in no language; the sentence under a picture is the
picture's clue said by the wording in use.

**What stays plain bold:** the name of a person. (The name of an area in a statement
stayed plain bold from 2026-12-02, "the map itself" naming it, until the afternoon of
2026-12-07; see below.)

**The rule lines link their areas and objects** (owner, 2026-12-07, problem 111:
"Objects and areas"). The line of a barred rule (GEN-071: "Reindeer stay only in the
Yard, never on the chair.") marks each area it names with `[[area:<n>|words]]`, `n` the
area's place in the case (`areaLink` in marks.dart; `areaLinkOf`, `areaOfLink`,
`areaSquares` in glossary.dart), and each object as a statement does. Every language
marks its own words (`barredRule`, through `areaIn` and `objectIn` of
`lib/engine/lang/base.dart`, which link the name where the phrase says it whole and else
the words after the preposition: "w [[area:1|kuchni]]"); the words read exactly as
before (checked over every Christmas and Cats pack case in the eight languages on
2026-12-07). A hint that names a barred rule says the same line and keeps its links. A tap
on an area's name lights its squares through the grey, as an object's card does (APP-UX-004),
and opens a card headed "Area: House" (ro «Zonă: Casă»; `Wording.areaCardTitle`, the
glossary's word for an area and the name its tab on the grid says) over the glossary's
own explanation of an area (`AreaCard`, term_picture.dart), which since 2026-12-08 begins
"An area is a part of the grid, inside thick walls, with its name on a tag." (ro «O zonă
este o parte a grilei, mărginită de pereți groși…»). *Why:* the line says where a person
may not go; a tap shows where that is. The heading and the definition: owner, 2026-12-08
(input/6: the card was headed with the bare name «Casă» over "A part of the grid…", and
read as if it explained the House; docs/History.md). The glossary's own card of the word
and the books' glossary say the same text, so the three agree.

**Every area and object a case's lines name is a link** (the same ruling, "Everywhere
tappable", carried through on the afternoon of 2026-12-07):

- The cats' sitting line (`catsClimbLine`) links each object it names: "Cats can sit on
  every object except the [[obj:block:planter|planter]] and the
  [[obj:block:bicycle|bicycle]]." (GEN-102, 2026-12-12)."
- The cats' water line links its word for the water to the case's one closed area
  (`catsWaterLine` and `catsWaterWord` in base.dart; the word in each language's `_ui`
  file: water, agua, eau, wody, água, apă): "Cats don't go in the [[water:1|water]]." With
  no water, or more than one closed area (no setting has two), the plain rule. The tap on a
  water square, and the rules on the Cats door of the main page (the menu's rules card until 2026-12-08), still say the plain `catsWaterRule`. The link
  is a **water link** (`waterLink` in marks.dart, `waterLinkOf` in glossary.dart; owner,
  2026-12-07, problem 121: "When you tap on the 'water' from 'cats dont go in water', we
  should highlight only the water squares, not the raft squares"): `areaSquares` lights
  only the squares of the closed area that hold no object, the water itself, not a raft,
  a boat or a footbridge on it; `areaOfLink` gives its area, so the card is the area's
  card, as before. **Since 2026-12-12** (owner, input/8, GEN-101: "the ducks' squares
  included") it lights every square the water rule keeps a cat off (`catWaterSquares` in
  objects.dart): the water with the ducks, reeds and swim rings in it, and every object
  that holds water; with no water area it opens the card of the first such object
  (`cardOfLink`). The ducks were dark until then because only bare squares were lit. *Why:* the word says the water, and the raft is where a cat may be.
  From the afternoon of 2026-12-07 until that ruling it was an `area:` link and lit the
  whole area.
- Every area name in a statement links its area inside its bold: "He was [[in|in]] the
  **[[area:0|Barn]]**.", "Era [[in|în]] **[[area:0|dormitor]]**." Each language's one
  helper that says an area does it (`boldArea` in English and Polish, `inArea` in Spanish,
  French and Romanian, `emArea` in Portuguese, `RoArea.phrase`), so a hint that quotes a
  statement or explains a square ("**Column 2, row 3** is not in the **Barn**") links it
  too. `areasOfClue` (glossary.dart) lists the areas a statement names; an area is linked
  every time it is said, as an object is (`firstLinks`).
- The solved line links the area where the find lay: "**Dana** found the kitten on the bed
  in the **[[area:2|Bedroom]]**." (`markedSolved`; `describeSolved` stays plain for the
  books and the tools.)

The barred line is linked as before: `linkIn` takes the links out of the phrase it is
given before linking it afresh. French ties a number to the word before it inside an area
link too ("en **2e classe**", `frTypo`). The words of every line read exactly as before:
compared over every Detective, Christmas and lesson case, told in each of their stories,
and the whole catalogue, in the eight languages (280,032 lines, `output/p111b/`); the
Cats pack by its tests. Not linked: a person's name, the wrong-square line (one bold
notice), "How to play", the lessons' own text beyond their marks.

**The shade behind a tappable word** (owner, 2026-12-07, problem 111): every word that a
tap opens, wherever it is (a statement, a rule line, a hint, the find's card), is drawn
bold on a square shade, black at 12% (`ClueText.linkShade`), which makes whatever it lies
on 12% darker in its own hue: the paper of each mode, a card, a note. A bold word that
leads nowhere, and every word while a lesson's walkthrough leads (no `onTerm`), has none.
*Why:* the owner's words, "a simple highlight background behind the clickable keywords that
indicate the clickable areas"; one translucent value darkens every panel alike without
knowing its colour. It is the words' background paint: it wraps with them and does not
change the line's height. Seen in `output/p111/` (2026-12-07).

**One space either side, inside the shade** (owner, 2026-12-07, problem 117, in Romanian,
`input/problem117.jpeg`: "The highlighted words should be a bit longer, with one space
before and after the word, so there is a big enough area to click ... "Era [ in ] [ baie
]""): a shaded word is drawn with one space before it and one after, both inside its shade
and inside its tap (`ClueText.linkPad`), so the sentence reads "Era [ în ] [ baie ]." The
spaces between the words stay as they were, so two links side by side are two shades with a
gap between them, and a full stop or comma right after a link stands after the shade's
padding ("[ baie ] ."). The padding is a no-break space, as wide as a space in each of the
four fonts: a line never breaks between a shade's edge and its word, so no shade starts or
ends a line empty; a link at the start of a line starts its shade at the margin. A word
with no tap (a lesson's walkthrough, a bold word that leads nowhere) has no padding and
reads exactly as before. *Why:* the owner's words; a short word like "în" or "pe" was a
target narrower than a fingertip. Seen in `output/p117/` (English and Romanian, three
modes; 2026-12-07).

**Beyond statements** (2026-12-02): the find's card ("Exactly one person is in its
**area**.") and the hints carry links too. `describeVictim` and `describeStep` stay plain
(books, tools); `linkedVictim` (glossary.dart), `markedStep` (wording.dart) and
`WalkStep.marked` (hint_story.dart) keep the links, and a hint quoting a statement keeps
that statement's links. `ClueText` cuts any sentence with links; with `onTerm` they open
their cards. Not linked: the last line of a card on a wrong square (one bold notice,
APP-GAM-015) and "How to play" (books only). Lessons link by writing the same marks in
their text: `[[area|area]]`, `[[grid|grid]]` (tool/lessons.txt).

- **In the game** a tap on a linked word opens a sheet from the bottom (`showTerm`): the
  term with its picture, or for an object its card (next section). The menu, on the case
  list and in a case, has "Glossary" with all of them.
- **Not while a lesson's walkthrough leads**: there a tap on a card must be the tap the
  step waits for, and the menu is greyed.
- **To judge on the phone:** a tap on a card selects that person; a tap that lands on a
  linked word opens the sheet instead. With "in" and every object linked, more of a
  statement is a link than before 2026-12-01. If that gets in the way, the alternative is
  a small "?" on the card (TODO 101).
- **In the books** the term words jump to the term's picture. The books have their own
  page of objects per chapter and are unchanged.

## Objects

An object has no written term. Its card (`ObjectCard`) is made from the object itself:

- its drawings: opened from a case, **every drawing of that kind the grid shows**, each
  once and side by side, as the grid lays it (the second drawing of APP-UX-013, a long
  one's way and mirror, a back turned to the wall of APP-UX-016); from the Glossary page,
  the first drawing and the second where there is one (owner, 2026-12-02, problem34;
  `drawingsOfObject` in `lib/widgets/term_picture.dart`, which makes the grid's own
  choices). A plain box, light or dark, when there is none;
- its name;
- "Someone can be on it." ("Someone can be in it." for a vehicle, the bathtub and the
  tent since 2026-12-09, owner, R08; a cat's card "A cat can be on it.") or, for one that blocks, ONE sentence with its size: "It
  fills its square: nobody can be there.", "It fills both its squares: nobody can be
  there.", "It fills all 3 of its squares: nobody can be there.", "It fills all its
  squares (2 or 3): nobody can be there." (owner, 2026-12-04, `input/problem76.jpeg`:
  "should write there "occupies both" in case of two, no need to write twice"; until
  then "It fills its square: nobody can be there. It covers 2 squares.";
  `objectBlocks(object, {squares, most})`);
- for an object of more than one square that somebody can be on, "It covers N
  squares.", or "It covers 2 or 3 squares." when the object comes in two sizes; and
  "Someone on one of them is on it, not beside it." (since the night of
  2026-12-01: a fence said it too, and nobody can be on a fence; TODO 134.
  `objectSquareCounts` reads the sizes from the places; `objectCovers(squares, {most,
  sit})`.
  Until GEN-047 of 2026-12-01 it ended "Each square counts on its own."; proposed copy,
  TODO 116).

**The object lit on the grid** (owner, 2026-12-04, `input/problem67.jpeg`: "the respective
squares with the object should be highlighted"; APP-UX-004). While the card of an object is
up, opened from a case, every square of every object of that kind on the grid is ringed,
in the hint's ring for an object a statement names. All of the kind, because a statement
names a kind ("beside a counter"), not one counter. Over an open hint the rings are added
to the step's; they go when the sheet goes. *Why the agent chose all of a kind:* a card
opened from a statement's word has no one object to point at, and the card itself shows
every drawing of the kind the grid has. A tap on an object on the grid itself still says
"Nobody can stand there." and opens no card.

**A long press on a blocking object opens its card** (owner, 2026-12-04, by multiple
choice: "Long press opens the card", then "Only blocking objects": "a long press opens the
card only on objects nobody can be on (counters, trees, tables); on a chair, bed, towel
etc. the long press puts an X as before"; APP-UX-004). A long press on any square of an
object that blocks opens that object's card with every object of its kind ringed, as from
a statement's word. On bare floor and on an object a person can be on, the long press
still starts a stroke of the player's crosses (APP-GAM-017); a stroke never starts on a
blocking object. Not in a lesson's walkthrough. *Why:* the object is what the player is
looking at, and a blocking square takes no cross, so the press was free there; a chair
is a square where the player wants their cross. Which squares open a card: `objectLinkAt` in
`lib/engine/glossary.dart`.

**A long press on a door or a window opens its card** (owner, 2026-12-11, the second phone
review: "longpressing on the doors and windows should explain what they are"; GEN-097). A
door or window sits on a square's side, so the press is on the square: on a square with no
object and a door or window on one of its sides, the long press opens the card of the door
(before a window, sides in the order north, east, south, west), else of the window; an
object on the square opens the object's card as before (`openingLinkAt`). The cards are
three terms with no picture and no statement that says them (`opendoor`, `closeddoor`,
`window`), so they are in the glossary's list too. Proposed copy, English: "A door sits on
one side of a square, in a wall. Whoever stands on that square is in front of it. It is
open: you can see through it." / "... It is closed: it stops the view like the wall." /
"A window sits on one side of a square, in a wall. Whoever stands on that square is in
front of it. You can see through it." The other nine languages are agent drafts.

**The door and the window of "in front of" are terms too** (owner, 2026-12-18, after a phone
look at a statement "in front of a window": "Could we please make the window keyword
highlighted like 'in front of'? When pressing on the window keyword, the windows should be
highlighted"; ruled the same day: "For windows please highlight windows and their squares
in front of each. Similar for doors, highlight them and what is in front of each";
APP-UX-004). In every language the noun of "in front of a door / window" is a link: the
window's card (`window`, linked since then) and a new card for any door, `door` (proposed
copy, English: "A door sits on one side of a square, in a wall. Whoever stands on that
square is in front of it. Open or closed, it counts."; the nine other languages agent
drafts). Opened from the statement, the card lights through the grey every window of the
case (every door, open or closed, for the door statement) and every square in front of
one: both squares of a door between two squares, one for an opening on an outer wall;
exactly the squares `FrontOf` counts (`openingWordLit`, `lib/engine/grid_words.dart`). A
long press on one opening still lights that one only. "In front of" itself is unchanged:
its card keeps its picture and lights nothing, because it explains the relation, which
the picture shows, while the noun names what is on this board. *Why:* the owner's words;
the noun is what the player looks for on the map.

*Why made and not written:* the drawn places have 88 objects in the twelve everyday places and 54 in the four
Christmas places (counted in `lib/data/settings.dart` and `christmas.dart` on 2026-12-02,
after the bookshelf and the kitchen worktop joined), and each says the same two
things; a written entry per object could disagree with the place it stands in.

The Glossary page lists, under the terms, a section **Objects**: every object of the
places of the story being told (the twelve everyday places, or the twelve Christmas places
in Christmas mode), each once, in alphabetical order.

**How far this goes towards the object guide of APP-UX-004.** That requirement asks for "a
guide to the case's objects showing which can be stood on and which block". Built: every
object of the story's places has a card that says so, reachable from the menu in a case,
and an object named in a statement is one tap away. Not built: a list of the objects *of
the open case* or of its place. The page shows the objects of all places together, and an
object of the case that no statement names is found only by scrolling that list.

## A word's example: "Example:", the lightbulb, the quotes (owner, 2026-12-19)

Every example sentence of a glossary word reads **Example:**, the game's lightbulb, then
the sentence in the language's own quote marks: Example: 💡 “She was on the **stool**.”
The owner asked for it on the books' "What the words mean" on 2026-12-19 ("Example:
[lightbulb] "She was on the stool" instead of She was on the stool"), chose look A of three
in a mockup, approved the label words and asked for it on the books' small word cards and
in the app's glossary too. APP-UX-087 owns it.

## Search (2026-12-09)

Owner, 2026-12-09 (N4): "Glossary should have search function"; ruled: the list filters as
the player types, card titles and texts in the app's language, accents ignored, objects and
areas included. The box stands at the top of the page, "Search the glossary"
(`glossarySearchHint`). A card stays when every word typed is part of its title or its
lines; areas, which the page does not list, appear while searching as cards "Area: Kitchen"
when their name matches. Since the same day a long object's drawing is as tall as the
others (R49). APP-UX-004 holds the details and the reasons.

## Where

`lib/engine/glossary.dart` (terms, pictures, links), `lib/widgets/term_picture.dart` (the
drawing, the sheet, the object card, the page), `lib/widgets/clue_text.dart`
(`ClueText.linked`), `lib/screens/app_menu.dart` (the menu entry), the words of the cards
and the page's name as members of `Wording` (`lib/engine/lang/words.dart`: `objectSits`,
`objectBlocks`, `objectCovers`, `objectsHeading`, `glossaryLabel`, `termTitle`,
`termText`), English in `lib/engine/lang/en/`.

## What checks it

`test/data/glossary_test.dart`: every "area" and "grid" an English statement, find's
card or hint says is inside a link, and the two cards have the owner's words and light
what the rules say (2026-12-02); every picture parses, lights a square, crosses out only
refused squares, and is of its own term; the pictures of beside, above, left, on, in front
of, see, alone and same position light exactly the squares the rules say; **every
statement of every shipped case and lesson, in every story, links every term it uses**;
no story word of another story in an explanation. `test/lang/languages_test.dart`
proves the links again for every language: the marks of a statement name exactly
`termsOfClue`, and only objects the clue speaks of. `test/widgets/glossary_test.dart`: the
page draws every term in the three stories and, under them, the heading "Objects" with
cards; a tap on "beside" in a case opens the term, and a tap on the object after it opens
that object's card; an object word links to its object and "in" to its term, while the
area's name stays plain. `test/widgets/link_shade_test.dart` (2026-12-07): the line of
every barred rule of every Christmas pack case links exactly its areas and objects in
every language; a tap on an area of a rule line lights its squares and opens its card;
the shade is drawn behind a tappable word only, and leaves the height unchanged. `test/widgets/object_card_test.dart`: two pigs drawn
differently on one grid give two drawings on the card, one pig one, no case both.

## Open

- The copy of the 28 explanations other than Area and Grid and of the object cards (owner, TODO 112, 116 and 128).
- A guide to the objects of the open case (APP-UX-004, see "Objects").
- "Tap a statement to see the squares it allows" on the real map (TODO 17).

## Additions of 2026-12-01, second round

- **"Beside" says what a long object does** (GEN-047): its explanation gained the
  sentence "Someone on a long object is on it, not beside it." Proposed copy (TODO 116).
- **Looks at Christmas.** The term for statements about a group ("general": "with",
  "without") links in Christmas sentences too ("Everyone **with** a **scarf**");
  `test/data/glossary_test.dart` reads every statement of every shipped case in every
  story (1100 cases that day).
  "glasses" and "scarf" are plain bold words, as "hat" is: there is no term for a look.

## Additions of 2026-12-01, third round

- **Twenty-seven more object cards**, one for each long or cornered object of the plan of
  that evening (`docs/Settings.md`). They had no drawing that evening and showed a plain
  box; all are drawn since that night. (Until 2026-12-02 a card showed only the object's
  first drawing, lying across; see "Objects".)
- **Looks:** "hat", "glasses" and "scarf" are plain bold words in every mode now, and
  Christmas statements count boys and girls where the others count men and women, or
  males and females (owner, the evening of 2026-12-01; `docs/features/Modes.md`); the
  term "general" links in them as before. The statements read are those of the 1200
  cases.
