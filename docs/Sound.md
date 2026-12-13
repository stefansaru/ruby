# Sound

Sound effects for the game. Written on 2026-12-01. **Since 2026-12-11 every clip is
made by code, as one family, by `tool/make_sounds.py` (section 9; softer and more
"digital vintage" since 2026-12-12); sections 1 to 6 tell how
the first files were made, by the owner with ElevenLabs, and stand as history.** The game knows 31
effects (27, since 2026-12-04 three for the motions of APP-UX-020, `door_land`,
`board_land` and `sparkle`, whose files the owner made on 2026-12-04, `input/new23`, converted to `assets/sounds/` the same day, and since 2026-12-12 `critter`, the chirp of a tapped critter, docs/features/BoardLife.md 14), played by one flutter_soloud mixer since 2026-12-12 (APP-UX-011), and has a "Sound" switch (section 7); the owner's files for all twenty-seven
are in `assets/sounds/` (twenty-four on 2026-12-01, the last three on 2026-12-03,
`docs/Art.md` 12.29). The owner heard nothing on the
phone on vibrate; the cause was the stream, fixed that evening (section 7), and
the fix has not been heard on a phone yet. This doc owns the list of effects, their style and the open points;
the prompts are written by `tool/write_sprite_prompts.py` (`SFX`, `SFX_STYLE`)
to `output/prompts/all_sfx_prompts.txt` (only the effects with no file yet; owner, 2026-12-04) and `every_sfx_prompt.txt` (all of them) on every run.

## 1. The ruling

