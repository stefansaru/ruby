/// What a translator and a reviewer need out of the game: every name there
/// is, every line of the lessons, real sentences of every kind, and the
/// review prompt made of them (docs/features/Translation.md). Pure Dart:
/// `tool/write_review.dart` writes the files, the tests of test/lang/ use
/// the same lists.
library;

import '../data/cases.dart';
import '../data/christmas.dart';
import '../data/more_settings.dart';
import '../data/settings.dart';
import '../data/title_words.dart';
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/glossary.dart';
import '../engine/lang/catalogue.dart';
import '../engine/lang/lang.dart';
import '../engine/lesson.dart';
import '../engine/model.dart';
import '../engine/story.dart';
import '../lessons/lessons.dart';
import '../lessons/telling.dart';

/// Every name a language must have an entry for: the objects, areas,
/// grids, places and title nouns of every setting (the ones that wait for
/// their drawings too), what the lessons and the glossary's pictures add,
/// the looks, the finds, the lost things, door and window, and the title
/// adjectives. Without [waiting], the places that wait for their drawings
/// and are in no pack (lib/data/more_settings.dart) are left out.
Set<(NameKind, String)> nameKeys({bool waiting = true}) => <(NameKind, String)>{
  for (final s in allSettings)
    if (waiting || !moreSettings.contains(s)) ...<(NameKind, String)>[
      (NameKind.place, s.id),
      for (final a in s.areas) (NameKind.area, a.name),
      for (final k in s.kinds) (NameKind.object, k.name),
      for (final g in s.gridNames) (NameKind.grid, g),
      for (final t in s.titles) (NameKind.titleNoun, t),
    ],
  for (final c in <CaseDef>[
    for (final l in lessons) parseCase(l.text),
    for (final t in glossary)
      if (TermPicture.of(t) != null) TermPicture.of(t)!.c,
  ]) ...<(NameKind, String)>[
    for (final a in c.areas) (NameKind.area, a.name),
    for (final k in c.kinds) (NameKind.object, k.name),
    if (c.grids.length > 1)
      for (final g in c.grids) (NameKind.grid, g.label),
  ],
  for (final t in <String>['hat', 'glasses', 'scarf']) (NameKind.trait, t),
  for (final f in <Find>[...detectiveFinds, ...catFinds])
    (NameKind.find, f.key),
  for (final l in lostThings) ...<(NameKind, String)>[
    (NameKind.lost, l),
    (NameKind.titleNoun, lostTitleNoun(l)),
  ],
  (NameKind.opening, 'door'),
  (NameKind.opening, 'window'),
  for (final a in <String>[...titleAdjectives, ...christmasTitleAdjectives])
    (NameKind.titleAdjective, a),
};

/// One line of a lesson as its English source has it.
class LessonLine {
  const LessonLine(this.lessonId, this.what, this.english);
  final String lessonId;

  /// "title", "teaches", "step 3 title", "step 3 text".
  final String what;
  final String english;
}

/// Every line of every lesson, in order.
List<LessonLine> lessonLines() => <LessonLine>[
  for (final lesson in lessons)
    ...() {
      final head = readHeader(lesson.text);
      return <LessonLine>[
        LessonLine(head.id, 'title', head.title),
        LessonLine(head.id, 'teaches', lesson.teaches),
        for (var i = 0; i < lesson.steps.length; i++) ...<LessonLine>[
          LessonLine(head.id, 'step ${i + 1} title', lesson.steps[i].title),
          LessonLine(head.id, 'step ${i + 1} text', lesson.steps[i].text),
        ],
      ];
    }(),
];

/// Every shipped case and lesson, with the story it is told in: each mode
/// its own pack (APP-UX-017). Until 2026-12-07 the Detective packs were
/// also told as cats and the cat pack was left out, so the review prompts
/// showed no real cats' climbing line or water rule.
Iterable<(CaseDef, Mode)> shippedTellings() sync* {
  for (final pack in casePacks.values) {
    for (final text in pack) {
      yield (parseCase(text), Mode.detective);
    }
  }
  for (final text in catPackCases) {
    yield (parseCase(text), Mode.cat);
  }
  for (final text in christmasPackCases) {
    yield (parseCase(text), Mode.christmas);
  }
  for (final mode in Mode.values) {
    for (final lesson in lessonsFor(mode)) {
      yield (lessonCase(lesson, mode), mode);
    }
  }
}

/// A real statement of a shipped case.
class Example {
  const Example(this.c, this.clue, this.mode);
  final CaseDef c;
  final Clue clue;
  final Mode mode;
}

/// Up to [each] statements of the shipped cases for every kind of
/// sentence ([kindOf]), chosen to differ in shape ([formOf]) and in story:
/// one with somebody in the silent place, one with a thing, one from
/// Christmas, when the cases have them.
Map<String, List<Example>> examplesByKind({int each = 3}) {
  // kind -> shape -> story -> the first statement seen.
  final seen = <String, Map<String, Map<String, Example>>>{};
  for (final (CaseDef c, Mode mode) in shippedTellings()) {
    final named = findOf(c, mode).named;
    // With the cats and somebody in the silent place a statement reads
    // as it does for the detective.
    if (mode == Mode.cat && named) continue;
    final story = mode == Mode.christmas
        ? 'christmas'
        : (named ? 'somebody' : 'a thing');
    for (final clue in <Clue>[...c.clues, ...c.extras]) {
      final shapes = seen.putIfAbsent(
        kindOf(clue),
        () => <String, Map<String, Example>>{},
      );
      if (shapes.length >= 24 && !shapes.containsKey(formOf(c, clue))) {
        continue;
      }
      shapes
          .putIfAbsent(formOf(c, clue), () => <String, Example>{})
          .putIfAbsent(story, () => Example(c, clue, mode));
    }
  }
  const stories = <String>['somebody', 'a thing', 'christmas'];
  final out = <String, List<Example>>{};
  for (final kind in seen.keys.toList()..sort()) {
    final shapes = seen[kind]!.values.toList();
    final picked = <Example>[];
    // Another shape and another story each time, as far as they go.
    for (
      var round = 0;
      round < stories.length && picked.length < each;
      round++
    ) {
      for (var i = 0; i < shapes.length && picked.length < each; i++) {
        final e = shapes[i][stories[(i + round) % stories.length]];
        if (e != null && !picked.contains(e)) picked.add(e);
      }
    }
    out[kind] = picked;
  }
  return out;
}

String _oneLine(String s) => s.replaceAll('\n', ' / ');

/// "- EN: ...", "  xx: ..." for one thing said in English and in [w]. For
/// English (UK) itself, which is the source, the line once.
String _pair(String label, String english, String said, Wording w) =>
    w.language == Language.enGb
    ? '- ${label.isEmpty ? '' : '($label) '}${_oneLine(english)}\n'
    : '- ${label.isEmpty ? '' : '($label) '}EN: ${_oneLine(english)}\n'
          '  ${w.language.code}: ${_oneLine(said)}\n';

