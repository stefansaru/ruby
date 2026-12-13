# APP-UX-010 — Numbers Round the Grid

**Tags:** UX, Clarity, Grid, Settings
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01; two grids and the outer wall amended 2026-12-02; two sides only since 2026-12-13)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Columns and rows are both **numbered**: column 1 is on the left, row 1 at the top. Every grid shows small numbers in the face Tiny5 **under the grid (the columns) and on its left (the rows)** since 2026-12-13 (on all four sides until then), close to the grid, in a margin of about a quarter of a square per side; the margins over and to the right of the grid stay, empty, so the board keeps its place and size (a fifth until 2026-12-04; their size and margin since then: APP-UX-019). On a case with two grids each grid has its own numbers.

**Between two grids the row numbers are shown once** (2026-12-02): when the two grids of a case have the same number of rows and columns, they stand edge to edge (the left one at the right of its half, the right one at the left of its half) and the row numbers of the gap are drawn once, centred in it (by the left grid, on the edge of its box; the right grid draws none on its left). Two grids of different shapes keep their own numbers on both sides, as their rows do not line up. With the numbers off nothing is joined.

**Nothing on the outer wall covers a number** (2026-12-02): a door or a window on the grid's outer wall is set inward by half a wall and clipped at the wall's outer edge, so that no part of its drawing reaches into the margin.

The three-dots menu has a checked entry **"Grid numbers"**. Off: no numbers and no margin at all; the grid uses the full width. The choice is saved (key `grid_numbers`, on by default) and the case screen and the glossary's pictures follow it at once. **A lesson always shows the numbers**, whatever the switch says, and so does the glossary's picture of "Row and column": both explain the numbers.

**The numbers stand at an even distance** (2026-12-01, evening): the gap between the **ink** of each number and the outer edge of the grid's border is the same on both sides, and the numbers under the grid stand half-way between the edge of the box and the border. Those beside the grid keep the same gap to the border, so a number of two digits reaches further out. It is the ink that is placed, not the text box: Tiny5 draws its digits high in their box and at its left, which put the numbers under the grid nearly on its border (`inkBox` in `lib/widgets/ink.dart`, from the glyphs of the font file).

Where a square is on the screen follows from one class, `GridGeometry`: drawing, taps, the lit holes of a walkthrough, the zoom view and the tests all ask it.

This supersedes the lettered columns of [APP-UX-001](APP-UX-001.md).

## Why
Owner, 2026-12-01: "please let's use numbers instead of letters for columns. Let's use the same Tiny font as the room names, use smaller numbers besides the margins on both the top bottom left and right. So small numbers all around the grid, closer to the grid so they don't use up too much space. We should be able to toggle on or off the grid numbers from the three dot settings menu."

Lessons always show them (the agent's decision, 2026-12-01): lesson 1 says "Columns and rows have numbers" and lights a row and a column by number; with the numbers hidden that step would speak of something not on the screen. The alternative, following the switch in lessons too, was rejected for that reason.

With the numbers off a statement still says "column 2": accepted by the owner's ruling (the player can count from the left).

Owner, 2026-12-02, on the emulator's pictures (L10_01, "1 1" between the two grids of lesson 10): "TWO GRIDS (L10_01): between two grids the row numbers are shown once, centred in the gap (not "1 1")." And, as a bug to fix without asking: "a window overlaps the row number "4" (L05_04: windows/doors on the outer wall must not cover the margin numbers)". Only for grids of one shape (the agent's decision): with other shapes the rows of the two grids are at other heights and one column of numbers would be wrong for one of them; every two-grid case of the packs and lessons has two grids of one shape today. Edge to edge rather than measuring the gap (the agent's decision): the gap is then the two margins, its middle is the edge of the left box, and no grid has to know where the other one is.

Owner, 2026-12-01 (evening, `input/problem24.jpeg`): "please ensure that the numbers on the border of the grid appear at an even distance, roughly half the distance between left and the grid (or between right and the grid, or between top and the grid) so that the numbers under the bottom row appear at the same distance as the others. currently these are too close to the bottom border of the grid". The cause: the numbers were placed by their text box, and the wall is drawn across the grid's edge, half of it in the margin. Equal gaps on all four sides rather than every number centred in its margin (the agent's decision): beside the grid a centred "1" and a centred "12" would stand at two distances from the border.

Owner, 2026-12-13 (round 4 of the walls): "we can hide the grid numbers on the top and on the right, because the top row objects can protrude vertically. The grid can be left where it is today." The tall drawings of the top row rise over the column numbers (the tall-drawing rule, the posts of 2026-12-13); the numbers under and left of the grid are where a reader looks first. The empty margins are kept (the agent's reading of "the grid can be left where it is"): no layout shift, and the top row's drawings keep their room.

## Acceptance Criteria
- [x] Numbers under the grid and on its left in Tiny5, none over it or on its right, the margins unchanged (2026-12-13; four sides until then); the margin is 0.255 of a square per side, 0.31 on grids of ten and more (`GridGeometry.edgeOf`, APP-UX-019, 2026-12-04; 0.22 until then) and never under 10 logical pixels (`GridGeometry.minMargin`: on a grid of twelve by twelve on a phone a fifth of a square would not hold a number that can be read; the agent's addition)
- [x] The switch is in the menu on the case list and in a case, saved and restored (`test/screens/numbers_test.dart`)
- [x] Off: the margin is zero and a tap lands on the same square it is drawn on (`test/screens/numbers_test.dart`)
- [x] A lesson shows numbers with the switch off
- [x] The ink of the numbers is the same distance from the border on all four sides, within 1 px, at two sizes, measured on a drawn grid (`test/widgets/ink_test.dart`)
- [x] No test computes a square's place by a constant of its own (`grep` for `0.6` in `test/`)
- [x] Two grids of one shape meet and the row numbers between them are drawn once, on the joint; with the numbers off nothing is joined (`test/widgets/tabs_test.dart`, `test/screens/two_grids_test.dart`)
- [x] A door or window on the outer wall is drawn inside a clip that ends at the wall's outer edge (`test/widgets/tabs_test.dart`)
- [ ] The owner finds the numbers readable on a phone, on a 12 by 12 grid too (TODO 127)

## Implementation
`GridGeometry`, `CaseGrid.numbers`, `CaseGrid.joined` and `_openings` in `lib/widgets/case_grid.dart`; `share` in `CaseScreen.build`; `GridPicture.numbers` in `lib/widgets/term_picture.dart`; `Progress.gridNumbers` in `lib/services/progress.dart`; the entry in `lib/screens/app_menu.dart` (`Wording.gridNumbersLabel`); `CaseScreen` passes `lesson != null || Progress.gridNumbers.value`.

## Related Tests
`test/screens/numbers_test.dart`, `test/screens/zoom_test.dart`, `test/screens/lesson_test.dart`, `test/screens/two_grids_test.dart`, `test/widgets/tabs_test.dart`.

## Related Requirements
- [APP-GAM-014](../../app_requirements/gam/APP-GAM-014.md) — The Word Is "Square", and a Square Is "Column C, Row R"
- [APP-UX-009](../../app_requirements/ux/APP-UX-009.md) — Fixed Fonts, One Face per Job

## Related Docs
- [GameRules.md](../../../GameRules.md)
- [History.md](../../../History.md) (lettered columns, the wide margin)
