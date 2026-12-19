/// The words of the printed books in French (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08). Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142). The words of the game are kept:
/// "case", "grille", "zone", "déclaration", "Enquête", and "vous" as in
/// "How to play" ("Lisez", "Placez"). [frTypo] puts the narrow spaces.
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'fr_names.dart';

mixin FrBook on WordingBase, FrCommon {
  @override
  String bookLine(BookLine line) => frTypo(switch (line) {
    BookLine.contents => 'Sommaire',
    BookLine.howToPlay => 'Comment jouer',
    BookLine.stuck => 'Si vous bloquez',
    BookLine.tip1 =>
      'Utilisez un crayon. Notez une lettre sur une case si vous savez '
          'qui y placer. Faites une petite croix sur les cases où personne '
          'ne peut se placer.',
    BookLine.tip2 =>
      'Commencez par les déclarations qui laissent peu de cases '
          'possibles : sur un objet, à la fois dans une ligne et dans une '
          'colonne, ou dans une petite zone.',
    BookLine.tip3 =>
      'Dès que vous placez quelqu’un, marquez d’une croix les autres '
          'cases de sa ligne et de sa colonne.',
    BookLine.tip4 =>
      'S’il ne reste qu’une case possible dans une ligne ou une '
          'colonne, c’est forcément là que se trouve quelqu’un ou ce qui '
          'est perdu.',
    BookLine.tip5 =>
      'Relisez une déclaration après chaque placement. Même si elle '
          'vous aidait peu au départ, elle peut maintenant ne laisser '
          "qu'une seule case possible.",
    BookLine.tip6 =>
      "Si une déclaration dit que quelqu'un était seul, ce qui est "
          "perdu n'était pas dans sa zone.",
    BookLine.wordsTitle => 'Le sens des mots',
    BookLine.wordsNote =>
      'Une case colorée avec une coche est une case autorisée par la '
          'déclaration. Une croix rouge marque une case qui ne compte pas. '
          'Une lettre dans un cercle représente une personne déjà placée.',
    BookLine.seeTitle => 'Ce que vous verrez sur la grille',
    BookLine.canBeOnTitle => 'Objets sur lesquels on peut se placer',
    BookLine.canBeOnNote =>
      "Une déclaration peut dire que quelqu'un était sur l'un d'eux.",
    BookLine.nobodyOnTitle => 'Objets sur lesquels personne ne peut se placer',
    BookLine.nobodyOnNote =>
      'Ils occupent leur case. Vous pouvez vous placer à côté.',
    BookLine.doorsTitle => 'Portes et fenêtres',
    BookLine.doorsNote => 'Elles sont dans les murs. Qui se tient sur la case à côté de l’une d’elles est devant elle.',
    BookLine.areasTitle => 'Les zones',
    BookLine.areasNote =>
      'Toutes les zones ne figurent pas sur chaque grille. Le nom de chaque '
          'zone est sur une étiquette.',
    BookLine.practice => 'Testez vos idées ici',
    BookLine.solution => 'Solution',
    BookLine.solutions => 'Solutions',
    BookLine.notes => 'Notes',
    BookLine.promoSpread => 'Les déclarations à gauche, la grille à droite',
    BookLine.promoSpreadSub =>
      'Lisez ce que chacun dit. Trouvez où chacun était.',
    BookLine.promoLearn => 'Apprenez à jouer en cinq minutes',
    BookLine.promoLearnSub =>
      'Les règles sur une page et une image pour chaque mot.',
    BookLine.promoWords => "Chaque mot n'a qu'un sens",
    BookLine.promoWordsSub =>
      'À côté, au-dessus, seul : une petite grille illustre chaque mot.',
    BookLine.promoLevelsSub =>
      'Du très facile au plus difficile, chapitre après chapitre.',
    BookLine.promoSolutions => 'Solutions incluses',
    BookLine.promoSolutionsSub =>
      'Chaque enquête a une seule réponse, vérifiée par ordinateur.',
    BookLine.promoGet => 'Ce que vous recevez',
    BookLine.promoGetSub =>
      'Imprimez les pages que vous voulez, autant de fois que vous voulez.',
    BookLine.promoFormats => 'PDF en A4 et PDF en US Letter',
    BookLine.promoHowTo => 'Les règles et un glossaire en images',
    BookLine.promoAtBack => 'Toutes les solutions à la fin',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'pages {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => "Code de l'app {code}",
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of "Si vous bloquez"; the tip of the book code until then.
    BookLine.stuckApp =>
      'Dans l’app, un indice vous guide pas à pas dans l’enquête, sur la '
          'grille, en donnant la raison de chaque étape. Ce livre ne montre '
          'que les grilles résolues, à partir de la page {page}. Pour en '
          'savoir plus, rendez-vous sur jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent.
    BookLine.examples => 'Exemples',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    BookLine.firstEdition => 'Première édition, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'Les enquêtes correspondent à la version {version} de l’app. Pour en '
          'savoir plus sur l’app, rendez-vous sur notre site.',
    BookLine.rights => '© {year} Jini Solutions. Tous droits réservés.',
    BookLine.noCopy =>
      'Sauf dans les cas autorisés par la loi, aucune partie de ce livre ne '
          'peut être reproduite, stockée dans un système de recherche '
          'documentaire ou transmise, sous quelque forme ou par quelque moyen '
          'que ce soit, sans l’autorisation écrite préalable de l’éditeur.',
    BookLine.pdfLicence =>
      'Ce PDF vous est concédé sous licence pour un usage personnel et non '
          'commercial. Vous pouvez en imprimer autant d’exemplaires que vous '
          'le souhaitez pour votre propre usage. Vous ne pouvez pas partager, '
          'vendre ni distribuer le fichier ou ses pages, sous forme numérique '
          'ou imprimée.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "Une déclaration fausse".
    BookLine.liarExample =>
      "Ben a dit qu'il était dans la **ligne 4**. Il est dans la ligne 3, "
          'donc sa déclaration est la **fausse**.',
  });

  @override
  String bookModeLine(BookModeLine line, Mode mode) => frTypo(switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Énigmes de logique sur le thème du trésor perdu',
      // Owner, 2026-12-10 (TODO 315): not only about the mouse.
      Mode.cat => 'Énigmes de logique avec des chats',
      Mode.christmas => 'Énigmes de logique de Noël',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        "Quelque chose est perdu. Chacun dit où il était. L'un d'eux l'a "
            'trouvé.',
      Mode.cat => "Chaque chat dit où il était. L'un d'eux a trouvé la souris.",
      Mode.christmas =>
        'Quelque chose est perdu la veille de Noël. Chacun dit où il était. '
            "Qui l'a trouvé ?",
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Certaines déclarations permettent de réduire le nombre de cases '
            'où peut se trouver ce qui est perdu. Vous pouvez vous en servir '
            'avant d’avoir placé tout le monde.',
      Mode.cat =>
        'Certaines déclarations permettent de réduire le nombre de cases '
            'où peut se trouver la souris ou ce qui est caché. Vous pouvez '
            'vous en servir avant d’avoir placé tous les chats.',
      Mode.christmas =>
        'Certaines déclarations permettent de réduire le nombre de cases '
            'où peut se trouver ce qui est perdu. Vous pouvez vous en servir '
            'avant d’avoir placé tous les personnages.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Lisez.** Vous trouverez les déclarations de chaque personne '
            'sur sa carte. Elles sont toutes vraies, sauf si l’enquête '
            'indique qu’une seule d’entre elles est fausse.',
      Mode.cat =>
        '**Lisez.** Vous trouverez les déclarations de chaque chat sur sa '
            'carte. Elles sont toutes vraies, sauf si l’enquête indique '
            'qu’une seule d’entre elles est fausse.',
      Mode.christmas =>
        '**Lisez.** Vous trouverez les déclarations de chaque personnage '
            'sur sa carte. Elles sont toutes vraies, sauf si l’enquête indique '
            'qu’une seule d’entre elles est fausse.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Placez.** Mettez chaque personne sur une case. **Jamais deux** '
            'personnes dans une même ligne ou une même colonne. Consultez les '
            'listes d’objets de l’enquête : on peut se placer sur certains '
            'objets, tandis que d’autres bloquent la case qu’ils occupent.',
      Mode.cat =>
        '**Placez.** Mettez chaque chat sur une case. **Jamais deux** '
            'chats dans une même ligne ou une même colonne. Consultez les '
            'listes d’objets de l’enquête : un chat peut se placer sur '
            'certains objets, tandis que d’autres bloquent la case qu’ils '
            'occupent. Les chats ne vont pas dans l’eau.',
      Mode.christmas =>
        '**Placez.** Mettez chaque personnage sur une case. **Jamais deux** '
            'personnages dans une même ligne ou une même colonne. Consultez les listes '
            'd’objets de l’enquête : on peut se placer sur certains objets, '
            'tandis que d’autres bloquent la case qu’ils occupent.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Trouvez.** **Ce qui est perdu** n’a pas sa propre carte. Quand '
            'tout le monde est placé, il reste une ligne et une colonne sans '
            'personne : ce qui est perdu se trouve sur la case à leur '
            'croisement. Il n’y a qu’une seule personne dans cette zone : '
            'c’est elle qui l’a **trouvé**.',
      Mode.cat =>
        '**Trouvez.** La **souris**, ou ce qui est caché ou perdu, n’a '
            'pas sa propre carte. Quand tous les chats sont placés, il reste '
            'une ligne et une colonne sans chat : ce que vous cherchez se '
            'trouve sur la case à leur croisement. Il n’y a qu’un seul chat '
            'dans cette zone : c’est lui qui l’a **trouvé**.',
      Mode.christmas =>
        '**Trouvez.** Ce qui est **perdu** n’a pas sa propre carte. Quand '
            'tous les personnages sont placés, il reste une ligne et une '
            'colonne sans personnage : ce qui est perdu se trouve sur la '
            'case à leur croisement. Il n’y a qu’un seul personnage dans '
            'cette zone : c’est lui '
            'qui l’a **trouvé**.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'Sur cette grille 3×3, Anna est sur la case de la ligne 1, '
            'colonne 2, et Ben sur celle de la ligne 3, colonne 1. Il reste '
            'la ligne 2 et la colonne 3 pour le rubis. Ben est dans la même '
            'zone que le rubis, mais pas Anna : c’est donc Ben qui l’a '
            'trouvé.',
      Mode.cat =>
        'Sur cette grille 3×3, Anna est sur la case de la ligne 1, '
            'colonne 2, et Ben sur celle de la ligne 3, colonne 1. Il reste '
            'la ligne 2 et la colonne 3 pour la souris. Ben est dans la même '
            'zone que la souris, mais pas Anna : c’est donc Ben qui l’a '
            'trouvée.',
      Mode.christmas =>
        'Sur cette grille 3×3, Juniper est sur la case de la ligne 1, '
            'colonne 2, et Tinsel sur celle de la ligne 3, colonne 1. Il '
            'reste la ligne 2 et la colonne 3 pour l’étoile. Tinsel est dans '
            'la même zone que l’étoile, mais pas Juniper : c’est donc Tinsel '
            'qui l’a trouvée.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna dit qu’elle était dans la **colonne 2**. Sa déclaration '
            'autorise les trois cases cochées, et aucune autre. Lisez chaque '
            'carte de cette façon.',
      Mode.christmas =>
        'Juniper dit qu’elle était dans la **colonne 2**. Sa déclaration '
            'autorise les trois cases cochées, et aucune autre. Lisez chaque '
            'carte de cette façon.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna dit aussi qu’elle était dans la **Cuisine**, la ligne du '
            'haut. Une seule case se trouve à la fois dans la colonne 2 et '
            'dans la Cuisine : Anna s’y place donc. Marquez d’une croix les '
            'autres cases de sa ligne et de sa colonne, car personne d’autre '
            'ne peut s’y trouver.',
      Mode.cat =>
        'Anna dit aussi qu’elle était dans la **Cuisine**, la ligne du '
            'haut. Une seule case se trouve à la fois dans la colonne 2 et '
            'dans la Cuisine : Anna s’y place donc. Marquez d’une croix les '
            'autres cases de sa ligne et de sa colonne, car aucun autre chat '
            'ne peut s’y trouver.',
      Mode.christmas =>
        'Juniper dit aussi qu’elle était dans la **Cuisine**, la ligne du '
            'haut. Une seule case se trouve à la fois dans la colonne 2 et '
            'dans la Cuisine : Juniper s’y place donc. Marquez d’une croix '
            'les autres cases de sa ligne et de sa colonne, car aucun autre '
            'personnage ne peut s’y trouver.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective => 'Au plus une personne par ligne et par colonne.',
      Mode.cat => 'Au plus un chat par ligne et par colonne.',
      Mode.christmas => 'Au plus un personnage par ligne et par colonne.',
    },
    // Per story (owner, 2026-12-09, B4). Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Vous pouvez vous placer sur :',
      Mode.cat => 'Les chats peuvent être sur :',
      Mode.christmas => 'Les personnages peuvent être sur :',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Personne ne peut se placer sur :',
      Mode.cat => 'Aucun chat ne peut être sur :',
      Mode.christmas => 'Aucun personnage ne peut être sur :',
    },
  });

  @override
  String bookCase(int number) => 'Enquête $number';

  @override
  String bookChapter(int number) => 'Chapitre $number';

  @override
  String bookPage(String page) => 'page $page';

  @override
  String bookPageAfter(String page) => frTypo(' : page $page.');

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? '$squares cases'
      : '$squares ou $most cases';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '${_n(cases, 'enquête', 'enquêtes')}  ·  '
      '${_n(places, 'lieu', 'lieux')}  ·  de $from à $to';

  /// "Qui a trouvé le rubis ?"
  @override
  String bookAsk(CaseDef c, Mode mode) {
    final f = findEntry(findOf(c, mode));
    return frTypo('Qui ${f.did} ${f.noun.theWord} ?');
  }

  /// "Tome 1": "Volume" would read as English beside it.
  @override
  String bookVolume(int number) => 'Tome $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142).
  @override
  String bookEdition(int number) => 'Édition $number';

  @override
  String bookLanguage() => 'Français';

  @override
  String bookPromoCover(int cases, int places) =>
      '${_n(cases, 'enquête', 'enquêtes')}  ·  '
      '${_n(places, 'lieu', 'lieux')}  ·  A4 et Letter';

  @override
  String bookPromoPages(int pages) =>
      '${_n(pages, 'page', 'pages')}, tout en couleur';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '${_n(cases, 'enquête', 'enquêtes')} en '
      '${_n(chapters, 'chapitre', 'chapitres')}';

  @override
  String bookFromTo(String from, String to) => 'Du $from au $to';

  /// "1 enquête", "2 enquêtes": French counts 0 and 1 in the singular.
  String _n(int n, String one, String many) => '$n ${n < 2 ? one : many}';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Les colonnes et les lignes portent des **numéros**, écrits '
            'sous la grille et à sa gauche. Les colonnes sont numérotées de gauche à '
            'droite, et les lignes de haut en bas. On repère une case avec '
            'les deux numéros : **colonne 3, ligne 2**. Il y a au plus une '
            'personne dans chaque ligne et dans chaque colonne.',
      Mode.cat =>
        'Les colonnes et les lignes portent des **numéros**, écrits '
            'sous la grille et à sa gauche. Les colonnes sont numérotées de gauche à '
            'droite, et les lignes de haut en bas. On repère une case avec '
            'les deux numéros : **colonne 3, ligne 2**. Il y a au plus un '
            'chat dans chaque ligne et dans chaque colonne.',
      Mode.christmas =>
        'Les colonnes et les lignes portent des **numéros**, écrits '
            'sous la grille et à sa gauche. Les colonnes sont numérotées de gauche à '
            'droite, et les lignes de haut en bas. On repère une case avec '
            'les deux numéros : **colonne 3, ligne 2**. Il y a au plus un '
            'personnage dans chaque ligne et dans chaque colonne.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'Ne comptez pas la personne qui parle. Si la déclaration précise '
            'qu’il faut aussi compter le rubis, comptez-le en plus des autres '
            'personnes de la zone. Si elle nomme un groupe, comme les '
            'personnes qui portent un chapeau, ne comptez que ce groupe. '
            '**Exactement 1 autre** veut dire un seul autre, ni plus ni '
            'moins.',
      Mode.cat =>
        'Ne comptez pas le chat qui parle. Si la déclaration précise '
            'qu’il faut aussi compter la souris, comptez-la en plus des '
            'autres chats de la zone. Si elle nomme un groupe, comme les '
            'chats qui portent un chapeau, ne comptez que ce groupe. '
            '**Exactement 1 autre** veut dire un seul autre, ni plus ni '
            'moins.',
      Mode.christmas =>
        'Ne comptez pas le personnage qui parle. Si la déclaration précise '
            'qu’il faut aussi compter l’étoile, comptez-la en plus des autres '
            'personnages de la zone. Si elle nomme un groupe, comme les '
            'personnages qui portent '
            'un chapeau, ne comptez que ce groupe. **Exactement 1 autre** '
            'veut dire un seul autre, ni plus ni moins.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'La personne qui parle est la seule à être dans la situation '
            'décrite par la déclaration. Si la déclaration précise que ce qui '
            'est perdu n’est pas dans cette situation, tenez-en compte.',
      Mode.cat =>
        'Le chat qui parle est le seul chat dans la situation décrite par '
            'la déclaration. Si la déclaration précise que la souris n’est '
            'pas dans cette situation, tenez-en compte.',
      Mode.christmas =>
        'Le personnage qui parle est le seul personnage dans la situation '
            'décrite par la '
            'déclaration. Si la déclaration précise que ce qui est perdu '
            'n’est pas dans cette situation, tenez-en compte.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'Toute déclaration dans le cadre au-dessus des cartes concerne '
            'tout le monde et est toujours vraie. Lisez-la pour savoir qui ou '
            'quoi compter.',
      Mode.cat =>
        'Toute déclaration dans le cadre au-dessus des cartes concerne '
            'tout le monde et est toujours vraie. Lisez-la pour savoir qui ou '
            'quoi compter.',
      Mode.christmas =>
        'Toute déclaration dans le cadre au-dessus des cartes concerne '
            'tout le monde et est toujours vraie. Lisez-la pour savoir qui ou '
            'quoi compter.',
    },
    _ => null,
  };
}
