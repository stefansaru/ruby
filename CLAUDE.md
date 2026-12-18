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

## State (2026-12-13, the night of the bravo plan)

Built and tested (what each day changed, down to "lift her off" and "Sleigh bell", is in
docs/process/DoneLog.md; the owner's last looks on the phone were of builds of 2026-12-12,
and nothing built the night of 2026-12-13 has been seen on a phone; TODO 268 lists what
waits for his judgement):

- Docs, the rules engine, both solvers, the generator. A full regeneration takes about
  90 s and needs no reseeding (2026-12-03: a count of squares per draw, GEN-067).
- The case packs, 3600 cases since 2026-12-09 (1800 before): Detective (the ruby story:
  ten lost things, the ruby first), Cats and Christmas, 1200 each in six levels of two
  hundred (the easiest, id `tutorial`, shown as "Very easy"; the last, id `huge`, "Very
  hard", grids of 10 to 12); plus the fifteen lessons. The 120 cases of each mode's
  printed book stand among the 200 of their level, made with the packs since 2026-12-11
  (GEN-085; frozen since 2026-12-18, GEN-108), and the case bar shows a book icon on them. Every case is
  one puzzle with only the statements on its cards (GEN-065); "had X in her column" is
  false on an X (GEN-066); no case has a title since 2026-12-11, only a lesson (GEN-033).
  The Train is a station since 2026-12-12, cars two squares wide (GEN-100); the Vintage
  places (GEN-095) are out of every pack since 2026-12-12, parked for a History mode;
  Cats keep out of the water and off every object that holds it (GEN-101) and one line
  names what a cat cannot sit on (GEN-102). Every pack made again on 2026-12-12.
- A playable draft: a main page of **five doors** (APP-UX-017): **Recent** first (the last
  200 cases played in any mode, APP-UX-042), the **three mode doors**, Detective, Cats and
  Christmas, each with its rules under its drawn door, and the **Book** door last (a
  printed case opened by its code, APP-UX-035). A mode door opens its case list: six level
  tabs plus the Tutorial tab, saved ticks, a "Generate a random case" button under every
  level tab and "Generate another" on the last case of a level, a filter (location and
  size, "Hide grids" on by default, APP-UX-040; the Book page's own filter, APP-UX-041).
  A case left half done comes back as it was (APP-GAM-012, since 2026-12-13); after a
  placement the person with one square left on the board is next (APP-GAM-019). The
  Tutorial tab of fifteen lessons with a walkthrough in a strip under the top bar
  (docs/features/Tutorial.md); one three-dots menu (`lib/screens/app_menu.dart`: heads or
  letters, Grid numbers, Sound, Vibration, Book code, Language, Glossary, Licences,
  About); people as bare heads at 90% of the square (APP-UX-014) or as letters on one
  neutral disc, a wrong piece with a red corner X (APP-GAM-015); the player's crosses in X
  mode (a pencil button left of Undo; a long press opens the object's card), drawn as the
  game's (APP-GAM-017); columns and rows numbered (APP-UX-010, APP-GAM-014); the
  magnifying glass after five idle seconds and over the find on a solved board
  (APP-GAM-016); a free hint told on the grid one statement at a time
  (docs/features/Hints.md); statements as a tick/cross checklist with a lightbulb for one
  more; the win check; detective, cat and Christmas wording; the glossary
  (docs/features/Glossary.md); haptics with a "Vibration" switch, on by default
  (APP-UX-018). Each mode has its own colours (APP-UX-015); the lists open on Easy, then
  on the tab last used (APP-UX-017).
- The art: since 2026-12-12 most drawings are PixelLab's, on a grid of 64 art pixels a
  square (docs/Art.md 13 to 17, docs/ArtSpecPixelLab.md), DRAFTS awaiting the owner on the
  phone; a few redrawn by hand on the grid of 32. The board is drawn to the style guide
  (APP-UX-038, docs/features/BoardLife.md): objects row by row with each wall across drawn
  among them and the heads last, shadows, reflections, the drawn water and scenes, the
  critters of each place, weather, decor hills, all still with reduced motion
  (APP-UX-020); three levels of shade, lamps and windows (APP-UX-037). The screens are in
  the game's pixel art with a drawn top per mode (APP-UX-012; a few Material pieces
  remain, TODO 150). Four fixed fonts (APP-UX-009, docs/Licences.md).
- Ten languages on the menu through the wording layer (`lib/engine/lang/`,
  docs/features/Translation.md): English (UK), the source, and English (US); French,
  German, Italian, Polish, Portuguese (Brazil and Portugal), Romanian and Spanish are
  agent drafts, cross-read by ChatGPT and Gemini (2026-12-12), that NO native speaker has
  read (TODO 142).
- Sound: 31 effects in `assets/sounds/` (made by code, `tool/make_sounds.py`, since
  2026-12-11), played by flutter_soloud since 2026-12-12, with a "Sound" switch
  (APP-UX-011, APP-UX-030, docs/Sound.md).

Half built:

- Three printable books from the same engine, 120 cases each since 2026-12-09, in all ten
  languages (docs/features/Books.md, `tool/make_book.py`: HTML and CSS printed by headless
  Chrome since 2026-12-08, no Word); a copyright page (proposed copy); a KDP cover PDF
  with a guide picture and a settings sheet beside every KDP book (`tool/book_cover.py`, a
  proposed design); output only and NOT for sale: no final title; the books wait until the
  app is stable (owner, 2026-12-12).
- Nine more places written as data and drawn, in no pack until their areas follow the
  map rules and the owner says when (`lib/data/more_settings.dart`, docs/Settings.md);
  the three Vintage places, parked (`lib/data/vintage.dart`).

Not built (no purchase is needed: the game is paid at the store, owner 2026-12-07):
notes, the hint ladder beyond the hint on the grid, a settings screen, a History mode
(a door asked for by the owner on 2026-12-12, after bravo), the surroundings of the grid
(release charlie), release beyond the alpha upload. (No daily case and no notifications:
owner, 2026-12-11.)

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
`--coverage` (docs/testing/Coverage.md). CI runs all five since the night of 2026-12-10
(TODO 13; the first four only until then).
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
