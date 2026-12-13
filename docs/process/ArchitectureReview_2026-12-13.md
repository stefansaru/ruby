# Architecture review and robustness pass (stage 5, 2026-12-13)

Written on the night of 2026-12-13 by a worktree agent, for stage 5 of the owner's bravo plan
("an architecture analysis and a robustness / defensive programming pass"). Part A is the
analysis; part B what was done the same night; section 9 the ranked proposals, each also an
item of `TODO.md` (345 to 356). Measurements are of the worktree at `7e707d53` plus this
night's commits, on the Windows desktop unless a phone is named.

## 1. Layering: the one rule

**The engine decides, the view draws** holds. `test/architecture_test.dart` checks every
import line of `lib/` and `tool/` against a list of what each folder may import (GEN-023), and
it is green. What the test cannot see, read by hand:

- **Game decisions in the view.** TODO 156's two (the solved card's line, a card's looks) moved
  to the engine on 2026-12-12 (`CaseSession.solvedLine`, `showsLooks`;
  `test/engine/view_decisions_test.dart`); the item was still open in `TODO.md` and is closed
  by this pass. None other was found in `lib/screens/`: the case screen asks the session for
  every placement, mark, hint and solve.
- **One fact with two homes.** (a) The glossary's pictures (`_PicturePainter`,
  `lib/widgets/term_picture.dart`) lay out their own grid (`_edge` 0.3, `_bare`, `_gap`)
  instead of asking `GridGeometry`, which Architecture.md section 13 calls "the one place that
  knows where a square is" (its edge is 0.255 or 0.31). (b) `tool/pixellab/install_art.py`
  keeps its own copy of the flat and floating kinds (`FLAT`, `FRAMED`) that
  `lib/widgets/board_life.dart` holds (`flatKinds`, `floatKinds`); the other Python tools read
  such facts from the Dart source (Architecture.md section 5). (c) The printed books draw the
  board a third time, in Python (`tool/make_book.py`), by design (HTML and CSS); not a fault,
  but every new board feature is written twice.
- **Global state** is as Architecture.md section 1 lists it, plus `ListFilters`, `Recent` and
  `SavedBoards` (2026-12-12/13), each static with its own `_store` and its own copy of the
  "a failed write is dropped" `_save` (four copies with `Progress`'s). Accepted for now (the
  audit of 2026-11-25 accepted `Progress` static); a shared helper is proposal P9.
- **Tool code in `lib/`.** `lib/services/translation.dart` (1565 lines) and
  `review_prompts.dart` (1119) are used only by `tool/write_review.dart` and the tests; no app
  file imports them, so the compiler leaves them out of the app. They sit in `lib/` for
  coverage, as the generator does. Fine; noted so nobody thinks the APK carries them.

## 2. Module sizes and the longest functions (TODO 68)

Lines of hand-written Dart (generated packs left out), 2026-12-13: `lib/widgets` 17,858;
`lib/engine` 9,118 plus `lang/` 45,039 over ten languages; `lib/screens` 9,122; `lib/gen`
7,555; `lib/services` 5,076; `lib/data` 4,930; `lib/theme` 805; `lib/lessons` 795. 305 test
files.

Files nearest the 2000-line cap (`test/architecture_test.dart`): `case_screen.dart` 1,997 (it
has been at the cap since 2026-12-09, each feature since pushing a piece out),
`case_grid.dart` 1,973, `gen_scene.dart` 1,784, `settings.dart` 1,761, `board_objects.dart`
1,598, `translation.dart` 1,565, `ui_art.dart` 1,513, `art.dart` 1,436.

The longest functions (brace-matched, over 150 lines; a nested function counts with its
parent):

