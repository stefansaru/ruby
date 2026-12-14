/// Polish: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and
/// the "How to play" sheet of the books.
library;

import '../../atoms.dart';
import '../../clue.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../objects.dart' show isVehicle;
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../words.dart';
import 'pl_grammar.dart';
import 'pl_names.dart';
import 'pl_people.dart';
import 'pl_statements.dart';

mixin PlStory on WordingBase, PlNames {
  /// "ukryty", "zagubiony": what happened to [find], in the masculine; it
  /// is agreed with the find's noun where it is said (the detective's
  /// "skradziony" until 2026-12-07, owner, problems 109 and 110).
  String findWhat(Find find) => switch (find.what) {
    'hidden' => 'ukryty',
    _ => 'zagubiony',
  };

  /// "znalazł", "znalazła": what the one of gender [g] who shares its area
  /// did with [find] (in every mode since 2026-12-07; the detective's
  /// "zabrał" until then).
  String findDid(Find find, G g) => g == G.m ? 'znalazł' : 'znalazła';

  /// "jej", "jego", "ich": whose area, of the find's noun [g].
  String findWhose(G g) => switch (g) {
    G.f => 'jej',
    G.pv || G.pn => 'ich',
    _ => 'jego',
  };

  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    // The mouse's card is headed "Myszka", as the ruby's is "Rubin"
    // (tutorial audit B1, owner 2026-12-03).
    if (p != c.silent) return personName(c.people[p]);
    return capital(findNoun(findOf(c, mode)).nom);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "**Zagubiony rubin.** W jego obszarze jest dokładnie jedna osoba."
  /// (the owner's English of 2026-12-07, problems 109 and 110;
  /// "Skradziony rubin" from 2026-12-02; an agent's draft, TODO 142).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final noun = findNoun(find);
    final one = oneOf(folkOf(c, mode));
    return plTie(
      '**${capital(adjectiveFor(findWhat(find), noun.g))} '
      '${noun.nom}.** W ${findWhose(noun.g)} '
      "${term('area', 'obszarze')} jest "
      'dokładnie ${one.jeden} ${one.one}.',
    );
  }

  /// "**Cora** była jedyną kotką w **holu** z myszką. Cora ją znalazła."
  /// "**Anna** była jedyną osobą w **bibliotece** z rubinem. Anna go
  /// znalazła." (tutorial audit B1, owner 2026-12-03: the area before the
  /// find, and "it" for the find; until then "Tylko Cora była z Verą w
  /// holu. Cora znalazła myszkę.") "Jedyny" agrees with the finder.
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    // "**Dana** znalazła kotka na łóżku w **sypialni**." (GEN-075; agent
    // draft of the owner's English of 2026-12-05, TODO 142). Until that
    // day "**Cora** była jedyną kotką ... z myszką. Cora ją znalazła."
    final who = c.people[c.answerIn(pos)];
    final g = genderOf(who);
    final at = c.cells[pos[c.silent]];
    final find = findOf(c, mode);
    var on = '';
    final loc = at.kind < 0 ? null : onForm(c, at.kind);
    // The object first, where the thing lay: "znalazła rubin na krześle
    // w kuchni" (owner, 2026-12-06 (review walkthrough); until then "w
    // kuchni, na krześle"; "zabrała rubin z krzesła" until 2026-12-07,
    // problems 109 and 110).
    if (loc != null) {
      // [onPrep] knows the vehicles and the toboggan's own "na" (owner,
      // 2026-12-06 (review walkthrough), GEN-078 exception for Polish).
      on = '${onPrep(c, at.kind, mode)} $loc ';
    }
    return plTie(
      '**${personName(who)}** ${findDid(find, g)} ${findNoun(find).acc} '
      '$on${inArea(c, at.area)}.',
    );
  }

  @override
  List<String> howToPlay(Mode mode) {
    // "chyba że w danej sprawie", not "chyba że sprawa mówi, że"; no "to
    // ona to"; at Christmas "postać", as everywhere else (TODO 145).
    // ChatGPT + Gemini review, 2026-12-06 (the words: Gemini).
    // "osoba", not "podejrzany"; the find "nie ma własnej wypowiedzi"
    // (owner, 2026-12-06 (review walkthrough); "zeznania" until the open
    // rows of 2026-12-07, a word of the police and the courts). "**Nigdy
    // nie stawiaj dwóch** osób ...", an order, as the line around it
    // (2026-12-07, open rows; "**Nigdy dwie osoby** ..." until then):
    // [never] is the noun in the genitive plural.
    final (who, never, last, answer) = switch (mode) {
      // The owner's English of 2026-12-07 (problems 109 and 110; "To, co
      // skradziono ... to złodziej" from 2026-12-02). Agent's draft, TODO
      // 142.
      Mode.detective => (
        'każdą osobę',
        'osób',
        'To, co się **zgubiło**, nie ma własnej wypowiedzi: szukaj tego',
        'Jedyna osoba w tym samym obszarze **znalazła** zgubę.',
      ),
      Mode.cat => (
        'każdego kota',
        'kotów',
        // In brackets, not between commas with "czy" (ChatGPT review +
        // agent, 2026-12-07).
        '**Myszka** (albo inna ukryta lub zagubiona rzecz) nie ma własnej '
            'wypowiedzi: szukaj jej',
        'Jedyny kot w tym samym obszarze ją **znalazł**.',
      ),
      Mode.christmas => (
        'każdą postać',
        'postaci',
        'To, co się **zgubiło**, nie ma własnej wypowiedzi: szukaj tego',
        'Jedyna postać w tym samym obszarze **znalazła** zgubę.',
      ),
    };
    final speaker = switch (mode) {
      Mode.detective => 'Każda osoba mówi, gdzie była',
      Mode.cat => 'Każdy kot mówi, gdzie był',
      Mode.christmas => 'Każda postać mówi, gdzie była',
    };
    final read =
        '**Czytaj.** $speaker. Każda wypowiedź jest prawdziwa, chyba że w '
        'danej sprawie jedna jest fałszywa.';
    final place =
        '**Ustawiaj.** Postaw $who na polu. **Nigdy nie stawiaj dwóch** '
        '$never w jednym rzędzie ani '
        'w jednej kolumnie. Ciemny obiekt blokuje swoje pole; '
        '${mode == Mode.cat ? 'na jasnym może być kot. Koty nie wchodzą '
                  'do wody.' : 'na jasnym można stanąć.'}';
    final find = '**Szukaj.** $last na polu, które zostało. $answer';
    return <String>[read, place, find];
  }
}

