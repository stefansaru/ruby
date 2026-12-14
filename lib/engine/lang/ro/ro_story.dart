/// Romanian: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and the
/// "How to play" sheet of the books.
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../atoms.dart';
import '../../clue.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'ro_names.dart';
import 'ro_statements.dart';

mixin RoStory on WordingBase, RoNames, RoCommon {
  /// The mouse's card is headed "Șoricel", as the ruby's is "Rubin"
  /// (tutorial audit B1, owner 2026-12-03).
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    if (p != c.silent) return personName(c.people[p]);
    return capital(thingOf(findOf(c, mode)).noun.sg);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "**Rubinul pierdut.** Exact o persoană este în aceeași zonă cu
  /// rubinul." (the owner's English of 2026-12-07, problems 109 and 110;
  /// "Rubinul furat" from 2026-12-02; agent draft, TODO 142).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final t = thingOf(find);
    final who = christmas(c)
        ? 'unul dintre personaje'
        : (cats(c, mode) ? 'o pisică' : 'o persoană');
    // "cu rubinul" added: ChatGPT review + agent, 2026-12-06.
    return '**${capital(t.noun.def)} ${t.what}.** Exact $who este în '
        "aceeași ${term('area', 'zonă')} cu ${t.noun.def}.";
  }

  /// "**Dana** a găsit pisoiul în **dormitor**, pe pat.", "**Ben** a găsit
  /// rubinul pe **hol**, pe covor.": who, the find, its area, and the
  /// object on the find's square when there is one (GEN-075; owner,
  /// 2026-12-05, problem 95: "X a gasit Y in Z pe/in Q", approved). Until
  /// 2026-12-07 (owner, problems 109 and 110) the detective's thing was
  /// taken FROM its object: "**Ben** a luat rubinul în **hol**, de pe
  /// covor."; from 2026-12-03 (problem 48) until 2026-12-05 the area itself
  /// said "from": "**Anna** a luat coroana din **piscină**."
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final taker = personName(c.people[c.answerIn(pos)]);
    final t = thingOf(findOf(c, mode));
    final at = c.cells[pos[c.silent]];
    var on = '';
    if (at.kind >= 0) {
      final prep = roOnPrep(c, at.kind, mode);
      // "pe o trapă" when the board has two (GEN-074; owner, 2026-12-13,
      // input/solved_a_hatch.png: as the statements say it).
      final n = objectNoun(c, at.kind);
      final one = onlyOne(c, at.kind);
      on = ', $prep ${one ? theObject(n) : roAn(n)}';
    }
    return '**$taker** ${t.did} ${t.noun.def} ${inAreaPlain(c, at.area)}$on.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    // "persoană", not "suspect"; "Niciodată două ..."; the find "nu are o
    // afirmație proprie" (owner, 2026-12-06 (review walkthrough)).
    final (each, never, last, answer) = switch (mode) {
      // The owner's English of 2026-12-07 (problems 109 and 110; "Ce a
      // fost furat ... este hoțul: l-a luat." from 2026-12-02). Agent
      // draft, TODO 142.
      Mode.detective => (
        'Fiecare persoană',
        'Niciodată două persoane',
        'Lucrul **pierdut** nu are o afirmație proprie: caută-l',
        'Singura persoană din aceeași zonă este cea care l-a **găsit**.',
      ),
      Mode.cat => (
        'Fiecare pisică',
        'Niciodată două pisici',
        '**Șoricelul**, sau orice altceva este ascuns ori pierdut, nu are o '
            'afirmație proprie: caută-l',
        'Singura pisică din aceeași zonă este cea care l-a **găsit**.',
      ),
      Mode.christmas => (
        'Fiecare personaj',
        'Niciodată două personaje',
        // ChatGPT + Gemini review, 2026-12-06: a noun for "l-a găsit".
        'Lucrul **pierdut** nu are o afirmație proprie: caută-l',
        'Singurul personaj din aceeași zonă este cel care l-a **găsit**.',
      ),
    };
    final read =
        '**Citește.** $each spune unde a fost. Toate afirmațiile sunt '
        'adevărate, în afară de cazurile în care o regulă spune că una este '
        'falsă.';
    final place =
        // "Așază" (owner, 2026-12-08, row 25; "primește o căsuță" until
        // then). [each] is "Fiecare persoană": said as its object here.
        '**Pune pe grilă.** Așază ${each[0].toLowerCase()}${each.substring(1)} pe câte o căsuță. **$never** pe același '
        'rând sau pe aceeași coloană. Un obiect închis la culoare își '
        'blochează căsuța; ${mode == Mode.cat ? 'o pisică poate sta pe unul '
                  'deschis la culoare. Pisicile nu intră în apă.' : 'pe unul '
                  'deschis la culoare se poate sta.'}';
    final found = '**Găsește.** $last pe căsuța care rămâne. $answer';
    return <String>[read, place, found];
  }
}

