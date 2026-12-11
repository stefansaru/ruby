# Adding a language

Written 2026-12-01, **revised that night** (see "What changed on the night of
2026-12-01" just below: squares, hints, fonts) for the six languages that were then still
to write: French (`fr`), Polish (`pl`), Portuguese of Brazil (`pt-BR`) and of Portugal
(`pt-PT`), Romanian (`ro`), Spanish (`es`). All six were written by translator agents
that evening and are on the menu as unreviewed drafts (TODO 142); this guide now serves
their revision and any later language. It can be followed with no other context. The
design and its reasons are in [../features/Translation.md](../features/Translation.md).

**A language after these eight** first needs, outside its folder, an entry in
`enum Language` (`lib/engine/lang/language.dart`), its class in the list of
`lib/engine/lang/lang.dart` and a stub extending `WordingTodo`; that is a change to
shared files, made once by whoever adds the language, before a translator starts.

Below, `xx` is your language's folder (`fr`, `pl`, `pt`, `ro`, `es`) and `Xx` its class
(`WordingFr`, `WordingPl`, `WordingPtBr`, `WordingPtPt`, `WordingRo`, `WordingEs`).

## What changed on 2026-12-03 (the tutorial audit and the owner's problems)

Write these from the start (Translation.md, "Rulings of 2026-12-03"): the silent piece is
a thing to every sentence, the mouse included ("Counting the mouse, ..."; its card is
"Mouse"); the solved line names the area, then the find ("the only cat in the Hall with
the mouse. Cora found it."); "Wrong square: this square is not in row 3." with the square
as the subject; "He had a rug in his column, but was not on it." for an object one can be
on; the plant is a "potted plant"; Santa and Mrs Claus in your own words in `personName`;
three new words of the screens (below). A reader of every language read the tutorial in
pictures that day; their rows are in `output/tutorial_audit/findings_<lang>.md`.

## What changed after the six translations (later on the night of 2026-12-01)

All five translators reported the same gaps; they were closed in the shared layer and
in every language. If you write a new language, write these from the start:

- **An area is named with its place.** `name(NameKind.area, key, place: c.setting)`
  and `forms(..., place: ...)`. Keep a table of per-place words beside your general one
  and answer with `placed(table, key, place) ?? general` (`WordingBase.placed`): only
  where your general word does not fit that place. The names shared by two settings or
  more are listed by `sharedAreaNames()` (`lib/services/translation.dart`) and at the
  top of your review file; "Cabin" (forest hut, ship's cabin) and "Hall" (home, school,
  museum, Christmas cabin) are the ones that needed it. Every area of every place must
  have a name (`test/lang/languages_test.dart`).
- **`sortKey(String name)`**: what a list in your language is sorted by. The default in
  `base.dart` takes the accents away; override it when your alphabet keeps a letter
  apart (Polish ł after l, Spanish ñ after n, Romanian ș and ț after s and t). The
  glossary's objects are sorted by it.
- **New parameters:** `noticeMisplaced(c, person, mode)` and
  `noticeFitsButWrong(c, person, mode)` (agree with the piece, or keep a neutral line if
  it reads better: Romanian and Polish did); `objectSits(object)`,
  `objectBlocks(object, {squares, most})`, `objectCovers(object, squares, {most, sit})` (the object's
  English key, for "il/elle" or a plural-only noun); `rules(c, mode)` (with the cats and
  at Christmas the rule against touching names nobody: it binds the mouse and the lost
  thing too); `packLine(place, size, people, mode)` (cats and characters are one fewer than
  `people`: the silent piece is neither).
- **A lesson's `teaches` line is filled like a step**: it may use placeholders.
- **Who is counted, per story (owner, 2026-12-01).** Detective: person, man, woman.
  Cats: cat, male, female. Christmas: character, boy, girl. With the cats and the mouse in
  the silent place, wherever anyone is counted, the mouse is counted and is no cat: since
  2026-12-03 it is named, "Counting the mouse, ..." (the section above); until then no
  noun or a neutral one ("animal", "zwierzak"). New placeholders `{man}`, `{men}`,
  `{Men}`, `{women}` (lesson 9). Put your words for man, woman and person, and for cat,
  in `test/lang/story_words_test.dart`.
- **Long words are fine on buttons now**: the walkthrough card and the hint bar wrap,
  and a long case title takes two lines (`test/screens/narrow_test.dart`). Do not
  shorten a word to make it fit.

## What changed on the night of 2026-12-01

Read this if you saw an earlier version of this guide or of `words.dart`.

- **Columns are numbers.** A statement says "She was in **column 2**." (never a letter),
  and a square is named by its column and row: English "column 2, row 3". There is no
  "B3" anywhere a player reads.
- **A square is named in one place: `squareName(col, row)`**, a member of `WordingBase`
  you must write (both counted from 0; English returns `'column ${col + 1}, row ${row +
  1}'`). `Wording.square(c, cell)` is inherited: it calls yours and, with two grids, adds
  the grid's name in brackets, "column 2, row 3 (Upstairs)". Write the form that stands
  inside a sentence and after the name on a card ("Cora  ·  column 2, row 3"). The one
  word is **square** (your word for it, from your terminology table): never a second
  word for the same thing.
- **The hint page is gone; a hint is told on the grid, one reason at a time**
  (`docs/features/Hints.md`). Removed members: `hint`, `hintStart`, `wrong`, `hintTitle`,
  `hintLegend`, `hintShowSquare`, `hintStepLabel`. New members, with their English:

  | Member | English |
  |---|---|
  | `hintStepOf(number, of)` | "Step 2 of 5" |
  | `hintTaken(c, person, mode)` | "**Bea** was not in a row or column that is already taken." |
  | `hintOneLeft(c, person, mode)` | "One square is left for **Cora**." ("for the **wallet**") |
  | `hintOnlyLeft(c, person, mode)` | "Only this square is left for **Cora**." |
  | `hintWrongStatement(c, person, clue, mode)` | "**Cora** said: She was beside a **boat**. This square does not fit that statement." (the first sentence is what `step` says of that statement) |
  | `hintWrongClash(c, person, other, clash, mode)` | `Clash.row`: "**Ben** is already in this row, so **Cora** cannot be."; `Clash.column`: "... in this column ..."; `Clash.touch`: "**Ben** is on a square next to this one, and no two were next to each other." |
  | `hintRuledOut(c, person, mode)` | "This square does not fit: other statements rule it out." |
  | `hintTakeOff(c, person, mode)` | "Take **Cora** off this square and place her elsewhere." ("him"; "it" for a thing in the silent place) |

  `step` is unchanged in what it is, but two of its sentences read differently:
  `Technique.single` is "**Ben** is on **column 2, row 3**, so **row 3** and **column 2**
  are taken." and `Technique.lastInLine` for a column is "**Column 3** must hold someone,
  and only **Ben** can still be there." In a liar case the walk opens with
  `step(liarSplit)` followed by `step` of the false statement, joined by a space: each
  must be a whole sentence.
- **The "Font" entry is gone**: `fontLabel` and `fontDeviceLabel` are removed. New:
  `gridNumbersLabel`, "Grid numbers" (a checked entry of the menu; keep it short).
  `objectCovers(int squares, {int? most, bool sit = true})` has two new arguments
  (the same night): with `most` larger than `squares` the object comes in two sizes,
  "It covers 2 or 3 squares."; with `sit` false nobody can be on it and the sentence
  "Someone on one of them is on it, not beside it." is left out, "It covers 3
  squares." alone.
- **Lessons name squares through a placeholder**, `{sq:D3}` (and `{sq:2:C2}` on a second
  grid). Your `lessonWord` gets the key `'sq'` and, as `form`, what follows the colon:
  answer `lessonSquareWord(c, form)` (in `base.dart`), which gives your `square` of that
  square. Keep the placeholder in your text exactly as the English line has it; if your
  grammar needs the square in another case, write the square out in your own line
  instead (the key inside is a letter for the column and a number for the row, so
  `D3` is column 4, row 3).
- **About 75 lesson lines changed in English** (numbered columns, "the lit square" in
  place of a list of names, pieces that turn green or red, the hint on the grid). Your
  table is keyed by the English line: take the lines from the template of step 6, not
  from an older copy. The rule the English follows, and yours should: **name a square
  only where it must be named**; a step lights the squares it speaks of.
- **The fonts are fixed** (APP-UX-009): text in VT323, bold in Jersey 15. Both were
  checked on their files for every letter of the eight languages. Letters on the grid (a
  person's letter on a disc and on the marks of a hint) are drawn in Geist Pixel, which
  was checked for A to Z, digits and "?" only: one more reason a person's first letter
  must stay (`personName`).
- **The marked wording of the tests** (`test/support/marked_wording.dart`) overrides
  every member; it is not yours to edit, but it is the quickest list of what exists.

## The one rule

**You touch only the files in `lib/engine/lang/xx/`.** Nothing else in the repository
changes for a language: the list of languages already names your class
(`lib/engine/lang/lang.dart`), the tests already run for it, the menu shows it the
moment your class says `ready => true`. *Why:* six languages are written at the same
time; no two translators may need the same file.

If you believe a shared file must change (a member missing from the interface, a
placeholder that cannot be said in your language), do not change it: write it down in
`output/progress/language_xx.md` and say so in your report.

The same holds for English: if an English sentence is wrong or awkward, list it. Do not
"fix" it in translation and do not edit `lib/engine/lang/en/`.

## What you are translating

A cosy logic puzzle. People stand on a grid, one per row and column; each says where
they were; exactly one shared an area with the lost thing and found it (nothing is stolen since 2026-12-07; the victim until 2026-12-02). The same cases are told as cats
and a mouse, and at Christmas as a fixed cast looking for something lost. Read
`docs/GameRules.md` sections 1 to 4 before writing a word: **every word of a statement
has one exact meaning**, and your sentence must say that meaning and no other.

The tone: cosy, friendly, plain; short sentences; words a child of ten reads without
help; no gore, no slang.

## The files

| File | Holds |
|---|---|
| `lib/engine/lang/xx/xx.dart` | Starts as a stub (the six are written). Becomes `class WordingXx extends WordingBase with ...`. Holds `language`, `ready`, and the terminology table as a comment at the top. |
| `lib/engine/lang/xx/xx_names.dart` | Your noun type and the tables: objects, areas, grids, places, looks, finds, lost things, door and window, title nouns and adjectives. |
| `lib/engine/lang/xx/xx_statements.dart` | `clue`, `rules`. |
| `lib/engine/lang/xx/xx_story.dart` | `silentLine`, `solvedLine`, `pieceTitle`, `traitsNote`, `howToPlay`, and the hints: `step`, `hintTaken`, `hintOneLeft`, `hintOnlyLeft`, `hintWrongStatement`, `hintWrongClash`, `hintRuledOut`, `hintTakeOff`, `hintStepOf` (`hintLastButton` is a screen label). |
| `lib/engine/lang/xx/xx_ui.dart` | Every label, button and notice; `lessonWord`; `squareName` may live here or with the statements. |
| `lib/engine/lang/xx/xx_glossary.dart` | `termTitle`, `termText`. |
| `lib/engine/lang/xx/xx_lessons.dart` | The lesson table. |

The split mirrors `lib/engine/lang/en/` (`en_gb.dart` and its mixins); follow it or not,
but keep every file under 2000 lines (a test enforces it) and inside your folder. A file
may import the engine (`../../clue.dart`, `../../model.dart`, `../../story.dart`,
`../base.dart`, `../marks.dart`, `../words.dart`) and nothing outside `lib/engine/`.
No file may start with `// GENERATED by`.

**Portuguese:** `pt/` holds both. Write Brazilian Portuguese in full
(`pt_br.dart` and its parts), then `WordingPtPt extends WordingPtBr` overriding only
what differs, exactly as `en/en_us.dart` extends English (UK). Each has its own `ready`.

## The order of work

Read `lib/engine/lang/words.dart` (the interface) and `lib/engine/lang/en/` (the
reference) first, whole. Then:

### 0. Terminology

Before any sentence, fix one word for each of these and write the table at the top of
`xx.dart`. Every sentence, the glossary and the lessons use that word and no other:

square, row, column, grid, area, object; in (an area), on (an object), beside, in front
of, on exactly N sides, edge, corner (of the grid, of an area), in the row / in the
column, see; above, below, left, right; exactly, diagonal, step; same area, alone,
alone with, other(s), the only one, everyone except, more; statement, hint, case, rule;
the one who found it, what was lost or hidden (never a theft word: GEN-060); person/people, man, woman; cat(s), male, female; character(s), boy,
girl.

### 1. Names (`xx_names.dart`)

Define a noun type that holds what **your** grammar needs (gender; the article forms;
case forms; the preposition an area takes) and one table per `NameKind`. The key is the
English name exactly as the game stores it. The complete list of keys:

    dart run tool/list_sentences.dart --words

and the test "has an entry for every name" tells you which are missing. Implement:

- `knows(kind, key)`: your table has the key;
- `name(kind, key)`: the name standing alone, as on the grid or in a list (an unknown
  key comes back unchanged);
- `forms(kind, key)`: **every** form your sentences use, each under a label of your
  choosing ("def", "gen", "loc", "after 'beside'"). The reviewer reads these; list them
  all.

Rules for names:

- **Area names are written on a narrow tab on a wall of the grid**, and object names on
  a square when there is no drawing (cut after seven letters). Prefer the short word.
  The painter shrinks a name that does not fit, down to unreadable.
- **Every area needs its preposition**: "in the Kitchen", but "on the Deck", "at the
  Bar", "on the Path". Keep it in the area's entry. English says "on" for the areas of
  `enOnAreas` since 2026-12-03 ("on the Terrace"); before that "in the" for all of them
  (TODO 66).
- Two objects, two areas or two grids of the same place may not get the same name; no
  two title nouns and no two title adjectives may either. A test names the pair.
- **Floors:** "Ground Floor" and "First Floor" are the British ones (the American first
  floor is the British ground floor). Translate what is meant.
- **People's names stay.** The letter on a token is the first letter of the name.
  `personName` is inherited (it returns the name); do not override it unless the first
  letter stays the same. One exception (owner, 2026-12-03): Santa and Mrs Claus get your
  language's own names in `personName` ("Père Noël", "Moș Crăciun"; the list is in
  Translation.md), and their discs keep S and M. Do not rename the rest of the cast: say
  in your report if your readers would expect another name and the owner decides.
- **The lists grew on the evening of 2026-12-01**, after this guide was written; the
  command above prints them all. There are 27 more objects, every one of two or three
  squares (wardrobe, long rug, picnic blanket, log pile, ladder, clothes rack, piano,
  pool table, bathtub, display case, blackboard, trough, wagon, raft, footbridge, fallen
  tree, volleyball net, surfboard, air mattress, diving board, slide, seesaw, bus,
  corner desk, corner bench, flower bed, reeds); the lost thing "toy_drum" in place of
  "reindeer"; ten more Christmas title adjectives (Frozen, Painted, Enchanted, Dazzling,
  Treasured, Homemade, Splendid, Charming, Beloved, Peculiar); and four more of the
  cast, the reindeer Dasher, Comet, Blitzen (he) and Vixen (she), whose names stay.
- **"reeds" is one object whose English name is a plural.** English says "some reeds"
  and "any reeds" for it. Give it whatever your language says of one clump of them: a
  singular noun if you have one (it need not be a plural because the English is).
- **Titles:** implement `titleFrom(adjective, noun)`: article, word order and agreement
  as your language has them ("Le Fauteuil curieux"). A pack's hundred titles must stay
  a hundred different titles.

### 2. Statements (`xx_statements.dart`)

Mirror `en/en_statements.dart`: a function for one fact about one square (English
`phrase`), and `clue`, which switches on the clue type. You are given the clue object;
read `lib/engine/clue.dart` for what each type means: `Is` with the fourteen square
tests (`InArea`, `OnKind`, `BesideKind` with or without `exactly`, `FrontOf`, `InRow`,
`InCol`, `InGrid`, `OnBorder`, `GridCorner`, `AreaCorner`, `Sees`, `LineHas`, each also
inside `Not`), `Rel` with its eight kinds, `Alone`, `AloneWith`, `Others`, `OnlyOne`,
`AllOthers`, `Count`, `More`, `Group`, `Negated`.

What to get right:

- **Marks.** `**` round the key words, as English has them. Round the words of a
  glossary term, `term('beside', '...')`; round an object's name,
  `objectMark(kind, '...')`; round an area's name, inside its bold, `areaMark(a, '...')`
  (since 2026-12-07, problem 111). End with `finish(...)`. Which terms a statement must
  link is `termsOfClue(clue)`, which areas `areasOfClue(clue)`
  (`lib/engine/glossary.dart`); a test compares. The cats' climbing line links its
  objects too, and `catsWaterWord` names the word of `catsWaterRule` that the water line
  links to the case's water.
- **The speaker's gender**: the past participle, "alone" (seul/seule, sam/sama), the
  pronoun.
- **The thing in the silent place.** When the case is about a wallet or a star and not
  somebody, "alone", "the only one", "exactly N" and "everyone except" say so ("...; the
  wallet was not there", "Counting the wallet, ..."). Read how English does it and keep
  every such clause: the rule counts the thing.
- **Numbers**: "exactly 1 other / 2 others", "1 row / 2 rows / 5 rows", "on exactly 1
  side / 2 sides"; in Polish three forms (1, 2 to 4, 5 and more).
- **Two grids**: "in row 3 of his grid", "in column 2 of her grid", "on the Upstairs
  grid", and a square "column 2, row 3 (Upstairs)" (`squareName`; the brackets and the
  grid's name are added for you).
- **Rows and columns are numbers**: "in **row 3**", "in **column 2**".
- **Selectors**: he and she, with or without a hat, glasses, a scarf: all of them in
  every story since the evening of 2026-12-01, the Christmas one included. Who is
  counted is said in the words of the story (owner, 2026-12-01, every language): man
  and woman for the detective, male and female for the cats, boy and girl at Christmas
  (see "Who is counted, per story" above). If your language cannot say it so, keep the
  ruling's meaning, say what you did and why (Polish did, TODO 145).
- **Case rules**: empty rows and columns ("2 columns stay empty", with the grid's name
  on two grids), no touching, one liar.

### 3. The lines of a case and the hints (`xx_story.dart`)

`silentLine` (`victimLine` until 2026-12-02), `solvedLine` and `pieceTitle` for each of
the thirty things a case can be about (2026-12-03): the ten lost things of the detective (ruby, wallet,
necklace, crown, pocket watch, painting, gold coin, diamond ring, key, piggy bank); the ten
cat finds (mouse, kitten, fish, ball of wool, toy bird, collar bell, feather toy, cat treat
bag, sardine tin, sock); the ten lost things (the toy drum among them, no reindeer).
English says "lost/found" or "hidden/found" per
find (`Find.what` and `Find.did` in `lib/engine/story.dart`, which are English words);
your table needs the same per `Find.key`, agreed in gender.

Hints: `step` for each `Technique`, and the eight `hint...` members of the table near
the top of this guide. A step quotes a statement: use `stripLinks(clue(...))`. Every one
of them is shown alone in a bar above the cards, so each must be a whole sentence; name
the person as English does (bold, and "the **wallet**" for a thing in the silent place).
`hintTakeOff` needs the pronoun of the piece (her, him, it).

`howToPlay` is printed in the books only; translate it all the same.

### 4. The screens (`xx_ui.dart`)

One getter per label. Keep buttons and tab names short: the tab bar scrolls, a button
does not. `packLine` needs your plural of "people" for any number.

### 5. The glossary (`xx_glossary.dart`)

Thirty terms (`lib/engine/glossary.dart`, counted 2026-12-03): a title and an explanation each, using the words of your
terminology table and no others. `{V}` and `{ones}` in the English text are filled by
`EnGlossary.termText`; do the same with your own forms.

### 6. The lessons (`xx_lessons.dart`)

    dart run tool/write_review.dart template xx

writes `output/translation/lessons_xx.dart.txt`: a Dart map with every English line of
the fifteen lessons as a key and an empty text. Save it as `xx_lessons.dart` and fill
it. Then:

- `lessonString(english, lessonId)` returns `lessonEntry(table, english, lessonId) ??
  english`;
- `lessonSources` returns the table's keys.

A line that must read differently in one lesson gets a second entry keyed
`'lesson-03|<the English line>'`. Never change a key: it is the English line, and a test
fails when a key is no longer one (the English changed, your text is stale) or when a
line has no text.

Placeholders stay in your text and are filled by your `lessonWord`: `{A}` `{B}` ... are
names, `{V}` and `{TheV}` the silent one, `{culprit}`, `{one}`, `{ones}`, `{Ones}`, and
`{sq:D3}` a square of the case (answer `lessonSquareWord(c, form)` for the key `sq`). You
may ask for a form: `{V:acc}`, `{A:gen}`, `{ones:gen}`; `lessonWord(key, form, ...)`
gets the part after the colon and you decide what your forms are. The same line is read
in three stories (ruby, mouse, lost star) and with two casts, so **never write "he" or
"she" for a placeholder**, and check each line in all three.

A lesson names areas and objects of its case in the running text ("Tap the chair", "in
the Kitchen"): use the names of your tables.

A step's title should stay under 40 characters and its text under 45 words (the test
allows 15 more of each).

### 7. Last: `sameAsEnglish`, then `ready`

`sameAsEnglish` lists whole strings that are the same as English on purpose ("Menu").
The walk through the app fails on any other text that reads as in English.

When every check below passes and you have looked at the pictures, set
`bool get ready => true` in `xx.dart`. That one line puts the language on the menu.

## Checking your language

While `ready` is false, name the language in `RUBY_LANG`:

    # bash
    RUBY_LANG=fr flutter test test/lang
    # PowerShell
    $env:RUBY_LANG='fr'; flutter test test/lang

Add `--plain-name "[fr]"` to run only your language's tests. They take a few seconds.
What each proves is in `docs/features/Translation.md`. A member you have not written
yet fails with "fr is not written yet: Symbol("menuLabel")" while your class still
extends `WordingTodo`; once it extends `WordingBase` the analyser lists what is missing.

Before you call it done, all four gates:

    flutter analyze
    flutter test --reporter=failures-only
    dart run tool/generate_cases.dart --dry-run
    dart run tool/check_cases.dart

(The dry run takes about five minutes and must say "unchanged" eight times (six levels, Cats, Christmas); a language
cannot change a pack.)

## Looking at it

    RUBY_SHOTS=output/shots RUBY_LANG=fr flutter test test/screens/language_shots_test.dart

writes about thirty pictures to `output/shots/fr/`: the lists, the menu, the glossary,
a lesson, cases (one with two grids, one with a rule, a large one, Christmas), and a
hint on the grid step by step.
Open them. Look for: a name shrunk to nothing on an area's tab; an object's name cut
after seven letters into something odd; a button or tab too narrow; a statement or a
hint's sentence that takes too many lines; diacritics missing
(ą ę ł ń ś ź ż, ă â î ș ț should all be there: since the night of 2026-12-01 the pictures
are drawn in the game's own fonts, VT323 and Jersey 15, so a letter missing in a picture
is missing on the phone). **The icons and the flags are empty boxes in these
pictures** (the test font has no emoji); on a phone they are drawn.

## Reading every form

    dart run tool/write_review.dart xx

writes `output/translation/review_xx.md` and `review_xx_forms.md` (it works while
`ready` is still false). **Read both from top to bottom before you finish**: the forms
file has every shape of every statement (he and she, denied, 1, 2 and 5, a thing in the
silent place, two grids). A table of nouns is right only when every sentence made from
it is. These two files are also what the owner hands to the reviewer.

## The quality bar

- Natural and simple: what a native speaker would say to a child, not English with
  other words.
- One word per term, everywhere (step 0).
- **Grammar exactly right in every generated form.** Not "mostly": a wrong ending in a
  table is a wrong ending in a thousand sentences.
- The meaning of the English, no more and no less. "In a row above" is any higher row.
  "Beside" is never diagonal. "Alone" excludes the find too.

## Your report

Say plainly: what is done; your terminology table; every choice the owner should
confirm (names, register: formal or informal address, the cats' selectors); anything
you could not say without a change outside your folder; English copy you found wrong;
the state of the four gates with their last lines; and what you did not verify.

## Every member of `Wording`, as it is now (2026-12-01, after the owner's fifth round; `silentLine`, `hintPreviousButton`, `wrongSquare`, `vibrationLabel` and `randomAnother` added by the docs audit of 2026-12-03)

The interface is `lib/engine/lang/words.dart`; this list is made from it, so that
nothing is forgotten. A member with `(...)` takes arguments: read its comment there and
the English beside it (`lib/engine/lang/en/`). Extend `WordingBase` (`base.dart`): it
gives you `square`, `caseTitle`, `personName`, `lessonEntry`, `lessonSquareWord` and the
small tools, and asks you for `squareName(col, row)` and `titleFrom(adjective, noun)`.
The analyser lists every member still missing as soon as your class no longer extends
`WordingTodo`.

**The language**

- `language`: Which language this is.
- `ready`: True when the language is complete and may be offered in the menu.

**Names**

- `knows(...)`: True when this language has its own entry for [key].
- `name(...)`: [key] as it stands alone: on the area's tab, on a grid's tile, in a list.
- `forms(...)`: Every form of [key] this language's sentences use, each under a short label ("a": "a chair"; "in": "in the Kitchen").
- `personName(...)`: The name of [person] as shown.
- `caseTitle(...)`: The title of a case.
- `square(...)`: The name of a square as a player reads it, by its column and its row, both numbers, as they would stand inside a sentence: English "column 2, row 3", and with two grids "column 2, row 3 (Upstairs)" with the grid in this language.

**Statements and the lines of a case**

- `clue(...)`: The sentence of [clue] in case [c], told in [mode]; [about] tells it about that find whatever the case's turn is.
- `rules(...)`: The case rules that go beyond the base rules, as plain sentences: the screen sets each behind a lightbulb, so no word like "Rule:" goes before it (owner, 2026-12-05, problem 86; APP-UX-027).
- `silentLine(...)`: The line on the card of the silent piece (`victimLine` until 2026-12-02, kept as an alias for now).
- `solvedLine(...)`: The line shown when the case is solved; [pos] is the answer.
- `pieceTitle(...)`: The name on the card of person [p]: the thing's own for a thing.
- `traitsNote(...)`: What follows the name on a card for someone who wears [traits]: " (hat, glasses)".
- `howToPlay(...)`: The game in three steps, for the "How to play" sheet of the books.

**Hints**

- `step(...)`: One sentence saying what a solver step shows.
- `hintTaken(...)`: The step of a hint's walk that takes away the squares in the rows and columns of the people already placed: "**Bea** was not in a row or column that is already taken." [person] is whose marks are on the grid.
- `hintOneLeft(...)`: Said with the step that leaves one mark, which turns green: "One square is left for **Cora**.".
- `hintOnlyLeft(...)`: The last step of a walk the solver's steps did not finish (rare: one walk of the shipped packs, `docs/features/Hints.md`): "Only this square is left for **Cora**.".
- `hintWrongStatement(...)`: Why [person] is on a wrong square: statement [clue] of theirs (an index into the case's clues) is not true there.
- `hintWrongClash(...)`: Why [person] is on a wrong square: [other], who is placed right, is in the same row or column, or touches them in a no-touch case.
- `wrongSquare(...)`: The line on the card of a piece on a wrong square: "Wrong square: " and the first reason a hint would give, the square as the subject ("Wrong square: this square is not in row 3."; APP-GAM-015, 2026-12-03).
- `hintRuledOut(...)`: A wrong placement that breaks none of the person's statements and clashes with nobody: "This square does not fit: other statements rule it out." (2026-12-11, TODO 130).
- `hintTakeOff(...)`: What ends every hint about a wrong placement: "Take **Cora** off this square and place her elsewhere.".
- `hintStepOf(...)`: "Step 2 of 5" in the bar of a hint.
- `hintLastButton`: The button in the bar of a long hint that goes straight to its last step: "Last step".
- `hintPreviousButton`: The button in the bar of a hint that goes back one step: "Previous" (2026-12-01, problem 27).

**The glossary**

- `termTitle(...)`: The word of term [id] as a heading: "Beside".
- `termText(...)`: The explanation of term [id] in the story of [mode], with `**`.
- `glossaryLabel`
- `objectsHeading`
- `objectSits`
- `objectBlocks(...)`: The one sentence of the card of an object that blocks, its size in it.
- `objectCovers(...)`: What the card of an object that covers more than one square and that somebody can be on says.

**The lessons**

- `lessonString(...)`: A lesson's words in this language: a step's title or text, a lesson's "teaches" line or its title.
- `lessonWord(...)`: What a placeholder of a lesson step stands for: `{V}`, `{TheV}`, `{culprit}`, `{one}`, `{ones}`, `{Ones}`, a person's letter (`{A}`), each optionally with a form this language defines (`{V:acc}`, `{A:gen}`); and `{sq:D3}`, a square of the lesson's case, where [form] is the square's key in the lesson's data ("D3", or "2:C2" on the second grid; `lessonSquare` reads it) and the answer is its name as [square] says it.
- `lessonSources`: The English lines this language has its own text for: the keys of its lesson table.

**For the checks**

- `sameAsEnglish`: What this language says exactly as English does, on purpose: "Menu" in French, a place name that is not translated.
- `sortKey(...)`: What a list in this language is sorted by (the glossary's objects); see "What changed after the six translations".

**Screens**

- `appTitle`
- `christmasTitleBar`
- `lessonsLabel`
- `tierLabel(...)`
- `modeLabel(...)`
- `packLine(...)`: The line under a case in the list: "Home  ·  5x5  ·  5 people".
- `solvedMark`: What a screen reader says for the tick of a solved case in the list.
- `menuLabel`
- `headsLabel`
- `lettersLabel`
- `languageLabel`
- `gridNumbersLabel`: The checked menu entry that shows or hides the numbers round the grid.
- `soundLabel`: The checked menu entry that turns the sound effects on and off.
- `vibrationLabel`: The checked menu entry next to Sound that turns the buzz on taps and placements on and off: "Vibration" (2026-12-03, APP-UX-018).
- `licensesLabel`: The menu entry that opens the page of licences.
- `randomLabel`
- `randomMaking`
- `randomMakingLong`
- `randomCancel`
- `randomAnother`: The button on the solved card of a case made on request that makes another of the same level and story (GEN-037).
- `noticeBlocked`
- `noticeMisfit`
- `noticeSolved`
- `noticeNoRandomCase`
- `noticeMisplaced`
- `noticeFitsButWrong`
- `hintButton`: The buttons and marks of the case screen.
- `restartButton`
- `undoButton`: The undo arrow of the case bar (owner, 2026-12-02).
- `closeButton`
- `zoomResetButton`: The button that brings all of a zoomed grid back into view (in the case's bar since the night of 2026-12-01).
- `moreButton`
- `fitsMark`
- `doesNotFitMark`
- `caseSolved`
- `nextCase`
- `nextLesson`
- `backToList`
- `walkNext`: The buttons of a lesson's walkthrough, a strip under the top bar (2026-12-03).
- `walkDone`
- `walkYourMove`: Next while the step waits for a move, greyed (owner, 2026-12-03: "Acum tu").
- `walkStart`: The full-width button under a lesson whose walkthrough is closed (2026-12-03).
- `walkResume`: The same, when it was closed after its first step; it reopens there.
- `lessonLeaveAsk`: What Back asks in a lesson (owner, 2026-12-02): "Leave the lesson? You
  will start it again from the beginning.", a title over two buttons.
- `lessonLeave`: "Leave", the button that leaves.
- `lessonStay`: "Stay", the button that stays.
- `lastLessonLine`: "That was the last lesson.", on the solved card of the last lesson
  (2026-12-03, tutorial audit B7).
- `backToCases`: "Back to the cases", the button under that line.
- `replayLesson`: "Replay the lesson", the lesson button once the lesson is finished (it
  clears the board; audit A7).

New in the fifth round: `soundLabel` ("Sound", a checked menu entry; keep it short) and
`hintLastButton` ("Last step", a small button in the bar of a hint).

### The sentences of a hint and what they ask of your grammar

All are built from the case, the person and the story, so your code can make them
agree; none is a table of strings.

- `hintOneLeft`, `hintOnlyLeft` name the piece: a person ("**Cora**"), a
  cat, or a thing with its article ("the **wallet**", "the **star**"). English has
  `piece(c, p, mode)` for it; yours needs the same with the case your preposition asks
  for ("for Cora", "pour Cora", "dla Cory").
- `hintTakeOff`: "Take **Cora** off this square and place **her** elsewhere." The
  pronoun follows the piece: her, him, and **it** for a thing (a wallet, a star); in a
  language with grammatical gender it follows the noun of the thing, and a cat is a cat
  of its own sex. `c.people[person].gender` and `findOf(c, mode)` give you both.
- `hintWrongStatement(c, person, clue, mode)`: who said it, the statement as `clue`
  says it (the same sentence the card shows), and "This square does not fit that
  statement." English reuses `because(...)`; keep the quoted statement word for word.
- `hintWrongClash(c, person, other, clash, mode)`: three sentences, one per
  `Clash.row`, `Clash.column`, `Clash.touch`; `other` stands first ("**Ben** is
  already in this row, so **Cora** cannot be."). Either of the two can be the silent
  piece, so both go through your `piece`.
- `hintTaken` is one fixed sentence; it is given the person in case your language wants
  to name them.
- `hintStepOf(number, of)`: "Step 2 of 5". Numbers up to about 35.
- `step(...)` for `Technique.single` names a square inside a sentence: "**Ben** is on
  **column 2, row 3**, so **row 3** and **column 2** are taken." It calls your
  `square`, so `squareName` must read well after "is on".
- `objectCovers(squares, {most, sit})`: "It covers 2 squares." / "It covers 2 or 3
  squares.", and the second sentence only when `sit` is true. Plural forms of "square"
  for 2 and 3 are all it needs. The card shows it only for an object somebody can be on.
- `objectBlocks(object, {squares, most})` (2026-12-04, owner, problem 76: "should write
  there "occupies both" in case of two, no need to write twice"): ONE sentence with the
  size in it: 1 "It fills its square: nobody can be there.", 2 "It fills both its
  squares: ...", 3 "It fills all 3 of its squares: ...", two sizes "It fills all its
  squares (2 or 3): ...". Say "both" the way your language says it.

### Trying the commands on a stub (done for `fr`, 2026-12-01)

Tried on 2026-12-01 while `fr` was still a stub (it is written now; the same holds for
any new language): `RUBY_LANG=fr flutter test test/lang` ran while `fr` was a
`WordingTodo`; the English tests passed and every `[fr]` test failed with the first
member it asked for, for instance `fr statement / in an area / she, two grids; detective, a victim:
UnimplementedError: fr is not written yet: Symbol("clue")`. That is the expected start.
The pictures command (`RUBY_SHOTS=output/shots RUBY_LANG=fr flutter test
test/screens/language_shots_test.dart`) needs the screens to be sayable: run it when
the tests of your language pass.
