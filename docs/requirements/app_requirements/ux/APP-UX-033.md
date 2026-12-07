# APP-UX-033 — In Landscape the Bar Stands on the Left, Its Buttons Upright, With No Art Above It

**Tags:** UX, Look, Landscape, Case screen, Navigation
**Status:** 🟡 Built, not judged on a phone (written 2026-12-07)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
When the screen is wider than it is tall (landscape: a phone on its side, a tablet or a TV), the bar that stands at the top of a screen in portrait (APP-UX-012) stands on the left edge instead, from the top of the screen to its bottom:

- **Always on the left**, whichever way the phone is turned; the back arrow at its top.
- **Its buttons upright** for the player (not turned with the bar), one under the other in the order they have in portrait from left to right: on a case and a lesson back, start again, X, undo, hint, menu, at equal distances (APP-UX-012), the way back to the whole grid coming into their middle while the grid is enlarged (APP-UX-031); on the other screens the back arrow (when there is one) at the top, the title, then the bar's other buttons (the menu) at the bottom.
- **The same buttons**: each 48 by 48 or more, with the same tooltips, keys and semantics as in portrait; a tap on the bar between its buttons still shows the case's line (APP-UX-022).
- **On every screen that has the bar**: the main page, each mode's list, a case, a lesson, the glossary, the licences and a licence's page.
- **The same wood in the mode's colours** (`panel_bar`, recoloured per mode, APP-UX-015), drawn as a tall nine-slice; without the art, Material's plain bar colour.
- **No art above it**: neither the mode's top (snow, garland, roof and cat) nor the strip of the case's place (APP-UX-015, APP-UX-022) is drawn in landscape. The bar is as wide as a portrait bar is tall without them (56 pixels).
- **The title, written sideways** along the bar, reading from bottom to top, when it fits whole between the buttons at its size; otherwise no title. A case and a lesson have no title on the bar, as in portrait.
- **The phone's own bars and cut-outs**: the wood runs under the status bar and round a notch or camera hole on the left edge, and the buttons stay clear of them (the bar is widened by the left inset and its buttons start under the top inset and end above the bottom one). On a phone too low for all its buttons at 48 apiece with room between, the buttons share the height evenly, never leaving the bar.
- **The rest of the screen fills the width left**: the grid and the cards of a case side by side (as before), a list with its level tabs across the top on a strip of the same wood, the glossary, and the main page's three doors side by side (`HomeScreen.row`: 28 pixels apart and above and below, at most one and a half times a door's portrait height).
- **The title** is written on every screen that has one at 780 by 360 and 914 by 411 in English (UK) and German ("Ruby Detective Sudoku", "Cats"/"Katzen", "Glossary"/"Glossar"); a long one, such as a licence page's package name, may be left out.
- **Portrait is unchanged.**

## Why
Owner, 2026-12-07: "regarding the landscape mode, when the app is switched to landscape, we should leave the top menu on the left side (in the same position relative to the screen), just rotate the buttons 90 degrees, and remove the place-specific artwork at the top. This would help save vertical space in landscape mode." Ruled the same day by multiple choice: the bar ALWAYS on the left, back arrow at the top; the buttons turned so they stand upright for the player, stacked top to bottom in the portrait order; on every screen with the top bar; the place-specific art band above the bar left out in landscape. Titles on screens that have one: written sideways along the bar, reading bottom to top, if it fits, else left out, chosen by the agent by looking at pictures. *Why:* in landscape a phone is 360 to 411 pixels tall; the bar with its art band took 88 to 120 of them from the grid.

*Why the tabs of a list go across the top of the page and not on the side bar* (the agent's choice, 2026-12-07): they are a row of words that would not stand upright in 56 pixels; on a strip of the same wood across the list they take 48 pixels, as under the portrait bar. *Why the doors side by side* (the agent's choice, 2026-12-07): one under the other beside the bar they were 63 pixels tall at 780 by 360, too low for their own title band (it overflowed, and did with the top bar before); side by side each is about 220 by 300 pixels with its heads. *Why a title sideways rather than shrunk*: the owner's ruling; in the pictures every screen's title fits whole at its size. *Why the buttons share the height on a too-low phone instead of scrolling*: a bar that scrolls hides a button; overlapping by a few pixels of their touch area at worst keeps every icon on screen.

## Acceptance Criteria
- [x] At 780 by 360 and 914 by 411, on the main page, a list, a case, a Christmas case with two grids, a lesson and the glossary, the bar is on the left from top to bottom, its buttons upright in the portrait order, each at least 48 by 48, and no mode top or place strip is drawn (`test/screens/landscape_bar_test.dart`)
- [x] Portrait unchanged: the bar at the top with its band (`test/screens/landscape_bar_test.dart`)
- [x] Each button of the side bar still works: back, start again, X, undo, hint, menu; the zoom button comes in (`test/screens/landscape_bar_test.dart`)
- [x] A notch on the left: the buttons clear it (`test/screens/landscape_bar_test.dart`)
- [x] Seen in pictures in English (UK) and German (`output/landscape/`, 2026-12-07)
- [ ] Judged on a phone by the owner

## Implementation
`barOnSide`, `BarScaffold`, `SideBar`, `SideBarSource`, `SideTitle` in `lib/widgets/side_bar.dart`; `PixelAppBar.side` in `lib/widgets/ui_art.dart`; `CaseBar.side` and `BarButtons.axis` in `lib/screens/case_bar.dart`; the screens' `BarScaffold` in `lib/screens/home_screen.dart`, `lib/screens/case_screen.dart`, `lib/screens/licences_screen.dart`, `lib/widgets/term_picture.dart` (the glossary); the doors side by side, `HomeScreen.row` in `lib/screens/home_screen.dart`; buttons that do not fit, `barSpread` in `lib/screens/case_bar.dart`.

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — the bar and its order
- [APP-UX-015](APP-UX-015.md) — the mode's colours and top
- [APP-UX-022](APP-UX-022.md) — the place strips; the case's line on a tap
- [APP-UX-031](APP-UX-031.md) — the zoom button in the bar's middle

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
