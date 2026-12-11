# Ruby Detective Sudoku (working title; codename ruby)

A cosy detective logic puzzle for phones, in Flutter, with no murder and no victim in it
(owner ruling 2026-12-02, GEN-059: better for the rating and for children) and no theft
(owner ruling 2026-12-07: "a more positive side"). People stand on a grid of areas, one
per row and column; each person makes a statement; the one who found the lost thing is
the one person alone in an area with it. No ads (owner ruling 2026-11-25):
paid once at the store, everything open, no in-app purchase (owner ruling 2026-12-07;
docs/strategy/Monetisation.md). Three modes, each
behind its own door on the main page (APP-UX-017) and each with its own pack: Detective,
where one of ten things is lost (the ruby first) and the one person with it found it; Cats, where one of ten things was
hidden (the mouse first) and the one cat with it found it; and Christmas, where one of ten
things is lost and one of a fixed cast of twelve found it (docs/features/Modes.md, GEN-042,
GEN-059).

**Read [docs/README.md](docs/README.md) first.** It says which doc owns which subject.
[TODO.md](TODO.md) is the only list of outstanding work.

## State (2026-12-03, after the afternoon and evening round)

Built and tested (none of the builds after the hint-on-grid round of 2026-12-01 has been
seen on a phone; the phone holds the build from before the languages; what each day
changed, down to "lift her off" and "Sleigh bell", is in docs/process/DoneLog.md):

- Docs, the rules engine, both solvers, the generator. A full regeneration takes about
  90 s and needs no reseeding (2026-12-03: a count of squares per draw, GEN-067).
- The case packs, 3600 cases since 2026-12-09 (1800 before): Detective (the ruby story:
  ten lost things, the ruby first), Cats and Christmas, 1200 each in six levels of two
  hundred (the easiest, id `tutorial`, shown as "Very easy"; the last, id `huge`, "Very
  hard", grids of 10 to 12); plus the fifteen lessons. The 120 frozen cases of each
  mode's printed book stand among the 200 of their level (GEN-085), and the case bar shows
  a book icon on them. Every case is one puzzle with only the statements on its
  cards (GEN-065); "had X in her column" is false on an X (GEN-066); no title reads the
  same twice anywhere in the game, in any language (GEN-033). All made again on
  2026-12-03.
- A playable draft: a main page with three mode doors (APP-UX-017), each with its case
  list, saved ticks and a "Generate a random case" button under every level tab, and
  "Generate another" on the last case of a level; the Tutorial tab of fifteen lessons with
  a walkthrough in a strip under the top bar (docs/features/Tutorial.md); one three-dots
  menu (`lib/screens/app_menu.dart`: heads or letters, Grid numbers, Sound, Vibration,
  Language, Glossary, Licences); people as bare heads at 90% of the square (APP-UX-014)
  or as letters on one neutral disc, a wrong piece with a red corner X (APP-GAM-015); the
  player's crosses in X mode (a pencil button left of Undo; since 2026-12-04 a long press opens the object's card), drawn as the game's (APP-GAM-017); columns and rows
  numbered (APP-UX-010, APP-GAM-014); the magnifying glass after five idle seconds and
  over the find on a solved board (APP-GAM-016); a free hint told on the grid one
  statement at a time (docs/features/Hints.md); statements as a tick/cross checklist with
  a lightbulb for one more; the win check; detective, cat and Christmas wording; the
  glossary (docs/features/Glossary.md); haptics with a "Vibration" switch, on by default
  (APP-UX-018). Each mode has its own colours, made by recolouring the drawn panels
  (APP-UX-015); the lists open on Easy, then on the tab last used (APP-UX-017).
- The art: every object, floor, head, look and find is drawn and cut, the screens are in
  the game's pixel art with a drawn top per mode on the bars and doors (APP-UX-012,
  APP-UX-015; a few Material pieces remain, TODO 150). Four fixed fonts (APP-UX-009,
  docs/Licences.md).
- Eight languages on the menu through the wording layer (`lib/engine/lang/`,
  docs/features/Translation.md): English (UK), the source, and English (US); French,
  Polish, Portuguese (Brazil and Portugal), Romanian and Spanish are agent drafts that
  NO native speaker has read (TODO 142). Since 2026-12-07 Italian too, an agent draft
  read by ChatGPT only (TODO 265).
