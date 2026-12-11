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

## The build scripts (2026-12-10, TODO 52)

Two PowerShell twins in `tool/` do by script what was done by hand until then (the
release APK for the owner's phone, DONE 294, 320, 321, 326). Both judge every command by
its exit code only, as `doctor.ps1` does since the same day (TODO 276), run from any
folder, print the APK's path and size and the version of `pubspec.yaml`, and take
`-WhatIf` to print the commands without running them. Neither is a gate: the five
gates (`doctor.ps1`) run first on anything that goes to the phone.

- `powershell -NoProfile -File tool/build_release.ps1 [-NoInstall] [-Device <serial>]`:
  `flutter build apk --release` with the signing config already in
  `android/app/build.gradle.kts` (the release key through `android/key.properties`,
  above; the script does not change it and refuses to build when the file is missing,
  since the APK would then carry the debug key and the phone refuses it as an update).
  When `adb devices` lists exactly one device, or `-Device` names one, it installs with
  `adb install -r`, which keeps the saved ticks and settings. Never `flutter install`: it
  uninstalls first and wiped the owner's progress once (2026-11-30). `adb` is taken from
  the Android SDK (`%LOCALAPPDATA%\Android\Sdk\platform-tools`) or PATH.
- `powershell -NoProfile -File tool/build_internal.ps1 [-Profile] [-Install] [-Device <serial>]`:
  `flutter build apk --debug` (how the launch screen was checked, APP-UX-021) or
  `--profile` for timing. It installs only with `-Install`: Gradle signs debug and
  profile builds with the debug key, and Android refuses an APK signed with another key
  as an update of the installed game, so on the owner's phone, which holds the
  release-signed game, the install fails rather than wipes anything. The script never
  uninstalls.

The Play bundle (`flutter build appbundle --release`) is still made by hand from a clean
worktree of the tagged commit ([Releases.md](Releases.md)): it is made once per
codename and the steps there are deliberate.

## On the Mac: the iPhone build

The Mac mini is for the iPhone build (owner, 2026-12-05: "the mac mini would be used to make
an iphone build"). An iPhone app is not signed with the Android release key above: Xcode
signs it with the owner's Apple account. The project is ready for it: `ios/` exists, the
bundle id is `com.jinisolutions.ruby`, sound plays through `audioplayers` with an iOS
"ambient" context (APP-UX-011) and the buzzes use iOS's own haptics (`lib/services/haptics.dart`
calls the Android channel only on Android). Nothing has been built or run on an iPhone yet.

1. Install Xcode from the App Store, open it once (it installs its tools), then install
   Flutter (the same stable version as the PC: `flutter --version`) and CocoaPods
   (`brew install cocoapods`); run `flutter doctor` until Xcode is green.
2. `git clone` the repository, `flutter pub get`, then `cd ios && pod install`.
3. Open `ios/Runner.xcworkspace` in Xcode, Runner > Signing & Capabilities: tick
   "Automatically manage signing" and choose the Team of the owner's Apple ID.
   - A free Apple ID installs on the owner's own iPhone, connected by cable, for 7 days at a
     time.
   - The Apple Developer Program (paid, yearly) is needed for TestFlight and the App Store.
4. The iPhone: Developer Mode on (Settings > Privacy & Security), connected and trusted;
   then `flutter run --release` (or `flutter build ios --release` and run from Xcode).

## On the Mac: iPhone and web (2026-12-12, WP-003)

Both release builds were made on the Mac mini for the first time on 2026-12-12 (TODO 76,
247), from main as it stood, with no change to `ios/`, `web/` or any Dart file: the bundle
id (`com.jinisolutions.ruby`, the Android application id) and the display name ("Ruby",
Android's label) were already right, the deployment target is iOS 15.0.

The tools and their versions that day: macOS 26.6.1, Xcode 26.3 (17C529), Flutter 3.47.4
stable (the PC and CI have 3.47.0; the owner chose, 2026-12-11, to try 3.47.4 first, and the
five gates pass on it), CocoaPods 1.16.2, the GitHub CLI 2.107.0, Homebrew Python 3.15.3
with Pillow 13.0.0 (`brew install pillow`: Homebrew's Python refuses `pip install`).

The commands:

- `flutter build ios --release --no-codesign`: 22 s in Xcode, `build/ios/iphoneos/Runner.app`
  of 35.4 MB, unsigned. No `pod install`: there is no `ios/Podfile`, because this Flutter
  links the two plugins (`audioplayers_darwin`, `shared_preferences_foundation`) as Swift
  packages, so step 2 of the section above no longer needs CocoaPods.
- `flutter build web --release`: 21 s, `build/web` of 57 MB on disk, of which 36 MB are the
  CanvasKit variants a browser never loads all of. Serve it with
  `python3 -m http.server 8765 --bind 127.0.0.1` in `build/web` and open
  `http://127.0.0.1:8765/`.

The web load, measured from the server's log when Safari opened the page (2026-12-12): 1285
requests, all answered, in about four seconds on the same machine; 1254 files of 16.7 MB
together, unpacked. Of that `main.dart.js` is 10.0 MB (2.4 MB gzipped; the case packs are
Dart source, so they are in it), and the art, sounds and fonts 6.7 MB in 1250 files: the
game fetches every picture and sound at the start. On top of that the browser fetches
CanvasKit from Google's server (`gstatic.com`; about 7.3 MB, 2.9 MB gzipped), not from the
game's own: a build that must carry it itself is made with `--no-web-resources-cdn`.
Python's server does not compress; a real host would.

Not yet done that day: nobody has played a case in Safari (the agent could open the page
but not see or tap it), and nothing has run on an iPhone.

The owner's signing steps, for the first run on the iPhone:

1. Open `ios/Runner.xcworkspace` in Xcode. Xcode > Settings > Accounts: add the Apple ID.
2. Runner (the blue icon) > the Runner target > Signing & Capabilities: tick
   "Automatically manage signing" and choose the Team of that Apple ID.
3. Plug in the iPhone by cable, unlock it, "Trust This Computer"; Developer Mode on
   (Settings > Privacy & Security > Developer Mode; the phone restarts).
4. `flutter run --release` in the clone. With a free Apple ID the first start is refused
   until the developer is trusted on the phone: Settings > General > VPN & Device
   Management > the Apple ID > Trust. Then start the game again.

## On the Mac: an Android build too (only if wanted)

1. Install Flutter (the same stable version as the PC: `flutter --version`) and Android
   Studio (it brings the Android SDK and Java); run `flutter doctor` until Android is green.
2. `git clone` the repository and run `flutter pub get`.
3. Copy `ruby-release.jks` from the PC by hand (USB stick or AirDrop), e.g. to
   `~/.android-keys/ruby-release.jks`.
4. Copy `android/key.properties` from the PC into the clone's `android/` folder and change
   its `storeFile=` line to the Mac path, e.g. `storeFile=/Users/<you>/.android-keys/ruby-release.jks`.
5. The five gates (CLAUDE.md), then `flutter build apk --release` and
   `adb install -r build/app/outputs/flutter-apk/app-release.apk`.
