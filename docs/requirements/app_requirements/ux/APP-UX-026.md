# APP-UX-026 — A Tap on a Room's Name Opens Its Card and Says Who Cannot Be There

**Tags:** UX, Clarity, Grid, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05; the area's card and the selected piece's line 2026-12-09)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**Nothing new is drawn on the grid.** A tap on the name of an area on the case grid (its tab, APP-UX-008, with `tabTouchSlack`, 4 px, round it; found where it is drawn, a tab moved off a head too):

- **opens the area's card** ("Area: House" over the glossary's explanation of an area, `AreaCard`; the area's squares lit through the grey, APP-UX-004), **in every mode**, and **never places or lifts a piece** nor puts a cross in X mode (since 2026-12-09, R15);
- and, when a rule of the case keeps **the selected piece** out of that room (GEN-071, the `barred` lines), a small note says **that one line**: "No reindeer can be here." for a reindeer, "Frosty cannot be here." for Frosty, nothing for anyone else (since 2026-12-09, R47; `barredForSelected` in `lib/screens/case_layout.dart`, the words of `Wording.barredHere`). The note is the screen's notice card (`NoticeCard`), above the statements, with its close button; any other move puts it away as it puts away any notice.
- **Not while a lesson's walkthrough leads**: there every tap is the one the step waits for, and a tap on a name is the square's under it.
- **Not on a printed map** (`onPaper`): a book has no taps.
- The square under a name is played by a tap below the name (the tab takes about the top quarter of the square of its wall). **The middle of a square is always the square's**: the slack round a tab stops a pixel short of it, and on a grid so small that a tab reaches half a square (squares under about 21 pixels, a 12 by 12 grid on a phone on its side) the tabs take no tap at all (the agent's decision, 2026-12-09: since a tap on a name no longer falls to the square, a tap in the middle of a top-left square must still place).

*Why (2026-12-09):* the campaign's R15 (B F02: in Cats a tap on "Diele", "Küche", "Bad" dropped the selected cat on the square under it, the first card being selected on opening), ruled "a) a tag tap always shows the area's card, in every mode"; R47 (F F10: moving Frosty onto the Town Hall said "Nessuna renna può stare qui. Frosty non può stare qui."), ruled "a) only the line that keeps the moved piece out". From 2026-12-05 to 2026-12-09 a tap on a name said every rule's line of the room, and a room no rule spoke of left the tap to the square under the name (docs/History.md).

## Why
Owner, 2026-12-05, after GEN-071 gave the Christmas cases their rules ("Rule line + area mark", English lines approved): asked how a room's own line should show, ruled "Tap a room's name": nothing new drawn on the grid; a tap on a room's name shows the lines that hold there. *Why the notice card* (the agent's reading): it is the game's small note, already under the grid and put away by the next move; a dialog would cover the grid the note speaks of. *Why the square under a name keeps its tap in other rooms* (the task's words, "keep existing behaviour for other rooms"): a name that has nothing to say must not take a square's tap away.

## Acceptance Criteria
- [x] A tap on a name opens the area's card in every mode and places nobody; with a reindeer or Frosty selected in a barred room, only that one's line (`test/screens/room_rules_test.dart`, `test/screens/round9_test.dart`, 2026-12-09)
- [x] Seen in a picture at 411 by 914 (`output/round_1205/rules/`, 2026-12-05)
- [ ] Judged on a phone by the owner

## Implementation
`AreaTab`, `areaTabs`, `areaTabAt` and `tabTouchSlack` in `lib/widgets/area_tabs.dart`, `CaseGrid.onTapAreaName` in `lib/widgets/case_grid.dart` (the painter draws the tabs from the same `areaTabs`, so a tap finds the tab where it is drawn); `_tapAreaName` in `lib/screens/case_screen.dart`; `barredForSelected` in `lib/screens/case_layout.dart`; `AreaCard` in `lib/widgets/term_picture.dart`.

## Related Requirements
- [GEN-071](../../gen/GEN-071.md) — the Christmas rules this note says
- [APP-UX-008](APP-UX-008.md) — the tabs of the area names
- [APP-GAM-017](../gam/APP-GAM-017.md) — X mode, whose tap a name with nothing to say leaves alone

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
