# APP-UX-008 — An Area Name Reads on Every Grid, and a Person Is a Head or a Letter

**Tags:** UX, Art
**Status:** 🟡 Built, not yet judged by the owner (written 2026-11-26, the second half rewritten 2026-12-01 and again that evening; the rings of a placed piece changed that night, APP-GAM-015; the first half rewritten 2026-12-02, and every tab see-through the same day; the order of the board, tabs over the people, 2026-12-03)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**The order of the board (since 2026-12-03).** A grid is drawn in this order, each over the one before:

1. the numbers round the grid;
2. the **floor tiles**;
3. a **thin dark grey grid line** between the squares (`gridLineColor`, about a sixtieth of a square and never under one pixel), over the tiles, so that the squares show on every floor, pale ones (snow, ice, checks) too;
4. the **thick walls**;
5. the **objects** (reeds, beds, trees), over the grid lines and the walls;
6. what a hint's step lights (its rows, columns, squares, areas and objects);
7. the **crosses** (the game's and the player's), the **people and finds**, and the marks of a hint;
8. the **magnifying glass** (APP-GAM-016);
9. the **tabs with the area names**, over all of that, so that a name is never covered by a piece, a find, the glass or a lit outline;
10. the doors and windows, on the walls, over the tabs (they are thin bars on the wall line and hide no letter).

*Why:* owner, 2026-12-03, on `input/problem51.jpeg` (reeds cut by the faint lines of the squares, and no line to be seen on the snow): "Draw order: floor tiles; a thin dark grey grid line over the tiles; the thick walls; objects (reeds etc.); then heads and X's. Objects are drawn above the grid lines." The tabs over the pieces: the tutorial audit's A3 ("Area tags drawn above pieces, finds and lit outlines": the find over "Hall" at the end of lesson 1, over "Kitchen" at the end of lesson 14, outlines cutting "Lobby", "Market", "Living Room", Dee over "Station"), which the owner ruled "Apply all as proposed" on 2026-12-03. Where the glass and the doors go is the agent's decision of that day: the glass is a piece of the board like a head, so under the tabs; the doors stay over the tabs as the owner ruled on 2026-12-02.

**Area names (since 2026-12-02; their place in the order since 2026-12-03).** The name of an area is written on a tab hanging from its wall, drawn over the floors, the objects, the walls, the crosses, **the people, the finds, the glass and what a hint lights**, and under the doors and the windows. (From 2026-12-02 to 2026-12-03 the people were drawn over the tab.)

