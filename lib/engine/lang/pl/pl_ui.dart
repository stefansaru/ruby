/// Polish: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for.
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'pl_grammar.dart';
import 'pl_lessons.dart';
import 'pl_names.dart';
import 'pl_objects.dart';
import 'pl_people.dart';

/// The words of a lesson that follow the gender of whoever they are said
/// of: `{A:byl}` is "był" for Ben and "była" for Anna, `{V:byl}` follows
/// the noun the silent one is called by ("rubin był", "myszka była"),
/// `{one:byl}` the noun of those who speak ("osoba była", "kot był").
/// Masculine, feminine, neuter. The labels are plain letters because a
/// placeholder holds no others.
const Map<String, List<String>> plAgree = <String, List<String>>{
  'byl': <String>['był', 'była', 'było'],
  'stal': <String>['stał', 'stała', 'stało'],
  'mial': <String>['miał', 'miała', 'miało'],
  'widzial': <String>['widział', 'widziała', 'widziało'],
  'mogl': <String>['mógł', 'mogła', 'mogło'],
  'musial': <String>['musiał', 'musiała', 'musiało'],
  'sam': <String>['sam', 'sama', 'samo'],
  'jeden': <String>['jeden', 'jedna', 'jedno'],
  'jedyny': <String>['jedyny', 'jedyna', 'jedyne'],
  'jedynym': <String>['jedynym', 'jedyną', 'jedynym'],
  'jednym': <String>['jednym', 'jedną', 'jednym'],
  'ten': <String>['ten', 'ta', 'to'],
  'tego': <String>['tego', 'tej', 'tego'],
  'go': <String>['go', 'ją', 'je'],
  'jego': <String>['jego', 'jej', 'jego'],
  'niego': <String>['niego', 'niej', 'niego'],
  'nim': <String>['nim', 'nią', 'nim'],
  'on': <String>['on', 'ona', 'ono'],
  'ktory': <String>['który', 'która', 'które'],
  'kazdy': <String>['każdy', 'każda', 'każde'],
  'kazdego': <String>['każdego', 'każdej', 'każdego'],
  'nastepnego': <String>['następnego', 'następną', 'następne'],
  'zielony': <String>['zielony', 'zielona', 'zielone'],
  'czerwony': <String>['czerwony', 'czerwona', 'czerwone'],
  'zajety': <String>['zajęty', 'zajęta', 'zajęte'],
  'inny': <String>['inny', 'inna', 'inne'],
  'innego': <String>['innego', 'innej', 'innego'],
  'zadnego': <String>['żadnego', 'żadnej', 'żadnego'],
  'ostatni': <String>['ostatni', 'ostatnia', 'ostatnie'],
  'potrzebowalby': <String>[
    'potrzebowałby',
    'potrzebowałaby',
    'potrzebowałoby',
  ],
  'stalby': <String>['stałby', 'stałaby', 'stałoby'],
  'bylby': <String>['byłby', 'byłaby', 'byłoby'],
  // "rubin nie sąsiadował z nikim" (owner, 2026-12-08, the en-US book
  // review: the no-touching rule names the find).
  'sasiadowal': <String>['sąsiadował', 'sąsiadowała', 'sąsiadowało'],
  // 2026-12-03 (tutorial audit): "rubin zniknął", "myszka zniknęła";
  // "Anna jest zaznaczona na zielono" (not "zmienia kolor": the person
  // does not change colour); "żaden kot", "żadna osoba".
  'zniknal': <String>['zniknął', 'zniknęła', 'zniknęło'],
  'zaznaczony': <String>['zaznaczony', 'zaznaczona', 'zaznaczone'],
  'zaden': <String>['żaden', 'żadna', 'żadne'],
  // "Dwie osoby", "dwa koty", "dwie postacie" ({one:Dwa} {ones}), and
  // "samego Bena", "samej Any" (Gemini review + agent, 2026-12-06: the
  // lessons said "postacie" in every story and "samego" of anyone).
  'dwa': <String>['dwa', 'dwie', 'dwa'],
  'samego': <String>['samego', 'samej', 'samego'],
  'jednego': <String>['jednego', 'jednej', 'jednego'],
};

