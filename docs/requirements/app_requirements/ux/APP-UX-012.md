# APP-UX-012 — The Screens Drawn in the Game's Own Pixel Art

**Tags:** UX, Look, Art, Accessibility
**Status:** 🟡 Built, not judged on a phone (written 2026-12-01; the case bar's order and the undo arrow 2026-12-02; no title, the X button and equal distances 2026-12-04)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The interface of the game is drawn with its own pixel art (`assets/art/ui/`, docs/Art.md section 12.10), not with the stock Material look. What is drawn with which file:

| Where | File(s) |
|---|---|
| Behind every screen (case list, case, glossary) | `paper`, tiled at its own size, never stretched |
| The bar at the top of every screen (on the left in landscape since 2026-12-07, APP-UX-033), and the bar under the case list | `panel_bar` |
| The bar's buttons: back, start again, X, undo, hint, menu, back to the whole grid | `icon_back`, `icon_restart`, `icon_x_mode` / `icon_x_mode_on` (not drawn yet: `XModeStandIn` stands in, TODO 236), `icon_undo` (`PixelUndo` stands in while the art is not loaded), `icon_hint`, `icon_menu`, `icon_zoom_reset` |
| The tabs of the case list | `panel_tab` (the others), `panel_tab_selected` (the one on show) |
| The rows of a list: a solved case | `mark_solved`; a case not yet solved: `icon_next` |
| The menu's entries | `icon_heads`, `icon_letters`, `icon_grid_numbers`, `icon_sound_on` / `icon_sound_off`, `icon_vibration` (not drawn yet; Material stands in, TODO 222), `icon_language`, `icon_glossary`, `icon_licences` |
| The list of languages | `panel_card` |
| A person's card | `panel_card`; selected `panel_card_selected`; placed on its own square `panel_card_done`; the button for one more statement `icon_hint`, the lightbulb (owner, 2026-12-01 evening: "please use the lightbulb instead of plus sign for the panels"; `icon_more` no longer used); the line "Wrong square: ..." ("Incorrectly placed." until 2026-12-02) `mark_wrong_place` |
| A statement's mark | `mark_check_tick`, `mark_check_cross`, `mark_check_open`, at 20 px |
| A wrong piece's badge | none since 2026-12-03: the corner X is drawn in code (`paintWrongX`, APP-GAM-015); `mark_badge_cross` is no longer used, `mark_badge_tick` not since 2026-12-01, evening |
| The bar of a hint, a notice, the card of a lesson's step | `panel_hint`; Next `panel_button` with `icon_next`; Close `icon_close` |
| The primary buttons (Next, Next case, a random case) | `panel_button`, `panel_button_pressed` while pressed; a random case with `icon_dice` |
| The solved case | one button across the card, "Next case" or "Generate another" (owner, 2026-12-01 evening, problem 31: "Back to the list" went, the bar's back arrow does it); `panel_solved`, `ribbon` by the stamp, `stamp_green` with the words "Case solved" written over it at the stamp's tilt, the star burst `burst_1` to `burst_4` once |
| The magnifying glass | `magnifier` (APP-GAM-016) |

- **Every image falls back to the Material drawing of before** when its file is missing, or when the art has not been loaded: a missing asset never breaks a screen, and the game stays playable with no art at all.
- **The nine-slice panels take their insets from `assets/art/ui/panels.json`**, read once with the art; no inset is written into the code. A panel whose insets are missing falls back like a missing image. Panels are drawn at a third of their pixels (`UiArt.panelScale`), so a 192 px panel's border is as thick on screen as the drawn pixels of the other art.
- **Icons keep their words**: every icon button has the tooltip and the semantic label it had, from the wording layer (or, for Back, Flutter's own localised one); a mark that says something (fits, does not fit, solved) says it to a screen reader.
- **Touch targets stay at least 48 by 48 logical pixels** for every icon button, the drawn ones included.
- **Text on a panel or on paper is as readable as before**: dark text on the pale panels and paper, cream text on the dark bar, and every pairing has a contrast of at least 4.5:1 (3:1 for the large bold labels of a button), measured against the average of the panel's middle.
- **The art follows the device's reduced-motion setting**: with animations off, the star burst does not play and the stamp is simply there.
- **The case bar has no title and reads back, start again, X, undo, hint, menu, at equal distances** (owner, 2026-12-04: "we should remove the title from the top menu, because it is already too crowded. the buttons should be distributed evenly at even distances"; the X button "to the left of the Undo", APP-GAM-017): the same room between every two buttons and at both ends of the bar (`CaseBar`, `lib/screens/case_bar.dart`). The title shows under the bar for a few seconds when the bar's top is tapped (APP-UX-022). While the grids are enlarged, the way back to the whole of them stands in the middle of the bar, between X and undo, and the room is shared out again, the others sliding aside for it (since 2026-12-05, APP-UX-031; until then it popped in between start again and X). The undo arrow is faint and takes no touch when there is nothing to take back (APP-GAM-005); so is the X button while a lesson's walkthrough leads. Start again clears at once, with no question (owner, 2026-12-02: "No question, Undo is enough"); the card "Clear the board?" of 2026-12-01 is gone. From 2026-12-02 to 2026-12-04 the bar read `[back][start again]` title `[undo][hint][menu]` (docs/History.md).
- **Light only.** The game has no dark theme; paper and panels are the same in the phone's dark mode.

## Why
Owner, 2026-12-01: "please help me generate also the UI elements, that we could add in the game, in the same pixelated style" — buttons and icons, marks and badges, panels and frames, and the solved flourish; all four groups were chosen. Until then the board was pixel art and everything round it was stock Material, which read as two games.

The fallback rule is the one the board's art has had since its first round (`Art`: every look-up may answer null): a picture never decides whether the game can be played, and the tests, which load no art, keep testing the game.

**Light only**: the pixel art is drawn on cream paper; a dark version would need a second set of panels and paper that nobody has drawn, and the Material dark theme was never offered either (`themeFor` has no dark variant). Decided 2026-12-01; revisit if the owner asks for a night look.

**The case bar's order**: owner, 2026-12-04 (ruled by multiple choice): no title, back, start again, X, undo, hint, menu at equal distances; the bar had grown too crowded for a title once the X button came. It keeps the order of 2026-12-02 (Start again beside the back arrow, undo and hint under the right thumb), with X put left of undo. Until 2026-12-02: back, title, hint, start again, menu; until 2026-12-04: [back][reset] title ... [undo][hint][menu] (docs/History.md).

**A stand-in drawn in code** for the undo arrow (the agent, 2026-12-02, as the coordinator directed): the kit has no undo icon and a turned `icon_restart` would read as Start again beside it; `PixelUndo` draws a hooked arrow pixel by pixel in the kit's cream with its dark outline until `icon_undo` is drawn. It is not final art (docs/Art.md).

## Acceptance Criteria
- [x] Each UI widget falls back to its Material drawing when its file is missing (`test/widgets/ui_art_test.dart`)
- [x] `panels.json` is read and its insets applied; without insets a panel falls back
- [x] The solved flourish plays once, and not at all with reduced motion
- [x] Icon buttons are at least 48 by 48
- [x] Text on each panel and on paper meets the contrast above
- [x] Every place above uses its file, seen in pictures (`output/shots/ui_art/`)
- [x] The case bar reads back, start again, X, undo, hint, menu, each 48 pixels, at equal distances, with no title, 360 and 411 wide (`test/screens/undo_test.dart`, 2026-12-04; `output/shots/case_bar/`)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md)

## Implementation
`lib/widgets/ui_art.dart` (`UiArt` names and scale, `PixelAppBar` with its `leading`, `UiIcon`, `NineSlice`, `PaperBackground`, `PixelButton`, `PixelTabBar`, `BarOrnaments`, `CornerOrnaments`, `SolvedStamp`); `Art.panel` and the reading of `panels.json` in `lib/widgets/art.dart`; the screens in `lib/screens/` and `lib/widgets/walkthrough.dart`; the back arrow through `ActionIconThemeData` in `themeFor` (`lib/screens/app_theme.dart`); the undo stand-in `lib/widgets/pixel_undo.dart`.

## Related Tests
`test/widgets/ui_art_test.dart`; the pictures in `test/screens/look_shots_test.dart` and `test/screens/language_shots_test.dart`.

## Related Requirements
- [APP-UX-009](APP-UX-009.md) — Fixed Fonts, One Face per Job
- [APP-ACC-001](../acc/APP-ACC-001.md) — Nothing by Colour Alone
- [APP-GAM-015](../gam/APP-GAM-015.md) — Right and wrong placements
- [APP-GAM-016](../gam/APP-GAM-016.md) — The Magnifying Glass Finds the Last Square

## Related Docs
- [Art.md](../../../Art.md) section 12.10
- [Architecture.md](../../../Architecture.md)
- [Screens.md](../../../features/Screens.md)
