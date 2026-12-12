# APP-UX-030 — Clean Sound: No Effect Cut Off, None Late, Few at Once

**Tags:** UX, Sound, Motion, Startup
**Status:** 🟡 Built, not heard on a phone (written 2026-12-05; rules 3 to 5 amended 2026-12-07 by APP-UX-011's one click per object and the jingle that always plays; rule 7, the doors at start, 2026-12-07)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every sound effect of the game (APP-UX-011) is heard clean: whole, on time, from silence to silence, and never in a pile. At the start of the app (the three doors landing on the main page), while a new board is drawn (the objects landing), and everywhere else.

1. **No effect cuts another play of itself off.** An effect has `Sfx.voices` voices (`door_land` 3, `board_land` 16, `case_solved` 2, every other one 1; `board_land` 2 and `case_solved` 1 until 2026-12-07); a play is given a voice that has rung out, and is dropped when none has. Since 2026-12-12 each play is a new voice of one mixer (APP-UX-011), which cuts nothing off; until then they were players of the phone's, never stopped and started again while they rang (`AudioSounds` in `lib/services/sounds.dart`).
2. **Every file starts and ends at silence**: a half-cosine fade of 4 ms in and out (8 ms where the edge was louder than a quarter of full scale), given once to the files by `tool/clean_sounds.py`, the originals kept in `output/sounds_original_2026-12-05/`. Nothing else in the files changes: not their loudness, length or format (22 050 Hz, mono, 16 bit). The first and the last sample of every file are within 1% of full scale of zero.
3. **The effects that play without a touch are got ready at start, before the others**: `door_land`, `board_land`, `sparkle` and `magnifier_pop`, then `case_solved` and `target_found` (since 2026-12-07) (`Sounds.warmed`, in that order, then the effects of the moves, then since 2026-12-12 every other effect). A play whose voice was not ready, and that would start more than 150 ms after it was asked for (`AudioSounds.lateMs`), is dropped: never heard late, bunched with the ones after it. The case-solved jingle is the exception since 2026-12-07: late, it is still heard (APP-UX-011).
4. **The board: one click per object, in step** (since 2026-12-07; APP-UX-011): every object that lands has its own soft click, each let ring out on its own voice (on Android's SoundPool from 2026-12-07 to 2026-12-12). **The doors**: one pop each, never cut off (three voices for three doors). From 2026-12-05 to 2026-12-07 the board had "few clean pops": at most one every 250 ms and four a board (docs/History.md).
5. **At most 3 effects sound at once** (`AudioSounds.atOnce`); one more is dropped. Since 2026-12-07 two stand outside the cap (APP-UX-011): the board's clicks are neither counted nor held back, and the case-solved jingle is never dropped by it.
6. Playing still never throws and never holds the game up (APP-UX-011); the stream (media on Android, no audio focus) is unchanged.
7. **The doors at the app's start: one soft pop each, in step, never a lump** (since 2026-12-07):
   - **Volume 0.5** (`Sfx.doorLand.volume`; 0.7 from 2026-12-04 to 2026-12-07), chosen from the file's samples so that even the three pops started on the same sample stay below full scale: `door_land.wav` peaks at 0.551, three at once at 1.652 of full scale; times 0.5 that is **0.826** (it was **1.156** at 0.7, clipped). At the doors' own offsets (0, 180, 360 ms: they land at 330, 510 and 690 ms of the landing) the sum peaks at **0.333** (0.465 at 0.7).
   - **Each pop at its own time**: a door's pop is asked for in the first frame past its landing time (`HomeScreen.landedAt`), at most one a frame and never within `HomeScreen.popSpacing` (90 ms, half the 180 ms between landings) of the one before; a pop still owed when the landing has ended (a long frame) follows at that spacing from a timer. None is dropped for coming late in this way.
   - **Outside the cap, three voices, one per door** (`Sfx.uncapped`, like the board's clicks; named `lowLatency` and played through Android's SoundPool until 2026-12-12, when every effect moved to one live mixer, APP-UX-011).
   - **Nothing else at the start**: no effect plays before or with the doors, and the other effects are got ready only once the doors have popped (`Sounds.startHeard`, called by the main page after its last pop, at once when nothing lands; also by the first play of any other effect), so that the start of the three pops does not wait behind the getting ready of the others.

## Why
Owner, 2026-12-05: "The SFX sounds weird when the app starts like sounds appear to be mixed in an overlapping manner. The same happens when the board is being built ... We should ensure a clean start of the app, board, etc. wherever sounds are played, to sound clean." Ruling taken the same day by multiple choice, "Few clean pops": "at most one board pop every 250 ms, each let ring out (never cut), at most 4 per board; the doors: one pop each, never cut off."

What the coordinator found that day, and what each rule answers:
- `board_land` (354 ms) was asked for every 90 ms, and each play did `stop()` then `resume()` on the one player of that effect: each pop cut the last one off, heard as a stutter. Rules 1 and 4. *Why a pool and not `seek(Duration.zero)`*: a seek on a ringing player cuts it off just the same; a player in the package's `ReleaseMode.stop` is stopped and back at its start once it has rung out, so a rung-out player needs one call, `resume()`.
- `door_land` was not got ready at start: its player was made on its first play while seven others were being made, so the three door pops came late and bunched together. Rule 3; and a late play is dropped rather than heard on top of the next.
- 26 of the 30 files (the coordinator counted 17 of 27 with an edge far from zero) started or ended on a sample more than 1% of full scale from zero (`toggle_off` +0.565, `random_ready` -0.424, `button` +0.405, `place` -0.381, `lift` +0.368): the speaker jumps there at once, a click on top of the effect. Rule 2. *Why a fade and not cutting to the next zero crossing*: a fade of a few ms is too short to hear as a fade and keeps the file's length, so the timings of the motions stay as they are.
- *Why at most 3 at once* (rule 5): the last placement plays `place`, `target_found` and `case_solved` together; more than three short chip sounds at once are heard as noise, not as three things.

Rule 7: owner, 2026-12-07: "can we fix the sounds when the game starts and the three options appear, so that they are properly mixed?"; asked what is wrong, chose "They pile up / clip". What was found that day (no phone heard; measured on the file and read in the code):
- The three pops were asked for from the landing's ticks with a `while` loop: a long frame (the first frames of the app are the slowest: the art decoded, the page laid out) passed two or three landing times at once and asked for that many pops in the same frame, started together.
- At 0.7 two pops on the same sample peak at 0.771 and three at 1.156 of full scale: three together clip (the crackle); two together are a single louder pop (the lump).
- The pops were on ordinary players (MediaPlayer), whose start lags by a varying amount, and their `resume()` calls queued on the phone behind the making of the other players got ready at start (three for the doors, sixteen for the clicks, then the rest), which bunches them further.
- Nothing else plays at the start: `Sounds.load` only gets players ready, the splash video (when there is one) is set to volume 0, and no tap is made. The doors' pops were the only sound.
*Why a volume safe for three at once and not only for the 180 ms offsets*: at their offsets the pops never clip at any volume up to 1 (0.665 at 1); only a bunching does, and a frame or the phone can still bunch them, so the volume is the guarantee and the spacing is for the ear.

## Acceptance Criteria
- [x] An effect played again while its players ring is dropped, never cut off; `door_land` three times in 360 ms is three whole pops; a play more than 150 ms late is dropped; a fourth sound at once is dropped (`test/services/sound_pacing_test.dart`, with a fake clock and fake players, 2026-12-05)
- [x] While a board is drawn, one click per object, each whole (`test/services/sound_pacing_test.dart`, 2026-12-07; at least 250 ms apart and at most 4 from 2026-12-05 to 2026-12-07)
- [x] Every file in `assets/sounds/` starts and ends within 1% of full scale of zero, in the game's format (`test/services/sound_pacing_test.dart`, 2026-12-05)
- [x] The effects that play without a touch are got ready first (`test/services/sound_pacing_test.dart`)
- [x] The doors at start: three pops asked for at their landing times, at 0.5, none dropped, each on its own player of the pool; a long frame that passes two landings at once still gives pops 90 ms or more apart, and one that passes the end gives the rest from a timer; the sum of three pops on the same sample, and at the doors' offsets, stays below full scale, computed from the WAV samples; nothing but the doors' players is made before the doors have popped (`test/services/sound_pacing_test.dart`, `test/screens/motion_test.dart`, 2026-12-07)
- [ ] Heard on a phone by the owner: the app's start, a board being built, a solved case

## Implementation
`Sfx.voices`, `Sfx.always`, `Sfx.uncapped`, `Voice`, `AudioSounds` (`atOnce`, `lateMs`, the pool), `Sounds.warmed`, `Sounds.atStart` and `Sounds.startHeard` in `lib/services/sounds.dart`; `HomeScreen.popSpacing` and `_HomeScreenState._pops` in `lib/screens/home_screen.dart`; `CaseMotion._boardPops` in `lib/screens/case_motion.dart`; `tool/clean_sounds.py` (`--check` prints each file's edges).

## Related Requirements
- [APP-UX-011](APP-UX-011.md) — the effects, their files and their players; this one replaces its "one player per effect"
- [APP-UX-020](APP-UX-020.md) — the motions whose pops these are; this one replaces the 90 ms between the board's pops

## Related Docs
- [Sound.md](../../../Sound.md)