const String _brief = '''
## What this is

You are asked to review a translation of a small puzzle game for phones.
You are a native speaker of the target language. Everything a player can
read is below, each line with its English source.

**The game.** A cosy mystery logic puzzle: something was lost. People
stand on a grid of squares, split into named areas (rooms). Each person
makes true statements about where they stood ("I was beside a table", "I
was in row 3"). The player places everyone. Exactly one person shared an
area with the lost thing (a ruby, a wallet...): that one found it. The same cases
are also told as cats looking for a hidden mouse, and, in a Christmas pack,
as a fixed cast of characters (Santa, an elf, a snowman...) looking for
something that got lost.

**The rules of the genre, in five lines.**
1. One person in each row and in each column of the grid, never two.
2. Some objects can be stood on (a stool, a rug); others block their
   square (a table, a tree).
3. Every statement is true (unless a case says exactly one is false).
4. Every word of a statement has ONE meaning: "beside" is directly above,
   below, left or right, in the same area, and never diagonal; "in a row
   above" is any higher row, not the next one; "alone" means nobody else in
   that area. The glossary section gives each meaning.
5. The player solves by knowing exactly which squares a sentence allows.

**The tone.** Cosy, friendly, plain. Short sentences and simple words that
a child of ten reads without help. No slang, no jokes that need
explaining, nothing frightening.

## What you may change, and what you may not

- You improve the WORDING: grammar, agreement, natural word order, the
  better word. Above all: is every form grammatical (gender, number, case,
  article, contraction)? The sentences are built by a program from tables
  of words, so a mistake in one table shows in hundreds of sentences.
- You never change the MEANING. What each statement means is checked by a
  machine against the rules; a translation that says "near" where the rule
  says "beside" gives a puzzle two answers. If the English itself seems
  wrong or unclear, say so in a note; do not repair it in the translation.
- One word for one thing, everywhere: the word chosen for "square", "row",
  "column", "area", "beside", "in front of", "alone with" and the others
  must be the same in every sentence, in the glossary and in the lessons.
- Keep as they are: the `**` marks (they make the key words bold: keep
  them round the same words), the square labels (B3), row numbers and
  column letters, the names of people (Anna, Ben; Santa, Mrs Claus, Tinsel,
  Juniper, Frosty, Ginger, Pebble, Noel: the first letter of a name is the
  letter on the grid), and anything inside curly brackets in the lessons.
- Area names are written on a narrow tab on a wall of the grid: a short
  name is better than an exact one.
''';

const String _closing = '''
## How to send corrections back

For every line you would change, quote the English source line and give the
corrected line, and say in a few words why:

    EN: She was beside a **table**.
    WAS: (the line as it is now)
    NOW: (your line)
    WHY: (agreement / wrong case / unnatural / wrong word for "beside" ...)

For a word in a table (an object, an area), give the key in English and
every form that must change. If one mistake repeats in many sentences,
report it once and say where it comes from ("every feminine object after
'beside' takes the wrong article").

Then answer three questions:
1. Is there a sentence a child of ten would not understand? Which?
2. Is any fixed word (square, row, column, area, beside, on, in front of,
   alone, alone with, edge, corner, diagonal, step) used in two different
   ways, or translated by two different words?
3. Would you ship this translation as it is, after the corrections above?
''';

/// The names of [kind] every language needs, in the order of their
/// English names.
List<String> _keys(NameKind kind, {bool waiting = true}) => <String>[
  for (final (NameKind k, String key) in nameKeys(waiting: waiting))
    if (k == kind) key,
]..sort();

const Map<NameKind, String> _kindTitles = <NameKind, String>{
  NameKind.object: 'Objects',
  NameKind.area: 'Areas (written on a narrow tab: keep them short)',
  NameKind.grid: 'Grids (the name above a grid when a case has two)',
  NameKind.place: 'Places (the line under a case in the list)',
  NameKind.trait: 'What people wear',
  NameKind.find: 'What a case is about',
  NameKind.lost: 'What is lost at Christmas',
  NameKind.opening: 'Door and window',
  NameKind.titleAdjective: 'Title words: adjectives',
  NameKind.titleNoun: 'Title words: nouns',
};

/// The review prompt for [language]: a brief for a native reader, then
/// everything the game says in that language beside its English.
String reviewPrompt(Language language) {
  final w = wordingOf(language);
  const en = english;
  final out = StringBuffer()
    ..writeln(
      '# Translation review: ${language.englishName} '
      '(${language.code})',
    )
    ..writeln(_brief)
    ..writeln(
      language == Language.enGb
          ? 'THIS FILE IS THE ENGLISH SOURCE ITSELF: every other language is '
                'translated from it. Review it as English: is each line '
                'plain, correct British English that says exactly one '
                'thing?\n'
          : 'Every line below is given as `EN:` (the English source) and '
                '`${language.code}:` (the translation to review).\n',
    );
  if (language != Language.enGb) out.write(worthANativeEye(language));

  // ---- fixed words ----
  out.writeln('## 1. The words of the screens\n');
  for (final s in catalogue()) {
    if (s.group != 'screen') continue;
    out.write(_pair(s.kind, s.say(en), s.say(w), w));
  }

  // ---- names ----
  out
    ..writeln('\n## 2. Names, with every form the sentences use\n')
    ..writeln(
      'Each name is given as it stands alone, then in each form '
      'the grammar needs (the label before a form is the name its '
      'translator gave it).\n',
    );
  for (final kind in NameKind.values) {
    out.writeln('### ${_kindTitles[kind]}\n');
    for (final key in _keys(kind)) {
      final forms = w
          .forms(kind, key)
          .entries
          .map((MapEntry<String, String> e) => '${e.key}: ${e.value}')
          .join('; ');
      out.writeln(
        language == Language.enGb
            ? '- ${en.name(kind, key)}  [$forms]'
            : '- EN: ${en.name(kind, key)}  →  '
                  '${language.code}: ${w.name(kind, key)}  [$forms]',
      );
    }
    out.writeln();
  }

  // ---- titles ----
  out.writeln('### Case titles: a few as they come out\n');
  for (final pack in <List<String>>[...casePacks.values, christmasPackCases]) {
    for (final text in pack.take(6)) {
      final head = readHeader(text);
      out.write(_pair('', head.title, w.caseTitle(head.id, head.title), w));
    }
  }

  // ---- statements ----
  out
    ..writeln('\n## 3. Statements: real sentences of every kind\n')
    ..writeln(
      'Up to three sentences from the cases the game ships, for '
      'each kind of statement. The same clue is said in English and in '
      'the translation.\n',
    );
  final examples = examplesByKind();
  final kinds = <String>{
    ...examples.keys,
    for (final s in catalogue())
      if (s.group == 'statement') s.kind,
  }.toList()..sort();
  for (final kind in kinds) {
    out.writeln('### $kind\n');
    final real = examples[kind] ?? const <Example>[];
    for (final e in real) {
      out.write(
        _pair(
          '${e.c.id}, ${e.mode.name}',
          stripLinks(en.clue(e.c, e.clue, e.mode)),
          stripLinks(w.clue(e.c, e.clue, e.mode)),
          w,
        ),
      );
    }
    if (real.isEmpty) {
      // No shipped case says it: from the fixed list.
      for (final s
          in catalogue()
              .where((Saying s) => s.group == 'statement' && s.kind == kind)
              .take(3)) {
        out.write(
          _pair(s.form, stripLinks(s.say(en)), stripLinks(s.say(w)), w),
        );
      }
    }
    out.writeln();
  }

  // ---- the lines of a case, hints ----
  out.writeln('## 4. The lines of a case, the rules and the hints\n');
  for (final group in <String>['case', 'hint']) {
    String? kind;
    for (final s in catalogue()) {
      if (s.group != group) continue;
      if (s.kind != kind) {
        kind = s.kind;
        out.writeln('\n### ${s.kind}\n');
      }
      out.write(_pair(s.form, s.say(en), s.say(w), w));
    }
  }

  // ---- glossary ----
  out.writeln('\n## 5. The glossary\n');
  for (final term in glossary) {
    out
      ..writeln('### ${en.termTitle(term.id)}\n')
      ..write(_pair('title', en.termTitle(term.id), w.termTitle(term.id), w));
    String? before;
    for (final mode in Mode.values) {
      final text = en.termText(term.id, mode);
      if (text == before) continue;
      before ??= text;
      out.write(_pair(mode.name, text, w.termText(term.id, mode), w));
    }
    final picture = TermPicture.of(term);
    if (picture != null) {
      out.write(
        _pair(
          'the sentence under its picture',
          stripLinks(en.clue(picture.c, picture.clue, Mode.detective)),
          stripLinks(w.clue(picture.c, picture.clue, Mode.detective)),
          w,
        ),
      );
    }
    out.writeln();
  }

  // ---- lessons ----
  out
    ..writeln('## 6. The lessons\n')
    ..writeln(
      'Thirteen lessons lead a new player through the game, one '
      'step at a time. Words in curly brackets are filled in by the game: '
      '{A}, {B}... are names; {V} is "the ruby", "the mouse" or what is '
      'lost; {culprit} is who the case looks for; {one}/{ones} are '
      '"person"/"people" or cats. Below, each step is shown as written '
      '(with its brackets) and then as a player of the detective story '
      'reads it.\n',
    );
  String? lessonId;
  for (final line in lessonLines()) {
    if (line.lessonId != lessonId) {
      lessonId = line.lessonId;
      out.writeln('\n### $lessonId\n');
    }
    final lesson = lessons.firstWhere(
      (Lesson l) => readHeader(l.text).id == line.lessonId,
    );
    final c = lessonCase(lesson, Mode.detective);
    out.write(
      _pair(line.what, line.english, w.lessonString(line.english, c.id), w),
    );
    final filled = withWording(w, () => lessonText(line.english, c));
    if (filled != w.lessonString(line.english, c.id)) {
      out.writeln('  as read: ${_oneLine(filled)}');
    }
  }
  out
    ..writeln('\n### What the brackets become\n')
    ..writeln('In the detective story, with the cats, and at Christmas.\n');
  for (final s in catalogue()) {
    if (s.group != 'lesson') continue;
    out.write(_pair('${s.kind}, ${s.form}', s.say(en), s.say(w), w));
  }

  out
    ..writeln('\n## 7. Every grammatical form\n')
    ..writeln(
      'A second file, `review_${language.code}_forms.md`, lists '
      'every shape of every statement (he and she, denied, one, a few '
      'and many, with a thing in the silent place, on two grids). Read it '
      'for agreement and endings; the sentences are stiff on purpose.',
    )
    ..writeln(_closing);
  return out.toString();
}