| Lines | Function | File |
|---:|---|---|
| ~1050 | `drawScene` (with its nested helpers) | `lib/gen/gen_scene.dart` |
| 521 | `catalogue` (a table, not logic) | `lib/engine/lang/catalogue.dart` |
| 469 | `_paintAll` | `lib/widgets/case_grid.dart` |
| 460 | `tell` (the hint walk's narrator) | `lib/engine/hint_story.dart` |
| 412 | `_page` | `lib/screens/case_screen.dart` |
| 397 | `layoutHouse` | `lib/gen/gen_layout.dart` |
| 354 | `lay` | `lib/gen/gen_scene.dart` |
| 258 | `parse` (the parser's main loop) | `lib/engine/case_text.dart` |
| 243 | `layoutStation` | `lib/gen/gen_station.dart` |
| 236 | `_build` | `lib/screens/solved_card.dart` |
| 213-242 | `sentence`, one per language | `lib/engine/lang/*/..._statements.dart` |
| 209 | `checkShipped`; `_PicturePainter.paint` | `gen_check.dart`; `term_picture.dart` |

TODO 68's rule stands: split when next changed, and a split of the generator must not move a
random call (the dry run of gate 3 proves it). `_paintAll` and `_page` are the two whose split
pays most, as every board and case-screen feature lands in them (P2, P3).

## 3. Duplicated logic

- **The PixelLab installers** (`tool/pixellab/install_art.py`, `install_dropins.py`,
  `install_hills.py`): already share `ROOT`, `SPRITES`, `ART`, `GRID` and `lay` by importing
  `install_art`; what is left twice is small (each writes `sizes.json` and its report its own
  way). Not worth a change; the duplicated fact is `FLAT` (section 1b, P8).
- **The board painters**: `case_grid.dart`'s `_GridPainter` (the game, and the book through
  `onPaper`), `term_picture.dart`'s `_PicturePainter` (the glossary) and `make_book.py` (the
  books). The glossary's own geometry is P4.
- **Saving**: four static services with the same store seam and the same `_save` (P9).
- **The `sentence` of each language**: by design (Architecture.md section 11: a language is
  code); not duplication to remove.

## 4. Dead code

Stage 4 listed (docs/testing/Coverage.md 3a); all removed this night, with their docs:
the TRANSITION aliases of 2026-12-02 (`Person.isVictim` and its constructor argument,
`CaseDef.victim`, `murdererIn`, `victimRule`, `CaseSession.victimMark` and `murderer`,
`describeVictim`, `Wording.victimLine`, `linkedVictim`; `tool/show_case.dart` moved to the new
names), `detectiveFindOfId`, `WordingBase.denied` and `unbold`, `BarTitle` (its file and
test).

Found more (an identifier written once in `lib/`, `test/` and `tool/` together, read by hand):
Romanian `aSuspect`, `StationWay`, `indoorAreas`, the empty `catAwaitedFloorOfArea`; removed.
Kept on purpose: the palette constants `water1`, `waterBase`, `waterLight` (a colour ramp read
as a whole) and the old case keyword `victim` in `case_text.dart` (fourteen test files
write their cases with it; P10). docs/History.md has the list.

## 5. State in the screens (TODO 156)

TODO 156 was done on 2026-12-12 (section 1) and is moved to DONE.md. The case screen's state
is the heaviest in the app: 77 fields and 46 `setState` calls in `_CaseScreenState`
(the open hint and its step, the walkthrough, the glass's timer, X mode, the stroke, the
extras shown, the keeper, the motion). It is correct as far as the tests reach, but a new
feature must find its way between them, and the file is at the line cap. Proposal P3 is to
move the hint walk's state (`walk`, `walkAt`, the marks) and the extras into small
controllers beside `BoardKeeper`, the pattern stage 4 already used.

## 6. Startup and asset loading

What happens (lib/main.dart): the store opens (awaited), `Progress.init`, the art and the
sound list start loading (not awaited), the splash is checked (awaited), and without a splash
the first frame is held while the art loads, four seconds at most (`holdFirstFrame`); the main
page then holds its doors back until the art has loaded or `HomeScreen.artWait` has passed.
So "the home page shows a moment before its art loads" happens when loading takes longer than
those waits.

