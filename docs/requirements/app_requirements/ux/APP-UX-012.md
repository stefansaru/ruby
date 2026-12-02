# APP-UX-012 — The Screens Drawn in the Game's Own Pixel Art

**Tags:** UX, Look, Art, Accessibility
**Status:** 🟡 Built, not judged on a phone (written 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The interface of the game is drawn with its own pixel art (`assets/art/ui/`, docs/Art.md section 12.10), not with the stock Material look. What is drawn with which file:

| Where | File(s) |
|---|---|
| Behind every screen (case list, case, glossary) | `paper`, tiled at its own size, never stretched |
| The bar at the top of every screen, and the bar under the case list | `panel_bar` |
| The bar's buttons: back, hint, start again, menu, back to the whole grid | `icon_back`, `icon_hint`, `icon_restart`, `icon_menu`, `icon_zoom_reset` |
| The tabs of the case list | `panel_tab` (the others), `panel_tab_selected` (the one on show) |
| The rows of a list: a solved case | `mark_solved`; a case not yet solved: `icon_next` |
| The menu's entries | `icon_heads`, `icon_letters`, `icon_grid_numbers`, `icon_sound_on` / `icon_sound_off`, `icon_language`, `icon_glossary`, `icon_licences` |
| The list of languages | `panel_card` |
| A person's card | `panel_card`; selected `panel_card_selected`; placed on its own square `panel_card_done`; the button for one more statement `icon_hint`, the lightbulb (owner, 2026-12-01 evening: "please use the lightbulb instead of plus sign for the panels"; `icon_more` no longer used); the line "Incorrectly placed." `mark_wrong_place` |
| A statement's mark | `mark_check_tick`, `mark_check_cross`, `mark_check_open`, at 20 px |
| A wrong piece's badge | `mark_badge_cross` (APP-GAM-015; `mark_badge_tick` is no longer used since 2026-12-01, evening: the owner dropped the green ticks) |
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
- **Light only.** The game has no dark theme; paper and panels are the same in the phone's dark mode.

## Why
Owner, 2026-12-01: "please help me generate also the UI elements, that we could add in the game, in the same pixelated style" — buttons and icons, marks and badges, panels and frames, and the solved flourish; all four groups were chosen. Until then the board was pixel art and everything round it was stock Material, which read as two games.

The fallback rule is the one the board's art has had since its first round (`Art`: every look-up may answer null): a picture never decides whether the game can be played, and the tests, which load no art, keep testing the game.

**Light only**: the pixel art is drawn on cream paper; a dark version would need a second set of panels and paper that nobody has drawn, and the Material dark theme was never offered either (`themeFor` has no dark variant). Decided 2026-12-01; revisit if the owner asks for a night look.

## Acceptance Criteria
- [x] Each UI widget falls back to its Material drawing when its file is missing (`test/widgets/ui_art_test.dart`)
- [x] `panels.json` is read and its insets applied; without insets a panel falls back
- [x] The solved flourish plays once, and not at all with reduced motion
- [x] Icon buttons are at least 48 by 48
- [x] Text on each panel and on paper meets the contrast above
- [x] Every place above uses its file, seen in pictures (`output/shots/ui_art/`)
- [ ] Judged on a phone by the owner (docs/testing/ManualTestPlan.md)

## Implementation
`lib/widgets/ui_art.dart` (`UiArt` names and scale, `UiIcon`, `NineSlice`, `PaperBackground`, `PixelButton`, `PixelBar`, `PixelTabLabel`, `SolvedStamp`); `Art.panel` and the reading of `panels.json` in `lib/widgets/art.dart`; the screens in `lib/screens/` and `lib/widgets/walkthrough.dart`; the back arrow through `ActionIconThemeData` in `themeFor` (`lib/main.dart`).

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
