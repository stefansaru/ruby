# Requirements

Entry point to the requirements of Detective Sudoku (codename ruby). Written 2026-11-24.
The format follows amethyst (`docs/requirements/Requirements.md` there) and, for the
machine-checked register, pushy (`docs/requirements/GEN-nnn.md` there).

## Layers

| Layer | Prefix | Says | Lives in |
|---|---|---|---|
| Strategy | `STRAT-{MIS,VAL,OBJ,MKT,RSK}-nnn` | What the product must be, derived from mission, values, objectives, market and risks | [strategy_requirements/](strategy_requirements/) |
| App | `APP-{GAM,UX,PAY,ADS,PRV,ACC,L10N,AST,QAL}-nnn` | What the player-facing app must do | [app_requirements/](app_requirements/) |
| Process | `PROC-{CMT,TST,DOC,REL,CNT}-nnn` | How the work is done | [process_requirements/](process_requirements/) |
| Engine and generator | `GEN-nnn` | What the rules engine, solver and generator must guarantee; **each id is cited by a test and a test checks that** | [gen/](gen/README.md) |

Strategy requirements are carried by app, process and GEN requirements; each file links
to the ones that carry it. There is no normative layer (GDPR, store policy, WCAG as
numbered sources) yet; it is added when the legal and release work starts, and until
then an APP file's NORM line reads "derived".

## The GEN register

The rules of the game as the engine enforces them, the solver's guarantees (one
solution, no guessing, difficulty by technique) and the generator's gates are **not**
in the APP layer. They are in the [GEN register](gen/README.md), one file per id,
and `test/requirements_test.dart` fails when an id is not cited by a test or a test
cites an id that does not exist. Where a file on this page says "GEN register", that
is where the detail is. GEN ids are listed in the register's own index, not here,
so that there is one list to keep right.

## Naming

- Ids are unique across the project and **never reused or renumbered**. A retired id
  stays, marked ⛔, with a line saying what replaced it.
- Three digits, zero-padded. One file per id, named after the id.
- Other docs cite a requirement by id.

## Status

| Mark | Meaning |
|---|---|
| ✅ Done | Every acceptance criterion is met and, where it can be, tested |
| ⚠️ Partial | In force or partly built; the file says what is missing |
| ❌ Pending | Not built |
| ⛔ Retired | No longer a requirement; the file says why and what replaced it |
| 🟡 Built | Built and checked where a machine can check it, waiting for what only the owner can give: a judgement on a phone, approved copy, or art. The file's status line says which (since 2026-12-01) |

A status is a claim about the repository today. A requirement is not ✅ because the
code was written; it is ✅ when its criteria are checked. This register was written
on 2026-11-24, before the app existed, so nearly everything is ❌ and that is correct.
The statuses were revised the same day once the engine, the generator, the packs and
the tests existed: what a test or tool proves is ✅, what is built on the engine side
and waits for a screen is ⚠️, and each such file says what is still open.

## Which APP requirements a test must cite

