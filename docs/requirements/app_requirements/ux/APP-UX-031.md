# APP-UX-031 — The Zoom Button Comes Into the Middle of the Bar, and Pulses While the Grid Is Pinched

**Tags:** UX, Motion, Case screen, Grid
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
While the grids of a case are enlarged, the bar of the case screen shows the way back to the whole of them (`zoom-reset`, "Show the whole grid"), as before (APP-UX-012); now:

- **In the middle.** It stands between the X button and undo: with the back arrow there are three buttons on each side (back, start again, X | zoom | undo, hint, menu), at equal distances, so it is in the exact middle of the bar. Without a back arrow (a case opened as the first screen) it still stands between X and undo, the third of six: half a slot left of the middle (about 29 pixels at 360 wide, 33 at 411).
- **It comes in.** When the grid first becomes larger than its normal size, the other buttons slide from their even places without it to their even places with it while it grows from nothing and fades in, in the gap they leave: 260 ms, easing out (`BarButtons` in `lib/screens/case_bar.dart`). Its whole button takes a touch from the first frame.
- **It pulses while the grid is pinched.** While two fingers are changing the grid's size (`ZoomView.onScaling`, `lib/widgets/zoom_view.dart`), it swells gently to 1.12 times its size and back, 300 ms each way; it stops, at its own size, when the fingers stop or leave.
- **It goes.** When the grid is back at its normal size, by fingers or by a tap on it, it shrinks away and the others slide back, the same 260 ms backwards; then it leaves the bar.
- **Reduced motion** (the phone's setting, APP-UX-020): no slide and no pulse; it is simply there or not.
- A tap on it brings the whole grid back, as before; its key and tooltip are unchanged.

## Why
Owner, 2026-12-05: "the zoom in icon should appear in the middle of the icons in the top menu when we zoom in the image, currently it is off-centered. when it appears we should make like a small short simple animation of the other 6 icons moving to the sides to welcome the zoom icon which pulsates while you zoom in or out, when you zoom out completely this icon dissappears." Until then it popped in between start again and X, off the middle, and the others jumped. *Why between X and undo* (the coordinator's reading): with the back arrow six buttons are on the bar, so the seventh has three on each side only there. *Why 260 ms and a pulse of 1.12 every 600 ms* (the agent's choice within "small short simple"): the doors and the rows of APP-UX-020 take 160 to 600 ms; a larger swell would cross into the neighbours' room on a phone 360 wide, where the gaps are 3 pixels. *Why the pulse only while fingers change the size*: "pulsates while you zoom in or out"; a tap on it zooms out in 220 ms, too short to pulse. *Why the touch is the whole button while it grows*: a tap right after a pinch must not miss it.

## Acceptance Criteria
- [x] With the back arrow it is in the exact middle of the bar, three buttons each side; without, between X and undo (`test/screens/zoom_bar_test.dart`, 2026-12-05)
- [x] It comes in when the grid is enlarged, the others sliding aside, and goes when the grid is whole again, by fingers or by a tap on it (`test/screens/zoom_bar_test.dart`)
- [x] It pulses only while two fingers change the size (`test/screens/zoom_bar_test.dart`)
- [x] Reduced motion: there at once, no slide, no pulse (`test/screens/zoom_bar_test.dart`)
- [x] Frames at 0, 50 and 100% of its coming in, at 411 by 914 (`output/round_1205b/zoom/`, 2026-12-05)
- [ ] Judged on a phone by the owner

## Implementation
`BarButtons` (with `_BarLayout`) and `CaseBar.middle` in `lib/screens/case_bar.dart`; `zoomed`, `zooming` in `lib/screens/case_screen.dart`; `ZoomView.onScaling` in `lib/widgets/zoom_view.dart`.

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — the case bar and its order
- [APP-UX-020](APP-UX-020.md) — motion, reduced motion

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
