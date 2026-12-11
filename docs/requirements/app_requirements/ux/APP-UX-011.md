# APP-UX-011 — Sound Effects, Dropped In

**Tags:** UX, Sound, Settings
**Status:** 🟡 Built; since 2026-12-12 every file is made by code by `tool/make_sounds.py` (the owner's ElevenLabs files from 2026-12-01 to 2026-12-11); not yet heard on a phone (written 2026-12-01; the stream fixed that evening; one click per object and the jingle always, 2026-12-07)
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
- **Three more for the motions** (owner, 2026-12-04, night: "maybe we would need a new popping sound"; APP-UX-020): `door_land` (at 0.7; at 0.5 and on the pool for short sounds since 2026-12-07, so that three at once never clip, APP-UX-030 rule 7), `board_land` (at 0.5) and `sparkle`, thirty in all; silent until the owner drops their files in (prompts 28 to 30 of `output/prompts/sfx_prompts.txt`).
- **One click per object, in step** (since 2026-12-07): while a new board is drawn (APP-UX-020), every object that lands has its own `board_land`, asked for in the frame its landing time is passed, however many objects (`CaseMotion._boardPops`). The clicks play through the phone's pool for short sounds (Android's SoundPool, the package's low-latency mode, `Sfx.lowLatency`): sixteen players sharing one loaded file, each play a new stream, so that a click every 26 ms (44 objects) each rings whole, the closest landings of any pack case being 37 ms apart (31 objects, 2026-12-07); they are neither counted in nor held back by the cap of three effects at once (APP-UX-030). A SoundPool player cannot say how long its file rings: the length is read from the WAV header (`wavLength`).
- **The case-solved jingle always plays** (since 2026-12-07): `case_solved` is never dropped by the cap of three at once nor for being late (`Sfx.always`), is got ready at start with `target_found`, and has two players, so that a case solved again within its 1.4 s is heard again. It plays on its own players of the ordinary mode, never on the pool of the clicks, so no click can take its place.

*Why the last two* (owner, 2026-12-07): "Please check how sounds are played sometimes the congratulations jingle is not played. When objects appear the sounds should be one after the other somehow, but currently only about two clicks one after the other are played." Ruled by multiple choice: "One click per object, in step". What was found that day:
- *About two clicks*: the rule of 2026-12-05 itself (APP-UX-030, "Few clean pops"): one pop at most every 250 ms and four a board, while the objects land 70 ms apart (less on a crowded board), all within about half a second on a small board; with two players of 354 ms each, two or three were heard.
- *The jingle lost*: (1) the cap of three at once. The last placement asks for `place`, `target_found` and `case_solved` in that order; when anything else still rang (the `place` and `right` of a placement made less than half a second before, a `tap`, the glass's `magnifier_out`), the jingle came fourth or third over the cap and was dropped. (2) `case_solved` was not got ready at start: its player was made on its first play, and a play more than 150 ms late is dropped. (3) It had one player: solved again within 1.4 s (Undo, the same piece) was dropped.
- *Why SoundPool for the clicks and not more ordinary players*: an ordinary player (Android's MediaPlayer) is a whole decoder and audio track per player; sixteen of them for one file, on top of the others, is what the platform warns against, while SoundPool is made for many short sounds at once from one decoded file (up to 32 streams in the package). The reason it was left on 2026-12-01 (it drops a play asked for while its file still loads) no longer holds: the players are got ready at start and `setSource` waits for the file to be loaded.

## Why
Owner, 2026-12-01: sound effects "in a low-bitrate vintage computer style", the fuller set, no music. From 2026-12-01 to 2026-12-11 the owner made the files with ElevenLabs (from the prompts in `output/prompts/sfx_prompts.txt`) and `py -3 tool/convert_sounds.py` turned them into the game's files. **Since 2026-12-12 every file is synthesised by `py -3 tool/make_sounds.py`** (Python standard library only; owner, 2026-12-11: "retro, vintage, low bit, simple, soothing beeping sounds", and 2026-12-12: "Make them more soft digital vintage"; docs/Sound.md section 9): no ElevenLabs sound ships, so ElevenLabs' terms no longer apply to the game. The plumbing was built first so that the sounds only needed dropping in; a file dropped in still plays.

**The package** is `audioplayers` (6.x, MIT, by Blue Fire): small, maintained, one API for Android, iOS, the desktops and the web, a low-latency mode meant for short effects, and several players at once. Considered: `just_audio` (made for long audio and playlists, heavier), `flutter_soloud` (lowest latency, but a native engine built from C++ on every platform), `soundpool` (no longer maintained). Flutter shows its licence on the Licences page by itself.

**The format** is WAV, mono, 22 050 Hz, 16 bit: every platform plays it without a decoder (an iPhone plays no Ogg), a short effect starts with no delay, and a second of it is 44 KB.

**The stream** (owner, 2026-12-01 evening: "sound is not heard even at full volume"; the screenshots show the phone on vibrate). Until then the game built its audio context with `respectSilence: true`, meant to make an iPhone's silent switch mute it. On Android the package turns that flag into the notification ringtone stream, which vibrate mutes whatever the media volume: on the owner's Pixel every effect was silent. Now the context is written per platform: the media stream on Android (where a game's sounds belong, and where the player's volume buttons act during play), "ambient" on iOS (the reason of the first version kept). The same evening the low-latency mode (Android's SoundPool) was left: it drops a play asked for while its file is still loading, which was every first play, as the game gave a pool of four players a new file on each play; and errors were swallowed without a word.

## Acceptance Criteria
- [x] The twenty-seven names, as the owner listed them (`test/services/sounds_test.dart`)
- [x] A missing file is silent; sound off is silent; a failing player is silent
- [x] Each thing the player does on the case screen is heard once, with a player that only writes down what it is asked (`test/services/sounds_test.dart`)
- [x] `magnifier_out` plays when the idle magnifying glass (APP-GAM-016) hides again because the player acts, and not when the glass goes to the find (owner, 2026-12-03: "Find a use for it"; `test/screens/magnifier_test.dart`)
- [x] The switch is in the menu, saved and restored
- [x] "right" at 0.8 of its loudness, every other effect at 1 (`test/services/sounds_test.dart`, 2026-12-03); since 2026-12-04 the motions' `door_land` at 0.7 (0.5 since 2026-12-07, APP-UX-030) and `board_land` at 0.5
- [x] The files of `door_land`, `board_land` and `sparkle` (by the owner on 2026-12-04; by `tool/make_sounds.py` since 2026-12-12)
- [x] Every clip heard within 5 ms of its start and the family one loudness (`test/services/sound_clips_test.dart`, 2026-12-11)
- [x] One click per object: while the board with the most objects of the detective pack is drawn, each object's click is asked for within 20 ms of its landing and every one is heard; at the closest landings of any pack case every click rings whole (`test/services/sound_pacing_test.dart`, fake players of the files' real lengths, 2026-12-07)
- [x] The jingle plays over three effects ringing, over the clicks in flight, late, and when solved again within its length (`test/services/sound_pacing_test.dart`, 2026-12-07)
- [ ] Heard on a phone by the owner: one click per object, and the jingle every time
- [ ] "right" heard on a phone at its new loudness (TODO: next phone round)
- [x] `audioplayers` is on the Licences page (it is in the build's licence registry: `NOTICES` of the release build names it)
- [x] The audio context per platform: Android media stream (not the ringtone stream), iOS ambient; getting ready without audio is silence (`test/services/sounds_test.dart`, 2026-12-01)
- [x] The files exist (`assets/sounds/`, all twenty-seven since 2026-12-03; `random_ready`, `zoom_in` and `zoom_out` were the last)
- [ ] Heard on a phone at media volume with the phone on vibrate (ManualTestPlan MT-30); silent mode checked on an iPhone (TODO 138)
- [ ] The owner decides whether sound is on at first start (docs/Sound.md)

## Implementation
`Sfx`, `Sounds`, `SoundPlayer`, `AudioSounds`, `soundContext`, `effectsOfTap` and `effectOfMode` in `lib/services/sounds.dart`; `Progress.sound`; the entry in `lib/screens/app_menu.dart` (`Wording.soundLabel`); the calls in `lib/screens/case_screen.dart`, `home_screen.dart` and `app_menu.dart`; `Sounds.load()` in `lib/main.dart`; `tool/make_sounds.py` (the clips, since 2026-12-12), `tool/convert_sounds.py` (a file from outside); `assets/sounds/` in `pubspec.yaml`.

## Related Tests
`test/services/sounds_test.dart`.

## Related Requirements
- [APP-GAM-016](../../app_requirements/gam/APP-GAM-016.md) — The Magnifying Glass Finds the Last Square
- [APP-UX-018](APP-UX-018.md) — The Phone Buzzes on Taps and Placements

## Related Docs
- [Sound.md](../../../Sound.md)
- [Licences.md](../../../Licences.md)
