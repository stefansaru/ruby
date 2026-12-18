/// Italian (`it`): the standard Italian of Italy (owner, 2026-12-07:
/// "please translate to German and Italian"). The player is addressed as
/// "tu". An agent draft: no native speaker has read it (TODO 142); its
/// first second reader is ChatGPT (owner, 2026-12-07: "Use only Chatgpt
/// for review").
///
///   it_names.dart       the noun type; objects, areas, grids, places,
///                       looks, finds, lost things
///   it_statements.dart  statements, case rules
///   it_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   it_ui.dart          menus, buttons, notices, lesson placeholders
///   it_glossary.dart    the glossary's titles and explanations
///   it_lessons.dart     the fifteen lessons
///
/// THE TERMINOLOGY. One word per term, in every statement, hint, glossary
/// text and lesson:
///
/// | English | Italian | Note |
/// |---|---|---|
/// | square | casella | |
/// | row, column | riga, colonna | a square: "colonna 2, riga 3" |
/// | grid | griglia | the sudoku word |
/// | area | zona | named with a capital, as on its tab: "la Cucina" |
/// | object | oggetto | |
/// | in (an area) | in (nel, nella) | "nella Cucina", "nell'Aula"; "su" for the areas one is on ("sulla Terrazza"), "a" for a few ("al Bar") |
/// | on (an object) | su (sul, sulla) | "in" for a box, a basket, a cat bed, a cat tunnel and a car |
/// | beside | accanto a | "accanto a una sedia", "accanto al tavolo" |
/// | in front of | davanti a | |
/// | on exactly N sides | su esattamente N lati | |
/// | edge | bordo | of the grid; a card has a "bordo spesso" too |
/// | corner | angolo | of the grid and of an area alike |
/// | outline, wall | contorno, muro | |
/// | in the row / column | nella sua riga / colonna | |
/// | see | vedere | "poteva vedere", "da qui si vede" |
/// | above, below | più in alto, più in basso | a comparison: any distance |
/// | left, right | più a sinistra, più a destra | |
/// | directly above | subito sopra | in explanations only |
/// | exactly | esattamente | |
/// | diagonal | diagonale | "in diagonale" |
/// | step (distance) | passo | also a hint's "Passo 2 di 5" |
/// | same area | stessa zona | |
/// | alone | da solo, da sola | agrees with the speaker |
/// | alone with | da solo con, da sola con | |
/// | other(s) | altro, altri | "nessun altro", "esattamente 2 altri" |
/// | the only one | l'unico, l'unica | "l'unica persona che" |
/// | everyone except | tutti tranne | denied: "nessuno tranne" |
/// | everyone, nobody | tutti, nessuno | |
/// | more | di più | "ce n'erano di più nella ... che nella ..." |
/// | statement | dichiarazione | |
/// | hint | indizio | |
/// | case | caso | |
/// | rule | regola | |
/// | true, false, lie | vero, falso, bugia | |
/// | lost, found (Detective) | perso, ha trovato | owner, 2026-12-07 (problems 109 and 110): never a theft word |
/// | hidden (Cats) | nascosto | |
/// | what was lost | ciò che è stato perso | the glossary's word for the find |
/// | person, people | persona, persone | |
/// | man, woman | uomo, donna | cats: gatto maschio, gatta; Christmas: ragazzo, ragazza |
/// | cat(s) | gatto, gatti | "Contando il topo, ..." where the mouse is counted too |
/// | (Christmas) one of them | personaggio, personaggi | owner, 2026-12-08: characters; amico, amici until then |
/// | Santa, Mrs Claus | Babbo Natale, Mamma Natale | owner, 2026-12-03; discs keep S and M |
/// | potted plant | pianta in vaso | 2026-12-03 (problem 49) |
/// | large bookcase, small bookshelf | libreria grande, libreria piccola | owner, 2026-12-07 (problem 112); "large" 2026-12-18 (owner: one small, the other big) |
/// | toy rack | rastrelliera dei giocattoli | owner, 2026-12-06 (TODO 261) |
/// | card | scheda | |
/// | token | pedina | |
/// | to tap | toccare | |
/// | to place | posizionare, mettere | |
/// | taken (row) | occupata | |
/// | ruled out | esclusa | |
/// | next to (no-touch rule) | adiacente | diagonals count, unlike "accanto a" |
/// | it fits | corrisponde | |
/// | tick, cross | segno verde, croce rossa | |
/// | mark (of a hint) | segno | |
/// | to cross out | barrare | |
/// | wears a hat | porta il cappello | "con il cappello", "senza occhiali" |
library;

import '../base.dart';
import '../language.dart';
import 'it_book.dart';
import 'it_cat_names.dart';
import 'it_glossary.dart';
import 'it_names.dart';
import 'it_statements.dart';
import 'it_story.dart';
import 'it_ui.dart';

class WordingIt extends WordingBase
    with
        ItNames,
        ItCommon,
        ItStatements,
        ItStory,
        ItHints,
        ItUi,
        ItGlossary,
        ItBook {
  const WordingIt();

  @override
  Language get language => Language.it;

  @override
  Map<String, String> get catNames => itCatNames;

  /// On the menu as an unreviewed draft, like the others (owner's ruling
  /// of 2026-12-01, "Keep them on the menu"; TODO 142).
  @override
  bool get ready => true;
}