Since 2026-12-01 an APP file whose behaviour a test can check carries the line
`**Checked by tests:** yes`. A test cites it as it cites a GEN id: the id at the
start of its name (`test('APP-GAM-015 a wrong piece ...'`), alone or after other ids.
`test/requirements_test.dart` fails when a marked file is cited by no test, when a
test cites an APP id whose file is not marked, when a retired id is cited, when a test
names an id that does not exist, and when this index and a file give different status
marks. *Why:* until then only GEN ids were held to their tests, and the APP files that
had tests named them in prose that nothing checked (owner: "make sure that the
architecture implements the requirements adequately", 2026-12-01).

## File format

App and process files: Tags, Status, then *Requirement*, *Why*, *Acceptance
Criteria* (checkboxes), *Implementation*, *Related Tests*, *Related Requirements*,
*Related Docs*. Strategy files: front matter (tags, status, strategic sources), then
*Intent*, *Requirement*, *Strategic Sources*, *Acceptance Criteria*, *Evidence*,
*Related Requirements*.

## Index

### Strategy

| Id | Title | Tags | Status |
|---|---|---|---|
| [STRAT-MIS-001](strategy_requirements/STRAT-MIS-001.md) | Fair Monetisation Without Ads: Paid Once, Everything Open | Mission, Monetisation, PlayerRespect | ⚠️ Partial |
| [STRAT-MIS-002](strategy_requirements/STRAT-MIS-002.md) | Every Case Is Fair | Mission, Fairness, Generator | ✅ Done |
| [STRAT-VAL-001](strategy_requirements/STRAT-VAL-001.md) | One Exact Meaning per Clue | Values, Clarity, Wording | ⚠️ Partial |
| [STRAT-VAL-002](strategy_requirements/STRAT-VAL-002.md) | Respect: No Gates, No Nags | Values, PlayerRespect | ❌ Pending |
| [STRAT-VAL-003](strategy_requirements/STRAT-VAL-003.md) | Our Own Work | Values, Originality, Legal | ⚠️ Partial |
| [STRAT-VAL-004](strategy_requirements/STRAT-VAL-004.md) | Simple Words, Simple Places | Values, Clarity, Content | ⚠️ Partial |
| [STRAT-OBJ-001](strategy_requirements/STRAT-OBJ-001.md) | Launch Content Floor | Objectives, Content | ⚠️ Partial |
| [STRAT-OBJ-002](strategy_requirements/STRAT-OBJ-002.md) | Gates Green Before Anything Ships | Objectives, Quality | ⚠️ Partial |
| [STRAT-MKT-001](strategy_requirements/STRAT-MKT-001.md) | Position: The Detective Puzzle That Plays Fair | Market, Positioning | ❌ Pending |
| [STRAT-MKT-002](strategy_requirements/STRAT-MKT-002.md) | Languages Where the Books Sold | Market, Localisation | ❌ Pending |
| [STRAT-RSK-001](strategy_requirements/STRAT-RSK-001.md) | Name and Trademark Check Before Listing | Risk, Legal, Release | ❌ Pending |
| [STRAT-RSK-002](strategy_requirements/STRAT-RSK-002.md) | Art Review Gate | Risk, Art | ❌ Pending |
| [STRAT-RSK-003](strategy_requirements/STRAT-RSK-003.md) | Bloodless Theme, Truthful Rating | Risk, Legal, Content | ❌ Pending |

### App — Gameplay

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-GAM-001](app_requirements/gam/APP-GAM-001.md) | Placing and Removing People | Gameplay, Core | ⚠️ Partial |
| [APP-GAM-002](app_requirements/gam/APP-GAM-002.md) | Accusation and Win Check | Gameplay, Core | ⚠️ Partial |
| [APP-GAM-003](app_requirements/gam/APP-GAM-003.md) | Notes per Suspect | Gameplay, Notes | ❌ Pending |
| [APP-GAM-004](app_requirements/gam/APP-GAM-004.md) | Auto-Eliminate Toggle | Gameplay, Notes, Settings | ❌ Pending |
| [APP-GAM-005](app_requirements/gam/APP-GAM-005.md) | Undo, Redo and Restart | Gameplay | ⚠️ Partial (undo and Start again built 2026-12-02; no redo) |
| [APP-GAM-006](app_requirements/gam/APP-GAM-006.md) | Hints on the Grid (rewritten 2026-12-01; until then "Hint Ladder") | Gameplay, Hints | 🟡 Built, copy proposed |
| [APP-GAM-007](app_requirements/gam/APP-GAM-007.md) | Hint Economy: One Coin Balance | Gameplay, Hints, Monetisation, Persistence | ⛔ Retired |
| [APP-GAM-008](app_requirements/gam/APP-GAM-008.md) | Tutorial | Gameplay, Onboarding | 🟡 Built, copy proposed |
| [APP-GAM-009](app_requirements/gam/APP-GAM-009.md) | Case Selection Without Gates | Gameplay, Progression | ⚠️ Partial |
| [APP-GAM-010](app_requirements/gam/APP-GAM-010.md) | Daily Case | Gameplay, Retention, v2 | ⛔ Dropped by the owner, 2026-12-11 |
| [APP-GAM-011](app_requirements/gam/APP-GAM-011.md) | Mistakes Are Not Punished | Gameplay, Tone | ⚠️ Partial |
| [APP-GAM-012](app_requirements/gam/APP-GAM-012.md) | Save and Resume a Case | Gameplay, Persistence | 🟡 Built, not judged (2026-12-13) |
| [APP-GAM-013](app_requirements/gam/APP-GAM-013.md) | Three Tellings: Detective, Cats and a Mouse, Christmas | Gameplay, Copy | 🟡 Built, copy proposed |
| [APP-GAM-014](app_requirements/gam/APP-GAM-014.md) | The Word Is "Square", and a Square Is "Column C, Row R" | Gameplay, Copy, Clarity | 🟡 Built, copy proposed |
| [APP-GAM-015](app_requirements/gam/APP-GAM-015.md) | Right or Wrong Is Shown at Once | Gameplay, Feedback, Accessibility | 🟡 Built, not judged |
| [APP-GAM-016](app_requirements/gam/APP-GAM-016.md) | The Magnifying Glass Finds the Last Square | Gameplay, Feedback, Motion | 🟡 Built, not judged |
| [APP-GAM-017](app_requirements/gam/APP-GAM-017.md) | The Player's Own Crosses, in X Mode | Gameplay, Notes, Input | 🟡 Built, not judged |
| [APP-GAM-018](app_requirements/gam/APP-GAM-018.md) | A Random Case Is Ready at Once | Gameplay, Performance, Generator | 🟡 Built, not judged |
| [APP-GAM-019](app_requirements/gam/APP-GAM-019.md) | The Person With One Square Left Is Next | Gameplay, Input, Flow | ⛔ Retired |