/// Every shape of every statement in [language] beside its English: the
/// catalogue's statements. In the detective's story all of them; in the
/// other stories only the ones that read differently there.
String reviewForms(Language language) {
  final w = wordingOf(language);
  const en = english;
  final out = StringBuffer()
    ..writeln(
      '# Every form of every statement: ${language.englishName} '
      '(${language.code})\n',
    )
    ..writeln(
      'Part two of `review_${language.code}.md`: read that one '
      'first. These sentences are made on one small fixed scene so that '
      'every shape the grammar can take is here once. Check agreement, '
      'endings, articles and contractions. Report as in part one.\n',
    );
  final base = <String, (String, String)>{};
  String? kind;
  String? telling;
  for (final s in catalogue()) {
    if (s.group != 'statement') continue;
    final cut = s.form.lastIndexOf('; ');
    final form = s.form.substring(0, cut);
    final told = s.form.substring(cut + 2);
    final pair = (stripLinks(s.say(en)), stripLinks(s.say(w)));
    final first = told == 'detective, a ruby';
    // At Christmas every name is another; what matters there is how the
    // lost thing and the looks are said, not a statement about one square.
    final clue = s.clue!;
    if (told.startsWith('Christmas') &&
        (clue is Is || (clue is Rel && clue.other != s.c!.silent))) {
      continue;
    }
    if (first) base['${s.kind}|${_shape(s)}'] = pair;
    // Said again in another story only when it reads differently there.
    if (!first && base['${s.kind}|${_shape(s)}'] == pair) continue;
    if (told != telling) {
      telling = told;
      kind = null;
      out.writeln('\n## Told as: $told\n');
    }
    if (s.kind != kind) {
      kind = s.kind;
      out.writeln('\n### ${s.kind}\n');
    }
    out.write(_pair(form, pair.$1, pair.$2, w));
  }
  return out.toString();
}

/// What tells two statements of the catalogue apart within their kind,
/// whatever story they are told in: the English sentence of the clue on
/// the detective's two grids would do, but the clue itself is simpler.
String _shape(Saying s) {
  String test(CellTest t) => switch (t) {
    Not(:final CellTest inner) => 'not ${test(inner)}',
    InArea(:final Set<int> areas) => 'in $areas',
    OnKind(:final int kind) => 'on $kind',
    BesideKind(:final int kind, :final int? exactly) => 'beside $kind $exactly',
    FrontOf(:final bool door) => 'front $door',
    InRow(:final int row) => 'row $row',
    InCol(:final int col) => 'col $col',
    InGrid(:final int grid) => 'grid $grid',
    OnBorder() => 'border',
    GridCorner() => 'corner',
    AreaCorner() => 'areacorner',
    Sees(:final int kind) => 'sees $kind',
    LineHas(:final int kind, :final bool row) => 'line $kind $row',
  };
  String sel(Selector s) => '${s.gender} ${s.trait} ${s.negate}';
  String clue(Clue c) => switch (c) {
    Is(:final int subject, test: final CellTest t) => 'is $subject ${test(t)}',
    Rel(
      :final int subject,
      :final int other,
      :final RelKind kind,
      :final int? a,
      :final int? b,
    ) =>
      'rel $subject $other $kind $a $b',
    Alone(:final int subject) => 'alone $subject',
    AloneWith(:final int subject, :final List<int> others) =>
      'alonewith $subject $others',
    Others(:final int subject, :final Selector who, :final int count) =>
      'others $subject ${sel(who)} $count',
    OnlyOne(:final int subject, test: final CellTest t) =>
      'only $subject ${test(t)}',
    AllOthers(:final int subject, test: final CellTest t) =>
      'except $subject ${test(t)}',
    Count(test: final CellTest t, :final int count) =>
      'count $count ${test(t)}',
    More(:final int more, :final int fewer) => 'more $more $fewer',
    Group(:final Selector who, test: final CellTest t) =>
      'group ${sel(who)} ${test(t)}',
    Negated(:final Clue inner) => 'false ${clue(inner)}',
  };
  return clue(s.clue!);
}

/// The area names that stand in two settings or more, with those
/// settings' ids: a language may say them differently in each ("Cabin" in
/// the forest and on the ship; brief of 2026-12-01).
Map<String, List<String>> sharedAreaNames() {
  final where = <String, List<String>>{};
  for (final s in allSettings) {
    for (final a in s.areas) {
      where.putIfAbsent(a.name, () => <String>[]).add(s.id);
    }
  }
  return <String, List<String>>{
    for (final key in where.keys.toList()..sort())
      if (where[key]!.length > 1) key: where[key]!,
  };
}

