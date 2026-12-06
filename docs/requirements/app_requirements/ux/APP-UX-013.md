# APP-UX-013 — Objects of One Kind Read as Two Things

**Tags:** UX, Look, Art
**Status:** 🟡 Built, not judged on a phone (written 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Where an object has two drawings, the grid uses both, chosen from the case alone (`variantsOf` in `lib/widgets/art.dart`):

- **Drawn alike** means the same kind and, for a long or cornered object, lying the same way (across, down, or round the same corner): a bed across and a bed down are already different drawings.
- **In one area**, objects drawn alike take the first and second drawing in turn, in the reading order of their first squares: 1, 2, 1, 2...
- **Touching** objects drawn alike (a side shared, in any area, across a wall too) never show the same drawing. Where the order of the room would give a neighbour's drawing, the other is taken. One-square objects of a kind that touch, in a cluster of any shape, follow its first like the squares of a chessboard, so they always differ (since 2026-12-02; until then one between two earlier ones of both drawings repeated one). Two long objects of a kind never touch (GEN-056).
- **A second drawing that contradicts the room is not shown there** (owner, 2026-12-02: "indoor rooms use ONLY the long bench's first drawing"; `firstDrawingOnly` and `onlyFirstDrawing` in `lib/data/settings.dart`): the long bench's second drawing (the green iron park bench when this was ruled; a walnut bench with a red cushion since `objects_long_fine_3`, docs/Art.md 12.51, kept out of rooms indoors until the slim bench comes, TODO 249) never indoors, the corner bench's (a teal cafe booth) never outdoors, the hedge's (in white flower) never at Christmas. Each is long, so the one drawing is never seen twice side by side.
- **Long and cornered objects** have two drawings for each way (`wide/<name>_h1`, `_h2`, `_v1`, `_v2`, `_ne1` ... `_sw2`; docs/Art.md section 12). **One-square objects** have `objects/<name>.png` and, once drawn, `objects/<name>_2.png`; until a second drawing exists the one drawing is shown for both.
- **A one-square kind drawn three times** (since 2026-12-04, TODO 228; `oneSquareDrawings` in `lib/widgets/art.dart`): the control desk of the modern Engine (owner, 2026-12-04, problem 66: "modern locomotive controls in 1 tile, several variants, display with joystick, some panel with buttons"; ruling "Control desk + driver seat": three variants, drawn the same day, `input/new20`). In one area its objects take the first, second and third drawing in turn (1, 2, 3, 1...); a cluster of them is still a chessboard from its first (v, v + 1, v...), so touching ones differ. `objects/<name>_3.png` is variant 2. Every other kind keeps two. *Why:* the owner asked for several variants of the desk, and with two of three drawings shown the third would never be seen.
- **One answer everywhere**: the same case shows the same drawings on every phone, every visit and in the printed books, which draw their maps with the game's grid (`CaseGrid`). A hint is told on the game's own grid and so shows the same drawings as the board.
- **The glossary** and the books' lists of objects show the first drawing.

## Why
Owner, 2026-12-01: "when having multiple objects of the same kind in the same room, it is preferred to use both variants of that object" and "two objects of the same kind side by side ... drawn in different variants so they read as two things". Until that day a hash of the case id and the object's first square chose the variant of a long object, which gave neighbours the same drawing about half the time, and one-square objects had one drawing only.

Grouping by the way an object lies (the agent's decision, 2026-12-01): with the kind alone, a room with a bed across, a bed down and a bed across gives the two beds across the same drawing; by kind and way they differ.

Drawing is the view's business (the engine only knows which squares are one object, GEN-046), so the rule is an APP requirement and lives in `lib/widgets/`.

## Acceptance Criteria
- [x] In one area objects drawn alike alternate; a touching neighbour across a wall flips the order (`test/widgets/art_test.dart`)
- [x] No two touching objects drawn alike share a variant in the test room
- [x] **The long bench is drawn 0.45 of a square deep** (owner, 2026-12-06, problem 99, of its third drawing, `input/new30`, still 0.68 to 0.79 of a square deep where two fifths were asked; ruled "Keep, draw it thinner", no more art rounds): squeezed across, its length unchanged; every other straight long object stays 0.95 deep (`drawnDepth` in `lib/widgets/case_grid.dart`; `test/widgets/variants_test.dart`; seen in `output/round_1206/facing_long_bench.png`). *Why:* the owner asked three times for a slimmer bench (problems 99, "Redo everything"); the drawings came back too deep each time.
- [x] Indoors a long bench is always its first drawing; a cluster of chairs alternates; no two touching one-square objects of a kind share a drawing in any shipped case (`test/widgets/variants_test.dart`, 2026-12-02)
- [x] A one-square object shows `<name>_2` for variant 1 when it exists, and its one drawing otherwise
- [x] A kind drawn three times (the control desk) takes all three in a room, touching ones still differ; `<name>_3` is variant 2; the kinds listed as drawn three times are exactly those with a `_3` file (`test/widgets/variants_test.dart`, `test/widgets/art_test.dart`, 2026-12-04)
- [x] Seen in pictures (`output/shots/look/`)
- [ ] Second drawings of the one-square objects cut (`assets/art/objects/<name>_2.png`, the art agent's prompts of 2026-12-01)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md)

## Implementation
`variantsOf`, `Art.long`, `Art.object` in `lib/widgets/art.dart`; `_GridPainter._object` in `lib/widgets/case_grid.dart`.

## Related Tests
`test/widgets/art_test.dart` and `test/widgets/variants_test.dart` (APP-UX-013 tests), `test/data/mapping_test.dart` (the kinds shown in their first drawing only); the pictures of `test/screens/look_shots_test.dart`.

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — The Screens Drawn in the Game's Own Pixel Art
- [GEN-046](../../gen/GEN-046.md) — which squares are one object

## Related Docs
- [Art.md](../../../Art.md) section 12
- [Architecture.md](../../../Architecture.md)
- [Screens.md](../../../features/Screens.md)