- 2026-12-10: the board in three levels of shade, 8% in the open, 20% in the half-open
  rooms, 32% indoors, with a shadow under every wall under a roof; lamps, the fir tree
  and the windows lift it to the open air's level inside their room, a street lamp a
  little (APP-UX-037, `lib/widgets/grid_light.dart`; no night, owner's ruling). Every
  room indoors has its windows, kept whether or not a clue uses them (GEN-087), the
  window seat's written into its wall (GEN-080), a lamp in a room with no window where
  its place lists one (GEN-088); the floor lamp, table lamp and candle await the owner's
  drawings. Every pack made again that evening.
- 2026-12-04: "C Deep mode colour" per mode (APP-UX-015); the question-mark app icon; the
  Tiny font on the coarsest art pixel, drawing crisp (APP-UX-019). Art target 80 px a
  square; eight sheets pending (TODO 226). Motion (APP-UX-020); a modern Engine in both
  trains; vibration through the game's own Android channel; hint explanations (GEN-068).

Half built:

- Sound: twenty-seven effects, all 27 files in `assets/sounds/` since 2026-12-03, and a
  "Sound" switch (APP-UX-011, docs/Sound.md); not yet heard on a phone (TODO 138).
- Three printable books from the same engine, 120 cases each since 2026-12-09, in all ten
  languages (docs/features/Books.md, `tool/make_book.py`: HTML and CSS printed by headless
  Chrome since 2026-12-08, no Word); a copyright page since 2026-12-10 (proposed copy); a
  KDP cover PDF at KDP's size with a guide picture and a settings sheet beside every KDP
  book since 2026-12-10 (`tool/book_cover.py`, a proposed design); output only and NOT
  for sale: no final title, the freeze a draft.
- Nine more places written as data and drawn, in no pack until their areas follow the
  map rules and the owner says when (`lib/data/more_settings.dart`, docs/Settings.md).

Not built (no purchase is needed: the game is paid at the store, owner 2026-12-07): notes, the hint ladder beyond the hint on the
grid, a settings screen, release. (No daily case and no notifications: owner, 2026-12-11.)

The name "Ruby Detective Sudoku" (since 2026-12-02; before it "Detective Sudoku") is a
working title that will change (TODO 49). Never
describe an unbuilt part as working; `TODO.md` says what exists.

## The one architectural rule

**The engine decides, the view draws.**

- `lib/engine/` is pure Dart: no Flutter, no `dart:io`, no generator, no data. It owns
  the rules, the clue meanings, the wording, both solvers and the case text format.
  `lib/engine/lang/` holds one folder per language; a language is added by editing its
  own folder only. No screen or widget holds a word a player reads: it asks `words`,
  the wording in use.
- `lib/gen/` is the generator: no Flutter, no `dart:io`. One app file imports it,
  `lib/services/random_case.dart` (a case made on request); screens and widgets never do.
- `lib/data/` holds the hand-written `settings.dart`, `christmas.dart`, `cats.dart`,
  `more_settings.dart`, `vintage.dart` (the Vintage copies, GEN-095), `floors.dart`, `title_words.dart` and the index `cases.dart`, and
  the generated packs `cases_*.dart`.
- `lib/lessons/` holds the tutorial lessons (written by `tool/write_lessons.py` from
  `tool/lessons.txt`; never edit `lessons.dart` by hand) and their three tellings. It may
  import the engine and the data.
- `tool/` only reads arguments and files; the logic it runs lives in `lib/`.

`test/architecture_test.dart` enforces this on the import lines. The generator lives in
`lib/` and not in `tool/` so that test coverage measures it (same reason as in pushy).

## Gates before any commit

```
flutter analyze
flutter test --coverage --reporter=failures-only
dart run tool/generate_cases.dart --dry-run
dart run tool/check_cases.dart
dart run test/support/coverage_floor.dart
```

The fifth gate fails when line coverage of `lib/engine` and `lib/gen` together
(generated packs left out) falls below the floor (99% since 2026-12-01); it reads the
`coverage/lcov.info` that `flutter test --coverage` writes, so the test gate runs with
`--coverage` (docs/testing/Coverage.md). CI runs the first four only (TODO 13).
`doctor.ps1` / `doctor.sh` run all five. No tolerated red: a failing gate is fixed or
the change is not committed.

## Cases

- A case is text (format in [docs/Levels.md](docs/Levels.md)) plus its certified
  solution. `parseCase` is also the validator: a malformed case cannot be built.
- Packs are generated Dart (`lib/data/cases_<tier>.dart`, `cases_cat.dart`,
  `cases_christmas.dart`). Never edit them by hand;
  change the generator or `lib/gen/gen_campaign.dart` and regenerate.
- A case ships only when it has exactly one solution, is solved by the logic solver
  without guessing, and its hardest technique fits its tier.
- `extra` lines are true statements the player can ask for; nothing may depend on them.
- Every clue has one meaning: `Clue.holds`. Wording, notation and solver pieces are
  derived from the same object. A new clue type needs all of them plus a row in
  [docs/GameRules.md](docs/GameRules.md) and a test.
- Changing anything the generator draws from (settings, clue families, weights, the
  order of random calls) changes the packs. Regenerate and say so in the commit.

## Requirements

- Engine and generator rules: the machine-checked register in
  [docs/requirements/gen/](docs/requirements/gen/README.md). A test cites a
  requirement by starting its name with the id (`GEN-010 ...`).
  `test/requirements_test.dart` fails on an uncited or unknown id.
- Everything else (strategy, app, process): [docs/requirements/Requirements.md](docs/requirements/Requirements.md).

## Working agreement

- Never commit or push unless asked.
- Every request of the owner goes into `TODO.md` as soon as it is clear, before the work
  starts; when done it moves to `DONE.md` (owner, 2026-12-09, after a Windows update
  restarted the computer mid-work: "if this happens again we won't be impacted").
- Player-facing copy (clue sentences, rule sentences, store text) is not changed
  without asking: propose before and after.
- The English text is `lib/engine/lang/en/`. A change to an English sentence, a name
  or a lesson line is a change in every language: say so, and the tests of `test/lang/`
  will name what each language now lacks.
- Art is supplied by the owner from prompts; never generate or commit placeholder art
  as if it were final. See [docs/Art.md](docs/Art.md).
- The game reuses a genre and its mechanics. It ships no puzzle, name, text or art
  from the *Murdoku* books or from any other app, and does not use that name.
- Every rule written into a doc carries its reason and its date. Present tense means
  now; what is no longer true moves to [docs/History.md](docs/History.md).
- `input/` is what the owner drops in; `output/` is what the agent writes back. Both
  are ignored by git. Long runs keep a progress note in `output/progress/`.
- Ask when something is unclear instead of assuming.

## Shell note

On this Windows machine, bash heredocs that contain apostrophes or triple quotes fail
with "unexpected EOF". Write file contents with the editor tools, not heredocs.