/// The kinds of line [worthANativeEye] picks for [language], each with
/// its test on an entry of the catalogue; the review prompts of
/// 2026-12-04 pick the same.
Map<String, bool Function(Saying)> nativeEyePicks(Language language) {
  bool denied(CellTest t) => t is Not;
  return <String, bool Function(Saying)>{
    'Counts of nought': (Saying s) => switch (s.clue) {
      Others(:final int count) || Count(:final int count) => count == 0,
      _ => false,
    },
    'A thing counted as one of those who speak': (Saying s) =>
        s.clue != null &&
        (s.form.contains('a wallet') || s.form.contains('Christmas')) &&
        switch (s.clue) {
          Count() || More() => true,
          Others(:final Selector who) =>
            who.gender == null && who.trait == null,
          _ => false,
        },
    'The cats: those counted, males and females': (Saying s) =>
        s.form.contains('cats, a mouse') &&
        switch (s.clue) {
          Count() || More() || Group() || Others() => true,
          _ => false,
        },
    'Christmas: characters, boys and girls': (Saying s) =>
        s.form.contains('Christmas') &&
        switch (s.clue) {
          Group(:final Selector who) || Others(:final Selector who) =>
            who.gender != null || who.trait != null,
          _ => false,
        },
    'A denied statement about everyone': (Saying s) => switch (s.clue) {
      Group(:final CellTest test) ||
      AllOthers(:final CellTest test) => denied(test),
      _ => false,
    },
    'The rule against touching': (Saying s) =>
        s.kind.contains('no-touch') ||
        (s.kind == 'the rules of a case' && !s.form.contains('empty')),
    if (language.languageCode == 'pl' || language.languageCode == 'ro')
      'Names in another case than the nominative': (Saying s) =>
          switch (s.clue) {
            Rel() || AloneWith() => true,
            _ => false,
          },
  };
}

/// "Forms most worth a native eye": a short section at the top of a
/// review prompt, chosen mechanically from the catalogue (2026-12-01): the
/// shapes where an agent's translation is most likely to read wrong. A
/// few of each: counts of nought, a thing counted as one of those who
/// speak, the cats' and the Christmas words for those counted, a denied
/// statement about everyone, the rule against touching, names in a case
/// other than the nominative (Polish, Romanian), and the room names a
/// language says differently from place to place.
String worthANativeEye(Language language, {int each = 3}) {
  final w = wordingOf(language);
  const en = english;
  final all = catalogue();
  final out = StringBuffer()
    ..writeln('## 0. Forms most worth a native eye\n')
    ..writeln(
      'Chosen by a program, not by a person: the kinds of sentence where '
      'a translation is most often wrong. Read these first; each comes '
      'again in its place below.\n',
    );
  final picks = nativeEyePicks(language);
  for (final entry in picks.entries) {
    out.writeln('### ${entry.key}\n');
    final shapes = <String>{};
    var n = 0;
    for (final s in all) {
      if (n >= each || !entry.value(s)) continue;
      // One of each kind and story.
      if (!shapes.add('${s.kind} ${s.form.split(';').last}')) continue;
      out.write(_pair(s.kind, s.say(en), s.say(w), w));
      n++;
    }
    out.writeln();
  }
  out.writeln('### Room names said differently from place to place\n');
  var any = false;
  for (final e in sharedAreaNames().entries) {
    final said = <String, List<String>>{};
    for (final place in e.value) {
      said
          .putIfAbsent(
            w.name(NameKind.area, e.key, place: place),
            () => <String>[],
          )
          .add(place);
    }
    if (said.length < 2) continue;
    any = true;
    out.writeln(
      '- EN: ${e.key}  →  ${language.code}: '
      '${said.entries.map((MapEntry<String, List<String>> s) => '${s.key} (${s.value.join(', ')})').join('; ')}',
    );
  }
  if (!any) out.writeln('None: one word in every place.');
  out.writeln();
  return out.toString();
}

/// What English (US) says differently from English (UK): every name,
/// every fixed word, every line of a case, a hint, the glossary and the
/// lessons that is not the same in both. The statements differ only
/// through the names in this list.
String englishDifferences() => variantDifferences(
  Language.enGb,
  Language.enUs,
  title: '# English (US) beside English (UK): every difference\n',
  intro:
      'The game is written in British English. American English is '
      'the same sentences with the words below changed. Each line gives '
      'the British word (which is also the key the cases store) and the '
      'American one. Please check: is each American word the natural one, '
      'and is any British word missing from this list that an American '
      'reader would stumble over? The full British text is in '
      '`review_en-GB.md`.\n',
  a: 'UK',
  b: 'US',
  statements: false,
);

/// What Portuguese (Portugal) says differently from Portuguese (Brazil),
/// as [englishDifferences] for the two Englishes (2026-12-01): pt-PT is
/// written as the Brazilian text with its own words, forms and lesson
/// lines, so its reviewer reads only what differs; the statements are
/// compared too, since their frames differ ("num", "a Anna").
String portugueseDifferences() => variantDifferences(
  Language.ptBr,
  Language.ptPt,
  title:
      '# Portuguese (Portugal) beside Portuguese (Brazil): every '
      'difference\n',
  intro:
      'European Portuguese is written as the Brazilian text with its own '
      'words and forms. Each line gives the Brazilian text (BR) and the '
      'European one (PT). Please check: is each European line natural '
      'European Portuguese, and is any Brazilian word or form missing from '
      'this list that a reader in Portugal would stumble over? The full '
      'Brazilian text is in `review_pt-BR.md`; the full European one in '
      '`review_pt-PT.md`.\n',
  a: 'BR',
  b: 'PT',
  statements: true,
);

/// Every difference between language [base] and its variant [variant].
String variantDifferences(
  Language base,
  Language variant, {
  required String title,
  required String intro,
  required String a,
  required String b,
  required bool statements,
}) {
  final gb = wordingOf(base);
  final us = wordingOf(variant);
  final out = StringBuffer()
    ..writeln(title)
    ..writeln(intro);
  var count = 0;
  void pair(String label, String x, String y) {
    if (x == y) return;
    count++;
    out.writeln(
      '- ${label.isEmpty ? '' : '($label) '}$a: ${_oneLine(x)}\n'
      '  $b: ${_oneLine(y)}',
    );
  }

  for (final kind in NameKind.values) {
    final before = count;
    out.writeln('\n## ${_kindTitles[kind]}\n');
    for (final key in _keys(kind)) {
      pair('', gb.name(kind, key), us.name(kind, key));
    }
    // A room said its own way in one place ("Hall" of a museum).
    if (kind == NameKind.area) {
      for (final e in sharedAreaNames().entries) {
        for (final place in e.value) {
          final x = gb.name(kind, e.key, place: place);
          final y = us.name(kind, e.key, place: place);
          if (x == gb.name(kind, e.key) && y == us.name(kind, e.key)) continue;
          pair('${e.key}, $place', x, y);
        }
      }
    }
    if (count == before) out.writeln('No difference.');
  }
  out.writeln('\n## People\n');
  final beforePeople = count;
  for (final m in christmasCast) {
    final person = Person(
      id: m.id,
      name: m.name,
      gender: m.male ? Gender.male : Gender.female,
    );
    pair('', gb.personName(person), us.personName(person));
  }
  if (count == beforePeople) out.writeln('No difference.');
  out.writeln('\n## Screens, lines of a case, hints, glossary\n');
  final beforeFixed = count;
  for (final s in catalogue()) {
    if (s.group == 'statement' || s.group == 'lesson') continue;
    pair('${s.group}: ${s.kind} ${s.form}'.trim(), s.say(gb), s.say(us));
  }
  if (count == beforeFixed) out.writeln('No difference.');
  out.writeln('\n## Lessons\n');
  final beforeLessons = count;
  final seen = <String>{};
  for (final line in lessonLines()) {
    if (!seen.add(line.english)) continue;
    pair(
      '${line.lessonId} ${line.what}',
      line.english,
      us.lessonString(line.english, line.lessonId),
    );
  }
  if (count == beforeLessons) out.writeln('No difference.');
  out.writeln('\n## Statements\n');
  if (statements) {
    final beforeStatements = count;
    for (final s in catalogue()) {
      if (s.group != 'statement') continue;
      pair('${s.kind}; ${s.form}', s.say(gb), s.say(us));
    }
    if (count == beforeStatements) out.writeln('No difference.');
    out.writeln();
  } else {
    out.writeln(
      'The sentence frames are the same in both. A statement reads '
      'differently only where it names something from the lists above '
      '("She was beside a **bin**." / "She was beside a **trash '
      'can**."), with "a" or "an" chosen for the American word.\n',
    );
  }
  out
    ..writeln('$count differences in all.')
    ..writeln(_closing);
  return out.toString();
}

