# APP-UX-021 — The Game Opens Without Blank Boxes: Launch Screen, Splash, Doors After Their Art

**Tags:** UX, Startup, Motion, Art
**Status:** 🟡 Built without the video (the owner makes it with Google Flow), not judged on a phone (written 2026-12-04)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
From the tap on the icon to the doors of the main page (APP-UX-017) the player sees no white or black flash and no empty door. The owner's words (2026-12-04, `input/problem71.jpeg`): "First time the menu appears there is a period when the screen appears 3 blank boxes when the modes are supposed to be. Perhaps we should display a banner while the game loads, maybe a splash screen. On amethyst we have a simple animation. Maybe you could help me to generate the prompt for the splash screen animation, that i can generate with google flow". The coordinator's rulings of the same day: never show a door before its art is loaded; a splash that plays a title animation the owner makes with Google Flow (Veo), built as amethyst's; the phone's own launch screen in the game's paper colour with the app icon.

- **The phone's launch screen is the game's paper** (`#EBDFC7`, the commonest colour of `assets/art/ui/paper.png`) with the app icon (the question mark over the ruby) in the middle, in light and dark mode alike, on Android 12 and later (the system splash) and before. *Why:* the white or black of Flutter's template flashed before the game's paper.
- **No door before its art** (`Art.loading`, set while `Art.load` reads the drawings): the main page holds its doors back while the art is loading, and they land (APP-UX-020) once it has loaded, or has failed (then the drawn-in-code doors of before). Never more than four seconds: then they land whatever the art is doing. With the phone's reduced motion the doors are simply there once the art is. *Why:* the "3 blank boxes" were the doors drawn before their panels and heads were decoded, so they showed as empty cards.
- **The first frame waits for the art when there is no splash** (at most four seconds): the launch screen, paper and icon, stays on until then, so the page never shows its bar without its wood. With a splash the splash covers the loading instead.
- **The splash**: when the bundle holds `assets/splash/splash.mp4`, the game plays it first, full width, its aspect kept, centred on the paper colour, without sound (the game's sound is its effects, APP-UX-011; the owner: "no music/voice needed"). A tap skips it. It ends when the video ends, on a tap, or when it cannot play (a missing or broken file), and in any case after eight seconds (a watchdog independent of the player: `initialize()` can hang rather than fail; amethyst, 2026-08-03 and 2026-09-18). It fades out in 300 ms over the main page, and the doors start to land as it starts to fade. Without the file (today: the video is not made yet) there is no splash and the doors land at once. With the phone's reduced motion there is no splash either. *Why:* amethyst's splash (`lib/screens/splash_screen.dart`) was built and fixed there; the slack at the end and the watchdog are its lessons. Without sound and skipped with reduced motion: the agent's decisions (2026-12-04), as a title animation says nothing the main page does not, and the reduced-motion player asked for no animation.
- **The video** is made by the owner from the prompt in `output/prompts/splash_prompt.md` (3 to 5 s, portrait 9:16, the game's warm pixel art: a magnifying glass sweeps over a ruby, the ruby sparkles, the title appears, the last frame holds on the paper colour so that the cut to the game cannot be seen). Saved as `assets/splash/splash.mp4`; no code changes.

## Why
The owner's words above; amethyst's splash as the model (coordinator, 2026-12-04). The four seconds of the art's cap and the eight of the splash's watchdog are the agent's (2026-12-04): the art loads in about a second on a phone, a clip is at most five seconds; neither cap may be the thing that usually ends the wait (amethyst's watchdog once cut its logo short on every launch, 2026-09-18).

## Acceptance Criteria
- [x] While the art loads the doors are not shown; they land once it has loaded, and after four seconds at most (`test/screens/splash_test.dart`)
- [x] The splash is shown only when its file is in the bundle; without it the main page lands at once (`test/screens/splash_test.dart`)
- [x] The splash ends once: at the end of the video (within 150 ms of it, or stopped after starting), on a tap, when the video cannot play, or at the eight-second watchdog; the doors land after it (`test/screens/splash_test.dart`)
- [x] The launch screen is paper-coloured with the icon, in light and dark, on Android 12 and before (`android/app/src/main/res/`; built with `flutter build apk --debug`, 2026-12-04)
- [x] A first start whose art takes longer than the launch screen's four seconds shows "Loading…" (each language's word, agent drafts but English) on the paper over the main page until the art has loaded or failed, twenty seconds at most (`LoadingCover.most`: a hung load never wedges the start), then the page drawn; a start whose art is ready at once never shows it (owner, 2026-12-13 evening: the page showed plain panels for several seconds on a fresh install; `test/screens/loading_cover_test.dart`)
- [x] No grey placeholder on a door: while the drawings load (none in yet) each door's scene is laid out but hidden, the door's own panel showing in its place with nothing on it; it shows once the art is in, or once the load has failed (the drawn-in-code board of before). *Why:* the smoke test of 2026-12-18 (output/smoke_2026-12-18, shot 02): on a first start the doors showed for about 5 s with grey boxes labelled "floor l", "tree", "potted" (the page's four-second and the cover's twenty-second caps had run out before the art); owner, 2026-12-18: fix before bravo (`DoorScene.artReady`, `test/widgets/door_scene_test.dart`)
- [ ] The video made by the owner (`assets/splash/splash.mp4`; prompt in `output/prompts/splash_prompt.md`)
- [ ] Judged on a phone by the owner

## Implementation
`SplashScreen`, `SplashOverlay`, `splashPlaybackFinished`, `hasSplash` in `lib/screens/splash_screen.dart`; `main`, `holdFirstFrame` and `DetectiveSudokuApp` in `lib/main.dart` (the overlay over every screen, the first frame held for the art); `Art.loading` in `lib/widgets/art.dart`; `LoadingCover` in `lib/screens/loading_cover.dart` (under the splash, over every screen; the word `loadingArt`); the main page holds its doors (offstage) and their landing until `ready`, at most `HomeScreen.artWait` for the art (`lib/screens/home_screen.dart`); the launch themes in `android/app/src/main/res/values*/styles.xml`, `drawable*/launch_background.xml`, `drawable/splash_icon.xml`, `values/colors.xml` (`paper`). The package `video_player`, as amethyst.

## Related Tests
`test/screens/splash_test.dart`, `test/screens/loading_cover_test.dart`.

## Related Requirements
- [APP-UX-017](APP-UX-017.md) — Three Doors on the Main Page
- [APP-UX-020](APP-UX-020.md) — Motion: Short, Skippable, Still With Reduced Motion
- [APP-UX-012](APP-UX-012.md) — The screens in the game's pixel art
