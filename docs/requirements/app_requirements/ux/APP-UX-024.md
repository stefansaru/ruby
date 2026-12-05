# APP-UX-024 — The Licences Page: the Game's Own, With a Search

**Tags:** UX, Menu, Licences
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
"Licences" in the three-dots menu opens the game's own page (`LicencesScreen`), on the mode's paper under its bar, built from the same registry Flutter's page read (`LicenseRegistry`: every package's licences and the four fonts' of `fontLicences`, APP-UX-009). Top to bottom:

- **The thanks** (owner, 2026-12-05, approved): "This game stands on the shoulders of open-source software. We thank everyone who builds and maintains it.", on the drawn card.
- **No game name and no "Powered by Flutter"** (owner: "Please remove Ruby detective Sudoku and 'Powered by Flutter'"): Flutter's own page (`showLicensePage`, until 2026-12-05) headed its list with both.
- **A search box**, "Search licences" while empty, with a way to clear it; and **three ticks** under it: **Title** (ticked at first), **Content** and **Case sensitive** (not ticked at first).
- **The list filters as the player types** (`licenceMatches`): every package while the box is empty; else those whose name holds the text when Title is ticked, whose licence text holds it when Content is; both ticked, either. Capitals count only with Case sensitive. Neither Title nor Content ticked searches nothing. **"Nothing found."** in place of the list when nothing matches.
- **The packages in the order of their names**, capitals not counted; one row per package (a package with several licences has one row). A row opens a page with the whole text of its licences.

## Why
Owner, 2026-12-05: "add searchbar and checkboxes [x] title (default checked) [] content (default unchecked) [] case sensitive (default unchecked). Please remove Ruby detective Sudoku and 'Powered by Flutter'"; the thanks line, the hint, the ticks' words and "Nothing found." ruled the same day. *Why a page of the game's own*: Flutter's page cannot drop its heading nor take a search. *Why neither tick finds nothing* (the agent's reading): the ticks say where to look; with none, there is nowhere.

## Acceptance Criteria
- [x] The filter: Title, Content, both, neither, case sensitive or not, an empty box (`test/screens/licences_test.dart`)
- [x] The page: the thanks, no game name, no "Powered by Flutter"; the ticks as ruled at first; typing filters; "Nothing found."; a row opens its text (`test/screens/licences_test.dart`, `test/screens/menu_test.dart`)
- [x] Its words exist in all eight languages (`test/lang/`)
- [x] Seen in pictures at 411x914 (`output/round_1205/`)
- [ ] The seven drafts read by native speakers (TODO 142)
- [ ] Judged on a phone by the owner

## Implementation
`LicencesScreen`, `LicenceTextScreen`, `Licence`, `licencesOf`, `licenceMatches` in `lib/screens/licences_screen.dart`; the entry in `lib/screens/app_menu.dart`; `licencesThanks`, `licencesSearchHint`, `licencesTitleTick`, `licencesContentTick`, `licencesCaseTick`, `licencesNothing` in each language.

## Related Requirements
- [APP-UX-009](APP-UX-009.md) — Fixed Fonts (their licences on this page)
- [APP-UX-023](APP-UX-023.md) — About, the entry under it

## Related Docs
- [Licences.md](../../../Licences.md)