// ---------------------------------------------------------------------
// One file for an AI reviewer (2026-12-01)
// ---------------------------------------------------------------------
//
// The owner gives the translations to Gemini or ChatGPT for a first read
// before a native person sees them. The full prompts above are 300 to
// 500 KB a language: too long for a chat. This one is a sample chosen to
// cover every kind of line once (one statement per kind, the hint walk,
// three lessons), with a prompt that asks for corrections in one table
// format the owner can paste back. Written by
// `dart run tool/write_review.dart ai`.

/// The languages of the AI review, in the order the owner asked for:
/// Romanian first, Brazilian Portuguese before the European, which is
/// shown as what it says differently.
const List<Language> aiReviewLanguages = <Language>[
  Language.ro,
  Language.fr,
  Language.es,
  Language.ptBr,
  Language.ptPt,
  Language.pl,
];

/// The lessons the AI review gives in full: the first case, the controls,
/// and the one that counts men and women, cats and characters.
const List<String> aiReviewLessons = <String>[
  'lesson-01',
  'lesson-02',
  'lesson-09',
];

/// What a language's own files already say is open (docs/features/
/// Translation.md, "Open"), so that the reviewer gives a view on it.
const Map<Language, String> _aiKnown = <Language, String>{
  Language.pl:
      '- At Christmas the Polish text still counts the cast as "pan/pani" '
      'and "postać" where the ruling asks for character/boy/girl (an open '
      'point): say which words you would use.\n'
      '- The line of a wrong square ("Wrong square: Ben and Anna are in '
      'row 2.") names both and needs no agreement: say if it reads well.',
  Language.ro:
      '- The line of a wrong square ("Wrong square: Ben and Anna are in '
      'row 2.") names both and needs no agreement: say if it reads well.',
};

/// One thing said, for the AI review: a label, its English, and how a
/// wording says it.
class _Said {
  const _Said(this.label, this.english, this.say);
  final String label;
  final String english;
  final String Function(Wording w) say;
}

String _cell(String s) => _oneLine(s).replaceAll('|', r'\|');

/// Writes the section of one language. For European Portuguese only what
/// differs from the Brazilian is written, with both beside the English.
class _AiSection {
  _AiSection(this.language)
    : w = wordingOf(language),
      base = language == Language.ptPt ? wordingOf(Language.ptBr) : null;

  final Language language;
  final Wording w;

  /// Brazilian Portuguese, when [language] is European Portuguese.
  final Wording? base;
  final StringBuffer out = StringBuffer();
  final Set<String> _seen = <String>{};

  bool get variant => base != null;
  String get code => language.code;

  /// The text of [s] in the base and in [w], or null when it is not to be
  /// written: the same in both (a variant), or said already.
  (String?, String)? _take(_Said s) {
    final said = s.say(w);
    final before = base == null ? null : s.say(base!);
    if (base != null && before == said) return null;
    if (!_seen.add('${s.english}\u0000${before ?? ''}\u0000$said')) {
      return null;
    }
    return (before, said);
  }

  void _none() => out.writeln(
    variant
        ? 'Nothing here differs from Portuguese (Brazil).\n'
        : 'Nothing here.\n',
  );

  /// "- (label) EN: ...", "  xx: ..." for each of [items].
  void pairs(Iterable<_Said> items) {
    var n = 0;
    for (final s in items) {
      final t = _take(s);
      if (t == null) continue;
      n++;
      final label = s.label.isEmpty ? '' : '(${s.label}) ';
      out.writeln('- ${label}EN: ${_oneLine(s.english)}');
      if (t.$1 != null) out.writeln('  pt-BR: ${_oneLine(t.$1!)}');
      out.writeln('  $code: ${_oneLine(t.$2)}');
    }
    if (n == 0) {
      _none();
    } else {
      out.writeln();
    }
  }

  /// A table of [items], with the label in the first column under [first].
  /// A key that is its English name (an object, an area) is not given
  /// twice: the table then has no key column.
  void table(String first, Iterable<_Said> items) {
    final taken = <(_Said, (String?, String))>[
      for (final s in items)
        if (_take(s) case final t?) (s, t),
    ];
    if (taken.isEmpty) {
      _none();
      return;
    }
    final keyed = taken.any(
      ((_Said, (String?, String)) r) => r.$1.label != r.$1.english,
    );
    final rows = <String>[
      for (final (_Said s, (String?, String) t) in taken)
        '${<String>[if (keyed) _cell(s.label), _cell(s.english), if (t.$1 != null) _cell(t.$1!), _cell(t.$2)].map((String c) => '| $c ').join()}|',
    ];
    out
      ..writeln(
        '|${keyed ? ' $first |' : ''} EN | ${variant ? 'pt-BR | ' : ''}'
        '$code |',
      )
      ..writeln('|${keyed ? '---|' : ''}---|${variant ? '---|' : ''}---|')
      ..writeln(rows.join('\n'))
      ..writeln();
  }