### App — User experience

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-UX-001](app_requirements/ux/APP-UX-001.md) | Labelled Columns and Rows (columns are numbers since 2026-12-01: superseded in that part by APP-UX-010) | UX, Clarity, Grid | ⚠️ Partial |
| [APP-UX-002](app_requirements/ux/APP-UX-002.md) | Clue Preview | UX, Clarity | ❌ Pending |
| [APP-UX-003](app_requirements/ux/APP-UX-003.md) | Plain, Exact Clue Wording | UX, Clarity, Content | ⚠️ Partial |
| [APP-UX-004](app_requirements/ux/APP-UX-004.md) | Glossary and Object Guide in the Game | UX, Clarity, Help | 🟡 Glossary and object cards built, copy proposed; no guide per case |
| [APP-UX-005](app_requirements/ux/APP-UX-005.md) | A Line of Story | UX, Tone, Content | ⚠️ Partial |
| [APP-UX-006](app_requirements/ux/APP-UX-006.md) | No Early Rating Prompt | UX, PlayerRespect | ❌ Pending |
| [APP-UX-007](app_requirements/ux/APP-UX-007.md) | A Clue List You Can Work With | UX, Gameplay | ⛔ Retired |
| [APP-UX-008](app_requirements/ux/APP-UX-008.md) | An Area Name Reads on Every Grid, and a Person Is a Head or a Letter (retitled 2026-12-01 and 2026-12-02) | UX, Art | 🟡 Built, not judged |
| [APP-UX-009](app_requirements/ux/APP-UX-009.md) | Fixed Fonts, One Face per Job | UX, Look, Licences | 🟡 Built, not judged |
| [APP-UX-010](app_requirements/ux/APP-UX-010.md) | Numbers Round the Grid | UX, Clarity, Grid, Settings | 🟡 Built, not judged |
| [APP-UX-011](app_requirements/ux/APP-UX-011.md) | Sound Effects, Dropped In | UX, Sound, Settings | 🟡 Built with the owner's files, not yet heard on a phone |
| [APP-UX-012](app_requirements/ux/APP-UX-012.md) | The Screens Drawn in the Game's Own Pixel Art | UX, Look, Art, Accessibility | 🟡 Built, not judged on a phone |
| [APP-UX-013](app_requirements/ux/APP-UX-013.md) | Objects of One Kind Read as Two Things | UX, Look, Art | 🟡 Built, not judged on a phone |
| [APP-UX-014](app_requirements/ux/APP-UX-014.md) | A Face Is Shown Whole, Without a Disc | UX, Look, Art, Accessibility | 🟡 Built, not judged on a phone |
| [APP-UX-015](app_requirements/ux/APP-UX-015.md) | Each Mode Has Its Own Look | UX, Look, Art, Modes | 🟡 Built, not judged on a phone |
| [APP-UX-016](app_requirements/ux/APP-UX-016.md) | An Object With a Back Turns It to the Nearer Wall | UX, Look, Art | 🟡 Built, not judged on a phone |
| [APP-UX-017](app_requirements/ux/APP-UX-017.md) | Three Doors on the Main Page: Detective, Cats, Christmas | UX, Modes, Navigation, Progression | 🟡 Built, not judged on a phone |
| [APP-UX-018](app_requirements/ux/APP-UX-018.md) | The Phone Buzzes on Taps and Placements | UX, Haptics, Settings | 🟡 Built, not felt on a phone |
| [APP-UX-019](app_requirements/ux/APP-UX-019.md) | One Pixel Size on the Grid: the Tiny Face on the Art's Pixel, Drawn Crisp | UX, Look, Art, Fonts | 🟡 Built, not judged on a phone |
| [APP-UX-020](app_requirements/ux/APP-UX-020.md) | Motion: Short, Skippable, Still With Reduced Motion | UX, Motion, Sound, Accessibility | 🟡 Built, not judged on a phone |
| [APP-UX-021](app_requirements/ux/APP-UX-021.md) | The Game Opens Without Blank Boxes: Launch Screen, Splash, Doors After Their Art | UX, Startup, Motion, Art | 🟡 Built without the video, not judged on a phone |
| [APP-UX-022](app_requirements/ux/APP-UX-022.md) | The Case's Number and Level Show When the Bar's Top Is Tapped (Its Title Until 2026-12-05) | UX, Clarity, Case screen | 🟡 Built, with 27 of the 31 place tops, not judged on a phone |
| [APP-UX-023](app_requirements/ux/APP-UX-023.md) | About: Who Made the Game, Its Version, a Link to the Studio | UX, Menu, Studio | 🟡 Built, not judged on a phone |
| [APP-UX-024](app_requirements/ux/APP-UX-024.md) | The Licences Page: the Game's Own, With a Search | UX, Menu, Licences | 🟡 Built, not judged on a phone |
| [APP-UX-025](app_requirements/ux/APP-UX-025.md) | No Case Titles: the Number, and the Find Once Solved | UX, Lists, Progression, Books | 🟡 Built, not judged on a phone |
| [APP-UX-026](app_requirements/ux/APP-UX-026.md) | A Tap on a Room's Name Opens Its Card and Says Who Cannot Be There | UX, Clarity, Grid, Modes | 🟡 Built, not judged on a phone |
| [APP-UX-027](app_requirements/ux/APP-UX-027.md) | A Case's Rules Are Plain Sentences Behind a Lightbulb | UX, Clarity, Copy, Case screen, Modes | 🟡 Built, not judged on a phone |
| [APP-UX-028](app_requirements/ux/APP-UX-028.md) | The Rules of Each Mode on Its Door, and Who Can Be on an Object on Its Card | UX, Clarity, Copy, Menu, Modes | 🟡 Built, not judged on a phone |
| [APP-UX-029](app_requirements/ux/APP-UX-029.md) | A Card Under the Grid Is Centred: the Head on Its Shape, the Words on the Head, Each Line on Its Mark | UX, Look, Case screen, Art | 🟡 Built, not judged on a phone |
| [APP-UX-030](app_requirements/ux/APP-UX-030.md) | Clean Sound: No Effect Cut Off, None Late, Few at Once | UX, Sound, Motion, Startup | 🟡 Built, not heard on a phone |
| [APP-UX-031](app_requirements/ux/APP-UX-031.md) | The Zoom Button Comes Into the Middle of the Bar, and Pulses While the Grid Is Pinched | UX, Motion, Case screen, Grid | 🟡 Built, not judged on a phone |
| [APP-UX-032](app_requirements/ux/APP-UX-032.md) | A Tap on a Square Nobody Can Take Says Why, in the Mode's Words | UX, Copy, Case screen, Modes | 🟡 Built, not judged on a phone |
| [APP-UX-033](app_requirements/ux/APP-UX-033.md) | In Landscape the Bar Stands on the Left, Its Buttons Upright, With No Art Above It | UX, Look, Landscape, Case screen, Navigation | 🟡 Built, not judged on a phone |
| [APP-UX-034](app_requirements/ux/APP-UX-034.md) | The Books Are Laid Out in HTML, Every Grid Square at Least 10 mm | UX, Books, Print, Look | 🟡 Built, not judged on paper |
| [APP-UX-035](app_requirements/ux/APP-UX-035.md) | The Book Door: a Printed Case Opened by Its Code | UX, Books, Main page, Navigation, Copy | 🟡 Built, not judged on a phone |
| [APP-UX-036](app_requirements/ux/APP-UX-036.md) | A Book Icon on the Bar of a Case That Is in a Printed Book, Opening a Card That Names the Volume, Edition and Case | UX, Books, Case screen, Copy, Navigation | 🟡 Built, not judged on a phone |
| [APP-UX-037](app_requirements/ux/APP-UX-037.md) | The Board in Three Levels of Shade: 8% in the Open, 20% Under Half a Roof, 32% Indoors, No Wall Shadows, and Lamps and Windows That Lift It to the Open Air's Level | UX, Look, Grid, Art | 🟡 Built, not judged on a phone |
| [APP-UX-038](app_requirements/ux/APP-UX-038.md) | The Board Drawn to the Style Guide: Objects Row by Row and Heads Last, Shadows Shaped and Lit, Reflections on Ice and Water, Floats, Flames, Creatures and Weather, Still With Reduced Motion | UX, Look, Grid, Art, Motion | 🟡 Built, not judged on a phone |
| [APP-UX-039](app_requirements/ux/APP-UX-039.md) | A Case Named by Its Number, Level and App Code, Never Its Title; "Book Code" During a Case Opens the Book Icon's Card, With "Play a Grid From a Book" | UX, Books, Case screen, Lists, Copy, Navigation | 🟡 Built, not judged on a phone |
| [APP-UX-040](app_requirements/ux/APP-UX-040.md) | A Filter on Each Mode's List: Location and Size Inside Each Level Tab, and "Hide Grids" | UX, Lists, Modes, Navigation, Persistence, Copy | 🟡 Built, not judged on a phone |
| [APP-UX-041](app_requirements/ux/APP-UX-041.md) | A Filter on the Book Page: Book, Edition, Difficulty, Location | UX, Books, Lists, Persistence, Copy | 🟡 Built, not judged on a phone |
| [APP-UX-042](app_requirements/ux/APP-UX-042.md) | A "Recent" Door First on the Main Page: the Last 200 Cases Played in Any Mode | UX, Main page, Navigation, Progression, Persistence, Copy | 🟡 Built, not judged on a phone |
| [APP-UX-043](app_requirements/ux/APP-UX-043.md) | Borders Without Black Lines: Walls, Low Edges and Soft Blends by the Two Areas' Kinds | UX, Board, Art, Readability | 🟡 Built, not judged on a phone |
| [APP-UX-044](app_requirements/ux/APP-UX-044.md) | Z-order 1: The Floors and Their Ground Under the Grid Lines | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-045](app_requirements/ux/APP-UX-045.md) | Z-order 2: The Grid Lines Under Everything That Stands | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-046](app_requirements/ux/APP-UX-046.md) | Z-order 3: A Train Car's Shell Under the Objects and the Heads Inside It | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-047](app_requirements/ux/APP-UX-047.md) | Z-order 4: The Shadows in One Layer, Under Every Object | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-048](app_requirements/ux/APP-UX-048.md) | Z-order 5: The Objects Row by Row, a Lower One Over a Higher One | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-049](app_requirements/ux/APP-UX-049.md) | Z-order 6: A Back Wall Under Every Object and Critter of Its Row | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-050](app_requirements/ux/APP-UX-050.md) | Z-order 7: A Front Wall Over Every Object and Critter of Its Row, Under Those of the Next | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-051](app_requirements/ux/APP-UX-051.md) | Z-order 8: Every Object and Critter in Front of the Walls Down the Board of Its Rows | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-052](app_requirements/ux/APP-UX-052.md) | Z-order 9: One Line's Walls in One Order | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-053](app_requirements/ux/APP-UX-053.md) | Z-order 10: A Critter in Depth Order, Under Every Head | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-054](app_requirements/ux/APP-UX-054.md) | Z-order 11: A Table's Tops Drawn With It, Not Cut by a Wall at Its Top | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-055](app_requirements/ux/APP-UX-055.md) | Z-order 12: Smoke Right After Its Object | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-056](app_requirements/ux/APP-UX-056.md) | Z-order 13: No Wall on the Board's Bottom Edge | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-057](app_requirements/ux/APP-UX-057.md) | Z-order 14: The Ski Lift's Cables Over Every Object, Under Every Head | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-058](app_requirements/ux/APP-UX-058.md) | Z-order 15: The Shade and the Lamps' Light Over the Room, Under the Heads | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-059](app_requirements/ux/APP-UX-059.md) | Z-order 16: A Hint's Lights and a Door Scene's Tinted Lines Over the Objects, Under the People | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-060](app_requirements/ux/APP-UX-060.md) | Z-order 17: The Openings the Borders Do Not Draw, Before Every Head | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-061](app_requirements/ux/APP-UX-061.md) | Z-order 18: A Head Over Everything Behind It | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-062](app_requirements/ux/APP-UX-062.md) | Z-order 19: An Object in Front of a Head Is Drawn Whole Over It | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-063](app_requirements/ux/APP-UX-063.md) | Z-order 20: A Wall in Front of a Head Covers at Most Its Lowest Quarter | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-064](app_requirements/ux/APP-UX-064.md) | Z-order 21: A Window Shows What Stands Behind It, Heads Included, Under Its Tint | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-065](app_requirements/ux/APP-UX-065.md) | Z-order 22: The Copy Behind a Window Is the Board's Own Drawing | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-066](app_requirements/ux/APP-UX-066.md) | Z-order 23: A Top Wall's See-through Face Shows the Chin Faintly | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-067](app_requirements/ux/APP-UX-067.md) | Z-order 24: Where a Head Is Whole Over Everything | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-068](app_requirements/ux/APP-UX-068.md) | Z-order 25: A Swimmer's Ripples Under Its Head, a Placement's Dust Over Its Foot | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-069](app_requirements/ux/APP-UX-069.md) | Z-order 26: The Weather Over the Objects and the Heads, Under the Crosses | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-070](app_requirements/ux/APP-UX-070.md) | Z-order 27: The Crosses Over the Heads, the Objects and the Walls | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-071](app_requirements/ux/APP-UX-071.md) | Z-order 28: A Hint's Marks, the Glass and the Celebration Over the Pieces | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-072](app_requirements/ux/APP-UX-072.md) | Z-order 29: The Tabs of the Area Names Over All the Board | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-073](app_requirements/ux/APP-UX-073.md) | Z-order 30: The Red X of a Wrong Piece Last | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-074](app_requirements/ux/APP-UX-074.md) | Z-order 31: While the Board Is Drawn, and Objects in Flight | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-075](app_requirements/ux/APP-UX-075.md) | Z-order 32: Things That Move Carry What They Hold | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-076](app_requirements/ux/APP-UX-076.md) | Z-order 33: The Door Scenes and the Book Pictures Keep the Same Order | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-077](app_requirements/ux/APP-UX-077.md) | A Critter's Shadow Right Under Its Feet; None for a Flyer | UX, Board, Art, Critters | 🟡 Built, not judged on a phone |
| [APP-UX-078](app_requirements/ux/APP-UX-078.md) | Z-order 34: Every Top Wall Stands Wholly Above Its Line | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-079](app_requirements/ux/APP-UX-079.md) | Z-order 35: A Table's Tops Rise Over the Board's Top Wall | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |
| [APP-UX-080](app_requirements/ux/APP-UX-080.md) | No Critter Drawn Cut at the Edge of Its Frame, No Part That Comes and Goes | UX, Board, Art, Critters | 🟡 Built, not judged on a phone |
| [APP-UX-081](app_requirements/ux/APP-UX-081.md) | Walls That Meet Join Into One Corner: No Opening Cuts a Corner | UX, Board, Art, Walls | 🟡 Built, not judged on a phone |
| [APP-UX-082](app_requirements/ux/APP-UX-082.md) | The Light of a Door or Window Covers Exactly the Opening as Drawn | UX, Board, Walls, Help | 🟡 Built, not judged on a phone |
| [APP-UX-083](app_requirements/ux/APP-UX-083.md) | Rating and Feedback: a Page With the Studio's Address, an Email With the Ticked Details, and Rate the Game | UX, Menu, Studio, Copy | 🟡 Built, not judged on a phone |
| [APP-UX-084](app_requirements/ux/APP-UX-084.md) | Share the Game: the Phone's Share Sheet With One Sentence and the Store's Link | UX, Menu, Copy | 🟡 Built, not judged on a phone |
| [APP-UX-085](app_requirements/ux/APP-UX-085.md) | The Store's Review Card Once, After the Tenth Solved Case | UX, Store, Progression, Persistence | 🟡 Built, not judged on a phone |
| [APP-UX-086](app_requirements/ux/APP-UX-086.md) | The Tutorial First for a Player New to a Mode | UX, Lists, Modes, Tutorial, Persistence | 🟡 Built, not judged on a phone |
| [APP-UX-087](app_requirements/ux/APP-UX-087.md) | A Glossary Word's Example: "Example:", the Lightbulb, the Sentence in Quotes | UX, Glossary, Books, Wording | 🟡 Built, not judged on a phone |
| [APP-UX-088](app_requirements/ux/APP-UX-088.md) | Z-order 36: A Head Behind a Wall Shows Through It | UX, Board, Art, Z-order | 🟡 Built, not judged on a phone |

