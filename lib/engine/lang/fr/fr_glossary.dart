/// French: the titles and explanations of the glossary. `**` marks bold;
/// `{V}` is the silent piece of the story, `{ones}` its people or cats and
/// `{one}` one of them with its article (filled by [FrGlossary.termText]). `{V}` is always written where no
/// word has to agree with it or contract with it.
library;

import '../../story.dart';
import '../base.dart';
import 'fr_names.dart';

const Map<String, (String title, String text)> frGlossary =
    <String, (String, String)>{
      // Agent draft of the owner's copy of 2026-12-02; no French speaker
      // has read it (TODO 142).
      'area': (
        'Zone',
        'Une pièce ou un espace de la carte, entouré de murs épais, avec son '
            'nom sur une étiquette. Tous ceux qui sont dans la même zone la '
            'partagent.',
      ),
      'grid': (
        'Grille',
        'Tout le plateau de cases. Deux {ones} ne sont jamais dans la même '
            'ligne ni dans la même colonne. Certaines enquêtes ont deux '
            'grilles, chacune avec ses propres lignes et colonnes.',
      ),
      'rowcol': (
        'Ligne et colonne',
        'Les colonnes et les lignes portent des **numéros**, écrits autour de '
            'la grille : les colonnes à partir de la gauche, les lignes à '
            'partir du haut. Une case se nomme par les deux : **colonne 3, '
            "ligne 2**. Il n'y a jamais deux {ones} dans la même ligne, ni "
            'dans la même colonne.',
      ),
      'in': (
        'Dans',
        "**Dans** une zone veut dire sur n'importe quelle case de cette zone. "
            "Les murs épais montrent où une zone s'arrête, et son nom est "
            'écrit sur son mur. Selon le lieu, on dit aussi **sur** la Place '
            'ou **au** Café : le sens est le même.',
      ),
      'on': (
        'Sur',
        '**Sur** un objet veut dire sur sa case. Certains objets peuvent '
            "porter quelqu'un : une chaise, un lit, un tapis. D'autres, comme "
            'une table, remplissent leur case et personne ne peut y être.',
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
        "Une porte ou une fenêtre se trouve sur un côté d'une case. Celui qui "
            'est sur cette case est **devant** elle. Une porte entre deux '
            'zones a une case devant elle de chaque côté.',
      ),
      'edge': (
        'Bord',
        'Le **bord**, ce sont toutes les cases qui ont un côté sur le contour '
            'de la grille.',
      ),
      'corner': (
        'Coin de la grille',
        'Un **coin** de la grille a le contour au-dessus ou en dessous de lui, '
            'et aussi à sa gauche ou à sa droite. Une grille à laquelle il '
            'manque un morceau a plus de quatre coins.',
      ),
      'areacorner': (
        "Coin d'une zone",
        "Un **coin** d'une zone a un mur au-dessus ou en dessous de lui, et un "
            'mur à sa gauche ou à sa droite. Le contour de la grille compte '
            'comme un mur.',
      ),
      'line': (
        'Dans la ligne, dans la colonne',
        'Un objet **dans la ligne** est sur une autre case de la même ligne. '
            "Les murs et la distance ne comptent pas. C'est pareil pour une "
            'colonne.',
      ),
      'see': (
        'Voir',
        'Regardez tout droit vers le haut, le bas, la gauche et la droite. On '
            '**voit** le premier objet dans chaque direction. Tout objet cache '
            "ce qui est derrière lui. Un mur arrête le regard, sauf s'il a une "
            'porte ou une fenêtre juste à cet endroit.',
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
        'Exactement N lignes ou colonnes',
        '**Exactement 2 lignes au-dessus** fixe la distance en lignes et '
            "laisse la colonne libre. Avec les colonnes, c'est l'inverse.",
      ),
      'diagonal': (
        'Diagonale',
        "Sur la même **diagonale** : autant de lignes d'écart que de colonnes "
            "d'écart.",
      ),
      'steps': (
        'Pas',
        "Les **pas** comptent les lignes d'écart plus les colonnes d'écart. "
            'Deux lignes plus bas et une colonne plus loin, cela fait 3 pas.',
      ),
      'samearea': (
        'Même zone',
        "Une **zone**, c'est tout ce qui est entre les mêmes murs épais ; son "
            'nom est écrit dessus. Dans la **même zone** veut dire entre les '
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
        'Les autres dans la zone',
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
      'twogrids': (
        'Deux grilles',
        'Certaines enquêtes ont deux grilles. Chacune a ses propres lignes et '
            "colonnes : dans une grille, il n'y a jamais deux {ones} dans la "
            'même ligne, ni dans la même colonne. Sur la **même grille** veut '
            'dire que les deux sont sur la même des deux grilles.',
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
      'general': (
        'Déclarations sur tout le monde',
        'Une déclaration que personne ne prononce parle de tout le monde et '
            "elle est toujours vraie. Elle compte {V} comme n'importe qui.",
      ),
      'notouch': (
        'Sans voisin',
        "Une règle de certaines enquêtes : {nobody} n'est sur une case "
            "voisine de celle d'un autre, **même pas en diagonale**.",
      ),
      'liar': (
        'Un menteur',
        'Une règle de certaines enquêtes : exactement **une** déclaration est '
            'fausse et toutes les autres sont vraies. Les déclarations que '
            'personne ne prononce sont toujours vraies.',
      ),
    };

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String frOnCats =
    '**Sur** un objet veut dire sur sa case. Un chat peut être sur beaucoup '
    "d'objets : une chaise, une bibliothèque, un arbre. **Dans** un arbre, un "
    "carton ou un panier, c'est comme être dessus. D'autres, comme une "
    'table, remplissent leur case et aucun chat ne peut y être. Les chats ne '
    "vont pas dans l'eau.";

mixin FrGlossary on WordingBase {
  @override
  String termTitle(String id) => frTypo(frGlossary[id]?.$1 ?? id);

  @override
  String termText(String id, Mode mode) => frTypo(
    (id == 'on' && mode == Mode.cat ? frOnCats : frGlossary[id]?.$2 ?? id)
        .replaceAll('{V}', switch (mode) {
          // "what was stolen" (2026-12-02, owner; GEN-059).
          Mode.detective => 'ce qui a été volé',
          Mode.cat => 'ce qui a été caché',
          Mode.christmas => 'ce qui est perdu',
        })
        .replaceAll('{ones}', switch (mode) {
          Mode.detective => 'personnes',
          Mode.cat => 'chats',
          Mode.christmas => 'amis',
        })
        .replaceAll('{one}', switch (mode) {
          Mode.detective => 'une personne',
          Mode.cat => 'un chat',
          Mode.christmas => 'un ami',
        })
        // The rule against touching binds the silent piece too: a mouse
        // is no cat and a ruby no person (2026-12-02).
        .replaceAll('{nobody}', 'aucun'),
  );
}
