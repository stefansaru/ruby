/// Spanish: the titles and explanations of the glossary. `**` marks bold;
/// `{V}` is the silent piece of the story ("lo que se perdió", "el ratón",
/// "lo que se ha perdido"), `{TheV}` the same at the start of a sentence, and
/// `{un}` one of those who make statements ("una persona", "un gato", "un
/// personaje"; owner, 2026-12-08: characters, "un amigo" until then); all
/// filled by [EsGlossary.termText].
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
esGlossary = <String, (String, String)>{
  'rowcol': (
    'Fila y columna',
    'Las columnas y las filas llevan **números**, escritos debajo y a la '
        'izquierda del tablero: las columnas desde la izquierda, las filas desde arriba. '
        'Una casilla se nombra con los dos: **columna 3, fila 2**. En una '
        'fila nunca hay más de {un}, y en una columna tampoco.',
  ),
  'in': (
    'En',
    '**En** una zona quiere decir en cualquier casilla de esa zona. Las '
        'paredes gruesas muestran dónde acaba una zona, y su nombre está en '
        'una etiqueta.',
  ),
  'on': (
    'Sobre',
    '**Sobre** un objeto quiere decir en su casilla. Sobre algunos objetos '
        'se puede estar: un taburete, una cama, una alfombra. Otros, como una '
        'mesa, ocupan su casilla y ahí no puede estar nadie.',
  ),
  'beside': (
    'Junto a',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "una casilla", not
    // "la casilla", which read as only one ("en la casilla" until then).
    '**Junto a** un objeto quiere decir en una casilla que está justo '
        'encima, debajo, a la izquierda o a la derecha de él, en la misma '
        'zona; al otro lado del borde de una zona no cuenta. Una '
        'casilla en diagonal tampoco. Quien está **sobre** un objeto largo está '
        'sobre él, no junto a él.',
  ),
  'sides': (
    'En exactamente N lados',
    // ChatGPT + Gemini (second opinion), 2026-12-06: the four directions
    // apart from the two tests. "Cuenta las casillas que están justo
    // encima, ..., en la misma zona, y que tienen ese objeto. **Exactamente
    // 2 lados** quiere decir dos de ellas: ni más ni menos." until then.
    'Mira las casillas que están justo encima, debajo, a la izquierda y a '
        'la derecha. Cuenta solo las que tienen ese objeto y están en la '
        'misma zona. **Exactamente 2 lados** quiere decir que cuentan dos '
        'casillas: ni más ni menos.',
  ),
  'front': (
    'Delante de',
    'Una puerta o una ventana está en un lado de una casilla. Quien está '
        'en esa casilla está **delante de** ella. Si una puerta separa dos '
        // Not "una casilla delante en cada lado" (ChatGPT review,
        // 2026-12-07).
        'zonas, hay una casilla delante de la puerta a cada lado.',
  ),
  'edge': (
    'Borde',
    'El **borde** son todas las casillas que tienen un lado en el contorno '
        'del tablero.',
  ),
  'corner': (
    'Esquina del tablero',
    'Una **esquina** del tablero tiene el contorno encima o debajo y '
        'también a su izquierda o a su derecha. Un tablero al que le falta '
        'un trozo tiene más de cuatro esquinas.',
  ),
  'areacorner': (
    'Esquina de una zona',
    'Una **esquina** de una zona tiene una pared encima o debajo y una '
        'pared a su izquierda o a su derecha. El contorno del tablero '
        'cuenta como pared.',
  ),
  'line': (
    'En fila o columna',
    'Un objeto **en la fila** está en otra casilla de la misma fila. Las '
        'paredes y la distancia no importan. Con una columna es igual.',
  ),
  'see': (
    'Ver',
    'Mira en línea recta hacia arriba, hacia abajo, a la izquierda y a la '
        'derecha. **Ves** el primer objeto que hay en cada dirección. '
        // "una ventana o una puerta abierta" (GEN-097, 2026-12-11).
        'Cualquier objeto tapa lo que tiene detrás. Una pared corta la '
        'vista, salvo que tenga una ventana o una puerta abierta justo ahí.',
  ),
  'above': (
    'Más arriba, más abajo',
    '**En una fila más arriba** quiere decir en cualquier fila que esté '
        'más arriba en el tablero, en cualquier columna. No tiene que ser '
        'la fila de al lado. **Más abajo** funciona igual.',
  ),
  'left': (
    'Izquierda y derecha',
    '**En una columna más a la izquierda** quiere decir en cualquier '
        'columna que esté más a la izquierda, en cualquier fila. No tiene '
        'que ser la columna de al lado. **Más a la derecha** funciona '
        'igual.',
  ),
  'both': (
    'Arriba y a la derecha',
    'Las dos cosas a la vez: una fila más arriba **y** una columna más a '
        'la derecha. A cualquier distancia en cada sentido, no solo en '
        'diagonal. Las otras tres parejas funcionan igual.',
  ),
  'exactly': (
    'Distancia exacta',
    // "no fija la columna": "deja libre" read as an empty column (ChatGPT
    // review, 2026-12-07).
    '**Exactamente 2 filas más arriba** fija la distancia en filas, pero no '
        'fija la columna. Si la distancia se da en columnas, no se fija la '
        'fila.',
  ),
  'diagonal': (
    'Diagonal',
    // ChatGPT + Gemini (second opinion), 2026-12-06: a whole sentence. "En
    // la misma **diagonal**: tantas filas de distancia como columnas de
    // distancia." until then.
    'Dos casillas están en la misma **diagonal** si las separa el mismo '
        'número de filas que de columnas.',
  ),
  'steps': (
    'Pasos',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    // A plain instruction, not "son cuántas ... más cuántas" (ChatGPT
    // review, 2026-12-07).
    'Para contar los **pasos** entre dos casillas, suma las filas que las '
        'separan y las columnas que las separan. Dos filas hacia abajo y una '
        'columna hacia un lado son 3 pasos.',
  ),
  'samearea': (
    'Misma zona',
    'Una **zona** es todo lo que queda dentro de las mismas paredes '
        // The squares far apart, not the walls (ChatGPT review, 2026-12-07).
        'gruesas; su nombre está en una etiqueta. Dos casillas están en la '
        '**misma zona** si quedan dentro de las mismas paredes, aunque estén '
        'lejos una de otra.',
  ),
  'alone': (
    'Solo, sola',
    '**Solo** o **sola** quiere decir que no hay nadie más en la zona, ni '
        'siquiera {V}.',
  ),
  'alonewith': (
    'A solas con',
    '**A solas con** alguien quiere decir que en la zona están quien habla '
        'y los nombrados, y nadie más.',
  ),
  'others': (
    'Cuántos más en la zona',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059).
    'Cuenta a todos los demás que están en la zona de quien habla. Incluye '
        'también {V}, pero solo cuando la declaración cuenta a todos: nunca '
        'cuando distingue entre {sexos} o cuenta por su aspecto. '
        '**Exactamente 1 más** quiere decir uno: ni más ni menos.',
  ),
  'only': (
    'El único, la única',
    'Es verdad para quien habla y para **nadie más**: tampoco para {V}.',
  ),
  'area': (
    'Zona',
    // ChatGPT + Gemini (second opinion), 2026-12-06: names the term and
    // ends less circular. "Una habitación o un espacio del tablero, ...
    // Todos los que están en la misma zona la comparten." until then.
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // "Una zona es una parte del tablero" as the English of 2026-12-08
    // (owner, input/6); "una habitación o un espacio del tablero" until
    // then.
    'Una zona es una parte del tablero delimitada por paredes gruesas. Su '
        'nombre aparece en una etiqueta.',
  ),
  'grid': (
    'Tablero',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'Todo el conjunto de casillas. Nunca hay dos {unos} en la misma fila ni '
        'en la misma columna, y {thing} tiene una fila y una columna propias. '
        'Algunos casos tienen dos tableros, cada uno con sus propias filas y '
        'columnas.',
  ),
  'twogrids': (
    'Dos tableros',
    'Algunos casos tienen dos tableros. Cada uno tiene sus propias filas y '
        'columnas, y dentro de él nunca hay más de {un} por fila ni por '
        // ChatGPT + Gemini (second opinion), 2026-12-06: both on one grid,
        // not one on each ("...que los dos están en uno de ellos." until
        // then).
        'columna. En el **mismo tablero** quiere decir que los dos están '
        'en un solo tablero, no uno en cada tablero.',
  ),
  'position': (
    'Misma posición',
    // "en otro tablero" said once (ChatGPT review, 2026-12-07).
    'La **misma posición** en otro tablero significa que coinciden los '
        'números de columna y de fila.',
  ),
  'except': (
    'Todos excepto',
    'Es verdad para todos los demás, también para {V}, y **no** para quien '
        'habla.',
  ),
  'general': (
    'Declaración general',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    // ChatGPT + Gemini (second opinion), 2026-12-06: the card's own term,
    // not "que no pertenece a ninguna persona"; the owner's last sentence
    // of the same day kept. "Una declaración que no pertenece a {ningun}
    // habla de todos y siempre es verdadera." until then.
    'Una declaración general habla de todos. No la dice nadie y siempre es '
        'verdadera. Cuando cuenta a todos, también cuenta {V}.',
  ),
  'notouch': (
    'Sin casillas contiguas',
    'Una regla que tienen algunos casos: nadie está en una casilla contigua '
        'a la de otro, **ni siquiera en diagonal**.',
  ),
  'liar': (
    // Owner, 2026-12-08 (the German and Italian walkthrough): the rule is
    // about a statement, not a person.
    'Una declaración falsa',
    'Una regla que tienen algunos casos: exactamente **una** declaración '
        // ChatGPT + Gemini (second opinion), 2026-12-06: the established
        // term ("Las declaraciones que no son de nadie" until then).
        'es falsa y todas las demás son verdaderas. Las declaraciones '
        'generales siempre son verdaderas.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Puerta abierta',
    'Una puerta está en un lado de una casilla, en una pared. Quien está en '
        'esa casilla está delante de ella. Está abierta: se puede ver a '
        'través de ella.',
  ),
  'closeddoor': (
    'Puerta cerrada',
    'Una puerta está en un lado de una casilla, en una pared. Quien está en '
        'esa casilla está delante de ella. Está cerrada: corta la vista como '
        'la pared.',
  ),
  'window': (
    'Ventana',
    'Una ventana está en un lado de una casilla, en una pared. Quien está en '
        'esa casilla está delante de ella. Se puede ver a través de ella.',
  ),
  // The card the word "door" of "in front of a door" opens (owner,
  // 2026-12-18: the door and the window of the statement tappable like
  // "in front of"; every door counts, open or closed, GEN-097).
  // Proposed copy, agent draft.
  'door': (
    'Puerta',
    'Una puerta está en un lado de una casilla, en una pared. '
        'Quien está en esa casilla está delante de ella. Abierta o cerrada, '
        'cuenta.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. Said with
  // {un} and {unos}, so no word has to agree with "persona" or "gato".
  'tech_clue': (
    'Declaración',
    'Una declaración sobre {un} descarta todas las casillas donde sería '
        'falsa. **Anna estaba sobre una silla** y hay dos sillas: Anna está '
        'en una de esas dos casillas.',
  ),
  'tech_single': (
    'Queda una casilla',
    'Cuando a {un} le queda una sola casilla, está ahí. Entonces nadie más '
        'puede estar en su fila ni en su columna.',
  ),
  'tech_lastInLine': (
    'Último en la línea',
    'Una fila o columna que debe tener a alguien necesita a {un}. Cuando '
        'solo queda {un} que pueda estar ahí, está en esa línea, y sus '
        'casillas en otras partes se descartan.',
  ),
  'tech_oneFreeSquare': (
    'Una casilla libre',
    'Una fila o columna que debe tener a alguien tiene una sola casilla '
        'libre. Alguien está en ella, aunque aún no sepas quién, así que '
        'nadie más puede estar en la línea que la cruza por esa casilla.',
  ),
  'tech_intersection': (
    'Todo en una línea',
    'Mira las casillas que le quedan a {un}. Si están todas en una columna, '
        'esa columna es suya y nadie más puede estar en ella. Si solo se '
        'cruzan, una casilla alineada con todas ellas queda descartada para '
        'todos los demás.',
  ),
  'tech_pair': (
    'Dos personas juntas',
    'Una declaración puede unir a dos {unos}: uno encima del otro, en la '
        'misma zona, a unos pasos. Una casilla queda descartada para uno de '
        'los dos si no deja al otro ninguna casilla que encaje con ella.',
  ),
  'tech_subset': (
    'Filas compartidas',
    'Dos o tres {unos} cuyas casillas restantes están todas en el mismo '
        'número de filas llenan esas filas entre todos. Nadie más puede estar '
        'en esas filas. Lo mismo vale para las columnas.',
  ),
  'tech_counting': (
    'Contar',
    'Algunas declaraciones cuentan: solo, con exactamente dos más, '
        'exactamente uno sobre una silla. Cuando ya hay seguro suficientes '
        '{unos} ahí, nadie más puede estar; cuando solo pueden estar justo '
        'los necesarios, tienen que estar todos. La pista muestra la cuenta '
        'en la etiqueta de la zona: **2 de 2**.',
  ),
  'tech_whatIf': (
    'Prueba y verás',
    'Supón que {un} está en una de sus últimas casillas y sigue lo que eso '
        'deja. Si alguien se queda sin casilla, una fila se queda sin nadie '
        'o una cuenta no puede cuadrar, esa casilla se descarta.',
  ),
  'tech_liarSplit': (
    'Una declaración es falsa',
    'En un caso donde exactamente una declaración es falsa, prueba cada '
        'declaración por turno como la falsa, con todas las demás '
        'verdaderas. Todas las pruebas menos una llevan a algo imposible; la '
        'que queda es la falsa.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142). "sobre ese objeto", not "sobre él" after "una
/// caja o una cesta" (ChatGPT + Gemini review, 2026-12-06).
const String esOnCats =
    '**Sobre** un objeto quiere decir en su casilla. Un gato puede estar '
    // "estantería grande", the large bookcase's whole name: "una estantería"
    // could be the small one (ChatGPT review, 2026-12-07).
    'sobre muchos objetos: un taburete, una estantería grande, un árbol. Estar **en** '
    'un árbol, una caja o una cesta cuenta como estar sobre ese objeto. '
    // owner, 2026-12-06 (review walkthrough): a fireplace, not a table.
    'Otros, como una chimenea, ocupan su casilla y ahí no puede estar ningún gato. Los '
    'gatos no entran en el agua.';

mixin EsGlossary on WordingBase {
  @override
  String termTitle(String id) => esGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) {
    // The plainer four of 2026-12-08, in the game and the books alike.
    final plain = plainTermText(id, mode);
    if (plain != null) return plain;
    if (id == 'on' && mode == Mode.cat) return esOnCats;
    final v = switch (mode) {
      // "what was lost" (owner, 2026-12-07, problems 109 and 110; "lo que
      // se robó" from 2026-12-02). DRAFT, TODO 142.
      Mode.detective => 'lo que se perdió',
      // "or lost": owner, 2026-12-06 (review walkthrough).
      Mode.cat => 'lo que se escondió o se perdió',
      Mode.christmas => 'lo que se ha perdido',
    };
    final un = switch (mode) {
      Mode.detective => 'una persona',
      Mode.cat => 'un gato',
      Mode.christmas => 'un personaje',
    };
    return esGlossary[id]!.$2
        // The find as a thing (the Grid card, item 310, 2026-12-11).
        .replaceAll('{thing}', switch (mode) {
          Mode.detective => 'el objeto perdido',
          Mode.cat => 'lo que se escondió',
          Mode.christmas => 'el objeto perdido',
        })
        .replaceAll('{V}', v)
        .replaceAll('{TheV}', capital(v))
        .replaceAll('{un}', un)
        .replaceAll('{sexos}', switch (mode) {
          Mode.detective => 'hombres y mujeres',
          Mode.cat => 'gatos machos y gatas',
          Mode.christmas => 'chicos y chicas',
        })
        .replaceAll('{ningun}', switch (mode) {
          Mode.detective => 'ninguna persona',
          Mode.cat => 'ningún gato',
          Mode.christmas => 'ningún personaje',
        })
        .replaceAll('{unos}', switch (mode) {
          Mode.detective => 'personas',
          Mode.cat => 'gatos',
          Mode.christmas => 'personajes',
        });
  }
}
