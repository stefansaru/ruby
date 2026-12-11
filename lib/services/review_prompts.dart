/// The translation review prompts for an AI chatbot, with the context of
/// every string (owner, 2026-12-04; docs/features/Translation.md, "The
/// review prompts"): a context primer pasted first with English
/// screenshots, then one file per language, each with its own
/// screenshots. Every string comes with where the player reads it (screen
/// > spot), how much fits there at 360 dp, its English, its current text
/// and a real example from the shipped cases. Pure Dart:
/// `dart run tool/write_review.dart prompts` writes the files, and
/// test/screens/review_shots_test.dart renders the pictures they name.
library;

import '../data/cases.dart';
import '../data/christmas.dart';
import '../data/more_settings.dart';
import '../data/settings.dart';
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/glossary.dart';
import '../engine/lang/base.dart';
import '../engine/lang/catalogue.dart';
import '../engine/lang/lang.dart';
import '../engine/lang/where_seen.dart';
import '../engine/lesson.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/story.dart';
import '../lessons/lessons.dart';
import '../lessons/telling.dart';
import 'translation.dart';

/// The folder the prompts are written to, under the project.
const String reviewPromptsDir = 'output/prompts/all_translation_review_prompts';

/// The languages reviewed: every one on the menu but the source. English
/// (US) and European Portuguese are shown as what they say differently
/// from English (UK) and Brazilian Portuguese.
const List<Language> reviewedLanguages = <Language>[
  Language.enUs,
  Language.fr,
  Language.es,
  Language.pl,
  Language.ptBr,
  Language.ptPt,
  Language.ro,
  // Owner, 2026-12-07: "please translate to German and Italian".
  Language.de,
  Language.it,
];

/// The English pictures sent with the primer, in `images/`: file name and
/// what it shows. Rendered by test/screens/review_shots_test.dart.
const List<(String, String)> primerShots = <(String, String)>[
  ('01_main_page.png', 'Main page: the name of the game and the three doors'),
  (
    '02_case_list.png',
    'Case list of the Detective door: top bar, the tab row (Tutorial and six '
        'levels), case rows (title, grey line), the bottom button',
  ),
  (
    '03_case_screen.png',
    'Case screen: the case title in the top bar, the grid with the area '
        "tabs, the card of the lost thing and the people's cards with "
        'their statements',
  ),
  (
    '04_hint_panel.png',
    'Case screen with a hint: the hint strip under the top bar, its text, '
        'count and buttons; the grid marks the squares it speaks of',
  ),
  (
    '05_object_card.png',
    'Glossary: the cards of the objects (what can be stood on, what blocks)',
  ),
  ('06_glossary.png', 'Glossary: the cards of the words, title and text'),
  ('07_menu.png', 'The three-dots menu'),
  ('08_lesson.png', 'A lesson: the walkthrough strip under the top bar'),
  ('09_solved_card.png', 'A solved case: the stamp, the line, the button'),
];

/// The pictures of each language, in `images/<code>/`.
const List<(String, String)> languageShots = <(String, String)>[
  ('01_main_page.png', 'the main page and its three doors'),
  ('02_case_screen.png', 'a case: title, area tabs, cards and statements'),
  ('03_hint_panel.png', 'the same case with a hint open'),
  ('04_menu.png', 'the three-dots menu'),
];

/// The language a variant is reviewed against: what it says differently.
Language? reviewBaseOf(Language language) => switch (language) {
  Language.enUs => Language.enGb,
  Language.ptPt => Language.ptBr,
  _ => null,
};

const String _table = '| Key or English source | Current | Corrected | Why |';

// ---------------------------------------------------------------------
// The primer and the index
// ---------------------------------------------------------------------

