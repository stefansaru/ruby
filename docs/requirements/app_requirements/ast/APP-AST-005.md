# APP-AST-005 — The App Icon Reads When Small: a Question Mark and a Ruby

**Tags:** Assets, Art, Store
**Status:** 🟡 Built, not judged on a phone (written 2026-12-04)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The app's icon, on every platform the repository builds, is the owner's drawing of a cream pixel question mark over a red ruby (`sprites/icon_question.png`, input/new19, 2026-12-04), made the way the sibling project amethyst makes its icon:

- **Android**: a legacy icon (`mipmap-<density>/ic_launcher.png`, 48 dp, transparent) and an adaptive icon (`mipmap-anydpi-v26/ic_launcher.xml`): a **white** background (`@color/ic_launcher_background`, `#FFFFFF`, amethyst's colour) under a foreground (`drawable-<density>/ic_launcher_foreground.png`, 108 dp) drawn 16% inset, with every drawn pixel inside the 66 dp circle that every launcher's mask keeps whole, so neither the top of the question mark nor the point of the ruby is clipped. No round icon (amethyst has none; the adaptive icon serves round launchers).
- **iOS**: every size `AppIcon.appiconset/Contents.json` names, flattened onto white with no alpha.
- **Web**: `Icon-192`, `Icon-512` (transparent), `Icon-maskable-192`, `Icon-maskable-512` (white, the drawing inside the maskable safe circle) and `favicon.png`.
- **Play Store**: a 512 x 512 opaque icon on white, `sprites/store_icon.png`.

All of them are written by `tool/cut_icon.py` from the one source; none is drawn by hand.

**The name under the icon is "Ruby"** (since 2026-12-07): Android's launcher label (`android:label` in `android/app/src/main/AndroidManifest.xml`) and iOS's display name (`CFBundleDisplayName` in `ios/Runner/Info.plist`). *Why:* owner, 2026-12-07, `input/problem128.jpeg`: "App name should be Ruby. Currently it appears as 'Ruby Dete...' in Android. If we write the name shorter, it should appear nicer." A launcher gives a label about a dozen letters before it cuts it. Only the label under the icon changed: the working title "Ruby Detective Sudoku" (the title on the main page, the store listing, the docs) stays until the game is renamed (TODO 49), and the rename then decides the label again. Until 2026-12-07 the label was "Ruby Detective Sudoku" (docs/History.md).

## Why
Owner, 2026-12-03 (TODO 225): the icon of the time (`sprites/icon_ruby.png`, a 3 x 3 map with two detectives and a ruby under a lens) "too small to read from afar"; chosen "Question mark + ruby dot", "Pixel art, warm brown". Owner, 2026-12-04, delivering the drawing: "there is the new app icon to use, similar to the icon of amethyst with a questionmark, easier to see if it's small". White because amethyst's adaptive plate is white (its commit "white launcher-icon background", FFE0B2 to FFFFFF): the two games sit side by side as one family, and the dark brown outline keeps the cream mark clear on white.

## Acceptance Criteria
- [x] Every Android density has its legacy icon and its adaptive foreground at the right size; the adaptive XML and the white colour exist (`test/app_icon_test.dart`)
- [x] Every drawn pixel of the foreground lies inside the 66 dp safe circle (`test/app_icon_test.dart`)
- [x] Every iOS icon has the size Contents.json gives and no alpha; the web icons have their sizes (`test/app_icon_test.dart`; the store icon lives in `sprites/`, which git ignores, so it is checked by looking, 512 x 512 RGB)
- [x] Looked at in a circle mask, a rounded square and bare, at 48 and 192 px (`output/shots/art_round9/icon_preview.png`, 2026-12-04)
- [ ] Seen on the owner's phone, on the home screen and in the app drawer (TODO 220; TODO 225 closed 2026-12-04)
- [x] The label under the icon is "Ruby" on Android and iOS (`test/app_icon_test.dart`, 2026-12-07)
- [ ] "Ruby" seen whole under the icon on the owner's phone

## Implementation
`tool/cut_icon.py` (run by `tool/cut_sheets.py`'s `cut_icon` through `launcher_icons` in `tool/cut_sheets_ruby.py` whenever the source exists); `android/app/src/main/res/`, `ios/Runner/Assets.xcassets/AppIcon.appiconset/`, `web/`.

## Related Tests
`test/app_icon_test.dart`.

## Related Docs
- [Art.md](../../../Art.md) section 12.33
- [StoreListing_Draft.md](../../../marketing/StoreListing_Draft.md)