Owner, 2026-12-01: "a prompt with the audio sfx that we could add, perhaps in
a low-bitrate vintage computer style." Asked how many, she chose the fuller
set (about twenty effects) and NO music. She makes them herself with the
text-to-sound-effect tool of ElevenLabs (https://elevenlabs.io/sound-effects).

## 2. The style, and why

- **One style for every effect: an old home computer's sound chip.** Square
  wave and noise channel, low bitrate, dry (no reverb, no echo), no voice, no
  music bed, short, soft. Reason: the owner's words above; it matches the
  pixel art; and short dry chip sounds stay small and never tire the ear in a
  game where a piece is placed hundreds of times.
- **The style sentence is repeated in every prompt** (`SFX_STYLE`). Reason:
  the tool makes one sound per prompt and knows nothing of the others, so a
  family only comes out if each prompt asks for the same instrument.
- **One family of pitches.** Up means good, forward, open, on; down means
  back, close, off; a flat low note means no; a thud without pitch means
  "blocked". Reason: the player learns the meaning from the contour, and
  pairs (menu open and close, zoom in and out, the glass popping up and away)
  are told apart without looking.
- **Soft, never alarming.** The game is cosy (docs/README.md): "wrong" is a
  low soft buzz, not a buzzer; "solved" is a small jingle, not a fanfare.
- **No music** (owner, 2026-12-01).

## 3. The effects

27 effects: 24 for every telling and one touch for each of the three
tellings. File names are the names below with the ending the tool gives
(`.mp3` or `.wav`); the owner saves them into `sounds/` at the top of the
project, which is the source folder.

| File | Plays when | Length (s) | Contour |
|---|---|---|---|
| `tap` | a card or a square is touched | 0.2 | one flat mid blip |
| `place` | a piece is set down on a square | 0.3 | low click, tiny rise |
| `lift` | a piece is taken off a square | 0.3 | tiny fall |
| `right` | a piece turns out to be placed correctly | 0.5 | two notes up, a fifth |
| `wrong` | a piece turns out to be placed incorrectly | 0.4 | flat low soft buzz |
| `hint_open` | the hint lamp is pressed | 0.4 | one high ping |
| `hint_step` | the hint shows its next reason | 0.2 | dry tick |
| `hint_one_left` | the hint has one square left | 0.6 | four high notes running up |
| `magnifier_pop` | the magnifying glass pops up | 0.4 | pop, chirp sliding up |
| `magnifier_out` | the idle magnifying glass hides again | 0.4 | chirp sliding down, pop |
| `target_found` | what was looked for is seen under the glass | 0.8 | three notes up, a major chord |
| `case_solved` | a case is solved | 1.4 | six notes up, the last held |
| `menu_open` | the menu opens | 0.3 | two quick notes up |
| `menu_close` | the menu closes | 0.3 | two quick notes down |
| `button` | any other button | 0.2 | one flat mid-low click |
| `toggle_on` | a switch is turned on | 0.3 | low then high |
| `toggle_off` | a switch is turned off | 0.3 | high then low |
| `zoom_in` | the map is made larger | 0.3 | glide up |
| `zoom_out` | the map is made smaller, or shown whole | 0.3 | glide down |
| `random_start` | a random case is being made | 0.8 | noise rattle, slowing |
| `random_ready` | the random case is ready | 0.4 | one clear ping |
| `error_blocked` | a square nobody can stand on is touched | 0.3 | dull thud, no pitch |
| `lesson_next` | the next page of a lesson | 0.4 | noise swish, tiny blip |
| `language_switch` | the language is changed | 0.5 | up, down, up |
| `cat_meow` | a case is solved in the cats' telling | 0.6 | one note bent up and down |
| `christmas_bell` | a case is solved at Christmas | 0.9 | five high tinkles, twice |
| `detective_sting` | a case is opened in the detective telling | 1.0 | two low notes, the second lower |
| `door_land` | a door of the main page lands (three in a row) | 0.3 | soft low pop, tiny bounce |
| `board_land` | an object lands on a new board (up to a dozen in a row) | 0.2 | tiny soft pop |
| `sparkle` | sparkles burst from the find of a solved case | 0.7 | high shimmer scattered upwards |
| `critter` | a critter of the board is tapped (since 2026-12-12; owner: "a tiny sound") | 0.5 | two quick high blips, a chirp |

The last three (owner, 2026-12-04, night: "maybe we would need a new popping sound";
APP-UX-020) are asked very soft and short because they come several at a time; the game
plays `door_land` at 0.5 (0.7 from 2026-12-04 to 2026-12-07; section 8, "The doors at
the start") and `board_land` at 0.5 of their loudness (the agent's choice, 2026-12-04). Since 2026-12-07 (APP-UX-011, section 8) `board_land` is heard once for every
object that lands, in step with it, each click whole; from 2026-12-05 to 2026-12-07 it was
heard at most once every 250 ms and four times a board, and before that it restarted on
its one player every 90 ms, cutting itself off. Each door has its own whole pop. No "door opens" whoosh was added: going through a door
already plays the mode's own touch (`detective_sting`, `cat_meow`, `christmas_bell`),
and two sounds at once on one tap would blur both.

When each plays is the proposal from the art side, written into the
prompts. The game plays some of them at other moments (the three
per-telling touches when the player goes through that story's door on the main page,
not when a case is solved; the menu chose the story until 2026-12-02): section 7 says when each is heard in the game.

## 4. How the prompts are used

`output/prompts/all_sfx_prompts.txt` says it for the owner: one effect per
prompt; the length set by hand to the seconds given (if the tool does not
take a length that short, its shortest: the rest is silence and is cut off);
prompt influence high; several tries, and the best kept; saved under the
given name into `sounds/`. To change a prompt, change `SFX` in the script,
not the text file: it is rewritten on every run.

## 5. Format in the game

Suggested by the art side: mono, 22 050 Hz, leading and trailing silence
trimmed, all effects brought to one loudness, in `assets/sounds/`, listed in
`pubspec.yaml`. Reason: chip sounds have nothing above 10 kHz worth keeping,
mono halves the size, and a click that starts late feels wrong. The game
took all of it and chose WAV over OGG (section 7: an iPhone plays no Ogg).
The sound switch is in the menu, with the drawn icons `icon_sound_on` and
`icon_sound_off` (docs/Art.md 12.10), and the game stays fully playable with
sound off.

## 6. Open points for the owner

- **The licence** (settled for the files in the game since 2026-12-11: they are made by
  `tool/make_sounds.py` and contain no ElevenLabs sound; what follows applies only if an
  ElevenLabs file comes back). Whether
  sound effects generated with ElevenLabs may be used in a commercial app
  depends on the plan the account is on and on ElevenLabs' terms at the time
  of generation; this doc does not know which plan the owner has and does not
  assert that the use is allowed. To do: read the current terms for sound
  effects for that plan, keep a note of the plan and the date with the
  sounds, and name the source in the licences screen if the terms ask for
  it.
- Whether the three per-telling touches are wanted at all, or one "solved"
  jingle is enough for every telling.
- Whether sound is on or off at first start.

## 7. In the game (written by the app agent, 2026-12-01)

What is built, so that the sounds only need dropping in (APP-UX-011). Since 2026-12-03
all twenty-seven files are in `assets/sounds/` (twenty-four since 2026-12-01; `random_ready`,
`zoom_in` and `zoom_out` came last).

- **The names** are the enum `Sfx` in `lib/services/sounds.dart`, each with the name of
  its file: the twenty-seven of the list above. A test holds the list to it.
- **A file is found by its name**: `assets/sounds/place.wav` is the sound of `place`.
  `.wav` is looked for first, then `.mp3`, `.ogg`, `.m4a`. An effect without a file is
  silent, with no error and nothing logged.
- **From the owner's files to the game's:**

      py -3 tool/convert_sounds.py            # sounds/ -> assets/sounds/
      py -3 tool/convert_sounds.py --check    # what is there, what is missing

  Save each effect in `sounds/` at the root of the repository under its name, in
  whatever format the generator gives (`sounds/place.mp3`). The tool writes
  `assets/sounds/<name>.wav`: one channel, 22 050 Hz, 16 bit, silence cut from both
  ends, levelled, three seconds at most. It needs `ffmpeg` on the PATH (it is on this
  machine); without it the files are copied as they are, which the game also plays.
  WAV because every platform plays it without a decoder (an iPhone plays no Ogg) and a
  short effect starts at once; a second is 44 KB. `sounds/` itself is not part of the
  build.
- **When each is heard** (the session says what happened, the screen names its sound; the call sites checked by the docs audit of 2026-12-03, owner, 2026-12-03, on the docs audit: "Docs follow the code"):

  | Effect | When |
  |---|---|
  | `tap` | A card is chosen; each square a long-press stroke of crosses passes over. |
  | `place` | A piece is put on a square, right or wrong. |
  | `right`, `wrong` | With `place`: the piece is on its own square, or not. |
  | `lift` | A piece is taken off. |
  | `error_blocked` | A square nobody can stand on is tapped; a random case could not be made. |
  | `hint_open`, `hint_step`, `hint_one_left` | The lamp opens a hint; a further step; the step that leaves one green mark. |
  | `magnifier_pop`, `magnifier_out` | The magnifying glass appears; the idle glass (after five idle seconds) hides again because the player did something (owner, 2026-12-03, on the docs audit: "Find a use for it"; `_hideGlass` in case_screen.dart plays it on a tap, scroll, the menu, the lamp or the walkthrough; silent when the glass goes to the find, where `target_found` and `case_solved` are heard; the glass no longer pops out after the find since 2026-12-03, APP-GAM-016). |
  | `target_found` | The last piece is put on the square the glass was showing. |
  | `case_solved` | The placement that solves the case (in place of `right`). |
  | `menu_open`, `menu_close` | The three-dots menu opens; it is put away without a choice. Also the question "leave the lesson?" after Back, opening and closing. |
  | `toggle_on`, `toggle_off` | Grid numbers, Sound, Vibration, and Heads (on) or Letters (off). |
  | `cat_meow`, `christmas_bell`, `detective_sting` | The player goes through that story's door on the main page (`home_screen.dart`; owner, 2026-12-03, on the docs audit: "Docs follow the code"). |
  | `language_switch` | A language is chosen. |
  | `button` | Start again; Undo; "+" for one more statement; the walkthrough's previous step and its X. |
  | `zoom_in`, `zoom_out` | The grid becomes larger than its normal size; it is back at it. |
  | `random_start`, `random_ready` | "Generate a random case" is pressed; the case is there. |
  | `lesson_next` | A step of a lesson's walkthrough moves on; the walkthrough is opened again. |
  | `door_land` | Each door of the main page as it lands, the first time the page shows (APP-UX-020); not when a tap finished the landing, not with reduced motion. |
  | `board_land` | Each object as it lands while a new board is drawn (APP-UX-020): one click per object, in step (`CaseMotion._boardPops`; owner, 2026-12-07, APP-UX-011; from 2026-12-05 to 2026-12-07 at most one every 250 ms and four a board). |
  | `sparkle` | Once, when the sparkles burst from the find of a solved case (APP-UX-020, `CaseMotion`). |
  | `critter` | A tap on a critter of the living board (docs/features/BoardLife.md 14), at half its loudness, with the tick of a tap; the tap then goes on to its square. |

- **The switch** is "Sound" in the three-dots menu, on at first, saved (key `sound`).
  Whether it should be on at first start is the owner's question above: it is one word
  in `Progress.init`.
- **Each effect's volume** (`Sfx.volume`, a share of its file's loudness): `right` plays
  at 0.8, every other effect at 1 (owner, 2026-12-03, problem 64: "The 'right' sound at
  80% of its loudness; only that one"). The volume is given to the player, not encoded
  into the file, so a file dropped in again keeps the balance (APP-UX-011).
- **The buzz** (APP-UX-018, 2026-12-03): each effect that answers a touch names its buzz
  (`Sfx.buzz`: a tick for a tap, light for `right` and `case_solved`, strong for `wrong`),
  and `Sounds.play` gives it whatever the sound switch says; the "Vibration" switch,
  under "Sound" in the menu, turns it off.
- **The engine** (since 2026-12-12) is `flutter_soloud` 5.1.1 (MIT), the version amethyst
  uses: one software mixer on its own native audio thread (`SoundEngine` in
  `lib/services/sounds.dart`). Reason: the effects came a fraction of a second after what
  is seen (owner, 2026-12-12); amethyst had the same and fixed it this way (amethyst
  `docs/features/AudioDesign.md`, "Tech stack"). Owner, the same day: "yes, switch the
  sounds to flutter_soloud now". What it does:
  - **Started once at the app's start** (`Sounds.load` gets the effects ready, which
    starts the engine), and **every effect decoded into memory at start** (`LoadMode.memory`;
    the twenty-seven files are a few hundred KB): the doors' pop first, the others once
    the doors have popped (section 8), in the order of `Sounds.warmed`.
  - **Read from the bundle as bytes** (`rootBundle.load`, then `loadMem`), never
    `loadAsset`: that copies the file into the app's cache folder first, which Android may
    empty while the app runs; amethyst crashed on it twice (AudioDesign.md, "Where a clip
    is loaded from").
  - **Each play a new voice** on the running mixer, fire and forget (`SoLoud.play`). The
    mixer mixes overlapping voices of one file: `board_land`'s sixteen and `door_land`'s
    three are no longer players but limits, how many plays of an effect may ring at once
    (`Sfx.voices`, section 8).
  - **The output kept running while the game is on screen** (the device's idle timeout
    off), so that no effect waits for the phone's output to start; SoLoud stops it 500 ms
    after the last sound otherwise. When the game is hidden it stops as soon as nothing
    rings, and starts again at once when the game is back (`Sounds.hide` and `Sounds.show`
    on the app's lifecycle, `lib/main.dart`).
- **The settings per platform** (`engineSettingsFor`):
  - **Android: the low-latency output** (SoLoud's default, AAudio's fast path), at
    48 kHz, the phone's own rate, with a period of 1024 frames (21 ms), half of SoLoud's
    default 2048 at 44.1 kHz (46 ms). Reason: the delay was the complaint; a period is the
    most a sound waits for the mixer. amethyst left this path on 2026-11-06 for Android
    Auto: only on the other one does SoLoud tag the stream, and a car listens only to a
    tagged stream that holds the audio focus. The game has no music and no car to reach.
    If the effects crackle on a phone, the period goes back to 2048 (one number).
  - **iOS: 48 kHz, 4096 frames, low latency off**, amethyst's settings: with SoLoud's
    defaults an iPhone crackled there (2026-09-18), resampling 44.1 kHz into too small a
    buffer. 4096 frames are 85 ms, which a tap and its sound do not show. Not yet built
    on an iPhone.
- **The stream** (since 2026-12-01, evening): on Android the **media stream**, at the
  media volume, heard on a phone on vibrate, taking no audio focus, so the player's music
  goes on: on the low-latency path SoLoud sets no usage, and AAudio's own default is
  media; nothing asks for the focus. On iOS the **"ambient"** category, muted by the
  ring/silent switch, mixing with other audio: set at launch in
  `ios/Runner/AppDelegate.swift`, as SoLoud leaves the audio session to the app. Until
  2026-12-01 the game asked the package of the time to "respect silence", which on Android
  is the notification ringtone stream: a phone on vibrate muted every effect, whatever its
  media volume. That was why the owner heard nothing "even at full volume" (the
  screenshots show vibrate).
- **A failure** is silence for the player and a line in the debug log for a developer
  (`sound: <file>: <error>`, debug builds only); until 2026-12-01 it was swallowed.
- **Not heard yet by the owner** (TODO 138): the plumbing and the engine's settings are
  tested (`test/services/sounds_test.dart`; the engine itself does not load under
  `flutter test`); hearing it on the phone on vibrate is ManualTestPlan MT-30.

## 8. Clean sound (APP-UX-030, 2026-12-05)

Owner, 2026-12-05: "The SFX sounds weird when the app starts like sounds appear to be
mixed in an overlapping manner. The same happens when the board is being built ... We
should ensure a clean start of the app, board, etc. wherever sounds are played, to sound
clean." Ruling the same day, "Few clean pops". What the game does since that day, each
with its reason:

- **No effect cuts itself off.** Each effect has `Sfx.voices` voices: `door_land` 3 (the
  three doors land 180 ms apart and each pop rings 440 ms), `board_land` 16 (since
  2026-12-07; 2 before, when its pops came 250 ms apart), `case_solved` 2 (since
  2026-12-07), every other effect 1. A play takes a
  voice that has rung out; when none has, the play is dropped. Reason: until that day each
  play did `stop()` then `resume()` on the one player of its effect, and `board_land`,
  asked for every 90 ms, cut itself off at every pop: the stutter the owner heard. A seek
  to the start cuts off just the same. Since 2026-12-12 each play is a new voice of the
  mixer (section 7), which cuts nothing off; the count stays as a limit.
- **At most three effects at once**; one more is dropped. Reason: the busiest moment, the
  last placement, is three (`place`, `target_found`, `case_solved`); more short chip
  sounds than that are heard as noise.
- **Never late.** The effects that play without a touch (`door_land`, `board_land`,
  `sparkle`, `magnifier_pop`) are got ready first at start, then those of the moves. A
  play whose voice was not ready and would start more than 150 ms after it was asked for
  is dropped. Reason: `door_land` was not got ready, so the three door pops waited for its
  player and came out late and together. Since 2026-12-12 every effect is got ready at
  start (section 7).
- **The board: one click per object, in step** (since 2026-12-07; owner: "When objects
  appear the sounds should be one after the other somehow, but currently only about two
  clicks one after the other are played", ruled "One click per object, in step"). Each
  object that lands asks for its click in that frame. Sixteen voices of the one decoded
  file, each play a new voice of the mixer, enough for a click every 21 ms (270 ms and the 60 ms
  margin over sixteen) each to ring whole; the closest landings of any pack case are 37 ms apart (31 objects,
  2026-12-07). They stand outside the cap of three (`Sfx.uncapped`; from 2026-12-07 to
  2026-12-12 they went through Android's SoundPool, docs/History.md). From 2026-12-05 to 2026-12-07 the rule was "few clean pops", at most one every
  250 ms and four a board, which on most boards was two or three clicks: the owner's
  complaint. The doors: one pop each.
- **The doors at the start: one soft pop each, in step, never a lump** (since 2026-12-07;
  owner: "can we fix the sounds when the game starts and the three options appear, so
  that they are properly mixed?", asked what is wrong: "They pile up / clip"; APP-UX-030
  rule 7). Found: the main page asked for the pops from the landing's ticks in a loop, so
  a long first frame passed two or three landing times and started that many pops
  together; at 0.7 the file (peak 0.551 of full scale) summed to 0.771 for two on the same
  sample and 1.156 for three, which clips; the pops were on ordinary players, whose start
  lags, queued behind the making of the other players at start. Nothing else sounds at the
  start (the splash video, when there is one, is at volume 0). Since then:
  - `door_land` at **0.5**: three on the same sample peak at **0.826**, the three at their
    own offsets (0, 180, 360 ms) at **0.333** (0.465 at 0.7). Reason: the volume holds
    whatever bunches them; at their offsets alone they never clip.
  - At most one pop a frame and never two within 90 ms (`HomeScreen.popSpacing`); a pop
    still owed when the landing has ended follows from a timer at that spacing.
  - Three voices, outside the cap, like the board's clicks (on Android's SoundPool until
    2026-12-12).
  - The other effects are got ready only once the doors have popped (`Sounds.startHeard`;
    at once when nothing lands, or on the first play of any other effect).
  Measured with the samples of `assets/sounds/door_land.wav` (22 050 Hz, 440 ms); a test
  sums them at the same offsets.
- **The jingle always plays** (since 2026-12-07; owner: "sometimes the congratulations
  jingle is not played"). `case_solved` is never dropped by the cap nor for being late,
  is got ready at start with `target_found`, and has two voices. Found that day: the
  last placement asks for `place`, `target_found`, `case_solved`; with the `place` and
  `right` of a placement made less than half a second before still ringing, the jingle
  came over the cap of three and was dropped; and on the first solve of a session its
  player was still being made, so the play came more than 150 ms late and was dropped.
- **Every file starts and ends at silence.** 26 of the 30 files started or ended on a
  sample more than 1% of full scale from zero (`toggle_off` +0.565, `random_ready`
  -0.424, `button` +0.405, `place` -0.381, `lift` +0.368, `toggle_on` +0.171, ...); the
  speaker jumps to it at once, a click on top of the effect. `tool/clean_sounds.py` gave
  each a half-cosine fade of 4 ms in and out (8 ms at an edge louder than a quarter of
  full scale), nothing else changed (loudness, length, 22 050 Hz mono 16 bit); the
  originals are in `output/sounds_original_2026-12-05/`. Run it again after
  `tool/convert_sounds.py` brings a new file: it fades a new file and leaves a clean one
  alone; `--check` prints each file's first and last sample. A test holds every file's
  edges within 1% of full scale.

## 9. The sounds made by code (2026-12-11, night; softer on 2026-12-12)

Owner, 2026-12-11, evening: "also i think the sounds need some improvement ... sounds are
not realtime. They sound a bit off after the objects appear when the grid is started.
Please try to sync the beep in the audio with what is seen on the screen. Perhaps some
trimming needs to happen at the beginning of each audio clip. Also when the detective
starts, it shounds like a hollow thud. Perhaps we could use something like a trumpet.
Anyway I'd like to regenerate all sounds with vintage soft beep sounds. We could have like
a rework of these sounds? I would aim for retro, vintage, low bit, simple, soothing beeping
sounds, for clicking, taps, character placement, every interaction with the UI should have
a soft retro beep that is satisfactory, and pleasant" (TODO "The sounds reworked"; written
as WP-001 for the Mac, done on the PC).

Owner, 2026-12-12, after hearing the first family made by code: keep the four-note
Detective call (the three-note alternative dropped), and for the whole family: **"Make
them more soft digital vintage"**. The family of 2026-12-11 (smooth envelopes, -15 dBFS,
bells that rang) is the second round in the comparison folder; what follows is the third.

### How they are made

    py -3 tool/make_sounds.py                  # writes the 30 clips into assets/sounds/
    py -3 tool/make_sounds.py --out DIR        # into another folder
    py -3 tool/make_sounds.py --measure DIR    # the table below, for any folder of clips

Python 3 and its standard library only (`wave`, `math`, `struct`; no numpy, no ffmpeg), so
any machine can run it; the same run writes the same bytes, in about a second. Reason: a
family only comes out when every clip is built from the same pieces, and a clip made by
code can be changed by one line and made again, which a generated recording cannot. No
ElevenLabs sound is in the game any more, so its terms no longer apply (docs/Licences.md).

Since 2026-12-12 every clip is an early handheld's or home computer's sound chip played
gently (owner: "more soft digital vintage"):

- **Two voices only**: a triangle in sixteen steps, and a square (50%, or a narrow 25%
  pulse for the Cats' door and the Detective's bugle). No noise, no bell partials, nothing
  that rings long.
- **The chip's own rate and depth**: every clip is worked out at 11 025 Hz in 6-bit
  samples (64 levels over full scale), each sample held twice into the game's 22 050 Hz
  file. That is the low-bit grain: a quiet tail falls to a few levels and is heard as a
  small digital buzz. A low-pass at about 3.2 kHz before the chip's rate (2.8 kHz for the
  bugle) and a gentle one at 6 kHz after the holding: little treble.
- **Stepped envelopes**: the volume changes once a frame (120 a second) in sixteen levels,
  as a 4-bit volume register; a note's tail falls in audible steps, not smoothly. Only the
  first 1.5 ms of a note are a smooth ramp, so nothing starts on a click.
- **Arpeggio steps, no glides**: a sweep up or down (zoom, the magnifying glass, the doors'
  pop) is three or four notes of the chord, 20 to 45 ms each. The bugle's scoop is one
  step: its first 15 ms a little under the note.
- **The pitches**: one scale, C major, mostly C5 to G6. Up means good, forward, open, on;
  down means back, close, off (section 2, kept).
- **Quiet, one loudness**: the loudest 50 ms of every clip at -18 dBFS RMS (-15 on
  2026-12-11), no peak above -6 dBFS (-3 before). `door_land` alone is set by its peak,
  0.56 of full scale, because three of its pops may meet on one sample at 0.5 each
  (section 8; `sound_pacing_test`: between 0.8 and 0.9); the game plays it at 0.5, so it is
  heard at about -11 dBFS peak. The game's own volumes (`Sfx.volume`: `right` 0.8,
  `door_land` and `board_land` 0.5) are unchanged.
- **The format**: 22 050 Hz, mono, 16 bit, as before; first and last sample at zero.

### The head of every clip

"Head" is the silence before the first sample above -40 dBFS; "onset" is the first sample
within 12 dB of the clip's own peak, where the ear hears it start, both in ms. Before: the
ElevenLabs files as cleaned on 2026-12-05 (`output/scratch/sounds/old/`); 12-11: the first
family made by code (`new/`); 12-12: the clips in the game now (`new2/`).

| Clip | Head before | Onset before | Head 12-11 | Onset 12-11 | Head 12-12 | Onset 12-12 |
|---|---|---|---|---|---|---|
| `board_land` | 0.5 | 1.8 | 0.1 | 0.7 | 0.3 | 0.7 |
| `button` | 1.2 | 2.3 | 0.1 | 0.6 | 0.2 | 0.4 |
| `case_solved` | 7.8 | 12.8 | 0.2 | 0.9 | 0.3 | 0.5 |
| `cat_meow` | 22.1 | 40.5 | 0.2 | 0.6 | 0.5 | 0.5 |
| `christmas_bell` | 3.3 | 65.4 | 0.3 | 1.0 | 0.3 | 0.7 |
| `detective_sting` | 1.2 | 4.5 | 0.5 | 2.8 | 0.4 | 0.8 |
| `door_land` | 0.7 | 2.2 | 0.1 | 1.0 | 0.1 | 1.0 |
| `error_blocked` | 2.1 | 3.5 | 0.1 | 2.0 | 0.2 | 0.5 |
| `hint_one_left` | 1.1 | 5.9 | 0.3 | 0.9 | 0.4 | 0.5 |
| `hint_open` | 1.5 | 7.2 | 0.3 | 0.7 | 0.3 | 0.5 |
| `hint_step` | 0.6 | 1.7 | 0.1 | 0.5 | 0.4 | 0.5 |
| `language_switch` | 0.5 | 2.8 | 0.1 | 0.7 | 0.5 | 0.6 |
| `lesson_next` | 1.5 | 171.1 | 0.2 | 0.8 | 0.5 | 0.7 |
| `lift` | 0.9 | 2.5 | 0.2 | 0.7 | 0.3 | 0.6 |
| `magnifier_out` | 2.2 | 11.2 | 0.2 | 0.6 | 0.3 | 0.6 |
| `magnifier_pop` | 2.1 | 4.6 | 0.1 | 0.6 | 0.5 | 0.5 |
| `menu_close` | 1.3 | 52.1 | 0.4 | 0.6 | 0.5 | 0.5 |
| `menu_open` | 1.4 | 7.8 | 0.1 | 0.7 | 0.5 | 0.6 |
| `place` | 1.0 | 4.5 | 0.2 | 0.6 | 0.3 | 0.5 |
| `random_ready` | 0.9 | 3.5 | 0.1 | 1.3 | 0.3 | 0.5 |
| `random_start` | 1.8 | 14.6 | 0.1 | 0.7 | 0.2 | 0.6 |
| `right` | 0.6 | 2.0 | 0.2 | 0.6 | 0.5 | 0.5 |
| `sparkle` | 1.5 | 28.8 | 0.3 | 1.0 | 0.5 | 0.6 |
| `tap` | 0.5 | 1.5 | 0.1 | 0.6 | 0.5 | 0.6 |
| `target_found` | 1.5 | 5.9 | 0.2 | 1.8 | 0.6 | 0.8 |
| `toggle_off` | 0.7 | 3.6 | 0.2 | 0.7 | 0.3 | 0.6 |
| `toggle_on` | 0.8 | 1.9 | 0.2 | 0.6 | 0.3 | 0.5 |
| `wrong` | 0.5 | 2.2 | 0.1 | 1.6 | 0.2 | 1.5 |
| `zoom_in` | 2.1 | 15.8 | 0.1 | 0.8 | 0.6 | 0.7 |
| `zoom_out` | 2.9 | 34.3 | 0.3 | 0.9 | 0.4 | 0.5 |

What it shows: the old files had almost no head silence (the cleaning of 2026-12-05 and
`tool/convert_sounds.py` had cut it); the late ones were late by their shape, a slow swell
(`lesson_next` 171 ms, `christmas_bell` 65 ms, `menu_close` 52 ms, `cat_meow` 41 ms). Every
clip made by code is heard within 2 ms. `board_land`, the click of the objects landing (the
owner's "a bit off after the objects appear"), was already heard within 2 ms of its start:
if it still sounds late on the phone, the lag is in the playing (the phone's audio output,
or the frame the game asks for it in), not in the file, and can only be fixed in the
game's code (a question for the owner, not done here).

### The clips (2026-12-12)

Length is the file's; peak and RMS (the loudest 50 ms) in dBFS. When each plays: section 7.
"Tri" is the triangle, "sq" the square.

| Clip | Length (ms) | Peak | RMS | What it is |
|---|---|---|---|---|
| `tap` | 40 | -9.4 | -18.0 | one tri blip, G5 |
| `button` | 35 | -13.2 | -18.2 | one sq click, C5 |
| `place` | 160 | -16.1 | -18.0 | placing a person: two sq notes up a fourth, G5 C6 |
| `lift` | 140 | -16.1 | -18.0 | the same down, C6 G5 |
| `right` | 270 | -14.5 | -18.0 | tri G5 then D6, a fifth up |
| `wrong` | 270 | -13.2 | -18.0 | a low soft "uh-uh", tri A3 then G3 |
| `hint_open` | 180 | -12.0 | -18.0 | one tri ping, E6 |
| `hint_step` | 30 | -10.1 | -18.0 | a dry tri tick, C6 |
| `hint_one_left` | 300 | -14.5 | -18.0 | four notes running up, C6 D6 E6 G6 |
| `magnifier_pop` | 160 | -13.3 | -18.1 | arpeggio up an octave, G5 B5 D6 G6 |
| `magnifier_out` | 160 | -13.2 | -18.0 | the same down |
| `target_found` | 950 | -12.1 | -18.1 | tri C5 E5 G5, then C6 over E5 stepping away |
| `case_solved` | 1150 | -13.2 | -17.0 | sq arpeggio C5 E5 G5 C6 E6, then sq C6 over tri E5 stepping away |
| `menu_open` | 115 | -13.2 | -18.0 | two quick tri notes up, E5 A5 |
| `menu_close` | 115 | -13.2 | -18.0 | the same down |
| `toggle_on` | 115 | -18.1 | -18.9 | sq C5 then C6 |
| `toggle_off` | 115 | -16.1 | -17.9 | sq C6 then C5 |
| `zoom_in` | 185 | -13.2 | -18.0 | up the chord, C5 E5 G5 C6 |
| `zoom_out` | 185 | -13.2 | -18.0 | down the chord, C6 G5 E5 C5 |
| `random_start` | 648 | -9.3 | -18.0 | a die rolling: eight tri blips of the scale, slowing |
| `random_ready` | 220 | -11.0 | -18.0 | one tri ping C6 over a quiet sq C5 |
| `error_blocked` | 120 | -13.2 | -18.0 | a soft low bonk, tri E3 then C3 |
| `lesson_next` | 155 | -11.1 | -17.9 | a page turned: E5 G5 A5 quick, then C6 |
| `language_switch` | 285 | -14.5 | -18.0 | up, down, up: E5 A5 G5 C6 |
| `cat_meow` | 370 | -16.1 | -17.9 | the Cats' door: narrow pulse G5 B5 D6, back B5 A5 |
| `christmas_bell` | 500 | -11.1 | -18.0 | the Christmas door: a small chime of short tri notes, E6 C6 G5 C6 |
| `detective_sting` | 720 | -14.5 | -18.0 | the Detective's door (the owner's choice, 2026-12-12): a soft bugle call G4 C5 E5 G5 on the narrow pulse over a tri octave below, the last held with a stepped vibrato |
| `door_land` | 340 | -5.0 | -10.4 | a soft low pop G4 then C4, a tiny C5 bounce, over in 120 ms; silence to 340 ms; played at 0.5 |
| `board_land` | 270 | -11.1 | -17.9 | a tiny pop E6 then C6, a faint echo at 110 ms; silence to 270 ms; played at 0.5 |
| `sparkle` | 320 | -9.3 | -18.0 | six short tri blips scattered upwards, G5 to C7 |

**Why some clips end in silence.** The game counts a clip as ringing for its length and
60 ms (`AudioSounds.marginMs`), and its tests hold the pacing to the files' lengths
(`test/services/sound_pacing_test.dart`): the three doors, 180 ms apart, each on its own
voice only if a door's clip lasts over 300 ms; the sixteen voices of `board_land` stay
busy when it lasts over 230 ms, and keep up with the closest landings when it lasts under
about 350 ms; `target_found` and `case_solved` are still ringing 900 ms on (over 840 ms),
`place` is not; `tap` is under 140 ms. The clips keep to all of it; the Dart code is
unchanged.

A test holds the clips to this (`test/services/sound_clips_test.dart`): every clip sounds
within 5 ms, its loudest 50 ms within 1.5 dB of -18 dBFS, no peak above -6 dBFS (the door
pop at 0.56), and every effect has its maker in the script. The three rounds side by side
for the owner in `output/scratch/sounds/` (`old/`, `new/`, `new2/`, README.md). Not heard on
a phone yet.

`tool/convert_sounds.py` and `tool/clean_sounds.py` (sections 7 and 8) stay for a file that
comes from outside; running `tool/make_sounds.py` after them writes over what they wrote.