/// The context primer: pasted first into a new chat, with the English
/// pictures of [primerShots] attached.
String reviewPrimer() {
  final shots = primerShots
      .map(((String, String) s) => '- `images/${s.$1}`: ${s.$2}')
      .join('\n');
  final cast = christmasCast.map((CastMember m) => m.name).join(', ');
  return '''
# Translation review of a phone game: the context

I am going to ask you to review the translations of a small puzzle game for phones, one language at a time. This first message explains the game, the rules of the review and the answer I need. Please read it and the attached screenshots, answer only "Ready", and wait for the first language.

## The game

**Ruby Detective Sudoku** (a working title) is a cosy detective logic puzzle. No murder, no victim, nothing frightening. People stand on a grid of squares split into named areas (rooms): exactly one person in each row and in each column. Each person makes one or more statements about where they stood ("I was beside a table", "I was in row 3"); every statement is true, unless a case says exactly one is false. The player places everyone. Exactly one person was alone in an area with the thing the case is about: that one is the answer.

Three modes, each behind its own door on the main page, told with the same rules:

- **Detective**: something was lost (a ruby, a wallet...); the one person alone with it found it.
- **Cats**: something was hidden (a mouse, a ball of wool...); the one cat alone with it found it.
- **Christmas**: something was lost (a star, a present...); one of a fixed cast of twelve found it: $cast. Santa and Mrs Claus are said in each language's own words (the owner's ruling); the others keep their English names.

Around the cases: hints that explain one step at a time on the grid, a glossary of the words with one meaning each, and fifteen lessons that teach the game step by step.

## The screenshots

The attached pictures are the English game at the size of the narrowest phone it supports (360 dp wide). Each string in the language files says where it is shown, with the same names:

$shots

## The audience and the tone

Players from about ten years old, and their parents and grandparents. Cosy, friendly and plain: short sentences, everyday words a child of ten reads without help. No slang, no jokes that need explaining, no crime words at all: nothing is stolen, things are lost and found.

## The rules of the review

1. **One meaning per word.** Every statement has exactly one meaning, checked by a machine; the player solves by knowing exactly which squares a sentence allows. "Beside" is directly above, below, left or right, in the same area, never diagonal (never "near"); "in a row above" is any higher row, not only the next; "alone" means nobody else in that area; "exactly 2" means no more and no fewer. The words for square, row, column, area, beside, on, in front of, alone, alone with, edge, corner, diagonal, step, statement and hint are each translated by ONE word, the same in every sentence, hint, glossary card and lesson. Never change a meaning; if the English looks wrong, say so in a note instead.
2. **Keep the marks.** `**bold**` stays round the words that carry the same meaning as the bold English words. In `[[id|word]]` the id before the `|` stays exactly as it is; the visible word after it may change. The same for the links of an area, `[[area:N|word]]`, and of the water, `[[water:N|word]]`: a tap on the word lights those squares, so the link stays round the words that name that area or that water, and the number is never changed. Placeholders in curly brackets (`{A}`, `{V}`, `{culprit}`, `{one}`, `{ones}`, `{sq:C2}`...) stay exactly as they are; if the grammar needs another form there, say so in "Why".
3. **Never exceed the limit.** Each string gives where it is shown and its limit at 360 dp: "about N characters" for buttons, tabs, titles, menu items and door labels, or "wraps freely" for running text. A correction must fit its limit. Where the current text already does not fit, say so and propose a shorter one.
4. **The sentences are built from tables** of words (objects and areas with their gender and forms) and sentence frames: one wrong ending in a table repeats in hundreds of sentences. Report it once, at its source ("the object *necklace*: wrong gender").
5. **Settled by the owner: do not question these, do not propose to undo them.** The list is in the section "Settled, not to be fixed" below. Check only that each language says them correctly and naturally; a row that would undo one is not wanted.
6. **Check** grammar and agreement in every form (gender, number, case, articles, the past tense with the speaker's gender), natural wording for a children's puzzle book, and the language's typography (French no-break space before `: ; ? !`, Spanish ¿ ¡, Romanian ș ț with a comma below, „…” quotes in Polish and Romanian).

## Settled, not to be fixed

The owner's rulings. They hold in every language; each says why. Report a row only where a language words one of them wrongly or clumsily, never to change the ruling itself.

Ruled on 2026-12-07:

- **Nothing is stolen in any mode.** Detective is lost and found: "The lost ruby.", "Ben found the ruby on the rug in the Hall.", "the one who found the ruby". No thief, stolen, took, theft or robbery words in any language (no "voleur", "ladrón", "złodziej", "ladrão", "hoț", "Dieb", "ladro"). *Why:* a kinder story for children and for the age rating.
- **"People", never "suspects"**, for those on the grid (cats are "cats", the Christmas cast "characters"). *Why:* no one is suspected of anything when nothing is stolen.
- **The bookcase is a TALL bookcase** (drawn standing up), the small bookshelf "small", the bush a "berry bush", the flower bush a "flower bush". *Why:* two object names one could take for each other give a statement two readings.
- **The toy rack** ("teddy rack" in English) and the **Toy Workshop** area keep their names. *Why:* chosen so that no object name holds another's or its area's word.
- **An area's tab is the room's whole name** ("Nap Room" is "Cameră de somn", never a cut "Somn"; "Sala de siesta", not "Siesta"). Kept on purpose: Spanish Loading Bay "Carga" ("zona" is the game's word for an area), Spanish "Fogata", the words a shop or station puts on its sign (Rental Hut "Location", "Verleih", "Noleggio", "Închirieri"; Ski Lift "Départ", "Embarque"; Bus Stop "Arrêt", "Ponto"), the sleeper "Couchettes", "Cușete", Italian "Cantuccio". *Why:* a tab names a place; a cut word reads as an activity, not a room. Tabs longer than the tab's room are known and are checked on a phone: do not shorten a tab by cutting the room's noun.
- **One is IN the bathtub**, in every mode and language: "in the bathtub", "în cadă", "dans la baignoire", "in der Badewanne", "nella vasca", "en la bañera", "w wannie", "na banheira"; its card says "People can be in it." (Christmas: "Characters can be in it."). *Why:* one sits in a bath, not on it.
- **Cats may sit on statues** (on the plinth), as on a big rock; people may not. *Why:* the owner: cats do.
- **Romanian "pe sanie"** (and "pe sania de lemn"): a person or a Christmas character is ON the sleigh and the toboggan; every other vehicle stays "în". **Romanian "în cafenea"**, never "în sala de cafenea", for the Cat Cafe's Cafe Room. *Why:* how Romanian says it; "în sanie" reads as inside a box, "sala de cafenea" as a room inside a café.
- **A rule line names a kind of object in the plural when the case has two or more of it** ("Cats can sit on every object except the potted plants.", "Reindeer stay only in the Yard, never on the sleighs."), the singular with one; and **a rule line names only objects the piece could reach** (an object wholly inside the areas a rule already bars is not named). *Why:* the singular with two on the grid reads as if one of them were allowed; naming an unreachable object says nothing. A noun said only in the plural, or a mass noun, keeps its one word.
- **Tappable words.** Statements, rule lines and the solved line carry link marks round the names of objects, areas, the water and glossary terms: `[[id|word]]`, `[[area:N|word]]`, `[[water:N|word]]`. Keep every mark exactly, the id and number untouched, round the words that name the same thing (the whole name, or the noun with its article where the grammar joins them). *Why:* a tap on the word lights its squares or opens its card.
- **"Grid", never "map"; "case", never "puzzle" or "level"**, for the board and for one puzzle. *Why:* one word for one thing, the word of the game's rules.
- **The list of languages** is in the player's own order, alphabetical by English name until the player drags it; each language under its own name. *Why:* the owner's ruling; not a wording matter.
- **The app's name under its icon is "Ruby"**, not translated. *Why:* a working title, the same in every store; not in these files.

Ruled earlier, settled too:

- **"Next to" and "beside" are two words.** "Next to" belongs to the rule against touching and includes diagonals ("No two were next to each other, not even diagonally"); "beside" is the same area, never diagonal. Both stay, each with its own word. *Why:* two meanings need two words.
- **In the Cats mode some things are "hidden", some "lost"** (the mouse is hidden, the ball of wool is lost): each thing its own word. *Why:* the story of each thing.
- **The long-object card keeps its wording** ("If someone is standing on one of the squares, it is considered "on" the bed, not "beside" the adjacent bed square."). *Why:* the owner's sentence of 2026-12-01.
- **Who is counted:** the detective's story counts person(s), man/men, woman/women; the cats cat(s), male(s), female(s) (said softly: tom / she-cat, "kocur/kotka", "motan/pisică", "matou/chatte", "gato macho/gata"); Christmas character(s), boy(s), girl(s) (Polish "pan/pani", "postać": accepted). With the cats a statement that counts the hidden mouse names it ("Counting the mouse, exactly 2 were in the Kitchen."). *Why:* cats and the Christmas cast are never "people".
- **Santa and Mrs Claus are said in each language's own words** (Père Noël / Mère Noël, Papá Noel / Mamá Noel, Papai Noel / Mamãe Noel, Pai Natal / Mãe Natal, Moș Crăciun / Doamna Crăciun, Mikołaj / Pani Mikołajowa, Weihnachtsmann / Frau Weihnachtsmann, Babbo Natale / Mamma Natale); the other ten keep their English names. *Why:* children know their own Santa; the letter on the disc stays.
- **The one object of its kind is "the"** ("She was on the boat."); with two or more, "a". *Why:* "a boat" with one boat on the grid sounds as if there were others.
- **A person or a Christmas character is IN a vehicle, a cat ON it.** *Why:* where each sits.
- **A name means the same thing in every language** as the English name and the drawing (the Fire Escape is a Balcony; the clock on a post is a street clock; the lamp a street lamp; the plant a potted plant; the kitchen object a worktop; the Open Ice is ice). *Why:* a statement is solved on what the player sees.
- **"That square is in the Hills"** (lesson 2), the square as subject. *Why:* "It is" read as the person.
- **The tick is a green tick** (Spanish "marca verde"); Spanish "contigua" for "next to". *Why:* the owner's choice.
- **Language by language:** Romanian "Bancă" for the Bank (the owner knows it is also "bench"); Romanian never says the bird in the diminutive ("pasăre de jucărie"); Romanian "mai sus / mai jos / mai la stânga / mai la dreapta decât X" without "pe un rând"; Romanian Attic "Mansardă", Boat House "Magazie". German case titles have no article (the 42-character limit). Italian says "su" for objects, "in" only for a box, a basket, a cat bed, a cat tunnel, a bathtub and a person in a vehicle. English says "on" for an area one is on ("on the Terrace", "on the Open Ice"). *Why:* each the owner's word on a reading that was wrong or unclear before.
- In the pictures the flags beside "Language" show as empty boxes: the test renderer has no emoji font, the phone shows the flags.

## How each language file is laid out

A table per section: **Key** (the name of the string, or the kind of sentence), **Where** (screen > spot), **Limit**, **English** (the source), **Current** (the translation to review) and **Example** (the same string filled in as a player sees it, with names and objects from the shipped cases; "—" when it reads as Current). Rows whose words are built by the game show a pattern on a small fixed scene (people Anna, Ben, Cora...) and, as the example, a real sentence from the cases.

## The answer I need, for each language

```
## <Language> (<code>)

### Corrections

$_table
|---|---|---|---|
| hintButton | (the line as it is now) | (your line) | (agreement / too long for its limit / unnatural / wrong word for "beside" ...) |

### Verdict

**ready** / **needs fixes** / **poor**: two or three sentences why.

### Terminology changes

- square: current word → proposed word: why (or "None.")

### Notes on the English

(only if needed)
```

- Put **only lines that need a change** in the table. Do not list lines that are fine, do not summarise, do not invent lines.
- In the first column give the Key when the row has one, otherwise the English sentence. Keep marks, links and placeholders in "Corrected". Write `\\|` for a `|` inside a cell.
- When your answer is getting too long, stop at the end of a row and write: **STOPPED FOR LENGTH: next is <section>. Type "continue".**

I will now send one language at a time, each with its own screenshots of the game in that language: look at them for text that is cut, overflows, or reads awkwardly in place.
''';
}

