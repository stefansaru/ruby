# APP-UX-015 — Each Mode Has Its Own Look

**Tags:** UX, Look, Art, Modes
**Status:** 🟡 Built, not judged on a phone (written 2026-12-02)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Christmas mode and cat mode each have a look of their own, laid over the one drawn kit of the screens (APP-UX-012); Detective mode keeps the kit as it is.

- **Christmas**: snowy pale-blue paper; snow, fairy lights and a holly sprig on a band of the wooden top bar; holly on the top corners of the hint note, snow with icicles on the top corners of the solved card; a winter-blue ink; an icy accent (the number discs of the lists).
- **Cats**: cream paper with faint paw prints; a ginger accent; a warm brown ink; a peeking cat on a band of the bar and one over each top corner of the hint note (the ginger tail stands in for the left one if its drawing is missing); on the solved card, a trail of paws along its top-left corner walking towards the paw prints on its top-right corner. (The peeking cats and the trail were cut on 2026-12-02; before that the bar had no band and the tail held the note's left corner.)
- **Where**: ornaments go on the top bar (a band of the same wood above the title, under the phone's own bar) and on the top corners of the hint note (and of the notices on its panel) and of the solved card. They **never cover the grid, a line of text or a button**, take **no touch**, say nothing to a screen reader and **do not move**.
- **What never changes with the mode**: the grid's border and crosses (`boardInk`), the fonts (APP-UX-009), the words, the board's art (already per mode).
- **No ornament shows a thing a case is about** (a Christmas lost thing; a mouse, kitten, fish or ball of wool).
- **A missing file is no ornament**: a drawing absent, or present but not listed in its mode's `ornaments.json` (a rejected one), leaves its place empty and the card as before; the bar's band is there only when a bar ornament is drawn.
- Text keeps a contrast of 4.5:1 on the paper, the cards, the accent and the plain ground of every mode.
- A drawing of the kit may be given per mode as `<name>_<mode>` (`panel_bar_christmas`, `paper_cat`); the game then takes it instead of `<name>`, with no code.

## Why
Owner, 2026-12-01: "update the theme for Christmas mode and for cat mode. We should change the background / border colours and add some kind of ornaments." The investigation (`output/progress/theme_investigation_2026-12-01.md`) offered three ways; the owner chose (c), colour tokens plus ornament sprites on the present kit, and answered the looks, the places (Q5), stillness (Q7), no yarn (Q6), Detective unchanged (Q8) and the grid unchanged (Q9) the same night. 2026-12-02: "Start now": Christmas complete, cats with what exists, the peeking cats slotted in automatically when they arrive.

The agent's decisions (2026-12-02, by looking at pictures at phone size): the bar's ornaments lie on a band of 32 pixels of the same wood above the title rather than over it, because the bar is full of buttons and its top is the phone's own bar; the corner ornaments are 30 pixels tall and rise 14 above their card into room left for them, so that the part on the card stays in its border; the bar's lights are repeated whole, not stretched, because stretched bulbs smear; the holly sprig sits on the band's left end (its prompt: "beside the title"). The cats' trail of paws (cut 2026-12-02) lies on the solved card's top-left corner, drawn whole at the corners' 30 pixels: with the prints on the top-right corner it reads as one cat walking over the card, and it keeps to the top corners the owner ruled; under the card's bottom edge it would need room of its own between the card and the statements, a new place the owner has not ruled on.

## Acceptance Criteria
- [x] The app takes the look of the mode chosen and changes it with the mode; Detective's theme is the one of before (`test/widgets/mode_look_test.dart`)
- [x] At 360x780 and 411x914, in every mode, on the case list, a case, the hint note and the solved card, no ornament covers the grid, text or a button, leaves the screen or takes a touch (`test/screens/mode_look_screens_test.dart`)
- [x] A missing or unlisted ornament leaves its place empty; a peeking cat takes its place when drawn and listed (`test/widgets/mode_look_test.dart`)
- [x] No ornament is named after a find; every place of the cats and of Christmas is filled by its first choice from the art as cut (`test/widgets/mode_look_test.dart`)
- [x] Contrast of 4.5:1 for the ink and the text on the paper, a card, the accent and the ground of every mode
- [x] Seen in pictures at phone size (`output/shots/themes/`, written by the screens test with RUBY_SHOTS)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md MT-36)

## Implementation
`ModeLook` (a `ThemeExtension`) and `withLook` in `lib/theme/mode_look.dart`; `lookFor`, `ornamentAt`, `BarOrnaments`, `CornerOrnaments` and the mode-aware `PixelAppBar`, `NineSlice`, `PaperBackground`, `UiIcon`, `PixelButton`, `PixelTabBar` in `lib/widgets/ui_art.dart`; `Art.ornament`, `Art.paperOf`, `Art.panelOf`, `Art.uiOf`, `readOrnaments` in `lib/widgets/art.dart`; `themeFor(look)` in `lib/screens/app_theme.dart` and the app listening to the mode and the art in `lib/main.dart`; each door of the main page and each mode's list in its own look (`HomeScreen`, `ModeListScreen`, APP-UX-017); the corners in `lib/screens/case_screen.dart` (`_hintBar`, `_messageCard`, `_solvedCard`; a case told in another mode than the menu's wraps itself in its own look).

## Related Tests
`test/widgets/mode_look_test.dart`; `test/screens/mode_look_screens_test.dart` (and its pictures).

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — The Screens Drawn in the Game's Own Pixel Art
- [APP-UX-009](APP-UX-009.md) — Fixed Fonts, One Face per Job

## Related Docs
- [features/Modes.md](../../../features/Modes.md)
- [features/Screens.md](../../../features/Screens.md)
- [Art.md](../../../Art.md) 12.16, 12.19
