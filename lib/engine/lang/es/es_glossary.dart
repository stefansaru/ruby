/// Spanish: the titles and explanations of the glossary. `**` marks bold;
/// `{V}` is the silent piece of the story ("lo que se robó", "el ratón",
/// "lo que se ha perdido"), `{TheV}` the same at the start of a sentence, and
/// `{un}` one of those who make statements ("una persona", "un gato", "un
/// amigo"); all filled by [EsGlossary.termText].
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
esGlossary = <String, (String, String)>{
  'rowcol': (
    'Fila y columna',
    'Las columnas y las filas llevan **números**, escritos alrededor del '
        'tablero: las columnas desde la izquierda, las filas desde arriba. '
        'Una casilla se nombra con los dos: **columna 3, fila 2**. En una '
        'fila nunca hay más de {un}, y en una columna tampoco.',
  ),
  'in': (
    'En',
    '**En** una zona quiere decir en cualquier casilla de esa zona. Las '
        'paredes gruesas muestran dónde acaba una zona, y su nombre está '
        'escrito en su pared.',
  ),
  'on': (
    'Sobre',
    '**Sobre** un objeto quiere decir en su casilla. Sobre algunos objetos '
        'se puede estar: una silla, una cama, una alfombra. Otros, como una '
        'mesa, ocupan su casilla y ahí no puede estar nadie.',
  ),
  'beside': (
    'Junto a',
    '**Junto a** un objeto quiere decir en la casilla que está justo '
        'encima, debajo, a la izquierda o a la derecha de él, en la misma '
        'zona. Una casilla en diagonal no cuenta. Una casilla al otro lado '
        'de una pared tampoco. Quien está **sobre** un objeto largo está '
        'sobre él, no junto a él.',
  ),
  'sides': (
    'En exactamente N lados',
    'Cuenta las casillas que están justo encima, debajo, a la izquierda y '
        'a la derecha, en la misma zona, y que tienen ese objeto. '
        '**Exactamente 2 lados** quiere decir dos de ellas: ni más ni menos.',
  ),
  'front': (
    'Delante de',
    'Una puerta o una ventana está en un lado de una casilla. Quien está '
        'en esa casilla está **delante de** ella. Una puerta entre dos '
        'zonas tiene una casilla delante en cada lado.',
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
        'Cualquier objeto tapa lo que tiene detrás. Una pared corta la '
        'vista, salvo que tenga una puerta o una ventana justo ahí.',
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
    '**Exactamente 2 filas más arriba** fija la distancia en filas y deja '
        'libre la columna. Con las columnas es al revés.',
  ),
  'diagonal': (
    'Diagonal',
    'En la misma **diagonal**: tantas filas de distancia como columnas de '
        'distancia.',
  ),
  'steps': (
    'Pasos',
    'Los **pasos** cuentan las filas de distancia más las columnas de '
        'distancia. Dos filas hacia abajo y una columna hacia un lado son '
        '3 pasos.',
  ),
  'samearea': (
    'Misma zona',
    'Una **zona** es todo lo que queda dentro de las mismas paredes '
        'gruesas; su nombre está escrito en ella. Estar en la **misma '
        'zona** significa estar dentro de las mismas paredes, por muy '
        'lejos que estén.',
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
        'cuando distingue entre {sexos} o cuenta a quienes llevan algo '
        'puesto. **Exactamente 1 más** quiere decir uno: ni más ni menos.',
  ),
  'only': (
    'El único, la única',
    'Es verdad para quien habla y para **nadie más**: tampoco para {V}.',
  ),
  'area': (
    'Zona',
    'Una habitación o un espacio del tablero, delimitado por paredes '
        'gruesas, con su nombre en una etiqueta. Todos los que están en la misma zona la '
        'comparten.',
  ),
  'grid': (
    'Tablero',
    'Todo el conjunto de casillas. Nunca hay dos {unos} en la misma fila ni '
        'en la misma columna. Algunos casos tienen dos tableros, cada uno con '
        'sus propias filas y columnas.',
  ),
  'twogrids': (
    'Dos tableros',
    'Algunos casos tienen dos tableros. Cada uno tiene sus propias filas y '
        'columnas, y dentro de él nunca hay más de {un} por fila ni por '
        'columna. En el **mismo tablero** quiere decir que los dos están '
        'en uno de ellos.',
  ),
  'position': (
    'Misma posición',
    'La **misma posición** en otro tablero: el mismo número de columna y '
        'el mismo número de fila, en el otro tablero.',
  ),
  'except': (
    'Todos excepto',
    'Es verdad para todos los demás, también para {V}, y **no** para quien '
        'habla.',
  ),
  'general': (
    'Declaración general',
    'Una declaración que no pertenece a {ningun} habla de todos y siempre '
        'es verdadera. {TheV} cuenta como uno más.',
  ),
  'notouch': (
    'Sin casillas contiguas',
    'Una regla que tienen algunos casos: nadie está en una casilla contigua '
        'a la de otro, **ni siquiera en diagonal**.',
  ),
  'liar': (
    'Una mentira',
    'Una regla que tienen algunos casos: exactamente **una** declaración '
        'es falsa y todas las demás son verdaderas. Las declaraciones que '
        'no son de nadie siempre son verdaderas.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String esOnCats =
    '**Sobre** un objeto quiere decir en su casilla. Un gato puede estar '
    'sobre muchos objetos: una silla, una estantería, un árbol. Estar **en** '
    'un árbol, una caja o una cesta cuenta como estar sobre él. Otros, como '
    'una mesa, ocupan su casilla y ahí no puede estar ningún gato. Los '
    'gatos no entran en el agua.';

mixin EsGlossary on WordingBase {
  @override
  String termTitle(String id) => esGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) {
    if (id == 'on' && mode == Mode.cat) return esOnCats;
    final v = switch (mode) {
      // "what was stolen" (owner, 2026-12-02; DRAFT, TODO 142).
      Mode.detective => 'lo que se robó',
      Mode.cat => 'lo que se escondió',
      Mode.christmas => 'lo que se ha perdido',
    };
    final un = switch (mode) {
      Mode.detective => 'una persona',
      Mode.cat => 'un gato',
      Mode.christmas => 'un amigo',
    };
    return esGlossary[id]!.$2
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
          Mode.christmas => 'ningún amigo',
        })
        .replaceAll('{unos}', switch (mode) {
          Mode.detective => 'personas',
          Mode.cat => 'gatos',
          Mode.christmas => 'amigos',
        });
  }
}