/// Those who speak, in the singular and the plural, in the six cases:
/// `{one}`, `{one:gen}`, `{ones}`, `{ones:gen}`.
const Map<Folk, (Noun, Noun)> plFolk = <Folk, (Noun, Noun)>{
  Folk.people: (
    Noun(G.f, 'osoba', 'osoby', 'osobie', 'osobę', 'osobą', 'osobie'),
    Noun(G.pn, 'osoby', 'osób', 'osobom', 'osoby', 'osobami', 'osobach'),
  ),
  Folk.cats: (
    Noun(G.m, 'kot', 'kota', 'kotu', 'kota', 'kotem', 'kocie'),
    Noun(G.pn, 'koty', 'kotów', 'kotom', 'koty', 'kotami', 'kotach'),
  ),
  Folk.cast: (
    Noun(G.f, 'postać', 'postaci', 'postaci', 'postać', 'postacią', 'postaci'),
    Noun(
      G.pn,
      'postacie',
      'postaci',
      'postaciom',
      'postacie',
      'postaciami',
      'postaciach',
    ),
  ),
};

Case? _caseOf(String? form) => switch (form) {
  null || 'nom' => Case.nom,
  'gen' => Case.gen,
  'dat' => Case.dat,
  'acc' => Case.acc,
  'ins' => Case.ins,
  'loc' => Case.loc,
  _ => null,
};

