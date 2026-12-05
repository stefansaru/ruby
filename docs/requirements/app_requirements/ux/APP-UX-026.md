# APP-UX-026 — A Tap on a Room's Name Says Who Cannot Be There

**Tags:** UX, Clarity, Grid, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
**Nothing new is drawn on the grid.** A tap on the name of an area on the case grid (its tab, APP-UX-008, with `tabTouchSlack`, 4 px, round it) shows a small note when a rule of the case keeps somebody of its cast out of that room (GEN-071, the `barred` lines): "No reindeer can be here." and/or "Frosty cannot be here.", one line each (`barredHereLines`, the words of `Wording.barredHere`). The note is the screen's notice card (`NoticeCard`, the one that says a placement is blocked or that something does not fit yet), above the statements, with its close button; any other move puts it away as it puts away any notice.

- **Only where a rule speaks.** A room no rule keeps anybody out of, and every room of a case with no `barred` line (every Detective and Cats case, a Christmas case with no reindeer or Frosty in its cast, every lesson), keeps the tap as it was: the square under the name is tapped (a piece placed or lifted, a cross in X mode).
- **Not while a lesson's walkthrough leads**: there every tap is the one the step waits for.
- **Not on a printed map** (`onPaper`): a book has no taps.
- The square under a barred room's name is still played by a tap below the name (the tab takes about the top quarter of the square of its wall).

## Why
Owner, 2026-12-05, after GEN-071 gave the Christmas cases their rules ("Rule line + area mark", English lines approved): asked how a room's own line should show, ruled "Tap a room's name": nothing new drawn on the grid; a tap on a room's name shows the lines that hold there. *Why the notice card* (the agent's reading): it is the game's small note, already under the grid and put away by the next move; a dialog would cover the grid the note speaks of. *Why the square under a name keeps its tap in other rooms* (the task's words, "keep existing behaviour for other rooms"): a name that has nothing to say must not take a square's tap away.

## Acceptance Criteria
- [x] A tap on a barred room's name shows its line(s); a tap on another room's name places a piece on the square under it, as before (`test/screens/room_rules_test.dart`, 2026-12-05)
- [x] Seen in a picture at 411 by 914 (`output/round_1205/rules/`, 2026-12-05)
- [ ] Judged on a phone by the owner

## Implementation
`AreaTab`, `areaTabs`, `areaTabAt` and `tabTouchSlack` in `lib/widgets/area_tabs.dart`, `CaseGrid.onTapAreaName` in `lib/widgets/case_grid.dart` (the painter draws the tabs from the same `areaTabs`, so a tap finds the tab where it is drawn); `_tapAreaName` in `lib/screens/case_screen.dart`; `barredHereLines` in `lib/engine/wording.dart`.

## Related Requirements
- [GEN-071](../../gen/GEN-071.md) — the Christmas rules this note says
- [APP-UX-008](APP-UX-008.md) — the tabs of the area names
- [APP-GAM-017](../gam/APP-GAM-017.md) — X mode, whose tap a name with nothing to say leaves alone

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
