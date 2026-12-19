# APP-UX-023 — About: Who Made the Game, Its Version, a Link to the Studio

**Tags:** UX, Menu, Studio
**Status:** 🟡 Built, not judged on a phone (written 2026-12-05)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The three-dots menu ends with **About** (after Licences). It opens a card over the screen:

- **On paper in the game's style**: the drawn card panel (`panel_card`) in the mode's colours, as the list of languages is (APP-UX-012); a plain dialog while the art is not loaded.
- **What it says**, top to bottom: "About"; the game's name (`appTitle`, the working name, TODO 49); **"Version 1.0.0 (build 12)"**, the version and the build as the app reports them (`package_info_plus`; pubspec.yaml `version: <version>+<build>`), never a number written into the code; **"Jini Solutions is a small independent app studio in Bucharest, Romania."**; **jini.solutions**, underlined, which opens https://jini.solutions in the phone's browser, outside the game (`url_launcher`, `LaunchMode.externalApplication`); since 2026-12-19, **"All the sprites used by the app are available for sale."** and under it **Sapphire sprite pack**, underlined, which opens https://everythinglowercase.itch.io/sapphire-sprite-pack the same way; a Close button.
- **The copy is the owner's** (English, approved 2026-12-05); the seven other languages are agent drafts that keep the company's name as it is and say the city and the country as each language names them (Bucarest, Bukareszt, București). The address is an address, not a word: the same in every language. The sprite line is the owner's too (2026-12-19, approved in all ten languages the same day); the link's text is the pack's name and stays in English.
- **The entry's icon**: Material's "i" in a circle until an `icon_about` is drawn.

## Why
Owner, 2026-12-05: "please add an about button inside the settings three dots menu, provide a link to jini.solutions, and state Jini Solutions is a small independent app studio in Bucharest, Romania." Asked how, the owner ruled "Card + link + version". *Why the version from the app* (the agent's choice): a number in the code would be wrong after the next build; the store's version is the one the player can quote. Owner, 2026-12-19, of the Sapphire pack: "include the sapphire ... a short mention, e.g. 'All the sprites used by the app are available for sale.' And please provide the itch link", then "yes, add it to the About page too". *Why outside the game*: a page inside the game would need a way back that the browser already has.

## Acceptance Criteria
- [x] "About" is the menu's last entry; it opens the card with the game's name, the version and build read from the app, the studio's line, and the link; Close closes it (`test/screens/about_test.dart`)
- [x] A tap on the link asks the browser for https://jini.solutions (`test/screens/about_test.dart`)
- [x] The sprite line and the Sapphire link, which asks the browser for the itch.io page (`test/screens/about_test.dart`)
- [x] Its words exist in all eight languages (`test/lang/`)
- [x] Seen in a picture at 411x914 (`output/round_1205/`)
- [ ] An `icon_about` drawn for the menu
- [ ] The seven drafts read by native speakers (TODO 142)
- [ ] Judged on a phone by the owner

## Implementation
`AboutCard`, `showAbout`, `readVersion`, `openLink`, `studioSite` in `lib/screens/about_card.dart`; the entry in `lib/screens/app_menu.dart`; `spritePack`, `aboutLabel`, `aboutVersion`, `aboutStudio`, `aboutSprites` in each language (`lib/engine/lang/`); `UiArt.about`; the https query in `android/app/src/main/AndroidManifest.xml`.

## Related Requirements
- [APP-UX-012](APP-UX-012.md) — The Screens Drawn in the Game's Own Pixel Art
- [APP-UX-024](APP-UX-024.md) — the licences page, the entry above it

## Related Docs
- [features/Modes.md](../../../features/Modes.md) (the three-dots menu)
- [Licences.md](../../../Licences.md) (package_info_plus, url_launcher)
