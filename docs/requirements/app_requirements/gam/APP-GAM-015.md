# APP-GAM-015 — Right or Wrong Is Shown at Once

**Tags:** Gameplay, Feedback, Accessibility
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01; the line of the card amended 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A piece that is placed shows at once, in every level, whether it stands on its square: **green** when right, **red** when wrong.

- Letters view: the disc is green or red inside a thin white outline. Before it is placed a letter's disc on its card is **black** (since 2026-12-01; never the person's colour). The disc stands in the **middle of its square**, and the **ink** of the letter in the middle of the disc (within half a pixel and one pixel), not its text box.
- Heads view: the head is shown whole with no disc (APP-UX-014); once placed a thin **outline of green or red hugs its shape**, with white outside it so that it stands off a lawn. The silent piece keeps its gold edge inside the green or red.
- **No tick on a right piece** (owner, 2026-12-01). A **wrong** piece has a small badge, a white cross on red, at its lower right: that is the cue that does not rest on colour (APP-ACC-001). A right piece is a piece without a cross.
- The piece on the person's **card** shows the same green or red, and the same cross when wrong, once they are placed, so that card and grid agree.
- **The card of somebody on a wrong square ends with one line** (2026-12-02), in every story: "Wrong square: " and the **first reason the hint gives** for that placement (`wrongWhy`, `lib/engine/wrong_square.dart`, which the hint asks too):
  - a statement of theirs about their own square that is not true there, said denied with "there" after it: "Wrong square: she was not beside a fence there.";
  - somebody placed right in the same row or column, or touching in a no-touch case: "Wrong square: Beth shares row 2 with Anna.", "Wrong square: Beth shares column 3 with Anna.", "Wrong square: Beth is next to Anna.";
  - otherwise (a statement between two people, a liar case, or a square only the walk of a hint rules out): "Wrong square."

  It replaces "Incorrectly placed." and the sentence added to it when every statement had its tick, "Place on a different square that meets these criteria." Every language says it (`Wording.wrongSquare`).
- The game's crosses on squares nobody can use are **black**, in the one colour of the board's walls and border (`boardInk` in `lib/theme/palette.dart`), so that a theme changes both at once.

After a **wrong** placement the selection stays on the person just placed and the list does not scroll; after a right one the next waiting person is selected, as before.

The crosses on squares nobody can use any more come **only from people who are placed right**: a wrong piece would cross out a row and a column that are in fact free.

No ring marks two people who share a row or column any more: one of them is wrong and is red already.

## Why
Owner, 2026-12-01: "if a character is correctly placed, it should be shown using green background. If however it's incorrectly placed it should be shown using red background, and we shouldn't scroll automatically to the next available square." / "The letters in the game should have green background if placed correctly or red background if placed incorrectly." Ruled by question: always, at once, in every level; in heads view the ring.