mixin RoHints on WordingBase, RoNames, RoCommon, RoStatements, RoStory {
  @override
  String hintStepOf(int number, int of) => 'Pasul $number din $of';

  @override
  String get hintLastButton => 'Ultimul pas';

  @override
  String get hintPreviousButton => 'Înapoi';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCount(int have, int need) => '$have din $need';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. "pe" a square, as the glossary's door cards.
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} mai poate fi pe aceste '
      'căsuțe.';

  // owner, 2026-12-06 (review walkthrough): "nici ..., nici ..." (was "nu era pe un rând
  // sau pe o coloană deja ocupată").
  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} nu putea fi nici pe un rând '
      'deja ocupat, nici pe o coloană deja ocupată.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'A rămas o singură căsuță pentru ${piece(c, person, mode, bare: true)}.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Doar această căsuță a rămas pentru '
      '${piece(c, person, mode, bare: true)}.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} Această căsuță nu se potrivește cu '
      'afirmația.';

  @override
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  ) {
    final who = piece(c, person, mode);
    final there = piece(c, other, mode, first: true);
    return switch (clash) {
      Clash.row =>
        '$there este deja pe acest rând, deci $who nu poate fi aici.',
      Clash.column =>
        '$there este deja pe această coloană, deci $who nu poate fi aici.',
      Clash.touch =>
        // "cu cea a altcuiva" (ChatGPT review + agent, 2026-12-07).
        '$there este pe o căsuță vecină cu aceasta, iar nimeni nu era pe o '
            'căsuță vecină cu cea a altcuiva.',
    };
  }

  /// "Căsuță greșită: această căsuță nu este pe rândul 3." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason; the
  /// square as the subject, in the present, since 2026-12-03, tutorial
  /// audit B6: "acolo nu era pe rândul 3" read backwards.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Căsuță greșită';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          final not = stripLinks(phrase(c, said.test, neg: true, now: true, mode: mode));
          // "de aici **nu** se **vede** nicio **masă**" (owner, 2026-12-06 (review walkthrough)).
          if (seesTest(said.test)) return '$head: de aici $not.';
          return '$head: această căsuță $not.';
        }
        // A statement about others too ("singură", "singura", "sub Bea")
        // has no plain opposite: whose statement it breaks (2026-12-02,
        // TODO 186). "Sa" serves him and her.
        final what = why.said;
        if (what is Rel) {
          return '$head: asta contrazice afirmația sa despre '
              '${piece(c, what.other, mode, bare: true)}.';
        }
        return '$head: asta contrazice afirmația sa.';
      case WrongReason.clash:
        final both =
            '${piece(c, person, mode)} și ${piece(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both sunt pe rândul $n.',
          Clash.column => '$head: $both sunt pe coloana $n.',
          // ChatGPT + Gemini review, 2026-12-06 (was "se ating").
          Clash.touch => '$head: $both sunt pe căsuțe vecine.',
        };
      case WrongReason.walk:
    }
    // Just the head since the owner's ruling of 2026-12-08 (input/3): the
    // lightbulb beside the checklist adds a statement and does not show
    // why; "Wrong square: the hint shows why." earlier that day.
    return '$head.';
  }

  @override
  String hintRuledOut(CaseDef c, int person, Mode mode) =>
      'Această căsuță nu se potrivește: alte afirmații o exclud.';

  /// "Doar **Frosty** mai poate fi pe un **buștean**." (R12 a, owner,
  /// 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'și');
    final was = phrase(c, OnKind(kind), mode: mode);
    final on = was.substring(was.indexOf(' ') + 1);
    return 'Doar $who mai ${people.length == 1 ? 'poate' : 'pot'} fi $on.';
  }

  /// "Căsuța **coloana 6, rândul 2** este lângă ..., deci **Anna** nu
  /// poate fi acolo." (GEN-068, 2026-12-04; agent draft.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    final what = phrase(c, test, neg: !holds, now: true, mode: mode);
    // "De pe căsuța ... se **vede** **masa**" (owner, 2026-12-06 (review walkthrough)).
    final from = seesTest(test) ? 'De pe căsuța' : 'Căsuța';
    return '$from **${square(c, cell)}** $what, deci '
        '${piece(c, person, mode)} nu poate fi acolo.';
  }

  /// "Căsuța **coloana 5, rândul 2** are ...: a fi **pe** ea nu înseamnă
  /// a fi **lângă** ea." (GEN-068, 2026-12-04; agent draft.) The pronoun
  /// agrees with the object's noun, and one is "în" what the statements
  /// say "în" (R38, 2026-12-09: "pe el" for every object until then).
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      'Căsuțele ${inAreaPlain(c, area)} sunt în altă zonă, deci nu se '
      'socotesc **lângă**.';

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) {
    // "în zona lui" where the statement says "covorul rotund" (owner,
    // 2026-12-14: "in its area"; an agent draft): the pronoun agrees.
    if (!several && onlyOne(c, kind)) {
      final n = objectNoun(c, kind);
      final its = n.plural ? 'lor' : (n.fem ? 'ei' : 'lui');
      return ', în ${term('samearea', 'zona')} $its';
    }
    return ', ${term('samearea', 'în aceeași zonă')}';
  }

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    // The object first, as the English of 2026-12-09 (R42; ChatGPT, the
    // same day: "Scaunul se află în căsuța de la coloana 2, rândul 4.").
    final n = objectNoun(c, kind);
    final it = n.it;
    final on = prepIt(roOnPrep(c, kind, mode), n);
    final onWord = on.substring(0, on.lastIndexOf(' '));
    final onIt = on.substring(on.lastIndexOf(' ') + 1);
    // "**O trapă** se află ..." when the case has two (owner, 2026-12-13).
    final what = onlyOne(c, kind) ? n.def : roAn(n);
    return '**${capital(what)}** se află în căsuța de la '
        '**${square(c, cell)}**: a fi **$onWord** $onIt nu înseamnă a fi '
        '**lângă** $it.';
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    if (isThing(c, person, mode)) {
      // A thing is taken with no "pe" and no pronoun before it; the
      // pronoun that follows agrees with its noun ("pune-o", "pune-l").
      final t = thingOf(findOf(c, mode));
      final it = t.noun.fem ? 'o' : 'l';
      return 'Ia ${piece(c, person, mode)} de pe această căsuță și '
          'pune-$it în altă parte.';
    }
    final o = who.gender == Gender.male ? 'l' : 'o';
    return 'Ia-$o pe ${piece(c, person, mode)} de pe această căsuță și '
        'pune-$o în altă parte.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "În zona rubinului", not "în zona aceea": said also when the area
      // is not yet one the grid can light (2026-12-02, TODO 186).
      // The mouse the same as every find since 2026-12-03 (tutorial audit
      // B1).
      final t = thingOf(find);
      final (one, exactly) = christmas(c)
          ? ('Un singur personaj', '**un** personaj')
          : (cats(c, mode)
                ? ('O singură pisică', '**o** pisică')
                : ('O singură persoană', '**o** persoană'));
      // owner, 2026-12-06 (review walkthrough): "rubinul este într-o zonă cu exact o
      // persoană" (was "în zona rubinului sunt rubinul și exact o persoană").
      return '$one ${t.did} ${t.noun.def}. Așadar, ${t.noun.def} este într-o '
          '${term('area', 'zonă')} cu exact $exactly.';
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    // The rule as the case says it (owner, 2026-12-08, the en-US book
    // review; "Nimeni nu era pe o căsuță vecină cu cea a altcuiva." until
    // then).
    if (index == noTouchRule) return noTouchLine(c, mode);
    final what = c.clues[index];
    // The statement keeps its links: a hint's words open the glossary as
    // a card's do (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      return speaker == null
          ? 'Afirmația falsă este: $text'
          : 'Afirmația falsă este cea spusă de ${piece(c, speaker, mode)}: '
                '$text';
    }
    return speaker == null
        ? 'Afirmație despre toți: $text'
        : '${piece(c, speaker, mode, first: true)} a spus: $text';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? 'cineva' : piece(c, p, mode);
    String forWhom(int? p) =>
        p == null ? 'cineva' : piece(c, p, mode, bare: true);
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "trebuie să fie pe", the English "must be on" (owner, 2026-12-08).
        return '${piece(c, s.person!, mode, first: true)} trebuie să fie pe '
            '**${square(c, s.placed!)}**, deci **rândul ${cell.row + 1}** și '
            '**coloana ${cell.col + 1}** ${two ? 'de acolo ' : ''}sunt '
            'ocupate.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? gridFrom(c, grid) : '';
        final line = isRow ? '**rândul ${index + 1}**' : '**coloana ${index + 1}**';
        return 'Pe $line$where trebuie să fie cineva și doar '
            '${named(s.person)} mai poate fi acolo.';
      case Technique.oneFreeSquare:
        // Agent draft (2026-12-02), not read by a native speaker.
        final (grid, isRow, index) = s.line!;
        final where = two ? gridFrom(c, grid) : '';
        final cell = c.cells[s.square!];
        final line = isRow
            ? '**rândul ${index + 1}**'
            : '**coloana ${index + 1}**';
        final across = isRow
            ? '**coloana ${cell.col + 1}**'
            : '**rândul ${cell.row + 1}**';
        return 'Pe $line$where a rămas o singură căsuță liberă, deci cineva '
            'stă pe **${square(c, s.square!)}** și nimeni altcineva nu poate '
            'fi pe $across${two ? ' de acolo' : ''}.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? gridFrom(c, grid) : '';
          final (what, that) = isRow
              ? ('rândul', 'pe acel rând')
              : ('coloana', 'pe acea coloană');
          return 'Toate căsuțele rămase pentru ${forWhom(s.person)} sunt pe '
              '**$what ${index + 1}**$where, deci nimeni altcineva nu poate '
              'fi $that.';
        }
        // The owner's sentence (2026-12-08, input/4): «Oriunde ar sta
        // **Anna**, ar fi pe același rând sau pe aceeași coloană cu
        // **coloana 5, rândul 5** și cu **coloana 3, rândul 6**. Deci
        // nimeni altcineva nu poate sta acolo.» Until then «Fiecare căsuță
        // rămasă pentru **Anna** este pe același rând sau pe aceeași coloană
        // cu fiecare dintre căsuțele ...». A thing "s-ar afla" (agent).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'cu **${square(c, x)}**',
        ], 'și');
        final p = s.person;
        final where = p != null && isThing(c, p, mode)
            ? 'Oriunde s-ar afla ${named(p)}'
            : 'Oriunde ar sta ${named(p)}';
        return '$where, ar fi pe același rând sau pe aceeași coloană $list. '
            'Deci nimeni altcineva nu poate sta acolo.';
      case Technique.subset:
        // The group named and its lines listed (2026-12-02, TODO 186).
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group) piece(c, q, mode, first: q == s.group.first),
          ], 'și');
          // "**rândul 4**", "**rândurile 4, 5 și 6**".
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = n.length == 1
                ? (rows ? 'rândul' : 'coloana')
                : (rows ? 'rândurile' : 'coloanele');
            return '**$word ${joined(n, 'și')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two ? gridFrom(c, s.lines.first.$1) : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' și ');
          // The simpler sentence (owner ruling 2026-12-02).
          return '${capital(who)} ocupă $lines$where, deci nimeni altcineva nu '
              'poate fi acolo.';
        }
        // With the mode's noun (owner, 2026-12-06 (review walkthrough)).
        final (pair, trio, they) = christmas(c)
            ? ('două personaje', 'trei personaje', 'ele')
            : (cats(c, mode)
                  ? ('două pisici', 'trei pisici', 'ele')
                  : ('două persoane', 'trei persoane', 'ele'));
        return 'Dacă $pair pot sta doar pe aceleași două rânduri, $they ocupă '
            'ambele rânduri. La fel pentru $trio pe trei rânduri sau pentru '
            'coloane. Nimeni altcineva nu mai poate sta acolo.';
      case Technique.whatIf:
        // The square tried and what goes wrong there (2026-12-02, TODO 186).
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = piece(c, s.person!, mode);
          return 'Dacă $who ar fi pe **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, deci $who nu poate fi acolo.';
        }
        return 'O căsuță pentru ${forWhom(s.person)} nu se potrivește, deci '
            'este eliminată.';
      case Technique.liarSplit:
        // ChatGPT's final line (owner, 2026-12-08, the walkthrough of the
        // open rows, row 17: the rule first, as the English; "... vezi ce
        // se întâmplă dacă fiecare, pe rând, este cea falsă" until then).
        return 'Exact o afirmație este falsă. Ia afirmațiile pe rând și, de '
            'fiecare dată, presupune că doar aceea este falsă.';
    }
  }

  /// What goes wrong at a dead end: "**Ben** nu ar mai avea nicio căsuță".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return '${piece(c, dead.person!, mode)} nu ar mai avea nicio căsuță';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? gridFrom(c, grid) : '';
        return 'nimeni nu ar putea fi pe '
            '**${isRow ? 'rândul' : 'coloana'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'și');
        return '$who nu ar avea destule rânduri sau coloane pentru toți';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'ce scrie pe cartonașul ${_of(c, c.silent, mode)} nu ar putea '
              'fi adevărat';
        }
        if (i == noTouchRule) return 'doi ar fi pe căsuțe vecine';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'afirmația nu ar putea fi adevărată'
            : 'ce a spus ${piece(c, speaker, mode)} nu ar putea fi adevărat';
    }
  }

  /// The genitive of piece [p]: "lui **Ben**", "**Corei**",
  /// "**portofelului**".
  String _of(CaseDef c, int p, Mode mode) {
    if (isThing(c, p, mode)) return '**${thingOf(findOf(c, mode)).gen}**';
    final said = personForm(c.people[p], 'gen');
    return said.startsWith('lui ')
        ? 'lui **${said.substring(4)}**'
        : '**$said**';
  }
}