`Art.load` read and decoded the 2,231 drawings one after the other, then measured and tinted
them. Measured under `flutter test` on the desktop: 1.30 s for all of them (7.4 s on the very
first, cold run). Changed this night to sixteen at a time, in the list's order so that nothing
it makes changes: 0.87 s. Not measured on a phone (P1 asks for it).

Hangs found and closed: the store's opening and the splash's asset list were awaited without
a limit before the first frame; both now give up (5 s and 3 s) to a store in memory and to no
splash. The splash player had its watchdog already; the art wait and the first frame had
their caps; a case made on request has its cancel and, for Very hard, 30 s per seed.

## 7. Memory and the APK

The release APK of 2026-12-12 is 96.3 MB. It is a universal APK, three ABIs in one:

| Part | MB in the APK |
|---|---:|
| `libapp.so` (the compiled Dart: code, the 3,600 cases as text, ten languages), three ABIs | 43.9 (14.1 to 15.4 each) |
| `libflutter.so`, three ABIs | 33.4 |
| `flutter_soloud` with its codecs (vorbis, opus, FLAC), three ABIs | about 9 |
| the art (`assets/art`), the sounds and the fonts | about 6 |
| `classes.dex`, resources | 1.4 |

So the art is not the weight: the ABIs are. One ABI (arm64, every phone of the last years) is
about 31 MB; the Play bundle (AAB) already delivers one ABI per phone (P5). The x86_64 copy
(14.4 + 13.1 + 2.2 MB) serves only the emulator. The packs are about 4.6 MB of Dart source,
kept as text in each `libapp.so` (uncompressed, as native libraries are stored); packed or
compressed they would save some 3 to 4 MB per ABI, against the rule that a broken case fails to
compile (Architecture.md section 4; P6).