  String write(String terminology) {
    const en = english;
    final all = catalogue();
    out.writeln('# ${language.englishName} ($code)\n');
    if (variant) {
      out.writeln(
        'European Portuguese is written as the Brazilian text with its own '
        'words and forms. **In this section every item is shown only where '
        'Portugal differs from Brazil**, as EN (the source), pt-BR (the '
        'Brazilian text, reviewed in its own section) and pt-PT (the line '
        'to review). Review the pt-PT lines as European Portuguese, and '
        'say if a Brazilian word or form is left that a reader in Portugal '
        'would stumble over.\n',
      );
    } else {
      out.writeln(
        'Each item gives the English source (EN) and the translation to '
        'review ($code).\n',
      );
    }
    final known = _aiKnown[language];
    if (known != null) {
      out
        ..writeln('**Known open points** (give your view on them):\n')
        ..writeln(known)
        ..writeln();
    }

    // ---- terminology ----
    out.writeln("## $code 1. Terminology (the translator's table)\n");
    if (terminology.trim().isEmpty) {
      out.writeln('(Not supplied.)\n');
    } else if (terminology.split('\n').any((String l) => l.startsWith('|'))) {
      out
        ..writeln(terminology.trim())
        ..writeln();
    } else {
      out
        ..writeln('```text')
        ..writeln(terminology.trimRight())
        ..writeln('```\n');
    }

    // ---- forms most worth a native eye ----
    out.write(
      worthANativeEye(language).replaceFirst(
        '## 0. Forms most worth a native eye',
        '## $code 2. Forms most worth a native eye'
            '${variant ? ' (pt-PT in full, not as differences)' : ''}',
      ),
    );

    // ---- screens ----
    out.writeln('## $code 3. The words of the screens\n');
    table('Key', <_Said>[
      for (final s in all)
        if (s.group == 'screen') _Said(s.kind, s.say(en), s.say),
    ]);

    // ---- names ----
    out
      ..writeln('## $code 4. Names\n')
      ..writeln(
        'Each name as it stands alone (on a tab, a tile, in a list). The '
        'sentences in sections 5 to 8 show the forms the grammar makes of '
        'them. (The places that wait for their drawings and are in no '
        'pack yet are left out.)\n',
      )
      ..writeln('### Places (the line under a case in the list)\n');
    final shipped = <SettingDef>[
      for (final s in allSettings)
        if (!moreSettings.contains(s)) s,
    ];
    table('Key', <_Said>[
      for (final s in shipped)
        _Said(
          s.id,
          en.name(NameKind.place, s.id),
          (Wording w) => w.name(NameKind.place, s.id),
        ),
    ]);
    out.writeln(
      '### Areas, place by place (written on a narrow tab: short is '
      'better; the same order in both columns)\n',
    );
    final placed = <String>{};
    table('Place', <_Said>[
      for (final s in shipped)
        _Said(
          en.name(NameKind.place, s.id),
          <String>[for (final a in s.areas) en.name(NameKind.area, a.name)]
              .join(' · '),
          (Wording w) => <String>[
            for (final a in s.areas) w.name(NameKind.area, a.name, place: s.id),
          ].join(' · '),
        ),
    ]);
    for (final s in shipped) {
      for (final a in s.areas) {
        placed.add(a.name);
      }
    }
    final loose = <String>[
      for (final key in _keys(NameKind.area, waiting: false))
        if (!placed.contains(key)) key,
    ];
    if (loose.isNotEmpty) {
      out.writeln("### Areas of the lessons and the glossary's pictures\n");
      table('Key', <_Said>[
        for (final key in loose)
          _Said(
            key,
            en.name(NameKind.area, key),
            (Wording w) => w.name(NameKind.area, key),
          ),
      ]);
    }
    for (final (NameKind kind, String title) in <(NameKind, String)>[
      (NameKind.grid, 'Grids (the name above a grid when a case has two)'),
      (NameKind.object, 'Objects'),
      (NameKind.find, 'What a case is about'),
      (NameKind.lost, 'What is lost at Christmas'),
      (NameKind.trait, 'What people wear'),
      (NameKind.opening, 'Door and window'),
    ]) {
      out.writeln('### $title\n');
      table('Key', <_Said>[
        for (final key in _keys(kind, waiting: false))
          _Said(key, en.name(kind, key), (Wording w) => w.name(kind, key)),
      ]);
    }
    out.writeln('### Case titles: three of each pack\n');
    table('Case', <_Said>[
      for (final pack in <List<String>>[
        ...casePacks.values,
        christmasPackCases,
      ])
        for (final text in pack.take(3))
          () {
            final head = readHeader(text);
            return _Said(
              head.id,
              head.title,
              (Wording w) => w.caseTitle(head.id, head.title),
            );
          }(),
    ]);

    // ---- statements ----
    out
      ..writeln('## $code 5. Statements from the shipped cases\n')
      ..writeln(
        'One real statement of every kind (the kind is in brackets, with '
        'the story it is told in); the kinds that count people are given '
        "in the detective's story, with the cats and the mouse, and at "
        'Christmas. The link marks are left out here.\n',
      );
    pairs(<_Said>[
      for (final (String kind, String story, CaseDef c, Clue clue, Mode mode)
          in aiStatementSamples())
        _Said(
          '$kind; $story',
          stripLinks(en.clue(c, clue, mode)),
          (Wording w) => stripLinks(w.clue(c, clue, mode)),
        ),
    ]);

    // ---- hints and the lines of a case ----
    out
      ..writeln('## $code 6. Hints and the lines of a case\n')
      ..writeln(
        'A hint is told on the grid one reason at a time; a wrong '
        "placement is explained the same way. Said in the detective's "
        'story on one grid.\n',
      )
      ..writeln('### The hint walk\n');
    bool oneGrid(Saying s) => s.group == 'hint' && s.form == 'one grid';
    pairs(<_Said>[
      for (final s in all)
        if (oneGrid(s) && !s.kind.startsWith('a wrong placement'))
          _Said(s.kind, s.say(en), s.say),
    ]);
    out.writeln('### Wrong placements\n');
    pairs(<_Said>[
      for (final s in all)
        if (oneGrid(s) && s.kind.startsWith('a wrong placement'))
          _Said(s.kind, s.say(en), s.say),
      for (final s in all)
        if (s.group == 'case' && s.kind == 'on a wrong square')
          _Said('${s.kind}; ${s.form}', s.say(en), s.say),
    ]);
    out
      ..writeln(
        '### The silent one (lost thing, mouse, lost thing at Christmas), find by find\n',
      )
      ..writeln(
        'Its card for each thing a detective case or a cat case can be '
        'about and two of the lost things; the line when a case is solved '
        'for five of them; the rest for one of each story.\n',
      );
    final cards = <String>{
      for (final f in detectiveFinds) 'detective, ${f.key}',
      for (final f in catFinds) 'cats, ${f.key}',
      for (final l in lostThings.take(2)) 'Christmas, $l',
    };
    final some = <String>{
      'detective, ${detectiveFinds[0].key}',
      'cats, ${catFinds[0].key}',
      'Christmas, ${lostThings.first}',
    };
    final solved = <String>{
      ...some,
      'detective, ${detectiveFinds[1].key}',
      'cats, ${catFinds[3].key}',
    };
    pairs(<_Said>[
      for (final s in all)
        if (s.group == 'case' &&
            ((s.kind == 'the card of the silent one' &&
                    cards.contains(s.form)) ||
                (s.kind == 'the solved line' && solved.contains(s.form))))
          _Said(_short(s), s.say(en), s.say),
      for (final s in all)
        if (some.contains(s.form) &&
            ((s.group == 'case' &&
                    (s.kind == 'the name on the card of the silent one' ||
                        s.kind == 'on a wrong square, the silent one')) ||
                s.group == 'hint'))
          _Said(_short(s), s.say(en), s.say),
    ]);
    out.writeln('### The rules of a case, and a card\n');
    pairs(<_Said>[
      for (final s in all)
        if (s.group == 'case' &&
            ((s.kind == 'the rules of a case' &&
                    !s.form.startsWith('two grids')) ||
                s.kind == 'what someone wears, on their card'))
          _Said('${s.kind}; ${s.form}', s.say(en), s.say),
    ]);

    // ---- glossary ----
    out
      ..writeln('## $code 7. The glossary\n')
      ..writeln(
        'Each word of the glossary: its title, its explanation in the '
        "detective's story, and for the first four terms whose text "
        'counts people also with the cats and at Christmas (the rest '
        'change the same words the same way). The sentence under its '
        'picture is a statement like those of section 5.\n',
      );
    // The other stories' texts differ only in who is counted: four terms
    // show them, the rest the detective's text alone.
    var told = 0;
    for (final term in glossary) {
      final id = term.id;
      final others =
          told < 4 &&
          Mode.values.any(
            (Mode m) => en.termText(id, m) != en.termText(id, Mode.detective),
          );
      if (others) told++;
      out.writeln('### ${en.termTitle(id)}\n');
      pairs(<_Said>[
        _Said('title', en.termTitle(id), (Wording w) => w.termTitle(id)),
        for (final mode in Mode.values)
          if (mode == Mode.detective ||
              (others &&
                  en.termText(id, mode) != en.termText(id, Mode.detective)))
            _Said(
              mode.name,
              en.termText(id, mode),
              (Wording w) => w.termText(id, mode),
            ),
      ]);
    }

    // ---- lessons ----
    out
      ..writeln(
        '## $code 8. Lessons ${aiReviewLessons.map((String l) => int.parse(l.split('-').last)).join(', ')} in full\n',
      )
      ..writeln(
        'Words in curly brackets are filled in by the game: {A}, {B} are '
        'names; {V} is "the ruby", "the mouse" or what is lost; {culprit} '
        'is who the case looks for; {one}/{ones} "person"/"people" or the '
        "cats' word; {sq:C2} the name of a square. Keep each bracket "
        'exactly. What they become is listed after the lessons. (A line '
        'said twice is given once.)\n',
      );
    for (final id in aiReviewLessons) {
      final lesson = lessons.firstWhere(
        (Lesson l) => readHeader(l.text).id == id,
      );
      final c = lessonCase(lesson, Mode.detective);
      out.writeln('### $id: ${readHeader(lesson.text).title}\n');
      pairs(<_Said>[
        for (final line in lessonLines())
          if (line.lessonId == id)
            _Said(
              '$id ${line.what}',
              line.english,
              (Wording w) => w.lessonString(line.english, c.id),
            ),
      ]);
    }
    out.writeln('### What the brackets become\n');
    pairs(<_Said>[
      for (final s in all)
        if (s.group == 'lesson')
          _Said('${s.kind}, ${s.form}', s.say(en), s.say),
    ]);
    return out.toString();
  }
}

