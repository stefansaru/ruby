/// French: the titles and explanations of the glossary. `**` marks bold;
/// `{V}` is the silent piece of the story, `{ones}` its people or cats and
/// `{one}` one of them with its article (filled by [FrGlossary.termText]). `{V}` is always written where no
/// word has to agree with it or contract with it.
library;

import '../../story.dart';
import '../base.dart';
import 'fr_names.dart';

const Map<String, (String title, String text)>
frGlossary = <String, (String, String)>{
  // Agent draft of the owner's copy of 2026-12-02; no French speaker
  // has read it (TODO 142).
  'area': (
    'Zone',
    // « grille », never « carte » (owner: "grid", never "map"; ChatGPT
    // review, 2026-12-07).
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // « Une zone est une partie de la grille » as the English of
    // 2026-12-08 (owner, input/6); « Une pièce ou un espace de la grille »
    // until then.
    'Une zone est une partie de la grille, entourée de murs épais, avec '
        'son nom sur une étiquette.',
  ),
  'grid': (
    'Grille',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'Tout le plateau de cases. Deux {ones} ne sont jamais dans la même '
        'ligne ni dans la même colonne, et {thing} a sa propre ligne et sa '
        'propre colonne. Certaines enquêtes ont deux grilles, chacune avec '
        'ses propres lignes et colonnes.',
  ),
  // Not the calque "Une case se nomme par les deux" (ChatGPT + Gemini
  // (second opinion), 2026-12-06).
  'rowcol': (
    'Ligne et colonne',
    'Les colonnes et les lignes portent des **numéros**, écrits autour de '
        'la grille. Les colonnes sont numérotées de gauche à droite, et '
        'les lignes de haut en bas. On repère une case avec les deux '
        "numéros : **colonne 3, ligne 2**. Il n'y a jamais deux {ones} "
        'dans la même ligne ni dans la même colonne.',
  ),
  'in': (
    // "Dans / sur / à" (2026-12-12, after the owner's English "In / on /
    // at"; the gameplay audit's C-39: the text teaches "sur" too).
    'Dans / sur / à',
    "**Dans** une zone veut dire sur n'importe quelle case de cette zone. "
        "Les murs épais montrent où une zone s'arrête, et son nom est "
        'sur une étiquette. Selon le lieu, on dit aussi **sur** la Place '
        'ou **au** Café : le sens est le même.',
  ),
  // "On peut être sur": a rug does not "porter quelqu'un" (ChatGPT +
  // Gemini review, 2026-12-06).
  'on': (
    'Sur',
    '**Sur** un objet veut dire sur sa case. On peut être sur certains '
        "objets : un tabouret, un lit, un tapis. D'autres, comme une "
        'table, remplissent leur case et personne ne peut y être.',
  ),
  // A counter where staff stand (GEN-099; owner, 2026-12-11: agent draft, TODO 142).
  'behind': (
    'Derrière',
    "Certains comptoirs, comme celui d'une boutique, d'un bar ou "
        "d'une banque, ont de la place derrière pour qui sert. Qui se "
        "tient sur la case d'un tel comptoir est **derrière** lui. Les "
        'cases devant ne comptent pas, et qui est derrière un long '
        "comptoir n'est pas **à côté** de lui.",
  ),
  'beside': (
    'À côté',
    "**À côté** d'un objet veut dire sur la case juste au-dessus, en "
        "dessous, à gauche ou à droite de l'objet, dans la même zone. Une "
        "case en diagonale ne compte pas. Une case de l'autre côté d'un "
        "mur ne compte pas non plus. Quelqu'un qui est **sur** un objet "
        'long est dessus, pas à côté.',
  ),
  'sides': (
    'Sur exactement N côtés',
    'Comptez les cases juste au-dessus, en dessous, à gauche et à droite, '
        "dans la même zone, qui contiennent l'objet. **Exactement 2 "
        'côtés** veut dire deux de ces cases : ni plus, ni moins.',
  ),
  'front': (
    'Devant',
    // « devant la porte ou la fenêtre »: « devant elle » could be the
    // square (ChatGPT review, 2026-12-07).
    "Une porte ou une fenêtre se trouve sur un côté d'une case. Sur cette "
        'case, on est **devant** la porte ou la fenêtre. Une porte entre deux '
        'zones a une case devant elle de chaque côté.',
  ),
  'edge': (
    'Bord',
    'Le **bord**, ce sont toutes les cases qui ont un côté sur le contour '
        'de la grille.',
  ),
  // A corner is a square that touches the outline, or a wall, on two
  // sides; not one "with the outline above it" (ChatGPT + Gemini (second
  // opinion), 2026-12-06: Gemini's wording of ChatGPT's point).
  'corner': (
    'Coin de la grille',
    'Un **coin** de la grille est une case qui touche le contour par deux '
        'côtés : en haut ou en bas, et à gauche ou à droite. Une grille à '
        'laquelle il manque un morceau a plus de quatre coins.',
  ),
  'areacorner': (
    "Coin d'une zone",
    "Un **coin** d'une zone est une case qui touche un mur en haut ou en "
        'bas, et un autre mur à gauche ou à droite. Le contour de la '
        'grille compte comme un mur.',
  ),
  // 21 letters for a title of about 22 (ChatGPT + Gemini review,
  // 2026-12-06; "Dans la ligne, dans la colonne", 30, until then).
  'line': (
    'Dans la ligne/colonne',
    'Un objet **dans la ligne** est sur une autre case de la même ligne. '
        "Les murs et la distance ne comptent pas. C'est pareil pour une "
        'colonne.',
  ),
  'see': (
    'Voir',
    'Regardez tout droit vers le haut, le bas, la gauche et la droite. On '
        '**voit** le premier objet dans chaque direction. Tout objet cache '
        // « une fenêtre ou une porte ouverte » (GEN-097, 2026-12-11).
        "ce qui est derrière lui. Un mur arrête le regard, sauf s'il a une "
        'fenêtre ou une porte ouverte juste à cet endroit.',
  ),
  'above': (
    'Au-dessus, en dessous',
    "**Dans une ligne au-dessus** veut dire n'importe quelle ligne plus "
        "haut dans la grille, dans n'importe quelle colonne. Pas forcément "
        "la ligne voisine. **En dessous**, c'est pareil.",
  ),
  'left': (
    'À gauche, à droite',
    "**Dans une colonne à gauche** veut dire n'importe quelle colonne plus "
        "à gauche, dans n'importe quelle ligne. Pas forcément la colonne "
        "voisine. **À droite**, c'est pareil.",
  ),
  'both': (
    'Au-dessus et à droite',
    'Les deux à la fois : une ligne plus haut **et** une colonne plus à '
        "droite. À n'importe quelle distance dans chaque sens, pas "
        'seulement en diagonale. Les trois autres paires fonctionnent de '
        'la même façon.',
  ),
  'exactly': (
    // owner, 2026-12-06 (review walkthrough): the English changed.
    'Distance exacte',
    // Concrete for a child (ChatGPT + Gemini (second opinion),
    // 2026-12-06; "fixe la distance en lignes et laisse la colonne
    // libre" until then).
    "**Exactement 2 lignes au-dessus** veut dire qu'on monte de deux "
        "lignes. La colonne peut être n'importe laquelle. Si la distance "
        "est donnée en colonnes, c'est la ligne qui peut être n'importe "
        'laquelle.',
  ),
  'diagonal': (
    'Diagonale',
    "Sur la même **diagonale** : autant de lignes d'écart que de colonnes "
        "d'écart.",
  ),
  'steps': (
    'Pas',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    "Les **pas**, c'est le nombre de lignes vers le haut ou vers le bas "
        'plus le nombre de colonnes vers la gauche ou vers la droite '
        "pour aller d'une case à l'autre. Deux lignes plus bas et une "
        'colonne plus loin, cela fait 3 pas.',
  ),
  'samearea': (
    'Même zone',
    "Une **zone**, c'est tout ce qui est entre les mêmes murs épais ; son "
        'nom est sur une étiquette. Dans la **même zone** veut dire entre les '
        "mêmes murs, même très loin l'un de l'autre.",
  ),
  'alone': (
    'Seul',
    "**Seul** veut dire que personne d'autre n'est dans la zone, même pas "
        '{V}.',
  ),
  'alonewith': (
    'Seul avec',
    "**Seul avec** quelqu'un veut dire que la zone contient celui qui "
        "parle et ceux qu'il nomme, et personne d'autre.",
  ),
  'others': (
    // ChatGPT + Gemini review, 2026-12-06 (23 letters until then).
    'Autres dans la zone',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by "il" or "elle" or by a look (GEN-059).
    'Comptez tous les autres dans la zone de celui qui parle, {V} aussi, '
        'mais seulement quand la déclaration compte tout le monde : '
        'jamais quand elle compte par « il » ou « elle », ou par ce '
        "qu'on porte. **Exactement 1 autre** veut dire un seul : ni deux, "
        'ni zéro.',
  ),
  'only': (
    'Le seul',
    "Vrai pour celui qui parle et pour **personne d'autre** : {V} compte "
        'aussi.',
  ),
  // Not "la même des deux grilles" (ChatGPT + Gemini (second opinion),
  // 2026-12-06).
  'twogrids': (
    'Deux grilles',
    'Certaines enquêtes ont deux grilles. Chacune a ses propres lignes et '
        "colonnes : dans une grille, il n'y a jamais deux {ones} dans la "
        'même ligne, ni dans la même colonne. Sur la **même grille** veut '
        'dire que les deux sont sur la même grille, pas chacun sur une '
        'grille différente.',
  ),
  'position': (
    'Même position',
    'La **même position** sur une autre grille : le même numéro de colonne '
        "et le même numéro de ligne, sur l'autre grille.",
  ),
  'except': (
    'Tous sauf',
    'Vrai pour tous les autres, y compris {V}, et **pas** pour celui qui '
        "parle. « Personne sauf » dit l'inverse : vrai pour celui qui "
        'parle, et pour aucun autre.',
  ),
  // The title in 22 letters, and "ne dit", the everyday verb (ChatGPT +
  // Gemini review, 2026-12-06; "Déclarations sur tout le monde", 30, and
  // "ne prononce" until then).
  'general': (
    'Déclarations générales',
    'Une déclaration que personne ne dit parle de tout le monde et '
        // owner, 2026-12-06 (review walkthrough): the English changed.
        'elle est toujours vraie. Quand elle compte tout le monde, {V} '
        'compte aussi.',
  ),
  'notouch': (
    'Pas de cases voisines',
    "Une règle de certaines enquêtes : {nobody} n'est sur une case "
        "voisine de celle d'un autre, **même pas en diagonale**.",
  ),
  'liar': (
    'Une déclaration fausse', // owner, 2026-12-08: a statement, not a person
    'Une règle de certaines enquêtes : exactement **une** déclaration est '
        'fausse et toutes les autres sont vraies. Les déclarations que '
        // "ne dit", as the card above (Gemini review + agent, 2026-12-06).
        'personne ne dit sont toujours vraies.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Porte ouverte',
    "Une porte se trouve sur un côté d'une case, dans un mur. Sur cette "
        'case, on est devant la porte. Elle est ouverte : on voit à travers.',
  ),
  'closeddoor': (
    'Porte fermée',
    "Une porte se trouve sur un côté d'une case, dans un mur. Sur cette "
        'case, on est devant la porte. Elle est fermée : elle arrête le '
        'regard comme le mur.',
  ),
  'window': (
    'Fenêtre',
    "Une fenêtre se trouve sur un côté d'une case, dans un mur. Sur cette "
        'case, on est devant la fenêtre. On voit à travers.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. Said with
  // {one} and {ones}, so no word has to agree with "personne" or "chat".
  'tech_clue': (
    'Déclaration',
    'Une déclaration sur {one} écarte chaque case où elle serait fausse. '
        '**Anna était sur une chaise**, et il y a deux chaises : Anna est '
        "sur l'une de ces deux cases.",
  ),
  'tech_single': (
    'Une seule case',
    "Quand il ne reste qu'une case pour {one}, c'est sa place. Personne "
        "d'autre ne peut alors être dans sa ligne ni dans sa colonne.",
  ),
  'tech_lastInLine': (
    'Le dernier possible',
    "Une ligne ou une colonne qui doit accueillir quelqu'un a besoin de "
        '{one}. Quand il ne reste plus que {one} qui peut y être, sa place '
        'est là, et ses cases ailleurs sont écartées.',
  ),
  'tech_oneFreeSquare': (
    'Une case libre',
    "Une ligne ou une colonne qui doit accueillir quelqu'un n'a plus "
        "qu'une case libre. Quelqu'un s'y trouve, avant même que vous sachiez "
        "qui : personne d'autre ne peut donc être dans la ligne ou la colonne "
        'qui la croise sur cette case.',
  ),
  'tech_intersection': (
    'Tout aligné',
    'Regardez les cases qui restent pour {one}. Si elles sont toutes dans '
        "une colonne, cette colonne lui revient et personne d'autre ne peut y "
        'être. Si elles se croisent seulement, une case alignée avec chacune '
        "d'elles est exclue pour tous les autres.",
  ),
  'tech_pair': (
    'Deux personnes liées',
    'Une déclaration peut lier deux {ones} : l’un au-dessus de l’autre, '
        'dans la même zone, à quelques pas. Une case est exclue pour l’un des '
        'deux si elle ne laisse à l’autre aucune case qui aille avec.',
  ),
  'tech_subset': (
    'Lignes partagées',
    'Deux ou trois {ones} dont les cases restantes sont toutes dans autant '
        "de lignes se partagent ces lignes. Personne d'autre ne peut y être. "
        "C'est pareil pour les colonnes.",
  ),
  'tech_counting': (
    'Compter',
    'Certaines déclarations comptent : seul, avec exactement deux autres, '
        "exactement un sur une chaise. Dès qu'il y a là assez de {ones} à "
        "coup sûr, personne d'autre ne peut y être ; quand il n'en reste que "
        'juste assez qui peuvent y être, personne ne peut manquer. '
        "L'indice montre le compte sur l'étiquette de la zone : **2 sur 2**.",
  ),
  'tech_whatIf': (
    'Essayer pour voir',
    "Supposez que {one} soit sur l'une de ses dernières cases, et suivez ce "
        "qui en découle. Si quelqu'un se retrouve sans case, si une ligne "
        'reste vide ou si un compte devient impossible, cette case est exclue.',
  ),
  'tech_liarSplit': (
    'Une déclaration est fausse',
    'Dans une enquête où exactement une déclaration est fausse, essayez '
        'chaque déclaration tour à tour comme la fausse, toutes les autres '
        'étant vraies. Tous les essais sauf un mènent à une impossibilité ; '
        'celui qui reste désigne la fausse.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String frOnCats =
    '**Sur** un objet veut dire sur sa case. Un chat peut être sur beaucoup '
    // « bibliothèque haute », the tall bookcase's whole name: « une
    // bibliothèque » could be the small one (ChatGPT review, 2026-12-07).
    // « Être dans ..., c'est comme être dessus » follows the English "Being
    // in ... counts as being on it" (owner, 2026-12-08).
    "d'objets : un tabouret, une bibliothèque haute, un arbre. Être **dans** "
    'un arbre, un '
    // owner, 2026-12-06 (review walkthrough): a fireplace, not a table.
    "carton ou un panier, c'est comme être dessus. D'autres, comme une "
    'cheminée, remplissent leur case et aucun chat ne peut y être. Les chats ne '
    "vont pas dans l'eau.";

mixin FrGlossary on WordingBase {
  @override
  String termTitle(String id) => frTypo(frGlossary[id]?.$1 ?? id);

  /// « Zone : Maison », the colon spaced (owner, 2026-12-08, input/6).
  @override
  String areaCardTitle(String area) => frTypo('${termTitle('area')} : $area');

  @override
  String termText(String id, Mode mode) =>
      // The plainer four of 2026-12-08, in the game and the books alike.
      plainTermText(id, mode) ??
      frTypo(
        (id == 'on' && mode == Mode.cat ? frOnCats : frGlossary[id]?.$2 ?? id)
            // The find as a thing (the Grid card, item 310, 2026-12-11).
            .replaceAll('{thing}', switch (mode) {
              Mode.detective => "l'objet perdu",
              Mode.cat => "l'objet caché",
              Mode.christmas => "l'objet perdu",
            })
            .replaceAll('{V}', switch (mode) {
              // "what was lost" (owner, 2026-12-07, problems 109 and 110;
              // "ce qui a été volé" from 2026-12-02, GEN-059).
              Mode.detective => 'ce qui a été perdu',
              // "or lost": owner, 2026-12-06 (review walkthrough).
              Mode.cat => 'ce qui a été caché ou perdu',
              Mode.christmas => 'ce qui est perdu',
            })
            .replaceAll('{ones}', switch (mode) {
              Mode.detective => 'personnes',
              Mode.cat => 'chats',
              // owner, 2026-12-08: characters ("amis" until then).
              Mode.christmas => 'personnages',
            })
            .replaceAll('{one}', switch (mode) {
              Mode.detective => 'une personne',
              Mode.cat => 'un chat',
              Mode.christmas => 'un personnage',
            })
            // The rule against touching binds the silent piece too: a mouse
            // is no cat and a ruby no person (2026-12-02).
            .replaceAll('{nobody}', 'aucun'),
      );
}
