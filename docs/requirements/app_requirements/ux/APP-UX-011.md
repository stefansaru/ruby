# APP-UX-011 — Sound Effects, Dropped In

**Tags:** UX, Sound, Settings
**Status:** 🟡 Built with the owner's twenty-seven files (all since 2026-12-03; twenty-four on 2026-12-01); not yet heard on a phone (written 2026-12-01; the stream fixed that evening)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
The game has short sound effects in a "low-bitrate vintage computer style" and no music. There are twenty-seven, named in one place (`Sfx` in `lib/services/sounds.dart`): tap, place, lift, right, wrong, hint_open, hint_step, hint_one_left, magnifier_pop, magnifier_out, target_found, case_solved, menu_open, menu_close, button, toggle_on, toggle_off, zoom_in, zoom_out, random_start, random_ready, error_blocked, lesson_next, language_switch, cat_meow, christmas_bell, detective_sting.

- **An effect plays the file `assets/sounds/<name>.wav`** (or `.mp3`, `.ogg`, `.m4a`) **when the game ships one and is silent otherwise**: no error. A sound is added by dropping its file in; no code changes. A file that fails to play is silence, and the reason is written to the debug log (debug builds only, since 2026-12-01).
- **Android: the media stream**, at the media volume, heard with the phone on vibrate (usage "game", content "sonification", no audio focus taken). **iOS: "ambient"**, which the ring/silent switch mutes and which mixes with other audio (`soundContext()`).
- **Every effect is heard the first time**: players in the package's ordinary mode, made and given their file once; the effects of the moves (tap, place, lift, right, wrong, button, error_blocked) are got ready at start. Since 2026-12-05 an effect may have a small pool of players, is never stopped and restarted, and the effects that play without a touch are got ready first (APP-UX-030; owner: the sounds "appear to be mixed in an overlapping manner").
- **What happened is the engine's to say**; the screen only names the sound of it. A tap on a square sounds by what the session says the tap did (`effectsOfTap`: refused, lifted, placed right, placed wrong, the last placement, the target found).
- The three-dots menu has a checked entry **"Sound"**, on by default, saved (key `sound`). Off: nothing is asked of the player at all.
- The phone's own silent mode and volume decide whether an effect is heard, as the platform has it; an effect does not stop the player's music.
- A sound never holds the game up: playing returns at once, and a player that fails is silence.
- **`magnifier_out`** (owner, 2026-12-03: "Find a use for it": it plays when the idle magnifying glass, after five idle seconds, hides again): heard when the player's act takes the waiting glass away (APP-GAM-016); not when the glass goes to the find of a solved case.
- **Each effect has its own volume** (`Sfx.volume`, a share of its file's loudness, 1 unless said): **"right" plays at 0.8**, every other effect at 1 (owner, 2026-12-03, problem 64: "The 'right' sound at 80% of its loudness; only that one"). The volume is given to the player, never by encoding the file again, so that a new file the owner drops in keeps the same balance.
- Each effect that answers a touch also names its buzz (APP-UX-018); the buzz comes with the sound off too.
- **Three more for the motions** (owner, 2026-12-04, night: "maybe we would need a new popping sound"; APP-UX-020): `door_land` (at 0.7), `board_land` (at 0.5) and `sparkle`, thirty in all; silent until the owner drops their files in (prompts 28 to 30 of `output/prompts/sfx_prompts.txt`).

## Why
Owner, 2026-12-01: sound effects "in a low-bitrate vintage computer style", the fuller set, no music. The owner makes the files later (ElevenLabs, from the prompts in `output/prompts/sfx_prompts.txt`) and saves them in `sounds/` at the root of the repository; `py -3 tool/convert_sounds.py` turns them into the game's files. The plumbing is built first so that the sounds only need dropping in.

**The package** is `audioplayers` (6.x, MIT, by Blue Fire): small, maintained, one API for Android, iOS, the desktops and the web, a low-latency mode meant for short effects, and several players at once. Considered: `just_audio` (made for long audio and playlists, heavier), `flutter_soloud` (lowest latency, but a native engine built from C++ on every platform), `soundpool` (no longer maintained). Flutter shows its licence on the Licences page by itself.

**The format** is WAV, mono, 22 050 Hz, 16 bit: every platform plays it without a decoder (an iPhone plays no Ogg), a short effect starts with no delay, and a second of it is 44 KB.

**The stream** (owner, 2026-12-01 evening: "sound is not heard even at full volume"; the screenshots show the phone on vibrate). Until then the game built its audio context with `respectSilence: true`, meant to make an iPhone's silent switch mute it. On Android the package turns that flag into the notification ringtone stream, which vibrate mutes whatever the media volume: on the owner's Pixel every effect was silent. Now the context is written per platform: the media stream on Android (where a game's sounds belong, and where the player's volume buttons act during play), "ambient" on iOS (the reason of the first version kept). The same evening the low-latency mode (Android's SoundPool) was left: it drops a play asked for while its file is still loading, which was every first play, as the game gave a pool of four players a new file on each play; and errors were swallowed without a word.

## Acceptance Criteria
- [x] The twenty-seven names, as the owner listed them (`test/services/sounds_test.dart`)
- [x] A missing file is silent; sound off is silent; a failing player is silent
- [x] Each thing the player does on the case screen is heard once, with a player that only writes down what it is asked (`test/services/sounds_test.dart`)
- [x] `magnifier_out` plays when the idle magnifying glass (APP-GAM-016) hides again because the player acts, and not when the glass goes to the find (owner, 2026-12-03: "Find a use for it"; `test/screens/magnifier_test.dart`)
- [x] The switch is in the menu, saved and restored
- [x] "right" at 0.8 of its loudness, every other effect at 1 (`test/services/sounds_test.dart`, 2026-12-03); since 2026-12-04 the motions' `door_land` at 0.7 and `board_land` at 0.5
- [ ] The files of `door_land`, `board_land` and `sparkle` (owner, from the prompts)
- [ ] "right" heard on a phone at its new loudness (TODO: next phone round)
- [x] `audioplayers` is on the Licences page (it is in the build's licence registry: `NOTICES` of the release build names it)
- [x] The audio context per platform: Android media stream (not the ringtone stream), iOS ambient; getting ready without audio is silence (`test/services/sounds_test.dart`, 2026-12-01)
- [x] The files exist (`assets/sounds/`, all twenty-seven since 2026-12-03; `random_ready`, `zoom_in` and `zoom_out` were the last)
- [ ] Heard on a phone at media volume with the phone on vibrate (ManualTestPlan MT-30); silent mode checked on an iPhone (TODO 138)
- [ ] The owner decides whether sound is on at first start (docs/Sound.md)

## Implementation
`Sfx`, `Sounds`, `SoundPlayer`, `AudioSounds`, `soundContext`, `effectsOfTap` and `effectOfMode` in `lib/services/sounds.dart`; `Progress.sound`; the entry in `lib/screens/app_menu.dart` (`Wording.soundLabel`); the calls in `lib/screens/case_screen.dart`, `home_screen.dart` and `app_menu.dart`; `Sounds.load()` in `lib/main.dart`; `tool/convert_sounds.py`; `assets/sounds/` in `pubspec.yaml`.

## Related Tests
`test/services/sounds_test.dart`.

## Related Requirements
- [APP-GAM-016](../../app_requirements/gam/APP-GAM-016.md) — The Magnifying Glass Finds the Last Square
- [APP-UX-018](APP-UX-018.md) — The Phone Buzzes on Taps and Placements

## Related Docs
- [Sound.md](../../../Sound.md)
- [Licences.md](../../../Licences.md)