/// A short label for a line about the silent one: its English already
/// says which thing it is about.
String _short(Saying s) =>
    '${s.kind.replaceAll(' of the silent one', '').replaceAll(', the silent one', '').replaceAll(', for the silent one', '').replaceAll('the silent one', 'it')}; ${s.form.split(', ').first}';

/// The statements of the AI review: one real statement of each kind from
/// the shipped cases, the stories taken in turn from kind to kind; the
/// kinds that count people in the detective's story, with the cats and
/// the mouse, and at Christmas, since each says who is counted its own
/// way. A kind no shipped case says comes from the catalogue. Each is
/// (kind, story, case, clue, mode).
List<(String, String, CaseDef, Clue, Mode)> aiStatementSamples() {
  const stories = <String>[
    'detective, a ruby',
    'detective, a thing',
    'cats, the mouse',
    'cats, a thing',
    'Christmas',
  ];
  const counting = <String>{
    'others in the area: everyone',
    'others in the area: men',
    'every one of a group: everyone',
    'exactly N people ...',
    'more in one area than in another',
  };
  // kind -> story -> the first statement seen.
  final seen = <String, Map<String, Example>>{};
  for (final (CaseDef c, Mode mode) in shippedTellings()) {
    final find = findOf(c, mode);
    final story = switch (mode) {
      Mode.christmas => 'Christmas',
      Mode.cat => find.key == 'mouse' ? 'cats, the mouse' : 'cats, a thing',
      Mode.detective =>
        find.key == 'ruby' ? 'detective, a ruby' : 'detective, a thing',
    };
    for (final clue in <Clue>[...c.clues, ...c.extras]) {
      seen
          .putIfAbsent(kindOf(clue), () => <String, Example>{})
          .putIfAbsent(story, () => Example(c, clue, mode));
    }
  }
  final all = catalogue();
  final kinds = <String>{
    ...seen.keys,
    for (final s in all)
      if (s.group == 'statement') s.kind,
  }.toList()..sort();
  final out = <(String, String, CaseDef, Clue, Mode)>[];
  for (var i = 0; i < kinds.length; i++) {
    final kind = kinds[i];
    final there = seen[kind] ?? const <String, Example>{};
    final wanted = counting.contains(kind)
        ? <String>['detective, a ruby', 'cats, the mouse', 'Christmas']
        : <String>[
            for (var k = 0; k < stories.length; k++)
              stories[(i + k) % stories.length],
          ];
    var any = false;
    for (final story in wanted) {
      final e = there[story];
      if (e == null) continue;
      out.add((kind, story, e.c, e.clue, e.mode));
      any = true;
      if (!counting.contains(kind)) break;
    }
    if (!any) {
      // No shipped case says it: the first of the catalogue.
      final s = all.firstWhere(
        (Saying s) => s.group == 'statement' && s.kind == kind,
      );
      final told = s.form.substring(s.form.lastIndexOf('; ') + 2);
      final mode = told.startsWith('Christmas')
          ? Mode.christmas
          : (told.startsWith('cats') ? Mode.cat : Mode.detective);
      out.add((kind, '$told, made for the review', s.c!, s.clue!, mode));
    }
  }
  return out;
}

/// The section of [language] in the AI review, with the translator's
/// [terminology] table (read from the language's source by the tool).
String aiReviewSection(Language language, {String terminology = ''}) {
  final section = _AiSection(language);
  return withWording(section.w, () => section.write(terminology));
}

/// The note for the owner at the top of an AI review file: which file
/// goes to which assistant, and how the answer comes back. [one] is the
/// language of a one-language file, null for the file of all of them.
String aiOwnerNote(Language? one) {
  final perLanguage = aiReviewLanguages
      .map((Language l) => '`review_ai_${l.code}.md`')
      .join(', ');
  final out = StringBuffer()
    ..writeln(
      '> **For the owner, not for the AI.** Written by '
      '`dart run tool/write_review.dart ai`; regenerate rather than edit.',
    )
    ..writeln('>');
  if (one == null) {
    out
      ..writeln(
        '> - **Gemini** (large context): upload this whole file, '
        '`review_all_languages.md`, and send: *Please follow the '
        'instructions in this file.* It holds all six languages.',
      )
      ..writeln(
        '> - **ChatGPT**: use one file per language instead, in a new chat '
        'each: $perLanguage. Upload it (or paste it if it fits) with the '
        'same sentence.',
      );
  } else {
    out
      ..writeln(
        '> - This file holds **${one.englishName} (${one.code})** only, for '
        '**ChatGPT** (or any assistant): upload it in a new chat (or paste '
        'it if it fits) and send: *Please follow the instructions in this '
        'file.*',
      )
      ..writeln(
        '> - For **Gemini**, `review_all_languages.md` holds all six '
        'languages in one file.',
      );
    if (one == Language.ptPt) {
      out.writeln(
        '> - Portugal is shown as its differences from Brazil: review '
        '`review_ai_pt-BR.md` first.',
      );
    }
  }
  out
    ..writeln('> - When the AI stops for length it says so: type **continue**.')
    ..writeln(
      "> - **Bring the answer back:** paste the AI's correction tables, "
      'verdict and terminology list into the chat with Claude, saying which '
      'language. Claude finds where each line comes from (a word table, a '
      "sentence frame, a lesson line) and applies it; the AI's answer is "
      'advice, not a native review (APP-L10N-003 stays Partial until a '
      'person has read the language).',
    );
  if (one == null || one == Language.ro) {
    out.writeln(
      '> - **Romanian:** you read it natively; you may want to review the '
      'Romanian ${one == null ? 'section' : 'file'} yourself first, then '
      'compare with what the AI says (or give the AI only the others).',
    );
  }
  out
    ..writeln(
      '> - This is a sample sized for a chat. The complete lists (every '
      'name with all its forms, every lesson line, every statement form) '
      'are in `review_<code>.md` and `review_<code>_forms.md`.',
    )
    ..writeln();
  return out.toString();
}

