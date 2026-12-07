# Sound

Sound effects for the game. Written on 2026-12-01. The game knows 30
effects (27, and since 2026-12-04 three for the motions of APP-UX-020, `door_land`,
`board_land` and `sparkle`, whose files the owner made on 2026-12-04, `input/new23`, converted to `assets/sounds/` the same day) and has a "Sound" switch (section 7); the owner's files for all twenty-seven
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

- **The licence must be checked before the game is published.** Whether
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
- **The package** is `audioplayers` (MIT). Why this one: APP-UX-011.
- **The stream** (since 2026-12-01, evening): on Android the **media stream**, at the
  media volume (usage "game", content "sonification", no audio focus, so the player's
  music goes on); on iOS the **"ambient"** category, muted by the ring/silent switch,
  mixing with other audio (`soundContext()` in `lib/services/sounds.dart`). Until then
  the game asked the package to "respect silence", which on Android is the notification
  ringtone stream: a phone on vibrate muted every effect, whatever its media volume. That
  was why the owner heard nothing "even at full volume" (the screenshots show vibrate).
- **The players**: in the package's ordinary mode (MediaPlayer on Android), each given
  its file once; since 2026-12-05 a few per effect and never cut off (section 8). Not the
  low-latency mode (SoundPool): it drops a play asked for while its file loads, which was
  every first play, since a pool of four players was given a new file on each play. The
  exceptions since 2026-12-07 are `board_land`, one click per object, and `door_land`, the
  doors at the start (section 8): their players (sixteen and three) are in the low-latency
  mode, got ready at start, each given the file once and waited for until it is loaded.
- **A failure** is silence for the player and a line in the debug log for a developer
  (`sound: <file>: <error>`, debug builds only); until 2026-12-01 it was swallowed.
- **Not heard yet by the owner** (TODO 138): the plumbing and the audio context are
  tested (`test/services/sounds_test.dart`); hearing it on the phone on vibrate is
  ManualTestPlan MT-30.

## 8. Clean sound (APP-UX-030, 2026-12-05)

Owner, 2026-12-05: "The SFX sounds weird when the app starts like sounds appear to be
mixed in an overlapping manner. The same happens when the board is being built ... We
should ensure a clean start of the app, board, etc. wherever sounds are played, to sound
clean." Ruling the same day, "Few clean pops". What the game does since that day, each
with its reason:

- **No effect cuts itself off.** Each effect has `Sfx.voices` players: `door_land` 3 (the
  three doors land 180 ms apart and each pop rings 440 ms), `board_land` 16 (since
  2026-12-07; 2 before, when its pops came 250 ms apart), `case_solved` 2 (since
  2026-12-07), every other effect 1. A play takes a
  player that has rung out; when none has, the play is dropped. Reason: until that day each
  play did `stop()` then `resume()` on the one player of its effect, and `board_land`,
  asked for every 90 ms, cut itself off at every pop: the stutter the owner heard. A seek
  to the start cuts off just the same; a player in `ReleaseMode.stop` is back at its start
  once rung out, so starting it again is one call, `resume()`.
- **At most three effects at once**; one more is dropped. Reason: the busiest moment, the
  last placement, is three (`place`, `target_found`, `case_solved`); more short chip
  sounds than that are heard as noise.
- **Never late.** The effects that play without a touch (`door_land`, `board_land`,
  `sparkle`, `magnifier_pop`) are got ready first at start, then those of the moves. A
  play whose player was not ready and would start more than 150 ms after it was asked for
  is dropped. Reason: `door_land` was not got ready, so the three door pops waited for its
  player and came out late and together.
- **The board: one click per object, in step** (since 2026-12-07; owner: "When objects
  appear the sounds should be one after the other somehow, but currently only about two
  clicks one after the other are played", ruled "One click per object, in step"). Each
  object that lands asks for its click in that frame. The clicks go through Android's
  SoundPool (the package's low-latency mode, `Sfx.lowLatency`): sixteen players share one
  loaded file and each play is a new stream, enough for a click every 26 ms (44 objects) each
  to ring its 354 ms whole; the closest landings of any pack case are 37 ms apart (31
  objects, 2026-12-07). They stand outside the cap of
  three. From 2026-12-05 to 2026-12-07 the rule was "few clean pops", at most one every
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
  start (the splash video, when there is one, is at volume 0). Now:
  - `door_land` at **0.5**: three on the same sample peak at **0.826**, the three at their
    own offsets (0, 180, 360 ms) at **0.333** (0.465 at 0.7). Reason: the volume holds
    whatever bunches them; at their offsets alone they never clip.
  - At most one pop a frame and never two within 90 ms (`HomeScreen.popSpacing`); a pop
    still owed when the landing has ended follows from a timer at that spacing.
  - On the pool for short sounds, three players, like the board's clicks.
  - The other effects are got ready only once the doors have popped (`Sounds.startHeard`;
    at once when nothing lands, or on the first play of any other effect).
  Measured with the samples of `assets/sounds/door_land.wav` (22 050 Hz, 440 ms); a test
  sums them at the same offsets.
- **The jingle always plays** (since 2026-12-07; owner: "sometimes the congratulations
  jingle is not played"). `case_solved` is never dropped by the cap nor for being late,
  is got ready at start with `target_found`, and has two players. Found that day: the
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