/// The index of the folder: the order of use and what to attach.
String reviewIndex() {
  final out = StringBuffer()
    ..writeln('# Translation review prompts, with context\n')
    ..writeln(
      'Written by `dart run tool/write_review.dart prompts` '
      '(docs/features/Translation.md, "The review prompts"); regenerate, '
      'do not edit. The pictures are rendered by the test suite: '
      '`RUBY_REVIEW_SHOTS=$reviewPromptsDir/images flutter test '
      'test/screens/review_shots_test.dart`.\n',
    )
    ..writeln('## Order of use, in ONE chat (ChatGPT, Claude)\n')
    ..writeln(
      '1. Paste `00_context.md` and attach '
      '${primerShots.map(((String, String) s) => '`images/${s.$1}`').join(', ')}. '
      'The chatbot answers "Ready".',
    );
  var step = 2;
  for (final language in reviewedLanguages) {
    final code = language.code;
    out.writeln(
      '${step++}. Paste `$code.md` (${language.englishName}) and attach '
      '${languageShots.map(((String, String) s) => '`images/$code/${s.$1}`').join(', ')}. '
      'When it stops for length, type **continue**.',
    );
  }
  out
    ..writeln()
    ..writeln('## Bring the answers back\n')
    ..writeln(
      "Paste each language's correction table, verdict and terminology "
      'list into the chat with Claude, saying which language. Claude finds '
      'where each line comes from (a word table, a sentence frame, a lesson '
      "line) and applies it. A chatbot's answer is advice, not a native "
      'review (TODO 142): a native speaker can read the same file later.\n',
    )
    ..writeln('## Notes\n')
    ..writeln(
      '- English (UK) is the source and has no file; English (US) and '
      'Portuguese (Portugal) show only what they say differently from '
      'English (UK) and Portuguese (Brazil). Send Portuguese (Brazil) '
      'before Portuguese (Portugal).\n'
      '- Each language file can also be pasted alone in a new chat: paste '
      '`00_context.md` first. A language file is about 50k to 70k tokens, '
      'so one chat holds the primer and two or three languages: when the '
      'chatbot says the chat is too long, or forgets the rules, start a new '
      'chat with `00_context.md` and its pictures again.\n'
      '- The full lists (every statement form) stay in '
      '`output/translation/review_<code>_forms.md`.',
    );
  return out.toString();
}