### App — Purchase

Written 2026-11-25. The model is recommended and the owner has not yet confirmed the price
([Monetisation.md](../strategy/Monetisation.md)).

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-PAY-001](app_requirements/pay/APP-PAY-001.md) | One Purchase Unlocks Everything; No Ads Anywhere | Pay, Monetisation, PlayerRespect | ⛔ Retired |
| [APP-PAY-002](app_requirements/pay/APP-PAY-002.md) | The Free Part Is Fully Playable | Pay, Monetisation, PlayerRespect, Progression | ⛔ Retired |
| [APP-PAY-003](app_requirements/pay/APP-PAY-003.md) | Restorable, Works Offline, Price Before the Gate | Pay, Monetisation, Persistence, Honesty | ⛔ Retired |

### App — Advertising (retired 2026-11-25)

The game carries no ads (owner ruling 2026-11-25). Replaced by APP-PAY-001 (itself retired 2026-12-08; no ads is kept by STRAT-MIS-001).

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-ADS-001](app_requirements/ads/APP-ADS-001.md) | Banner | Ads, Monetisation | ⛔ Retired |
| [APP-ADS-002](app_requirements/ads/APP-ADS-002.md) | Rewarded Video for Hint Coins | Ads, Monetisation, Hints | ⛔ Retired |
| [APP-ADS-003](app_requirements/ads/APP-ADS-003.md) | Ads Never Interrupt, Never Touch Audio | Ads, PlayerRespect | ⛔ Retired |
| [APP-ADS-004](app_requirements/ads/APP-ADS-004.md) | Ad Unit Ids: Test by Default, Production at Release | Ads, Build, Security | ⛔ Retired |

