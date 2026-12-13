# Coverage

Written 2026-12-01 by the coverage audit (owner: "please ensure that the requirements
are covered with tests, and that the code coverage is maximized"). What is measured,
the floor the doctor scripts hold it to (gate 5, TODO 13), the numbers before and
after the audit, and every line left uncovered with the reason. *Why a floor:* the
engine and the generator are the game's rules; a branch of them added without a test
is a rule nobody has checked. The floor makes that a red gate instead of a number
someone might look at.

## 1. What is measured

`flutter test --coverage` writes `coverage/lcov.info` (ignored by git).
`test/support/coverage_floor.dart` reads it and prints line coverage per folder of
`lib/` (with `--files`, per file and the line numbers missed). *Why Dart and not a
script:* it runs on every machine that can build the game, PowerShell 5.1 and Git
Bash alike, with nothing else installed.

- **Left out:** the generated files, `lib/data/cases_*.dart` (the packs) and
  `lib/lessons/lessons.dart` (written by `tool/write_lessons.py`). They are data, and
  their lines are reached by loading them, which says nothing about tests.
- **Only files with executable lines** appear in lcov. The files missing from it on
  2026-12-01 hold constants only (the packs, `floors.dart`, `more_settings.dart`, the
  lesson tables of each language, `pl_areas.dart`, `pl_objects.dart`): nothing in them
  runs, so there is nothing to cover. A file with code that no test loads would also
  be missing and would not lower the number; none exists today.
- **The core** is `lib/engine` (with `lib/engine/lang`) and `lib/gen` together: the
  rules, the wording, the solvers and the generator. The floor applies to the core
  only. *Why not all of `lib/`:* screen code has lines that only a device reaches (the
  audio plugin, pointer signals), and a floor on them would be met by tests that
  assert nothing.

## 2. The gate (gate 5)

```
flutter test --coverage --reporter=failures-only     # gate 2, now with coverage
dart run test/support/coverage_floor.dart            # gate 5
```

`doctor.ps1` and `doctor.sh` run both (2026-12-01). Gate 2 runs the suite once with
coverage so gate 5 reads that run; the suite is not run twice. Gate 5 prints the folder
table and fails (exit 1) when core coverage is under the floor, exit 2 when there is
no `coverage/lcov.info`.

**The floor is 99%** (`defaultFloor` in `test/support/coverage_floor.dart`): the core
reached 99.73% on 2026-12-01, rounded down to a whole percent. Raise it when coverage
rises; never lower it to let a change in. `--floor N` overrides it for one run, and
`--lcov PATH` reads another file.

CI (`.github/workflows/dart.yml`) runs all five gates since the night of 2026-12-10 (TODO 13; gates 1 to 4 only from 2026-12-01 until then).

## 3. Before and after (2026-12-01)

Lines are lcov's executable lines. Before: the tree as the audit found it, 583 tests.
After: the same tree with the four audits of 2026-12-01 in (699 tests; the 60 tests of
this audit are the six `*_coverage_test.dart` files).

| Folder | Lines before | % before | Lines after | % after |
|---|---:|---:|---:|---:|
| lib (main.dart) | 62 | 100.00 | 62 | 100.00 |
| lib/data (hand-written) | 37 | 100.00 | 37 | 100.00 |
| lib/engine | 1931 | 98.45 | 1969 | 99.85 |
| lib/engine/lang | 4519 | 98.67 | 4521 | 99.76 |
| lib/gen | 847 | 96.10 | 865 | 99.31 |
| lib/lessons (telling.dart) | 34 | 100.00 | 34 | 100.00 |
| lib/screens | 924 | 96.86 | 924 | 99.78 |
| lib/services | 567 | 32.45 | 567 | 97.88 |
| lib/theme | 6 | 100.00 | 6 | 100.00 |
| lib/widgets | 1721 | 96.63 | 1721 | 99.24 |
| **all of lib/** | 10648 | 94.43 | 10706 | 99.56 |
| **core: engine + gen** | 7297 | 98.31 | 7355 | **99.73** |

The biggest gap before was `lib/services/translation.dart` (8% of 402 lines): the
translator's review files, written by `tool/write_review.dart`, were run by no test.

Files under 100% after the audit:

| File | % | Lines missed |
|---|---:|---|
| lib/engine/hint_story.dart | 99.01 | 473 474 |
| lib/engine/logic_solver.dart | 99.61 | 453 |
| lib/engine/lang/es/es_ui.dart | 99.38 | 245 |
| lib/engine/lang/fr/fr_names.dart | 98.97 | 1123 1124 |
| lib/engine/lang/pl/pl_story.dart | 98.46 | 183 219 |
| lib/engine/lang/pt/pt_names.dart | 98.80 | 1018 1094 |
| lib/engine/lang/pt/pt_ui.dart | 99.25 | 337 |
| lib/engine/lang/ro/ro_story.dart | 97.44 | 21 23 207 |
| lib/gen/gen_campaign.dart | 97.25 | 224 302 304 |
| lib/gen/gen_check.dart | 98.44 | 52 66 |
| lib/gen/gen_scene.dart | 99.64 | 311 |
| lib/screens/case_screen.dart | 99.70 | 924 925 |
| lib/services/random_case.dart | 98.15 | 145 |
| lib/services/sounds.dart | 74.42 | 67 to 87 |
| lib/widgets/case_grid.dart | 98.03 | 393 to 399, 766 to 777 |
| lib/widgets/term_picture.dart | 99.19 | 346 348 |

Line numbers are those of 2026-12-01 and move with every edit; `dart run
test/support/coverage_floor.dart --files` gives today's.

## 3a. Before and after the docs sync of stage 4 (2026-12-13)

Measured on the tree of 44f40126 and again after the stage's tests, both by `doctor.ps1`'s
gate 2. The floor stays at 99% (the core is at 99.10%, not yet 100).

| Folder | % before | % after |
|---|---:|---:|
| lib/engine | 99.15 | 99.15 |
| lib/engine/lang | 99.10 | 99.10 |
| lib/gen | 99.01 | 99.06 |
| **core: engine + gen** | 99.09 | 99.10 |
| lib/screens | 97.46 | 98.28 |
| lib/services | 97.16 | 97.73 |
| lib/widgets | 96.68 | 97.08 |
| **all of lib/** | 98.24 | 98.47 |

What the core still missed was mostly code nothing calls (found 2026-12-13, removed the
same day by the architecture pass of stage 5, docs/process/ArchitectureReview_2026-12-13.md): the TRANSITION aliases of 2026-12-02 (`isVictim`, `victim`,
`murdererIn`, `victimMark`, `murderer`, `describeVictim`, `victimLine`, `linkedVictim`;
`tool/show_case.dart` still reads three of them), `detectiveFindOfId` in `gen_scene.dart`,
`denied` and `unbold` in `lib/engine/lang/base.dart`; outside the core `BarTitle`
(`lib/widgets/bar_title.dart`, no case has a title since 2026-12-11). Rare messages of the
honest check (`gen_check.dart`) and rare hint branches make up the rest.

## 4. Lines left uncovered, and why

**Platform code (needs a device or a plugin):**
- `sounds.dart`, `SoundEngine` and its voice: drive the `flutter_soloud` engine, which
  does not start under `flutter test` (since 2026-12-12; the `audioplayers` plugin before). Everything around it is tested through
  the `SoundPlayer` seam (`test/services/sounds_test.dart`).
- `case_screen.dart` 924, 925: `onPointerCancel` and `onPointerSignal` restart the wait
  for the magnifying glass. A cancelled pointer and a mouse wheel do the same as a
  finger lifted, which is tested.
- `random_case.dart` 145: the isolate making a case dies without a message (an error
  inside `make` that is not a `StateError`). Making one needs a fault inside the
  generator; the path is a plain `completeError`.

**Unreachable with today's data (defensive, kept on purpose):**
- `gen_campaign.dart` 224: every tier has Christmas cases (`christmasTiers` is
  `Tier.values`). 302, 304: the Christmas pack would repeat titles; it holds 600 cases
  under the limit.
- `gen_check.dart` 52: no member of `christmasCast` is drawn with a look (`wears` is
  empty for all twelve), so nobody can be missing one. 66: a statement counting a look
  below Hard is always caught first by the check that nobody has a look below Hard
  (the parser refuses a look that nobody has).
- `logic_solver.dart` 453: the contradiction check of the subset technique; an easier
  technique always reaches the contradiction first (noted 2026-11-25).
- `hint_story.dart` 473, 474: a hint walk that ends with nothing left to rule out for
  a piece whose square is the only one free. Not met in any shipped case, lesson or
  the exploratory walks.
- `gen_scene.dart` 311: a second retry for an object instance tag; the first always
  finds a free one on today's grids.
- `pl_story.dart` 183, 219: Polish neuter forms for a piece that speaks or is taken
  off; every speaker is a person and every lost thing and find in Polish is masculine
  or feminine.
- `pt_names.dart` 1018, 1094 and `pt_ui.dart` 337, `es_ui.dart` 245, `fr_names.dart`
  1123, 1124, `ro_story.dart` 207: forms or tables no sentence of today's catalogue,
  lessons or cases asks for (a title adjective as its own table in Portuguese, the
  Spanish `{ones:dos}`, the French "du portefeuille" form of a silent piece, the
  Romanian false statement that is a general clue).

**Dead code:** none listed since 2026-12-13: the architecture pass of stage 5 removed
`aSuspect` (`ro_story.dart`) and the rest (docs/process/ArchitectureReview_2026-12-13.md).

**Drawing code that needs drawings that do not exist yet:**
- `case_grid.dart` 393 to 399: a long object drawn on one square (only a hand-written
  case can have one). 766 to 777: the drawn magnifying glass over the grid; the
  drawing is not yet in `assets/art/ui/` and the code-drawn glass is tested.
- `term_picture.dart` 346, 348: `shouldRepaint` of the glossary picture, called only
  when an already painted picture is given a new one.

## 5. What the audit's tests pin down

One line per file; the files say more.

| File | What it pins down |
|---|---|
| `test/engine/engine_coverage_test.dart` | Every refusal of `lessonProblems` (unparsable text, no solution, empty title or text, unknown person, a hint with nothing to show, a bad, blocked or second placement, a mistake never lifted); the spots that light controls; glossary scenes written wrong; `plainSpans`; an extra statement without a speaker; the menu words follow the language; a language not yet written is not offered and names the missing member. |
| `test/gen/gen_coverage_test.dart` | `campaignSlot` and `christmasSlot` (what `tool/try_slot.dart` uses) equal the campaign's slot (its own seed; no reseed tables since 2026-12-03, GEN-067), and refuse a number outside the level; `checkShipped` refuses a renamed lost thing and a stranger in the Christmas cast; the object and door checks report an unknown setting; an object across two areas. |
| `test/lang/lang_coverage_test.dart` | A name a language does not know is said by its English key in every form of every kind, all eight languages; French and Polish person forms; Romanian marks a missing form `{?form}`; the silent piece of a lesson in French, Spanish and Portuguese forms in each story; a find without a word keeps its English name; Polish "z"/"ze"; capitals after marks and links. |
| `test/services/services_coverage_test.dart` | The review files: the English source says it is the source, a translation pairs lines, Polish and Romanian get the section on cases, rooms said one way, the forms file, the two variant lists count what they list, the lesson template has every line once, examples are real statements; the sound list read from the real bundle and from one that cannot be read; a case made in a real second isolate is sound (GEN-037), and one cancelled before its isolate starts ends with "given up". |
| `test/widgets/widgets_coverage_test.dart` | The zoom view on its own: its button, the glide back, a finger that stops it, no animations, switched off, a turned phone; the drawn button's pressed panel and a finger that slides off; the drawn tabs; Material buttons without the art; a title with no font size; `PanelInsets` as a value. |
| `test/screens/screens_coverage_test.dart` | The menu closed without a choice sounds as it closes; with the art, the drawn glossary and licence icons and the languages on a drawn card, a language chosen there; a long hint cut short to its last step; a solved lesson leads to the next; a lesson step that lights the hint or start-again button; the wait for a case on the wooden bar. |

## 6. Found on the way, not changed (production code)

- `ro_statements.dart` `upFirst`: a sentence starting with `[[` and no `|` loops for
  ever (`indexOf` returns -1, so `i` goes back to 0). The Spanish `cap` stops there.
  Every link the wording writes has its `|`, so no sentence meets it today.
- `titleFrom` with a word the tables do not have: English and French fall back to
  "The Adjective Noun"; Polish, Portuguese (both), Romanian and Spanish throw a
  null-check error. Every title word is in every table (`test/lang/`), so no title
  meets it today.