/// The instructions for the AI reviewer, at the top of every AI review
/// file. [one] as for [aiOwnerNote].
String aiReviewerBrief(Language? one) {
  final cast = christmasCast.map((CastMember m) => m.name).join(', ');
  final which = one == null
      ? 'This file holds six languages, in this order: '
            '${aiReviewLanguages.map((Language l) => '${l.englishName} (${l.code})').join(', ')}. '
            'For each one in turn, be a native-speaker editor of that '
            'language.'
      : 'This file holds one language: ${one.englishName} (${one.code}). '
            'Be a native-speaker editor of it.';
  return '''
# Instructions for the reviewer

You are a native-speaker editor of games for children and families, asked to review the translation of a small puzzle game for phones. $which Everything a player reads is sampled below, each line beside its English source. Your job is to find what a native speaker would change, and to say it in the table format at the end of these instructions.

## The game

A cosy mystery logic puzzle: something was lost. People stand on a grid of squares split into named areas (rooms). Each person makes a statement about where they stood ("I was beside a table", "I was in row 3"). The player places everyone; exactly one person was in the same area as the lost thing (a ruby, a wallet...), and that one found it. The same cases are also told as cats looking for a hidden mouse (cat mode), and a Christmas pack has a fixed cast of characters looking for something that got lost.

Rules of the genre: one person in each row and each column; some objects can be stood on (a stool, a rug), others block their square (a table, a tree); every statement is true (unless a case says exactly one is false).

## The audience and the tone

Players from about ten years old, and their parents and grandparents. Cosy, friendly and plain: short sentences, simple everyday words a ten-year-old reads without help. No slang, no jokes that need explaining, nothing frightening, no crime words (nothing is stolen: things are lost and found).

## How the text is made

The sentences are built by a program from tables of words (names of objects and areas, with their gender and forms) and sentence frames. So one wrong word or ending in a table repeats in hundreds of sentences: report it once, at its source ("the object *necklace*: wrong gender", "every statement *beside* + feminine object: wrong article"), not once per sentence.

## What you must NOT change

1. **The meaning.** Every statement has exactly one meaning, checked by a machine; the player solves by knowing exactly which squares a sentence allows. "Beside" is directly above, below, left or right, in the same area, never diagonal (never "near"); "in a row above" is any higher row, not only the next; "alone" means nobody else in that area; "alone with" means only those two in the area; "exactly 2" means no more and no fewer. A word that loosens or tightens a meaning gives a puzzle two answers or none. If the English itself looks wrong or unclear, do not repair it in the translation: put it under "Notes on the English".
2. **People's names**: Anna, Ben, Cora and the others, and the Christmas cast: $cast. The first letter of a name is the letter on its token on the grid. Do not translate them, not even Santa (the owner decides that separately; you may note what children call Santa in the language).
3. **The `**bold**` marks**: keep them round the words that carry the same meaning as the bold English words.
4. **Links `[[id|word]]`** (in some lines): the part before the `|` is an id and stays exactly as it is; the visible word after it may change.
5. **Placeholders in curly brackets**: `{A}`, `{B}`, `{V}`, `{V:acc}`, `{culprit}`, `{one}`, `{ones}`, `{sq:C2}` and the others stay exactly as they are, including the part after a colon. If the grammar needs another form there, say so in "Why".
6. **Square names**: a square is named by its column and then its row, with numbers, as in English "column 2, row 3" (in the language's own words for column and row). Keep that shape and the numbers; never letters, never "B3".
7. **Numbers and counts.**

## What to check

- **Grammar and agreement in every form**: gender, number, case, articles, contractions, the verb with its subject, the past tense with the speaker's gender, the noun after a number.
- **Natural wording**: would a native writer of a children's puzzle book say it this way?
- **One word for one thing**, everywhere within a language (statements, hints, glossary, lessons). Each language starts with its translator's terminology table: check that it is followed, and that its choices are good. Above all the words for **square**, **beside**, **alone with**, **statement** and **hint**; also row, column, area, in front of, edge, corner, diagonal, step. A better word goes in "Terminology changes", not line by line.
- **Who is counted, by story** (the owner's ruling): the detective's story says person/people, man, woman; cat mode says cat(s), male(s), female(s), and where the hidden mouse is counted together with the cats, no noun or a neutral one ("animal"), because the mouse is not a cat; the Christmas story says character(s), boy(s), girl(s) (owner, 2026-12-08; friend(s) until then).
- **Typography**: French: a no-break space before `:` `;` `?` `!` and inside « », the typographic apostrophe ’ (if you cannot see whether a space is a no-break space, say so rather than guess); Spanish: opening ¿ and ¡; Romanian: ș and ț with a comma below (never ş ţ with a cedilla), and „…” quotes; Polish: „…” quotes; Portuguese: the spelling of Brazil or of Portugal as the section says.
- **Length**: area names sit on a narrow tab, so a short name is better there. Buttons wrap, so do not shorten other words to save space.

## How to answer

Work on **one language at a time**, in the order of the file, and give for each exactly this:

```
## <Language> (<code>)

### Corrections

| Key or English source | Current | Corrected | Why |
|---|---|---|---|
| menuLabel | (the line as it is now) | (your line) | (agreement / wrong case / unnatural / wrong word for "beside" ...) |

### Verdict

**ready** / **needs fixes** / **poor**: two or three sentences why.

### Terminology changes

- square: current word → proposed word: why (or "None.")

### Notes on the English

(only if needed)
```

- In the table put **only lines that need a change**. Do not list lines that are fine.
- In the first column give the key when the item has one (`menuLabel`, `lesson-02 step 3 text`, an object's or area's English name), otherwise the English sentence.
- Keep the marks, links and placeholders in "Corrected". Write `\\|` for a `|` inside a cell.
- For a word from a table (an object, an area) that is wrong, give its English name and the corrected word or the form that is wrong, once.
- When your answer is getting too long, stop at the end of a table row and write: **STOPPED FOR LENGTH: next is <language>, <section>. Type "continue".** When the owner types continue, go on from there without repeating anything.
- Do not summarise the file, do not rewrite lines that are fine, and do not invent lines that are not in the file.

''';
}

/// An AI review file: the note for the owner, the instructions for the
/// reviewer, then a section per language of [languages]. [terminology]
/// holds each language's terminology table, read from its source.
String aiReviewFile(
  List<Language> languages, {
  Map<Language, String> terminology = const <Language, String>{},
}) {
  final one = languages.length == 1 ? languages.single : null;
  final out = StringBuffer()
    ..writeln(
      one == null
          ? '# Translation review for an AI: all languages\n'
          : '# Translation review for an AI: ${one.englishName} '
                '(${one.code})\n',
    )
    ..write(aiOwnerNote(one))
    ..writeln('---\n')
    ..write(aiReviewerBrief(one));
  for (final language in languages) {
    out
      ..writeln('---\n')
      ..write(
        aiReviewSection(language, terminology: terminology[language] ?? ''),
      );
  }
  out
    ..writeln('---\n')
    ..writeln(
      'End of the file. Answer as the instructions above say, one '
      'language at a time.',
    );
  return out.toString();
}

/// The lesson table of a new language, ready to fill: every English line
/// once, with an empty text. Dart source, to be saved as the language's
/// lesson file (docs/process/AddingALanguage.md).
String lessonTemplate(String name) {
  String quote(String s) => s.contains("'") ? '"$s"' : "'$s'";
  final out = StringBuffer()
    ..writeln('/// The lessons. Keyed by the English line, exactly as')
    ..writeln('/// tool/write_lessons.py has it, placeholders included; a')
    ..writeln('/// line that reads differently in one lesson gets a second')
    ..writeln("/// entry keyed 'lesson-03|<the line>'. A test fails when a")
    ..writeln('/// line is missing here or is no longer a line of the')
    ..writeln('/// lessons.')
    ..writeln('// dart format off')
    ..writeln('// ignore_for_file: lines_longer_than_80_chars')
    ..writeln('library;')
    ..writeln()
    ..writeln('const Map<String, String> $name = <String, String>{');
  final seen = <String>{};
  String? lessonId;
  for (final line in lessonLines()) {
    if (line.lessonId != lessonId) {
      lessonId = line.lessonId;
      out.writeln('  // ---- $lessonId ----');
    }
    if (!seen.add(line.english)) continue;
    out
      ..writeln('  ${quote(line.english)}:')
      ..writeln("      '',");
  }
  out.writeln('};');
  return out.toString();
}