- **Every tab is see-through** (35% opaque), over an object and over a bare floor alike, so that what is under it shows (owner, 2026-12-02, problem 35). Its white name is edged all round in the colour of the walls (`tabNameEdge`: eight ways, under a pixel), so that every stroke has a dark side whatever floor shows through. A printed map can keep its tabs solid: `CaseGrid.solidTabs`, apart from `onPaper` (which also changes the faces), set by the books (the agent's decision, 2026-12-02: a thin edge is lost in print).
- The name is never smaller than the **numbers round the grid** (`tabFontOf`: since 2026-12-04 the numbers' own size, 8/34 of a square and never under 8.2, APP-UX-019; until then a sixth of a square, or the numbers' size when that was more). On a grid of ten by ten and more this is what sets it.
- A name too long for its stretch of wall is first set narrower (down to 60% of the face's width), and only then **cut with an ellipsis** at the end of the squares of that stretch; it is never shrunk below that size. The slanted end of the tab may reach a little past the last square.

Until 2026-12-02 the names were drawn after everything else, so that nothing covered one, and a long name was shrunk to fit (docs/History.md).

A person is shown as a head or as a letter, never both, and the same way on the grid and on the card. The player chooses in the menu; heads is the default and the choice is saved. Heads: the head whole, with no letter and no ring (APP-UX-014). Every person, cat and Christmas character has a head of their own (since the evening of 2026-12-01); somebody whose head is not drawn is shown as their letter (the four reindeer were until their heads were cut; every head is drawn since TODO 121 closed). The looks a statement can count (hat, glasses, scarf, the same in every mode) are seen in both views: laid over the head, or drawn into it, and as small white marks on a lettered disc. Letters: a disc with the letter, of the person's colour while it waits, black on the cards, one neutral colour once placed (APP-UX-014, 2026-12-03). A thing to find (a wallet, a star) keeps its own drawing in both views. **The silent piece of the case has a gold edge while it waits** as a lettered disc (letters view) and as the mouse's head; a thing to find drawn as itself (the ruby, a wallet, the star) has nothing round it, and no piece has an edge once placed (owner, 2026-12-03, on the docs audit: "Docs follow the code"); `pieceOf` in `lib/widgets/art.dart`). (Owner, 2026-12-01. Until then the requirement read "a pawn carries its letter": the whole pawn with the letter on a round spot on its body, over a faint tint; see docs/History.md.)

**Since the night of 2026-12-01 the rings above are those of a piece that waits**, that is of the card of somebody not placed (and of the printed books). Once placed, on the grid and on the card, the ring of a head or of a thing, or the whole lettered disc, is green when the piece is on its square and red when it is not, with a thin white outline and a tick or cross badge ([APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md)). The thin dark ring, the person's colour and the gold ring are not seen on the grid any more. **Since 2026-12-03 a placed head has no ring or outline at all**, and a wrong one a small X in its square's corner; a placed letter is on one neutral disc, right or wrong, without the white outline, and a wrong one has the same corner X (APP-GAM-015; owner, problem 47 and "Neutral disc + corner X"). *Why:* owner, 2026-12-01: "if a character is correctly placed, it should be shown using green background. If however it's incorrectly placed it should be shown using red background"; ruled by question: in heads view the ring.

## Why
Area names: owner, after the first build with art (input/problem6, 2026-11-26): the victim's pawn hid the name "Lake". Turned round by the owner, 2026-12-02, on the emulator's pictures (the Kitchen tab hid part of a door, L05_04; tabs covered a vase and a head, L02_03, L12_04; the text was tiny on 10x10 and larger): "ROOM TABS: placed people, doors and windows are drawn ABOVE the area-name tab; a tab lying over an object turns see-through (e.g. 35% opacity); on big grids (10x10 and larger) the tab keeps a minimum readable size (compute from the font, at least the size of the grid numbers) and the name is shortened (ellipsis) only if it would cover more than its square."

The least size applies on every grid, not only from ten by ten (the agent's decision, 2026-12-02): with the numbers on, their size is a little more than a sixth of a square on every grid, so the rule gives one size for both on any grid; a smaller grid on a small phone needs it as much as a large one. "Its square" was read as the squares of the stretch of wall the tab hangs from: a name on a stretch of two squares may use both. The edge on the name is the agent's (a white name on a see-through tab over a white plate could not be read in the pictures).

Every tab see-through: owner, 2026-12-02, on a farm case on the phone (`input/problem35.jpeg`, "The Secret Egg Basket"): "all the area tags shown on the grid should be semi-transparent, not just some of them, e.g. yard, pond, house, orchard and field tags should look transparent like the barn tag" (only the Barn's lay over an object, its hay). Until then a tab over bare floor was solid (docs/History.md). The edge went from four ways to eight the same day (the agent's decision): a solid tab no longer stands behind the name on a pale floor, and the diagonal strokes of a pixel face need their own dark side.

Heads or letters: owner, 2026-12-01: "showing both is hard to read". The dark ring: owner, the same evening: "We can use a dark circle around them, just like the grid border line color. This should make the characters easier to read." (Until then a head was cut from one of eight figures, two people could share it, and a ring of the person's colour told them apart: `docs/History.md`.) The gold ring is the agent's choice (TODO 122).

## Acceptance Criteria
- [x] The board is drawn in the order above: floors, grid lines, walls, objects, lit squares, crosses, people, glass, tabs, doors and windows (`test/widgets/board_order_test.dart`, `test/widgets/tabs_test.dart`, 2026-12-03); looked at on the board of problem 51 and on the last steps of lessons 1 and 14 (`output/shots/grid_1203/`)
- [x] Every tab is 35% opaque (`test/widgets/tabs_test.dart`; every tab since 2026-12-02)
- [x] The white name stays readable on a see-through tab: edged all round in the walls' ink, which is more than 7:1 against white (`test/widgets/tabs_test.dart`); seen on a farm case of ten by ten (`output/shots/play_screen/1_bar_undo_off_farm_tabs.png`)
- [x] The name is never smaller than the numbers (`test/widgets/tabs_test.dart`)
- [ ] The owner finds the names readable on a 12 by 12 grid on a phone, and the see-through tabs clear (TODO 127)
- [x] A person is a head or a letter, never both; a thing stays its drawing (`test/widgets/art_test.dart`)
- [x] The grid and the card draw a person with the same function
- [x] The choice is in the menu on the case list and in a case, and is saved
- [x] The heads are drawn as heads, one per person, cat and character, and the looks are drawings laid over them (cut 2026-12-01; `test/widgets/art_test.dart`)
- [x] The heads still owed are drawn: eight victims, eight mice, the bare cast with four reindeer, the cats without bows (TODO 121, done)
- [x] A look is seen on a head and on a lettered disc; what is seen on one of the Christmas cast is what the case says (`test/widgets/art_test.dart`)
- [x] The silent piece has its gold edge as the mouse's head and as a letter while it waits, none as a thing and none once placed (`test/widgets/art_test.dart`, `test/widgets/standing_test.dart`)
- [ ] The owner finds the gold ring, the looks and the marks on the discs readable (TODO 117, 122)
- [ ] The owner finds heads, rings and letters readable on every floor (TODO 110)
- [x] No two people of a case have the same head, so nothing is told by colour alone in the heads view (APP-ACC-001)
- [x] No two cats of a case have heads that look alike (tutorial audit A5, ruled "Apply all as proposed" by the owner, 2026-12-03: woman_01 and man_02 made Anna and Ben one cat in cat lesson 1, Anna and Bill in lesson 6). A cat's head is still chosen by its letter, a man's one further along than a woman's (`Art.catHeadNumber`, `catManShift`), so that each pair in `Art.catLookAlikes` falls to one letter and never meets in a case (the agent's decision: it needs no knowledge of the rest of the case). Checked over every cat lesson and cat case (`test/widgets/art_test.dart`, 2026-12-03); a new pair of look-alikes is added to the list, and the test says whether the shift still parts them.

## Implementation
`_GridPainter.paint` in `lib/widgets/case_grid.dart` draws the board in the order above (`_areaNames` after the people and the glass, before `_openings`; `gridLineColor` there); `tabFontOf`, `tabSeeThrough` and `tabNameEdge` there. `pieceOf` and `Art.head` in `lib/widgets/art.dart` say how a person is shown; `paintPiece` and `PieceView` in `lib/widgets/piece.dart` draw it on the grid and on the card; `Progress.heads` in `lib/services/progress.dart` keeps the choice; `AppMenu` in `lib/screens/app_menu.dart` offers it. `letterSpot` is used only by the printed books.

## Related Tests
`test/widgets/tabs_test.dart` (the order, every tab see-through, the edge of the name, the least size), `test/widgets/art_test.dart` (a person is a head or a letter), `test/widgets/board_order_test.dart` (the tabs and the people in their order), `test/screens/play_test.dart` (the menu switches to letters and back).

## Related Requirements
- [APP-ACC-001](../../app_requirements/acc/APP-ACC-001.md) — Nothing by Colour Alone
- [APP-AST-004](../../app_requirements/ast/APP-AST-004.md) — Floors Are Light, the Victim Lies Down, Tokens Leave Room for the Letter

## Related Docs
- [Art.md](../../../Art.md) sections 5 and 12
- [features/Modes.md](../../../features/Modes.md), "The menu, and heads or letters"
