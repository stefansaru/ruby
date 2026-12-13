# APP-GAM-014 — The Word Is "Square", and a Square Is "Column C, Row R"

**Tags:** Gameplay, Copy, Clarity
**Status:** 🟡 Built, copy proposed (written 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
One place on a grid is a **square** in every text a player reads: never tile, cell, spot, field or box. (The floor of a kitchen may have tiles; that is a floor.)

A square is named by its column and its row, both numbers, the column first: English **"column 2, row 3"**; with two grids the grid follows, "column 2, row 3 (Upstairs)". Each language says it its own way through one member of the wording, `Wording.square`; nothing else builds the name of a square for a player. A statement names a column the same way: "She was in **column 2**."

The lessons name squares through a placeholder, `{sq:D3}`, which the wording in use fills; the key inside it ("D3", "2:C2" on a second grid) is the lesson data's own notation and is never shown.

Kept as internal notation, read by nobody who plays: `CaseDef.cellLabel` and `colLabel` ("B3", "B") in error messages of the parser and the shipped-case check, in the tools (`tool/show_case.dart`), in the keys of lesson steps (`LessonStep.place(..., 'D3')`, `Spot.squares`) and in test output. The case text format stores numbers and did not change.

## Why
Owner, 2026-12-01: "We should use consistently the word 'Square'", and the ruling by question that a square is named "column 2, row 3" once columns are numbers (APP-UX-010): "B3" has no meaning on a grid without letters, and "2,3" does not say which number is the column.

The numbers a player counts by stand under the grid and on its left since 2026-12-13 (owner: "we can hide the grid numbers on the top and on the right, because the top row objects can protrude vertically. The grid can be left where it is today"; APP-UX-010): column 1 is still on the left, row 1 at the top, so "column 2, row 3" reads the same.

## Acceptance Criteria
- [x] `Wording.square` says "column C, row R" in English, and every card, hint and lesson asks it
- [x] No English string calls a square anything else (`test/lessons/lesson_words_test.dart` reads every English sentence of the catalogue, the glossary and the lessons, UK and US)
- [x] The lessons hold no square written as a letter and a number in what a player reads, in any story (`test/lessons/lesson_words_test.dart`)
- [ ] The owner approves the forms (TODO 128)

## Implementation
`WordingBase.square` and `EnCommon.squareName` in `lib/engine/lang/`; `EnUi.lessonWord` fills `{sq:...}`; `lessonText` in `lib/engine/lesson.dart` passes the key through. The card title is "Cora  ·  column 2, row 3" (`lib/screens/case_screen.dart`).

## Related Tests
`test/lessons/lesson_words_test.dart`, `test/engine/wording_test.dart` and `test/engine/edges_test.dart` (the sentences), `test/lang/layer_test.dart` (a square on two grids, UK and US).

## Related Requirements
- [APP-UX-010](../../app_requirements/ux/APP-UX-010.md) — Numbers Round the Grid
- [APP-UX-003](../../app_requirements/ux/APP-UX-003.md) — Plain, Exact Clue Wording

## Related Docs
- [GameRules.md](../../../GameRules.md)
- [process/AddingALanguage.md](../../../process/AddingALanguage.md)
