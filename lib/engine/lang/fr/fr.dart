/// French (docs/process/AddingALanguage.md).
///
/// The sentences are in the mixins, as English has them:
///
///   fr_names.dart       the noun types, the tables of names
///   fr_statements.dart  statements, case rules
///   fr_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   fr_ui.dart          menus, buttons, notices, lesson placeholders
///   fr_glossary.dart    the glossary's titles and explanations
///   fr_lessons.dart     the thirteen lessons
///
/// THE TERMINOLOGY (one French word per term, everywhere: statements,
/// hints, glossary, lessons):
///
///   square            case
///   row               ligne
///   column            colonne
///   grid              grille
///   area              zone
///   object            objet
///   in (an area)      dans; the area's own preposition where French has
///                     one: "sur la Place", "au Café", "en 1re classe",
///                     "chez le Tailleur", "sous le Porche"
///   on (an object)    sur
///   beside            à côté de
///   in front of       devant
///   on exactly N sides  sur exactement N côtés
///   edge              bord ("au bord de la grille")
///   corner            coin ("un coin de la grille", "un coin de sa zone")
///   in the row        dans sa ligne
///   in the column     dans sa colonne
///   see               voir ("Il voyait une table")
///   above             au-dessus de
///   below             en dessous de
///   left, right       à gauche de, à droite de
///   exactly           exactement
///   diagonal          diagonale
///   step (distance)   pas ("à exactement 3 pas de")
///   step (of a hint)  étape
///   same area         même zone
///   same grid         même grille
///   same position     même position
///   alone             seul, seule
///   alone with        seul avec, seule avec
///   other(s)          autre(s) ("avec exactement 2 autres personnes")
///   the only one      le seul, la seule ("le seul à être sur une chaise")
///   everyone except   tous sauf (denied: "personne sauf")
///   everyone          tout le monde (denied: "personne", "aucun homme")
///   more              plus
///   statement         déclaration
///   hint              indice
///   case              enquête
///   rule              règle
///   what was lost     ce qui a été perdu (since 2026-12-07, owner,
///                     problems 109 and 110; "ce qui a été volé" and
///                     "voleur" from 2026-12-02, GEN-059; draft, TODO 142)
///   found (it)        a trouvé
///   person, people    personne, personnes
///   man, woman        homme, femme
///   cat(s)            chat(s); a male cat "matou", a female cat "chatte"
///                     (owner, 2026-12-03; "mâle", "femelle" until then)
///   next to (the no-touch rule)   sur une case voisine
///   wall, outline     mur, contour
///   card, token       carte, pion
///   tick, cross       coche, croix
///   mark (of a hint)  marque
///   to tap            toucher
///
/// "À côté de" is the fixed word for "beside" (directly above, below, left
/// or right, in the same area); the no-touch rule, which also counts
/// diagonals and ignores walls, says "case voisine" and never "à côté".
///
/// The player is addressed with "vous", the form French puzzle apps for
/// all ages use: polite, and right for a child and for a grandparent.
///
/// Typography (fr_names.dart, `frTypo`): the typographic apostrophe, a
/// narrow no-break space before ":", ";", "?" and "!", a no-break space
/// inside « », a number tied to its words, "Rez-de-chaussée" never split
/// (2026-12-03, tutorial audit A6).
library;

import '../base.dart';
import '../language.dart';
import 'fr_book.dart';
import 'fr_cat_names.dart';
import 'fr_glossary.dart';
import 'fr_names.dart';
import 'fr_statements.dart';
import 'fr_story.dart';
import 'fr_ui.dart';

class WordingFr extends WordingBase
    with
        FrCommon,
        FrNames,
        FrStatements,
        FrStory,
        FrHints,
        FrUi,
        FrGlossary,
        FrBook {
  const WordingFr();

  @override
  Language get language => Language.fr;

  @override
  Map<String, String> get catNames => frCatNames;

  @override
  bool get ready => true;
}
