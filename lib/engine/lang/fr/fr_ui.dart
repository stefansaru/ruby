/// French: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for.
///
/// The player is addressed with "vous" (see the terminology table in
/// fr.dart).
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'fr_lessons.dart';
import 'fr_names.dart';
import 'fr_statements.dart';

/// The forms of `{one}` in a lesson: (people, cats, Christmas). The
/// Christmas cast is "personnage", masculine (owner, 2026-12-08:
/// characters; "ami" until then).
const Map<String, (String, String, String)>
_oneForms = <String, (String, String, String)>{
  '': ('personne', 'chat', 'personnage'),
  'une': ('une personne', 'un chat', 'un personnage'),
  'num': ('une', 'un', 'un'),
  'la': ('la personne', 'le chat', 'le personnage'),
  'cette': ('cette personne', 'ce chat', 'ce personnage'),
  'seule': ('la seule personne', 'le seul chat', 'le seul personnage'),
  'suivante': (
    'la personne suivante',
    'le chat suivant',
    'le personnage suivant',
  ),
  'UneSeule': ('Une seule personne', 'Un seul chat', 'Un seul personnage'),
  'uneAutre': ('une autre', 'un autre', 'un autre'),
  // Whom a statement counts as a man: "homme" of people, "matou" of
  // cats (owner, 2026-12-03; "mâle" until then), "garçon" at
  // Christmas (owner, 2026-12-01).
  'homme': ('homme', 'matou', 'garçon'),
  'lHomme': ("l'homme", 'le matou', 'le garçon'),
  // Whom the rule against touching speaks of. It binds the mouse too,
  // so with the cats it names no cat (2026-12-01).
  'personne': ('personne', 'aucun', 'personne'),
  // "No {one} can be there" by the story (lesson 3; Gemini review +
  // ChatGPT review, 2026-12-06: "Personne" spoke of people to the cats).
  'Aucun': ('Personne', 'Aucun chat', 'Aucun personnage'),
  // "not about one {one}" (lesson 9, the owner's English of 2026-12-04;
  // ChatGPT + Gemini review, 2026-12-06).
  'dUnSeul': ("d'une seule personne", "d'un seul chat", "d'un seul personnage"),
};

/// The forms of `{ones}` and `{Ones}` in a lesson: (people, cats,
/// Christmas).
const Map<String, (String, String, String)> _onesForms =
    <String, (String, String, String)>{
      '': ('personnes', 'chats', 'personnages'),
      'les': ('les personnes', 'les chats', 'les personnages'),
      'Les': ('Les personnes', 'Les chats', 'Les personnages'),
      'Certaines': (
        'Certaines personnes',
        'Certains chats',
        'Certains personnages',
      ),
      'hommes': ('hommes', 'matous', 'garçons'),
      'femmes': ('femmes', 'chattes', 'filles'),
    };

