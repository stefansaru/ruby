# APP-UX-033 — In Landscape the Bar Stands on the Left, Its Buttons Upright, With No Art Above It

**Tags:** UX, Look, Landscape, Case screen, Navigation
**Status:** 🟡 Built, not judged on a phone (written 2026-12-07; the solved card amended 2026-12-08)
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
- **The rest of the screen fills the width left**: the grid and the cards of a case side by side (as before), a list with its level tabs across the top on a strip of the same wood, the glossary, and the main page's three doors one under the other, scrolling, no wider than 600 pixels, in the middle (since 2026-12-08, when the rules came onto the doors, APP-UX-017; from 2026-12-07 to 2026-12-08 side by side, `HomeScreen.row`).
- **The title** is written on every screen that has one at 780 by 360 and 914 by 411 in English (UK) and German ("Ruby Detective Sudoku", "Cats"/"Katzen", "Glossary"/"Glossar"); a long one, such as a licence page's package name, may be left out.
- **A hint's buttons are always seen** (2026-12-08): beside the grid the hint's bar may take up to seven tenths of the column (`sideHintShare`, `hintRoom` in `lib/widgets/side_bar.dart`), so its count, its sentence (scrolling inside the bar when long) and Previous and Next stand whole on the screen; the cards keep the rest. *Why:* with a third of a 360 to 411 pixel screen, a sentence of two lines and the count left no room for the buttons: at 780 by 360 Next was out of sight and the sentence cut in the middle of a line, and the hint could not be followed (exploratory campaign A, 2026-12-08).
- **Portrait is unchanged.**
- **The solved card's button is always seen** (owner, 2026-12-08). In landscape the solved card is compact: the rosette and the "Case solved" stamp sit in one short row beside the sentence (at three quarters of their size, three fifths on a narrower card; under the sentence only where the column is too narrow for both, as at 640 by 360), with less padding and no paw prints of the cats; the button ("Next case", "Next lesson", "Generate another", "Back to the cases") is pinned at the card's bottom; if the sentence is still too long it scrolls inside the card, cut at a whole line with the arrow of a lesson's tips under it (APP-GAM-008 A4). A lesson's tips scroll in the same card above the same pinned button. The card may take three quarters of the column beside the grid. Upright, the card is as before where it fits; where the room under the grid is lower than the full card (a small phone, 360 by 640) it is compact the same way and its button is pinned too.

## Why
Owner, 2026-12-07: "regarding the landscape mode, when the app is switched to landscape, we should leave the top menu on the left side (in the same position relative to the screen), just rotate the buttons 90 degrees, and remove the place-specific artwork at the top. This would help save vertical space in landscape mode." Ruled the same day by multiple choice: the bar ALWAYS on the left, back arrow at the top; the buttons turned so they stand upright for the player, stacked top to bottom in the portrait order; on every screen with the top bar; the place-specific art band above the bar left out in landscape. Titles on screens that have one: written sideways along the bar, reading bottom to top, if it fits, else left out, chosen by the agent by looking at pictures. *Why:* in landscape a phone is 360 to 411 pixels tall; the bar with its art band took 88 to 120 of them from the grid.

*Why the tabs of a list go across the top of the page and not on the side bar* (the agent's choice, 2026-12-07): they are a row of words that would not stand upright in 56 pixels; on a strip of the same wood across the list they take 48 pixels, as under the portrait bar. *Why the doors side by side* (the agent's choice, 2026-12-07): one under the other beside the bar they were 63 pixels tall at 780 by 360, too low for their own title band (it overflowed, and did with the top bar before); side by side each is about 220 by 300 pixels with its heads. *Why a title sideways rather than shrunk*: the owner's ruling; in the pictures every screen's title fits whole at its size. *Why the buttons share the height on a too-low phone instead of scrolling*: a bar that scrolls hides a button; overlapping by a few pixels of their touch area at worst keeps every icon on screen.