// ---------------------------------------------------------------------
// One language
// ---------------------------------------------------------------------

/// The shipped cases and the stories they are told in, without lessons.
List<(CaseDef, Mode)>? _shipped;

List<(CaseDef, Mode)> _shippedCases() => _shipped ??= <(CaseDef, Mode)>[
  for (final t in shippedTellings())
    if (!isLessonId(t.$1.id) && t.$1.solution != null) t,
];

/// A real case for [wants], or null when no shipped case is one.
CaseDef? realCaseFor(Wants wants) => realCasesFor(wants).firstOrNull;

/// The real cases for [wants], in the order of the packs.
Iterable<CaseDef> realCasesFor(Wants wants) sync* {
  for (final (CaseDef c, Mode mode) in _shippedCases()) {
    if (mode != wants.mode) continue;
    if (wants.find != null && findOf(c, mode).key != wants.find) continue;
    if (wants.grids != null && c.grids.length != wants.grids) continue;
    yield c;
  }
}

/// The example of [s] in [w]: said about the first real case it reads
/// differently for (a real case may happen to read as the fixed one), or
/// null.
String? realExample(Saying s, Wording w) {
  final on = s.on;
  final wants = s.wants;
  if (on == null || wants == null) return null;
  final fixed = s.say(w);
  for (final real in realCasesFor(wants).take(20)) {
    final said = on(w, real);
    if (said != fixed) return said;
  }
  return null;
}

/// A real statement naming each object and each area: (kind, key) ->
/// (case, clue, mode). An area is keyed "place|area".
Map<(NameKind, String), (CaseDef, Clue, Mode)>? _naming;

Map<(NameKind, String), (CaseDef, Clue, Mode)> _namingStatements() {
  final found = _naming;
  if (found != null) return found;
  final out = <(NameKind, String), (CaseDef, Clue, Mode)>{};
  for (final (CaseDef c, Mode mode) in _shippedCases()) {
    if (mode == Mode.cat) continue;
    for (final clue in c.clues) {
      if (clue is! Is) continue;
      final t = clue.test is Not ? (clue.test as Not).inner : clue.test;
      final key = switch (t) {
        OnKind(:final int kind) ||
        BesideKind(:final int kind) ||
        Sees(:final int kind) ||
        LineHas(:final int kind) => (NameKind.object, c.kinds[kind].name),
        InArea(:final Set<int> areas) when areas.length == 1 => (
          NameKind.area,
          '${c.setting}|${c.areas[areas.single].name}',
        ),
        _ => null,
      };
      if (key != null) out.putIfAbsent(key, () => (c, clue, mode));
    }
  }
  return _naming = out;
}

/// One row of a table.
class _Row {
  const _Row(this.key, this.where, this.english, this.say, [this.example]);
  final String key;
  final Where where;
  final String english;
  final String Function(Wording w) say;

  /// The filled example in a wording, or null.
  final String Function(Wording w)? example;
}

String _cell(String s) =>
    s.replaceAll('\r', '').replaceAll('\n', ' / ').replaceAll('|', r'\|');

class _File {
  _File(this.language)
    : w = wordingOf(language),
      base = reviewBaseOf(language) == null
          ? null
          : wordingOf(reviewBaseOf(language)!);

  final Language language;
  final Wording w;

  /// The language a variant is shown against, or null.
  final Wording? base;
  final StringBuffer out = StringBuffer();
  final Set<String> _seen = <String>{};
  int rows = 0;

  String get code => language.code;

  /// A second column of the base language, for European Portuguese (for
  /// English (US) the base is the English column itself).
  bool get baseColumn => base != null && base!.language != Language.enGb;

  /// A table of [items]. Where and Limit are columns when they differ
  /// from row to row; when every row shares them they are said once above
  /// the table, and the Example column is left out when no row has one.
  void table(Iterable<_Row> items, {bool ordered = false}) {
    final cells = <(_Row, String?, String, String)>[];
    for (final r in items) {
      final said = r.say(w);
      final before = base == null ? null : r.say(base!);
      if (base != null && before == said) continue;
      if (!_seen.add('${r.key}\u0000${r.english}\u0000$said')) continue;
      final example = r.example?.call(w);
      final shown = example == null || example.isEmpty || example == said
          ? '—'
          : example;
      cells.add((r, before, said, shown));
    }
    rows += cells.length;
    if (cells.isEmpty) {
      out.writeln(
        base == null
            ? 'Nothing here.\n'
            : 'Nothing here differs from ${base!.language.englishName}.\n',
      );
      return;
    }
    String where((_Row, String?, String, String) c) =>
        '${c.$1.where.place}\u0000${c.$1.where.limit}';
    final groups = <String, List<(_Row, String?, String, String)>>{};
    for (final c in cells) {
      groups
          .putIfAbsent(where(c), () => <(_Row, String?, String, String)>[])
          .add(c);
    }
    // A few places: a table each, the place said once above it. Many (the
    // words of the screens): one table with Where and Limit columns.
    if (ordered && groups.length > 1) {
      // In reading order (a lesson): where each kind of row is shown, then
      // one table.
      out.writeln('**Where:**\n');
      for (final group in groups.values) {
        final w = group.first.$1.where;
        out.writeln(
          '- rows like `${group.first.$1.key}`: ${w.place}. '
          '**Limit:** ${w.limit}.',
        );
      }
      out.writeln();
      _rows(cells, shared: true, said: false);
    } else if (groups.length <= 4) {
      for (final group in groups.values) {
        _rows(group, shared: true);
      }
    } else {
      _rows(cells, shared: false);
    }
  }

