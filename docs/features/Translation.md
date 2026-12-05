# Translation

**Status (2026-12-01, night): all eight languages are on the menu. English (UK) is the
source and English (US) its list of differences; French, Polish, Portuguese (Brazil),
Portuguese (Portugal), Romanian and Spanish are drafts written by translator agents the
same evening. None of the six has been read by a native speaker: they are unreviewed
drafts, and APP-L10N-003 is Partial until they are. The review files are written (below).
They stay on the menu as drafts while the owner tests (owner's ruling of 2026-12-01,
"Keep them on the menu"); before any release only the reviewed languages remain
(APP-L10N-002). The books are English only.**

(Until the evening of 2026-12-01 the six were stubs, off the menu; `docs/History.md`.)

How a language is added, step by step: [../process/AddingALanguage.md](../process/AddingALanguage.md).

## What the owner decided (2026-12-01)

Eight languages, chosen in the game, in this order in the list:

| Language | Code | State |
|---|---|---|
| English (UK) | en-GB | built: the language the game is written in |
| English (US) | en-US | built: British English with a list of differences |
| French | fr | agent draft, offered, not reviewed |
| Polish | pl | agent draft, offered, not reviewed |
| Portuguese (Brazil) | pt-BR | agent draft, offered, not reviewed |
| Portuguese (Portugal) | pt-PT | agent draft (the Brazilian text with its own words), offered, not reviewed |
| Romanian | ro | agent draft, offered, not reviewed |
| Spanish | es | agent draft, offered, not reviewed |

- **A "Language" entry in the three-dots menu, with flags**, on the case list, in a case
  and in a lesson. Built: `lib/screens/app_menu.dart`, `showLanguages`.
- **Everything is translated:** menus and buttons, statements, hints, the glossary, the
  lessons and their steps, the names of places, areas and objects, and the case titles.
  People's names are not (next section).
- **No screen mixes two languages** (APP-L10N-002). Checked by a test that walks the app
  (`test/lang/walk_test.dart`).
- **The agent writes the drafts**, and for each language a review prompt in
  `output/translation/`, which the owner gives to a second reader. *Why a second reader
  (2026-11-27):* a translation is not shipped on the word of the one who wrote it.
- **German left the plan** on 2026-12-01 (`docs/History.md`).
- **Unreviewed languages stay on the menu, as drafts, until the release** (owner's
  ruling of 2026-12-01, by multiple choice: "Keep them on the menu"). *Why:* the owner
  tests the game in them, and the people who review a language need to see it in the
  game; nobody else sees a build before the release. Before any release, a language
  that no fluent reader has reviewed comes off the menu (its `ready` set to false) or
  is reviewed (APP-L10N-002, TODO 142).

## Why translation is not a table of strings

The sentences of the game are built by code: "He was beside a table" is a frame, a
pronoun, an object and its article. Another language needs its own frames and, per
object and per area, the forms its grammar asks for:

- **Polish** declines nouns in seven cases: "beside a table", "on a table" and "a table
  in her row" need three forms of every object, the past tense follows the speaker's
  gender ("był", "była"), and a number takes one of three plural forms (1, 2 to 4, 5 and
  more).
- **French, Spanish, Portuguese and Romanian** need a gender per object and per area,
  and contractions of the preposition with the article ("au", "du", "del", "no", "na").
  Romanian puts the article at the end of the noun.
- **Prepositions depend on the place:** "in the Kitchen" but "on the Deck" and "at the
  Bar". English itself says "in the Path" (TODO 66); a language that cares keeps a
  preposition per area in its table.

So a language is **code**, not a file of strings: one class that is handed the clue, the
case and the story, and answers with a finished sentence.

**Every fixed word keeps one meaning** (`docs/GameRules.md`, section 4), in every
language. *Why:* a player solves a case by knowing exactly which squares a sentence
allows; "beside" read as "near" gives a case two answers. The meaning is not the
wording's to change: `Clue.holds` decides what is true, in every language alike.

## The layer (built 2026-12-01)

Everything is in `lib/engine/lang/` (pure Dart, part of the engine):

