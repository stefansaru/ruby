# APP-ACC-002 — Tap Targets and Text Size

**Tags:** Accessibility, Layout, Tablets
**Status:** ⚠️ Partial (written 2026-11-24; the tablet's type built 2026-12-09, its case screen of two columns not yet)
**Checked by tests:** yes, since 2026-12-09 (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every control is at least 48 dp. On a grid too large for 48 dp squares on the device, the grid can be zoomed and panned. Clue text follows the system text size without clipping. On a tablet or a foldable's inner screen the type is larger, by the screen's shorter side, and the room is used.

## Why
A 9×9 grid on a 360 dp phone gives 40 dp squares before any margin; 'cumbersome' marking is a quoted complaint.

Tablets (owner, 2026-12-09, R04 b of the campaign report, `output/explore_campaign/REPORT.md`): on a 1024x1366 tablet the grid was capped at 706 px with 159 px empty each side and the statements about 14 px on cards 1000 px wide; a 4x4 grid had 155 px squares beside 14 px words; on a 10x10 the numbers were about 10 px and the tags 17 px; a foldable open (673x841) drew a 12x12 grid 385 px wide.

## Acceptance Criteria
- [ ] Controls meet 48 dp
- [ ] The largest shipped grid is playable on a 360 dp wide screen
- [ ] Clues remain readable at the largest system text size
- [x] **The type of a tablet grows with its shorter side** (owner, 2026-12-09, R04 b: "tablets: a type scale from the shorter side"): 1 up to a shorter side of 600 (every phone, upright or on its side, keeps its type), then 0.6 more for every 600 px, at most 1.4: 1.07 on a foldable open (673x841), 1.2 on an 800x1280 tablet either way up, 1.4 from a shorter side of 1000 (a 1024x1366 tablet). It multiplies the size the player chose for the phone (`typeScaleFor`, `TypeScale` over every screen in `lib/main.dart`, `lib/theme/scale.dart`). Every text set by the theme grows with it: the statements, the lists, the glossary, the bars, the menu. *Why the shorter side* (the owner's words): a tablet keeps one size whichever way it is held, and a phone on its side is still a phone. *Why 1.4 at most* (the agent's choice, by looking at pictures at 800x1280, 1280x800 and 1024x1366, 2026-12-09, `output/round9_tablet/`): the statements of a 1024-wide tablet are about 20 px, where they were 14; more would leave few words on a card's line once the cards stand in two columns. `test/screens/tablet_test.dart`
- [x] Drawings that set their own letters can read the same scale (`typeScaleOf(context)`): the glossary's pictures and object drawings do (APP-UX-004)
- [ ] **Above about 900 px wide, upright, the grid takes the whole width and the cards stand in two columns** (owner, 2026-12-09, R04 b: "above ~900 px wide the grid full width and the cards in two columns"; "on a nearly square screen the grid may take more height", the report). The test is `twoCardColumns(size)` in `lib/theme/scale.dart` (width 900 or more, and upright: on its side the case screen keeps its own layout, APP-UX-033). Left to the case screen's round of 2026-12-09, which owns `lib/screens/case_screen.dart` and `lib/widgets/case_grid.dart`
- [ ] The area tags and the numbers round the grid grow with the type (`typeScaleOf`), as the owner's R04 a and b ask ("text and tags grow"); the grid's own painter sets them, so they are left to the same round

## Implementation
Partly built (docs audit, 2026-12-03): the grid zooms and pans (`lib/widgets/zoom_view.dart`) and the icon buttons of the bars are at least 48 px (APP-UX-012). Not checked: text at the largest system size, and every control at 48 dp. Since 2026-12-09: `lib/theme/scale.dart` (`typeScaleFor`, `typeScaleOf`, `TypeScale`, `twoCardColumns`, `listColumns`), the app's builder in `lib/main.dart`.

## Related Tests
`test/screens/tablet_test.dart` (2026-12-09: the scale, the columns, pictures of tablets with RUBY_SHOTS).

## Related Requirements
- [APP-UX-001](../../app_requirements/ux/APP-UX-001.md) — Lettered Columns and Numbered Rows
- [APP-UX-017](../../app_requirements/ux/APP-UX-017.md) — the case lists in tiles on a wider screen (R23)
- [APP-UX-004](../../app_requirements/ux/APP-UX-004.md) — the glossary on a tablet

## Related Docs
- [TargetAudience.md](../../../strategy/TargetAudience.md)
- [features/Screens.md](../../../features/Screens.md)