mixin PlHints on WordingBase, PlNames, PlStatements, PlStory {
  @override
  String hintStepOf(int number, int of) => 'Krok $number z $of';

  @override
  String get hintLastButton => 'Ostatni krok';

  @override
  String get hintPreviousButton => 'Wstecz';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCount(int have, int need) => '$have z $need';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. The present tense: no gender to agree with.
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} może jeszcze być na tych '
      'polach.';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      // A thing begins the sentence with a capital: "**Obraz** nie był
      // ..." (exploratory play, 2026-12-07: "**obraz** nie był").
      '${piece(c, person, mode, first: true)} nie '
      '${switch (pieceGender(c, person, mode)) {
        G.m => 'był',
        G.f => 'była',
        _ => 'było',
      }} '
      'w rzędzie ani w kolumnie, które są już zajęte.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'Dla ${piece(c, person, mode, kase: Case.gen)} zostało jedno pole.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Dla ${piece(c, person, mode, kase: Case.gen)} zostało tylko to pole.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      plTie(
        '${because(c, clue, mode, null)} To pole nie pasuje do tej '
        'wypowiedzi.',
      );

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
    final is_ = jestOf(c, other, mode);
    final can = switch (pieceGender(c, person, mode)) {
      G.pn || G.pv => 'mogą',
      _ => 'może',
    };
    return plTie(switch (clash) {
      Clash.row =>
        '$there $is_ już w tym rzędzie, więc $who nie $can w nim być.',
      Clash.column =>
        '$there $is_ już w tej kolumnie, więc $who nie $can w niej być.',
      Clash.touch =>
        '$there $is_ na polu, które styka się z tym polem, a '
            '${noTouchWords(folkOf(c, mode), first: false)}.',
    });
  }

  /// "Złe pole: to pole nie jest w rzędzie 3." (owner, 2026-12-02: one
  /// line in every story, the hint's first reason; the square as the
  /// subject since 2026-12-03, tutorial audit B6: "tam nie była w rzędzie
  /// 3" read backwards.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) =>
      plTie(_wrongSquare(c, person, why, mode));

  String _wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Złe pole';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          return '$head: ${squareIs(c, said.test, neg: true)}.';
        }
        // A statement about others too ("sama", "jedyna", "pod Beą") has
        // no plain opposite: whose statement it breaks (2026-12-02, TODO
        // 186).
        final whose = pieceGender(c, person, mode) == G.f ? 'jej' : 'jego';
        final what = said;
        if (what is Rel) {
          return '$head: to przeczy $whose wypowiedzi o '
              '${piece(c, what.other, mode, kase: Case.loc)}.';
        }
        return '$head: to przeczy $whose wypowiedzi.';
      case WrongReason.clash:
        final both =
            '${piece(c, person, mode)} i ${piece(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both są w rzędzie $n.',
          Clash.column => '$head: $both są w kolumnie $n.',
          // "Next to" is "sąsiadować", as the rule says; squares touch,
          // pieces do not (ChatGPT + Gemini review, 2026-12-06; the words:
          // Gemini).
          Clash.touch => '$head: $both sąsiadują ze sobą.',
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
      'To pole nie pasuje: wykluczają je inne wypowiedzi.';

  /// "Tylko **Frosty** może jeszcze być na **pniu**." (R12 a, owner,
  /// 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'i');
    final was = phrase(c, OnKind(kind), G.m, mode: mode);
    final on = was.substring(was.indexOf(' ') + 1);
    return 'Tylko $who ${people.length == 1 ? 'może' : 'mogą'} jeszcze być '
        '$on.';
  }

  /// "**Kolumna 6, rząd 2**: to pole jest obok ..., więc **Anna** nie może
  /// tam być." (GEN-068, 2026-12-04; agent draft.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) => plTie(
    // With its links, as in English (ChatGPT + Gemini review, 2026-12-06).
    finish(
      '**${capital(square(c, cell))}**: '
      '${squareIs(c, test, neg: !holds, links: true)}, '
      'więc ${piece(c, person, mode)} nie może tam być.',
    ),
  );

  /// "**Kolumna 5, rząd 2**: na tym polu jest .... Być **na** obiekcie to
  /// nie to samo co być **obok** niego." (GEN-068, 2026-12-04; agent
  /// draft; "a być na czymś to nie to samo, co być obok" until ChatGPT
  /// review + agent, 2026-12-07: the object of "obok" said, no comma
  /// before "co".)
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) => plTie(
    'Pola ${inArea(c, area)} należą do innego obszaru, więc nie liczą się '
    'jako **obok**.',
  );

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) {
    // "w jego obszarze" where the board has one (owner, 2026-12-14: "in
    // its area"; an agent draft): the pronoun agrees with the object.
    if (!several && onlyOne(c, kind)) {
      final its = switch (objectOf(c, kind).g) {
        G.f => 'jej',
        G.pv || G.pn => 'ich',
        _ => 'jego',
      };
      return ', w $its ${term('samearea', 'obszarze')}';
    }
    return ', ${term('samearea', 'w tym samym obszarze')}';
  }

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    // One is "w" a car or a bus, as the statements say ("w **autobusie**"):
    // "Być **w** pojeździe ..." (exploratory play, 2026-12-07: "Być **na**
    // obiekcie" about the car of "obok **auta**").
    final inside = isVehicle(c, kind) && onPrep(c, kind, mode) == 'w';
    final where = inside ? '**w** pojeździe' : '**na** obiekcie';
    return plTie(
      '**${capital(square(c, cell))}**: ${squareIs(c, OnKind(kind))}. Być '
      '$where to nie to samo co być **obok** niego.',
    );
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final them = switch (pieceGender(c, person, mode)) {
      G.m => 'go',
      G.f => 'ją',
      G.n || G.pv || G.pn => 'je',
    };
    return plTie(
      'Zdejmij ${piece(c, person, mode, kase: Case.acc)} z tego pola i '
      'postaw $them gdzie indziej.',
    );
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "W obszarze rubinu", not "w tym obszarze": said also when the area
      // is not yet one the grid can light (2026-12-02, TODO 186).
      // Two sentences, without "w obszarze rubinu jest rubin" (ChatGPT +
      // Gemini (second opinion), 2026-12-06).
      final noun = findNoun(find);
      final one = oneOf(folkOf(c, mode));
      return 'Tylko ${one.jeden} ${one.one} ${findDid(find, one.g)} '
          '${noun.acc}. W tym samym ${term('area', 'obszarze')} co '
          '${noun.nom} jest więc dokładnie **${one.jeden}** ${one.one}.';
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    // The rule as the case says it (owner, 2026-12-08, the en-US book
    // review; "Nikt z nikim nie sąsiadował." until then).
    if (index == noTouchRule) return noTouchLine(c, mode);
    final what = c.clues[index];
    // The statement keeps its links, as in English (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      final whose = speaker == null
          ? 'kogoś'
          : piece(c, speaker, mode, kase: Case.gen);
      return 'Fałszywa jest wypowiedź $whose: ${downFirst(text)}';
    }
    // Small after the colon, as below (Gemini review + agent, 2026-12-06):
    // a statement about everyone opens with no name either.
    if (speaker == null) return 'Wypowiedź o wszystkich: ${downFirst(text)}';
    // "Wypowiedź Carla: był obok stołu." (Polish reader, 2026-12-03; until
    // then "Carl powiedział: Był obok stołu."; "Zeznanie Carla" until the
    // open rows of 2026-12-07). A statement with a
    // speaker never opens with a name, so the small letter is safe.
    return 'Wypowiedź ${piece(c, speaker, mode, kase: Case.gen)}: '
        '${downFirst(text)}';
  }

  /// A hint's step, its one-letter words tied ([plTie], 2026-12-03).
  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) =>
      plTie(_step(c, s, mode, lie));

  String _step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    final p = s.person;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "musi być", the English "must be on" (owner, 2026-12-08).
        final must = jestOf(c, p!, mode) == 'są' ? 'muszą być' : 'musi być';
        return '${piece(c, p, mode, first: true)} $must '
            'na polu '
            '**${square(c, s.placed!)}**, więc **rząd ${cell.row + 1}** i '
            '**kolumna ${cell.col + 1}** są ${two ? 'tam ' : ''}zajęte.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        // A grid's name in „…” in a hint, a name and not a floor (ChatGPT
        // review + agent, 2026-12-07), here and below. "Ktoś musi być w
        // ..., a może tam być już tylko", not "jeszcze ... tylko" (same).
        final where = two ? ' na planszy „${gridName(c, grid)}”' : '';
        final line = isRow
            ? 'w **rzędzie ${index + 1}**'
            : 'w **kolumnie ${index + 1}**';
        return 'Ktoś musi być $line$where, a może tam być już tylko '
            '${p == null ? 'jedna osoba' : piece(c, p, mode)}.';
      case Technique.oneFreeSquare:
        // Agent draft (2026-12-02), not read by a native speaker.
        final (grid, isRow, index) = s.line!;
        final where = two ? ' na planszy „${gridName(c, grid)}”' : '';
        final cell = c.cells[s.square!];
        final line = isRow
            ? 'W **rzędzie ${index + 1}**'
            : 'W **kolumnie ${index + 1}**';
        final across = isRow
            ? '**kolumnie ${cell.col + 1}**'
            : '**rzędzie ${cell.row + 1}**';
        // Two sentences, "Ktoś więc stoi ... i nikt inny" (ChatGPT review +
        // agent, 2026-12-07).
        return '$line$where zostało tylko jedno wolne pole. Ktoś więc stoi '
            'na polu **${square(c, s.square!)}** i nikt inny nie może być '
            'w $across${two ? ' tej planszy' : ''}.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final whom = p == null ? 'kogoś' : piece(c, p, mode, kase: Case.gen);
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' na planszy „${gridName(c, grid)}”' : '';
          final (inIt, inThat) = isRow
              ? ('rzędzie', 'w tym rzędzie')
              : ('kolumnie', 'w tej kolumnie');
          return 'Wszystkie pola, które zostały dla $whom, są w '
              '**$inIt ${index + 1}**$where, więc nikt inny nie może być '
              '$inThat.';
        }
        // The English of 2026-12-08 (owner, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with ... and with .... So
        // nobody else can be on those squares." Until then "Każde pole,
        // które zostało dla **Anny**, jest w tym samym rzędzie lub w tej
        // samej kolumnie co pola ...". Agent draft (TODO 142).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'co pole **${square(c, x)}**',
        ], 'i');
        final many =
            p != null &&
            switch (pieceGender(c, p, mode)) {
              G.pv || G.pn => true,
              _ => false,
            };
        final who = p == null ? 'ktoś' : piece(c, p, mode);
        final (be, found) = many
            ? ('będą', 'znajdą się')
            : ('będzie', 'znajdzie się');
        return 'Gdziekolwiek $be $who, $found w tym samym rzędzie lub w tej '
            'samej kolumnie $list. Więc nikt inny nie może '
            '${out.length == 1 ? 'tam być' : 'być na tych polach'}.';
      case Technique.subset:
        // The group named and its lines listed (2026-12-02, TODO 186).
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group)
              piece(c, q, mode, first: q == s.group.first),
          ], 'i');
          // Accusative after "zajmują": "**rząd 4**", "**rzędy 4, 5 i 6**",
          // "**kolumnę 1**", "**kolumny 1 i 4**".
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = n.length == 1
                ? (rows ? 'rząd' : 'kolumnę')
                : (rows ? 'rzędy' : 'kolumny');
            return '**$word ${joined(n, 'i')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two
              ? ' na planszy „${gridName(c, s.lines.first.$1)}”'
              : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' i ');
          // The simpler sentence (owner ruling 2026-12-02).
          return '$who zajmują $lines$where, więc nikt inny nie może tam '
              'być.';
        }
        // The shared set spelled out, without "ile ich jest" and "linie"
        // (ChatGPT + Gemini (second opinion), 2026-12-06).
        final many = oneOf(folkOf(c, mode)).many;
        return 'Jeśli dla kilku $many zostało razem tyle rzędów, ile jest '
            'tych $many, nikt inny nie może być w tych rzędach. Tak samo jest '
            'z kolumnami.';
      case Technique.whatIf:
        // The square tried and what goes wrong there (2026-12-02, TODO 186).
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && p != null && out.length == 1) {
          final who = piece(c, p, mode);
          return 'Gdyby $who ${byl(pieceGender(c, p, mode))} na polu '
              '**${square(c, out.first)}**, ${_deadEnd(c, dead, mode)}, '
              'więc $who nie '
              '${jestOf(c, p, mode) == 'są' ? 'mogą' : 'może'} tam być.';
        }
        // A square fits or not; a statement is true (ChatGPT + Gemini
        // review, 2026-12-06; the words: Gemini).
        // "nie pasuje do", not "dla ... nie może pasować" (ChatGPT review +
        // agent, 2026-12-07).
        return 'Jedno z pól nie pasuje do '
            '${p == null ? 'kogoś' : piece(c, p, mode, kase: Case.gen)}, '
            'więc odpada.';
      case Technique.liarSplit:
        return 'Dokładnie jedna wypowiedź jest fałszywa: sprawdź każdą po '
            'kolei, jakby to ona była kłamstwem.';
    }
  }

  /// What goes wrong at a dead end: "dla **Bena** nie zostałoby żadne
  /// pole".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return 'dla ${piece(c, dead.person!, mode, kase: Case.gen)} nie '
            'zostałoby żadne pole';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? ' na planszy „${gridName(c, grid)}”' : '';
        return 'nikt nie mógłby być w '
            '**${isRow ? 'rzędzie' : 'kolumnie'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final whom = joined(<String>[
          for (final q in dead.group) piece(c, q, mode, kase: Case.gen),
        ], 'i');
        return 'dla $whom zostałoby za mało rzędów lub kolumn';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'to, co mówi karta '
              '${piece(c, c.silent, mode, kase: Case.gen)}, nie mogłoby być '
              'prawdą';
        }
        if (i == noTouchRule) return 'ktoś sąsiadowałby z kimś';
        final speaker = c.clues[i].subject;
        if (speaker == null) return 'wypowiedź nie mogłaby być prawdą';
        final said = switch (pieceGender(c, speaker, mode)) {
          G.m => 'powiedział',
          G.f => 'powiedziała',
          G.n || G.pv || G.pn => 'powiedziało',
        };
        return 'to, co ${piece(c, speaker, mode)} $said, nie mogłoby być '
            'prawdą';
    }
  }
}