| File | What it is |
|---|---|
| `language.dart` | `enum Language`: the eight, each with its code, its English name (the order of the list), its own name (what the menu shows) and its flag. `Language.forLocale` maps a phone's language to the nearest. |
| `words.dart` | `abstract class Wording`: **one member for every thing the game says.** `NameKind`: the kinds of name. |
| `base.dart` | `WordingBase`: what no language has to translate (joining a list, a square's label, cutting a title into adjective and noun, looking a lesson line up). |
| `marks.dart` | The marks in a sentence: `**bold**` and `[[term|words]]` links. |
| `lang.dart` | The list of all eight wordings, `availableLanguages`, and the wording in use: `words`, `setLanguage`. |
| `catalogue.dart` | **The one list of everything a wording must be able to say** (next section). |
| `todo.dart` | `WordingTodo`: what a new language is until it is written (never offered). No language uses it since the evening of 2026-12-01; it waits for the next one. |
| `en/` | English: `en_gb.dart` and its mixins (statements, story and hints, screens, glossary), and `en_us.dart`. |
| `fr/`, `pl/`, `pt/`, `ro/`, `es/` | One folder per language, each a full agent draft (statements, story, screens, glossary, lessons, names); `pt/` holds both Portuguese wordings (`pt_br.dart`, `pt_pt.dart`). |

`lib/engine/wording.dart` keeps the functions the rest of the code always called
(`describeClue`, `describeSolved`, `tierLabel` ...). Each now hands the question to
`words`. *Why kept:* some fifty test files and every screen call them; they did not have
to change.

### What a wording says

The members of `Wording`, by group:

- **names:** `knows`, `name`, `forms` (every form of a name, for the review),
  `personName`, `caseTitle`, `square`;
- **a case:** `clue` (a statement), `rules` (plain sentences, shown behind a lightbulb; `ruleLine`, which put "Rule: " before each, was removed on 2026-12-05, owner, problem 86, APP-UX-027), `silentLine` (`victimLine` until 2026-12-02), `solvedLine`,
  `pieceTitle`, `traitsNote`, `howToPlay` (the books);
- **hints** (the walk on the grid, 2026-12-01): `step`, `hintTaken`, `hintOneLeft`,
  `hintOnlyLeft`, `hintWrongStatement`, `hintWrongClash`, `hintNotAmong`, `hintTakeOff`,
  `hintStepOf`, `hintLastButton`, `hintPreviousButton`, `wrongSquare` (the line of a piece
  on a wrong square, 2026-12-02);
- **the glossary:** `termTitle`, `termText`, `glossaryLabel`, the words of an object's
  card;
- **the lessons:** `lessonString` (a line of a lesson), `lessonWord` (what a placeholder
  stands for), `lessonSources`;
- **the screens:** every label, button, tooltip and notice, one getter each;
- **for the checks:** `language`, `ready`, `sameAsEnglish`.

A wording is given **structure, never English**: `clue(CaseDef, Clue, Mode, Find?)` is
written per language from the clue object itself, as English does in
`en/en_statements.dart`. *Why:* gender agreement, cases, contractions and word order
cannot be put on top of an English sentence.

### One language at a time: the active wording

`words` (in `lang.dart`) is one value for the whole engine, set by `setLanguage`.
*Why a global and not a parameter (2026-12-01):* one language at a time is a property of
the whole app; passing a wording through every sentence function would touch every
signature and every caller for no gain. `Progress.setLanguage` sets it together with the
notifier the screens listen to; `Progress.init` puts it back (to English (UK) in a test),
in the same place a test resets everything else.

### Names

A pack stores names in English: "Kitchen", "long table", "The Curious Armchair". Those
strings are **keys**, and stay (the case text format did not change; no pack was made
again). Each language says a key its own way:

- `name(kind, key)` gives the name as it stands alone: on an area's tab on the grid, on
  an object's tile, in the list. `NameKind` is object, area, place, grid, trait, find,
  lost, opening, titleNoun, titleAdjective.
- Inside a sentence a language uses whatever forms it keeps in its own tables. **Each
  language defines its own noun type** in its own folder. *Why not one shared `Noun`
  class:* Polish needs seven cases, Romanian a suffixed article, French a gender and an
  elision; a shared class would have to grow with every language, and six translators
  would edit one file. `forms(kind, key)` hands every form back under a label, so the
  review prompt and the tests can read them without knowing the type.
- English (UK) is the key itself. English (US) is a table of differences.

**People's names are not translated.** A token on the grid shows the first letter of the
name (Anna is A; the silent piece's letter is V, GEN-030; the Christmas cast is S, M, T,
J, F, G, P, N, D, C, B, V). `personName` is the hook; a language may only change a name whose first
letter stays, with one exception: Santa and Mrs Claus have their local names in every
language since 2026-12-03 and keep S and M on the disc (see below). English (US) uses it
for "Mrs. Claus".

### Case titles

No screen shows a case's title since 2026-12-05 (owner: "please remove the level titles,
they are nonsense anyway"; APP-UX-025): the case list shows the number and the find, the
case bar "Case 12 · Easy" (`caseLine`). The titles stay in the packs and the wording,
and the review prompts still list them; a lesson's title is still shown. A pack holds "The Curious Armchair": "The", one adjective, a noun. `caseTitle` cuts it
(`WordingBase.titleParts`) and builds the title from the language's own words
(`titleFrom`), falling back to the stored title when a part is unknown. The adjectives
are in `lib/data/title_words.dart` (moved out of the generator on 2026-12-01, order
unchanged, so that the tables can be checked against them); the nouns are each
setting's `titles`; a Christmas title's noun is the lost thing ("Candy Cane"). A
lesson's hand-written title is a lesson line.

### Marks and glossary links

A sentence carries `**bold**` marks, and, in a statement, links written **by the wording
itself**:

    She was [[beside|beside]] a **[[obj:block:table|table]]**.

`[[id|words]]`: `id` is a glossary term or `obj:sit:<name>` / `obj:block:<name>` with the
English name of the object. A link is drawn bold. `stripLinks` gives the plain sentence
(`describeClue` returns that), `spansOf` the pieces for the screen (`linkedClue`).
`termsOfClue(clue)` is still the authority on **which** terms a statement uses; a test
proves every statement of every language links exactly those. Until 2026-12-01 the links
were found afterwards by English regular expressions (`docs/History.md`).

### Lessons

The English lines stay where they were (`tool/write_lessons.py` writes
`lib/lessons/lessons.dart`). A language keeps a table **keyed by the English line
itself**, placeholders included; `lessonText` asks the wording for the line, then fills
the placeholders. *Why the English line is the key:* when a line changes in English its
translation no longer matches and a test fails, so a stale translation cannot ship; and
a line said thirteen times ("The last square") is translated once. A line that must
read differently in one lesson gets a second entry `lesson-03|<line>`.

A placeholder can take a form: `{V:acc}`, `{A:gen}`. What the forms are called is each
language's own business (`lessonWord`). English ignores them.

## The list of everything (`catalogue.dart`)

`catalogue()` returns every thing a wording must be able to say, as `Saying`s: every
clue type with every square test, plain and denied, said by a woman and by a man, with
one, a few and five; with somebody and with a thing in the silent place; for the
detective, the cats and Christmas; on one grid and on two. Then the card of the silent
one, the solved line and the hint lines for each of the thirty things a case can be
about, every hint technique, the case rules, every word of the screens, the glossary and
the lesson placeholders. 3,203 entries, of which 2,835 are statements of 76 kinds
(counted 2026-12-01).

`kindOf(clue)` and `formOf(case, clue)` label any clue the same way, so real sentences
of each kind can be found in the shipped cases.

It is used by the tests (every language says every entry), by the review prompt, and by
a translator to know when they are done.

## What checks a language (`test/lang/`)

Written once, run for every language on the menu and for the one `RUBY_LANG` names:

| Test | What it proves |
|---|---|
| `languages_test.dart` | Every entry of the catalogue is said: nothing throws, no placeholder, no `null`, no open mark; a statement links exactly its terms. The same for every statement, card, rule, title and name of every shipped case and lesson in every story, and no English name is left in a sentence. The hints of a sample of cases. An entry for every name (`nameKeys()`). Every lesson line translated, none stale, every step whole in every story. No two titles of a pack alike, no two title words alike. Every glossary term. |
| `walk_test.dart` | The app is walked (lists, menu, languages, glossary, a lesson, cases, hints, cards, Christmas) in a marked language: every text on screen carries the mark, so none is written in a screen. Then in each real language: no text reads as in English. The Language menu. |
| `layer_test.dart` | The marks, the list of languages, the setting, English (US), the catalogue. |

Not checked by a machine, because no machine can: that a sentence is good French. That
is the review.

## The review prompts

**The prompts with context (owner, 2026-12-04; for an AI chatbot first, a native
reader later).** `dart run tool/write_review.dart prompts` writes
`output/prompts/all_translation_review_prompts/`:

- `00_context.md`, the primer, pasted first into a new chat with the English pictures
  `images/01_main_page.png` ... `09_solved_card.png`: the game (three modes, the grid,
  statements, hints, glossary, lessons), the audience and tone (cosy, a child of ten),
  the rules (one meaning per word; keep `**bold**`, `[[id|word]]` and `{placeholders}`;
  never exceed a string's limit), the one answer table (`| Key or English source |
  Current | Corrected | Why |`, a verdict, terminology changes) and "I will now send one
  language at a time".
- `<code>.md` for en-US, fr, es, pl, pt-BR, pt-PT, ro (English (UK) is the source and has
  none; en-US and pt-PT list only what differs from en-GB and pt-BR, pt-PT with the
  Brazilian text beside it): a four-line reminder naming its pictures
  `images/<code>/01_main_page.png` ... `04_menu.png`, then the translator's terminology,
  the words of the screens, the names (place by place for the areas, the Christmas cast,
  case titles), one statement of each kind, the forms most worth a native eye, the lines
  of a case, the hints, the glossary, every lesson line and what the brackets become.
- `README.md`, the order of use and the files to attach to each message.

Every string comes with **where it is shown** (screen > spot: "Case screen > hint strip
under the top bar > text of a hint step", "Main page > a door: its label"), **its limit**
at 360 dp, the narrowest phone ("about 16 characters (one line, drawn smaller beyond)",
or "wraps freely"), its English, its current text and a **real example** as a player
sees it: a statement or a line of a case said about a shipped case, a lesson line with
its brackets filled. A table whose rows share their place says it once above the table.
*Why:* a reviewer cannot judge a word without knowing whether it is a button, a tab or a
sentence, nor shorten one without its room (owner, 2026-12-04: "the translated strings
in the given application context"; multiple choice: a chatbot first, one file per
language and an index, screen, limit and real examples for every string; then a primer
with rendered pictures, and pictures per language).

The context is data, not written in the tool: `lib/engine/lang/where_seen.dart` (pure
Dart) gives a `Where` (screen, spot, limit) to every entry of the catalogue
(`whereOf`), every word of the screens (`screenWordWhere`, by getter), every kind of
name (`nameWhere`), case titles and lesson lines; `test/lang/where_seen_test.dart` fails
on an entry without one. The limits were read off the layouts of `lib/screens` and
`lib/widgets` on 2026-12-04 (door label 30 px on one line, seven scrolling tabs, the
hint strip's row at 320 dp, full-width buttons, the area tab that squeezes then cuts),
not measured by a machine. A `Saying` that names only people and the case's thing
carries `on` and `wants`: the same words about a real case, which
`lib/services/review_prompts.dart` takes from the packs. The pictures are rendered by
the test suite from the build, at 360 x 780 dp at 3x in the game's fonts and art:
`RUBY_REVIEW_SHOTS=output/prompts/all_translation_review_prompts/images flutter test
test/screens/review_shots_test.dart` (writes nothing without the variable). A language
file is 200 to 270 KB, about 52k to 68k tokens: pasted whole into Claude or attached in
ChatGPT. The earlier prompts below stay and still work.

**The earlier prompts (2026-12-01).**
`dart run tool/write_review.dart <code>` writes `output/translation/review_<code>.md`
and `review_<code>_forms.md`; `all` writes them for every language on the menu and an
index `review_all.md`. A prompt is a complete instruction for a native reader who knows
nothing of the project: the game, the tone (cosy, simple, a child of ten), the rule of
one meaning per word, what must not change; then every fixed string beside its English,
every name with all its forms, three real sentences of every kind of statement, the hint
and case lines, the glossary and every lesson step; and how to send corrections back.
The "forms" file lists every grammatical shape from the catalogue.

For English (US) the file is the list of its differences from English (UK). European
Portuguese gets the same view against Brazilian Portuguese besides its own prompt,
`review_pt-PT_differences.md` (2026-12-01: its reviewer reads first what differs; the
statements are compared too, since their frames differ).

**Every prompt opens with "Forms most worth a native eye"** (2026-12-01,
`worthANativeEye`): a few lines of each kind where an agent's translation is most often
wrong, chosen by the program from the catalogue: counts of nought, a thing counted as
one of those who speak, the cats' and the Christmas words for those counted, a denied
statement about everyone, the rule against touching, names in another case than the
nominative (Polish, Romanian), and the room names said differently from place to place.

Written on the night of 2026-12-01 for all eight: `review_<code>.md` and
`review_<code>_forms.md` for en-GB, fr, es, pt-BR, pt-PT, ro and pl,
`review_pt-PT_differences.md`, `review_en-US.md`, and the index `review_all.md`.
`output/` is not in git.

**The first answer, en-US (AI review, 2026-12-04), and the owner's rulings on it:**

- Lesson 2, "The red cross": "It is in the Sea" read as the person; now "That square is in
  the Sea" in English, and in Spanish, French and Romanian, which had the same ambiguity
  (Polish and Portuguese already said "that square"). Owner: "That square is...".
- The long-object card keeps the owner's wording of 2026-12-01 (the reviewer proposed a
  shorter one). Owner: "Keep the current wording".
- Lesson 2's subtitle keeps its 57 characters: the line under a lesson title takes two
  lines, so its review limit is about 60, not the guessed 40. Owner: "Keep, fix the
  limit".
- Not changed, by design, and now said in the primer's rule 5 so that no reviewer flags
  them again: "next to" (the no-touching rule, diagonals included) differs from
  "beside"; a cat thing is "hidden" or "lost", each its own; the flags are empty boxes
  only in the test renders, which have no emoji font.

## Who is counted, in each story (owner, 2026-12-01)

The cats are counted as cat(s), male(s) and female(s), the Christmas cast as friend(s),
boy(s) and girl(s), in every language, English included (the one English copy change of
that evening, approved by the owner); the detective's story keeps person, man and woman.
With the cats, where the hidden mouse is counted among "anyone", a statement names it,
as every other story names its thing (owner, 2026-12-03: "Cat cards say it"): "Counting
the mouse, exactly 2 were in the Kitchen." The mouse and the kitten are "the mouse" and
"the kitten" in every sentence and on their card, never the silent piece's name (tutorial
audit B1). Until that day a statement left out the noun ("Exactly 2 were in the
Kitchen."; Portuguese and Romanian "animal", French "animal/animaux", Polish
"zwierzak"), and lessons 8 and 9 quoted a "Counting the mouse" no cat card said. A
statement about a look or a sex never counts the mouse (GEN-059) and calls the cats
cats. Each language's words for
a man, a woman and a person, and for a cat, are listed in
`test/lang/story_words_test.dart`, which reads every shipped statement, rule, card,
lesson line and glossary text of the two stories. Polish says "pan/pani" and "postać"
at Christmas instead of boy/girl and friend: accepted by the owner's ruling of
2026-12-01 ("Accept"; the translator's reasons are in `pl_statements.dart`: "chłopiec/
dziewczynka" reads as children, and Santa and Mrs Claus are not); its cats are
"samiec/samica". The per-mode words are in `docs/features/Modes.md`.

## The names of the Christmas cast (owner, 2026-12-03: Santa and Mrs Claus local)

**Ruling of 2026-12-03** (multiple choice, "Local in every language", overriding the
ruling below): Santa and Mrs Claus are said in each language's own words, option (b):
fr Père Noël / Mère Noël; es Papá Noel / Mamá Noel; pt-BR Papai Noel / Mamãe Noel; pt-PT
Pai Natal / Mãe Natal; ro Moș Crăciun / Mama Crăciun; pl Mikołaj / Pani Mikołajowa;
en-GB Santa / Mrs Claus, en-US Santa / Mrs. Claus. The discs keep S and M. *Why:* in
Brazil "Santa" reads as "a female saint", and French, Spanish and Portuguese children
know their own names (tutorial audit D1). Each language does it in `personName`; the
stored name, the head file and the letter (`person.id`) stay. `languages_test.dart`
excepts the two from "the letter is the first letter of the name". The rest of the cast
keeps its English names.

**Ruling of 2026-12-01** (multiple choice, "Keep English names (for now)"; superseded
for Santa and Mrs Claus on 2026-12-03): every
language keeps "Santa", "Mrs Claus" and the rest of the cast in English, option (a)
below, as built. *Why:* it costs nothing and keeps the letter on the grid the first
letter of the name; the choice is to be revisited after the native review (TODO 142),
when a native reader can say how foreign the English names feel. The options stay
here for that day.

Players know Santa as Père Noël (fr), Papá Noel (es), Papai Noel (pt-BR), Pai Natal
(pt-PT), Moș Crăciun (ro) and Mikołaj (pl), and Mrs Claus as Mère Noël, Mamá Noel,
Crăciunița, Pani Mikołajowa. The game keeps "Santa" and "Mrs Claus" because the letter
on the grid is the first letter of the name and the cast's letters are unique (S M T J F
G P N D C B V). What the code does (checked 2026-12-01): the letter on a disc and on the
marks of a hint is always `person.id` (`pieceLetter` in `lib/widgets/art.dart`, or "?"),
never taken from the name; no TEXT shows a letter (a lesson's `{A}` is the name). The
options:

- **(a) Keep the English names (today; the owner's choice of 2026-12-01, for now).** Costs nothing. Reads foreign to a child in
  each language.
- **(b) Translate the shown name, keep the letter.** `personName` already exists: the
  card says "Moș Crăciun", the disc "S". Costs: a table per language; the test that a
  name's first letter is the letter on the grid (`languages_test.dart`) gets an
  exception for the Christmas cast; a player sees "S" on the disc of "Moș Crăciun" and
  "M" on "Crăciunița": the letter no longer helps to find a card. Cheap in code,
  confusing in play.
- **(c) Per-language letters.** The letter follows the translated name: a new
  `Wording.personLetter(person)` drawn by `pieceLetter`, the marks of a hint and the
  books, and a test that the letters of every case are unique in every language. French
  collides at once (P for Père Noël and Pebble; M for Mère Noël and Mrs Claus are the
  same person, fine), so some cast members would need other names in that language.
  Costs: a member and its tests, per-language checks of all twelve letters, and the
  books printed per language. The case text, the solutions and saved progress keep the
  English id and do not change.

The brief of 2026-11-27 (`translation_review_prompt.md`, with first drafts in French,
German, Spanish and Romanian) is superseded; its drafts can be read by the translators,
its German column is no longer needed.

## Open

- The native review of the six drafts (TODO 142, with TODO 105); after it, the names of
  the rest of the Christmas cast (Santa and Mrs Claus are local since 2026-12-03).
- Romanian and Polish "Incorrectly placed." without agreement (TODO 146). (Polish
  "pan/pani" and "postać" at Christmas: accepted by the owner on 2026-12-01.)
- **The owner's to decide** (TODO 119): the names in the list (each language's own
  name, as built, or the English names the ruling used); the American words of
  `en_us.dart`. (Settled 2026-12-01: the unreviewed languages stay on the menu as
  drafts until the release; only reviewed languages go into a release.)
- English copy found while moving it, unchanged (TODO 106).
- The flags are emoji: drawn on Android and iOS; on the web under Windows a browser may
  show two letters in place of a flag.
- Text drawn on the grid (area tabs, object tiles) goes through `words.name`, but no
  test reads a canvas: a translator looks at the pictures.
- The books in each language (docs/features/Books.md): not planned yet.

## Rulings of 2026-12-03 every language carries

The English source changed on 2026-12-03 (GEN-041 as amended; tutorial audit B and the
problems of that day); every language says the same:

- The lesson lines of audit B (the list is in `output/round_1203/words/lesson_line_changes.md`
  of that round), and each reader's own fixes (audit C, drafts).
- "Wrong square: this square is not in row 3.": the square is the subject, in the
  present (audit B6). English builds it with `phrase(..., now: true)`.
- The solved line names the area before the find: "Cora was the only cat in the Hall with
  the mouse. Cora found it." (audit B1; since 2026-12-05 one sentence, see below). Romanian
  says one sentence: "Frosty a găsit cadoul în sala de colinde." (owner, problem 48).
- "He had a rug in his column, but was not on it." for an object one can be on (problem
  54): the sentence says what `Clue.holds` tests (GEN-047).
- The plant is a "potted plant" ("plantă de ghiveci", "plante en pot", "planta en
  maceta", "planta em vaso", "roślina doniczkowa"; problem 49).
- English says "on" for an area one is on ("on the Terrace", `enOnAreas`; audit B8).
- Romanian: "mai sus / mai jos / mai la stânga / mai la dreapta decât X", without "pe un
  rând" (problem 59).
- Later that day (owner, by multiple choice): the end-card shape is approved in every
  mode; Spanish "Arena" became "Playa"; French "Hall" became "Entrée" (the e-sports
  arena's "Entrance" then "Sas d'entrée") and Portuguese "Hall" "Entrada", apart from the
  Lobby; the cats' sexes are said softly, tom / she-cat style: kocur/kotka, gato
  macho/gata, motan/pisică, matou/chatte, gato macho/gata (Romanian, owner: "Pisici
  plural is acceptable to sometimes mean any cat": "exact 1 pisică cu pălărie" stays).
  English keeps "male/female" (owner).
- Three new words of the screens: `lastLessonLine` "That was the last lesson.",
  `backToCases` "Back to the cases", `replayLesson` "Replay the lesson" (audit B7, A7).

## Rulings of 2026-12-04 every language carries (problems 73 to 80, the Cats words, the Spanish review)

- **No two object names one could take for the other** (GEN-069; owner, problems 73
  and 77: "I think bookshelf and bookcase are ambiguous. Maybe use "small bookshelf" and
  "wide bookcase" or similar"; in Romanian the rose bush was "trandafir" and the plain
  bush "tufiș", and "the cat was beside a bush" was read as the rose bush). Ruling by
  multiple choice, "Rename, all languages". The kinds keep their ids; only the names
  change:

  | Key | en | ro (owner) | es | fr | pl | pt-BR, pt-PT |
  |---|---|---|---|---|---|---|
  | bookshelf | small bookshelf | raft mic de cărți | estantería pequeña | petite bibliothèque | mała półka na książki | estante pequena |
  | bookcase | wide bookcase | dulap lat cu cărți | estantería ancha | bibliothèque large | szeroka biblioteczka | estante larga |
  | bush | berry bush | tufiș cu boabe | arbusto de bayas | buisson à baies | krzak z jagodami | arbusto de bagas |
  | rose bush | rose bush | tufă de trandafiri | rosal | rosier | krzew róży | roseira |

  The plain bush is drawn with red berries. All but English and Romanian are agent
  drafts (TODO 142). *Why:* a statement means one kind (`Clue.holds` tests the kind), so
  a name that also reads as another kind gives the player two answers.
  `test/lang/object_names_test.dart` reads every pair of kinds of every place in every
  language, word by word ("estante" is not inside "estantería"; "raft" is inside "raft
  mic de cărți").
- **Other alike pairs, waiting for the owner** (found by that test on 2026-12-04, not
  renamed; `waitingForTheOwner` in the test). Most are one thing in two sizes or shapes,
  in every language: table / long table, dining table, pool table, work table; sofa /
  long sofa, corner sofa; bench / long bench, corner bench; counter / bar counter,
  corner counter (and service counter, reception desk where they share a word); desk /
  corner desk; rug / long rug; tree / fallen tree, cat tree (and apple tree, pine tree in
  English); rock / big rock; seat / driver's seat, seat with a table. Others, not sizes:
  English bed / cat bed, flower bed; log / log pile; rock / rock pool; table / seat with
  a table. Romanian **shelf "raft" / bookshelf "raft mic de cărți"** (the owner's new
  name holds the shelf's), basket "coș" / bin "coș de gunoi", crate "ladă" / feed bin
  "ladă cu nutreț", fence "gard" / hedge "gard viu", sleigh "sanie" / toboggan "sanie de
  lemn". Spanish bed / cat bed, cardboard box "caja de cartón" / crate "caja", bench
  "banco" / snow bank, window seat, sledge "trineo pequeño" / sleigh "trineo" /
  toboggan "trineo de madera", beach grass / dune. French basket "panier" / cat bed
  "panier pour chat", sledge "luge" / toboggan "luge en bois". Polish bin "kosz" / ball
  basket "kosz na piłki", crate "skrzynia" / feed bin "skrzynia z paszą", swing
  "huśtawka" / seesaw "huśtawka wagowa", table "stół" / tool bench, workbench.
  Portuguese bench "banco" / snow bank, window seat; fence "cerca" / hedge "cerca viva";
  towel "toalha" / picnic blanket; vase "vaso" / potted plant "planta em vaso" (pt-BR);
  pt-PT crate "caixote" / bin "caixote do lixo"; beach grass / dune.
- **The card of a long object that blocks says one sentence** (owner, problem 76:
  "should write there "occupies both" in case of two, no need to write twice"): "It
  fills both its squares: nobody can be there.", "It fills all 3 of its squares: ...",
  "It fills all its squares (2 or 3): ..." (`objectBlocks(object, {squares, most})`);
  until then "It fills its square: nobody can be there. It covers 2 squares." Every
  language drafted ("Ocupă ambele căsuțe", "Il remplit ses deux cases", "Ocupa sus dos
  casillas", "wypełnia oba swoje pola", "Ocupa os dois quadrados inteiros"). The card
  of a long object one can be on keeps the owner's wording of 2026-12-01.
- **Romanian never says the bird in the diminutive** (owner, problem 74: "don't use bird
  diminutive at all in Romanian, because this sounds vulgar"). The toy bird is "pasăre
  de jucărie" ("pasărea de jucărie") everywhere, its title word included (until that day
  the title word was the diminutive). `test/lang/ro_diminutive_test.dart` reads every
  Romanian file, the catalogue, every name and every pack title. The longer title word
  changes 15 titles of the cat pack (the 42-character limit): the pack waits to be made
  again.
- **The Cats words** (owner, 2026-12-04, "Approve all", on
  `output/progress/cat_rules_2026-12-04.md`; GEN-070). In Cats mode only, Detective and
  Christmas keep theirs, every language (the others agent drafts): the object card "A cat
  can be on it." ("A cat can be in it." for the six kinds said "in"), "It fills its
  square: no cat can be there." (and both, all 3, 2 or 3 the same way), "If a cat is on
  one of the squares, it is "on" the sofa, not "beside" the sofa's other square." (other
  squares for three); the glossary's **On** told of the cats; the books' "How to play"
  Place line; and a case rule "Cats don't go in the water." (until 2026-12-05 "No cat goes in
  the water.": owner, problem 86, the rules made plain in every language) on a Cats case with closed
  water (the proposal's "water card": no card of a water square exists, so the line is a
  rule above the statements). `objectSits`, `objectBlocks` and `objectCovers` take a
  `mode`. *Why:* a cat card that said "Someone can be on it" spoke of people.
- **Four English changes, every language** (owner, 2026-12-04, on the Spanish review's
  notes): the glossary's grid "No two {ones} share a row or a column." (it said one in
  each row and column, wrong with empty rows); sides "no more and no fewer" (was "not
  one, not three"); alone with "the area holds the speaker and the ones named, and nobody
  else" (a statement can name two); lesson 9 "Nobody says these statements, and they are
  always true. They are about everyone in the case together, not about one {one}." The
  approved line said "one person"; `{one}` says "person", "cat" or "friend" by the story,
  because the cats and the Christmas cast are never people (owner, 2026-12-01,
  `story_words_test.dart`).
- **The Spanish review** (`output/translation/review_answer_es_2026-12-04.md`; owner's
  rulings by multiple choice the same day):
  - Area names shortened **only where the tab cuts them** ("Only where it overflows"):
    every Spanish tab of every shipped case was measured in the game's face at the
    grid's size at 360 dp (the tab code of `case_grid.dart`, 2026-12-04). Shortened, the
    reviewer's word, unique on its board: Salón (school Hall), 1.ª clase, 2.ª clase (both
    trains: one key), Orilla, Flores, Café, Lectura, Siesta, Juegos (cat café), Cobertizo,
    Caseta (Fishing Hut), Dinosaurios, Patio (Back Yard), Estanque (the stable's Frozen
    Pond only), Monturas, Pista (Ice Rink), Gran almacén, Césped, Sendero, Villancicos,
    Plaza, Parque, Descanso, Juguetes. Changed for meaning: Recreo (a school break) to
    Juegos in both parks, Alquiler to Caseta, Sala de envolver to Envoltorios, Muelle de
    carga to Zona de carga. A name for a section takes no article ("en Juegos"). Left
    long: "Rincón del quiosco" (the short "Quiosco" is the kiosk's own name, problem 80).
    Still cut on a one-square wall: Garaje, Muelle, Escalera and nine more (TODO 241).
  - The tick is "marca verde" (owner), "next to" is "contigua"; the screen word "Numerar
    tablero"; four place names, five object and lost-thing names, the review's
    statements, case lines, hints, glossary titles and texts, the lesson subtitles over 60
    characters and the lesson steps it named. Skipped, each listed in TODO 241: the
    title word "perdido" for "Missing" (two titles alike), "Pista:" (the hint's word),
    "macizo de flores" and "mesa de control" (alike names), "Quiosco", "Fogata" (owner:
    leave).
  - The reviewer's "the English uses friend in a detective statement": not so in the
    game; the review prompt showed a Christmas pattern under a detective row
    (`_pattern` in `lib/services/review_prompts.dart`, fixed: a row now takes a pattern
    of its own story, or the real statement).
- **Area names that read as an object of their place** (problem 80; owner, 2026-12-04,
  "Rename areas + a test"): `test/lang/area_names_test.dart`; 256 pairs in eight
  languages, first proposals in `output/translation/area_object_pairs_2026-12-04.md`
  (TODO 240). Every pair the test finds stands in one of three lists (owner,
  2026-12-04, "Three kinds", after the review `output/translation/area_review_2026-12-04.md`):
  `waitingForTheOwner` (not ruled on yet; empty since the renames),
  `approvedOverlaps` (related but clear: one language, place, area and object, with a
  reason) and `differentWords` (a false match such as Romanian "mare", sea, and "mare",
  big: the same scope, with a reason). Reason: the owner, "Never ignore a word globally
  (snow, kitchen, bank)"; the four look-alikes the test used to skip everywhere
  (drzemki/drzewo, stradă/strat, cantina/canto, canal/canard) are now scoped entries.
  The kitchen keeps its name and the object is renamed (owner, 2026-12-04, "Rename the
  object"); English "worktop", US "countertop", Romanian "blat"; Portuguese keeps
  "bancada de cozinha" as an approved overlap, owner: "Keep both, allowed overlap", since
  "bancada" alone is the tool bench). The list
  `output/translation/area_renames_final_2026-12-04.md` was approved ("Approve all" for
  English and Romanian, the other languages as drafts) and applied on 2026-12-04. English
  shows an area through `enAreas` (en_gb.dart) and keeps the key the cases store. The test
  reads two words as one when, without their accents, they share their first three
  letters with short endings (owner, 2026-12-04, "Yes, widen the test and fix": "Pini" and
  "pin", "Bărci" and "barcă" were missed at four letters); two short words that only begin
  alike ("stop" and "stool") are false matches, listed. The ski lift is drawn as a chair
  lift and is called one in every language (owner, same day).

## The rulings of 2026-12-05 (owner, "Approve all")

English and Romanian approved; French, Spanish, Portuguese and Polish are agent drafts
(TODO 142). Every language says the same:

- **The one object of its kind is "the"** (GEN-074, problem 92): "She was on the boat." /
  "Era pe barcă." Each language asks `WordingBase.onlyOne(c, kind)`, which counts the drawn
  objects of the case (a multi-square object once). Romanian takes the bare noun after "pe",
  "în", "lângă", "spre" ("pe covor"), the articled noun where words follow it ("lângă masa
  lungă") and after a verb ("putea vedea fântâna"); French "le", "du"; Spanish "el", "al";
  Portuguese "no", "do"; Polish has no article. A denied possession keeps its "no"
  ("niciun", "pas de", "ningún", "nenhum").
- **The solved line** (GEN-075, problem 95): "**Dana** found the kitten in the **Bedroom**,
  on the bed." / "**Dana** a găsit pisoiul în **dormitor**, pe pat."; "**Ben** took the ruby
  in the **Hall**, on the rug." / "**Ben** a luat rubinul în **hol**, de pe covor."
- **The Tulip Garden** (GEN-076, problems 88 and 89): "in the Tulip Garden" / "în grădina cu
  lalele", never "among the tulips".
- **Vehicles** (GEN-078): a person or a Christmas friend is in a vehicle, a cat on it; the
  wording's `phrase` takes the mode (`phrase(..., mode: mode)`) and asks
  `WordingBase.insideVehicle`. The card of an object says its lines for the mode in play
  (`Wording.objectUseLines`; each language says each `ObjectUse`).
- **The rules of each mode** for the menu (APP-UX-028): `rulesMenuLabel`, `modeRules` (a line
  and whom it is about), and the cats' climbing line `catsClimbRule` (GEN-073), which a Cats
  case with a `climb` line shows among its rules.
- **Lesson 15** opens "{C} was on the rug. It is in the Bedroom, so {C} was in the Bedroom." /
  "{C} era pe covor. Covorul este în dormitor, deci {C} era în dormitor." (problem 93).
- **The new26 objects** (owner, 2026-12-05, "Approve renames"): the kind names of the room
  audit shared a word with an area of their place or held another object's name, so
  English shows twelve of them by another name (`enObjects`; the ids keep the drawings'
  names, as problem 80 did): corner bar (corner cafe counter), cashier's desk (bank teller
  counter), cash desk (shop counter; US "cash register"), bouquet stall (flower stall),
  espresso bar (coffee bar), bean sacks (coffee sacks), cocoa fountain (chocolate
  fountain), teddy counter (toy counter), teddy rack (toy shelf), parcel bench (wrapping
  table), folding seat (camp chair), sweet jar rack (sweet jar shelf; US "candy jar
  rack"). The toy shelf was "teddy shelf" in the first list, which still held "shelf";
  the owner chose "teddy rack" the same day (2026-12-05). The other
  languages' names are agent drafts chosen clear of the same rules (TODO 142).
