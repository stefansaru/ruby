# Translation

**Status (2026-12-01, night): all eight languages are on the menu. English (UK) is the
source and English (US) its list of differences; French, Polish, Portuguese (Brazil),
Portuguese (Portugal), Romanian and Spanish are drafts written by translator agents the
same evening. None of the six has been read by a native speaker: they are unreviewed
drafts, and APP-L10N-003 is Partial until they are. The review files are written (below).
They stay on the menu as drafts while the owner tests (owner's ruling of 2026-12-01,
"Keep them on the menu"); before any release only the reviewed languages remain
(APP-L10N-002). The printed books are made in all ten languages since 2026-12-08
(docs/features/Books.md, "The books in every language"; their own words in each
language's `<code>_book.dart`, APP-L10N-004).**

(Until the evening of 2026-12-01 the six were stubs, off the menu; `docs/History.md`.)

How a language is added, step by step: [../process/AddingALanguage.md](../process/AddingALanguage.md).

## What the owner decided (2026-12-01)

Eight languages, chosen in the game, in this order in the list:

| Language | Code | State |
|---|---|---|
| English (UK) | en-GB | built: the language the game is written in |
| English (US) | en-US | built: British English with a list of differences |
| French | fr | agent draft, offered, not reviewed |
| German | de | agent draft of 2026-12-07, offered, read by ChatGPT only, not by a native speaker (below, "German") |
| Italian | it | agent draft of 2026-12-07, offered, read by ChatGPT only, not by a native speaker (below, "Italian") |
| Polish | pl | agent draft, offered, not reviewed |
| Portuguese (Brazil) | pt-BR | agent draft, offered, not reviewed |
| Portuguese (Portugal) | pt-PT | agent draft (the Brazilian text with its own words), offered, not reviewed |
| Romanian | ro | agent draft, offered, not reviewed |
| Spanish | es | agent draft, offered, not reviewed |

- **A "Language" entry in the three-dots menu, with flags**, on the case list, in a case
  and in a lesson. Built: `lib/screens/app_menu.dart`, `showLanguages`. Alphabetical by
  English name until the player drags a row by its handle; the order is saved per device
  (owner, 2026-12-07, problem 115; APP-L10N-002).
- **Everything is translated:** menus and buttons, statements, hints, the glossary, the
  lessons and their steps, the names of places, areas and objects, and the case titles.
  People's names are not (next section).
- **No screen mixes two languages** (APP-L10N-002). Checked by a test that walks the app
  (`test/lang/walk_test.dart`).
- **The agent writes the drafts**, and for each language a review prompt in
  `output/translation/`, which the owner gives to a second reader. *Why a second reader
  (2026-11-27):* a translation is not shipped on the word of the one who wrote it.
- **German is back** (owner, 2026-12-07: "please translate to German and Italian"): an
  agent draft in `lib/engine/lang/de/`, on the menu as the others. *Why:* the owner's
  word; it had left the plan on 2026-12-01 (`docs/History.md`).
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
| `fr/`, `de/`, `it/`, `pl/`, `pt/`, `ro/`, `es/` | One folder per language, each a full agent draft (statements, story, screens, glossary, lessons, names); `pt/` holds both Portuguese wordings (`pt_br.dart`, `pt_pt.dart`). |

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
  `hintOnlyLeft`, `hintWrongStatement`, `hintWrongClash`, `hintRuledOut`, `hintTakeOff`,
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

**Brought up to date on 2026-12-07** (owner: "please perform another iteration of reviews,
on all the languages with ChatGPT only ... make sure that the review prompts are up to date
with the recent changes ... include the things that we've agreed upon"; the rulings of the
day settled, ChatGPT only checks their wording). The primer's rule 5 is now a section
"Settled, not to be fixed": every owner ruling a reviewer could take for a mistake, each
with its reason (lost and found, "people", the large bookcase (tall until 2026-12-18), the toy rack, whole tab names,
in the bathtub, cats on statues, "pe sanie", "în cafenea", plurals and reachable objects in
rule lines, the link marks of areas and water, "grid" and "case", the language list, and the
earlier ones); `test/services/review_prompts_test.dart` holds it. Section 5 of a language
file has a new table, "Rule lines and object cards, said about shipped cases": the cats'
climbing line in each form, singular and plural, the linked water rule, the Christmas rule
lines (only / kept out, no object, singular, plural), each line of an object's card in each
mode (`ObjectUse`, the bathtub's "in" among them) and the bathtub's glossary card, each said
about the first shipped case of its shape, links kept. *Why:* the catalogue's fixed case has
no furniture top, sleigh or bathtub, so these lines were in no file. `shippedTellings` now
tells each mode its own pack: until that day it told the Detective packs as cats too and
left the cat pack out, so no real Cats line reached the files. A language file is now
about 300 KB; for ChatGPT it is sent in four parts of about 85 KB (pt-PT three), the
terminology table in each (`<code>_part<N>.md`, split at the sections by `reviewParts` and
written by the same command for every file over 100 KB).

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

## Reviews by ChatGPT and Gemini (2026-12-06)

**Why** (owner, 2026-12-06): "in order to be able to review and generate the remaining
languages, please help me create an interface e.g. some kind of MCP to ChatGPT and Gemini so
that you can review the translations with ChatGPT together". The owner's ChatGPT and Gemini
subscriptions are for their own apps only; a program reaches the models through their APIs,
with keys billed apart. Ruled by multiple choice: "API keys + local MCP"; when ChatGPT, Gemini
and the agent disagree, "Two of three, you see a list"; first the seven languages in the game,
then the new ones of TODO 242 on the owner's word.

**What it is:** `tool/review_mcp.py`, a local MCP server in Python's standard library (nothing
to install), registered in the project's `.mcp.json` as `llm-review`. Tools: `ask_chatgpt` and
`ask_gemini` (a prompt plus files and pictures read from the project by path, under `output/`,
`docs/`, `input/` and `lib/engine/lang/` only; the answer saved under `output/translation/ai/`
and its first 4000 characters returned) and `list_models`. The same calls from the command line
(`py -3 tool/review_mcp.py ask openai --file ... --out ...`, `... models gemini`) for a long
review run in the background. The keys are read from the environment only; never written to a
file, never in git. Models: `OPENAI_MODEL` and `GEMINI_MODEL` if set, else the defaults in the
script.

**How a review runs:** right before each run, the files and the pictures are made again from
the game as it is (`dart run tool/write_review.dart prompts`, then
`RUBY_REVIEW_SHOTS=output/prompts/all_translation_review_prompts/images flutter test
test/screens/review_shots_test.dart`). *Why:* owner, 2026-12-06, after the Romanian run went
out with pictures of 2026-12-04: "For the other reviews please ensure that the screenshots
provided are up to date". Then, for each language, the agent sends `00_context.md`, the language's
`<code>.md` and its pictures (`output/prompts/all_translation_review_prompts/`) to both; it
reads both answers beside its own reading; a change two of the three agree on is applied
(with its grammar data and tests), and everything else, every English change and every change
of meaning comes to the owner as one before/after table per language.

**Setting it up (once, by the owner):**

1. OpenAI key: platform.openai.com, sign in, Settings > Billing: add a payment method and a
   small credit (the API is billed apart from ChatGPT Plus); then API keys > Create new secret
   key; copy it (shown once).
2. Gemini key: aistudio.google.com, sign in with the Google account, Get API key > Create API
   key (a free tier exists; a paid tier is set up in Google Cloud billing if needed).
3. In PowerShell, once each, so that every new program sees them (user environment, not in the
   project): `setx OPENAI_API_KEY "sk-..."` and `setx GEMINI_API_KEY "AI..."`.
4. Close and reopen the terminal and Claude Code (an already open one does not see the new
   variables), in the project folder; Claude Code asks once whether to use the project's MCP
   server `llm-review`: approve. `/mcp` shows it connected.
5. Check: ask the agent to "list the models"; it calls `list_models` for both.

On another machine, or in a terminal that does not have the Windows variables, the keys can be
loaded from `input/env.ps1` (PowerShell: `. .\input\env.ps1`) or `input/env.sh` (macOS, Linux,
Git Bash: `source input/env.sh`). This was the owner's request on 2026-12-06, so the keys can be
loaded on both Windows and macOS. These files live only in `input/`, which git ignores; they
are never committed or copied anywhere else. The keys are still never written into the
project's tracked files.

**Set up on 2026-12-06:** both keys in the owner's user environment; the Gemini key on paid
billing (on the free tier the strongest models had a quota of 0), the OpenAI account with
prepaid credit (a spend limit alone is not credit: every call was refused until credit was
added). Defaults: `gpt-6.2-sol` and `gemini-4-neon`, the newest that answered on these keys
(`gemini-4-argon` is closed to new users). *Why these:* neither model knows today's catalogue
(both reviews named models of their training time), so the default is the newest each key
answers; change it with `OPENAI_MODEL` / `GEMINI_MODEL`.

**The first round, 2026-12-06:** all seven languages reviewed by both (answers and merged
lists in `output/translation/ai/`), what two of three agreed on applied in each language's
folder, every pack made again, five gates green; the owner's decisions are TODO 254 to 260.
Ruled that day by multiple choice: an earlier owner ruling is never changed by the AIs, only
listed ("Keep yours, list in TODO"); the English source is never changed by a review, only
listed with a proposal ("List only, with a proposal"); the one exception to the rule of
problem 80 is the Romanian Bank, "Bancă" (owner: "this i know for sure even though it is the
same as Bench in Romanian"). Gemini thought past 30 minutes on the whole Polish file twice;
it read it in two halves (`pl_part1.md`, `pl_part2.md`), the terminology table in both.

**Hardened after their own review (2026-12-06):** the setup was first reviewed by both, through
this script (`output/prompts/mcp_review_prompt.md`; answers in `output/translation/ai/
mcp_review_*.md`). What both asked for, so applied by the two-of-three rule: answers are saved
under `output/translation/ai/` only and never over an earlier one (`out` could write anywhere);
stdin is UTF-8 too (on Windows "ș", "ł" would break); an answer cut short, blocked or empty is
marked INCOMPLETE and never counted as a review; Gemini's thought parts are left out; tokens
and the finish reason go in the saved file's first line; each tool call runs in its own thread,
so pings and the other provider's call are answered meanwhile; a request over 19 MB is refused
before sending (Gemini's 20 MB limit); a 429 or 503 is tried twice more, a timeout never (it
may have been billed); redirects are not followed (the key goes to the provider only);
`.mcp.json` passes an empty key, not a raw placeholder, when one is not set. A full language's
review runs from the command line in the background, not through an MCP call, which Claude
Code may time out.

## Who is counted, in each story (owner, 2026-12-01)

The cats are counted as cat(s), male(s) and female(s), the Christmas cast as
character(s), boy(s) and girl(s), in every language, English included; the detective's
story keeps person, man and woman. (Cats and Christmas words: the owner's ruling of
2026-12-01, the one English copy change of that evening. "Character" since 2026-12-08,
below; "friend" until then, docs/History.md.)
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
lesson line and glossary text of the two stories. Polish says "postać męska/żeńska" (since 2026-12-13;
"pan/pani" until then) and "postać"
at Christmas instead of boy/girl and friend: accepted by the owner's ruling of
2026-12-01 ("Accept"; the translator's reasons are in `pl_statements.dart`: "chłopiec/
dziewczynka" reads as children, and Santa and Mrs Claus are not); its cats are
"samiec/samica". The per-mode words are in `docs/features/Modes.md`.

### The Christmas cast are "characters" (owner, 2026-12-08)

The owner, 2026-12-08: "instead of friends perhaps we could use 'caractere' / 'characters'
for the christmas mode", and chose every language, in the game and in the books. *Why:*
the owner's wording choice (no further reason was given); an elf, a snowman, a penguin
and a reindeer are the cast of a story, which "character" names in every language. The
words:

| Language | One, many | Grammar that followed |
|---|---|---|
| English (UK, US) | character, characters | none |
| Romanian | personaj, personaje | neuter ("singurul personaj", "două personaje"); not "caractere", which in Romanian means letters or a person's traits |
| French | personnage, personnages | masculine always ("le seul personnage", "aucun autre personnage") |
| German | Figur, Figuren | feminine always; the Freund/Freundin pair became one noun ("die einzige Figur", "keine andere Figur") |
| Italian | personaggio, personaggi | masculine always ("l'unico personaggio") |
| Spanish | personaje, personajes | masculine always ("el único personaje", "ningún otro personaje") |
| Portuguese (Brazil) | personagem, personagens | masculine ("o único personagem"), the usual Brazilian gender |
| Portuguese (Portugal) | personagem, personagens | feminine ("a única personagem"), the European gender |
| Polish | postać, postacie | unchanged: "postać" was already the Polish word (2026-12-01) |

A pronoun or participle that speaks of the one who speaks by their sex ("Sie war...",
"Elle était assise") stays as it was; only words that agree with the noun changed. The
head key `'friend'` of the rules card (`modeRules`) is a picture key, not a word, and
stays. Every changed line, before and after, is in
`output/translation/characters_before_after.md` (not in git); ChatGPT read them for
grammar (`output/translation/ai/characters_chatgpt.md`).

### The owner's rulings on that review (2026-12-08)

1. **One rule line in all three modes, every language:** "The only person in the same
   area as the ruby found it.", "The only cat in the same area as the mouse found it.",
   "The only character in the same area as the lost thing found it." (`modeRules`).
   *Why:* ChatGPT found "alone in an area with" hard to parse, and the three modes now say
   the rule the same way. German "Die einzige Person/Katze/Figur im selben Bereich wie
   ... hat ihn/sie/es gefunden."; French "La seule personne / Le seul chat / Le seul
   personnage dans la même zone que ..."; Italian "L'unica persona / L'unico gatto /
   L'unico personaggio nella stessa zona del ..."; Spanish "La única persona / El único
   gato / El único personaje en la misma zona que ..."; Portuguese "A única pessoa / O
   único gato / O único personagem (pt-PT A única personagem) na mesma área que ... foi
   quem o/a achou (encontrou)"; Romanian "Singura persoană / Singura pisică / Singurul
   personaj din aceeași zonă cu ..." (the cats' and Christmas lines already said so);
   Polish "Jedyna osoba / Jedyny kot / Jedyna postać w tym samym obszarze co ...".
2. **"one of the {ones}"**, never "one {one} of the {ones}" (it read "one character of
   the characters"); only a test used that frame.
3. **Small fixes:** pt-BR book "Cada personagem tem um cartão com as próprias
   afirmações." (*why:* "as afirmações dele" read as if every character were male);
   Romanian lesson 4 "unul dintre ele" (*why:* "ei" did not fit "personaje"); French
   statements with a group put the area first, "Dans sa zone, elle était avec exactement
   **2** autres personnages qui portaient une **écharpe**." (*why:* "... une écharpe dans
   sa zone" read as where the scarf was worn); the Spanish counting hint names the find
   once, "Solo un personaje encontró la estrella, así que hay exactamente **un**
   personaje en la misma zona que la estrella."; the Romanian glossary "**aceeași grilă**
   înseamnă că {theTwo} nu sunt pe grile diferite." (*why:* shorter). The before lines
   are in docs/History.md.
4. The store listing draft says "characters looking for something lost at Christmas".

### Three book words of the HTML books (owner, 2026-12-08)

`BookLine.pagesRange` ("pages {from}–{to}", the renderer fills the numbers), in every
language. Until the owner's ruling of the same night (no page arrows between the pages of a
spread) also `BookLine.gridsLink` ("Grids", printed "Grids → 95") and
`BookLine.statementsLink` ("Statements", printed "← Statements 94"), removed since; they
were said with the game's own words for
the grid and the statements (de Seiten / Raster / Aussagen, fr pages / Grilles /
Déclarations, it pagine / Griglie / Dichiarazioni, es páginas / Tableros / Declaraciones,
pt páginas / Grades (pt-PT Grelhas) / Afirmações, ro paginile / Grile / Afirmații, pl
strony / Plansze / Wypowiedzi). *Why:* the owner approved them for the HTML layout's page
links; ChatGPT found them all correct. They reach `book.json` through `words.lines` as
every `BookLine` does; `test/lang/book_words_test.dart` lets `pagesRange` keep `{from}`
and `{to}`, and only that line.

## The names of the Christmas cast (owner, 2026-12-03: Santa and Mrs Claus local)

**Ruling of 2026-12-03** (multiple choice, "Local in every language", overriding the
ruling below): Santa and Mrs Claus are said in each language's own words, option (b):
fr Père Noël / Mère Noël; es Papá Noel / Mamá Noel; pt-BR Papai Noel / Mamãe Noel; pt-PT
Pai Natal / Mãe Natal; ro Moș Crăciun / Doamna Crăciun (Mama Crăciun until the owner's review walkthrough of 2026-12-06); pl Mikołaj / Pani Mikołajowa;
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
  "postać męska/żeńska" and "postać" at Christmas: 2026-12-13, see below.)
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
  "wide bookcase" or similar"; in Romanian the flower bush was "trandafir" and the plain
  bush "tufiș", and "the cat was beside a bush" was read as the flower bush). Ruling by
  multiple choice, "Rename, all languages". The kinds keep their ids; only the names
  change:

  | Key | en | ro (owner) | es | fr | pl | pt-BR, pt-PT |
  |---|---|---|---|---|---|---|
  | bookshelf | small bookshelf | raft mic de cărți | estantería pequeña | petite bibliothèque | mała półka na książki | estante pequena |
  | bookcase | wide bookcase | dulap lat cu cărți | estantería ancha | bibliothèque large | szeroka biblioteczka | estante larga |
  | bush | berry bush | tufiș cu boabe | arbusto de bayas | buisson à baies | krzak z jagodami | arbusto de bagas |
  | flower bush | flower bush | tufă de trandafiri | rosal | rosier | krzew róży | roseira |

  The plain bush is drawn with red berries. All but English and Romanian are agent
  drafts (TODO 142). **Since 2026-12-07** the bookcase is "tall" in every language
  (owner, problem 112: "Every language"; it is drawn standing up, so "wide" told the
  player the wrong shape): en "tall bookcase", ro "bibliotecă înaltă" (the owner's, its
  overlap with the Library "Bibliotecă" still allowed), es "estantería alta", fr
  "bibliothèque haute", pl "wysoka biblioteczka", pt-BR and pt-PT "estante alta". **Since
  2026-12-18** it is the "large" one (owner: "there are only two types of bookcase shown.
  One is small the other is tall. But a person looking at the map could tell that one is
  small and the other big"): en "large bookcase", de "großes Bücherregal", fr "grande
  bibliothèque", it "libreria grande", es "estantería grande", pt-BR and pt-PT "estante
  grande", ro "bibliotecă mare", pl "duża biblioteczka" (the plain everyday word for big).
  The
  table above is the ruling of 2026-12-04. *Why:* a statement means one kind (`Clue.holds` tests the kind), so
  a name that also reads as another kind gives the player two answers.
  `test/lang/object_names_test.dart` reads every pair of kinds of every place in every
  language, word by word ("estante" is not inside "estantería"; "raft" is inside "raft
  mic de cărți").
- **Other alike pairs, waiting for the owner** (found by that test on 2026-12-04, not
  renamed; `waitingForTheOwner` in the test). Most are one thing in two sizes or shapes,
  in every language: table / long table, dining table, pool table, work table; sofa /
  long sofa, corner sofa; bench / long bench, corner bench; counter / bar counter,
  kitchen corner counter (and service desk, reception desk where they share a word); desk /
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
  approved line said "one person"; `{one}` says "person", "cat" or "character" by the story,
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
    Since 2026-12-07 (problem 123, "A tab is the room's whole name" below) Lectura,
    Siesta, Juegos, Dinosaurios, Monturas, Villancicos, Descanso, Envoltorios and Correo
    are whole names again ("Sala de siesta"...); the rest of this list stands.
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
  shows an area through `enAreas` (en_gb.dart) and keeps the key the cases store (the Open
  Ice shows its key again since 2026-12-06, see below). The test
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
- **The solved line** (GEN-075, problem 95): "**Dana** found the kitten on the bed in the
  **Bedroom**." / "**Dana** a găsit pisoiul în **dormitor**, pe pat."; "**Ben** found the
  ruby on the rug in the **Hall**." / "**Ben** a găsit rubinul în **hol**, pe covor."
  (English order since 2026-12-06, owner, review walkthrough: the object first. Until
  2026-12-07 a theft: "took the ruby from the rug" / "a luat rubinul ..., de pe covor".)
- **Nothing is stolen** (owner, 2026-12-07, problems 109 and 110: "This shifts the game
  perspective over on a more positive side"; GEN-059, GEN-060). Detective mode says lost and
  found in every language: the card "The lost ruby." (fr « Le rubis perdu. », es "El rubí
  perdido.", pl "Zagubiony rubin.", pt "O rubi perdido.", ro "Rubinul pierdut."); the
  solved line with "found" (fr "a trouvé", es "encontró", pl "znalazł / znalazła", pt-BR
  "achou", pt-PT "encontrou", ro "a găsit"); who a lesson looks for is "the one who found
  the ruby" (fr « celui / celle qui a trouvé le rubis », es "quien encontró el rubí", pl
  "ten, kto znalazł rubin / ta, która znalazła rubin", pt "quem achou / encontrou o rubi",
  ro "cel / cea care a găsit rubinul"). No language has a thief, "volé", "robado",
  "skradziony", "roubado" or "furat" any more; `test/lang/no_theft_words_test.dart` keeps
  it so. All but English are agent drafts (TODO 142).
- **The Tulip Garden** (GEN-076, problems 88 and 89): "in the Tulip Garden" / "în grădina cu
  lalele", never "among the tulips".
- **Vehicles** (GEN-078): a person or a Christmas character is in a vehicle, a cat on it; the
  wording's `phrase` takes the mode (`phrase(..., mode: mode)`) and asks
  `WordingBase.insideVehicle`. The card of an object says its lines for the mode in play
  (`Wording.objectUseLines`; each language says each `ObjectUse`).
- **The rules of each mode** on its door of the main page (APP-UX-028; the menu until
  2026-12-08): `modeRules` (a line and whom it is about; a line wraps on the door, so a
  long one is fine); `rulesMenuLabel` is no longer shown since the menu entries went, and the cats' general climbing line `catsClimbRule` (GEN-073).
- **Rule lines that name the case** (owner, 2026-12-05, problem 102): a Cats case with a
  `climb` line says `catsClimbLine(c)` ("Cats can also sit on the table and the shelf.",
  "... every object except the stove.", "... every object."), and a Christmas rule says
  `barredRule(c, rule, mode)` with the case's own areas and objects ("Reindeer stay only in
  the Paddock, never on the sleigh.", "Frosty doesn't go in the Kitchen."). Which form and
  which names is decided once in `base.dart` (`climbLine`, `barredLine`); a language only
  says the shape, with its own preposition per area and per object. Spanish, French,
  Polish and Portuguese are agent drafts (TODO 142).
- **Lesson 15** opens "{C} was on the round rug. It is in the Bedroom, so {C} was in the
  Bedroom." / "{C} era pe covorul rotund. Covorul rotund este în dormitor, deci {C} era în
  dormitor." (problem 93; "the rug" / "pe covor" until the renames of 2026-12-11).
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
- **A name means the same thing in every language** (owner, 2026-12-05, problem 108:
  "My expectation was that the translations represent the same thing, but it seems this
  is not the case"). An area, object, place, find or lost thing is translated as what
  the English names and the drawing shows, not as a neighbour of it: not an exit for a
  fire escape (Polish "Wyjście"), not a word that also reads as another thing (Romanian
  "Pod", attic and bridge), not the machine for the counter it stands on. One English
  word keeps one word in a language across its maps (area, object, title) unless a
  reason is written beside it. *Why:* a statement is solved on what the player sees; a
  name that points at another thing, or at another object of the same place, gives a
  case a second reading. With it, the owner's rulings of that day: the area "Fire
  Escape" is the **Balcony** in every language (key renamed in `lib/data` too; English
  "on the Balcony"; Balcón, Balcon "sur le", Balkon "na balkonie", Sacada in Brazil,
  Varanda in Portugal, Balcon "pe"), and the Romanian Attic is "Mansardă". The audit of
  every name in the seven languages (`output/translation/name_audit_2026-12-05.md`,
  "Fix clear, list doubtful") fixed the clear errors: Polish Kiosk Corner "Chodnik"
  (was "Skwer", a green square), the ski place "Stok narciarski" (was "Narty", skis), the
  coffee bar "lada z ekspresem" / Romanian "tejghea cu espressor" (were the machine);
  French sunbed "bain de soleil" and deckchair "transat" (the other way round before);
  the gym mat "matelas de gym", "saltea de gimnastică", "colchonete" (were straw mats);
  the Christmas school's Hall "Salón" / "Salão" as the Detective school's. The doubtful
  ones (31 rows and the places in no pack yet, section 2 of that file) were ruled on by the
  owner on 2026-12-06 after a second review (below, "Rulings of 2026-12-06"). All but English
  and Romanian are agent drafts (TODO 142).
- **Two names of the same day** (owner, 2026-12-05): the Frozen Lake's **Boat House** is a
  shed, Romanian "Hambar" ("Hambar nu Hangar"; "Magazie" since the owner's review walkthrough of 2026-12-06), French "Remise", Polish "Szopa" (problem
  101, approved); the kind `clock`, drawn as a clock on a post in the Clock Square, is a
  **street clock**, English "street clock", Romanian "ceas stradal", Portuguese "relógio de
  rua" (problem 103, approved; a wall clock until then, "ceas de perete", "relógio de
  parede").

## Rulings of 2026-12-06 (owner: the name review applied)

The 31 doubtful rows of the name audit (section 2 of
`output/translation/name_audit_2026-12-05.md`, TODO 251) went to a second reader, ChatGPT
(`output/translation/chatgpt_review_2026-12-06.md`). The owner's rulings that day: "Apply,
check art": every row of the review's final recommendations (its sections 1 to 7, its
checklist and the places of its section 9C) is applied, the drawing decides where a row
depends on it, and where a row breaks a hard rule of the tests the current name stays and
is listed. Its principle is the rule of problem 108: the English name, the translated name
and the drawing identify the same thing, and the collision tests serve that, not the other
way round; a test that fails only on a shared stem that is no real confusion gets the pair
as an exception with its reason (as "Sală" / "saltea"). Every change, and every
recommendation not applied with its reason, is in
`output/translation/name_review_applied_2026-12-06.md`. English and Romanian are the
owner's; the other languages stay agent drafts (TODO 142).

**English display names** (owner; the ids and keys stay, both en-GB and en-US): the
`coffee bar` is an "espresso counter" (was "espresso bar"; "an espresso counter"), the
`mat` a "gym mat" (was "mat"), the `lamp` a "street lamp" (was "lamp": both its drawings
are a lamp post, and it stands only outdoors: Street, Square, Park, Boulevard, Canal Side,
a Car Park), the area `Flower Rows` the "Flower Paths", which one is "on" (`enOnAreas`).
*Why:* the English name says what is drawn (review, section 9A).

**Open Ice** (owner: "Ice everywhere"): English "Open Ice" (it showed "Lake" since
2026-12-04), Romanian "Gheață", French "Glace", Polish "Lód" (the three already), Spanish
"Hielo" (was "Lago"), Portuguese "Gelo" (was "Lago"), each "on" it where the language says
so ("on the Open Ice", "pe gheață", "sur la Glace", "na lodzie", "en el Hielo", "no Gelo").
Its ice hole ("ice hole", "agujero en el hielo", "buraco no gelo") shares the word: listed
as an approved overlap in `test/lang/area_names_test.dart` (the hole is cut in that ice; a
statement puts somebody in the area or beside the hole, never one for the other).

**Chosen by the drawing:**

- The school's **Hall** is its assembly hall in both schools: long benches in rows in both,
  the piano in the Christmas one; Spanish "Salón" and Portuguese "Salão" already said so.
  Romanian "Sală festivă" (was "Hol"), French "Auditorium" (was "Entrée"; the review's
  "Salle polyvalente" has 17 letters for a tab of about 12), Polish "Aula" (was "Hol"). One
  word for both schools; the Hall at home and in the cabin keeps its word.
- The **Orchard** holds only apple trees, but Spanish "Manzanal" reads as the apple tree
  "manzano" that stands in it (problem 80), so "Huerto frutal" (was "Huerto").
- The **washstand** is a basin on its own wooden stand: Spanish "lavabo de pie" (was
  "aguamanil"); plain "lavabo" would also lie inside the vanity unit's "mueble de lavabo".
- The **lantern** (a lamp on a post with holly) and the **street lamp** are two drawings:
  Portuguese "lampião" and "poste de luz" (Brazil), "lampião" and "candeeiro de rua"
  (Portugal).

**Before and after, per language** (objects lower case, areas with a capital):

| Language | Changes |
|---|---|
| ro | candy cane acadea → bastonaș de zahăr (n.); steps scăriță → trepte (a plural noun: "niște trepte", "pe trepte", "treptele"); Shore (Beach) Stânci → Țărm; Back Yard "în curtea din **spate**" → "în **curtea** din spate"; the park's Pond Lac → Iaz (as the farm's); mitten mănușă → mănușă cu un deget; school Hall Hol → Sală festivă; street lamp lampă → lampă stradală; Print Room Tipografie → Cameră de copiere; place Desert Oasis Deșert → Oază în deșert |
| fr | street clock horloge → horloge publique; wreath couronne → couronne de Noël; stocking chaussette → chaussette de Noël; log bûche → rondin (m.); Roof Terrace Toit → Toit-terrasse; Fire Circle Clairière → Foyer ("au Foyer"); school Hall Entrée → Auditorium ("à l'Auditorium") |
| es | street clock reloj → reloj público; Orchard Huerto → Huerto frutal; washstand aguamanil → lavabo de pie; gym mat esterilla → colchoneta; Flower Paths Flores → Senderos; Open Ice Lago → Hielo; Open Office Oficina → Sala de trabajo |
| pl | toboggan tobogan → drewniane sanki (plural, "na drewnianych sankach"); deckchair fotel plażowy → leżak; sunbed leżak → leżanka plażowa; street clock zegar → zegar uliczny; street lamp lampa → lampa uliczna; gym mat mata → materac gimnastyczny; mitten rękawiczka → rękawiczka z jednym palcem; Roof Terrace Dach → Taras; Dino Room "wśród dinozaurów" → Sala dinozaurów ("w sali dinozaurów"); Flower Paths "wśród kwiatów" → Alejki ("na alejkach"); school Hall Hol → Aula ("w auli"); Open Office Biuro → Sala biurowa; place Desert Oasis Pustynia → Oaza na pustyni |
| pt-BR | toboggan tobogã → trenó de madeira; street lamp luminária → poste de luz; Sleeper Dormitório → Vagão-leito; bunk bed leito → beliche; Fire Circle Área comum → Zona do fogo; Campsite Clareira → Acampamento; picnic blanket toalha → manta de piquenique; Roof Terrace Cobertura → Terraço; Flower Paths Fileiras → Caminhos; Open Ice Lago → Gelo; Slope (Sledge Hill) Ladeira dos Trenós → Ladeira |
| pt-PT | lantern lanterna → lampião; gym mat colchonete → colchão de ginástica; street lamp candeeiro → candeeiro de rua; Campsite Clareira → Acampamento; Slope Encosta dos Trenós → Encosta; and Brazil's new toboggan, Fire Circle, picnic blanket, Flower Paths and Open Ice |

*Why the Portuguese Slope changed:* with the toboggan a "trenó de madeira", "Ladeira dos
Trenós" named the object that stands on it, the pair problem 80 renamed in English
("Sledge Hill" became "Slope"); the area now says what English says.

**Kept, against the review, because a test rule holds a real confusion:** Spanish deckchair
"hamaca" (the review's "silla plegable" holds "silla", the chair on the same Beach and Ship:
a folding chair is a chair, GEN-069). **Added to the GEN-069 waiting list**
(`test/lang/object_names_test.dart`, as French "luge en bois" and Spanish "trineo de madera"
already were): Polish sledge "sanki" / toboggan "drewniane sanki" (the review: "stays under
the existing GEN-069 review"), Portuguese sleigh "trenó" / toboggan "trenó de madeira".
**Approved overlaps** (`area_names_test.dart`, with their reasons): Street / street lamp
(en, pl, ro, pt-PT), Open Ice / ice hole (en, es, pt), Gym / gym mat (en); Romanian
"Sală festivă" / "saltea" is two words, as "Sală de sport" / "saltea".

Areas now over the tab's 12 letters, to be looked at on a phone (the Spanish review's
measure of 2026-12-04, TODO 241): French "Toit-terrasse" (13), Spanish "Huerto frutal"
(13), Polish "Sala dinozaurów" (15); the places in no pack ("Sala de trabajo", "Cameră de
copiere") are not drawn yet.

## German (2026-12-07)

**German is back** (owner, 2026-12-07: "please translate to German and Italian"; it had
left the plan on 2026-12-01, `docs/History.md`). Written by an agent that day in
`lib/engine/lang/de/` (names, titles, statements, story and hints, screens, glossary,
lessons), on the menu as a draft like the other six (the ruling of 2026-12-01, "Keep them
on the menu"); no native speaker has read it (TODO 142). Its terminology table is at the
top of `de.dart`: Feld, Zeile, Spalte, Raster, Bereich, neben, vor, weiter oben, allein,
Aussage, Tipp, Fall; "benachbart" for the no-touching rule, never "neben"; the player is
"du". It carries every ruling above from the start: lost and found, never a theft word
(`test/lang/no_theft_words_test.dart` lists German's: gestohlen, stehlen, Dieb, Diebstahl,
geklaut ...); the "large bookcase" ("großes Bücherregal", "hohes" until 2026-12-18) and the "small bookshelf"; the toy
rack ("Spielzeugregal"); the links of areas, objects and terms in statements, rule lines
and the solved line; Santa and Mrs Claus local ("Weihnachtsmann", "Frau Weihnachtsmann").

- **A case title has no article in German** ("Seltsamer Sessel in der Diele"). *Why:* a
  title must read in 42 characters in every language, or the generator chooses another
  and the packs change (GEN-033, `titleMostChars`); "Der/Die/Das" made 117 titles too long.
  No screen shows a case's title (APP-UX-025). Some title nouns are short for the same
  reason ("Strumpf", "Trommel"); the statements keep the full names.
- **What German needed in the shared tests:** the size and shape pairs of GEN-069 every
  language has (`object_names_test.dart`), two false matches of the area test
  (`area_names_test.dart`: "Stube" / "Stuhl", "Kanal" / "Kanu"), and its words in
  `story_words_test.dart`. Listed for the owner in `output/translation/ai/de_owner_list.md`.

**Reviewed by ChatGPT only** (owner, 2026-12-07: "Use only Chatgpt for review, do not use
Gemini for review (because it is too expensive)"): German and Italian are read by ChatGPT
and the agent, not by Gemini. *Why:* the cost of Gemini's long reads. With two readers,
the rule of "Reviews by ChatGPT and Gemini" becomes: a correction both agree on is
applied; everything else, every change of meaning and every note on the English goes to
the owner as a before/after list. German's answer: `output/translation/ai/de_chatgpt.md`
(108 rows, "needs fixes"); about 85 applied, the rest in `de_owner_list.md` (TODO 264).

## Italian (2026-12-07)

**Italian is new** (owner, 2026-12-07: "please translate to German and Italian"). Written by
an agent that day in `lib/engine/lang/it/` (names, titles, statements, story and hints,
screens, glossary, lessons), on the menu as a draft like the others (the ruling of
2026-12-01, "Keep them on the menu"); no native speaker has read it (TODO 142). Its
terminology table is at the top of `it.dart`: casella, riga, colonna, griglia, zona, su,
accanto a, davanti a, più in alto, da solo, dichiarazione, indizio, caso; "adiacente" for
the no-touching rule, never "accanto"; the player is "tu". It carries every ruling above
from the start: lost and found, never a theft word (`test/lang/no_theft_words_test.dart`
lists Italian's: rubato, rubare, ladro, furto ...); the "large bookcase" ("libreria grande", "alta" until 2026-12-18)
and the "small bookshelf" ("libreria piccola"); the toy rack ("rastrelliera dei
giocattoli"); the links of areas, objects and terms in statements, rule lines and the
solved line; Santa and Mrs Claus local ("Babbo Natale", "Mamma Natale").

- **The noun type** (`ItNoun`, `it_names.dart`) keeps gender and number and finds the
  article from the word ("il", "lo", "l'", "la", "i", "gli", "le"; "lo chalet"), joins it to
  the preposition ("nella", "sull'", "dei") and keeps each area's own preposition: "nella
  **Cucina**", "sul **Ponte**", "al **Bar**", "in **1ª classe**". *Why:* Italian joins
  preposition and article in one word, so a sentence cannot put an article in front of a
  name made elsewhere.
- **"su" for objects**, "in" only for a box, a basket, a cat bed, a cat tunnel and a
  person in a car or a bus ("nell'**autobus**" since the open rows of 2026-12-07; the
  settled list says "in" for a person in a vehicle, and the bus card already says "starci
  dentro"). *Why:* Italian says "sull'albero" of a cat in a tree, "sulla slitta" of a
  sleigh, and a cat is "su" every vehicle; the square is the same (GEN-078 decides the
  meaning, not the word).
- **Italian changes no pack** (GEN-033): every shipped title is 42 characters or fewer in
  Italian and none reads like another, checked against the packs on 2026-12-07. *Why:* the
  generator chooses titles that fit 42 characters in every language; a longer Italian
  title would make it choose another and change the packs. Some title words and area names
  are short for it (listed for the owner).
- **What Italian needed in the shared tests:** the size and shape pairs of GEN-069 every
  language has (`object_names_test.dart`), one approved overlap and eight false matches of
  the area test (`area_names_test.dart`), its words in `story_words_test.dart` and
  `no_theft_words_test.dart`, its code in `layer_test.dart`; in the tooling its entry in
  `reviewedLanguages` (`lib/services/review_prompts.dart`) and its terminology file in
  `tool/write_review.dart`.

**Reviewed by ChatGPT only** (the ruling above). The whole file (287 KB) got no answer in
1800 s, so it went in three parts, the terminology table in each (`it_part1.md` to
`it_part3.md` beside `it.md`); answers `output/translation/ai/it_part1_chatgpt.md` to
`it_part3_chatgpt.md` (about 200 rows, "needs fixes" in all three). About 148 applied (among
them "quelli **con** il cappello", "Dichiarazione di **Anna**:", "in questa casella non c'è
nessuna sedia", the grid name in «», the snow globe "sfera di neve" (not a snowball), the toy
drum "tamburo giocattolo" (not a tambourine), the flower bush "cespuglio di rose", the glossary
and most lesson lines); 52 not applied and 12 notes on the English are in
`output/translation/ai/it_owner_list.md` (TODO 265).

## Rulings of 2026-12-07 (problems 116, 118 and 119)

- **Romanian: "pe sanie", not "în sanie"** (owner, problem 119: "Pebble was 'pe' sanie
  --> please write 'pe' instead of 'în' sanie"). A person and a Christmas character are "pe"
  the sleigh ("sanie") and the toboggan ("sanie de lemn"), in the statements and their
  denials, the hints, the solved line, the rule lines ("niciodată pe sanie") and the card
  ("Prietenii pot fi pe ea, în față sau în spate."); `roOnVehicles` in
  `lib/engine/lang/ro/ro_statements.dart`, as Polish's `plOnVehicles` ("na sankach",
  2026-12-06). Every other vehicle stays "în" (GEN-078). The sledge ("săniuță") is no
  vehicle and was "pe" already. *Why:* in Romanian one sits on a sledge; "în sanie" reads
  as inside a box. The other languages keep their word for "in".
- **One is IN the bathtub, every language** (owner, problem 118, "Everyone, every mode";
  GEN-002, GEN-078): "in the bathtub", "în cadă", "dans la baignoire", "in der
  Badewanne", "nella vasca", "en la bañera", "w wannie", "na banheira"; the bathtub is in
  each language's list of objects one is in (`enInKinds`, `roInKinds`, `frInKinds`,
  `deInKinds`, `itInKinds`, `esInKinds`; Polish its `Thing` "w"/"wannie"; Portuguese
  "na" says both). Its card is a new line, `ObjectUse.getIn`: "People can be in it." /
  "Oamenii pot fi în ea." (the others agent drafts: "können darin sein", "peuvent se
  mettre dedans", "possono entrarci", "pueden meterse dentro", "mogą być w środku",
  "podem estar dentro"); English's card of a long object says "If someone is in one of
  the squares, it is considered "in" the bathtub". *Why:* one sits in a bath, not on it.
- **A rule line names no object its areas already bar** (owner, problem 116, "Drop
  objects outside the area"; GEN-071): decided once in `barredLine`, so every language
  follows ("Renii stau doar pe gheață." where it said "..., niciodată pe taburet").

## A tab is the room's whole name (2026-12-07, problem 123)

**Ruling** (owner, 2026-12-07, problem 123, a Cats case in Romanian whose tab read
"Somn"): "Let's use 'camera de somn' because it makes more sense than 'somn'"; the tab
is indefinite, as the other tabs ("Bucătărie", "Grădină"): "Cameră de somn". And: every
tab cut the same way, in every language, is fixed. *Why:* a tab names a room; "Somn"
(sleep), "Juegos" (games) or "Courrier" (mail) name what is done or kept there, and a
child reads them as a word, not as a place. This ends, for these names, the Spanish
"Only where it overflows" of 2026-12-04, and the cut Romanian tabs of the first drafts.

A tab "cut that way" is one that leaves out the room's own noun and keeps the word of
its contents or its work. Looked at in every area of every shipped place in the ten
languages (2026-12-07); changed, all in packs unless said:

| Language | Area | Was | Now (letters) |
|---|---|---|---|
| ro | Nap Room | Somn | Cameră de somn (14) |
| ro | Play Room | Joacă | Cameră de joacă (15) |
| ro | Reading Nook | Lectură | Colț de lectură (15) |
| ro | Break Room | Odihnă | Cameră de odihnă (16) |
| ro | Mail Room | Scrisori | Cameră cu scrisori (18) |
| ro | Wrapping Room | Împachetare ("la împachetare") | Cameră de împachetat ("în camera de împachetat") (20) |
| ro | Carol Hall | Colinde | Sală de colinde (15) |
| ro | Dino Room | Dinozauri | Sală cu dinozauri (17) |
| ro | Gift Shop | Suveniruri | Magazin de suveniruri (21) |
| ro | Toy Shop | Jucării | Magazin de jucării (18) |
| ro | Tulip Beds | Lalele | Grădină cu lalele (17) |
| ro (no pack) | Meeting, Server, Interview, Evidence, Practice Room; Chill-Out Tent; Spice Lane; Carpet, Lamp Shop; Tea Stall | Ședințe, Servere, Audieri, Probe, Antrenament, Relaxare, Mirodenii, Covoare, Lămpi, Ceai | Sală de ședințe, Cameră cu servere, Sală de audieri, Cameră cu probe, Sală de antrenament, Cort de relaxare, Uliță cu mirodenii, Prăvălie cu covoare, Prăvălie cu lămpi, Tarabă cu ceai |
| es | Nap Room | Siesta | Sala de siesta (14) |
| es | Play Room | Juegos | Sala de juegos (14) |
| es | Playground | Juegos | Parque infantil (15) |
| es | Reading Nook | Lectura | Rincón de lectura (17) |
| es | Dino Room | Dinosaurios | Sala de dinosaurios (19) |
| es | Carol Hall | Villancicos | Sala de villancicos (19) |
| es | Break Room | Descanso | Sala de descanso (16) |
| es | Wrapping Room | Envoltorios | Sala de envoltorios (19) |
| es | Mail Room | Correo | Sala de correo (14) |
| es | Tack Room | Monturas | Sala de monturas (16) |
| fr | Wrapping Room | Emballage ("à l'Emballage") | Salle d'emballage ("dans la Salle d'emballage") (17) |
| fr | Mail Room | Courrier ("au Courrier") | Salle du courrier (17) |
| it | Fire Ring | Cerchio | Cerchio del fuoco (17) |
| it | Mail Room | Posta ("alla Posta") | Sala della posta ("nella Sala della posta") (16) |
| pt-BR, pt-PT | Wrapping Room | Embrulhos | Sala dos Embrulhos (18) |
| pt-BR, pt-PT | Toy Bench (Toy Workshop) | Montagem | Oficina (7) |

In Romanian the sentence says the same words as before ("în camera de somn"), and since
the tab is now the whole name, the whole name is bold and is the area's link ("în
**camera de somn**", as "în **camera de copiere**"), where only its last word was. The
other languages say the new name where they said the old ("en la Sala de siesta" for
"en Siesta"). English, German and Polish had no tab cut so.

**Kept, and why:** Spanish Loading Bay "Carga" (the owner's own ruling of 2026-12-06:
"zona" is the game's word for an area, so "Zona de carga" cannot be its name); the
words a real shop or station puts on its sign: the Rental Hut "Location", "Verleih",
"Noleggio", "Închirieri"; the Ski Lift's "Départ", "Embarque"; the Bus Stop's "Arrêt",
"Ponto"; French "Couchettes" and Romanian "Cușete" for the sleeper (the usual name of the
car); Italian "Cantuccio" (a nook, a room's noun); Spanish "Fogata" (owner: "leave", TODO
241).

**Length:** most new tabs are over the tab's 12 letters, to be looked at on a phone with
the others of TODO 241 (the tab squeezes, then cuts). **Titles:** a longer name made some
titles over GEN-033's 42 characters in a language, so the generator named those cases
after another area: 31 titles changed in the regeneration of the evening (Detective
tutorial 2, easy 1, hard 1, huge 3; Christmas 24), the puzzles the same ("The Favourite
Painting in the Dino Room" is now "... in the Hall").

## Rulings of 2026-12-07, late (problems 126 and 127)

- **Romanian: "în cafenea", not "în sala de cafenea"** (owner, 2026-12-07, problem 126:
  "Era în cafenea, nu în sala de cafenea"). The Cat Cafe's Cafe Room ("Cafenea" on its
  tab) lost the words "sala de" before its name in a sentence (`RoArea`'s `between`):
  "Era în **cafenea**.", the link on "cafenea" as before. *Why:* the tab already is the
  room's whole name; "sala de cafenea" reads as a room inside a café, which the place is
  itself. Looked at the same day: no other Romanian area has words before its name
  (`between`); the two with words after it read rightly ("pe **terasa** de pe acoperiș",
  "în **curtea** din spate"). Left for the owner: the areas whose sentence says more than
  the tab, "Târg festiv" said "la **târgul de Crăciun**" (Christmas Market), "Piață" said
  "în **piața ceasului**" (Clock Square), "Sală sport" said "în **sala de sport**" (Gym),
  "Casă în copac" said "în **casa din copac**" (Tree House) and "Cușete" said "în
  **vagonul de dormit**" (Sleeper); none is in the problem's shape (a prefix before the
  tab's own word), so none was changed.
- **A rule line names two or more objects of a kind in the plural, every language**
  (owner, 2026-12-07, problem 127: "Should use plural if more than one, i.e 'potted
  plants'"; GEN-071, GEN-073). When the case has two or more objects of a kind a rule line
  names (each counted once however many squares it covers), the cats' line and the
  Christmas rule line say the plural: "Cats can sit on every object except the potted
  plants." / "Pisicile pot sta pe orice obiect, în afară de plantele în ghivece."; "Reindeer
  stay only in the Yard, never on the sleighs." / "Renii stau doar în curte, niciodată pe
  sănii.". With one, the singular as before. Which kinds is decided once (`severalOf`,
  `base.dart`); each language keeps the plurals of every kind a rule line can name in its
  own folder (English `enPlural` with `enIrregularPlurals`; `dePlurals` in the dative,
  "auf den Topfpflanzen"; `esPlurals`, "excepto las plantas en maceta"; `frPlurals`, "sauf
  les plantes en pot"; `itPlurals`, "tranne sulle piante in vaso"; `plPlurals`, "oprócz
  roślin doniczkowych"; `brPlurals` and Portugal's own `ptPlurals`, "exceto as plantas em
  vaso"; `roPlurals`, bare after a preposition, "pe scaune", with the article when words
  follow, "plantele în ghivece"). A noun said only in the plural (bean sacks, the Polish
  "sanie") or a mass noun (beach grass, the Polish "trzcina") keeps its word. The
  non-English plurals are agent drafts (TODO 142). *Why:* the singular with two on the
  grid reads as if one of them were open. The statements needed nothing: a kind with
  two or more objects is "a potted plant" there (GEN-074), and the solved line and the
  hint's "is on the seat with a table" name the one object of one square.

## The open rows of 2026-12-07, closed with ChatGPT's final look

The owner, 2026-12-07: "please try to review with ChatGPT the 82 open items ... if the
review feedback makes sense to you in the languages except romanian and english, please
consider closing", and by multiple choice the same day: rows that touch an earlier ruling
or a name may close too when the reasons convince; the settled list stays; Romanian and
English stay with the owner. ChatGPT gave one final verdict per row with all opinions so
far (`output/translation/ai/<code>_1207_chatgpt_final.md`); the decisions, row by row, are
in `output/translation/ai/open_rows_decisions_1207.md` (51 to apply, 8 kept, 23 with the
owner), and what was applied, before and after, in
`output/translation/ai/open_rows_applied_1207.md`. All agent drafts (TODO 142).

- **Applied, 45 of the 51**: French 9, Spanish 10, Polish 5, Portuguese (Brazil) 8,
  Portuguese (Portugal) 4, German 5, Italian 4.
- **Six names that changed a title** (GEN-033) were undone that day and applied with
  the packs made again on 2026-12-08 (next section; the day's undoing is in
  `docs/History.md`). Two Brazilian names took a shorter natural variant instead:
  "Recanto da Leitura" for the Reading Nook (not "Cantinho da Leitura", 43 in a cat
  title) and "Jardim Suspenso" for the Rooftop Garden (not "Jardim no Terraço", 43 and
  46).
- **Notable changes.** Polish says "wypowiedź" (feminine) for a statement everywhere,
  not "zeznanie", testimony to the police or a court (the ruling of 2026-12-07, no crime
  words): "Jeszcze jedna wypowiedź", "Dokładnie **jedna** wypowiedź jest **fałszywa**",
  "Te wypowiedzi nie należą do nikogo", the title word too. The Polish row and column
  rule is a sentence: "W każdym rzędzie i w każdej kolumnie może być najwyżej jedna
  osoba." (the owner's "never two" kept: an empty row stays possible); the books say
  "**Nigdy nie stawiaj dwóch** osób ...". Shared frames reworked: French counts drop
  "qui était" ("il y en avait exactement **0** sur le **long banc**") and say "il y en
  avait **plus**" (not "plus de monde", wrong when the ruby counts), "qui portait des
  **lunettes**" for a look, and a square's view from the square ("Depuis la case ..., on
  **voit** la **table**"); Spanish and Portuguese counts say "había" / "havia" ("Contando
  el rubí, había exactamente **2** en el **Jardín**"; Portugal and Brazil alike); Spanish
  "El número de lados con una **mesa** **no** era exactamente **1**." as French; German
  "Zählt man den Rubin mit, ..."; Portuguese "**Fora ela**, **ninguém** estava ..." and
  "vizinho do de outro" (both countries). The object of "had no X in her column" and
  "this square has no X" is no longer bold in Spanish and Polish, as the English. Italian
  puts a person "nell'**autobus**". New approved overlaps in
  `test/lang/area_names_test.dart`, each with its reason: Italian Flower Rows / planter
  and / flower stall ("Vialetti fioriti", "bancarella dei mazzi di fiori"), Brazil Mail
  Room / mail sacks and / postbox ("Sala do Correio"; Portugal reads it too, the same two
  entries) and Christmas Market / fir tree ("Feira de Natal").
- **The rows left with the owner** (Romanian 22, English (US) 1) were ruled on
  2026-12-08 (next section).

*Why:* the owner asked to close what convinces; every applied row has two or more of the
four opinions behind it (ChatGPT's first and final, Gemini, the agent), and a row that
changes a shipped title is not applied without the owner.

## The owner's walkthrough of 2026-12-08

The owner went through every open decision with the coordinator on 2026-12-08 and ruled
each by multiple choice; the testers' questions of the exploratory round
(`output/exploratory/{en,fr-es,it-pl,pt,ro-de}.md`) the coordinator decided under the
owner's permission. Every non-English line below is an agent draft (TODO 142). Sources:
`output/translation/ai/open_rows_decisions_1207.md` (the Romanian rows and their texts)
and `output/translation/ai/open_rows_applied_1207.md` (the six undone names).

**Romanian (the 22 rows).** *Why, for all:* each takes the line two or more of the four
opinions (ChatGPT's first and final, Gemini, the agent) agreed on; the owner read them.

- Taken: row 2 and 21, the counting lead-in "**Dacă numărăm și** rubinul, ..." in
  `Count`, `More` and `Others` (so in the hint "Afirmație despre toți", which quotes the
  statement), lesson 9 step 7 rewritten ("Dacă numărăm și {V}, exact **2** erau pe câte
  un scaun. {B} stă pe un scaun. Scaunul din hol e pe același rând cu {B}, așa că pe
  scaunul din grădină era cineva sau {V}.") and lesson 8 step 7's "Dacă numeri" made
  "Dacă numărăm" the same; row 3 Gym "Sală de sport"; row 5 the Licences tick "Ține
  cont de majuscule"; row 6 Christmas Market "Târg de Crăciun"; row 9 the Row and column
  card "Numele unei căsuțe spune și coloana, și rândul: **coloana 3, rândul 2**. Pe un
  rând nu sunt niciodată două persoane, și nici pe o coloană."; row 10 the Area card in
  two sentences ("O parte a grilei, mărginită de pereți groși. Numele ei este scris pe o
  etichetă."); row 13 "iar coloana poate fi oricare"; row 14 the Steps card ("Ca să afli
  câți **pași** sunt între două căsuțe, adună ..."); row 15 the intersection hint
  ("Fiecare căsuță rămasă pentru **Ben** este pe același rând sau pe aceeași coloană cu
  căsuța de la **coloana 2, rândul 2**. Așa că nimeni altcineva nu poate sta în acea
  căsuță."); row 17 liarSplit ("Exact o afirmație este falsă. Ia afirmațiile pe rând și,
  de fiecare dată, presupune că doar aceea este falsă."); row 18 lesson 1 step 6 without
  "câte" (title unchanged); row 20 lesson 8's subtitle "Singur, singur cu, mai era 1, mai
  mulți; cum numeri {V}"; row 22 lesson 12 step 4 "vecine cu cea pe care stă {D}"; row 24
  the area and object rule line only, the object with its own verb ("Frosty nu intră în
  **bucătărie** și nu stă niciodată pe **sanie**."; the "doar" line keeps its comma); row
  25 the books' Place line "Așază fiecare persoană pe câte o căsuță."; row 27 Flower Rows
  "Alei cu flori" ("pe aleile cu flori"), with two approved overlaps (flower bed, flower
  stall) in `test/lang/area_names_test.dart`.
- Row 1, the mitten: "**mănușă de lână**" in all its forms (the owner's own choice, not
  "mănușă cu un deget"); the title word stays "Mănușă".
- Kept: row 4 Uptown "Centrul vechi" (and the English follows it, below), row 29
  "Vopsitorie", row 30 "Sala jucăriilor" / "Sala de împachetat", "mai mulți" in Cats.
- The glossary heading "În fața" is "În față" (owner: "because besides door there can be
  also windows": the heading names no noun after it).

**The six names undone on 2026-12-07 (GEN-033), applied** (owner: "Apply all, remake
packs"; only titles may change, the puzzles stay): Spanish Tents "Campamento" (m.),
Snowy Yard "Patio" and Snowy Garden "Jardín"; Polish Stairwell "Klatka schodowa" ("na
klatce schodowej"), with the approved overlap `flats|Stairwell / steps`; Brazil "Loja de
Departamentos" and "Cabana de Pesca"; Portugal's wreath "coroa de Natal" (the lost thing
and the title word). *Why:* each is the natural name all reviewers agreed on; a title
that no longer fits or reads twice takes another area's name in the regeneration.

**Names in every language.**

- The cake stand is a **cake** (owner: "can't we use simply cake/tort in every
  language?"): en "cake" (the kind id stays "cake stand"), ro "tort", fr "gâteau", de
  "Torte", it "torta", es "tarta", pl "tort", pt "bolo". *Why:* the drawing is a cake on a
  raised stand; the cake is what one sees.
- Winter City's grid **Uptown** is the **Old Town** (owner: keep Romanian "Centrul
  vechi" and "make sure all languages translate the same"): en "Old Town" (`enGrids`), de
  "Altstadt", fr "Vieille ville", it "Centro storico", es "Casco antiguo", pl "Stare
  Miasto", Brazil "Centro Histórico", Portugal "Cidade Velha". Its partner stays
  Downtown. *Why:* one meaning in every language; "Oberstadt", "Parte alta", "Cidade
  Alta" said a part up the hill, the Romanian an old centre.
- English (UK): the Cats place "flats" is the **Block of Flats**; English (US) keeps
  "Apartment Building" (`usPlaces`). *Why:* the British word.
- English (US) keeps "cash register" for the shop counter.

**English sentences** (a change in every language, each in its own grammar):

1. The hint step of a deduced placement: "**Cora** must be on **column 10, row 1**, so
   ..." ("is on" until then). *Why:* the step deduces the square. ro "trebuie să fie
   pe", fr "doit être sur", de "muss auf dem Feld ... sein", it "deve essere nella", es
   "tiene que estar en", pl "musi być" / "muszą być", pt "deve estar na".
2. A wrong square whose reason is a chain (`WrongReason.walk`): "Wrong square: the hint
   shows why." ("Wrong square." until then; back to "Wrong square." in every language the
   same evening, owner, input/3, below). *Why:* the bare line told the player
   nothing to do. ro "indiciul arată de ce", fr "l'indice montre pourquoi", de "Der Tipp
   zeigt, warum", it "l'indizio mostra perché", es "la pista muestra por qué", pl
   "podpowiedź pokazuje, dlaczego", Brazil "a dica mostra por quê", Portugal "a pista
   mostra porquê".
3. The Area card loses "Everyone in the same area shares it." (and its counterpart in
   every language). *Why:* it said nothing the first sentence does not.
4. Cats: a kind a cat is in (`enInKinds`: cardboard box, basket, tree, cat bed...) says
   "Cats can be in it." on its card (French and Spanish did already; ro "Pisicile pot fi
   în el/ea", de "Katzen können darin sein", it "I gatti possono starci dentro", pl
   "Koty mogą być w kartonie", pt "Os gatos podem ficar dentro", the tree excepted in
   Portuguese, `ptInKinds`). The Cats "On" card: "... a chair, a large bookcase (tall until 2026-12-18), a tree.
   Being **in** a tree, a box or a basket counts as being on it." *Why:* "sit on top of"
   a box a cat is in contradicted the statements.
5. The Christmas rules card of the menu ends with "Each case may add its own rule, shown
   under the grid." (`modeRules`, with a Christmas character's head). *Why:* the reindeer and Frosty
   rules of a case are told under its grid, and the card did not say so.

**The testers' questions, decided by the coordinator under the owner's permission.**

- Italian: Very hard "Molto difficile" (as "Molto facile"; "Durissimo" until then); the
  Nap Room "Sala del riposo" ("Sala nanna" is baby talk); the Christmas rule line's
  "mai" part with its verb: "Le renne non entrano nella Stalla e non salgono mai sulle
  panchine, né sulla slitta."
- Spanish: the crate "cajón de madera" (it was "caja", one word with the cardboard box
  "caja de cartón"; the pair left `object_names_test.dart`'s list of alike names); the
  Cats rule line "Los gatos también pueden subirse a la lavadora, y meterse en las cajas
  de cartón." (a kind a cat is in with "meterse en").
- Polish: "Jeśli policzyć X **jako** ..." ("jak", "like", until then); the object card
  agrees with its object, "na nim", "na niej", "na nich" ("na tym" kept for an object
  with no Polish noun), and a kind a cat is in says where ("Koty mogą być w kartonie.").
- Portuguese: the Cats rule line names each object with its own word ("em cima da
  máquina de lavar, dentro das caixas de papelão e em cima dos guarda-roupas",
  `ptInKinds`); Brazil's hints say "por isso" as Portugal's ("então" until then); the Row
  and column card "Nunca há duas pessoas na mesma linha nem na mesma coluna." (both
  countries; "Só uma das pessoas fica em cada linha" read as one in every row).
- German: the standOn card "können darauf sein" (one sits on a chair; "darauf stehen"
  until then); the lessons tab "Lektionen" ("Anleitung", a manual, until then).
- French lesson 08's step title is "Plus nombreux dans une zone" (owner, 2026-12-08,
  TODO 267: "nombreux" fits people and cats alike; "Plus de monde dans une zone" until
  then; the statement says "il y en avait **plus**" since the open rows of 2026-12-07).
  The Romanian title word of the mitten stays "Mănușă" (owner, 2026-12-08, TODO 267: a
  title is a short name, the statements say "mănușă de lână", and no pack is remade).
- Kept: the German count frames ("Zählt man den Rubin mit, ..." since 2026-12-07), Portuguese
  "Patamar" for the Stairwell.

**The packs.** Made again the same day: 27 titles changed, the puzzles byte for byte the
same (only `title` lines differ): Detective huge 1 (the Tents), Cats 5 (Flower Rows,
Stairwell, Deck), Christmas 21 (the wreath, the Fishing Hut, the Department Store, the
Snowy Yard and Garden). The lessons were not made again (`tool/lessons.txt` did not
change).

## The German and Italian walkthrough of 2026-12-08

The owner, 2026-12-08: "please review the translations with chatgpt (264 and 265) etc..
walk me through the clarifications or input needed from my side". ChatGPT reviewed the
open German and Italian lists; the walkthroughs, row by row, are
`output/translation/ai/de_walkthrough_2026-12-08.md` and
`it_walkthrough_2026-12-08.md`. The rows ChatGPT and the agent agreed on (high
confidence, no pack change) were applied as recommended; the owner answered every
question by multiple choice the same day. Every non-English line is an agent draft
(TODO 142).

**German.** *Why, for the settled rows:* ChatGPT high, the agent agreeing.

- Applied: the museum's Gift Shop "Museumsshop" (natural, shorter; no title changed);
  lesson 4 step 6 "Wer in Zeile 1 steht, steht in Spalte 3. Dort kann niemand sonst
  stehen. ..." (the English's two steps, no masculine "der Einzige" for Cora); lesson 6
  step 8 shorter ("... auf derselben Diagonale. Also liegen die beiden auch 2 Zeilen
  auseinander. ..."); lesson 8 step 11 "Zählt man {V} mit, ..." (the statement's own
  frame, as lesson 9).
- Owner: the title word Lucky is **"glückbringend"** ("glücklich" read as a happy ruby;
  titles changed); the Indian Street place is **"Straße in Indien"** ("Indische Straße"
  read as a street's name). Kept: "Waschgestell" ("Waschständer" sounds like the
  clothes rack), the two-size test exceptions (Bank / lange Bank ...: the pictures and
  full names tell them apart), and the settled keeps of the walkthrough (Frau
  Weihnachtsmann, "Freund", Spielzeugladen, Adventsmarkt, "du", the short title nouns).

**Italian.** *Why, for the settled rows:* ChatGPT high, the agent agreeing.

- Applied: the distance "(sommando la distanza in righe e quella in colonne)" (one adds
  two distances, not the row and column numbers); a denied count of sides "Il numero di
  lati su cui aveva un **tavolo** **non** era esattamente **1**." ("**Non** aveva un
  tavolo su esattamente 1 lato" put the "non" on the table), in the statement, the
  wrong-square line and the hint's square, as French and Spanish; the Christmas rules
  card "L'amico che era da solo con l'oggetto perso nella stessa zona l'ha trovato.";
  the reindeer place "Stalla" ("Maneggio" is a riding school); the larder shelves
  "mensole per le provviste"; the gym mat "materassino da ginnastica"; lesson 3 step 7
  "Queste due caselle toccano quella del tavolo solo in un angolo. ..." (the English says
  "at a corner"); lesson 9 step 2 "Queste dichiarazioni non le dice nessuno e sono
  sempre vere. Riguardano tutto il gruppo, non uno solo."
- Owner: the Cats rules card "Il gatto che era da solo con il topo nella stessa zona l'ha
  trovato." (the shape of the Christmas line); the Toy Shop **"Negozio di giocattoli"**
  and the trains' Dining Car **"Vagone ristorante"** (beside the Sleeper "Vagone
  letto"); the title words Moonlit **"al chiaro di luna"**, Starlit **"sotto le
  stelle"** (both fixed phrases after the noun) and Sparkling **"brillante"** ("raggiante"
  is a beaming face). *Consequence, by the agent:* "brillante" was Twinkling's word, and
  no two title words may read alike (GEN-033, `test/lang/languages_test.dart`), so
  Twinkling is now **"scintillante"** (the twinkle of a star). Kept: "c'era esattamente
  1 altro", "Sala dei canti", "Tetto", "caro", and Pianerottolo, dondolo, bastoncino,
  notturno, Capanno, Pista, Banchina, Cortiletto, Sala dinosauri and the toy rack's card
  wrapping on two lines.

**Paris** (owner: "Please rename everywhere 'Paris crossroads' to simply 'Paris'"): the
Cats place is "Paris" in English (UK and US), German and French, "París" in Spanish,
"Parigi" in Italian, "Paryż" in Polish (already), "Paris" in Portuguese and Romanian.
The id stays `paris`; the place's English name in `lib/data/cats.dart` is "Paris" too,
which is also the hidden label of a one-grid case's grid, so 119 Cats cases' `grid` and
`open` lines read "Paris" for "Paris_Crossroads" (no title, no puzzle changed; never
shown). *Why:* the owner's word; "Rues de Paris", "Ruas de Paris", "Cruce de París",
"Incrocio di Parigi", "Pariser Kreuzung", "Intersecție în Paris" until then.

**English, and so every language** (owner, by multiple choice):

1. A denied "everyone except" says **"Nobody except him was in the Kitchen, and neither
   was the ruby."** ("Everyone except him, and the ruby too, were not in the Kitchen."
   until then; "neither did" after "had", "neither could" after "could see"). The
   meaning is `Clue.holds` unchanged: he was there, nobody else, not the ruby. Every
   other language already said it so (German "Niemand außer ihm ...", Italian "Nessuno
   tranne lui ...", Spanish "Nadie excepto ...", French "Personne sauf ...", Polish
   "Nikt oprócz ...", Portuguese "Fora ela, ninguém ...", Romanian "Dintre ceilalți,
   nimeni ..."); none changed. The generator draws no "everyone except", so no pack
   changed.
2. **"At most one"** per row and column (the owner's choice, not "never two"): lesson 1's
   step title "At most one per row and column", lesson 10 "The rule of at most one {one}
   per row and column holds **inside each grid**", the "Two grids" card "... and at most
   one of the {ones} per row and per column inside it." *Why:* a row may be empty. Every
   language: de "Höchstens einer ..." / "höchstens {one}", es "Como máximo ...", fr "Au
   plus ...", it "Al massimo ...", pl "Najwyżej po jednym ..." and the Polish card "może
   być najwyżej {jeden}", pt "No máximo ..." and the Portuguese card "nunca há {dois} na
   mesma linha nem na mesma coluna" (as its Row and column card), ro "Cel mult ..." and
   the Romanian card "nu sunt niciodată {two} pe același rând sau pe aceeași coloană" (as
   its Row and column card). German, Spanish, French and Italian cards already said
   "never two" or "never more than one" and did not change. The printed books' line
   "One per row and per column." (`en_book.dart`) is the books' own and was not touched.
3. Lesson 1, "Your goal": "Exactly one of them **was alone in an area with** {V}: that is
   {culprit}." ("shared an area with" until then). *Why:* the rule's own words from the
   first lesson. Every language: de "allein in einem Bereich", es "a solas con",
   fr "... dans une zone avec {V}, et personne d'autre", it "da solo con {V} nella
   stessa zona", pl "w obszarze tylko z {V}", pt "sozinho com", ro "doar cu {V}".
4. Lesson 13 is **"One False Statement"**, its first step and the glossary heading "One
   false statement" ("One Liar", "One liar" until then). *Why:* gentler, and it names
   the rule. de "Eine falsche Aussage" (as before), es "Una declaración falsa", fr "Une
   déclaration fausse", it "Una dichiarazione falsa", pl "Jedna fałszywa wypowiedź", pt
   "Uma afirmação falsa", ro "O afirmație falsă". The lessons were written again by
   `tool/write_lessons.py`.

**The packs.** Made again the same day: 30 titles changed, the puzzles the same:
Detective `tutorial` 1, `normal` 4, `expert` 1, `huge` 2; Cats 2; Christmas 20 (the
Dining Car, the Toy Shop, Lucky, Moonlit, Starlit). Every title still within 42
characters and read once (GEN-033).

## The en-US book review of 2026-12-08

ChatGPT read the en-US Detective book (volume 1) as an American reader; its "Exact copy
edits" table is in `output/translation/ai/book_en-us_vol1_chatgpt.md`. The owner ruled on
the same day by multiple choice, for the game **and** the books (the books take the
game's wording), in every language. The p. 3 and p. 6 rows of that table are the books'
own and are handled with them (docs/features/Books.md).

**A. "Clearer, game and books": the two case-rule lines.**

- No touching: "No two people were next to each other, **not even diagonally**, and the
  ruby was next to nobody." ("No two cats ... and the mouse ...", "No two characters ... and
  the star ..."; the mode's find by its own name). *Why:* the rule binds the find too
  (GameRules.md section 6), and "No two were next to each other" left a reader unsure
  whether the lost thing counted. The hint that quotes the rule says the same line
  (`noTouchLine`). "No two were next to each other, not even diagonally." from
  2026-12-02 until then.
- One false statement: "Exactly **one** statement on the people's cards is **false**; all
  the others are true." ("the cats' cards", "the characters' cards"). *Why:* general clues
  and case rules are always true; the line now says which statements can be the false
  one. "Exactly **one** statement is **false**." until then.

**B. "Take all five": the generated statements.**

1. A denied statement about a group: "**Nobody** wearing a **scarf** was on the **edge**
   of the grid.", "No **man** was ...", "**Nobody** was on a **chair**." ("Everyone with
   a scarf was **not** on the edge of the grid." until then). Every look and every test
   (`nobody` in `en_statements.dart`).
2. A count of none: "**No one** was in the **canoe**, and the wallet wasn't there
   either." ("Counting the wallet, exactly 0 were in the canoe." until then). A test that
   is no place says "and neither could / did / was the wallet", as the denied "except"
   does; a denied test keeps the counting form.
3. "**at** the Campsite" (`enAtAreas`: the Tents, shown as the Campsite, and the
   Campsite of the more places). "on the Campsite" from 2026-12-04 until then. The other
   "on" areas (`enOnAreas`) were read again and kept. Since 2026-12-12 the station's
   Platform 1, 2 and 3 too, with no "the" (`enBareAreas`; owner: "He was in the Platform 2"
   is wrong, ruled "at Platform 2"): "at Platform 2 or in the Ticket Hall". The other
   languages (agent drafts): German "am Gleis 2", Spanish "en el Andén 2", French "sur le
   Quai 2" (kept: one stands on a platform), Italian "al Binario 2" ("sul" until then),
   Polish "na peronie 2", Portuguese "na Plataforma 2", Romanian "la peronul 2" ("pe" until
   then).
4. "in **First Class**", "in **Second Class**": no "the" (`enBareAreas`), in statements,
   rule lines, the solved line and titles ("The Secret Star in Second Class"). Before
   such an area the preposition is said again: "in First Class or in the Restaurant".
5. More in one area, two sentences: "Count the people and the piggy bank. The total in
   the **Pool** was **greater** than the total in the **Bar**." ("Counting the piggy
   bank, more were in the Pool than in the Bar." until then). The hint quotes a statement
   whole ("Clue: ..."); only an `Is` statement is cut into a sentence's middle
   (`denied`), so two sentences read right there too.

**Lessons.** Two English lesson lines changed, so every language's lesson table took the
new keys: lesson 8, "Count the {ones} and {V}. The total in the Garden was **greater**
than the total in the Lobby. ..." (the statement's new frame); lesson 12, "Here no two
{ones} were next to each other, **not even diagonally**, and {V} was next to nobody."
(the rule's new words). Lesson 13 already said "exactly one statement is false. All the
others are true." and did not change. The glossary's cards ("No touching", "One false
statement") already said the rule in full and did not change.

**English (US).** The same frames as English (UK); `en_us.dart` has no area of these.

**The other languages** (agent drafts, TODO 142; each read on the printed lines of
`output/scratch/say.dart`). Every language took both rule lines and the two-sentence
count; the hint that quotes the no-touching rule says the same line in each.

- **German:** "Keine zwei Personen waren auf benachbarten Feldern, **auch nicht
  diagonal**, und auch der Rubin hatte niemanden auf einem benachbarten Feld." ("benachbart",
  never "neben", the word of "beside"); "Genau **eine** Aussage auf den Karten der
  Personen ist **falsch**; alle anderen sind wahr."; a count of none "**Niemand** war im
  Kanu, und auch der Rubin war nicht dort." ("..., auch der Rubin nicht." for a test that is
  no place; "Zählt man den Rubin mit, war genau 0 ..." until then); "Zähle die Personen und
  den Rubin. Die Gesamtzahl im Garten war **größer** als in der Lobby." Kept, already
  natural: "Niemand mit Schal war ...", "auf dem Campingplatz", "in der 1. Klasse".
- **Spanish:** "No había dos personas en casillas contiguas, **ni siquiera en diagonal**,
  y el rubí no estaba en una casilla contigua a la de nadie."; "Exactamente **una**
  declaración de las tarjetas de las personas es **falsa**; todas las demás son
  verdaderas."; "Cuenta a las personas y el rubí. El total en el Jardín era **mayor** que
  el total en el Vestíbulo." Kept: "Nadie estaba en ..., y el rubí tampoco.", "Ninguno de
  los que llevaban bufanda ...", "en la Acampada", "en 1.ª clase".
- **French:** "Aucune personne n'était sur une case voisine de celle d'une autre, **même
  pas en diagonale**, et le rubis n'était voisin de personne."; "Exactement **une** des
  déclarations sur les cartes des personnes est **fausse** ; toutes les autres sont
  vraies."; "Personne n'était sur le lit superposé, et le rubis n'y était pas non plus."
  ("... Le rubis non plus." for a test that is no place); "Comptez les personnes et le
  rubis. Le total était **plus grand** dans le Jardin que dans le Hall."; the denied group
  "Aucune personne **qui portait** une écharpe ..." ("avec" until then, as the counting
  statements already say). Kept: "au Campement", "en 1re classe".
- **Italian:** "Nessuna persona era in una casella adiacente a quella di un'altra,
  **nemmeno in diagonale**, e nessuno era adiacente al rubino." ("adiacente", never
  "accanto", the word of "beside"); "Esattamente **una** dichiarazione sulle schede delle
  persone è **falsa**; tutte le altre sono vere."; "Conta le persone e il rubino. Il totale
  nel Giardino era **maggiore** del totale nella Hall." Kept: "Nessuno era sulla canoa, e
  nemmeno il portafoglio.", "Nessuno con la sciarpa ...", "in 1ª classe".
- **Polish:** "Żadne dwie osoby nie sąsiadowały ze sobą, **nawet na ukos**, a rubin nie
  sąsiadował z nikim."; "Dokładnie **jedna** wypowiedź na kartach osób jest
  **fałszywa**; wszystkie pozostałe są prawdziwe."; "Policz osoby i skarbonkę. W basenie
  było ich łącznie **więcej** niż w barze." Kept: "Nikt nie był na kłodzie, portfel też
  nie.", "Żadna osoba w szaliku ...", "na kempingu", "w klasie 1". A lesson placeholder
  `{V:sasiadowal}` was added for the lesson-12 line.
- **Portuguese (Brazil and Portugal):** "Nenhuma pessoa estava em (PT: num) um quadrado
  vizinho do de outra, nem na diagonal, e o rubi não estava ao lado de ninguém."; "Exatamente
  **uma** afirmação nas cartas das pessoas é **falsa**; todas as outras são verdadeiras.";
  a count of none "Ninguém estava na canoa, nem a carteira." ("Contando a carteira, havia
  exatamente 0 ..." until then); "Conte (PT: Conta) as pessoas e o cofrinho. O total na
  Piscina era **maior** do que o total no Bar." The wrong-square line for two pieces side
  by side quotes the new rule too. Kept: "Nenhuma pessoa com cachecol ...", "no
  Acampamento" / "no Parque de Campismo", "na 1ª Classe" / "na Primeira Classe".
- **Romanian:** "Nicio persoană nu era pe o căsuță vecină cu cea a altei persoane, **nici
  măcar pe diagonală**, iar rubinul nu era pe o căsuță vecină cu cea a cuiva."; "Exact
  **o** afirmație de pe cartonașele persoanelor este **falsă**; toate celelalte sunt
  adevărate."; "Nimeni nu era în canoe, și nici portofelul nu era acolo." ("..., și nici
  portofelul." for a test that is no place; "Dacă numărăm și portofelul, niciunul nu era
  ..." until then); "Numără persoanele și pușculița. În piscină, totalul era **mai mare**
  decât în bar." Kept: "Nicio persoană cu fular ...", "în camping", "la clasa întâi".

**The packs.** Made again the same day: the puzzles are the same; a few titles changed
(Detective `easy` 1 and `huge` 1, Christmas a handful, all train titles), because a title
is measured in every language (42 characters, read once, GEN-033) and "in First Class" is
shorter than "in the First Class".

## The owner's rulings on the phone screenshots of 2026-12-08 (input/1 to 6)

Every language, the same evening; the lines as each language says them are in
`output/translation/new_lines_20261208.md`, ChatGPT's check of them (one request, ChatGPT
only) in `output/translation/ai/new_lines_20261208_chatgpt.md`: every language OK but
German, whose two notes were applied (a thing "ist", not "liegt", in the crossing step;
the area's text in two sentences). Agent drafts outside English and Romanian (TODO 142).

1. **"Wrong square."** for a square only a hint's walk rules out, in every language: ro
   «Căsuță greșită.», fr « Mauvaise case. », de "Falsches Feld.", it "Casella sbagliata.",
   es "Casilla equivocada.", pl "Złe pole.", pt "Quadrado errado.". *Why:* the lightbulb
   beside the checklist adds a statement; it does not show why (input/3). The direct
   reasons stay.
2. **The crossing step** (`Technique.intersection` with the squares named): "Wherever
   **Anna** goes, she shares a row or a column with **column 5, row 5** and with **column
   3, row 6**. So nobody else can be on those squares." ("…with **column 5, row 5**. So
   nobody else can be there."; "he" for a man or a tom cat; the find "Wherever the
   **ruby** is, it shares…"). Romanian, the owner's: «Oriunde ar sta **Anna**, ar fi pe
   același rând sau pe aceeași coloană cu **coloana 5, rândul 5** și cu **coloana 3,
   rândul 6**. Deci nimeni altcineva nu poate sta acolo.» (the find «Oriunde s-ar afla
   **rubinul**, …», agent). fr « Où que se trouve **Anna**, elle partage une ligne ou une
   colonne avec la case … et avec la case …. Personne d'autre ne peut donc être sur ces
   deux cases. »; de "Wo auch immer **Anna** steht, teilt sie mit dem Feld … und mit dem
   Feld … eine Zeile oder eine Spalte. Also kann niemand sonst auf diesen Feldern sein."
   (a thing "ist"); it "Ovunque stia **Anna**, condivide una riga o una colonna con la
   casella … e con la casella …. Quindi nessun altro può stare in quelle caselle."; es
   "Esté donde esté **Anna**, comparte una fila o una columna con la casilla … y con la
   casilla …. Así que nadie más puede estar en esas casillas."; pl "Gdziekolwiek będzie
   **Anna**, znajdzie się w tym samym rzędzie lub w tej samej kolumnie co pole … i co pole
   …. Więc nikt inny nie może być na tych polach."; pt "Onde quer que **Anna** esteja, fica
   na mesma linha ou na mesma coluna que o quadrado … e que o quadrado …. Por isso mais
   ninguém pode estar nesses quadrados." The line variant ("Every square left for **X** is
   in **row N**, so nobody else can be in that row.") is kept. *Why:* input/4, the old
   sentence read heavily.
3. **The card of an area**: headed "Area: House" (`areaCardTitle`: ro «Zonă: Casă», fr
   « Zone : Maison », de "Bereich: Haus", it and es "Zona: Casa", pl "Obszar: Dom", pt
   "Área: Casa"); the glossary's text of "area" begins with a definition: "An area is a part
   of the grid, inside thick walls, with its name on a tag." ro «O zonă este o parte a
   grilei, mărginită de pereți groși. …», fr « Une zone est une partie de la grille,
   entourée de murs épais, avec son nom sur une étiquette. », de "Ein Bereich ist ein von
   dicken Wänden umgebener Teil des Rasters. Sein Name steht auf einem Schild.", it "Una
   zona è una parte della griglia delimitata da muri spessi. …", es "Una zona es una parte
   del tablero delimitada por paredes gruesas. …", pl "Obszar to część planszy. …", pt-PT
   "Uma área é uma parte da grelha, …" (Brazil said it already). The rest of each text is
   kept. *Why:* input/6.
4. **The find's rule line**: German Christmas "Die einzige Figur im selben Bereich wie der
   verlorene Gegenstand hat ihn gefunden."; Portuguese the plain verb in all three modes,
   Brazil "… o achou.", Portugal "… encontrou-o." (`fezIsso`). The owner took ChatGPT's
   recommendations of `output/translation/ai/rule_lines_chatgpt.md`; Italian and the two
   Romanian lines kept.
5. **Romanian prepositions of the areas**: "pe hol" for the Hall and the Lobby (owner,
   input/2: «Adam a găsit șoricelul în hol.»), also in three lesson lines. ChatGPT checked
   every area's preposition (`output/translation/ai/ro_area_prepositions_chatgpt.md`);
   applied where it and the agent agreed: the Toy Bench «în atelierul de jucării» («în
   atelier de jucării»), the Crowd Field «printre cei din public» («în public», which reads
   as "publicly"). The Food Court «la gustări» became «în zona de gustări» (owner, the same night,
   choosing ChatGPT's proposal).
6. **The water line with the bath** (owner, 2026-12-08, night; GEN-081): "Cats don't go
   in the water, not even the bathtub." in a Cats case with a bathtub on its grid; ro
   «Pisicile nu intră în apă, nici măcar în cadă.», fr « Les chats ne vont pas dans l'eau,
   pas même dans la baignoire. », de "Katzen gehen nicht ins Wasser, nicht einmal in die
   Badewanne.", it "I gatti non entrano nell'acqua, nemmeno nella vasca.", es "Los gatos no
   entran en el agua, ni siquiera en la bañera.", pl "Koty nie wchodzą do wody, nawet do
   wanny.", pt "Os gatos não entram na água, nem mesmo na banheira." ChatGPT: all OK
   (`output/translation/ai/bath_line_20261208_chatgpt.md`).

## The owner's rulings of 2026-12-09 on the campaign report (every language)

From `output/progress/rulings_20261209.md` (the campaign report
`output/explore_campaign/REPORT.md`, R07 to R44, and the book rulings B4, B6). Every line
as each language says it, before the ChatGPT check and after, is in
`output/translation/rulings_20261209_lines.md`; ChatGPT's check (one request, ChatGPT only)
in `output/translation/ai/rulings_20261209_chatgpt.md`. Outside English and the owner's
Romanian lines these are agent drafts (TODO 142). The lines before are in
docs/History.md, "Wording before the owner's rulings of 2026-12-09".

1. **"On a tag"** (R07): lesson 1 "Each area's name is on a tag."; the glossary's **In**
   "... and its name is on a tag.", **Same area** "...; its name is on a tag."; the books
   "The name of an area is on a tag." (de "Schild", ro "etichetă", pl "tabliczka", pt-BR
   "plaquinha", pt-PT "etiqueta", fr "étiquette", es "etiqueta", it "etichetta"; pt-PT
   gets its own Same area card). *Why:* the grid shows a tag; the words said a tab, a tag
   or a wall by screen.
2. **"In" a vehicle and a tent** (R08): a vehicle's glossary card "Someone can be in it."
   (a cat's card keeps "on"; Romanian sledges keep «pe»); the tent is one of the objects
   one is in (`inObjectKinds` and each language's list): "She was in the tent.", its card
   "People can be in it." GEN-078.
3. **The boat on the water** (R16): a Cats case whose water holds a boat or a raft a cat
   may sit on says "Cats don't go in the water, but they can sit in a boat." (raft "on a
   raft", both "in a boat or on a raft"; `catsWaterFloatRule`, `CatFloat`, `floatOf`).
   GEN-070.
4. **The bath line with no water** (B6): "Cats don't go in the bathtub." (`catsBathRule`;
   ro «Pisicile nu intră în cadă.», the owner's); with water the line of 2026-12-08 stays.
   GEN-081.
5. **"Everything"** (R17): "Cats can sit on everything except the pigs." (de "überall",
   fr "partout", it "ovunque", es "a todo", pl "wszędzie", pt "em qualquer lugar", ro
   "oriunde"). GEN-073. The form with no exception keeps "Cats can sit on every object."
6. **The last rule of every door** (R18): "Each case may add its own rule, shown above the
   statements." on the Detective, Cats and Christmas doors (`caseRuleLine` in each `_ui`
   file). APP-UX-028.
7. **English hints and cards** (R28, R29, R41, R42), every language where it said the
   same: "... and only the sardine can is still possible there." (English only: the other
   languages had no "can can"); Cats "No cat was on a towel, and the sardine tin wasn't
   there either." (de "Keine Katze", fr "Aucun chat", it "Nessun gatto", es "Ningún gato",
   pt "Nenhum gato", ro "Nicio pisică"; Polish already said "Żaden kot"); the long object's
   card "It covers 2 squares. Someone on one of its squares is "on" the bed, not "beside"
   it."; the hint "The **chair** stands on **column 10, row 8**, and **on** is not
   **beside**." (French the same order; German, Italian, Spanish, Polish, Portuguese and
   Romanian already named the object as on the square, not the square as on it).
   `test/lang/story_words_test.dart` no longer counts a count of nought among the
   statements that count the mouse as anyone: the sentence names the mouse apart.
8. **One language each** (R31 to R40, R44), as in the report: de a hint's group starts
   with a capital (R31) and lesson 13 "Also stimmt die Aussage „in Zeile 1“." (R44); it
   "nella scatola di cartone" and every kind a cat is in said with "in" in the climbing
   line (R32), "Terrazza sul tetto" and "Vano scale" (R33; "Vano scale" and the ladder
   "scala a pioli" listed as different words in `area_names_test.dart`); fr the shop
   counter "comptoir-caisse" (R34; it now shares "comptoir" with the counter, listed as
   waiting for the owner in `object_names_test.dart`); es "Cuenta los personajes y ..."
   in a statement (R35; lesson 8's line is the lessons' and changes with R06); pl
   "Jeśli policzyć gwiazdkę jako postać, w swoim obszarze miała dokładnie 3 inne
   postacie." with the count in the accusative (R36); pt-PT "As renas e o Frosty" (R37);
   ro a hint's pronoun agrees with the object, and "în" what the statements say "în"
   (R38), lesson 2 "Alege pe altcineva" (R39); pt-BR (and pt-PT) "mas não estava em cima
   dela" / "dentro dele", es "sin estar encima de ella" / "dentro de ella" (R40).
9. **The books' leads per story** (B4): "You can be on:" / "Nobody can be on:" for the
   detective, "Cats can be on:" / "No cat can be on:", "Characters can be on:" / "No
   character can be on:". `BookModeLine.canBeOnLead` and `nobodyOnLead` (they were
   `BookLine`s): `book.json`'s `lines` keeps the two keys, now said in the book's mode.

**ChatGPT's check (2026-12-09)** asked for changes in every language; applied where they were
clear and inside today's lines: German "Wer auf einem ihrer Felder ist, ist „in“ der
Badewanne" (a square is "auf"); Italian "in una barca"; Polish Christmas book leads "mogą
być" / "nie może być" (not "stanąć"); Portuguese "dentro de um barco", "em cima de uma
balsa" and the glossary card "Alguém pode estar dentro dele." for a vehicle, the bathtub and
the tent ("nele" said both); Spanish "escrita encima de las declaraciones" ("sobre" can read
"about"), "sobre una balsa", the card "Alguien puede estar dentro de él."; Romanian hint
"**Scaunul** se află în căsuța de la **coloana 2, rândul 4**: a fi **pe** el nu înseamnă a
fi **lângă** el." (the object first, as R42). Not applied: "auf allem", "sur tout", "su
tutto" and the like for R17 (the owner named "überall", "partout", "ovunque"; the others
follow them); the Detective book leads (the owner kept them); "pe sanie" (the owner's,
2026-12-07); "în" against "pe" for vehicles in hints, Polish "na traktorze", and Italian
"sulla barca" for people (each language's settled prepositions); notes on lines that did
not change today (the glossary's examples of prepositions, the Portuguese "na cama", the
other languages' names of the Stairwell and the shop counter, which ChatGPT took for
today's).

## AI cross-review 2026-12-12

**Why** (owner, 2026-12-11, night, batch 4, TODO 142): "an AI cross-review": ChatGPT and
Gemini review every language against each other, what both agree on is applied, and all ten
languages ship; batch 11 folded the alike object names (TODO 235, `waitingForTheOwner` in
`test/lang/object_names_test.dart`) into it: rename where both find a confusion.

**Method.** The exports are the prompts of `dart run tool/write_review.dart prompts` (every
string with its key, where it is shown, its limit, its English and a real example), copied
with two briefs to `output/translation/review_20261212/`: `00_brief_review.md` (an
independent review: only real errors, never the English, never a settled ruling; one table
`| Key | Current | Corrected | Kind | Why |`) and `00_brief_alike.md`. Each language part
was sent with the primer `00_context.md` to `gpt-6.2-sol` and to `gemini-4-neon` through
`tool/review_mcp.py` (command line, ten at a time, text only: no pictures), the same prompt
to both; en-US only for US spelling and usage. `merge.py` there matched the two answers by
key or by current text. Applied: a row both proposed for the same string in the same
direction; where the wordings differed, the part both share (the shorter fix), otherwise
nothing. The alike names: round 1, each model said per pair whether a native child could
take one for the other and proposed a new name; where both said yes with different names,
round 2 asked each to choose among the candidates; a name both chose was applied. An
owner's ruling is never undone this way: such rows are "held back" and listed.

**Counts** (strings in the export; rows proposed by ChatGPT / Gemini; strings applied;
the rest disagreed, in `output/translation/ai/r1212_<lang>_merged.md`):

| Language | Strings | ChatGPT | Gemini | Applied | Names renamed |
|---|---|---|---|---|---|
| en-US | 64 (the differences) | 2 | 0 | 0 | none |
| de | 1738 | 103 | 47 | 12 | none |
| es | 1738 | 91 | 29 | 7 | cat bed, sleigh |
| fr | 1738 | 139 | 49 | 7 | cat bed |
| it | 1738 | 93 | 37 | 10 | none |
| pl | 1741 | 104 | 25 | 10 | bin, swing, sledge, feed bin |
| pt-BR | 1738 | 109 | 34 | 9 | hedge, sleigh |
| pt-PT | 768 (the differences) | 68 | 29 | 9 | none |
| ro | 1741 | 112 | 39 | 7 | bin, small bookshelf |

Two fixes were found in every language and made once: the ocean liner's Cabin was the
forest hut (only "ship|Cabin" was written; `Words.placed` in `lib/engine/lang/base.dart` now
falls back from a Vintage copy, "ship_vintage", to its base place), and the catalogue's fixed
case still named the "table" renamed "small table" on 2026-12-11, so every review export
showed the English word in its hint examples. Held back though both agreed (each for a
human): French "C'est faux" quotes « » (the two chose “ ” on 2026-12-06 because a hint wraps
the line in « »), the French "behind" card's "la personne" (the card is the cats' too), the
Polish and Brazilian cats' climbing line "wszędzie" / "em qualquer lugar" (owner, R17), the
Polish wagon "na wozie", European Portuguese "deve estar" (owner, 2026-12-08) and the
Romanian "pisici femele" (owner, 2026-12-06).

**Where the answers are:** `output/translation/ai/r1212_<lang>_part<N>_{chatgpt,gemini}.md`
(en-US `r1212_en-US_*`), the alike names `r1212_<lang>_alike_*.md` and
`r1212_<lang>_alike_round2_*.md`, the merged lists `r1212_<lang>_merged.md` and
`r1212_<lang>_alike_merged.md`, and what was applied, string by string,
`r1212_applied.md`. `output/` is not in git. The native read of TODO 142 stays open: two
models agreeing is not a native speaker.

## The owner's answers on the gameplay audit (2026-12-12)

**Why:** the gameplay audit of 2026-12-12 (`output/audit_2026-12-12/audit_report.md` and
`C_words.md`) left 40 findings for the owner; the owner answered them by multiple choice the
same day (TODO.md, "go ahead with the findings", "Owner's answers") and ruled: apply every
proposed translation fix (es, ro, de, it, fr, pt-PT); the three unclear ones go to ChatGPT
and Gemini, changed only where both agree.

**English** (en-GB and en-US): "at the Bus Stop", "at the Base Station", "at the Fire
Circle" (`enAtAreas`); "on the Roofs", "on the Landing", "on the Canal Side", "on the
Boulevard", "on the Avenue" (`enOnAreas`); the Forecourt, the Sand and the Market kept "in"
until 2026-12-13, when the owner (09:30, input/morning_sand.png: "Can we say she was "at the
sand", instead of "in the sand"?") ruled by multiple choice "on the Sand", "on the Forecourt"
(`enOnAreas`) and "at the Market" (`enAtAreas`); the other languages keep their own preposition
unless it reads as buried or inside: only German changed, "auf dem Sand" ("im Sand" until then;
an agent draft); fr "sur le Sable", it "sulla Sabbia", pl "na piasku", ro "pe nisip", es "en el
Arenal" and pt "na Areia" read as on it and stay.
The Parcels area shows as "Parcels Office" (`enAreas`; the key stays). The object `steps`
shows as "stairs", a plural ("some stairs"; `enObjects`, `enPlurals`): "steps" is the
distance word ("9 steps from Hugo") and a case had both. The id, the art and every case keep
"steps"; no pack changed. en-US "cafeteria counter" in the "Cafeteria". A hint quoting a
statement with no speaker says "Statement:" ("Clue:" until then). A line of a grid:
"**Column 4** downstairs", "on the Ground Floor", "in the Old Town" (`enGridWhere`; "of the
Downstairs" until then). The Christmas rule is one list: "Frosty never goes in the Bakery or
on the toboggan." The glossary card of "in" is "In / on / at", and so in de "In / auf / an",
fr "Dans / sur / à", it "In / su / a", ro "În / pe / la".

**The card line** of an object one may be on says "may be there", not "stand": "People can be
on it.", es "pueden estar encima", fr "peuvent être dessus", pl "mogą być na nim" (de, it,
pt, ro already said so: "darauf sein", "starci sopra", "ficar em cima", "pot sta pe").

**The stairs in the other languages** keep their words: where a language has its own word
for stairs, that word is already another name a case can show beside them. de "Stufen"
("Treppe" is in "Treppenhaus", the Stairwell of the same place), fr "marches" ("Escalier"
is that Stairwell), es "escalones", it "gradini" and pt "degraus" ("escalera", "scala",
"escada" name the ladder), ro "trepte" (owner, 2026-12-06: "scăriță" read as a small
ladder), pl "schodki" (small stairs already).

**The other languages, as the audit proposed:** es "Muelle de carga" ("en Carga" was no place
noun), "Círculo del fuego" ("en la Fogata" read as in the fire), "excepto al seto"; ro the
sentence says the tab ("în cușete", "în piață", "în curte"), "Atelier de pictură", "tejghea de
bucătărie", "în clasa a doua" (and "în clasa întâi"), the tab "Sală de așteptare", a grid
said with no "grila" ("Era în **vagoanele din față**", "pe coloana 4 de la parter",
`roGridAt`); fr "sur le Palier", "sur la Mer", "dans la boîte, dans la Cuisine" (a comma
between two "dans"), "sur la luge en bois" in the rule; de "Serviceschalter", "belegen die
Spalten 1 und 2", the rule's two lists; it "sul Pianerottolo", "sulla Banchina", "in
Strada"; pt-PT "Bistro", the false statement in « ».

**Not applied, and why:** es "exactamente 1 persona más" (huge-145): the line counts the
pocket watch too ("Contando el reloj de bolsillo"), so the one may be the watch and
"persona" would make it false. ro "nicio altă pisică" for "nicio pisică femelă" (A-14): the
statement counts the female cats only, so "altă pisică" changes its meaning; it stays for a
native reader (TODO 142).

**The three unclear ones**, asked of `gpt-6.2-sol` and `gemini-4-neon` the same neutral
question (`output/translation/ai/2026-12-12_audit_unclear_{chatgpt,gemini}.md`):

| Question | ChatGPT | Gemini | Applied |
|---|---|---|---|
| pl "pan / pani" for the Christmas cast | another word ("postać męska / żeńska") | keep "pan / pani" | nothing (they differ) |
| de "auf dem Teich / See" | "am Teich / am See" | "am Teich / am See" | "am Teich", "am See" |
| pt-PT "na Plataforma 2" | "no Cais 2" | "no Cais 2" | "no Cais 1/2/3" |

Two models agreeing is not a native speaker: the native read of TODO 142 stays open.

## The three waiting translations (2026-12-13 midday)

**Why:** the owner (TODO.md, "Owner 2026-12-13 midday") sent the three left open on
2026-12-12 to ChatGPT (`gpt-6.2-sol`) and Gemini (`gemini-4-neon`) again, for a rewording both
agree on, then applied. One neutral question for the three (the English meaning, the current
sentence, what the count includes and who the subjects are), then each was shown the other's
answer (`output/translation/ai/2026-12-13_three_r{1,2}_{chatgpt,gemini}.md`).

| Sentence | ChatGPT | Gemini | Applied |
|---|---|---|---|
| es "Contando el reloj de bolsillo, en su zona había exactamente **1** más." | first "aparte de ella, había exactamente 1 ocupante" plus a second sentence on what is counted; shown the other's, keeps the current sentence: "ocupante" is someone, not a watch | first "compartió su zona con exactamente 1 ocupante"; shown the other's, "en su zona había exactamente 1 ocupante más" (the imperfect) | nothing: they disagree on "ocupante" |
| ro "În zona sa nu mai era **nicio** pisică femelă." (and "mai erau exact 2 ...") | first "în afară de personajul care vorbește, nu se afla nicio ..."; shown the other's, accepts it and picks it | "Nu își împărțea zona cu **nicio** pisică femelă." / "Își împărțea zona cu exact **2** pisici femele.": "nu mai era" reads as "no longer", and "mai" as if a speaking tom were a female cat | the two agreed: "Nu își împărțea zona cu nicio ...", "Își împărțea zona cu exact N ..." for every count of the others of a sex or a look, in every story (`ro_statements.dart`) |
| pl "Każdy pan był na krawędzi planszy." (pan/pani for elves, reindeer, a penguin) | "postać męska / postać żeńska" | "męska postać / żeńska postać"; shown the other's, accepts the order after the noun (a category label) | "postać męska", "postać żeńska" (feminine: "każda", "żadnej innej", "2 inne postacie męskie"; `pl_grammar.dart`, `pl_names.dart`); the lesson line "Dokładnie 1 inna postać męska" through `{one:maninny}` |

The Spanish line stays for the native read (TODO 142). Tests:
`test/lang/midday_rewordings_test.dart`. Two models agreeing is not a native speaker.

**The Romanian line, overridden by the owner (2026-12-13, a Romanian speaker):** the count of
the others of a sex or a look is now "Era în aceeași zonă cu încă o pisică." / "... cu încă un
motan."; several "Era în aceeași zonă cu încă 2 pisici." / "... cu încă 2 motani."; none "Nu mai
era nicio altă pisică în zona ei." / "Nu mai era niciun alt motan în zona sa." The cats counted
are "motan"/"motani" only when every one is a tom, else "pisică"/"pisici"; "pisică femelă" is
dropped from this sentence (it stays in the other sentences that name only the females). The other stories take the same sentence with their own nouns ("încă o fată",
"niciun alt personaj", "nicio altă persoană"); the area is "zona ei" for a female speaker, "zona
sa" otherwise (the agent's reading of the owner's two examples). The "Își împărțea zona cu ..."
of the table above is gone (`ro_statements.dart`, `Others`).

## Cat names (2026-12-14, the ChatGPT review)

**Why:** the owner, a Romanian speaker, rejected the Romanian Bianca, Ema, Ionuț, Iris, Jasmina
and Jimmy (they read as people's names or do not suit a cat) and asked: "Please review all the
names with chatgpt, in all the languages" (TODO.md, "Owner 2026-12-14"). The goal in the
owner's words: typical, gentle pet-cat names of the language, the right letter and sex, not
people's names. ChatGPT (`gpt-6.2-sol`) was given each list with those constraints (one female
and one male per letter A to L, short, not rude, no near-duplicates, no cartoon trademarks, the
looks of Amber, Inky, Luna, Biscuit and Kipper), then once more with the agent's doubts; the
agent decided where the two rounds differed. Answers:
`output/translation/ai/cat_names_<lang>.md` and `cat_names_<lang>_2.md`. The final lists of all
ten: `output/scratch/cat_names_all.txt`; the tables: `lib/engine/cat_names.dart` (the English
(UK) keys) and `lib/engine/lang/<lang>/<lang>_cat_names.dart`. No case, pack or book changed:
the cases keep the people's names and a cat's name is laid on in Cats mode only. Two rounds of
one model are not a native speaker.

| Language | ChatGPT, round 1 | Round 2 (after the doubts) | The agent's decision |
|---|---|---|---|
| English (UK) | 16 changes: Ace, Buster, Cleo, Cosmo, Duke, Earl, Flint, Gus, Hercules, "Inky Rose", Ivor, King... | kept the looks' names (Amber, Inky, Luna, Biscuit, Casper, Kipper); Ellie, Freya, Gracie, Josie, Alfie, Dexter, Ernie, Freddie, George, Harvey went for Ebony, Fluffy, Goldie, Jewel, Acorn, Dusty, Echo, Felix, Gizmo, Hobbes | round 2, but Felix (the cartoon and the cat food) became Fudge and Hobbes (the comic) Humbug. Cleo and Gus were out: people's names of the game |
| English (US) | 17 changes (Empress, Grizzly, Hoss, Jeeves, Lancelot...) | Apricot, Blossom, Cookie, Eclair, Fifi, Goldie, Honey, Inky; Dusty, Elmo, Figaro, Hobbes, Jet | round 2, but the trademarks went: Binx to Biscuit, Elmo to Echo, Figaro to Fudge, Hobbes to Hopper. Koda and Gizmo kept (ChatGPT: everyday pet names) |
| German | 19 changes (Erbse, Eisbär, Gräfin, Hexe, Jackpot, Kürbis, Lord...) | Amber, Engelchen, Fee, Goldie, Honey, Ivy; Dino, Elmo, Fips, Hobbes, Indy, Jolly, Keks | round 2, but Elmo became Erdnuss and Hobbes Happy (trademarks) |
| Spanish | 15 changes (Avellana, Bola, Gofre, Káiser, Limón, Kitty to Kira...) | Bolita, Fresa, Galleta, Isla, Joyita; Duende, Ébano, Gordito, Humo, Iglú, Kiwi, Lince; Kitty kept | round 2 as it is |
| French | 15 changes (Idylle, Ketchup, Héros, Kika, Lune...) | Amande, Étoile, Ivoire, Jolie, Lune; Domino, Éclair, Galopin, Hibou, Indigo, Jazz, Kiwi; Kitty and Balou kept | round 2 as it is |
| Italian | 18 changes (Arancia, Baffetta, Hera, Horus, Iside, Ketchup, Luppolo...) | kept Bianca and Iris; Edera, Fufi, Goccia, Honey, Jolly, Kitty; Dado, Elfo, Grillo, Happy, Inchiostro, Jazz | round 2, but Bianca became Baffetta and Iris Iside (round 1): the very kind of name the owner rejected in Romanian |
| Polish | 17 changes with their forms (Astra, Atos, Etna, Hera...) | Aksamitka, Bułka, Drobinka, Eklerka, Figa, Gwiazdka, Herbatka, Jagódka; Apsik, Drops, Elf, Hrabia, Imbir, Jeżyk, Karmel, Lukier; Bonifacy and Filemon kept as classic | round 2, but Bonifacy became Bąbel (round 1: with Filemon the pair is the cartoon) and Hektor stayed (Hrabia declines unsurely, "o hrabi"); the forms in `pl_people.dart` |
| Portuguese (Brazil) | 14 changes, and I moved to P (Pantufa, Pudim); Eros, Ketchup | the letter kept: Imbuia, Ioiô; Eclipse for Eros, Kiwi for Ketchup; Canela, Flor, Goiaba, Havana; Biscoito, Cuscuz, Dengo, Fubá, Grude, Jiló | round 2 as it is |
| Portuguese (Portugal) | 12 changes (Abóbora, Atum, Índia, Iglu, Ketchup, Hórus...) | Amora, Bolinha, Gatuxa, Hortelã, Ilhota; Amendoim, Biscoito, Elfo, Grilo, Hobbit, Inhame, Lince; Kika and Kiko kept | round 2, but Hobbit (Tolkien) became Hórus (round 1) and Kiko Kiwi (Kika and Kiko too alike) |
| Romanian | 16 changes: the six rejected and Aurica, Aurel, Cleo, Cezar, Dora, Dino, Emil, Figaro, Gina, Gogu | asked on Elfă, Elvis, Iepurilă, Hera, Hector, Gălușcă, Arici: Eclipsă, Espresso, Isteț, Hamsie, Hoinar, Gogoșică, Amigo, and new F, I, J, K, L (Fundița, Iasomie, Jucăușa, Jeleu, Kebab, Lăbuța, Leuț) | Alună, Bomboană, Cireșica, Dunguța, Eclipsă, Fifi, Gogoșică, Hera, Iasomie, Jolie, Kitty, Luna / Amigo, Bulgăraș, Cărbunel, Dovlecel, Espresso, Fistic, Ghemotoc, Hoinar, Isteț, Jeleu, Kiko, Leuț. Hera kept (the owner did not reject it; Hamsie is odd), Fifi and Kiko kept (round 1), Kebab not taken |

Open: the owner's look at every list, and a native read of each (TODO 142). Iasomie is the
flower word for jasmine, not the name Jasmina; the owner may still find it too near.