  void _rows(
    List<(_Row, String?, String, String)> cells, {
    required bool shared,
    bool said = true,
  }) {
    final first = cells.first.$1.where;
    final examples = cells.any(
      ((_Row, String?, String, String) c) => c.$4 != '—',
    );
    if (shared && said) {
      out.writeln(
        '**Where (every row):** ${first.place}. '
        '**Limit:** ${first.limit}.\n',
      );
    }
    final heads = <String>[
      'Key',
      if (!shared) ...<String>['Where', 'Limit'],
      'English',
      if (baseColumn) base!.language.code,
      'Current ($code)',
      if (examples) 'Example',
    ];
    out
      ..writeln('| ${heads.join(' | ')} |')
      ..writeln('|${'---|' * heads.length}');
    for (final (_Row r, String? before, String said, String shown) in cells) {
      final row = <String>[
        r.key,
        if (!shared) ...<String>[r.where.place, r.where.limit],
        r.english,
        if (baseColumn) before!,
        said,
        if (examples) shown,
      ];
      out.writeln('| ${row.map(_cell).join(' | ')} |');
    }
    out.writeln();
  }

  void section(String title, [String? intro]) {
    out.writeln('## $code $title\n');
    if (intro != null) out.writeln('$intro\n');
  }

  String write(String terminology) {
    const en = english;
    final all = catalogue();
    out
      ..writeln(
        '# ${language.englishName} ($code): translation review with '
        'context\n',
      )
      ..writeln(
        '> **Reminder:** the rules are those of the context message (tone '
        'for a child of ten, one meaning per word, keep `**bold**`, '
        '`[[link|word]]`, `[[area:N|word]]`, `[[water:N|word]]` and '
        '`{placeholders}`, never exceed the Limit, and the list "Settled, '
        'not to be fixed" is not questioned: only its wording is checked). '
        'Answer with the same table ($_table), then the verdict and the '
        'terminology changes. The attached screenshots show the game in '
        '${language.englishName}: '
        '${languageShots.map(((String, String) s) => '`images/$code/${s.$1}` (${s.$2})').join(', ')}. '
        'Look at them for text that is cut, overflows or reads awkwardly '
        'in place.\n',
      );
    if (base != null) {
      out.writeln(
        '**Only what ${language.englishName} says differently from '
        '${base!.language.englishName} is listed**'
        '${baseColumn ? ', with the ${base!.language.code} text beside it' : ''}'
        '. Review it as ${language.englishName}, and say if a word of '
        '${base!.language.englishName} is left that a reader would stumble '
        'over.\n',
      );
    }

    // ---- terminology ----
    section("1. Terminology (the translator's table)");
    if (base != null && terminology.trim().isEmpty) {
      out.writeln('As ${base!.language.englishName}.\n');
    } else if (terminology.trim().isEmpty) {
      out.writeln('(Not supplied.)\n');
    } else {
      out
        ..writeln('```text')
        ..writeln(terminology.trimRight())
        ..writeln('```\n');
    }

    // ---- screens ----
    section('2. The words of the screens');
    table(<_Row>[
      for (final s in all)
        if (s.group == 'screen')
          _Row(
            s.kind,
            whereOf(s)!,
            s.say(en),
            s.say,
            s.kind.startsWith('packLine') ? _packLine(s.kind) : null,
          ),
    ]);

    // ---- names ----
    section(
      '3. Names',
      'Each name as it stands alone. In a sentence the game makes the '
          'forms the grammar needs; the Example is a real statement that '
          'names it. Places that wait for their drawings are left out.',
    );
    final shipped = <SettingDef>[
      for (final s in allSettings)
        if (!moreSettings.contains(s)) s,
    ];
    out.writeln('### Places\n');
    table(<_Row>[
      for (final s in shipped)
        _Row(
          s.id,
          nameWhere[NameKind.place]!,
          en.name(NameKind.place, s.id),
          (Wording w) => w.name(NameKind.place, s.id),
        ),
    ]);
    final naming = _namingStatements();
    String Function(Wording)? named(NameKind kind, String key) {
      final e = naming[(kind, key)];
      if (e == null) return null;
      return (Wording w) => stripLinks(w.clue(e.$1, e.$2, e.$3));
    }

    out.writeln('### Areas, place by place\n');
    final placed = <String>{};
    table(<_Row>[
      for (final s in shipped)
        for (final a in s.areas)
          _Row(
            '${a.name} (${s.id})',
            nameWhere[NameKind.area]!,
            en.name(NameKind.area, a.name, place: s.id),
            (Wording w) => w.name(NameKind.area, a.name, place: s.id),
            named(NameKind.area, '${s.id}|${a.name}'),
          ),
    ]);
    for (final s in shipped) {
      for (final a in s.areas) {
        placed.add(a.name);
      }
    }
    final loose = <String>[
      for (final (NameKind k, String key) in nameKeys(waiting: false))
        if (k == NameKind.area && !placed.contains(key)) key,
    ]..sort();
    if (loose.isNotEmpty) {
      out.writeln("### Areas of the lessons and the glossary's pictures\n");
      table(<_Row>[
        for (final key in loose)
          _Row(
            key,
            nameWhere[NameKind.area]!,
            en.name(NameKind.area, key),
            (Wording w) => w.name(NameKind.area, key),
          ),
      ]);
    }
    for (final (NameKind kind, String title) in <(NameKind, String)>[
      (NameKind.grid, 'Grids'),
      (NameKind.object, 'Objects'),
      (NameKind.find, 'What a case is about'),
      (NameKind.lost, 'What is lost at Christmas'),
      (NameKind.trait, 'What people wear'),
      (NameKind.opening, 'Door and window'),
    ]) {
      out.writeln('### $title\n');
      table(<_Row>[
        for (final key in <String>[
          for (final (NameKind k, String key) in nameKeys(waiting: false))
            if (k == kind) key,
        ]..sort())
          _Row(
            key,
            nameWhere[kind]!,
            en.name(kind, key),
            (Wording w) => w.name(kind, key),
            named(kind, key),
          ),
      ]);
    }
    out.writeln('### The Christmas cast\n');
    table(<_Row>[
      for (final m in christmasCast)
        () {
          final person = Person(
            id: m.id,
            name: m.name,
            gender: m.male ? Gender.male : Gender.female,
          );
          return _Row(
            m.name,
            const Where(
              'Case screen',
              "a person's card > the name; in statements and hints",
              chars: 16,
              fit: 'one line, with what they wear and the square',
            ),
            en.personName(person),
            (Wording w) => w.personName(person),
          );
        }(),
    ]);
    out.writeln('### Case titles: three of each pack\n');
    table(<_Row>[
      for (final pack in <List<String>>[
        ...casePacks.values,
        christmasPackCases,
      ])
        for (final text in pack.take(3))
          () {
            final head = readHeader(text);
            return _Row(
              head.id,
              caseTitleWhere,
              head.title,
              (Wording w) => w.caseTitle(head.id, head.title),
            );
          }(),
    ]);

    // ---- statements ----
    section(
      '4. Statements',
      'One kind of statement a row (the kinds that count people once per '
          'story). English and Current are the pattern on a small fixed '
          'scene; the Example is a real statement of the same kind from '
          'the shipped cases, as a player reads it. Link marks are left '
          'out.',
    );
    table(<_Row>[
      for (final (String kind, String story, CaseDef c, Clue clue, Mode mode)
          in aiStatementSamples())
        () {
          final pattern = _pattern(all, kind, story, c, clue, mode);
          final real = !story.endsWith('made for the review');
          return _Row(
            '$kind; $story',
            whereOf(pattern)!,
            stripLinks(pattern.say(en)),
            (Wording w) => stripLinks(pattern.say(w)),
            real ? (Wording w) => stripLinks(w.clue(c, clue, mode)) : null,
          );
        }(),
    ]);
    out.writeln('### Forms most worth a native eye\n');
    final picks = nativeEyePicks(language);
    table(<_Row>[
      for (final entry in picks.entries)
        ...() {
          final shapes = <String>{};
          final rows = <_Row>[];
          for (final s in all) {
            if (rows.length >= 3 || !entry.value(s)) continue;
            if (!shapes.add('${s.kind} ${s.form.split(';').last}')) continue;
            rows.add(_row(s, '${entry.key}: ${s.kind}'));
          }
          return rows;
        }(),
    ]);

    // ---- the lines of a case ----
    section(
      '5. The lines of a case',
      'The card of the thing a case is about, the solved line, the rules, '
          'a card on a wrong square. English and Current are said about a '
          'fixed case; the Example about a real case of the same story.',
    );
    bool statementWrong(Saying s) =>
        s.kind.startsWith('on a wrong square: ') &&
        !_clashKinds.contains(s.kind.substring('on a wrong square: '.length));
    table(<_Row>[
      for (final s in all)
        if (s.group == 'case' &&
            !statementWrong(s) &&
            (s.kind != 'on a wrong square, the silent one' ||
                _firstFinds.contains(s.form)))
          _row(s, '${s.kind}; ${s.form}'),
    ]);
    out.writeln('### On a wrong square: a statement that does not fit\n');
    table(<_Row>[
      for (final s in all)
        if (s.group == 'case' &&
            statementWrong(s) &&
            s.form == 'she; detective')
          _row(s, s.kind),
    ]);
    out.writeln(
      '### Rule lines and object cards, said about shipped cases\n\n'
      "Lines the game builds from a case's own areas and objects: the cats' "
      'climbing line, the water rule, the Christmas rule lines and the lines '
      "of an object's card, one row for each shape, said about the first "
      'shipped case that has it (its id ends the key). A rule line names a '
      'kind of object in the plural when the case has two or more of it, '
      'and names only objects the piece could reach. The link marks '
      '`[[id|word]]` (objects), `[[area:N|word]]` (areas) and '
      '`[[water:N|word]]` (the water) are kept exactly: only the visible '
      'word after `|` may change.\n',
    );
    table(_realRuleRows());

    // ---- hints ----
    section(
      '6. Hints',
      'A hint is told on the grid one step at a time, in the strip under '
          'the top bar; a wrong placement is explained the same way. In the '
          "detective's story on one grid (on two grids only where it reads "
          'differently), then for the thing of each story.',
    );
    final oneGrid = <String, String>{
      for (final s in all)
        if (s.group == 'hint' && s.form == 'one grid') s.kind: s.say(en),
    };
    table(<_Row>[
      for (final s in all)
        if (s.group == 'hint' &&
            !s.kind.startsWith(_squareOutHe) &&
            (s.form == 'one grid' ||
                (s.form == 'two grids' &&
                    !s.kind.startsWith(_squareOut) &&
                    oneGrid[s.kind] != s.say(en))))
          _row(s, '${s.kind}; ${s.form}'),
    ]);
    out.writeln('### The thing of each story\n');
    table(<_Row>[
      for (final s in all)
        if (s.group == 'hint' && _firstFinds.contains(s.form))
          _row(s, '${s.kind}; ${s.form}'),
    ]);

    // ---- glossary ----
    section(
      '7. The glossary',
      'Each word: its title, its explanation in every story where it '
          'differs, and the statement under its picture.',
    );
    for (final term in glossary) {
      final id = term.id;
      final picture = TermPicture.of(term);
      out.writeln('### ${en.termTitle(id)}\n');
      table(<_Row>[
        for (final s in all)
          if (s.group == 'glossary' &&
              s.kind == id &&
              (s.form == 'title' ||
                  s.form == Mode.detective.name ||
                  s.say(en) != en.termText(id, Mode.detective)))
            _Row(
              '$id, ${s.form}',
              whereOf(s)!,
              s.say(en),
              s.say,
              s.form == Mode.detective.name && picture != null
                  ? (Wording w) => stripLinks(
                      w.clue(picture.c, picture.clue, Mode.detective),
                    )
                  : null,
            ),
      ]);
    }

    // ---- lessons ----
    section(
      '8. The lessons',
      'Every line of the fifteen lessons, as written with its {brackets}; '
          "the Example is the line as a player of the detective's story "
          'reads it. A line said twice is given once.',
    );
    String? lessonId;
    final lessonRows = <_Row>[];
    void flush() {
      if (lessonRows.isEmpty) return;
      table(lessonRows, ordered: true);
      lessonRows.clear();
    }

    for (final line in lessonLines()) {
      if (line.lessonId != lessonId) {
        flush();
        lessonId = line.lessonId;
        out.writeln('### $lessonId\n');
      }
      final lesson = lessons.firstWhere(
        (Lesson l) => readHeader(l.text).id == line.lessonId,
      );
      final c = lessonCase(lesson, Mode.detective);
      lessonRows.add(
        _Row(
          '${line.lessonId} ${line.what}',
          lessonLineWhere(line.what),
          line.english,
          (Wording w) => w.lessonString(line.english, c.id),
          (Wording w) => withWording(w, () => lessonText(line.english, c)),
        ),
      );
    }
    flush();
    out.writeln('### What the brackets become\n');
    table(<_Row>[
      for (final s in all)
        if (s.group == 'lesson') _row(s, '${s.kind}, ${s.form}'),
    ]);
    out.writeln(
      '---\n\nEnd of ${language.englishName}. Answer with the table, the '
      'verdict and the terminology changes.',
    );
    return out.toString();
  }

