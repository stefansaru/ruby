# Licences: what ships with the game that somebody else made

Written 2026-12-01. The owner asked for "a listing of licenses for every thing we used
that is in a permissive license". This file is that listing for a reader of the
repository; the player reads the same in the game, under the menu entry "Licences"
("Licenses" in American English), which opens the game's own licence page with a search
(since 2026-12-05, APP-UX-024; Flutter's licence page until then). It reads the same
registry Flutter's page did.

**Rule: whatever ships in the game and was not made for it is listed here and on the
licence page, with its licence text.** *Why:* the licences below ask for exactly that (the
SIL Open Font License must travel with the font; BSD and Apache licences ask for their
notice), and a store review can ask for it.

## Fonts

Four fonts ship in `assets/fonts/`, declared in `pubspec.yaml`. Each has one job and the
player cannot change them (owner, 2026-12-01; APP-UX-009, `lib/theme/faces.dart`). All
four are under the **SIL Open Font License, Version 1.1** and are unchanged; three were
taken from <https://github.com/google/fonts>, Geist Pixel from its own repository. Each
licence text is in `assets/licenses/` and is handed to the licence page by `fontLicences`
in `lib/main.dart` (`test/screens/menu_test.dart` reads all four through it).

| Font | File | Used for | Source | Copyright line |
|---|---|---|---|---|
| VT323 | `assets/fonts/VT323-Regular.ttf` | All running text | `ofl/vt323` | Copyright 2011, The VT323 Project Authors (peter.hull@oikoi.com) |
| Jersey 15 | `assets/fonts/Jersey15-Regular.ttf` | Everything bold: key words, titles, headings, tabs, buttons | `ofl/jersey15` | Copyright 2023 The Soft Type Project Authors (https://github.com/scfried/soft-type-jersey) |
| Tiny5 | `assets/fonts/Tiny5.ttf` | The names of the areas on the grid, the numbers round the grid, the name on an object without a drawing | `ofl/tiny5` | Copyright 2022-2024 The Tiny5 Project Authors (https://github.com/Gissio/font_tiny5) |
| Geist Pixel (the Square style) | `assets/fonts/GeistPixel-Square.ttf` | Letters placed on the grid: a person's lettered disc, the "?" of a thing without a drawing, the marks of a hint | <https://github.com/vercel/geist-pixel-font> | Copyright 2026 The Geist-Pixel-Font.Git Project Authors (https://github.com/vercel/geist-pixel-font.git) |

VT323, Jersey 15 and Tiny5 were each checked on its file to have every letter of the
eight languages of the game (2026-12-01). The OFL allows bundling and selling with
software; it forbids selling the font by itself and using the font's reserved name for a
changed version. None is changed.

Geist Pixel has five styles; only Square ships, because it is the one that stays solid on
a small disc (`output/shots/geist_pixel_styles.png`). The game draws only the letters A
to Z, digits and "?" with it.

No font of the device is used for the game's own text (until the night of 2026-12-01 the
default was the device's own and the two pixel fonts were a choice in the menu:
`docs/History.md`). A flag in the list of languages is an emoji and comes from the
device.

## Packages

The game is built with Flutter and the packages in `pubspec.yaml`; `pubspec.lock` lists
what those bring with them. **Flutter collects the licence of every package that ends up
in the build and shows them on the licence page by itself**; nothing is kept by hand, so
the page cannot fall behind the build. The direct ones (2026-12-01):

| Package | What for | Licence |
|---|---|---|
| `flutter`, `flutter_localizations` (the Flutter SDK, with the Dart SDK, the engine and Skia or Impeller under it) | Everything on screen; Material's own words in the game's language | BSD 3-Clause, and those of the engine's own third parties, all on the page |
| `flutter_soloud` (since 2026-12-12; `audioplayers`, MIT, before) | Plays the sound effects: one mixer, the SoLoud engine and miniaudio built in (APP-UX-011) | MIT; inside it SoLoud is zlib/libpng and miniaudio public domain or MIT-0, neither asking for attribution in a built app (checked 2026-12-12; the page shows the package's MIT notice) |
| `shared_preferences` (and its platform packages) | Saved ticks and lessons, heads or letters, grid numbers, sound, vibration, language, the statements shown per case (the mode is not saved; `lib/services/progress.dart`, checked 2026-12-03) | BSD 3-Clause |
| `package_info_plus` (and its platform packages) | The version and build on the About card (APP-UX-023, 2026-12-05) | BSD 3-Clause |
| `url_launcher` (and its platform packages) | Opens jini.solutions in the browser from the About card (APP-UX-023, 2026-12-05); since 2026-12-19 the email app (a `mailto:` link) and the Play Store page from Rating and feedback (APP-UX-083) | BSD 3-Clause |
| `device_info_plus` (and its platform packages; since 2026-12-19) | The phone's maker, model and system version for the email of Rating and feedback, when its tick is on (APP-UX-083); the version amethyst uses for its contact page | BSD 3-Clause |
| `share_plus` (and its platform packages; since 2026-12-19) | Opens the phone's share sheet for "Share the game" (APP-UX-084) | BSD 3-Clause |
| `in_app_review` (and its platform interface; since 2026-12-19) | Asks for Google Play's in-app review card once, after the tenth solved case (APP-UX-085) | MIT; on Android it brings Google's Play In-App Review library (`com.google.android.play:review`), under the Play Core Software Development Kit Terms of Service (whether they ask for a notice in the app is not yet checked: 2026-12-19, to read before release) |
| Material Icons (the icon font Flutter bundles, `uses-material-design: true`) | The fallback for the drawn icons of the app bar and the menu (`lib/widgets/ui_art.dart` draws a Material icon where a drawing is missing), and a few icons the pixel screens have not replaced (TODO 150) | Apache 2.0 |

`flutter_test` and `flutter_lints` are used to build and check the game and are not in
it. `cupertino_icons`, listed by the project template, was removed on 2026-12-13 (stage 5):
the game used no icon from it, and its font (116 KB) shipped all the same.

## What is not third-party

- **The art** (`assets/art/`) is generated by the owner from the prompts in this
  repository (`docs/Art.md`) and cut by `tool/cut_sheets.py`. What the store listing says
  about how the art is made is the owner's to decide (TODO 42).
- **The sound effects** (`assets/sounds/`) are synthesised by the project's own
  `tool/make_sounds.py` since 2026-12-12 (docs/Sound.md section 9): no recording and no
  generated sound from a service is in the build, so no third-party licence applies. From
  2026-12-01 to 2026-12-11 they were the owner's ElevenLabs files, whose licence was never
  checked; those terms no longer apply, as none of those files ships.
- **The cases, the words and the code** are the project's own. The game reuses a genre
  and its mechanics; it ships no puzzle, name, text or art from the *Murdoku* books or
  from any other app (`CLAUDE.md`).

## Not checked

- The licence page was opened in a test, not read on a phone (MT-22.1).
- **Geist Pixel was not checked for the letters of the eight languages.** It is used for
  a person's letter (A to Z), digits and "?" only; a language that changed a person's
  first letter to one outside A to Z would need the check (`Wording.personName` forbids
  changing the first letter today).
- Tools used to make the game and not shipped (Python with Pillow for cutting sheets,
  the image generator the owner uses) are not listed: nothing of them is in the build.
  The terms of the image generator are the owner's to check (TODO 42).
- The printed books (docs/features/Books.md) use the same four fonts in the same jobs
  (owner, 2026-12-01): VT323 and Jersey 15 are embedded as subsets in every PDF, and
  Tiny5 and Geist Pixel are drawn into the pictures. The SIL Open Font License allows
  embedding them in a document for sale; the books do not hand out the font files. A
  credits line is proposed in Books.md, "Fonts in print".