The card follows the grid (the agent's choice; the owner's screenshot `input/problem19` shows the card in the person's colour, and the owner asked for green and red "in the game"). The alternative, the card keeping the person's colour, would show one person in two colours on one screen.

The one line, owner, 2026-12-02: "WRONG PLACEMENT TEXT: one line everywhere (every mode; replacing "Incorrectly placed." and the long Christmas variant "Place on a different square that meets these criteria."): "Wrong square: <first reason>" using the same reasons as the hint, e.g. "Wrong square: Beth shares row 2 with Anna." / "Wrong square: she was not beside a fence there." / short form "Wrong square." when no plain reason." English approved in principle; the exact sentences per kind are the agent's proposal of that day. The "long Christmas variant" was not Christmas's own: it was added in every story when all the statements had their tick, and it goes in every story. A statement that is not about the speaker's square alone ("in a row below Cora", "alone", "the only one on a chair") has no plain denial in eight languages; since 2026-12-02 it says whose statement it breaks, and about whom when it names somebody: "Wrong square: that breaks her statement about **Cora**." / "Wrong square: that breaks her statement." (approved by the owner the same day; until then the short form "Wrong square.", which the campaign sweep found in 477 cases with a statement broken, TODO 186). Its cross on the card says which one.

Crosses from right pieces only (the agent's decision): it tells the player nothing the red piece has not told already, and stops the grid from showing false crosses.

The ring for a clash is gone (the agent's decision): a green piece inside a red ring said two things at once.

Amended 2026-12-01 (evening), owner, on `input/problem29`..`31`: "We should not show the green ticks on the characters placed"; "The x on the map should be black, in the same colour as the border in case we change border colours"; in letters mode the letters on the cards are black, a placed disc green or red; the discs and their letters were not centred (problem 30); in faces mode "Outline hugging the face (Recommended)" was chosen. The tick badge went with the first; the **cross badge on a wrong piece stays** (the agent's decision: the owner dropped the green ticks only, and with no badge at all right and wrong would differ by colour alone, against APP-ACC-001; a red outline drawn dashed was the alternative, harder to see at the size of a square). What was before is in `docs/History.md`.

## Acceptance Criteria
- [x] The session decides: `CaseSession.misplaced`, `tap` and `crossedOut` (`test/engine/session_test.dart`)
- [x] A right piece and a wrong piece are told apart in both views by colour, and a wrong one by its cross, on the grid and on the card; a right one has no badge (`test/widgets/standing_test.dart`, `test/screens/magnifier_test.dart`)
- [x] A disc stands in the middle of its square within 0.5 px, and the ink of its letter in the middle of the disc within 1 px at several sizes (`test/widgets/ink_test.dart`)
- [x] The game's crosses are drawn in `boardInk`, the colour of the walls (`test/widgets/ink_test.dart`)
- [x] A wrong placement keeps the selection and scrolls nothing (`test/engine/session_test.dart`, `test/screens/hint_bar_test.dart`)
- [x] The line of a wrong square, word for word in English for each reason; its reason is the hint's on every wrong square of two cases; every language says it in every story (`test/engine/wrong_square_test.dart`); the card shows it (`test/screens/play_test.dart`)
- [x] The exact sentences of each reason in English approved (owner, 2026-12-02: "approved as written"; the seven drafts wait on TODO 142)
- [x] The sentence for a broken statement about others ("that breaks her statement about **Bea**") approved by the owner, 2026-12-02
- [ ] The owner finds green, red and the badges readable on every floor and on a 12 by 12 grid (TODO 127)
- [ ] A colour-blind palette is checked (TODO 20)

## Implementation
`Standing` and `paintPiece` in `lib/widgets/piece.dart`; the ink of the letters in `lib/widgets/ink.dart`; `boardInk` in `lib/theme/palette.dart`; `_GridPainter` in `lib/widgets/case_grid.dart` and `_personCard` in `lib/screens/case_screen.dart` ask `CaseSession.misplaced`, and the card's line is `noticeWrongSquare` (`lib/engine/wording.dart`, from `wrongWhyOf` in `lib/engine/wrong_square.dart`); `CaseSession.tap` and `crossedOut` in `lib/engine/session.dart`.

## Related Tests
`test/engine/wrong_square_test.dart`, `test/engine/session_test.dart`, `test/widgets/standing_test.dart`, `test/screens/hint_bar_test.dart`, `test/explore/play_test.dart` (rule P3: crosses from right pieces only).

## Related Requirements
- [APP-ACC-001](../../app_requirements/acc/APP-ACC-001.md) — Nothing by Colour Alone
- [APP-UX-008](../../app_requirements/ux/APP-UX-008.md) — A Person Is a Head or a Letter
- [APP-GAM-011](../../app_requirements/gam/APP-GAM-011.md) — Mistakes Are Not Punished
- [APP-GAM-006](../../app_requirements/gam/APP-GAM-006.md) — Hints on the Grid

## Related Docs
- [features/Hints.md](../../../features/Hints.md)
- [History.md](../../../History.md) (rings of colour on the grid, the ring for a clash)