  /// A row of entry [s] of the catalogue, with its real example when it
  /// has one.
  _Row _row(Saying s, String key) => _Row(
    key,
    whereOf(s)!,
    s.say(english),
    s.say,
    s.on == null ? null : (Wording w) => realExample(s, w) ?? '',
  );

  /// The pack line of a real case of the story in [key] ("packLine 2,
  /// cat").
  String Function(Wording) _packLine(String key) {
    final mode = Mode.values.firstWhere(
      (Mode m) => key.endsWith(', ${m.name}'),
    );
    final text = mode == Mode.christmas
        ? christmasPackCases.first
        : casePacks.values.first.first;
    final head = readHeader(text);
    final size = head.sizes
        .map(((int, int) g) => '${g.$1}x${g.$2}')
        .join(' + ');
    return (Wording w) => w.packLine(head.setting, size, head.people, mode);
  }
}

/// Where a rule line is read.
const Where _ruleLineWhere = Where(
  'Case screen',
  'rules card above the statements, one rule a line',
);

/// Where a line of an object's card is read.
const Where _objectCardWhere = Where(
  'Case screen',
  'card of an object, opened by a tap on it or on its name > a line on '
      'who can be on it, in the mode being played',
);

/// The rule lines and object-card lines the game builds from a case's own
/// areas and objects, one row for each shape, each said about the first
/// shipped case that has it (2026-12-07: the cats' climbing line and the
/// Christmas rule lines with plurals, problem 127; the water link, problem
/// 121; the bathtub's "in" line, problem 118). The catalogue says them on
/// its fixed case, which has no furniture top, no sleigh and no bathtub.
List<_Row> _realRuleRows() {
  const en = english as WordingBase;
  final rows = <_Row>[];
  final seen = <String>{};
  final times = <String, int>{};
  void add(
    String label,
    CaseDef c,
    Where where,
    String Function(Wording) say, {
    String detail = '',
    int most = 1,
  }) {
    final n = times[label] ?? 0;
    if (n >= most || !seen.add('$label$detail')) return;
    times[label] = n + 1;
    rows.add(_Row('$label$detail; ${c.id}', where, say(en), say));
  }

  for (final (CaseDef c, Mode mode) in _shippedCases()) {
    if (mode == Mode.cat) {
      final climb = climbLine(c);
      if (climb != null) {
        final (ClimbForm form, List<int> kinds) = climb;
        final number = form == ClimbForm.every
            ? ''
            : kinds.any((int k) => severalOf(c, k))
            ? ', plural'
            : ', singular';
        add(
          "cats' climbing line, ${form.name}$number",
          c,
          _ruleLineWhere,
          (Wording w) => w.catsClimbLine(c),
        );
      }
      final rules = en.rules(c, mode);
      final water = rules.indexWhere((String l) => l.contains('[[$waterLink'));
      if (water >= 0) {
        add('the water rule, linked', c, _ruleLineWhere, (Wording w) {
          final said = w.rules(c, mode);
          return water < said.length ? said[water] : '';
        });
      }
    }
    for (final b in c.barred) {
      final line = barredLine(c, b);
      if (line.isEmpty) continue;
      final objects = line.kinds.isEmpty
          ? 'no object'
          : line.kinds.any((int k) => severalOf(c, k))
          ? 'objects, plural'
          : 'objects, singular';
      add(
        'rule line of ${b.rule.name}, ${line.only ? 'only' : 'kept out'}, '
        '$objects; ${mode.name}',
        c,
        _ruleLineWhere,
        (Wording w) => w.barredRule(c, b, mode),
      );
    }
    for (var k = 0; k < c.kinds.length; k++) {
      if (objectCount(c, k) == 0) continue;
      final name = c.kinds[k].name;
      for (final use in en.objectUses(c, k, mode)) {
        add(
          'object card, ${use.name}; ${mode.name}',
          c,
          _objectCardWhere,
          (Wording w) => w is WordingBase ? w.objectUse(use, mode, name) : '',
          // Two objects of each line: its "it" agrees with the noun.
          detail: '; $name',
          most: 2,
        );
      }
    }
  }
  // The card of an object one is in (the bathtub, problem 118), in the
  // glossary's words: its line and the line on its size.
  for (final o in inObjectKinds) {
    for (final mode in Mode.values) {
      for (final (String key, String Function(Wording) say)
          in <(String, String Function(Wording))>[
            ('objectSits', (Wording w) => w.objectSits(o, mode: mode)),
            ('objectCovers 2', (Wording w) => w.objectCovers(o, 2, mode: mode)),
          ]) {
        final label = '$key, $o; ${mode.name}';
        if (!seen.add(label)) continue;
        rows.add(
          _Row(label, screenWordWhere[key.split(' ').first]!, say(en), say),
        );
      }
    }
  }
  return rows;
}