### App — Privacy

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-PRV-001](app_requirements/prv/APP-PRV-001.md) | Consent Before the Ad SDK | Privacy, Ads, Legal | ⛔ Retired |
| [APP-PRV-002](app_requirements/prv/APP-PRV-002.md) | No Account, Data Stays on the Device | Privacy | ❌ Pending |
| [APP-PRV-003](app_requirements/prv/APP-PRV-003.md) | Privacy Policy and Age Handling | Privacy, Legal, Release | ❌ Pending |

### App — Accessibility

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-ACC-001](app_requirements/acc/APP-ACC-001.md) | Nothing by Colour Alone | Accessibility, Grid | ⚠️ Partial |
| [APP-ACC-002](app_requirements/acc/APP-ACC-002.md) | Tap Targets and Text Size | Accessibility, Layout, Tablets | ⚠️ Partial (the tablet type scale built 2026-12-09; two columns of cards pending) |
| [APP-ACC-003](app_requirements/acc/APP-ACC-003.md) | Screen Reader Labels | Accessibility | ❌ Pending |

### App — Localisation

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-L10N-001](app_requirements/l10n/APP-L10N-001.md) | All Player Text from Templates | Localisation, Engine, Content | ✅ Done |
| [APP-L10N-002](app_requirements/l10n/APP-L10N-002.md) | English First, A Language Only When Complete | Localisation, Release | ⚠️ Partial |
| [APP-L10N-003](app_requirements/l10n/APP-L10N-003.md) | Every Name Translated and Reviewed | Localisation, Content | ⚠️ Partial |
| [APP-L10N-004](app_requirements/l10n/APP-L10N-004.md) | The Books in Every Language of the Game | Localisation, Books, Content | ⚠️ Partial |
| [APP-L10N-005](app_requirements/l10n/APP-L10N-005.md) | The Book Prints Each Case's Code, the Same in Every Language | Localisation, Books, Content | ⚠️ Partial |

