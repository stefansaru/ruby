# Testing

Dated 2026-11-24, revised 2026-11-25 and 2026-12-01 (docs audit). The inventory of test files is [testing/Tests.md](testing/Tests.md);
checks a person runs are in [testing/ManualTestPlan.md](testing/ManualTestPlan.md).

## 1. The gates

Run before every commit, in this order. `doctor.sh` / `doctor.ps1` run them all and
stop at the first failure. CI (`.github/workflows/dart.yml`) runs all five since the
night of 2026-12-10 (TODO 13: the test step with `--coverage`, then the floor); until
then it ran the first four (checked against both scripts and the workflow on
2026-12-01). The first run with the fifth gate is still to be watched (TODO 55).

Gate 3 builds every pack again: about 90 s for a full regeneration since 2026-12-03 (a count
of squares per draw, GEN-067; the everyday Very hard pack alone took 4 minutes 37 seconds on
the owner's desktop on 2026-12-01, `docs/Performance.md`). Some tests read the printed books'
cases from `output/book/cases/` (git-ignored): run `dart run tool/make_book_cases.dart` once on
a fresh checkout before gate 2 (noted 2026-12-13).

| # | Command | Why it is a gate |
|---|---|---|
| 1 | `flutter analyze` | The analyzer options are strict on purpose; a warning left in becomes ten. |
| 2 | `flutter test --coverage --reporter=failures-only` | Everything below. With coverage so that gate 5 reads what this run wrote, and the suite runs once. |
| 3 | `dart run tool/generate_cases.dart --dry-run` | The committed packs must be exactly what the committed generator makes. A difference means a pack was edited by hand or the generator changed without regenerating. |
| 4 | `dart run tool/check_cases.dart` | Every stored case, checked from its text alone. |
| 5 | `dart run test/support/coverage_floor.dart` | Line coverage of `lib/engine` and `lib/gen` together (generated packs left out) must not fall below the floor: a new branch of the rules comes with its test. Details in [testing/Coverage.md](testing/Coverage.md). |

No tolerated red. A gate that fails is fixed, or the change is not committed.

## 2. What the tests are for

- **Meaning** (`test/engine/clue_test.dart`, `wording_test.dart`): each clue and each
  word ("beside", "corner", "see") on a hand-drawn board where the right answer is
  obvious to a reader. These are the tests to read when a rule is in doubt.
- **The format** (`test/engine/case_text_test.dart`): what the parser accepts, and
  every way it refuses a malformed case.
- **The edges** (`test/engine/edges_test.dart`, 2026-11-25): the parser refusals
  with their reasons, the rarer clue forms, a sentence for every technique, the
  hint and rules lines in both modes, and cases logic cannot finish.
- **The session** (`test/engine/session_test.dart`): placing, replacing and removing
  people, clashes reported and not refused, the win check, hints from where the
  player is.
- **The solvers** (`test/engine/solver_test.dart`): one solution found, two detected,
  rules applied, a liar handled, hints from a partial placement, a wrong placement
  found out.
- **The generator** (`test/gen/gen_test.dart`): the same seed gives the same case,
  bad configs are refused by field, the funnel narrows, statements never give the
  finder away (the thief until 2026-12-07, the murderer until 2026-12-02, GEN-059).
- **The shipped packs** (`test/data/packs_test.dart`): every case passes the honest
  check, is stored exactly as written, reads as plain sentences, belongs to its tier
  and is not solvable without its hardest technique.
- **The later pack rules** (`test/data/mapping_test.dart`, `round3_test.dart`):
  objects in their areas, the silent piece's name and turn, titles, doors and windows,
  extra statements, checklist marks, cases made on request.
- **The draft screens** (`test/screens/play_test.dart`): the app opens, a case of
  each tier is played to the end, the menu, the checklist, the hint, cat mode.
- **The structure** (`test/architecture_test.dart`): the layer rules.
- **The register** (`test/requirements_test.dart`): every GEN requirement is cited by
  a test and every cited id exists.
- **Everything added since** (lessons, glossary, art, hints on the grid, zoom, the
  magnifying glass, sound, fonts, the languages in `test/lang/`, the screens in pixel
  art): one row per file in [testing/Tests.md](testing/Tests.md), which is the full list.

## 3. The honest check

`checkShipped` (lib/gen/gen_check.dart) is the heart of gate 4 and of the data tests.
It takes the stored text and trusts nothing the generator said:

1. it parses (so the stated solution obeys every rule and clue);
2. every object stands in an area that lists it (GEN-029), has one of its shapes and
   lies in one area (GEN-046); no area has two of a landmark (GEN-045); a room named
   after a thing shows one (GEN-048); no statement says "beside / on N sides / sees /
   in her row" a kind of someone standing on that kind (GEN-049, 2026-12-01); a diving
   board has exactly one end on its area's edge (GEN-050, the night of 2026-12-01);
3. the case is in a place of its mode's pack (GEN-061); the silent piece is listed last,
   has no look (GEN-059), and outside Christmas has the id V and a name that begins with V
   (GEN-030); the case has no title (`titleFault`, GEN-033; retired 2026-12-11);
   in a Christmas case what is lost is listed last under its own id, everyone else is
   one of the cast, and no look is given or counted below Hard (GEN-042);
4. every look anyone has is a look of the game (hat, glasses, scarf);
5. every door stands where one fits (GEN-044) and every door and window is used by a
   clue (GEN-034);
6. no statement, extras included, is repeated, and no two people make the same statement
   (GEN-063); every extra narrows its speaker's squares, never to one (`extraFault`,
   GEN-062);