/// The hints on a square a statement about others takes: said for her
/// on one grid only, forty of them (2026-12-04, to keep a file short
/// enough to paste: for him and on two grids the same frames).
const String _squareOut = 'a square taken by a statement about others';
const String _squareOutHe = '$_squareOut, he';

/// The stories' first things, whose hints are given: the other things
/// change only the name (their cards and solved lines are all given).
final Set<String> _firstFinds = <String>{
  'detective, ${detectiveFinds.first.key}',
  'cats, ${catFinds.first.key}',
  'Christmas, ${lostThings.first}',
};

/// The kinds of a wrong square that are not a statement.
const Set<String> _clashKinds = <String>{
  'shares a row',
  'shares a column',
  'touches',
  'touches the silent one',
  'no plain reason',
};

/// The telling of the catalogue a story of [aiStatementSamples] is told
/// in.
const Map<String, String> _tellingOf = <String, String>{
  'detective, a ruby': 'detective, a ruby',
  'detective, a thing': 'detective, a crown',
  'cats, the mouse': 'cats, a mouse',
  'cats, a thing': 'cats, a ball of wool',
  'Christmas': 'Christmas, a star',
};

/// The statement of the catalogue that is the pattern of the real [clue]
/// of [c]: the same kind and shape in the same story, else the same kind
/// in the same story, else the first of its kind.
Saying _pattern(
  List<Saying> all,
  String kind,
  String story,
  CaseDef c,
  Clue clue,
  Mode mode,
) {
  final statements = <Saying>[
    for (final s in all)
      if (s.group == 'statement' && s.kind == kind) s,
  ];
  final telling = _tellingOf[story];
  final form = formOf(c, clue);
  final two = form.isEmpty ? 'two grids' : '$form, two grids';
  for (final want in <String>[
    if (telling != null) ...<String>['$form; $telling', '$two; $telling'],
  ]) {
    for (final s in statements) {
      if (s.form == want) return s;
    }
  }
  final same = statements.where(
    (Saying s) => telling != null && s.form.endsWith('; $telling'),
  );
  if (same.isNotEmpty) return same.first;
  // Else one of the same story; with none, the real statement itself. A
  // Christmas pattern under a detective row made the English read "no
  // other friend" there (Spanish review, 2026-12-04; the game's own
  // sentence says "person").
  final storyWord = story.split(',').first;
  for (final s in statements) {
    if (s.form.contains('; $storyWord')) return s;
  }
  return Saying(
    'statement',
    kind,
    '$story, the real one',
    (Wording w) => w.clue(c, clue, mode),
    c: c,
    clue: clue,
  );
}

