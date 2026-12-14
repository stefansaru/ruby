/// Spanish (`es`): Spanish as spoken in Spain, kept neutral for Latin
/// America wherever that costs nothing (docs/process/AddingALanguage.md).
/// The player is addressed as "tú".
///
///   es_names.dart       the noun type; objects, areas, grids, places,
///                       looks, finds, lost things
///   es_statements.dart  statements, case rules
///   es_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   es_ui.dart          menus, buttons, notices, lesson placeholders
///   es_glossary.dart    the glossary's titles and explanations
///   es_lessons.dart     the thirteen lessons
///
/// THE TERMINOLOGY. One word per term, in every statement, hint, glossary
/// text and lesson:
///
/// | English | Spanish | Note |
/// |---|---|---|
/// | square | casilla | |
/// | row, column | fila, columna | a square: "columna 2, fila 3" |
/// | grid | tablero | the word of board games; "cuadrícula" is longer |
/// | area | zona | named with a capital, as on its tab: "la Cocina" |
/// | object | objeto | |
/// | in (an area) | en | "en la Cocina", "en el Aula", "en Correos" |
/// | on (an object) | sobre | never "en": that is the word for areas |
/// | beside | junto a | "junto a una mesa", "junto al árbol" |
/// | in front of | delante de | |
/// | on exactly N sides | en exactamente N lados | |
/// | edge | borde | of the grid; a card has a "marco" |
/// | corner | esquina | of the grid and of an area alike |
/// | outline, wall | contorno, pared | |
/// | in the row / column | en su fila / en su columna | |
/// | see | ver | "podía ver", "no podía ver ninguna" |
/// | above, below | más arriba, más abajo | a comparison: any distance |
/// | left, right | más a la izquierda, más a la derecha | |
/// | directly above | justo encima | in explanations only |
/// | exactly | exactamente | |
/// | diagonal | diagonal | "en diagonal" |
/// | step (distance) | paso | also a hint's "Paso 2 de 5" |
/// | same area | misma zona | |
/// | alone | solo, sola | agrees with the speaker |
/// | alone with | a solas con | does not change with gender |
/// | other(s) | más | "2 personas más", "nadie más" |
/// | the only one | el único, la única | "la única persona que" |
/// | everyone except | todos excepto | denied: "nadie excepto" |
/// | everyone, nobody | todos, nadie | |
/// | more | más | "había más personas en ... que en ..." |
/// | exactly N | exactamente N | |
/// | statement | declaración | |
/// | hint | pista | |
/// | case | caso | |
/// | rule | regla | |
/// | true, false, lie | verdadero / verdad, falso, mentira | |
/// | lost, found (Detective) | perdido, encontró | 2026-12-07 (owner, problems 109 and 110; "ladrón, robado, se llevó" from 2026-12-02); DRAFT (TODO 142) |
/// | what was lost | lo que se perdió | the glossary's word for the find |
/// | person, people | persona, personas | |
/// | man, woman | hombre, mujer | cats: gato macho, gata (owner, 2026-12-03); Christmas: chico, chica |
/// | cat(s) | gato, gatos | "Contando el ratón, ..." where the mouse is counted too (2026-12-03) |
/// | Santa, Mrs Claus | Papá Noel, Mamá Noel | owner, 2026-12-03; discs keep S and M |
/// | potted plant | planta en maceta | 2026-12-03 (problem 49) |
/// | (Christmas) one of them | personaje, personajes | everywhere, always masculine: "el único personaje" (owner, 2026-12-08: characters; amigo, amigos from 2026-12-01) |
/// | card | tarjeta | |
/// | token | ficha | |
/// | to tap | tocar | |
/// | to place | colocar | |
/// | taken (row) | ocupada | |
/// | ruled out | descartada | |
/// | next to (no-touch rule) | en una casilla contigua a | "contigua" since 2026-12-04 (review): diagonals count, unlike "junto a" |
/// | it fits | encaja | |
/// | tick, cross | marca verde, equis roja | owner, 2026-12-04: "marca verde", always with its colour ("visto verde" 2026-12-03 to 12-04) |
/// | mark (of a hint) | marca | |
/// | to cross out | tachar | |
/// | wears a hat | lleva sombrero | "con sombrero", "sin gafas" |
library;

import '../base.dart';
import '../language.dart';
import 'es_book.dart';
import 'es_cat_names.dart';
import 'es_glossary.dart';
import 'es_names.dart';
import 'es_statements.dart';
import 'es_story.dart';
import 'es_ui.dart';

class WordingEs extends WordingBase
    with
        EsNames,
        EsCommon,
        EsStatements,
        EsStory,
        EsHints,
        EsUi,
        EsGlossary,
        EsBook {
  const WordingEs();

  @override
  Language get language => Language.es;

  @override
  Map<String, String> get catNames => esCatNames;

  @override
  bool get ready => true;
}