7. at most a third of the statements place one person by another (GEN-025);
8. every suspect says something;
9. the exact solver finds exactly one solution, the stated one, also with only the
   statements on the cards (the extras taken away, `shownOnlyFault`, GEN-065);
10. the logic solver finishes it and lands on the same answer;
11. the hardest technique used lies in the tier's range, and the extras change no step of
    the logic solver (GEN-065);
12. the silent piece is the last the logic solver places (GEN-031);
13. no clue can be removed without losing uniqueness (a suspect's only statement is
    exempt).

This list is the complete one (checked against `checkShipped` again by the docs audit of
2026-12-03, which added GEN-059 and GEN-061 to GEN-065; on 2026-12-01 it was checked
also; eleven steps on 2026-11-25). The map-sense checks of step 2 since 2026-12-02
(`dryPier` GEN-051, `looseBridge`, `shutOutdoors`, `smallWater`, `crowdedKind`,
`misplacedGrid` GEN-053 to GEN-057, `uprightFence` GEN-046) run in `checkShipped` too; other docs name the check and point here, so the list is kept
true in one place.

Reason for a second, independent check: the generator certifies its own output. If
its idea of "unique" or "solved" were wrong, a check that reused its verdict would
agree with it. This one recomputes everything from the text.

## 4. Lessons already paid for (2026-11-24)

- **A test fixture can be wrong.** The first hand-written case had a solution that
  broke its own clue; the parser refused it. That is the parser doing its job. Check
  a fixture on paper before blaming the code.
- **Formatters touch generated files.** `dart fix` rewrote the raw strings in the
  packs, and the dry run then reported every pack as different. The packs are now
  written the way the formatter leaves them, and the dry run is a gate.
- **Dart drops the first newline of a `'''` string.** A stored case equals
  `writeCase(...)` exactly, with no leading newline.
- **A capped solver must still check its answer.** With techniques switched off, the
  logic solver could reach one square per person without having used every clue. It
  now verifies the final placement against all clues before saying solved (GEN-013).

## 5. Not covered yet

Widget tests of the draft are in `test/screens/`; there are no integration tests on a
device. Line coverage, per folder and per file, the floor of gate 5 and every line
left uncovered with its reason are in [testing/Coverage.md](testing/Coverage.md)
(measured 2026-12-01). The generator's
quality as a puzzle setter (are the cases fun?) is not something a test can decide;
that is the paper-solving check in the manual test plan.

## 6. Exploring for the flaws nobody thought of (2026-11-25)

The tests above check what we thought to check, and almost all of them trust the engine's
own reading of the rules. [testing/Exploratory.md](testing/Exploratory.md) describes the
tests that do not: a second, independent statement of the rules that the engine must agree
with; mirrors and other changes that must not matter; a random player with invariants;
and a check of every English sentence against its clue. `tool/plant_bugs.py` plants
deliberate bugs to prove those tests can fail (32 of 32 caught on 2026-11-25).
