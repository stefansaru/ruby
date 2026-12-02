# APP-GAM-016 — The Magnifying Glass Finds the Last Square

**Tags:** Gameplay, Feedback, Motion
**Status:** 🟡 Built with a glass drawn by the game, not yet judged by the owner on a phone (written 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
When one piece is left to place, everybody else is on their own square and **exactly one square is still open on the board**, a magnifying glass pops in over that square after **five seconds in which the player does nothing**. Normally the piece is the silent one of the case (the victim, the mouse, what is lost, the wallet), the target; the rule is general: exactly one piece waits and all the others are right.

- **Never with a mistake on the board.** If anybody stands on a wrong square the glass does not appear.
- **Never as a hint.** The square is the one the board itself leaves: free, able to hold somebody, not crossed out. Where a case leaves more than one such square (more columns than people, say) there is no glass: it would give the square away.
- The glass **pops into existence** (from nothing, a little past its size, to its size, about a quarter of a second). It is a little over one square across inside its ring, so the square shows through the lens; the handle points down and to the right, or turns to where it stays inside the grid.
- **Anything the player does takes it away** and starts the five seconds again: a tap, scrolling the cards, pinching, the menu, the lamp. It is not shown while a hint is open, nor while the walkthrough of a lesson leads.
- A tap on the glass is a tap on the square under it: it places the selected piece as any tap does.
- **When the last piece is put on that square** the glass stays over it for a moment, **pops out**, and the piece then **pulses slowly** (up to a twelfth larger and back, once in about 1.6 seconds). The piece pulses also when the player did not wait for the glass.
- With the device's animations off the glass simply appears and goes, and the found piece has a steady gold ring instead of a pulse.
- The glass is enlarged with the grid when the grid is zoomed.

## Why
Owner, 2026-12-01: "When only one square remains, the magnifying glass should be shown on top of it, if everything is correct, after 5 seconds of inactivity. It should pop into existence. Please use that magnifying glass to overlay around the object or person that is being the victim or the target. ... If however, there is a mistake, then the magnifying glass should not appear." And of what follows: "a small animation, once the target is found the magnifying glass should pop out of existence, and then the target should pulsate slowly."

The agent's decisions where the words left room (2026-12-01): no glass where the board leaves several squares (the alternative, showing the square of the solution, would be a free hint); the pulse runs for about a minute and then rests (38 pulses; an animation without end keeps a phone drawing a solved board for as long as it lies open, and no test of the screen could come to rest); the piece pulses whether or not the glass was seen.

## Acceptance Criteria
- [x] The session says when and where: `CaseSession.lastPiece`, `lastSquare` (`test/engine/last_square_test.dart`: not with a mistake, not with two pieces left, for whoever is last; over every shipped case and lesson the square named is the one square the board leaves, 1180 of 1213 cases, and none is named in the 33 that leave several)
- [x] After five seconds without a touch, not before; a touch hides it and starts again; not during a hint or a walkthrough (`test/screens/magnifier_test.dart`)
- [x] Pop in with a little overshoot, linger, pop out, then the pulse; reduced motion (`test/screens/magnifier_test.dart`)
- [x] The handle turns at the edge of the grid (looked at: `output/shots/app_round/glass_corner_letters.png`)
- [ ] The drawing `assets/art/ui/magnifier.png` takes the place of the code-drawn glass (same geometry, `UiArt`; docs/Art.md 12.10; TODO 139)
- [ ] The owner judges the five seconds, the size, the pop and the pulse on a phone (TODO 137)

## Implementation
`CaseSession.lastPiece` and `lastSquare` in `lib/engine/session.dart`. `_restartIdle`, `_showGlass`, `_hideGlass`, `_targetFound` and the `Listener` round the screen in `lib/screens/case_screen.dart` (`idleBeforeGlass`, `glassLingers`, `pulsesWhenFound`). `CaseGrid.glass`, `glassPop`, `target`, `targetPulse`, `steady` and `_GridPainter._glass` in `lib/widgets/case_grid.dart`; the geometry of the glass in `lib/widgets/ui_art.dart`.

## Related Tests
`test/engine/last_square_test.dart`, `test/screens/magnifier_test.dart`.

## Related Requirements
- [APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md) — Right or Wrong Is Shown at Once
- [APP-GAM-006](../../app_requirements/gam/APP-GAM-006.md) — Hints on the Grid
- [APP-UX-011](../../app_requirements/ux/APP-UX-011.md) — Sound Effects

## Related Docs
- [Art.md](../../../Art.md) section 12.10
