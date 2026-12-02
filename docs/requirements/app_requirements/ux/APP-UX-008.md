# APP-UX-008 — Nothing Covers an Area Name, and a Person Is a Head or a Letter

**Tags:** UX, Art
**Status:** 🟡 Built, not yet judged by the owner (written 2026-11-26, the second half rewritten 2026-12-01 and again that evening; the rings of a placed piece changed that night, APP-GAM-015)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Area names are drawn after everything else on the grid, so no person, object or cross covers one.

A person is shown as a head or as a letter, never both, and the same way on the grid and on the card. The player chooses in the menu; heads is the default and the choice is saved. Heads: the head inside a ring, with no letter. Every person, cat and Christmas character has a head of their own (since the evening of 2026-12-01), with a thin dark ring like the walls of the grid; somebody whose head is not drawn (the four reindeer today) is shown as their letter. The looks a statement can count (hat, glasses, scarf, the same in every mode) are seen in both views: laid over the head, or drawn into it, and as small white marks on a lettered disc. Letters: a disc of the person's colour with the letter. A thing to find (a wallet, a star) keeps its own drawing in both views. **The silent piece of the case** (the victim, the mouse, the thing to find) **has a gold ring** in every mode and both views, because a victim's head is an ordinary person's (owner, 2026-12-01) and nothing else would say which piece makes no statement. (Owner, 2026-12-01. Until then the requirement read "a pawn carries its letter": the whole pawn with the letter on a round spot on its body, over a faint tint; see docs/History.md.)

**Since the night of 2026-12-01 the rings above are those of a piece that waits**, that is of the card of somebody not placed (and of the printed books). Once placed, on the grid and on the card, the ring of a head or of a thing, or the whole lettered disc, is green when the piece is on its square and red when it is not, with a thin white outline and a tick or cross badge ([APP-GAM-015](../../app_requirements/gam/APP-GAM-015.md)). The thin dark ring, the person's colour and the gold ring are not seen on the grid any more. *Why:* owner, 2026-12-01: "if a character is correctly placed, it should be shown using green background. If however it's incorrectly placed it should be shown using red background"; ruled by question: in heads view the ring.

## Why
Area names: owner, after the first build with art (input/problem6, 2026-11-26): the victim's pawn hid the name "Lake".

Heads or letters: owner, 2026-12-01: "showing both is hard to read". The dark ring: owner, the same evening: "We can use a dark circle around them, just like the grid border line color. This should make the characters easier to read." (Until then a head was cut from one of eight figures, two people could share it, and a ring of the person's colour told them apart: `docs/History.md`.) The gold ring is the agent's choice (TODO 122).

## Acceptance Criteria
- [x] The name tab is the last thing painted on a grid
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
`_GridPainter.paint` in `lib/widgets/case_grid.dart` calls `_areaNames` last. `pieceOf` and `Art.head` in `lib/widgets/art.dart` say how a person is shown; `paintPiece` and `PieceView` in `lib/widgets/piece.dart` draw it on the grid and on the card; `Progress.heads` in `lib/services/progress.dart` keeps the choice; `AppMenu` in `lib/screens/app_menu.dart` offers it. `letterSpot` is used only by the printed books.

## Related Tests
`test/widgets/art_test.dart` (tabs are painted after every image and disc; a person is a head or a letter), `test/screens/play_test.dart` (the menu switches to letters and back).

## Related Requirements
- [APP-ACC-001](../../app_requirements/acc/APP-ACC-001.md) — Nothing by Colour Alone
- [APP-AST-004](../../app_requirements/ast/APP-AST-004.md) — Floors Are Light, the Victim Lies Down, Tokens Leave Room for the Letter

## Related Docs
- [Art.md](../../../Art.md) sections 5 and 12
- [features/Modes.md](../../../features/Modes.md), "The menu, and heads or letters"
