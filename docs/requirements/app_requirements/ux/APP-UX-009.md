# APP-UX-009 — Fixed Fonts, One Face per Job

**Tags:** UX, Look, Licences
**Status:** 🟡 Built, not yet judged by the owner on a phone (written 2026-12-01)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The game is written in four fonts that ship with it, each with one job, and the player cannot change them:

| Face | Job |
|---|---|
| **VT323** | All running text: statements, lists, menus, notices. |
| **Jersey 15** | Everything that is bold: the key words of a statement and its links, card titles, headings, dialog titles, tab labels and buttons. Neither pixel face has a bold weight, so **bold is a face, not a weight**: no text a player reads is set with a bold `FontWeight`. |
| **Geist Pixel** (the Square style) | Letters placed on the grid: the lettered disc of a person (on the grid, on the card, in the glossary's pictures and in the menu), the "?" of a thing without a drawing, and the marks of a hint. |
| **Tiny5** | The names of the areas on their tabs, the numbers round the grid, and the name written on an object that has no drawing. |

There is no "Font" entry in the menu and nothing about a font is saved. The "Licences" entry stays and shows the licence of all four fonts.

## Why
Owner, 2026-12-01, after playing the build that offered a font choice: "please let's remove the font configuration. The font should be fixed. We can use several fonts that can show up in the licenses." / "in the text we should use VT323. For bold we should use jersey instead." / "For letters placed on the grid we should use https://fontsource.org/fonts/geist-pixel". Room names in Tiny5 are the owner's ruling of the same day ("it fits better"); the numbers round the grid follow it (APP-UX-010).

The Square style of Geist Pixel: all five styles were drawn on small discs and only Square stays solid at that size (`output/shots/geist_pixel_styles.png`; the choice of the agent that fetched the font, reported to the owner).

One place for "bold": a widget that sets a bold weight on a face with no bold gets a smeared, synthetic bold. `lib/theme/faces.dart` holds the four family names and `boldOf`, the one function that makes a style bold; the theme (`themeFor` in `lib/screens/app_theme.dart` (in `lib/main.dart` until 2026-12-02)) builds its title and label styles with it.

## Acceptance Criteria
- [x] The menu has no font entry; `Progress` holds no font
- [x] Text is VT323, bold is Jersey 15 at normal weight (`test/screens/fonts_test.dart` walks the main screens and fails on a bold weight or on a family that is not one of the four; flag emoji exempt)
- [x] Discs and hint marks are drawn in Geist Pixel, area names and grid numbers in Tiny5
- [x] The licence page is handed four font licences (`test/screens/menu_test.dart`)
- [ ] The owner finds the sizes readable on a phone (TODO 127)

## Implementation
`lib/theme/faces.dart` (`textFace`, `boldFace`, `gridFace`, `tinyFace`, `boldOf`); `themeFor` in `lib/screens/app_theme.dart` (in `lib/main.dart` until 2026-12-02); `ClueText` in `lib/widgets/clue_text.dart` draws `**key words**` with `boldOf`; `paintPiece` (`lib/widgets/piece.dart`), `_GridPainter` (`lib/widgets/case_grid.dart`) and `_PicturePainter` (`lib/widgets/term_picture.dart`) name the faces of what they draw. The fonts are declared in `pubspec.yaml`; `fontLicences` in `lib/main.dart` registers the four licence texts of `assets/licenses/`.

## Related Tests
`test/screens/fonts_test.dart`, `test/screens/menu_test.dart`.

## Related Requirements
- [APP-UX-010](../../app_requirements/ux/APP-UX-010.md) — Numbers Round the Grid
- [APP-ACC-002](../../app_requirements/acc/APP-ACC-002.md) — Tap Targets and Text Size

## Related Docs
- [Licences.md](../../../Licences.md)
- [History.md](../../../History.md) (the font choice of the afternoon of 2026-12-01)
