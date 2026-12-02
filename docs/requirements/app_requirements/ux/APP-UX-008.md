# APP-UX-008 — An Area Name Reads on Every Grid, and a Person Is a Head or a Letter

**Tags:** UX, Art
**Status:** 🟡 Built, not yet judged by the owner (written 2026-11-26, the second half rewritten 2026-12-01 and again that evening; the rings of a placed piece changed that night, APP-GAM-015; the first half rewritten 2026-12-02, and every tab see-through the same day)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**Area names (since 2026-12-02).** The name of an area is written on a tab hanging from its wall, drawn over the floors, the objects, the walls and the crosses, and **under the people, the doors and the windows**: a placed person, a door or a window is drawn over the tab.

- **Every tab is see-through** (35% opaque), over an object and over a bare floor alike, so that what is under it shows (owner, 2026-12-02, problem 35). Its white name is edged all round in the colour of the walls (`tabNameEdge`: eight ways, under a pixel), so that every stroke has a dark side whatever floor shows through. A printed map can keep its tabs solid: `CaseGrid.solidTabs`, apart from `onPaper` (which also changes the faces), set by the books (the agent's decision, 2026-12-02: a thin edge is lost in print).
- The name is never smaller than the **numbers round the grid** (`tabFontOf`: a sixth of a square, or the numbers' size when that is more; with the numbers off, the size they would have at their least). On a grid of ten by ten and more this is what sets it.
- A name too long for its stretch of wall is first set narrower (down to 60% of the face's width), and only then **cut with an ellipsis** at the end of the squares of that stretch; it is never shrunk below that size. The slanted end of the tab may reach a little past the last square.

Until 2026-12-02 the names were drawn after everything else, so that nothing covered one, and a long name was shrunk to fit (docs/History.md).

A person is shown as a head or as a letter, never both, and the same way on the grid and on the card. The player chooses in the menu; heads is the default and the choice is saved. Heads: the head inside a ring, with no letter. Every person, cat and Christmas character has a head of their own (since the evening of 2026-12-01), with a thin dark ring like the walls of the grid; somebody whose head is not drawn (the four reindeer today) is shown as their letter. The looks a statement can count (hat, glasses, scarf, the same in every mode) are seen in both views: laid over the head, or drawn into it, and as small white marks on a lettered disc. Letters: a disc of the person's colour with the letter. A thing to find (a wallet, a star) keeps its own drawing in both views. **The silent piece of the case** (the victim, the mouse, the thing to find) **has a gold ring** in every mode and both views, because a victim's head is an ordinary person's (owner, 2026-12-01) and nothing else would say which piece makes no statement. (Owner, 2026-12-01. Until then the requirement read "a pawn carries its letter": the whole pawn with the letter on a round spot on its body, over a faint tint; see docs/History.md.)

**Since the night of 2026-12-01 the rings above are those of a piece that waits**, that is of the card of somebody not placed (and of the printed books). Once placed, on the grid and on the card, the ring of a head or of a thing, or the whole lettered disc, is green when the piece is on its square and red when it is not, with a thin white outline and a tick or cross badge ([APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md)). The thin dark ring, the person's colour and the gold ring are not seen on the grid any more. *Why:* owner, 2026-12-01: "if a character is correctly placed, it should be shown using green background. If however it's incorrectly placed it should be shown using red background"; ruled by question: in heads view the ring.

## Why
Area names: owner, after the first build with art (input/problem6, 2026-11-26): the victim's pawn hid the name "Lake". Turned round by the owner, 2026-12-02, on the emulator's pictures (the Kitchen tab hid part of a door, L05_04; tabs covered a vase and a head, L02_03, L12_04; the text was tiny on 10x10 and larger): "ROOM TABS: placed people, doors and windows are drawn ABOVE the area-name tab; a tab lying over an object turns see-through (e.g. 35% opacity); on big grids (10x10 and larger) the tab keeps a minimum readable size (compute from the font, at least the size of the grid numbers) and the name is shortened (ellipsis) only if it would cover more than its square."

The least size applies on every grid, not only from ten by ten (the agent's decision, 2026-12-02): with the numbers on, their size is a little more than a sixth of a square on every grid, so the rule gives one size for both on any grid; a smaller grid on a small phone needs it as much as a large one. "Its square" was read as the squares of the stretch of wall the tab hangs from: a name on a stretch of two squares may use both. The edge on the name is the agent's (a white name on a see-through tab over a white plate could not be read in the pictures).

Every tab see-through: owner, 2026-12-02, on a farm case on the phone (`input/problem35.jpeg`, "The Secret Egg Basket"): "all the area tags shown on the grid should be semi-transparent, not just some of them, e.g. yard, pond, house, orchard and field tags should look transparent like the barn tag" (only the Barn's lay over an object, its hay). Until then a tab over bare floor was solid (docs/History.md). The edge went from four ways to eight the same day (the agent's decision): a solid tab no longer stands behind the name on a pale floor, and the diagonal strokes of a pixel face need their own dark side.

Heads or letters: owner, 2026-12-01: "showing both is hard to read". The dark ring: owner, the same evening: "We can use a dark circle around them, just like the grid border line color. This should make the characters easier to read." (Until then a head was cut from one of eight figures, two people could share it, and a ring of the person's colour told them apart: `docs/History.md`.) The gold ring is the agent's choice (TODO 122).

## Acceptance Criteria
- [x] The name tab is painted after the floors and objects and before the doors, windows and people; every tab is 35% opaque (`test/widgets/tabs_test.dart`, `test/widgets/art_test.dart`; every tab since 2026-12-02)
- [x] The white name stays readable on a see-through tab: edged all round in the walls' ink, which is more than 7:1 against white (`test/widgets/tabs_test.dart`); seen on a farm case of ten by ten (`output/shots/play_screen/1_bar_undo_off_farm_tabs.png`)
- [x] The name is never smaller than the numbers (`test/widgets/tabs_test.dart`)
- [ ] The owner finds the names readable on a 12 by 12 grid on a phone, and the see-through tabs clear (TODO 127)
- [x] A person is a head or a letter, never both; a thing stays its drawing (`test/widgets/art_test.dart`)
- [x] The grid and the card draw a person with the same function
- [x] The choice is in the menu on the case list and in a case, and is saved
- [x] The heads are drawn as heads, one per person, cat and character, and the looks are drawings laid over them (cut 2026-12-01; `test/widgets/art_test.dart`)
- [ ] The heads still owed are drawn: eight victims, eight mice, the bare cast with four reindeer, the cats without bows (TODO 121)
- [x] A look is seen on a head and on a lettered disc; what is seen on one of the Christmas cast is what the case says (`test/widgets/art_test.dart`)
- [x] The silent piece has its gold ring as a head, as a thing and as a letter while it waits (`test/widgets/art_test.dart`), and a green or red one once placed (`test/widgets/standing_test.dart`)
- [ ] The owner finds the gold ring, the looks and the marks on the discs readable (TODO 117, 122)
- [ ] The owner finds heads, rings and letters readable on every floor (TODO 110)
- [x] No two people of a case have the same head, so nothing is told by colour alone in the heads view (APP-ACC-001)

## Implementation
`_GridPainter.paint` in `lib/widgets/case_grid.dart` calls `_areaNames` after the crosses and before `_openings` and the people; `tabFontOf`, `tabSeeThrough` and `tabNameEdge` there. `pieceOf` and `Art.head` in `lib/widgets/art.dart` say how a person is shown; `paintPiece` and `PieceView` in `lib/widgets/piece.dart` draw it on the grid and on the card; `Progress.heads` in `lib/services/progress.dart` keeps the choice; `AppMenu` in `lib/screens/app_menu.dart` offers it. `letterSpot` is used only by the printed books.

## Related Tests
`test/widgets/tabs_test.dart` (the order, every tab see-through, the edge of the name, the least size), `test/widgets/art_test.dart` (people are drawn after the tabs; a person is a head or a letter), `test/screens/play_test.dart` (the menu switches to letters and back).

## Related Requirements
- [APP-ACC-001](../../app_requirements/acc/APP-ACC-001.md) — Nothing by Colour Alone
- [APP-AST-004](../../app_requirements/ast/APP-AST-004.md) — Floors Are Light, the Victim Lies Down, Tokens Leave Room for the Letter

## Related Docs
- [Art.md](../../../Art.md) sections 5 and 12
- [features/Modes.md](../../../features/Modes.md), "The menu, and heads or letters"
