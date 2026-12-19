/// Italian: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for. The player is addressed as
/// "tu" ("Tocca la sedia", "Riprova"). Agent draft of 2026-12-07 (TODO
/// 142).
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'it_lessons.dart';
import 'it_names.dart';
import 'it_statements.dart';

mixin ItUi on WordingBase, ItNames, ItCommon {
  /// A working title, and a name: it stays as it is ("Ruby Detective
  /// Sudoku" since 2026-12-02, owner).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Caricamento…';

  @override
  String get christmasTitleBar => 'Casi di Natale';

  @override
  String get lessonsLabel => 'Tutorial';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Molto facile',
    Tier.easy => 'Facile',
    Tier.normal => 'Normale',
    Tier.hard => 'Difficile',
    Tier.expert => 'Esperto',
    // "Molto difficile", as "Molto facile" (the coordinator under the
    // owner's permission, 2026-12-08, a tester's question; "Durissimo"
    // until then).
    Tier.huge => 'Molto difficile',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    // The three doors of the main page (owner, 2026-12-02).
    Mode.detective => 'Detective',
    Mode.cat => 'Gatti',
    Mode.christmas => 'Natale',
  };

  /// The menu's rules entries and their cards (APP-UX-028).
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Regole del detective',
    Mode.cat => 'Regole dei gatti',
    Mode.christmas => 'Regole di Natale',
  };

  @override
  List<(String, String)> modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      // owner, 2026-12-06: never two, as a grid may have an empty column.
      ('Mai due persone nella stessa riga o colonna.', 'person'),
      ('Nessuno può stare su un mobile che occupa tutta la casella.', 'person'),
      // Owner, 2026-12-07 (problems 109 and 110): found, never taken.
      (
        // Owner, 2026-12-08: one pattern in every mode (ChatGPT's wording).
        "L'unica persona nella stessa zona del rubino l'ha trovato.",
        'thing',
      ),
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      ('Mai due gatti nella stessa riga o colonna.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      (
        // Owner, 2026-12-08 (the Italian walkthrough, Q2): the shape of the
        // Christmas line.
        "L'unico gatto nella stessa zona del topo l'ha trovato.",
        'mouse',
      ),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      ('Mai due personaggi nella stessa riga o colonna.', 'friend'),
      ('Le renne non entrano in case, negozi, sale o veicoli.', 'reindeer'),
      ('Frosty non entra mai in un edificio né in un veicolo.', 'frosty'),
      (
        // ChatGPT's alternative (2026-12-08, the Italian walkthrough, IT7).
        "L'unico personaggio nella stessa zona dell'oggetto perso l'ha "
            'trovato.',
        'thing',
      ),
      (caseRuleLine, 'friend'),
    ],
  };

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "...,
  /// scritta sotto la griglia.", Christmas only, until then). Agent draft
  /// (TODO 142).
  static const String caseRuleLine =
      'Ogni caso può aggiungere una sua regola, scritta sopra le '
      'dichiarazioni.';

  /// The lines of an object's card in one story (GEN-078).
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    // Owner, 2026-12-08: characters ("Gli amici" until then).
    final who = mode == Mode.christmas ? 'I personaggi' : 'Le persone';
    return switch (use) {
      // Where one can be, not how one gets there, and "inside" said as the
      // English says it (ChatGPT review, 2026-12-07, second round).
      ObjectUse.inside1 => '$who possono starci dentro.',
      ObjectUse.inside2 => '$who possono starci dentro, davanti o dietro.',
      ObjectUse.inside3 =>
        '$who possono starci dentro, davanti, in mezzo o dietro.',
      ObjectUse.tractorSeat => '$who possono stare solo sul sedile posteriore.',
      ObjectUse.getIn => '$who possono starci dentro.',
      ObjectUse.standOn => '$who possono starci sopra.',
      ObjectUse.nobody => "Lì non c'era nessuno.",
      // A kind a cat is in says so (the English "Cats can be in it.",
      // owner, 2026-12-08; [itInKinds]).
      ObjectUse.catsOnTop =>
        itInKinds.contains(object)
            ? 'I gatti possono starci dentro.'
            : 'I gatti possono sedersi sopra.',
      ObjectUse.catsOn =>
        itInKinds.contains(object)
            ? 'I gatti possono starci dentro.'
            : 'I gatti possono starci sopra.',
      ObjectUse.noCat => 'Nessun gatto può stare qui.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => 'I gatti non ci entrano: contiene acqua.',
      ObjectUse.reindeerFrosty => 'Le renne e Frosty non possono stare qui.',
    };
  }

  /// The owner's English of 2026-12-05 (GEN-073).
  @override
  String catsClimbRule() =>
      'I gatti possono stare anche su tavoli, scaffali e altri mobili.';

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // [people] counts the silent piece too, and it is neither a cat nor
    // a character: those lists say one fewer.
    final n = people - 1;
    final who = switch (mode) {
      Mode.detective => n == 1 ? 'persona' : 'persone',
      Mode.cat => n == 1 ? 'gatto' : 'gatti',
      Mode.christmas => n == 1 ? 'personaggio' : 'personaggi',
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $n $who';
  }

  @override
  String get solvedMark => 'Risolto';

  @override
  String get menuLabel => 'Menu';
  @override
  String get headsLabel => 'Volti';
  @override
  String get lettersLabel => 'Lettere';
  @override
  String get languageLabel => 'Lingua';
  @override
  String get gridNumbersLabel => 'Numeri ai bordi';
  @override
  String get soundLabel => 'Suoni';
  @override
  String get vibrationLabel => 'Vibrazione';
  @override
  String get licensesLabel => 'Licenze';

  /// The About card and the licences page (APP-UX-023, APP-UX-024).
  @override
  String get aboutLabel => 'Informazioni';
  @override
  String aboutVersion(String version, String build) =>
      'Versione $version (build $build)';
  @override
  String get aboutStudio =>
      'Jini Solutions è un piccolo studio indipendente che sviluppa app a '
      'Bucarest, in Romania.';

  @override
  String get aboutSprites => 'Tutti gli sprite usati dall’app sono in vendita.';

  @override
  String get exampleLabel => 'Esempio:';

  @override
  String quoteExample(String sentence) => '«$sentence»';

  /// Rating, feedback and sharing (2026-12-19, agent drafts read by
  /// nobody fluent; APP-UX-083, APP-UX-084).
  @override
  String get feedbackLabel => 'Valutazione e feedback';
  @override
  String get feedbackAsk =>
      'Hai trovato un problema? Hai un suggerimento o un parere per noi? '
      'Scrivici un’email a:';
  @override
  String get feedbackInclude => 'Includi nell’email:';
  @override
  String get feedbackAppVersion => 'Versione dell’app';
  @override
  String get feedbackPhoneModel => 'Modello del telefono';
  @override
  String get feedbackLanguage => 'Lingua usata';
  @override
  String get feedbackWrite => 'Scrivi un’email';
  @override
  String get feedbackSubject => 'Feedback su Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Copia l’indirizzo';
  @override
  String get feedbackCopied => 'Indirizzo copiato.';
  @override
  String get feedbackNoEmail =>
      'Non si è aperta nessuna app di posta. Puoi copiare l’indirizzo qui '
      'sopra.';
  @override
  String get rateLabel => 'Valuta il gioco';
  @override
  String get shareLabel => 'Condividi il gioco';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, un rompicapo logico con un piccolo mistero '
      'dentro.';
  @override
  String get licencesThanks =>
      'Questo gioco usa software open source. Grazie a tutte le persone che '
      'lo sviluppano e lo tengono aggiornato.';
  @override
  String get licencesSearchHint => 'Cerca nelle licenze';
  @override
  String get glossarySearchHint => 'Cerca nel glossario';
  @override
  String get licencesTitleTick => 'Titolo';
  @override
  String get licencesContentTick => 'Contenuto';
  @override
  String get licencesCaseTick => 'Distingui maiuscole';
  @override
  String get licencesNothing => 'Nessun risultato.';
  @override
  String caseLine(int? number, Tier tier) =>
      number == null ? tierLabel(tier) : 'Caso $number · ${tierLabel(tier)}';

  @override
  String get randomLabel => 'Crea un caso casuale';
  @override
  String get randomMaking => 'Creo un caso…';
  @override
  String get randomMakingLong => 'Creo un caso… può volerci qualche minuto';
  @override
  String get randomCancel => 'Annulla';
  @override
  String get randomAnother => 'Crea un altro caso';

  @override
  String get noticeBlocked => "Lì non c'era nessuno.";
  // A tap on a blocked square of a Cats case (owner, 2026-12-05, problem
  // 97).
  @override
  String get noticeNoCat => 'Lì non può stare nessun gatto.';
  // The water rule of a Cats case (GEN-070), also what a tap on the water
  // says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => "I gatti non entrano nell'acqua.";

  /// A boat, a raft or a canoe on the water (owner, 2026-12-09, R16; the
  /// canoe that afternoon). Agent draft.
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          // "in una barca", as the English (ChatGPT, 2026-12-09).
          CatFloat.boat => 'in una barca',
          CatFloat.raft => 'su una zattera',
          CatFloat.canoe => 'in una canoa',
        },
    ], 'o');
    return "I gatti non entrano nell'acqua, ma possono stare $where.";
  }

  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'acqua';
  // The words the float line links to the floats' cards (TODO 313).
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'barca',
    CatFloat.raft => 'zattera',
    CatFloat.canoe => 'canoa',
  };
  @override
  String get noticeMisfit => 'Sono tutti sulla griglia, ma qualcosa non torna.';
  @override
  String get noticeSolved => 'Questo caso è risolto.';
  @override
  String get noticeNoRandomCase =>
      // No masculine "I" (ChatGPT review, 2026-12-07, second round).
      'Non è stato possibile creare un caso. Riprova.';

  @override
  String get hintButton => 'Indizio';
  @override
  String get restartButton => 'Ricomincia';
  @override
  String get undoButton => 'Annulla mossa';
  @override
  String get xModeButton => 'Modalità X';
  @override
  String get closeButton => 'Chiudi';
  @override
  String get zoomResetButton => 'Mostra tutta la griglia';
  @override
  String get moreButton => 'Una dichiarazione in più';
  @override
  String get fitsMark => 'Corrisponde';
  @override
  String get doesNotFitMark => 'Non corrisponde';
  @override
  String get caseSolved => 'Caso risolto';
  @override
  String get nextCase => 'Caso successivo';
  @override
  String get nextLesson => 'Lezione successiva';
  @override
  String get backToList => "Torna all'elenco";

  @override
  String get walkStart => 'Inizia il tutorial';
  @override
  String get walkResume => 'Continua il tutorial';
  @override
  String get lastLessonLine => "Era l'ultima lezione.";
  @override
  String get backToCases => 'Torna ai casi';
  @override
  String get replayLesson => 'Rifai la lezione';
  @override
  String get walkNext => 'Avanti';
  @override
  String get walkDone => 'Fatto';
  @override
  String get walkYourMove => 'Tocca a te';
  @override
  String get lessonLeaveAsk => 'Uscire dalla lezione? La ricomincerai da capo.';
  @override
  String get lessonLeave => 'Esci';
  @override
  String get lessonStay => 'Resta';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Libro';
  @override
  String get bookDoorLine => 'Affronta un caso tratto dai libri stampati.';
  @override
  String get bookPageTitle => 'Casi tratti dai libri';
  @override
  String get bookCodePrompt =>
      'Digita il codice di 6 cifre stampato nell’intestazione del caso.';
  @override
  String get bookRecentHeading => 'Aperti di recente';
  @override
  String get bookCodeTypo =>
      'Potresti aver digitato male il codice. Controlla ogni cifra.';
  @override
  String get bookCodeUnknown =>
      'Il gioco non riconosce questo codice del libro. Controlla il codice o '
      'aggiorna il gioco.';
  @override
  String get bookCodeNotDigit => 'Un codice del libro ha solo cifre.';
  @override
  String get bookCodeMenu => 'Codice del libro';
  @override
  String get bookBack => 'Indietro';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142, 265).
  @override
  String get bookMarkButton => 'Nel libro stampato';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Libro',
    BookFact.title => 'Titolo',
    BookFact.volume => 'Volume',
    BookFact.edition => 'Edizione',
    BookFact.caseNumber => 'Caso',
    BookFact.appCode => 'Codice app',
    BookFact.app => 'App',
    BookFact.mode => 'Modalità',
    BookFact.difficulty => 'Difficoltà',
  };
  @override
  String get bookMoreOnSite => 'Scopri di più sul nostro sito.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 265).
  @override
  String get bookNotInBook => 'Questo caso non è in nessun libro stampato.';
  @override
  String get bookPlayFromBook => 'Gioca una griglia da un libro';
  @override
  String get bookQuitAsk => 'Uscire dal caso in corso?';
  @override
  String get yesButton => 'Sì';
  @override
  String get noButton => 'No';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filtra';
  @override
  String get filterLocation => 'Luogo';
  @override
  String get filterSize => 'Dimensione';
  @override
  String get filterBook => 'Libro';
  @override
  String get filterEdition => 'Edizione';
  @override
  String get filterDifficulty => 'Difficoltà';
  @override
  String get filterClear => 'Azzera';
  @override
  String get filterNoMatch => 'Nessun caso corrisponde a questo filtro.';
  @override
  String get hideGrids => 'Nascondi le griglie';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Dal libro';
  @override
  String get filterNotFromBook => 'Non dal libro';
  @override
  String get filterAnyBook => 'Tutti';
  @override
  String get recentDoorLabel => 'Recenti';
  @override
  String get recentDoorLine => 'Gli ultimi casi giocati, in tutte le modalità.';
  @override
  String get recentEmpty => 'Nessun caso giocato finora.';

  @override
  String get glossaryLabel => 'Glossario';
  @override
  String get objectsHeading => 'Oggetti';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String get rulesHeading => 'Regole del caso';
  @override
  String get statementsHeading => 'Dichiarazioni';

  /// The card of an object one can be on: "Qualcuno può starci sopra.";
  /// the cats' card "Un gatto può starci sopra." ("dentro" for the kinds a
  /// cat is in, [itInKinds]; owner, 2026-12-04, "Approve all").
  @override
  String objectSits(String object, {Mode mode = Mode.detective}) {
    final who = mode == Mode.cat ? 'Un gatto' : 'Qualcuno';
    // A cat in a tree: "sull'albero", as the statements say (ChatGPT and
    // Gemini, 2026-12-07; "tra i rami" from the first round).
    if (mode == Mode.cat && (object == 'tree' || object == 'apple tree')) {
      return "Un gatto può stare sull'albero.";
    }
    // "dentro" in every mode for the kinds one is in, the bathtub too
    // (owner, 2026-12-07, problem 118; English `enInKinds`; it said
    // "sopra" outside Cats until the ChatGPT review, second round).
    // "dentro" for a person in a vehicle (owner, 2026-12-09, R08).
    final where =
        itInKinds.contains(object) ||
            (mode != Mode.cat && vehicleKinds.contains(object))
        ? 'dentro'
        : 'sopra';
    return '$who può starci $where.';
  }

  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    // One sentence, the size in it (owner, 2026-12-04, problem 76).
    final fills = most != null && most != squares
        ? 'tutte le sue caselle ($squares o $most)'
        : switch (squares) {
            1 => 'la sua casella',
            2 => 'entrambe le sue caselle',
            _ => 'tutte e $squares le sue caselle',
          };
    final nobody = mode == Mode.cat
        ? 'nessun gatto può starci'
        : 'nessuno può starci';
    return '${itObjects[object]?.plural ?? false ? 'Occupano' : 'Occupa'} '
        '$fills: $nobody.';
  }

  /// The second sentence names the object ("è sul tappeto, non accanto al
  /// tappeto"): a pronoun alone would be taken for one of the squares.
  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
    Mode mode = Mode.detective,
  }) {
    final many = most == null || most == squares
        ? '$squares'
        : '$squares o $most';
    final n = itObjects[object];
    final covers = n != null && n.plural ? 'Occupano' : 'Occupa';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit ||
        n == null ||
        (mode != Mode.cat && vehicleKinds.contains(object))) {
      return '$covers $many caselle.';
    }
    // «nella vasca» in every mode (owner, 2026-12-07, problem 118).
    final on = n.withPre(itInKinds.contains(object) ? 'in' : 'su');
    // "accanto» all'altra casella del divano": the object's other square
    // named, as the owner's English of 2026-12-01 says it (ChatGPT review,
    // 2026-12-07).
    final one = squares == 2 && (most == null || most == 2);
    final other = one
        ? "all'altra casella ${n.withPre('di')}"
        : 'alle altre caselle ${n.withPre('di')}';
    if (mode == Mode.cat) {
      // The owner's cat wording (2026-12-04, "Approve all").
      return '$covers $many caselle. Un gatto su una di queste caselle è '
          '«$on», non «accanto» $other.';
    }
    // Shorter since 2026-12-09 (owner, R41: "Someone on one of its squares
    // is "on" the bed, not "beside" it.").
    final its = n.plural ? 'loro' : 'sue';
    final at = itInKinds.contains(object) ? 'in' : 'su';
    return '$covers $many caselle. Chi sta $at una delle $its caselle è '
        '«$on», non «accanto».';
  }

  /// What is the same word in Italian and in English, on purpose.
  @override
  Set<String> get sameAsEnglish => const <String>{
    // The game's name is English in every language (owner, 2026-12-02).
    'Ruby Detective Sudoku',
    'Tutorial',
    'Detective',
    'Menu',
    // Names that are the same word in both languages.
    'Bar', 'Pub', 'Suite', 'Chalet', 'Garage', 'Ghat', 'Paddock',
    'Reception', 'cactus', 'server', 'pallet', 'Solarium',
  };

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(itLessons, english, lessonId) ?? english;

  @override
  Iterable<String> get lessonSources => itLessons.keys;

  /// The forms of the word for one of those who make statements, by its
  /// gender: `{one}`, `{one:un}`, `{one:il}`, `{one:quel}`, `{one:prossimo}`,
  /// `{one:al prossimo}`, `{one:unico}`, `{one:altro}`; a capital first
  /// letter in the form gives one in the word (`{one:Un}`).
  String? _one(String noun, bool fem, String? form) {
    final n = fem ? ItNoun.f(noun) : ItNoun.m(noun);
    return switch (form) {
      null => noun,
      'un' => n.withUn,
      'il' => n.the,
      'quel' =>
        fem
            ? 'quella $noun'
            : (itLo(noun)
                  ? 'quello $noun'
                  : (itVowel(noun) ? "quell'$noun" : 'quel $noun')),
      'prossimo' => fem ? 'la prossima $noun' : 'il prossimo $noun',
      'alprossimo' => fem ? 'alla prossima $noun' : 'al prossimo $noun',
      'unico' => fem ? "l'unica $noun" : "l'unico $noun",
      'altro' => fem ? "un'altra" : 'un altro',
      _ => null,
    };
  }

  /// The same for several: `{ones}`, `{ones:i}`, `{ones:alcuni}`.
  String? _ones(String noun, bool fem, String? form) => switch (form) {
    null => noun,
    'i' => '${itArt(noun, fem: fem, plural: true)}$noun',
    'alcuni' => '${fem ? 'alcune' : 'alcuni'} $noun',
    'due' => 'due $noun',
    _ => null,
  };

  /// What a placeholder stands for. The forms Italian defines:
  ///
  /// - `{V}` "il rubino", `{V:di}` "del rubino", `{V:a}` "al rubino",
  ///   `{V:con}` "con il rubino", `{TheV}` "Il rubino";
  /// - `{culprit}` "chi ha trovato il rubino" (nobody in particular),
  ///   `{culprit:it}` agreeing with the one it is in this lesson ("la gatta
  ///   che ha trovato il topo");
  /// - `{one}` and `{ones}` with the forms of [_one] and [_ones];
  /// - `{man}`, `{men}`, `{Men}`, `{women}`: "uomo", "uomini", "Uomini",
  ///   "donne"; for cats "gatto maschio", "gatti maschi", "gatte"; at
  ///   Christmas "ragazzo", "ragazzi", "ragazze"; `{man:un}`;
  /// - `{solo:A}` "da solo" or "da sola", agreeing with that person;
  /// - `{unico:B}` "l'unica persona" / "l'unico" / "l'unica";
  /// - `{sq:D3}` a square.
  ///
  /// A form that begins with a capital gives the same words with a
  /// capital: `{ones:I}` "Le persone".
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    if (key == 'sq') return lessonSquareWord(c, form);
    if (form != null &&
        form.isNotEmpty &&
        const <String>{'one', 'ones', 'man', 'men', 'women'}.contains(key) &&
        form[0] != form[0].toLowerCase()) {
      final lower = form[0].toLowerCase() + form.substring(1);
      final said = lessonWord(key, lower, c, mode);
      return said == null ? null : capital(said);
    }
    final find = findOf(c, mode);
    final cast = castOf(c, mode);
    // The thing or the animal by its name: "il rubino", "il topo".
    final v = findWords(find).noun;
    final (one, ones, fem) = switch (cast) {
      ItCast.people => ('persona', 'persone', true),
      ItCast.cats => ('gatto', 'gatti', false),
      // Owner, 2026-12-08: characters ("amico", "amici" until then).
      ItCast.christmas => ('personaggio', 'personaggi', false),
    };
    switch (key) {
      case 'V':
        return switch (form) {
          null => v.the,
          'di' => v.withPre('di'),
          'a' => v.withPre('a'),
          'da' => v.withPre('da'),
          'con' => 'con ${v.the}',
          'lo' => v.lo,
          _ => null,
        };
      case 'TheV':
        return form == null ? capital(v.the) : null;
      case 'culprit':
        if (form != null && form != 'it') return null;
        final solution = c.solution;
        final female =
            form == 'it' &&
            solution != null &&
            c.people[c.answerIn(solution)].gender == Gender.female;
        final found = findWords(find).didIt;
        return switch (cast) {
          // "the one who found the ruby" (owner, 2026-12-07, problems 109
          // and 110).
          ItCast.cats => '${female ? 'la gatta' : 'il gatto'} che $found',
          ItCast.people || ItCast.christmas => 'chi $found',
        };
      case 'one':
        return _one(one, fem, form);
      case 'ones':
        return _ones(ones, fem, form);
      case 'Ones':
        return form == null ? capital(ones) : null;
      case 'man':
        return _one(
          switch (cast) {
            ItCast.people => 'uomo',
            ItCast.cats => 'gatto maschio',
            ItCast.christmas => 'ragazzo',
          },
          false,
          form,
        );
      case 'men' || 'Men':
        final men = _ones(
          switch (cast) {
            ItCast.people => 'uomini',
            ItCast.cats => 'gatti maschi',
            ItCast.christmas => 'ragazzi',
          },
          false,
          form,
        );
        return key == 'Men' && men != null ? capital(men) : men;
      case 'women':
        return _ones(
          switch (cast) {
            ItCast.people => 'donne',
            ItCast.cats => 'gatte',
            ItCast.christmas => 'ragazze',
          },
          true,
          form,
        );
      case 'unico':
        final who = form == null ? null : lessonPersonOf(c, form);
        if (who == null) return null;
        if (cast == ItCast.people) return "l'unica persona";
        return who.gender == Gender.female ? "l'unica" : "l'unico";
      case 'solo':
        final who = form == null ? null : lessonPersonOf(c, form);
        if (who == null) return null;
        return who.gender == Gender.female ? 'da sola' : 'da solo';
    }
    final person = lessonPersonOf(c, key);
    return person == null ? null : personForm(person, form);
  }
}