Memory on the phone: every drawing is decoded at start and kept, about 74 MB of RGBA (wide
objects 40.5 MB, the screens' art 15.7 MB, objects 9.4 MB), plus the tinted panels and the
frames made from them. Phones of today hold it; a low-end phone may not (P7: decode a place's
drawings when a case of it opens). `CasePicture` keeps every case it has drawn and every header
it has read for the life of the app (small: a parsed case per row seen).

**Unused shipped assets**, proved by `test/assets_used_test.dart` (a drawing is reachable when
a string written in `lib/` is part of its name; generous, never strict): six drawings no code
can name, the refused tram of 2026-12-02 (`wide/tram*.png`, five files; docs/Art.md already
said "delete them before the tram is used") and the cat ornament `paw.png` (no slot of
`mode_look.dart` places it). Removed: 49 KB. Also removed: the `cupertino_icons` package,
which the game never used but whose font shipped (116 KB). Together 0.16 MB, so the APK
stays at about 96 MB; the real saving is P5. Not removed: the twelve README.md files of the
period folders (350 bytes each; git keeps no empty folder and the pubspec lists the folders)
and `assets/sounds/README.md`.

## 8. Part B, done this night (each with its test)

| What | Where | Test |
|---|---|---|
| Dead code removed (section 4) | engine, gen, data, widgets, `tool/show_case.dart` | the suite; `dart run tool/show_case.dart easy 1 --answer` |
| A device key that holds no text (a number, a list) reads as nothing, where `getString` threw | `PrefsStore.read`, `lib/services/store.dart` | `test/services/robust_test.dart` |
| The store gives up after 5 s to one in memory | `openStore`, `lib/main.dart` | same |
| The splash's asset list gives up after 3 s (no splash) | `hasSplash`, `lib/screens/splash_screen.dart` | same |
| One drawing that cannot be read or decoded is left out alone (it lost all the art before); a measure made from the drawings that fails is left out alone | `Art.load`, `lib/widgets/art.dart` | same |
| The art read sixteen at a time | same | `test/widgets/art_test.dart` (unchanged, green) |
| A Recent random case whose kept text no longer reads as a case (an older format, a damaged store) is left out; the page threw before | `_Row.of`, `lib/screens/recent_screen.dart` | `test/screens/filters_recent_test.dart` |
| A mode with no level opens on its Tutorial tab (index 1 was past the tabs) | `openingTab`, `lib/screens/home_screen.dart` | `robust_test.dart` |
| Every saved key damaged at once; a kept board that cannot be read | (already sound: `Progress.init`, `ListFilters`, `Recent`, `SavedBoards`, `CaseSession.resume`) | `robust_test.dart` holds it |
| Six unreachable drawings and `cupertino_icons` removed | `assets/art`, `pubspec.yaml` | `test/assets_used_test.dart` |

Already sound before this pass, read and left: `Progress.init` (unreadable values are
"nothing saved"), `ListFilters` (`readFields`), `Recent.init` (bad JSON, bad entries dropped;
a gone case or book code left out of the page), `SavedBoards` and `CaseSession.resume` (never
throws; a board of a remade case is refused by its fingerprint), `extrasShown` (never
negative), the book page's recent codes, `readPanels` and `readOrnaments`, the sound list and
player, the random case's isolate (errors, exit, cancel, time).

## 9. Proposals, ranked (value for the risk), not done

| # | Proposal | Effort | Risk | TODO |
|---|---|---|---|---|
| P1 | Time the start on the owner's phone (store, art, first frame) before and after this night's batching; tune `loadBatch` and the waits from it | S | none | 345 |
| P2 | Split `_paintAll` (`case_grid.dart`, 469 lines) into its layers (floors, objects, light, pieces, marks), each a function of `GridGeometry` | M | low (pictures tests) | 346 |
| P3 | Split the case screen's state: the hint walk and the extras into controllers like `BoardKeeper`; `_page` (412 lines) into its parts. The file is at the 2000-line cap | M | medium (many screen tests) | 347 |
| P4 | The glossary's pictures ask `GridGeometry` (one home for where a square is) | S | low (pictures change by a pixel or two: owner's eye) | 348 |
| P5 | Ship by ABI: the Play bundle already does; for the phone installs, `flutter build apk --split-per-abi` (or `--target-platform android-arm64`) gives about 31 MB instead of 96 | S | low (the install note in memory names the APK) | 349 |
| P6 | The packs as a compressed asset read at start instead of Dart strings (some 3 to 4 MB per ABI), keeping a test that parses every case so a broken case still fails before a phone | M | medium (a rule of Architecture.md section 4 changes: owner's word) | 350 |
| P7 | Decode the drawings of a place when a case of it opens, not all 2,231 at start (about 74 MB resident today) | L | medium (every painter assumes `Art.loaded` holds everything) | 351 |
| P8 | `install_art.py` reads the flat and floating kinds from `board_life.dart` instead of its own `FLAT` | S | low | 352 |
| P9 | One helper for the four static stores' "write, and drop a failure" (`Progress`, `ListFilters`, `Recent`, `SavedBoards`) | S | low | 353 |
| P10 | Rewrite the test cases that still say `victim` and drop the old keyword from `case_text.dart` | M | low (tests only, then one line) | 354 |
| P11 | A whole-run limit for a case made on request below Very hard (it has none; GEN-067 bounds each draw, and the player can cancel) | S | low; the right limit wants a phone measurement | 355 |
| P12 | The generator's long functions (`drawScene`, `lay`, `layoutHouse`) split when next changed, the dry run proving no random call moved (TODO 68 as it stands) | L | medium | 68 |

## 10. Doubts (for the owner)

- The store's 5 s and the splash list's 3 s are guesses: long enough for any phone seen, short
  enough that a frozen launch screen ends. A first start on a slow phone that needs longer for
  its store would play that session without saving (the next start reads the store again).
- The six drawings removed are art the owner made; `tool/cut_sheets.py` can cut them again
  from their sheets, and `test/assets_used_test.dart` would then name them.
- The test of unused drawings fails when art for a place no data names yet is dropped into
  a shipped folder. That is its purpose (it would ship unused), but the owner may prefer
  a list of exceptions.
- TODO 156 is closed as done on 2026-12-12 by its own note; the owner had asked to agree to
  the move first, and the note says the batch-10 answer was "move both decisions".