### App — Assets and art

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-AST-001](app_requirements/ast/APP-AST-001.md) | Pixel Art from Tracked Sheets and Prompts | Assets, Art, Pipeline | ❌ Pending |
| [APP-AST-002](app_requirements/ast/APP-AST-002.md) | Objects Read at a Glance | Assets, Art, Clarity | ❌ Pending |
| [APP-AST-003](app_requirements/ast/APP-AST-003.md) | Portraits Are Cosmetic Unless a Clue Says Otherwise | Assets, Art, Rules | ❌ Pending |
| [APP-AST-004](app_requirements/ast/APP-AST-004.md) | Floors Are Light, the Victim Lies Down, Tokens Leave Room for the Letter | Assets, Art | 🟡 Stopgaps |
| [APP-AST-005](app_requirements/ast/APP-AST-005.md) | The App Icon Reads When Small: a Question Mark and a Ruby | Assets, Art, Store | 🟡 Built, not judged |
| [APP-AST-006](app_requirements/ast/APP-AST-006.md) | The Art Comes in Periods: a Folder per Period over the Shared Drawings | Assets, Art, Grid | 🟡 Built, no period drawing yet |
| [APP-AST-007](app_requirements/ast/APP-AST-007.md) | The Books Show the Drawings the App Shows | Assets, Art, Books | ✅ Done |