mixin PlUi on WordingBase, PlNames {
  /// The working name "Ruby Detective Sudoku", English in every language
  /// (owner, 2026-12-02).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Wczytywanie…';

  /// The title of the case list in Christmas mode.
  @override
  String get christmasTitleBar => 'Świąteczne sprawy';

  /// The name of the tab that holds the lessons.
  @override
  String get lessonsLabel => 'Samouczek';

  /// A tier on its tab: the tiers are tiers of "sprawy".
  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Bardzo łatwe',
    Tier.easy => 'Łatwe',
    Tier.normal => 'Średnie',
    Tier.hard => 'Trudne',
    Tier.expert => 'Eksperckie',
    Tier.huge => 'Bardzo trudne',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    // The three doors of the main page (owner, 2026-12-02: "Detective /
    // Cats / Christmas"); agent's draft (TODO 142).
    Mode.detective => 'Detektyw',
    Mode.cat => 'Koty',
    Mode.christmas => 'Święta',
  };

  /// The menu's rules entries and their cards (APP-UX-028): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142).
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Zasady: detektyw',
    Mode.cat => 'Zasady: koty',
    Mode.christmas => 'Zasady: święta',
  };

  @override
  List<(String, String)> modeRules(Mode mode) => <(String, String)>[
    for (final (line, about) in switch (mode) {
      Mode.detective => <(String, String)>[
        // owner, 2026-12-06 (review walkthrough): never two, as a grid may
        // have an empty column; "najwyżej jedna", the same meaning said as a
        // sentence (2026-12-07, open rows; "Nigdy dwie osoby w jednym
        // rzędzie ani w jednej kolumnie." until then).
        (
          'W każdym rzędzie i w każdej kolumnie może być najwyżej jedna osoba.',
          'person',
        ),
        ('Nikt nie stoi na meblu, który zajmuje całe pole.', 'person'),
        // Owner, 2026-12-07 (problems 109 and 110; "Złodziej był jedyną
        // osobą w obszarze z rubinem." until then). Agent's draft, TODO 142.
        // "w obszarze z rubinem", not "w jego obszarze", whose "jego" a
        // reader must work out (ChatGPT review + agent, 2026-12-07).
        (
          // Owner, 2026-12-08: one pattern in every mode.
          'Jedyna osoba w tym samym obszarze co rubin go znalazła.',
          'thing',
        ),
        (caseRuleLine, 'person'),
      ],
      Mode.cat => <(String, String)>[
        // owner, 2026-12-06 (review walkthrough): never two, as a grid may
        // have an empty column (said as a sentence, 2026-12-07, open rows).
        (
          'W każdym rzędzie i w każdej kolumnie może być najwyżej jeden kot.',
          'cat',
        ),
        (catsClimbRule(), 'cat'),
        (catsWaterRule, 'cat'),
        // "ją znalazł" before the verb (ChatGPT, 2026-12-08: a final "ją"
        // sounds stressed once the line has no comma; "..., znalazł ją" from
        // the review of 2026-12-06 until then).
        ('Jedyny kot w tym samym obszarze co myszka ją znalazł.', 'mouse'),
        (caseRuleLine, 'cat'),
      ],
      // "Postać", the Christmas word (TODO 145), not "przyjaciel" (ChatGPT +
      // Gemini review, 2026-12-06).
      Mode.christmas => <(String, String)>[
        // owner, 2026-12-06 (review walkthrough): never two, as a grid may
        // have an empty column (said as a sentence, 2026-12-07, open rows).
        (
          'W każdym rzędzie i w każdej kolumnie może być najwyżej jedna '
              'postać.',
          'friend',
        ),
        (
          'Renifery nie wchodzą do domów, sklepów, sal ani pojazdów.',
          'reindeer',
        ),
        // "do budynków", the English "indoors": "do środka" left "inside
        // what?" (ChatGPT review + agent, 2026-12-07).
        ('Frosty nigdy nie wchodzi do budynków ani do pojazdów.', 'frosty'),
        (
          'Jedyna postać w tym samym obszarze co zagubiona rzecz '
              'ją znalazła.',
          'thing',
        ),
        (caseRuleLine, 'friend'),
      ],
    })
      (plTie(line), about),
  ];

  /// The lines of an object's card in one story (GEN-078): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142).
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    // "Postacie" at Christmas (TODO 145), as the rules say (ChatGPT +
    // Gemini review + agent, 2026-12-06; "Przyjaciele" until then).
    final who = mode == Mode.christmas ? 'Postacie' : 'Ludzie';
    // In the vehicle by its own name, "w saniach", "na drewnianych
    // sankach", as the English "inside it": "w środku lub na nim" offered a
    // second place and a masculine "nim" for "łódka" and "sanie" (ChatGPT
    // review + agent, 2026-12-07).
    final o = plObjects[object];
    final inIt = o?.loc == null ? 'w środku' : '${o!.prep} ${o.loc}';
    // "na nim", "na niej", "na nich": the pronoun agrees with the object
    // (owner's permission, 2026-12-08, the walkthrough of the open
    // decisions: a tester asked; "na tym" for every object until then, and
    // still for one with no Polish noun).
    final onIt = o == null
        ? 'na tym'
        : switch (o.g) {
            G.f => 'na niej',
            G.pv || G.pn => 'na nich',
            G.m || G.n => 'na nim',
          };
    // A kind a cat is in ("w kartonie"; the English "Cats can be in it.",
    // owner, 2026-12-08). Never a vehicle: a cat is ON it (AI cross-review,
    // 2026-12-12: "Koty mogą być w aucie" until then).
    final catIn =
        o != null &&
        o.prep == 'w' &&
        o.loc != null &&
        !vehicleKinds.contains(object);
    return plTie(switch (use) {
      ObjectUse.inside1 => '$who mogą być $inIt.',
      ObjectUse.inside2 => '$who mogą być $inIt, z przodu lub z tyłu.',
      ObjectUse.inside3 =>
        '$who mogą być $inIt, z przodu, pośrodku lub z tyłu.',
      ObjectUse.tractorSeat => '$who mogą siedzieć tylko na tylnym siedzeniu.',
      // "w wannie", the place said (2026-12-07, open rows; "w środku"
      // until then).
      ObjectUse.getIn => '$who mogą być $inIt.',
      // "can be on it", not "stand" (owner, 2026-12-12, the gameplay audit A-06).
      ObjectUse.standOn => '$who mogą być $onIt.',
      ObjectUse.nobody => 'Nikogo tam nie było.',
      // "na wierzchu": "na górze" also reads as upstairs (ChatGPT review +
      // agent, 2026-12-07).
      ObjectUse.catsOnTop =>
        catIn ? 'Koty mogą być $inIt.' : 'Koty mogą siedzieć na wierzchu.',
      ObjectUse.catsOn =>
        catIn ? 'Koty mogą być $inIt.' : 'Koty mogą $onIt siedzieć.',
      ObjectUse.noCat => 'Żaden kot nie może tu być.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => 'Koty nie wchodzą do środka: jest tam woda.',
      ObjectUse.reindeerFrosty => 'Renifery i Frosty nie mogą tu być.',
    });
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073; TODO 142).
  @override
  String catsClimbRule() =>
      plTie('Koty mogą też siedzieć na stołach, półkach i innych meblach.');

  /// [people] counts the silent piece too: a ruby, a mouse or a star, no
  /// one who speaks, so every list says one fewer (2026-12-01, 2026-12-02).
  @override
  String packLine(String place, String size, int people, Mode mode) {
    // The cats counted as cats, the Christmas cast as "postacie", as
    // their statements count them; the silent piece is neither, so they
    // are one fewer than [people] (2026-12-01, the owner's ruling for
    // every language; until then "5 pionków", every piece on the grid).
    final (Counted one, int n) = switch (mode) {
      Mode.detective => (osoba, people - 1),
      Mode.cat => (kot, people - 1),
      Mode.christmas => (postac, people - 1),
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $n ${one.after(n)}';
  }

  @override
  String get solvedMark => 'Rozwiązana';

  @override
  String get menuLabel => 'Menu';
  @override
  String get headsLabel => 'Głowy';
  @override
  String get lettersLabel => 'Litery';
  @override
  String get languageLabel => 'Język';
  @override
  // "Numeracja", the numbering round the grid; "Numery planszy" read as
  // numbers given to boards (ChatGPT review + agent, 2026-12-07).
  String get gridNumbersLabel => 'Numeracja planszy';
  @override
  String get soundLabel => 'Dźwięk';
  @override
  String get vibrationLabel => 'Wibracje';
  @override
  String get licensesLabel => 'Licencje';

  /// The About card and the licences page (2026-12-05, agent drafts of the
  /// owner's English; APP-UX-023, APP-UX-024).
  @override
  String get aboutLabel => 'O grze';
  @override
  String aboutVersion(String version, String build) =>
      'Wersja $version (kompilacja $build)';
  @override
  // Not the calque "studio aplikacji" (ChatGPT + Gemini (second opinion),
  // 2026-12-06; the words: Gemini).
  String get aboutStudio =>
      'Jini Solutions to małe, niezależne studio z Bukaresztu w Rumunii, '
      'które tworzy aplikacje.';

  @override
  String get aboutSprites =>
      'Wszystkie sprite’y użyte w aplikacji można kupić.';

  @override
  String get exampleLabel => 'Przykład:';

  @override
  String quoteExample(String sentence) => '„$sentence”';

  /// Rating, feedback and sharing (2026-12-19, agent drafts read by
  /// nobody fluent; APP-UX-083, APP-UX-084). "Coś nie działa?" rather
  /// than "Znalazłeś", which would take the player for a man.
  @override
  String get feedbackLabel => 'Ocena i opinie';
  @override
  String get feedbackAsk =>
      'Coś nie działa? Masz sugestię albo uwagi dla nas? Napisz do nas '
      'e-mail na adres:';
  @override
  String get feedbackInclude => 'Dołącz do wiadomości:';
  @override
  String get feedbackAppVersion => 'Wersja aplikacji';
  @override
  String get feedbackPhoneModel => 'Model telefonu';
  @override
  String get feedbackLanguage => 'Używany język';
  @override
  String get feedbackWrite => 'Napisz e-mail';
  @override
  String get feedbackSubject => 'Opinia o Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Skopiuj adres';
  @override
  String get feedbackCopied => 'Adres skopiowany.';
  @override
  String get feedbackNoEmail =>
      'Nie otworzyła się żadna aplikacja pocztowa. Możesz skopiować adres '
      'powyżej.';
  @override
  String get rateLabel => 'Oceń grę';
  @override
  String get shareLabel => 'Udostępnij grę';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, łamigłówka logiczna z małą tajemnicą w środku.';
  @override
  // Not the shoulders calque (ChatGPT + Gemini review, 2026-12-06).
  String get licencesThanks =>
      'Ta gra opiera się na oprogramowaniu open source. Dziękujemy '
      'wszystkim, którzy je tworzą i utrzymują.';
  @override
  String get licencesSearchHint => 'Szukaj licencji';
  @override
  String get glossarySearchHint => 'Szukaj w słowniczku';
  @override
  String get licencesTitleTick => 'Tytuł';
  @override
  String get licencesContentTick => 'Treść';
  @override
  String get licencesCaseTick => 'Wielkość liter';
  @override
  String get licencesNothing => 'Nic nie znaleziono.';
  @override
  // The tier agrees with "sprawa" beside it: "Sprawa 12 · Łatwa"; the tab
  // alone keeps "Łatwe", the tiers (ChatGPT review + agent, 2026-12-07).
  String caseLine(int? number, Tier tier) => number == null
      ? tierLabel(tier)
      : 'Sprawa $number · ${switch (tier) {
          Tier.tutorial => 'Bardzo łatwa',
          Tier.easy => 'Łatwa',
          Tier.normal => 'Średnia',
          Tier.hard => 'Trudna',
          Tier.expert => 'Ekspercka',
          Tier.huge => 'Bardzo trudna',
        }}';

  @override
  String get randomLabel => 'Wylosuj nową sprawę';
  @override
  String get randomMaking => 'Tworzę sprawę…';
  @override
  String get randomMakingLong => 'Tworzę sprawę… To może potrwać kilka minut';
  @override
  String get randomCancel => 'Anuluj';
  @override
  String get randomAnother => 'Wylosuj kolejną sprawę';

  @override
  String get noticeBlocked => 'Nikogo tam nie było.';
  // A tap on a blocked square of a Cats case (owner, 2026-12-05,
  // problem 97: "instead of 'Nobody can stand there' perhaps we should
  // say something like 'No cats are there'"). Agent draft (TODO 142).
  @override
  String get noticeNoCat => 'Żaden kot nie może tam wejść.';
  // The water rule of a Cats case (GEN-070), also what a tap on the
  // water says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => 'Koty nie wchodzą do wody.';

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "...,
  /// podaną pod planszą.", Christmas only, until then). Agent draft (TODO
  /// 142).
  static const String caseRuleLine =
      'Każda sprawa może mieć własną zasadę, podaną nad wypowiedziami.';

  /// A boat, a raft or a canoe on the water (owner, 2026-12-09, R16; the
  /// canoe that afternoon, "kajak" as the object's name). Agent draft.
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'w łódce',
          CatFloat.raft => 'na tratwie',
          CatFloat.canoe => 'w kajaku',
        },
    ], 'albo');
    return plTie('Koty nie wchodzą do wody, ale mogą siedzieć $where.');
  }

  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'wody';
  // The words the float line links to the floats' cards (TODO 313), in
  // the case the line uses ("w łódce", "na tratwie", "w kajaku").
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'łódce',
    CatFloat.raft => 'tratwie',
    CatFloat.canoe => 'kajaku',
  };
  @override
  String get noticeMisfit =>
      'Wszyscy są na planszy, ale coś jeszcze się nie zgadza.';
  @override
  String get noticeSolved => 'Ta sprawa jest rozwiązana.';
  @override
  String get noticeNoRandomCase =>
      'Nie udało się stworzyć sprawy. Spróbuj jeszcze raz.';

  @override
  String get hintButton => 'Podpowiedź';
  @override
  String get restartButton => 'Zacznij od nowa';
  @override
  String get undoButton => 'Cofnij';
  @override
  String get xModeButton => 'Tryb X';
  @override
  String get closeButton => 'Zamknij';
  @override
  String get zoomResetButton => 'Pokaż całą planszę';
  @override
  String get moreButton => 'Jeszcze jedna wypowiedź';
  @override
  String get fitsMark => 'Pasuje';
  @override
  String get doesNotFitMark => 'Nie pasuje';
  @override
  String get caseSolved => 'Sprawa rozwiązana';
  @override
  String get nextCase => 'Następna sprawa';
  @override
  String get nextLesson => 'Następna lekcja';
  @override
  String get backToList => 'Wróć do listy';

  @override
  String get walkStart => 'Rozpocznij samouczek';
  @override
  String get walkResume => 'Wznów samouczek';
  @override
  String get lastLessonLine => 'To była ostatnia lekcja.';
  @override
  String get backToCases => 'Wróć do spraw';
  @override
  String get replayLesson => 'Powtórz lekcję';
  @override
  String get walkNext => 'Dalej';
  @override
  String get walkDone => 'Gotowe';
  @override
  String get walkYourMove => 'Twój ruch';
  @override
  String get lessonLeaveAsk => 'Wyjść z lekcji? Zaczniesz ją od początku.';
  @override
  String get lessonLeave => 'Wyjdź';
  @override
  String get lessonStay => 'Zostań';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Książka';
  @override
  String get bookDoorLine => 'Rozwiąż sprawę z drukowanych książek.';
  @override
  String get bookPageTitle => 'Sprawy z książek';
  @override
  String get bookCodePrompt =>
      'Wpisz 6-cyfrowy kod z nagłówka sprawy w książce.';
  @override
  String get bookRecentHeading => 'Otwarte wcześniej';
  @override
  String get bookCodeTypo => 'W kodzie może być błąd. Sprawdź każdą cyfrę.';
  @override
  String get bookCodeUnknown =>
      'Gra nie rozpoznaje tego kodu z książki. Sprawdź kod albo zaktualizuj '
      'grę.';
  @override
  String get bookCodeNotDigit => 'Kod z książki ma tylko cyfry.';
  @override
  String get bookCodeMenu => 'Kod z książki';
  @override
  String get bookBack => 'Wróć';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142).
  @override
  String get bookMarkButton => 'W drukowanej książce';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Książka',
    BookFact.title => 'Tytuł',
    BookFact.volume => 'Tom',
    BookFact.edition => 'Wydanie',
    BookFact.caseNumber => 'Sprawa',
    BookFact.appCode => 'Kod do aplikacji',
    BookFact.app => 'Aplikacja',
    BookFact.mode => 'Tryb',
    BookFact.difficulty => 'Poziom trudności',
  };
  @override
  String get bookMoreOnSite => 'Więcej na naszej stronie.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 142).
  @override
  String get bookNotInBook => 'Tej sprawy nie ma w żadnej drukowanej książce.';
  @override
  String get bookPlayFromBook => 'Rozwiąż planszę z książki';
  @override
  String get bookQuitAsk => 'Wyjść z bieżącej sprawy?';
  @override
  String get yesButton => 'Tak';
  @override
  String get noButton => 'Nie';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filtruj';
  @override
  String get filterLocation => 'Miejsce';
  @override
  String get filterSize => 'Rozmiar';
  @override
  String get filterBook => 'Książka';
  @override
  String get filterEdition => 'Wydanie';
  @override
  String get filterDifficulty => 'Poziom trudności';
  @override
  String get filterClear => 'Wyczyść';
  @override
  String get filterNoMatch => 'Żadna sprawa nie pasuje do tego filtra.';
  @override
  String get hideGrids => 'Ukryj plansze';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Z książki';
  @override
  String get filterNotFromBook => 'Spoza książki';
  @override
  String get filterAnyBook => 'Wszystkie';
  @override
  String get recentDoorLabel => 'Ostatnie';
  @override
  String get recentDoorLine => 'Ostatnio grane sprawy ze wszystkich trybów.';
  @override
  String get recentEmpty => 'Nie zagrano jeszcze żadnej sprawy.';

  @override
  String get glossaryLabel => 'Słowniczek';
  @override
  String get objectsHeading => 'Obiekty';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. "Zasady", as the glossary's "Zasada niektórych spraw".
  @override
  String get rulesHeading => 'Zasady sprawy';
  @override
  String get statementsHeading => 'Wypowiedzi';

  /// The glossary's cards of objects. Since 2026-12-01 a card is told
  /// which object it is of, so it names it and agrees with it: "Ktoś może
  /// być na kanapie.", "Sanki zajmują 2 pola." An object the tables do
  /// not know is "ten obiekt".
  static const Thing _someObject = Thing(
    G.m,
    'ten obiekt',
    'tego obiektu',
    'ten obiekt',
    'na',
    'tym obiekcie',
  );

  bool _many(Thing o) => o.g == G.pv || o.g == G.pn;

  /// "na kanapie", "w saniach"; "na tym obiekcie" for one with no such
  /// form.
  String _onIt(Thing o) =>
      o.loc == null ? 'na tym obiekcie' : '${o.prep} ${o.loc}';

  @override
  String objectSits(String object, {Mode mode = Mode.detective}) =>
      // The cats' card (owner, 2026-12-04, "Approve all"); the preposition
      // is the object's own ("w koszu", "na kanapie"). Agent draft.
      '${mode == Mode.cat ? 'Kot' : 'Ktoś'} może być '
      '${_onIt(plObjects[object] ?? _someObject)}.';
  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    final o = plObjects[object] ?? _someObject;
    // One sentence, the size in it (owner, 2026-12-04, problem 76).
    // "zajmuje całe pole", as the rules card's "meblu, który zajmuje całe
    // pole"; "wypełnia swoje pole" was a calque (ChatGPT review + agent,
    // 2026-12-07).
    final fills = most != null && most != squares
        ? 'w całości wszystkie swoje pola ($squares lub $most)'
        : switch (squares) {
            1 => 'całe swoje pole',
            2 => 'w całości oba swoje pola',
            _ => 'w całości wszystkie swoje $squares ${pola(squares)}',
          };
    final nobody = mode == Mode.cat ? 'żaden kot' : 'nikt';
    return '${capital(o.nom)} ${_many(o) ? 'zajmują' : 'zajmuje'} '
        '$fills: $nobody nie może tam być.';
  }

  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
    Mode mode = Mode.detective,
  }) {
    final o = plObjects[object] ?? _someObject;
    final last = most == null || most == squares ? squares : most;
    final many = last == squares ? '$squares' : '$squares lub $last';
    final covers =
        '${capital(o.nom)} ${_many(o) ? 'zajmują' : 'zajmuje'} $many '
        '${pola(last)}.';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) {
      return covers;
    }
    // The square beside is the object's own: "sąsiedniego pola kanapy",
    // as the English "the adjacent bed square"; one is "in" a bathtub,
    // not standing (ChatGPT review + agent, 2026-12-07).
    if (mode == Mode.cat) {
      // The owner's cat wording (2026-12-04, "Approve all"). Agent draft.
      final other = last == 2 ? 'drugiego pola' : 'pozostałych pól';
      return '$covers Jeśli kot jest na jednym z tych pól, jest '
          '„${_onIt(o)}”, a nie „obok” $other ${o.gen}.';
    }
    // The meaning of the owner's English of 2026-12-01: on one of the
    // squares is "on" the object, not "beside" the square next to it.
    // Shorter since 2026-12-09 (owner, R41: "Someone on one of its squares
    // is "on" the bed, not "beside" it.").
    final stands = o.prep == 'w' ? 'jest' : 'stoi';
    final it = switch (o.g) {
      G.f => 'niej',
      G.pv || G.pn => 'nich',
      _ => 'niego',
    };
    return '$covers Kto $stands na jednym z tych pól, jest „${_onIt(o)}”, a '
        'nie „obok” $it.';
  }

  /// Same as in English on purpose: Polish words that English has too.
  /// "Menu" on the screen; the areas "Bank", "Park", "Bar", "Pub",
  /// "Bistro" and "Ghat", the places "Hotel", "Park" and "Arena", and the
  /// object "kiosk" are the Polish words.
  @override
  Set<String> get sameAsEnglish => const <String>{
    'Menu',
    // The game's name is English in every language (owner, 2026-12-02).
    'Ruby Detective Sudoku',
    'Bank',
    'Park',
    'Bar',
    'Pub',
    'Bistro',
    'Ghat',
    'Hotel',
    'Arena',
    'kiosk',
  };

  /// The Polish alphabet: a letter with a mark is a letter of its own,
  /// right after the plain one ("ł" after "l", "ż" after "ź").
  @override
  Map<String, String> get sortLetters => const <String, String>{
    'ą': 'a~',
    'ć': 'c~',
    'ę': 'e~',
    'ł': 'l~',
    'ń': 'n~',
    'ó': 'o~',
    'ś': 's~',
    'ź': 'z~',
    'ż': 'z~~',
  };

  // ---- lessons ------------------------------------------------------

  /// A lesson line, its one-letter words tied to the next ([plTie];
  /// Polish reader, 2026-12-03).
  @override
  String lessonString(String english, [String? lessonId]) {
    final said = lessonEntry(plLessons, english, lessonId);
    return said == null ? english : plTie(said);
  }

  @override
  Iterable<String> get lessonSources => plLessons.keys;

  /// A word of [plAgree] for gender [g], or null when [form] is none.
  /// A label with a capital gives the word a capital: `{B:Sam}`.
  String? _agreed(String? form, G g) {
    if (form == null || form.isEmpty) return null;
    final lower = form[0].toLowerCase() + form.substring(1);
    final row = plAgree[lower];
    if (row == null) return null;
    final word = row[g == G.f ? 1 : (g == G.n ? 2 : 0)];
    return lower == form ? word : capital(word);
  }

  /// The men among those who speak, as the statements of the story call
  /// them: `{one:man}` "mężczyzna", "kocur", "postać męska"; `{one:mangen}`
  /// after "żadnego innego"; `{one:maninny}` its "inny" or "inna" (the
  /// Christmas word is feminine since 2026-12-13); `{ones:men}` and
  /// `{Ones:men}` the plural; and the women, `{ones:women}`: "kobiety",
  /// "kotki", "postacie żeńskie" (cats owner, 2026-12-03).
  String? _man(String? form, Folk folk) {
    final man = genderOne(folk, Gender.male);
    return switch (form) {
      'man' => man.one,
      'mangen' => man.oneGen,
      'maninny' => man.other(1),
      'men' => man.few,
      'women' => genderOne(folk, Gender.female).few,
      _ => null,
    };
  }

  /// What a placeholder stands for. A form is a case (`gen`, `dat`,
  /// `acc`, `ins`, `loc`; none is the nominative) or a word of [plAgree].
  ///
  /// - `{A}`, `{A:gen}`: a name, declined; `{A:byl}`: "był" or "była".
  /// - `{V}`, `{V:acc}`: "rubin", "myszka", "gwiazdka" in a case;
  ///   `{TheV}` the same with a capital; `{V:byl}` agrees with that noun.
  /// - `{one}`, `{ones}`, `{Ones}`: "osoba", "kot", "postać" and their
  ///   plurals in a case; `{one:jeden}` agrees with the noun.
  /// - `{culprit}`: "ten, kto znalazł rubin", "kot, który znalazł
  ///   myszkę", "ten, kto znalazł gwiazdkę" (and `gen`, `ins`);
  ///   `{culprit:is}` is said of the one the lesson's case finds, in that
  ///   one's gender: "ta, która znalazła rubin", "kotka, która znalazła
  ///   myszkę". The key keeps its name; "the one who found the ruby" since
  ///   2026-12-07 (owner, problems 109 and 110), "the thief" from
  ///   2026-12-02 (GEN-059).
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final folk = folkOf(c, mode);
    // The thing or the animal by its own name: "rubin", "myszka".
    final silent = findNoun(find);
    final kase = _caseOf(form);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return kase != null ? silent.of(kase) : _agreed(form, silent.g);
      case 'TheV':
        final said = kase != null ? silent.of(kase) : _agreed(form, silent.g);
        return said == null ? null : capital(said);
      case 'culprit':
        return _culprit(form, c, mode, folk, find);
      case 'one' when form == 'licz' || form == 'liczinny':
        // Those a statement counts, as the cards say them: "osoba",
        // "zwierzak" with the mouse ([countedOf]); `{one:liczinny}` is
        // its "inny" (cat lesson 8, Polish reader, 2026-12-03).
        final counted = countedOf(c, mode, find);
        return form == 'licz' ? counted.one : counted.other(1);
      case 'one':
        final one = plFolk[folk]!.$1;
        return kase != null
            ? one.of(kase)
            : (_man(form, folk) ?? _agreed(form, one.g));
      case 'ones':
        return kase == null ? _man(form, folk) : plFolk[folk]!.$2.of(kase);
      case 'Ones':
        final said = kase == null
            ? _man(form, folk)
            : plFolk[folk]!.$2.of(kase);
        return said == null ? null : capital(said);
      // Whom a statement counts by "on" and "ona" (lesson 9; owner,
      // 2026-12-01): the words of `{one:man}` and `{ones:men}`.
      case 'man':
        return _man('man', folk);
      case 'men':
        return _man('men', folk);
      case 'Men':
        return capital(_man('men', folk)!);
      case 'women':
        return _man('women', folk);
    }
    final person = lessonPersonOf(c, key);
    if (person == null) return null;
    if (kase != null) return personIn(person, kase);
    return _agreed(form, genderOf(person));
  }

  String? _culprit(String? form, CaseDef c, Mode mode, Folk folk, Find find) {
    final what = findNoun(find).acc;
    if (form == 'is') {
      // The one this case finds: a man or a woman, a tom or a she-cat.
      final pos = c.solution;
      final who = pos == null ? -1 : c.answerIn(pos);
      final she = who >= 0 && c.people[who].gender == Gender.female;
      return switch (folk) {
        Folk.cats =>
          she ? 'kotka, która znalazła $what' : 'kot, który znalazł $what',
        Folk.people || Folk.cast =>
          she ? 'ta, która znalazła $what' : 'ten, kto znalazł $what',
      };
    }
    final kase = _caseOf(form);
    if (kase == null) return null;
    switch (folk) {
      case Folk.cats:
        return '${plFolk[Folk.cats]!.$1.of(kase)}, który znalazł $what';
      case Folk.people || Folk.cast:
        final ten = const Noun(
          G.m,
          'ten',
          'tego',
          'temu',
          'tego',
          'tym',
          'tym',
        ).of(kase);
        return '$ten, kto znalazł $what';
    }
  }
}