/// The parts of review file [text] of language [code], for a chatbot that
/// gives no answer to a whole file in time (Italian, 1800 s, 2026-12-07):
/// each part keeps the head of the file (title, reminder) and section 1, the
/// terminology table; sections 2 onwards are packed in order, a new part
/// begun when the next section would take a part over [limit] characters.
/// File name -> text, in order.
Map<String, String> reviewParts(String text, String code, {int limit = 90000}) {
  final heads = <int>[
    for (final m in RegExp(
      '^## ${RegExp.escape(code)} \\d+\\.',
      multiLine: true,
    ).allMatches(text))
      m.start,
  ];
  if (heads.length < 2) return <String, String>{'$code.md': text};
  final head = text.substring(0, heads.first);
  final sections = <String>[
    for (var i = 0; i < heads.length; i++)
      text.substring(heads[i], i + 1 < heads.length ? heads[i + 1] : null),
  ];
  final terminology = sections.first;
  final groups = <List<String>>[];
  var current = <String>[];
  var size = 0;
  for (final s in sections.skip(1)) {
    if (current.isNotEmpty && size + s.length > limit) {
      groups.add(current);
      current = <String>[];
      size = 0;
    }
    current.add(s);
    size += s.length;
  }
  if (current.isNotEmpty) groups.add(current);
  const end = '\n---\n\nEnd of';
  final out = <String, String>{};
  for (var i = 0; i < groups.length; i++) {
    final g = groups[i];
    final n = i + 1;
    final numbers = <String>[
      for (final s in g) RegExp(r'^## \S+ (\d+)\.').firstMatch(s)!.group(1)!,
    ];
    final titles = <String>[
      for (final s in g) s.split('\n').first.split('. ').skip(1).join('. '),
    ];
    var body = g.join();
    final cut = body.indexOf(end);
    if (cut >= 0) body = body.substring(0, cut);
    out['${code}_part$n.md'] =
        '$head'
        "> This is part $n of ${groups.length} of this language's file: "
        'section${numbers.length > 1 ? 's' : ''} ${numbers.join(', ')} '
        '(${titles.join('; ')}). The terminology table is repeated in each '
        'part. Review only what this part holds; answer with the same table, '
        'the verdict for this part and the terminology changes.\n\n'
        '$terminology${body.trimRight()}\n\n---\n\nEnd of part $n of '
        '${groups.length}. Answer with the table, the verdict and the '
        'terminology changes.\n';
  }
  return out;
}

/// The review file of [language], with the translator's [terminology]
/// table (read from the language's source by the tool).
String reviewLanguageFile(Language language, {String terminology = ''}) {
  final file = _File(language);
  return withWording(file.w, () => file.write(terminology));
}
