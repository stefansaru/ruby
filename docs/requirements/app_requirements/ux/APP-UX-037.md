# APP-UX-037 — The Rooms Indoors Lie in Shade: a 15% Dim, a Shadow Under Every Wall, and Lamps That Lift It

**Tags:** UX, Look, Grid, Art
**Status:** 🟡 Built, not judged on a phone (2026-12-10; the kinds that give light and the reach of a light are the agent's proposal; windows as lights and night not ruled)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A grid's rooms **indoors** are drawn in shade, and its outdoors as before. "Indoors" is what the place data says of the room (`AreaSpec.indoor`): a room the data does not know, or a place it does not know, is lit as the outdoors, and a case of no known place changes not at all. Drawn in one pass **over the floors, the walls and the objects and under everything a player reads or moves** (the hint's lit lines, the crosses, the people, the marks, the glass, the tabs; the board's order, APP-UX-008):

1. **The dim.** Every square indoors lies under a black layer **15% opaque** (`indoorDim`), the owner's figure. Mild on purpose: a lesson dims by about half what it does not light, and a hint's struck marks are faint; a strong dim would read as "ruled out" or "not now".
2. **The lights.** An object of a light kind that **stands indoors** (`lightKinds`: a lamp, a lantern, a fireplace, a stove; the places have no candle or chandelier) lifts the dim round it in a disc **1.6 squares** from the middle of the object (`lightReach`), fully at the middle and fading to nothing at its edge, and lays a **warm cream glow** over the lifted part (`lightGlow`, 22% at the middle, fading alike), on squares indoors only. A lamp or a lantern **outdoors lights nothing** by day, and must not glow into a room through its wall (the city's street lamps, seen 2026-12-10); a campfire is always outdoors, so it is not a light kind.
3. **The wall shadows.** On every square indoors, a strip **7% of a square** wide along its **top edge when a wall lies above it** and along its **left edge when a wall lies to its left** (`shadowShare`); the grid's outline is a wall too. Black at **28%** at the wall, fading to nothing across the strip (`shadowDepth`). Light from the top left, the convention of the heads and the objects, whose shadows fall down and right. **No shadow outdoors**: a fence or a hedge casts none (the owner's ruling, "shadows indoors only"). The shadows lie over the lifted dim: a lamp does not take them away.

The dim is drawn square by square (never as a path: a tab is a path, and the tests tell the tabs by it) in a layer of its own, from which each light cuts its disc. The books draw with the same `CaseGrid`, so a book made without `--reuse-pictures` carries the shade; the practice grid, a greyscale picture, carries it as grey. No place is at night (none of the 36 has a night floor or name); night, and a window on an outer wall letting daylight into the two squares behind it, are **not built**, waiting on the owner.

## Why
Owner, 2026-12-10, noon: "The inner walls separating areas should have thin grayed rectangles under and to the right of the walls separating areas, like shaded areas. The outside areas should be lit normally, but the indoor rooms should be shaded, and let's think of ways of adding light sources that un-dim / brighten a circular area somehow. Please investigate this concept. Are there any locations at night?" The investigation, with mock-ups, in `output/concepts/lighting_tall_2026-12-10.md`; the owner's ruling that afternoon: "let's do the lighting first: 15% dim, shadows indoors only." *Why the view and not the case text decides what is indoors:* it changes no rule, only the look; the engine reads no place data (GEN-023) and a line in every case for a look would make every pack again for nothing.

## Acceptance Criteria
- [x] The Kitchen and the Hall of the home lie indoors, the Garden and a room the place does not know do not; a place the data does not know is drawn as before
- [x] A shadow on the top of an indoor square under a wall and on the left of one right of a wall, on no square outdoors and on none mid-room
- [x] A lamp indoors is a light; a lantern outdoors and a chair are not
- [x] The painter dims every square indoors by 15%, cuts one disc per light out of the dim and draws one shadow strip per shadow; a grid with no room indoors gets no layer, no disc and no strip
- [x] Seen in pictures drawn with the art (the home, the cabin, the workshop, Grandma's)
- [ ] Seen on a phone
- [ ] The light kinds, the reach and the glow confirmed by the owner; windows and night ruled

## Implementation
`lib/widgets/grid_light.dart` (`GridLight.of`, `indoorAreas`, the constants `indoorDim`, `shadowShare`, `shadowDepth`, `lightReach`, `lightGlow`, `lightKinds`), pure and tested on its own; `paintShade` in the same file, called by `_GridPainter` in `lib/widgets/case_grid.dart` after the objects and before what a hint lights.

## Related Tests
`test/widgets/grid_light_test.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-015](APP-UX-015.md) — the colours of each mode
- [APP-GAM-006](../gam/APP-GAM-006.md) — what a hint lights, drawn over the shade

## Related Docs
- `output/concepts/lighting_tall_2026-12-10.md` — the investigation and the mock-ups (ignored by git)
