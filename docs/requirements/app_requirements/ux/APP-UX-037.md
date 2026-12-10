# APP-UX-037 — The Rooms Indoors Lie in Shade: a 35% Dim, a Shadow Under Every Wall, and Lamps and Windows That Lift It Inside Their Room

**Tags:** UX, Look, Grid, Art
**Status:** 🟡 Built, not judged on a phone (2026-12-10; the kinds that give light and the reach of a light are the agent's proposal; the daylight through windows and the window seat ruled and built the same afternoon; night ruled out)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
A grid's rooms **indoors** are drawn in shade, and its outdoors as before. "Indoors" is what the place data says of the room (`AreaSpec.indoor`): a room the data does not know, or a place it does not know, is lit as the outdoors, and a case of no known place changes not at all. Drawn in one pass **over the floors, the walls and the objects and under everything a player reads or moves** (the hint's lit lines, the crosses, the people, the marks, the glass, the tabs; the board's order, APP-UX-008):

1. **The dim.** Every square indoors lies under a black layer **35% opaque** (`indoorDim`). The owner first asked for 15% and, shown the result, could not tell the difference: a grid that is all indoors is dimmed evenly and the eye adapts, so only the contrast of the strips and the lights shows. Of three strengths drawn side by side (15, 25, 35%, `output/scratch/variants/`) the owner chose 35% (2026-12-10, late afternoon). A lesson dims by about half what it does not light, so the dim stays well under that.
2. **The lights.** An object of a light kind that **stands indoors** (`lightKinds`: a lamp, a lantern, a fireplace, a stove; the places have no candle or chandelier) lifts the dim round it in a disc **1.6 squares** from the middle of the object (`lightReach`), fully at the middle and fading to nothing at its edge, and lays a **warm cream glow** over the lifted part (`lightGlow`, 42% at the middle since the strength was raised; 22% before, fading alike), on squares indoors only. **The light stops at the walls of its room** (owner, 2026-12-10, late afternoon, on the home's bottom window lighting the room next door: "please make sure that the lighting from the bottom window only lights up the room ... Please stop the light effect near the wall"; ruled for lamps too: "every light stops at its room's walls") **and goes on through a door** (ruled "Yes, through a door"): the disc is clipped to the squares of the light's own area and of every area a door in its wall opens onto (`GridLight.through`). A lamp or a lantern **outdoors lights nothing** by day, and must not glow into a room through its wall (the city's street lamps, seen 2026-12-10); a campfire is always outdoors, so it is not a light kind.
3. **The daylight** (ruled the same afternoon: "no night, just windows letting daylight in", and the window seat "should let light in too"). A **window drawn in a wall** (an `open` line) lets the day in when one side of the wall is a room indoors and the other the outdoors or the grid's edge, whichever side the line names it from; a window between two rooms, and a door, let none in. A **window seat** lets the day in from its outer wall (GEN-080), along both its squares. Each lifts the dim like a lamp, from the **middle of the wall it is in**, reaching `lightReach` into the room (half a square more for each square the window spans), with a **pale glow** (`dayGlowColour`) instead of the lamp's warm one (`lampGlowColour`), and like a lamp **inside its room and the rooms behind its doors only**.
4. **The wall shadows.** On every square indoors, a strip **7% of a square** wide along its **top edge when a wall lies above it** and along its **left edge when a wall lies to its left** (`shadowShare`); the grid's outline is a wall too. Black at **52%** at the wall, fading to nothing across the strip (`shadowDepth`; 28% at the first strength). Light from the top left, the convention of the heads and the objects, whose shadows fall down and right. **No shadow outdoors**: a fence or a hedge casts none (the owner's ruling, "shadows indoors only"). The shadows lie over the lifted dim: a lamp does not take them away.

The dim is drawn square by square (never as a path: a tab is a path, and the tests tell the tabs by it) in a layer of its own, from which each light cuts its disc. The books draw with the same `CaseGrid`, so a book made without `--reuse-pictures` carries the shade; the practice grid, a greyscale picture, carries it as grey. No place is at night (none of the 36 has a night floor or name) and **none will be**: the owner ruled night out on 2026-12-10, afternoon.

## Why
Owner, 2026-12-10, noon: "The inner walls separating areas should have thin grayed rectangles under and to the right of the walls separating areas, like shaded areas. The outside areas should be lit normally, but the indoor rooms should be shaded, and let's think of ways of adding light sources that un-dim / brighten a circular area somehow. Please investigate this concept. Are there any locations at night?" The investigation, with mock-ups, in `output/concepts/lighting_tall_2026-12-10.md`; the owner's ruling that afternoon: "let's do the lighting first: 15% dim, shadows indoors only."; later the same afternoon: "let's go with no night, just windows letting daylight in. Also please note that as i recall, there was a sofa window chair object, that should let light in too." *Why the view and not the case text decides what is indoors:* it changes no rule, only the look; the engine reads no place data (GEN-023) and a line in every case for a look would make every pack again for nothing.

## Acceptance Criteria
- [x] The Kitchen and the Hall of the home lie indoors, the Garden and a room the place does not know do not; a place the data does not know is drawn as before
- [x] A shadow on the top of an indoor square under a wall and on the left of one right of a wall, on no square outdoors and on none mid-room
- [x] A lamp indoors is a light; a lantern outdoors and a chair are not
- [x] A window lets the day in from the wall between a room and the outdoors, whichever side names it; not between two rooms, not a door; the window seat from its outer wall along both squares
- [x] A light reaches its own room and the rooms a door in its wall opens onto, and no other
- [x] The painter dims every square indoors by 35%, cuts one disc per light and per window out of the dim inside a clip to its room, glows warm for a lamp and pale for a window, and draws one shadow strip per shadow; a grid with no room indoors gets no layer, no disc and no strip
- [x] Seen in pictures drawn with the art (the home, the cabin, the workshop, Grandma's; the flats and the cat cafe with a window seat, the home with its windows; the three strengths side by side, `output/scratch/variants/`; before and after with the area names, `output/scratch/pair/`)
- [ ] Seen on a phone
- [ ] The light kinds, the reach and the glow confirmed by the owner

## Implementation
`lib/widgets/grid_light.dart` (`GridLight.of` with `indoor`, `shadows`, `lights`, `daylight`, `through`; `indoorAreas`; the constants `indoorDim`, `shadowShare`, `shadowDepth`, `lightReach`, `lightGlow`, `lightKinds`, `lampGlowColour`, `dayGlowColour`), the window seat's wall from `windowSeatWall` in `lib/widgets/facing.dart` (GEN-080); `paintShade` in the same file, called by `_GridPainter` in `lib/widgets/case_grid.dart` after the objects and before what a hint lights.

## Related Tests
`test/widgets/grid_light_test.dart`.

## Related Requirements
- [APP-UX-008](APP-UX-008.md) — the order of the board
- [APP-UX-015](APP-UX-015.md) — the colours of each mode
- [APP-GAM-006](../gam/APP-GAM-006.md) — what a hint lights, drawn over the shade
- [GEN-080](../../gen/GEN-080.md) — a window seat has its window on an outer wall, where the day comes in

## Related Docs
- `output/concepts/lighting_tall_2026-12-10.md` — the investigation and the mock-ups (ignored by git)
