# APP-UX-001 — Labelled Columns and Rows

**Tags:** UX, Clarity, Grid
**Status:** ⚠️ Partial (2026-11-24; superseded in part on 2026-12-01 by [APP-UX-010](APP-UX-010.md): columns are numbers, the labels are on four sides and can be hidden)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every grid shows a number for each column (1 on the left) and for each row (1 at the top). Clues, hints and the solved screen refer to squares, rows and columns by these labels. On a multi-grid case each grid has its own name and its own labels. How the numbers are drawn, and the switch that hides them, is [APP-UX-010](APP-UX-010.md); how a square is named, [APP-GAM-014](../gam/APP-GAM-014.md).

(Until 2026-12-01: "a letter over each column (A from the left) and a number beside each row", and the title "Lettered Columns and Numbered Rows". The owner asked for numbers on both: `docs/History.md`.)

## Why
'Someone is in row 3 but the rows and columns aren't numbered so you don't know which way to start counting' is a quoted two-star review.

## Acceptance Criteria
- [ ] Labels are visible at every supported screen size
- [x] No clue wording uses an ordinal that depends on counting direction without the label
- [x] Hints name squares by column and row, both numbers ("column 2, row 3"; 2026-12-01, was "letter then number")

## Implementation
Wording side built (2026-11-24, columns as numbers since 2026-12-01): clue sentences name rows and columns by number, a square is named through `Wording.square` (`CaseDef.cellLabel`, "B3", is only a notation of the tools now), and on a two-grid case row and column sentences end "of her grid" / "of his grid" (GEN-024). The grid draws the numbers under the grid and on its left (four sides until 2026-12-13; `lib/widgets/case_grid.dart`, APP-UX-010). The hint text is proposed copy, not approved.

## Related Tests
`test/engine/wording_test.dart`, `test/data/packs_test.dart` (GEN-024).

## Related Requirements
- [APP-UX-003](../../app_requirements/ux/APP-UX-003.md) — Plain, Exact Clue Wording
- [STRAT-VAL-001](../../strategy_requirements/STRAT-VAL-001.md) — One Exact Meaning per Clue

## Related Docs
- [PainPointsAndConcepts.md](../../../strategy/PainPointsAndConcepts.md)
- [GameRules.md](../../../GameRules.md)
