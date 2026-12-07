# APP-UX-030 — Clean Sound: No Effect Cut Off, None Late, Few at Once

**Tags:** UX, Sound, Motion, Startup
**Status:** 🟡 Built, not heard on a phone (written 2026-12-05; rules 3 to 5 amended 2026-12-07 by APP-UX-011's one click per object and the jingle that always plays)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Every sound effect of the game (APP-UX-011) is heard clean: whole, on time, from silence to silence, and never in a pile. At the start of the app (the three doors landing on the main page), while a new board is drawn (the objects landing), and everywhere else.

1. **No effect cuts another play of itself off.** An effect has `Sfx.voices` players (`door_land` 3, `board_land` 16, `case_solved` 2, every other one 1; `board_land` 2 and `case_solved` 1 until 2026-12-07); a play is given a player that has rung out, and is dropped when none has. A player is never stopped and started again while it rings (`AudioSounds` in `lib/services/sounds.dart`).
2. **Every file starts and ends at silence**: a half-cosine fade of 4 ms in and out (8 ms where the edge was louder than a quarter of full scale), given once to the files by `tool/clean_sounds.py`, the originals kept in `output/sounds_original_2026-12-05/`. Nothing else in the files changes: not their loudness, length or format (22 050 Hz, mono, 16 bit). The first and the last sample of every file are within 1% of full scale of zero.
3. **The effects that play without a touch are got ready at start, before the others**: `door_land`, `board_land`, `sparkle` and `magnifier_pop`, then `case_solved` and `target_found` (since 2026-12-07) (`Sounds.warmed`, in that order, then the effects of the moves). A play whose player was not ready, and that would start more than 150 ms after it was asked for (`AudioSounds.lateMs`), is dropped: never heard late, bunched with the ones after it. The case-solved jingle is the exception since 2026-12-07: late, it is still heard (APP-UX-011).
4. **The board: one click per object, in step** (since 2026-12-07; APP-UX-011): every object that lands has its own soft click, each let ring out on its own player of the phone's pool for short sounds. **The doors**: one pop each, never cut off (three players for three doors). From 2026-12-05 to 2026-12-07 the board had "few clean pops": at most one every 250 ms and four a board (docs/History.md).
5. **At most 3 effects sound at once** (`AudioSounds.atOnce`); one more is dropped. Since 2026-12-07 two stand outside the cap (APP-UX-011): the board's clicks are neither counted nor held back, and the case-solved jingle is never dropped by it.
6. Playing still never throws and never holds the game up (APP-UX-011); the audio context (usage "game", no audio focus) is unchanged.

## Why
Owner, 2026-12-05: "The SFX sounds weird when the app starts like sounds appear to be mixed in an overlapping manner. The same happens when the board is being built ... We should ensure a clean start of the app, board, etc. wherever sounds are played, to sound clean." Ruling taken the same day by multiple choice, "Few clean pops": "at most one board pop every 250 ms, each let ring out (never cut), at most 4 per board; the doors: one pop each, never cut off."

What the coordinator found that day, and what each rule answers:
- `board_land` (354 ms) was asked for every 90 ms, and each play did `stop()` then `resume()` on the one player of that effect: each pop cut the last one off, heard as a stutter. Rules 1 and 4. *Why a pool and not `seek(Duration.zero)`*: a seek on a ringing player cuts it off just the same; a player in the package's `ReleaseMode.stop` is stopped and back at its start once it has rung out, so a rung-out player needs one call, `resume()`.
- `door_land` was not got ready at start: its player was made on its first play while seven others were being made, so the three door pops came late and bunched together. Rule 3; and a late play is dropped rather than heard on top of the next.
- 26 of the 30 files (the coordinator counted 17 of 27 with an edge far from zero) started or ended on a sample more than 1% of full scale from zero (`toggle_off` +0.565, `random_ready` -0.424, `button` +0.405, `place` -0.381, `lift` +0.368): the speaker jumps there at once, a click on top of the effect. Rule 2. *Why a fade and not cutting to the next zero crossing*: a fade of a few ms is too short to hear as a fade and keeps the file's length, so the timings of the motions stay as they are.
- *Why at most 3 at once* (rule 5): the last placement plays `place`, `target_found` and `case_solved` together; more than three short chip sounds at once are heard as noise, not as three things.

## Acceptance Criteria
- [x] An effect played again while its players ring is dropped, never cut off; `door_land` three times in 360 ms is three whole pops; a play more than 150 ms late is dropped; a fourth sound at once is dropped (`test/services/sound_pacing_test.dart`, with a fake clock and fake players, 2026-12-05)
- [x] While a board is drawn, one click per object, each whole (`test/services/sound_pacing_test.dart`, 2026-12-07; at least 250 ms apart and at most 4 from 2026-12-05 to 2026-12-07)
- [x] Every file in `assets/sounds/` starts and ends within 1% of full scale of zero, in the game's format (`test/services/sound_pacing_test.dart`, 2026-12-05)
- [x] The effects that play without a touch are got ready first (`test/services/sound_pacing_test.dart`)
- [ ] Heard on a phone by the owner: the app's start, a board being built, a solved case

## Implementation
`Sfx.voices`, `Sfx.always`, `Sfx.lowLatency`, `Voice`, `AudioSounds` (`atOnce`, `lateMs`, the pool) and `Sounds.warmed` in `lib/services/sounds.dart`; `CaseMotion._boardPops` in `lib/screens/case_motion.dart`; `tool/clean_sounds.py` (`--check` prints each file's edges).

## Related Requirements
- [APP-UX-011](APP-UX-011.md) — the effects, their files and their players; this one replaces its "one player per effect"
- [APP-UX-020](APP-UX-020.md) — the motions whose pops these are; this one replaces the 90 ms between the board's pops

## Related Docs
- [Sound.md](../../../Sound.md)