*Why the solved card is compact in landscape* (owner, 2026-12-08, report: "input/1.png: in landscape mode, the button for next case is not visible"; a Romanian Christmas case solved at 914 by 411 showed the card cut off under its sentence, "Next case" below the screen's edge): the card sat in 42% of the screen's height (172 of 411 pixels) and scrolled as a whole, so the stamp, its 64-pixel row and a sentence of three lines pushed the button out of sight. Ruled the same day by multiple choice, "Compact card, button always seen": "in landscape the ribbon and the 'Caz rezolvat' stamp sit in one short row beside the sentence, and the 'Next case' button is pinned at the card's bottom; if the sentence is still too long it scrolls inside the card. Every screen size and language tested." *Why three fifths on a narrower card and the stamp above the sentence at 640 by 360* (the agent's choice, 2026-12-08, from the pictures): at 780 by 360 the column beside the grid leaves 234 pixels for the card's content, too few for the stamp at three quarters and a sentence of three words a line; at 640 by 360 it leaves 177, too few for any stamp beside a sentence. *Why no paw prints on the compact card*: they took 36 pixels from the sentence.

## Acceptance Criteria
- [x] At 780 by 360 and 914 by 411, on the main page, a list, a case, a Christmas case with two grids, a lesson and the glossary, the bar is on the left from top to bottom, its buttons upright in the portrait order, each at least 48 by 48, and no mode top or place strip is drawn (`test/screens/landscape_bar_test.dart`)
- [x] Portrait unchanged: the bar at the top with its band (`test/screens/landscape_bar_test.dart`)
- [x] Each button of the side bar still works: back, start again, X, undo, hint, menu; the zoom button comes in (`test/screens/landscape_bar_test.dart`)
- [x] A notch on the left: the buttons clear it (`test/screens/landscape_bar_test.dart`)
- [x] Seen in pictures in English (UK) and German (`output/landscape/`, 2026-12-07)
- [x] A solved case at 914 by 411, 780 by 360, 640 by 360, 1280 by 800 and 360 by 640, in all ten menu languages and all three modes: "Next case" and "Generate another" lie whole on the screen, a tap on their top, middle and bottom reaches them, and the tap moves on; a solved lesson with tips the same with "Next lesson" in English (UK), German and Romanian (`test/screens/landscape_solved_test.dart`, 2026-12-08)
- [x] In landscape the stamp stands beside the sentence; upright at 411 by 914 the card is as before (`test/screens/landscape_solved_test.dart`)
- [x] Seen in pictures in Romanian and Polish, Christmas and Detective, cases and a lesson with tips (`output/landscape_solved/`, 2026-12-08)
- [x] A hint beside the grid at 914 by 411, 780 by 360 and 640 by 360, in English (UK), Romanian and German, from an empty board and from a wrong piece: Previous and Next lie whole on the screen at every step and Next moves on (`test/screens/landscape_hint_test.dart`, 2026-12-08)
- [ ] Judged on a phone by the owner

## Implementation
`barOnSide`, `BarScaffold`, `SideBar`, `SideBarSource`, `SideTitle` in `lib/widgets/side_bar.dart`; `PixelAppBar.side` in `lib/widgets/ui_art.dart`; `CaseBar.side` and `BarButtons.axis` in `lib/screens/case_bar.dart`; the screens' `BarScaffold` in `lib/screens/home_screen.dart`, `lib/screens/case_screen.dart`, `lib/screens/licences_screen.dart`, `lib/widgets/term_picture.dart` (the glossary); the doors side by side, `HomeScreen.row` in `lib/screens/home_screen.dart`; buttons that do not fit, `barSpread` in `lib/screens/case_bar.dart`; the compact solved card, `SolvedCard.compact` and `SolvedCard.shortRoom` in `lib/screens/solved_card.dart` (the sentence in a `TipsBox`), `SolvedStamp.scale` in `lib/widgets/ui_art.dart`, its room in `lib/screens/case_screen.dart` (the `notices` column).

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — the bar and its order
- [APP-UX-015](APP-UX-015.md) — the mode's colours and top
- [APP-UX-022](APP-UX-022.md) — the place strips; the case's line on a tap
- [APP-UX-031](APP-UX-031.md) — the zoom button in the bar's middle
- [APP-UX-012](APP-UX-012.md), [APP-GAM-008](../gam/APP-GAM-008.md), [APP-GAM-018](../gam/APP-GAM-018.md) — the solved card, its button, a lesson's tips, "Generate another"

## Related Docs
- [features/Screens.md](../../../features/Screens.md)
