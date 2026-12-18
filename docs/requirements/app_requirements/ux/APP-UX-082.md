# APP-UX-082 — The Light of a Door or Window Covers Exactly the Opening as Drawn

**Tags:** UX, Board, Walls, Help
**Status:** 🟡 Built, not judged on a phone (written 2026-12-18, build 689)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
1. When a door or a window is lit (a tap on "door" or "window" in a statement, a long press on the opening with its card open below; APP-UX-004), the hole in the grey is exactly the opening as the board draws it: as wide as the opening (a door 4 to 60 art pixels of its square, a window 20 to 44, a door or window down the board as `sideOpening` places it) and as deep as the wall it cuts (a wall across from its cap to its foot, `acrossSpan`; a wall down the board its cap's width, `sideRect`). A car's window: its pane on the car's rim.
2. The light and the drawing take their place from one geometry (`BorderPainter.openingRect`, `StationPlan.windowRect`, read by `openingLight`), so that a wall moved again moves its light with it.
3. An opening neither the walls nor a car draw (a window on the board's bottom edge, which has no wall since 2026-12-18; one on the outline of the outdoors) keeps the band across its line (`openingSpot`).

## Why
Owner, 2026-12-18, on the phone (build 689, a Forest case, the Cabin's top wall with a closed door at column 4 and a window at column 6): when a door or window is lit, the light "appears to be slightly offset lower than the door/window"; "please add a requirement and test for the door/window highlight". The light was a band a third of a square deep centred on the line, the place of the walls before that day; since then every top wall stands wholly above its line (APP-UX-078) and a door down the board may move or shorten (APP-UX-081), so the band lay half under the opening.

## Acceptance Criteria
- [x] `test/widgets/opening_light_test.dart`: "APP-UX-082 the light of every door and window covers exactly the opening as drawn" (the first cases of every place of every pack: for every door and window the painter drew, the light equals the rect it drew it in, top walls, bottom walls, walls down the board and car windows each seen; fails on the main of before the fix).
- [x] Before and after: `output/scratch/more119/opening_light_before_after.png` (book-detective-03-25).
- [ ] Judged on a phone

## Implementation
`openingLight` in `lib/widgets/opening_light.dart`; `BorderPainter.openingRect` and `drawnOpenings` in `lib/widgets/border_paint.dart`; `StationPlan.windowRect` and `drawnWindows` in `lib/widgets/station_paint.dart`; `LessonSpots.openingRects` in `lib/screens/lesson_spots.dart`.

## Related Requirements
- [APP-UX-004](APP-UX-004.md) — the glossary and the cards, the light of what they speak of
- [APP-UX-078](APP-UX-078.md) — every top wall wholly above its line
- [APP-UX-081](APP-UX-081.md) — a door down the board clear of the walls across
