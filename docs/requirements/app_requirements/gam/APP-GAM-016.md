# APP-GAM-016 — The Magnifying Glass Finds the Last Square

**Tags:** Gameplay, Feedback, Motion
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01; the glass on the solved board and the handle's rule 2026-12-03)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
When one piece is left to place, everybody else is on their own square and **exactly one square is still open on the board**, a magnifying glass pops in over that square after **five seconds in which the player does nothing**. Normally the piece is the silent one of the case (what was stolen, what the cats found, what is lost; GEN-059), the target; the rule is general: exactly one piece waits and all the others are right.

- **Never with a mistake on the board.** If anybody stands on a wrong square the glass does not appear.
- **Never as a hint.** The square is the one the board itself leaves: free, able to hold somebody, not crossed out. Where a case leaves more than one such square (more columns than people, say) there is no glass: it would give the square away.
- The glass **pops into existence** (from nothing, a little past its size, to its size, about a quarter of a second). It is a little over one square across inside its ring, so the square shows through the lens. **The handle points away from the nearest edge or corner** (since 2026-12-03, `glassWay` in `lib/widgets/case_grid.dart`): across, to the east when the square is in the left half of the grid and to the west in the right half; down, to the south in the top half and to the north in the bottom half; a square in the very middle column or row takes east or south. A square at the bottom right has the handle to the north-west; the middle of a grid of five, to the south-east. Where the lens of a square on the grid's edge would reach past the outer wall, the glass moves inward by that much, so that **the whole glass is inside the board** (lens, ring and handle within the outer edge of the outer wall).
- **The solved board keeps the glass over the find** (owner, 2026-12-03, problem 46): once the case is solved, the magnifying glass lies over the square of the silent piece (what was stolen, what the cats found, what is lost), the **lens ringing the find** and the handle inward by the rule above. It takes the place of the white ring of the selected piece (no piece on a solved board has that ring) and of the steady gold ring of reduced motion. It stays as long as the board is solved: an undo or Start again takes it away. With the glass already there, it does not pop out when the last piece is placed: it stays; when the player did not wait for it, it is simply there once the case is solved. The find under it still pulses slowly, inside the lens.
- **Anything the player does takes it away** and starts the five seconds again: a tap, scrolling the cards, pinching, the menu, the lamp. It is not shown while a hint is open, nor while the walkthrough of a lesson leads.
- **It is heard going** (owner, 2026-12-03, of the sound `magnifier_out` that had no use: "Find a use for it": it plays when the idle magnifying glass hides again): when the player's act takes the glass away, `magnifier_out` plays, once. Not when the last piece is put on the square under the glass: that glass goes to the find, and the find is heard (`target_found`, `case_solved`). No sound for an act when no glass is shown.
- A tap on the glass is a tap on the square under it: it places the selected piece as any tap does.
- **When the last piece is put on that square** and the case is solved, the piece then **pulses slowly** under the glass (up to a twelfth larger and back, once in about 1.6 seconds). The piece pulses also when the player did not wait for the glass. (Until 2026-12-03 the glass popped out first; since then it stays, with no linger and no pop-out (`_targetFound`; (owner, 2026-12-03, on the docs audit: "Docs follow the code")).)
- With the device's animations off the glass simply appears, and the found piece does not pulse (until 2026-12-03 it had a steady gold ring; the glass says "found" now).
- The glass is enlarged with the grid when the grid is zoomed.

## Why
Owner, 2026-12-01: "When only one square remains, the magnifying glass should be shown on top of it, if everything is correct, after 5 seconds of inactivity. It should pop into existence. Please use that magnifying glass to overlay around the object or person that is being the victim or the target. ... If however, there is a mistake, then the magnifying glass should not appear." And of what follows: "a small animation, once the target is found the magnifying glass should pop out of existence, and then the target should pulsate slowly."

The agent's decisions where the words left room (2026-12-01): no glass where the board leaves several squares (the alternative, showing the square of the solution, would be a free hint); the pulse runs for about a minute and then rests (38 pulses; an animation without end keeps a phone drawing a solved board for as long as it lies open, and no test of the screen could come to rest); the piece pulses whether or not the glass was seen.

The glass on the solved board: owner, 2026-12-03, on `input/problem46.jpeg` (a solved case whose crown had a white disc round it): "Lens over the find, handle inward": the lens rings the find, the handle points away from the nearest edge or corner (find bottom-right, handle north-west) so that the whole glass is inside the board. The default for a square in the very middle (south-east) and moving the glass inward at the edge, rather than shrinking it, are the agent's decisions of that day: south-east is the way the drawing lies, and a smaller glass at the edge would make two sizes of glass. Diagonals only: the drawing is pixel art, and turned by 45 degrees for a straight handle it would blur.

## Acceptance Criteria
- [x] The session says when and where: `CaseSession.lastPiece`, `lastSquare` (`test/engine/last_square_test.dart`: not with a mistake, not with two pieces left, for whoever is last; over every shipped case and lesson the square named is the one square the board leaves, 1180 of 1213 cases, and none is named in the 33 that leave several, counted 2026-12-02 before the packs of 1800; the test asserts no count)
- [x] After five seconds without a touch, not before; a touch hides it and starts again; not during a hint or a walkthrough (`test/screens/magnifier_test.dart`)
- [x] Pop in with a little overshoot; once the case is solved the glass stays over the find and the find pulses (no linger, no pop-out since 2026-12-03); reduced motion: no pulse, the find lies still under the glass (`test/screens/magnifier_test.dart`; the test named "steady ring" until 2026-12-03, docs audit item 3)
- [x] The glass the player sends away is heard going (`magnifier_out`), the glass of the find is not (`test/screens/magnifier_test.dart`, 2026-12-03)
- [x] The handle points away from the nearest edge or corner, for every corner, every edge and the middle, and the whole glass stays inside the outer wall (`test/widgets/glass_test.dart`, 2026-12-03)
- [x] A solved board draws the glass over the find and no ring round any piece; an unsolved one does not (`test/widgets/glass_test.dart`); looked at with the find in each corner and the middle (`output/shots/grid_1203/`)
- [x] The drawing `assets/art/ui/magnifier.png` takes the place of the code-drawn glass when the art is loaded (same geometry, `UiArt`; docs/Art.md 12.10)
- [ ] The owner judges the five seconds, the size, the pop and the pulse on a phone (TODO 137)

## Implementation
`CaseSession.lastPiece` and `lastSquare` in `lib/engine/session.dart`. `_restartIdle`, `_showGlass`, `_hideGlass`, `_targetFound` and the `Listener` round the screen in `lib/screens/case_screen.dart` (`idleBeforeGlass`, `pulsesWhenFound`; `glassLingers` is gone since the glass stopped popping out, 2026-12-03). `CaseGrid.glass`, `glassPop`, `target`, `targetPulse`, `steady`, `glassWay`, `glassCentre` and `_GridPainter._glass` in `lib/widgets/case_grid.dart` (the solved board's glass: `_GridPainter.solvedGlass`, from `CaseSession.complete`, `solved` and the case's silent piece); the geometry of the glass in `lib/widgets/ui_art.dart`.

## Related Tests
`test/engine/last_square_test.dart`, `test/screens/magnifier_test.dart`, `test/widgets/glass_test.dart`.

## Related Requirements
- [APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md) — Right or Wrong Is Shown at Once
- [APP-GAM-006](../../app_requirements/gam/APP-GAM-006.md) — Hints on the Grid
- [APP-UX-011](../../app_requirements/ux/APP-UX-011.md) — Sound Effects

## Related Docs
- [Art.md](../../../Art.md) section 12.10