### App — Quality

| Id | Title | Tags | Status |
|---|---|---|---|
| [APP-QAL-001](app_requirements/qal/APP-QAL-001.md) | Analyzer Clean, Tests Green | Quality, Process | ⚠️ Partial |
| [APP-QAL-002](app_requirements/qal/APP-QAL-002.md) | Every Shipped Case Is Replayed by Tests | Quality, Content, Fairness | ✅ Done |
| [APP-QAL-003](app_requirements/qal/APP-QAL-003.md) | Plays Offline | Quality, Platform | ❌ Pending |
| [APP-QAL-004](app_requirements/qal/APP-QAL-004.md) | A Hint Arrives Quickly | Quality, Performance | ❌ Pending |

### Process

| Id | Title | Tags | Status |
|---|---|---|---|
| [PROC-CMT-001](process_requirements/PROC-CMT-001.md) | Commit Gates | Process, Commit, Quality | ⚠️ Partial |
| [PROC-CMT-002](process_requirements/PROC-CMT-002.md) | Commit Only When Asked; Never the Working Folders | Process, Commit | ⚠️ Partial |
| [PROC-TST-001](process_requirements/PROC-TST-001.md) | Requirements Are Cited by Tests | Process, Testing, Traceability | ✅ Done |
| [PROC-TST-002](process_requirements/PROC-TST-002.md) | Manual Test Plan Before a Release | Process, Testing, Release | ❌ Pending |
| [PROC-DOC-001](process_requirements/PROC-DOC-001.md) | Rules Carry Their Reason and Date | Process, Documentation | ⚠️ Partial |
| [PROC-DOC-002](process_requirements/PROC-DOC-002.md) | One Source for Every Number | Process, Documentation | ⚠️ Partial |
| [PROC-REL-001](process_requirements/PROC-REL-001.md) | Release Builds | Process, Release, Build | ❌ Pending |
| [PROC-REL-002](process_requirements/PROC-REL-002.md) | The Listing Says Only What Is True | Process, Release, Marketing, Honesty | ❌ Pending |
| [PROC-CNT-001](process_requirements/PROC-CNT-001.md) | Cases Are Generated, Seeded and Never Hand-Edited | Process, Content, Generator | ⚠️ Partial |
| [PROC-CNT-002](process_requirements/PROC-CNT-002.md) | No Third-Party Content | Process, Content, Legal | ⚠️ Partial |
| [PROC-CNT-003](process_requirements/PROC-CNT-003.md) | Player-Facing Words Are Proposed First | Process, Content, UX | ❌ Pending |

### Engine and generator

See [gen/README.md](gen/README.md).
