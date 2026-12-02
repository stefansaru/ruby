# Detective Sudoku (working title; codename ruby)

A cosy murder-mystery logic puzzle for phones, in Flutter. People stand on a grid of
areas, one per row and column; each suspect makes a statement; the murderer is the
one person who was alone with the victim. No ads (owner ruling 2026-11-25): free to
try, one purchase for the rest (docs/strategy/Monetisation.md). A "cat mode" tells the
same cases as cats finding a hidden mouse, and a "Christmas mode" has its own pack
where something is lost and one of a fixed cast found it. In every mode a case is about one
of four finds: a victim, a wallet, a gun or a necklace; a mouse, a kitten, a fish or a ball
of wool; at Christmas one of ten things is lost (docs/features/Modes.md, GEN-042, GEN-043).

**Read [docs/README.md](docs/README.md) first.** It says which doc owns which subject.
[TODO.md](TODO.md) is the only list of outstanding work.

## State (2026-12-01, checked by the docs audit)

Built and tested (none of the 2026-12-01 builds after the hint-on-grid round has been
seen on a phone; the phone holds the build from before the languages):

- Docs, the rules engine, both solvers, the generator.
- The case packs, 1213 cases: 600 everyday cases in six tiers of a hundred (the
  easiest, id `tutorial`, shown as "Very easy"; the last, id `huge`, "Very hard", grids
  of 10 to 12), 600 Christmas cases in the same six levels with a fixed cast of twelve,
  and the thirteen lessons. The same statements and looks (hat, glasses, scarf) in every
  mode (GEN-042). Made again on the night of 2026-12-01 (GEN-045 to GEN-048: landmarks
  once, objects of two or three squares, "on" is not "beside", rooms show their thing).
- A playable draft: the case list with saved ticks and a "Generate a random case"
  button under every tab; the Tutorial tab of thirteen lessons with a skippable
  walkthrough (docs/features/Tutorial.md); one three-dots menu on the list and in a
  case (`lib/screens/app_menu.dart`: mode, heads or letters, Grid numbers, Sound,
  Language, Glossary, Licences; "How to play" is in the books only); people as whole
  faces with no disc (APP-UX-014) or as letters on discs, the silent piece edged in gold;
  a placed piece outlined (faces) or filled (letters) green or red at once, a wrong one
  with a small cross (APP-GAM-015); the player's own crosses by long press
  (APP-GAM-017); columns and rows numbered, a square named "column 2, row 3"
  (APP-UX-010, APP-GAM-014); the magnifying glass after five idle seconds
  (APP-GAM-016); a free hint told on the game's own grid one statement at a time, with
  Previous and Next (no hint page; docs/features/Hints.md); statements as a tick/cross
  checklist with a lightbulb on each card for one more; the win check; detective, cat and Christmas wording; the glossary with a
  computed picture per word and a card per object (docs/features/Glossary.md).
- The art: every object, floor, head, look and lost thing is drawn and cut, and the
  screens themselves are drawn in the game's pixel art (APP-UX-012; a few Material
  pieces remain, TODO 150). Four fixed fonts, each with one job (APP-UX-009,
  docs/Licences.md).
- Eight languages offered on the menu through the wording layer (`lib/engine/lang/`,
  docs/features/Translation.md): English (UK), the source, and English (US); French,
  Polish, Portuguese (Brazil and Portugal), Romanian and Spanish are agent drafts that
  NO native speaker has read (TODO 142).

Half built:

- Sound: twenty-seven effects and a "Sound" switch (APP-UX-011, docs/Sound.md), on the
  media stream since 2026-12-01; 24 sound files exist, `random_ready`, `zoom_in` and
  `zoom_out` are missing (TODO 138); not yet heard on a phone.
- Three printable books from the same engine (docs/features/Books.md,
  `tool/make_book.py`), made again on 2026-12-01; output only and NOT for sale: no
  copyright page, cover or final title.
- Sixteen more places written as data, in no pack until they are drawn
  (`lib/data/more_settings.dart`, docs/Settings.md).

Not built: the purchase and its gate, notes, the hint ladder beyond the hint on the
grid, the daily case, a settings screen, release.

The name "Detective Sudoku" is a working title that will change (TODO 49). Never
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
- `lib/data/` holds `settings.dart`, `christmas.dart` and `more_settings.dart` (hand-written) and the generated packs.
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
- Packs are generated Dart (`lib/data/cases_<tier>.dart`). Never edit them by hand;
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
