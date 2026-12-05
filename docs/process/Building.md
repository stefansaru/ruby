# Building on another computer

Written 2026-12-05, when the owner moved to building on a Mac mini as well as on the
Windows PC ("in order for me to become able to rebuild and run on another computer").

## What is in git and what is not

- In git: the code, the generated case packs, and the finished game art in `assets/art/`
  and the sounds in `assets/sounds/`. That is all a build needs.
- Not in git (owner, 2026-12-05, "Nothing more"): the source sheets in `sprites/*.png`
  (418 MB), the owner's drops in `input/` and the agent's work in `output/`. They are only
  needed to cut art again; they stay on the Windows PC.
- Never in git: the release key and its passwords (below).

## The release key

Since 2026-12-05 release builds are signed with the game's own release key (owner, "New
release key"), so that a build from either computer installs on the phone as an update of
the other's. Before that they were signed with each computer's debug key, which differs per
computer.

- The key: `C:\Users\stefa\.android-keys\ruby-release.jks` on the PC (outside the
  repository). Keep a backup copy somewhere safe: an app published with a lost key can no
  longer be updated.
- Its passwords and alias: `android/key.properties` (ignored by git), read by
  `android/app/build.gradle.kts`. Without that file a release build falls back to the debug
  key, and the phone refuses it as an update.

## On the Mac

1. Install Flutter (the same stable version as the PC: `flutter --version`) and Android
   Studio (it brings the Android SDK and Java); run `flutter doctor` until Android is green.
2. `git clone` the repository and run `flutter pub get`.
3. Copy `ruby-release.jks` from the PC by hand (USB stick or AirDrop), e.g. to
   `~/.android-keys/ruby-release.jks`.
4. Copy `android/key.properties` from the PC into the clone's `android/` folder and change
   its `storeFile=` line to the Mac path, e.g. `storeFile=/Users/<you>/.android-keys/ruby-release.jks`.
5. The five gates (CLAUDE.md), then `flutter build apk --release` and
   `adb install -r build/app/outputs/flutter-apk/app-release.apk`.
