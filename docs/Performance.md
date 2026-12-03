# Performance

Measured costs, with the date and the machine. Add a dated entry when a number
changes by a lot; do not edit old entries.

## 2026-11-24, owner's Windows 11 desktop, Dart 3.13 (JIT, `dart run`)

### Generating the packs

| What | Time |
|---|---|
| All five packs, `dart run tool/generate_cases.dart` | about 20 s |
| Tutorial and easy packs | under 1 s each |
| Normal pack | about 5 s (many draws are thrown away at the tier gate) |
| Hard pack | about 5 s |
| Expert pack | about 8 s |
| `dart run tool/check_cases.dart`, every case | a few seconds |
| `flutter test`, whole suite | a few seconds after compiling |

The funnel printed by the tool shows where draws are lost. On this date the narrow
gate for the normal tier was `tier` (most unique cases were easier or harder than
"pair"), and for the expert tier it was `logic` (about three quarters of unique
cases could not be finished by the logic solver and were thrown away).

### The exact solver, before and after

The first version placed people in a fixed order and checked most clues only when
everyone was placed. Proving that a 9x9 expert case had one solution could take
tens of seconds, a single expert slot took up to 46 s, and the expert pack did not
finish in twenty minutes.

The current version (same day) places the person with the fewest squares left,
removes squares from everyone else after each placement (row, column, and every
two-person piece), and abandons a branch as soon as a count is exceeded. The same
9x9 slots take 0.2 to 3 s.

Lesson: prove uniqueness with the clues doing the pruning, not as a filter at the
end. The generator calls the exact solver once per added clue and once per clue it
tries to drop, so its speed is the generator's speed.

### Not measured yet

Solver time on a phone (hints run the logic solver on the device), memory, and
release-mode numbers. They matter once the hint button exists.

## 2026-11-25, same machine: larger packs and cases made on request

| What | Time |
|---|---|
| All five packs (436 cases), `dart run tool/generate_cases.dart` | about 26 s |
| Normal pack (100 cases) | about 11 s |
| Hard pack (100 cases) | about 6 s |
| Expert pack (36 cases) | about 6 s |

One case made on request (`RandomCases.make`, twelve seeds per tier, JIT):

| Tier | Median | Worst of twelve |
|---|---|---|
| tutorial | 7 ms | 36 ms |
| easy | 9 ms | 69 ms |
| normal | 98 ms | 469 ms |
| hard | 40 ms | 1040 ms |
| expert | 121 ms | 1097 ms |

The app runs this off the UI thread and shows a spinner on the button. **Not measured on a
phone yet** (ManualTestPlan MT-16.10); a slow phone may take a few seconds for hard and
expert.

On 2026-11-25 (audit) `RandomCases.make` began running `checkShipped` on each case it
returns. Measured again the same way: tutorial 6 ms median (42 worst), easy 9 (70),
normal 98 (461), hard 44 (1018), expert 122 (1081). The check costs nothing visible.

## 2026-12-01, same machine: seven packs and the Very hard tier

No new table here; the measurements of that day are written beside the rules they
explain in `docs/Levels.md` (sections on the Very hard tier and the additions of
2026-12-01). In short, from there: the seven packs (1200 cases) were made again in a few
minutes, Very hard alone in 4 minutes 37 seconds and the Christmas pack in 2 minutes 33
seconds, so the dry-run gate now takes minutes. A Very hard case made on request: of 80
seeds on the desktop, 28 gave a case within a second, 51 within a minute and the rest ran
past a minute; hence the 30-second limit per seed (`RandomCases.seedLimit` in
`lib/services/random_case.dart`).

Still not measured: anything on a phone (the hint, which runs on the device since
2026-11-25; a random case of any tier; memory), and release-mode numbers.

## 2026-12-03, same machine: the generator made fast (GEN-067)

Owner, 2026-12-03: "a code robustness and algorithm optimization to hopefully decrease
level generation time"; "Yes, new puzzles are fine". Notes and raw runs:
`output/progress/speed_2026-12-03.md` and `output/progress/speed/`.

How it was measured: `dart run tool/profile_gen.dart --only=<pack> --verbose`, the eight
packs at once in eight processes while other agents' tests ran too, so the times are
noisy; the same conditions before and after. "Worst slot" is the slowest single case.

| Pack | Draws before / after | Time before / after | Worst slot before / after |
|---|---|---|---|
| tutorial | 4946 / 4946 | 1.2 / 1.2 s | 0.2 / 0.2 s |
| easy | 8367 / 8367 | 2.5 / 2.6 s | 0.1 / 0.2 s |
| normal | 6361 / 6552 | 8.7 / 6.1 s | 0.6 / 0.4 s |
| hard | 932 / 969 | 5.9 / 3.6 s | 0.4 / 0.2 s |
| expert | 713 / 700 | 40.2 / 6.1 s | 22.5 / 0.6 s |
| huge (Very hard) | 341 / 659 | 170.0 / 24.7 s | 14.0 / 3.2 s |
| christmas | 20643 / 21195 | 207.2 / 33.9 s | 18.6 / 3.2 s |
| cat | 21383 / 21096 | 208.2 / 33.1 s | 27.7 / 1.2 s |
| all | | 644 / 111 s | |

Before, the exact solver while statements were added was four fifths of the time of every
large pack (expert 79 %, huge 84 %, christmas 79 %, cat 81 %), and the Very hard levels ran
on seeds moved on by hand; after, on their own seeds. Scene drawing, listing statements,
writing and parsing cost almost nothing.

The real build, `dart run tool/generate_cases.dart` in one process: 88 s in all (huge
19 s, christmas 28 s, cat 26 s). The dry-run gate: 2 min 25 s with the test suite running
beside it.

The cap on a round of adding (`addRoundSearch`), tried on huge: none 170 s (534 draws),
500 000 68 s, 100 000 46 s, 20 000 26 s, 5 000 24 s (659 draws), 2 000 19 s (698 draws);
christmas: 20 000 36 s, 5 000 34 s. Chosen: 5 000. A per-draw budget of 300 000 squares
was tried and rejected: it gave up 1 % of Very hard draws, most of which would have made a
case, so Very hard took 600 draws instead of 341 and longer; the default of 4 000 000
(`drawSearchBudget`) is only a bound against stalls.

Inside the logic solver (the 100 Very hard cases): 5.3 s, of which the witness search of
"more people in A than in B" 3.3 s. The faster `_supported` gives the same answers: 5386
solves compared, 0 differ, 28 s against 41 s.

`test/engine/one_free_square_test.dart` at full strength (every board, bounded by 5
million squares): 4 to 18 s, against 50 minutes and more before the size skip of that
afternoon.
