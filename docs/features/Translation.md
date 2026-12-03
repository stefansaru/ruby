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
- **a case:** `clue` (a statement), `rules`, `ruleLine`, `silentLine` (`victimLine` until 2026-12-02), `solvedLine`,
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

A pack holds "The Curious Armchair": "The", one adjective, a noun. `caseTitle` cuts it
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
  the mouse. Cora found it." (audit B1). Romanian says one sentence: "Frosty a găsit
  cadoul în sala de colinde." (owner, problem 48).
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