mixin FrUi on WordingBase, FrCommon {
  /// The name of the game is a working title and is kept as it is ("Ruby
  /// Detective Sudoku" since 2026-12-02, owner).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Chargement…';

  @override
  String get christmasTitleBar => 'Enquêtes de Noël';

  @override
  String get lessonsLabel => 'Tutoriel';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Très facile',
    Tier.easy => 'Facile',
    Tier.normal => 'Normal',
    Tier.hard => 'Difficile',
    Tier.expert => 'Expert',
    Tier.huge => 'Très difficile',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    // The three doors of the main page (2026-12-02, as the English).
    Mode.detective => 'Détective',
    Mode.cat => 'Chats',
    Mode.christmas => 'Noël',
  };

  /// The menu's rules entries and their cards (APP-UX-028): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142).
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Règles du détective',
    Mode.cat => 'Règles des chats',
    Mode.christmas => 'Règles de Noël',
  };

  @override
  List<(String, String)> modeRules(Mode mode) => <(String, String)>[
    for (final (line, about) in _modeRules(mode)) (frTypo(line), about),
  ];

  List<(String, String)> _modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      (
        'Jamais deux personnes dans une même ligne ou une même colonne.',
        'person',
      ),
      ('Personne ne se tient sur un meuble qui remplit une case.', 'person'),
      // Owner, 2026-12-07 (problems 109 and 110; « Le voleur était la
      // seule personne dans une zone avec le rubis. » until then). Draft,
      // TODO 142. « la zone du rubis », not « sa zone », which read as the
      // finder's own (ChatGPT review + agent, 2026-12-07).
      (
        // Owner, 2026-12-08: one pattern in every mode (ChatGPT's wording).
        "La seule personne dans la même zone que le rubis l'a trouvé.",
        'thing',
      ),
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Jamais deux chats dans une même ligne ou une même colonne.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      // « seul avec », the glossary's term; « Le chat seul dans une zone
      // avec » read as a lonely cat (ChatGPT review + agent, 2026-12-07).
      ("Le seul chat dans la même zone que la souris l'a trouvée.", 'mouse'),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      (
        'Jamais deux personnages dans une même ligne ou une même colonne.',
        'friend',
      ),
      (
        // « ni ... ni »: each kind of place barred (ChatGPT review, 2026-12-07).
        "Les rennes n'entrent ni dans les maisons, ni dans les boutiques, ni "
            'dans les salles, ni dans les véhicules.',
        'reindeer',
      ),
      ("Frosty ne va jamais à l'intérieur ni dans les véhicules.", 'frosty'),
      (
        "Le seul personnage dans la même zone que l'objet perdu l'a trouvé.",
        'thing',
      ),
      (caseRuleLine, 'friend'),
    ],
  };

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "..., écrite
  /// sous la grille.", Christmas only, until then), as lesson 13 says it.
  /// Agent draft (TODO 142).
  static const String caseRuleLine =
      'Chaque enquête peut ajouter sa propre règle, affichée au-dessus des '
      'déclarations.';

  /// The lines of an object's card in one story (GEN-078): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142).
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    final who = mode == Mode.christmas ? 'Les personnages' : 'Les personnes';
    return frTypo(switch (use) {
      ObjectUse.inside1 => '$who peuvent être dedans.',
      ObjectUse.inside2 =>
        "$who peuvent être dedans, à l'avant ou à l'arrière.",
      ObjectUse.inside3 =>
        "$who peuvent être dedans, à l'avant, au milieu ou à l'arrière.",
      ObjectUse.tractorSeat => '$who ne peuvent être que sur le siège arrière.',
      // Where one may be, not getting in: the English "can be in it"
      // (ChatGPT review, 2026-12-07; « se mettre dedans » until then).
      ObjectUse.getIn => '$who peuvent être dedans.',
      // "can be on it", not "stand" (owner, 2026-12-12, the gameplay audit A-06).
      ObjectUse.standOn => '$who peuvent être dessus.',
      ObjectUse.nobody => "Personne n'était là.",
      // A kind a cat is in says so here too: a cardboard box the case lets
      // cats climb is still « dans le carton » in the statements and the
      // case's rule line (owner's GEN-070 words, "A cat can be in it.";
      // exploratory play, 2026-12-07). Agent draft (TODO 142).
      ObjectUse.catsOnTop =>
        frInKinds.contains(object)
            ? 'Les chats peuvent être dedans.'
            : "Les chats peuvent s'asseoir dessus.",
      // « dedans » for the kinds a cat is in, as the statements say « dans
      // le pommier », « dans le carton » ([frInKinds]; ChatGPT review +
      // agent, 2026-12-07; « dessus » for every kind until then).
      ObjectUse.catsOn =>
        frInKinds.contains(object)
            ? 'Les chats peuvent être dedans.'
            : 'Les chats peuvent se mettre dessus.',
      ObjectUse.noCat => 'Aucun chat ne peut être ici.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => frTypo(
        "Les chats n'y entrent pas : il y a de l'eau.",
      ),
      ObjectUse.reindeerFrosty =>
        'Les rennes et Frosty ne peuvent pas être ici.',
    });
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073; TODO 142).
  @override
  String catsClimbRule() => frTypo(
    "Les chats peuvent aussi s'asseoir sur les tables, les étagères et les "
    'autres meubles.',
  );

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // The cats are counted as cats and the cast of Christmas as
    // characters (owner, 2026-12-08; friends from 2026-12-01 until then);
    // the silent piece is neither, so they are one fewer than [people].
    final (one, n) = switch (mode) {
      Mode.detective => ('personne', people - 1),
      Mode.cat => ('chat', people - 1),
      Mode.christmas => ('personnage', people - 1),
    };
    return frTypo(
      '${name(NameKind.place, place)}  ·  $size  ·  $n '
      '${n > 1 ? '${one}s' : one}',
    );
  }

  @override
  String get solvedMark => 'Résolue';

  @override
  String get menuLabel => 'Menu';
  @override
  String get headsLabel => 'Têtes';
  @override
  String get lettersLabel => 'Lettres';
  @override
  String get languageLabel => 'Langue';
  @override
  // 17 letters for a menu line of about 18 (ChatGPT review + agent,
  // 2026-12-06; "Numéros de la grille" until then).
  String get gridNumbersLabel => 'Numéros de grille';
  @override
  String get soundLabel => 'Son';
  @override
  String get vibrationLabel => 'Vibration';
  @override
  String get licensesLabel => 'Licences';

  /// The About card and the licences page (2026-12-05, agent drafts of the
  /// owner's English; APP-UX-023, APP-UX-024).
  @override
  String get aboutLabel => 'À propos';
  @override
  String aboutVersion(String version, String build) =>
      'Version $version (compilation $build)';
  @override
  String get aboutStudio => frTypo(
    "Jini Solutions est un petit studio indépendant d'applications basé à "
    'Bucarest, en Roumanie.',
  );

  @override
  String get aboutSprites =>
      frTypo('Tous les sprites utilisés par l’application sont en vente.');

  @override
  String get exampleLabel => 'Exemple\u00A0:';

  @override
  String quoteExample(String sentence) => '«\u00A0$sentence\u00A0»';

  /// Rating, feedback and sharing (2026-12-19, agent drafts read by
  /// nobody fluent; APP-UX-083, APP-UX-084).
  @override
  String get feedbackLabel => 'Évaluation et avis';
  @override
  String get feedbackAsk => frTypo(
    'Vous avez trouvé un problème ? Vous avez une suggestion ou un avis à '
    'nous donner ? Écrivez-nous à l’adresse :',
  );
  @override
  String get feedbackInclude => frTypo('À inclure dans l’e-mail :');
  @override
  String get feedbackAppVersion => 'Version de l’application';
  @override
  String get feedbackPhoneModel => 'Modèle du téléphone';
  @override
  String get feedbackLanguage => 'Langue utilisée';
  @override
  String get feedbackWrite => 'Écrire un e-mail';
  @override
  String get feedbackSubject => 'Avis sur Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Copier l’adresse';
  @override
  String get feedbackCopied => 'Adresse copiée.';
  @override
  String get feedbackNoEmail =>
      'Aucune application de messagerie ne s’est ouverte. Vous pouvez '
      'copier l’adresse ci-dessus.';
  @override
  String get rateLabel => 'Noter le jeu';
  @override
  String get shareLabel => 'Partager le jeu';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, un casse-tête logique avec un petit mystère à '
      'l’intérieur.';
  @override
  // Not the English "shoulders", and "maintenir", the verb for software
  // (ChatGPT + Gemini (second opinion), 2026-12-06).
  String get licencesThanks => frTypo(
    "Ce jeu s'appuie sur des logiciels libres. Merci à toutes les personnes "
    'qui les créent et les maintiennent.',
  );
  @override
  String get licencesSearchHint => 'Rechercher une licence';
  @override
  String get glossarySearchHint => 'Chercher dans le glossaire';
  @override
  String get licencesTitleTick => 'Titre';
  @override
  String get licencesContentTick => 'Contenu';
  @override
  String get licencesCaseTick => 'Respecter la casse';
  @override
  String get licencesNothing => 'Aucun résultat.';
  @override
  String caseLine(int? number, Tier tier) => number == null
      ? tierLabel(tier)
      : frTypo('Enquête $number · ${tierLabel(tier)}');

  @override
  String get randomLabel => 'Créer une enquête au hasard';
  @override
  // 18 letters for a line of about 22 beside "Annuler" (ChatGPT review,
  // 2026-12-07; « Création d'une enquête… », 23, until then).
  String get randomMaking => frTypo('Création en cours…');
  @override
  // 43 letters beside "Annuler" (ChatGPT + Gemini review, 2026-12-06; 58
  // until then); a capital after the ellipsis (ChatGPT review, 2026-12-07).
  String get randomMakingLong =>
      frTypo('Création… Cela peut durer quelques minutes.');
  @override
  String get randomCancel => 'Annuler';
  @override
  String get randomAnother => 'Créer une autre enquête';

  @override
  String get noticeBlocked => "Personne n'était là.";
  // A tap on a blocked square of a Cats case (owner, 2026-12-05,
  // problem 97: "instead of 'Nobody can stand there' perhaps we should
  // say something like 'No cats are there'"). Agent draft (TODO 142).
  @override
  String get noticeNoCat => 'Aucun chat ne peut aller ici.';
  // The water rule of a Cats case (GEN-070), also what a tap on the
  // water says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => frTypo("Les chats ne vont pas dans l'eau.");

  /// A boat, a raft or a canoe on the water (owner, 2026-12-09, R16; the
  /// canoe that afternoon). Agent draft.
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'dans une barque',
          CatFloat.raft => 'sur un radeau',
          CatFloat.canoe => 'dans un canoë',
        },
    ], 'ou');
    return frTypo(
      "Les chats ne vont pas dans l'eau, mais ils peuvent s'asseoir $where.",
    );
  }

  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'eau';
  // The words the float line links to the floats' cards (TODO 313).
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'barque',
    CatFloat.raft => 'radeau',
    CatFloat.canoe => 'canoë',
  };
  @override
  String get noticeMisfit =>
      'Tout le monde est placé, mais quelque chose ne va pas encore.';
  @override
  String get noticeSolved => 'Cette enquête est résolue.';
  @override
  String get noticeNoRandomCase =>
      'Impossible de créer une enquête. Veuillez réessayer.';

  @override
  String get hintButton => 'Indice';
  @override
  String get restartButton => 'Recommencer';
  @override
  String get undoButton => 'Annuler';
  @override
  String get xModeButton => 'Mode X';
  @override
  String get closeButton => 'Fermer';
  @override
  String get zoomResetButton => 'Voir toute la grille';
  @override
  String get moreButton => 'Une déclaration de plus';
  @override
  String get fitsMark => 'Convient';
  @override
  String get doesNotFitMark => 'Ne convient pas';
  @override
  String get caseSolved => 'Enquête résolue';
  @override
  String get nextCase => 'Enquête suivante';
  @override
  String get nextLesson => 'Leçon suivante';
  @override
  String get backToList => 'Retour à la liste';

  @override
  String get walkStart => 'Commencer le tutoriel';
  @override
  String get walkResume => 'Reprendre le tutoriel';
  @override
  String get lastLessonLine => 'C’était la dernière leçon.';
  @override
  String get backToCases => 'Retour aux enquêtes';
  @override
  String get replayLesson => 'Rejouer la leçon';
  @override
  String get walkNext => 'Suivant';
  @override
  String get walkDone => 'Terminé';
  @override
  String get walkYourMove => 'À vous';
  @override
  String get lessonLeaveAsk =>
      frTypo('Quitter la leçon ? Vous la reprendrez depuis le début.');
  @override
  String get lessonLeave => 'Quitter';
  @override
  String get lessonStay => 'Rester';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Livre';
  @override
  String get bookDoorLine => 'Lancez une enquête tirée des livres imprimés.';
  @override
  String get bookPageTitle => 'Enquêtes tirées des livres';
  @override
  String get bookCodePrompt =>
      'Saisissez le code à 6 chiffres imprimé dans l’en-tête de l’enquête.';
  @override
  String get bookRecentHeading => 'Ouvertes récemment';
  @override
  String get bookCodeTypo =>
      'Il y a peut-être une faute de frappe. Vérifiez chaque chiffre.';
  @override
  String get bookCodeUnknown =>
      'Le jeu ne reconnaît pas ce code du livre. Vérifiez le code ou mettez '
      'le jeu à jour.';
  @override
  String get bookCodeNotDigit =>
      'Un code du livre ne contient que des chiffres.';
  @override
  String get bookCodeMenu => 'Code du livre';
  @override
  String get bookBack => 'Retour';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142).
  @override
  String get bookMarkButton => 'Dans le livre imprimé';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Livre',
    BookFact.title => 'Titre',
    BookFact.volume => 'Tome',
    BookFact.edition => 'Édition',
    BookFact.caseNumber => 'Enquête',
    BookFact.appCode => "Code de l'app",
    BookFact.app => 'App',
    BookFact.mode => 'Mode',
    BookFact.difficulty => 'Difficulté',
  };
  @override
  String get bookMoreOnSite =>
      'Pour en savoir plus, rendez-vous sur notre site.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 142).
  @override
  String get bookNotInBook =>
      frTypo("Cette enquête n'est dans aucun livre imprimé.");
  @override
  String get bookPlayFromBook => frTypo("Jouer une grille d'un livre");
  @override
  String get bookQuitAsk => frTypo("Quitter l'enquête en cours ?");
  @override
  String get yesButton => 'Oui';
  @override
  String get noButton => 'Non';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filtrer';
  @override
  String get filterLocation => 'Lieu';
  @override
  String get filterSize => 'Taille';
  @override
  String get filterBook => 'Livre';
  @override
  String get filterEdition => 'Édition';
  @override
  String get filterDifficulty => 'Difficulté';
  @override
  String get filterClear => 'Effacer';
  @override
  String get filterNoMatch => 'Aucune enquête ne correspond à ce filtre.';
  @override
  String get hideGrids => 'Masquer les grilles';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Du livre';
  @override
  String get filterNotFromBook => 'Hors du livre';
  @override
  String get filterAnyBook => 'Toutes';
  @override
  String get recentDoorLabel => 'Récentes';
  @override
  String get recentDoorLine => 'Vos dernières enquêtes, dans tous les modes.';
  @override
  String get recentEmpty => frTypo("Aucune enquête jouée pour l'instant.");

  @override
  String get glossaryLabel => 'Glossaire';
  @override
  String get objectsHeading => 'Objets';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String get rulesHeading => 'Règles de l’enquête';
  @override
  String get statementsHeading => 'Déclarations';

  /// The card of an object stands under the object's name, so it says
  /// "il", "elle", "ils" or "elles" by the noun (a table is "elle", a bed
  /// "il", reeds "ils"); "Cet objet" for a key the table does not have.
  /// (Until 2026-12-01 the card was not told which object it was of and
  /// said "cet objet" every time.)
  (String, bool) _it(String object) {
    final n = frObjects[object];
    if (n == null) return ('Cet objet', false);
    return ('${n.fem ? 'Elle' : 'Il'}${n.plural ? 's' : ''}', n.plural);
  }

  @override
  String objectSits(String object, {Mode mode = Mode.detective}) =>
      // The cats' card (owner, 2026-12-04, "Approve all"): "dedans" for the
      // kinds a cat is in ([frInKinds]). Agent draft (TODO 142).
      // « dedans » for everyone in the bathtub (owner, 2026-12-07, problem
      // 118; ChatGPT review, 2026-12-07: the card still said « dessus »).
      // « dedans » for a person in a vehicle (owner, 2026-12-09, R08).
      mode == Mode.cat
      ? 'Un chat peut être ${frInKinds.contains(object) ? 'dedans' : 'dessus'}.'
      : 'On peut être '
            '${frInKinds.contains(object) || vehicleKinds.contains(object) ? 'dedans' : 'dessus'}.';
  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    final (String it, bool plural) = _it(object);
    // One sentence, the size in it (owner, 2026-12-04, problem 76).
    final its = plural ? 'leurs' : 'ses';
    final fills = most != null && most != squares
        ? 'toutes $its cases ($squares ou $most)'
        : switch (squares) {
            1 => plural ? 'leur case' : 'sa case',
            2 => '$its deux cases',
            _ => '$its $squares cases',
          };
    final nobody = mode == Mode.cat ? 'aucun chat' : 'personne';
    return frTypo(
      '$it ${plural ? 'remplissent' : 'remplit'} $fills : $nobody ne peut '
      'y être.',
    );
  }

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
        : '$squares ou $most';
    final (String it, bool plural) = _it(object);
    final covers = '$it ${plural ? 'couvrent' : 'couvre'} $many cases.';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) {
      return frTypo(covers);
    }
    // The object named, as the English does ("on" the sofa, not "beside"
    // the sofa's other square), and never "case voisine", the word of the
    // rule against touching (ChatGPT + Gemini review, 2026-12-06; until then
    // « dessus », pas « à côté » de la case voisine).
    final n = frObjects[object];
    final the = n == null ? 'cet objet' : n.theWord;
    final ofIt = n == null ? 'de cet objet' : '${n.du}${n.word}';
    final other = squares == 2 && (most == null || most == 2)
        ? "de l'autre case"
        : 'des autres cases';
    if (mode == Mode.cat) {
      // The owner's cat wording (2026-12-04, "Approve all"). Agent draft.
      final on = frInKinds.contains(object) ? 'dans' : 'sur';
      return frTypo(
        "$covers Si un chat est sur l'une de ces cases, il est « $on » $the, "
        'pas « à côté » $other $ofIt.',
      );
    }
    // "in" the bathtub, as the English (owner, 2026-12-07, problem 118;
    // ChatGPT review, 2026-12-07: « sur » la baignoire until then).
    // Shorter since 2026-12-09 (owner, R41: "Someone on one of its squares
    // is "on" the bed, not "beside" it.").
    final its = plural ? 'leurs' : 'ses';
    if (frInKinds.contains(object)) {
      return frTypo(
        "$covers Quelqu'un dans l'une de $its cases est « dans » $the, pas "
        '« à côté ».',
      );
    }
    return frTypo(
      "$covers Quelqu'un sur l'une de $its cases est « sur » $the, pas "
      '« à côté ».',
    );
  }

  @override
  Set<String> get sameAsEnglish => const <String>{
    'Ruby Detective Sudoku',
    // The books' page range, the same words in French (2026-12-08).
    'pages {from}–{to}',
    // The place, the same name (owner, 2026-12-08: simply "Paris").
    'Paris',
    // The object, the same word in French (2026-12-03).
    'stalagmites',
    // The ski resort's run, a French word (GEN-103, 2026-12-13).
    'Piste',
    'Menu',
    'Normal',
    'Expert',
    'Licences',
    // The menu entry, the same word in French (2026-12-03, APP-UX-018).
    'Vibration',
    // Headings of the printed books, the same words in French (2026-12-08,
    // APP-L10N-004).
    'Notes',
    'Solution',
    'Solutions',
    'Hall',
    'Bar',
    'Suite',
    'Garage',
    'Restaurant',
    // French words that English writes the same way (2026-12-01: a test
    // fails on a name left as in English unless it is listed here).
    // Objects:
    'table',
    'piano',
    'bus',
    'statue',
    'vase',
    'cactus',
    'mannequin',
    'dune',
    // Areas:
    'Dunes',
    'Boulevard',
    'Canal',
    'Temple',
    'Ghat',
    'Pub',
    'Avenue',
    'Chalet',
    // Places (the id of the setting):
    'train',
    'camp',
    'village',
    'jungle',
  };

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      frTypo(lessonEntry(frLessons, english, lessonId) ?? english);

  @override
  Iterable<String> get lessonSources => frLessons.keys;

  /// A name of a lesson's cast in [form]: none ("Anna", "le Père Noël"),
  /// "Le" (at the start of a sentence: "Anna", "Le Père Noël"), "de"
  /// ("d'Anna", "de Ben", "du Père Noël"), "que" ("qu'Anna", "que la Mère
  /// Noël"), "e" (the ending of an adjective that agrees: "" or "e"), "il",
  /// "Il", "le", "lui", "seul", "leSeul". The article of Père Noël and Mère
  /// Noël: owner, 2026-12-06 (review walkthrough), [frNameArticle].
  @override
  String personForm(Person person, String? form) =>
      _personForm(person, form) ?? personName(person);

  String? _personForm(Person person, String? form) {
    final who = personName(person);
    final fem = person.gender == Gender.female;
    final said = '${frNameArticle(who)}$who';
    return switch (form) {
      null => said,
      'Le' => '${frNameArticle(who, first: true)}$who',
      'de' => '${frDeName(who)}$who',
      'que' => '${frQue(said)}$said',
      'e' => fem ? 'e' : '',
      'il' => fem ? 'elle' : 'il',
      'Il' => fem ? 'Elle' : 'Il',
      'le' => fem ? 'la' : 'le',
      'lui' => fem ? 'elle' : 'lui',
      'seul' => fem ? 'seule' : 'seul',
      'leSeul' => fem ? 'la seule' : 'le seul',
      _ => null,
    };
  }

  /// `{V}` is "le rubis", "la souris", "l'étoile"; its forms are "de"
  /// ("du rubis", "du cadeau"), "a" ("au rubis", "au cadeau"), "e" (the
  /// ending of an adjective that agrees), "il", "Il", "le" ("les" for a
  /// plural noun). `{culprit}` is said of nobody in particular; `{culprit:C}` of
  /// person C, and agrees ("celle qui a trouvé le rubis", "celle qui a
  /// trouvé l'étoile"). The detective's words since 2026-12-07 (owner,
  /// problems 109 and 110; a thief from 2026-12-02, GEN-059); a draft no
  /// native speaker has read (TODO 142).
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final word = _lessonWord(key, form, c, mode);
    return word == null ? null : frTypo(word);
  }

  String? _lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final christmas = c.lost != null;
    final cat = mode == Mode.cat && !christmas;
    // The thing or the animal by its name: "le rubis", "la souris".
    final silent = findEntry(find).noun;
    // The word of the story: (people, cats, Christmas).
    String? pick(Map<String, (String, String, String)> table, [String? f]) {
      final forms = table[f ?? form ?? ''];
      if (forms == null) return null;
      return christmas ? forms.$3 : (cat ? forms.$2 : forms.$1);
    }

    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        final many = silent.plural;
        return switch (form) {
          null => silent.theWord,
          'de' => '${silent.du}${silent.word}',
          'a' => '${silent.au}${silent.word}',
          'e' => '${silent.fem ? 'e' : ''}${many ? 's' : ''}',
          'il' =>
            many
                ? (silent.fem ? 'elles' : 'ils')
                : (silent.fem ? 'elle' : 'il'),
          'Il' =>
            many
                ? (silent.fem ? 'Elles' : 'Ils')
                : (silent.fem ? 'Elle' : 'Il'),
          'le' => many ? 'les' : (silent.fem ? 'la' : 'le'),
          _ => null,
        };
      case 'TheV':
        return capital(silent.theWord);
      case 'culprit':
        final person = form == null ? null : lessonPersonOf(c, form);
        if (form != null && person == null) return null;
        final fem = person?.gender == Gender.female;
        final f = findEntry(find);
        // "celui qui a trouvé le rubis" since 2026-12-07 (owner, problems
        // 109 and 110; "le voleur" from 2026-12-02).
        if (cat) return 'le chat qui ${f.did} ${f.noun.theWord}';
        return '${fem ? 'celle' : 'celui'} qui ${f.did} ${f.noun.theWord}';
      case 'one':
        return pick(_oneForms);
      case 'ones':
        return pick(_onesForms);
      case 'Ones':
        final said = pick(_onesForms);
        return said == null ? null : capital(said);
      // Whom a statement counts by "il" and "elle" (lesson 9; owner,
      // 2026-12-01): the same words as `{one:homme}` and `{ones:hommes}`.
      case 'man':
        return pick(_oneForms, 'homme');
      case 'men':
        return pick(_onesForms, 'hommes');
      case 'Men':
        final said = pick(_onesForms, 'hommes');
        return said == null ? null : capital(said);
      case 'women':
        return pick(_onesForms, 'femmes');
    }
    final person = lessonPersonOf(c, key);
    return person == null ? null : _personForm(person, form);
  }
}
