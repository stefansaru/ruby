/// The words of the printed books in Spanish (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08). Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142). The words of the game are kept:
/// "casilla", "tablero", "zona", "declaración", "caso", "marca verde",
/// "equis roja", "tachar", and "tú".
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'es_names.dart';

mixin EsBook on WordingBase, EsNames {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Índice',
    BookLine.howToPlay => 'Cómo se juega',
    BookLine.stuck => 'Si te atascas',
    BookLine.tip1 =>
      'Usa un lápiz. Escribe una letra en una casilla cuando lo tengas '
          'claro y dibuja una equis pequeña en una casilla donde no pueda '
          'estar nadie.',
    BookLine.tip2 =>
      'Empieza por las declaraciones que dejan pocas casillas posibles: '
          'las que sitúan a alguien sobre un objeto, en el cruce de una '
          'fila y una columna o en una zona pequeña.',
    BookLine.tip3 =>
      'En cuanto coloques a alguien, tacha las demás casillas de su '
          'fila y de su columna.',
    BookLine.tip4 =>
      'Si en una fila o columna solo queda una casilla posible, en ella '
          'está alguien o lo que se ha perdido.',
    BookLine.tip5 =>
      'Cada vez que coloques a alguien, vuelve a leer una declaración. '
          'Una que al principio decía poco puede dejar ahora una sola '
          'casilla posible.',
    BookLine.tip6 =>
      'Si una declaración dice que alguien estaba solo, lo que se ha '
          'perdido no estaba en su zona.',
    BookLine.wordsTitle => 'Qué significan las palabras',
    BookLine.wordsNote =>
      'Si una casilla coloreada tiene una marca verde, la declaración '
          'permite esa casilla. Una equis roja señala una casilla que no '
          'cuenta. Una letra en un círculo representa a alguien que ya está '
          'en su casilla.',
    BookLine.seeTitle => 'Lo que verás en el tablero',
    BookLine.canBeOnTitle => 'Puedes estar sobre estos objetos',
    BookLine.canBeOnNote =>
      'Una declaración puede decir que alguien estaba sobre uno de ellos.',
    BookLine.nobodyOnTitle => 'Nadie puede estar sobre estos',
    BookLine.nobodyOnNote =>
      'Ocupan su casilla. Puedes estar junto a uno de ellos.',
    BookLine.doorsTitle => 'Puertas y ventanas',
    BookLine.doorsNote => 'Están en las paredes. Quien está en la casilla junto a una de ellas está delante de ella.',
    BookLine.areasTitle => 'Las zonas',
    BookLine.areasNote =>
      'No todos los tableros las tienen todas. El nombre de una zona está '
          'en una etiqueta.',
    BookLine.practice => 'Prueba aquí tus ideas',
    BookLine.solution => 'Solución',
    BookLine.solutions => 'Soluciones',
    BookLine.notes => 'Notas',
    BookLine.promoSpread =>
      'Las declaraciones a la izquierda, el tablero a la derecha',
    BookLine.promoSpreadSub =>
      'Lee lo que dice cada uno. Averigua dónde estaba cada uno.',
    BookLine.promoLearn => 'Aprende a jugar en cinco minutos',
    BookLine.promoLearnSub =>
      'Las reglas en una página y un dibujo para cada palabra.',
    BookLine.promoWords => 'Cada palabra tiene un solo significado',
    BookLine.promoWordsSub =>
      '«Junto a», «encima», «solo»: un tablero pequeño ilustra cada '
          'expresión.',
    BookLine.promoLevelsSub =>
      'De los acertijos muy fáciles a los más difíciles, capítulo a '
          'capítulo.',
    BookLine.promoSolutions => 'Soluciones incluidas',
    BookLine.promoSolutionsSub =>
      'Cada caso tiene exactamente una respuesta, comprobada por ordenador.',
    BookLine.promoGet => 'Lo que recibes',
    BookLine.promoGetSub =>
      'Imprime las páginas que quieras, tantas veces como quieras.',
    BookLine.promoFormats => 'PDF en A4 y PDF en US Letter',
    BookLine.promoHowTo => 'Cómo se juega y un glosario con dibujos',
    BookLine.promoAtBack => 'Todas las soluciones al final',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'páginas {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'Código de la app {code}',
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of "Cuando no sepas cómo seguir"; the tip of the book code until
    // then.
    BookLine.stuckApp =>
      'En la app, una pista te guía por el caso en el tablero, paso a paso, '
          'con el motivo de cada paso. Este libro solo muestra los tableros '
          'resueltos, a partir de la página {page}. Más información en '
          'jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent.
    BookLine.examples => 'Ejemplos',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    BookLine.firstEdition => 'Primera edición, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'Los casos corresponden a la versión {version} de la app. Descubre '
          'más sobre la app en nuestra web.',
    BookLine.rights =>
      '© {year} Jini Solutions. Todos los derechos reservados.',
    BookLine.noCopy =>
      'Salvo en los casos previstos por la ley, no se permite la '
          'reproducción total o parcial de este libro, ni su incorporación a '
          'un sistema informático, ni su transmisión en cualquier forma o por '
          'cualquier medio, sin el permiso previo y por escrito del editor.',
    BookLine.pdfLicence =>
      'Este PDF se te concede con licencia para tu uso personal y no '
          'comercial. Puedes imprimir tantas copias como quieras para tu '
          'propio uso. No puedes compartir, vender ni distribuir el archivo '
          'ni sus páginas, ni en formato digital ni impreso.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "Una declaración falsa".
    BookLine.liarExample =>
      'Ben dijo que estaba en la **fila 4**. Está en la fila 3, así que su '
          'declaración es la **falsa**.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Acertijos de lógica sobre un tesoro perdido',
      // Owner, 2026-12-10 (TODO 315): not only about the mouse.
      Mode.cat => 'Acertijos de lógica con gatos',
      Mode.christmas => 'Acertijos de lógica de Navidad',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        'Algo se ha perdido. Cada uno dice dónde estaba. Uno de ellos lo '
            'encontró.',
      Mode.cat =>
        'Cada gato dice dónde estaba. Uno de ellos encontró al ratón.',
      Mode.christmas =>
        'Algo se ha perdido en Nochebuena. Cada uno dice dónde estaba. '
            '¿Quién lo encontró?',
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Algunas declaraciones te ayudan a saber en qué casillas puede '
            'estar lo que se ha perdido. Puedes usarlas antes de colocar a '
            'todos.',
      Mode.cat =>
        'Algunas declaraciones te ayudan a saber en qué casillas puede '
            'estar el ratón o lo que esté escondido. Puedes usarlas antes de '
            'colocar a todos los gatos.',
      Mode.christmas =>
        'Algunas declaraciones te ayudan a saber en qué casillas puede '
            'estar lo que se ha perdido. Puedes usarlas antes de colocar a '
            'todos los personajes.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Lee.** La tarjeta de cada persona tiene sus declaraciones. '
            'Todas son verdaderas, salvo que el caso diga que exactamente una '
            'es falsa.',
      Mode.cat =>
        '**Lee.** La tarjeta de cada gato tiene sus declaraciones. Todas '
            'son verdaderas, salvo que el caso diga que exactamente una es '
            'falsa.',
      Mode.christmas =>
        '**Lee.** La tarjeta de cada personaje tiene sus declaraciones. '
            'Todas son verdaderas, salvo que el caso diga que exactamente una '
            'es falsa.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Coloca.** Pon a cada persona en una casilla. **Nunca dos** '
            'personas en una misma fila o columna. Mira las listas de objetos '
            'del caso: sobre algunos se puede estar y otros bloquean sus '
            'casillas.',
      Mode.cat =>
        '**Coloca.** Pon a cada gato en una casilla. **Nunca dos** gatos '
            'en una misma fila o columna. Mira las listas de objetos del '
            'caso: los gatos pueden estar sobre algunos objetos, pero otros '
            'bloquean sus casillas. Los gatos no entran en el agua.',
      Mode.christmas =>
        '**Coloca.** Pon a cada personaje en una casilla. **Nunca dos** '
            'personajes en una misma fila o columna. Mira las listas de objetos '
            'del caso: sobre algunos se puede estar y otros bloquean sus '
            'casillas.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Encuentra.** **Lo que se ha perdido** no tiene tarjeta propia. '
            'Cuando hayas colocado a todos, quedarán una fila y una columna '
            'sin nadie. Lo que se ha perdido está en la casilla donde se '
            'cruzan. En esa zona hay una sola persona: esa persona lo '
            '**encontró**.',
      Mode.cat =>
        '**Encuentra.** El **ratón**, o lo que esté escondido o perdido, '
            'no tiene tarjeta propia. Cuando hayas colocado a todos los '
            'gatos, quedarán una fila y una columna sin gatos. Busca lo que '
            'falta en la casilla donde se cruzan. En esa zona hay un solo '
            'gato: ese gato lo **encontró**.',
      Mode.christmas =>
        '**Encuentra.** **Lo que se ha perdido** no tiene tarjeta propia. '
            'Cuando hayas colocado a todos los personajes, quedarán una fila '
            'y una columna sin personajes. Lo que se ha perdido está en la '
            'casilla donde se cruzan. En esa zona hay un solo personaje: ese '
            'personaje lo **encontró**.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'En este tablero de 3×3, Anna está en la fila 1 y la columna 2, y '
            'Ben en la fila 3 y la columna 1. El rubí está en la casilla '
            'donde se cruzan la fila 2 y la columna 3. Ben está en la misma '
            'zona que el rubí y Anna no, así que Ben lo encontró.',
      Mode.cat =>
        'En este tablero de 3×3, Anna está en la fila 1 y la columna 2, y '
            'Ben en la fila 3 y la columna 1. El ratón está en la casilla '
            'donde se cruzan la fila 2 y la columna 3. Ben está en la misma '
            'zona que el ratón y Anna no, así que Ben lo encontró.',
      Mode.christmas =>
        'En este tablero de 3×3, Juniper está en la fila 1 y la columna '
            '2, y Tinsel en la fila 3 y la columna 1. La estrella está en la '
            'casilla donde se cruzan la fila 2 y la columna 3. Tinsel está en '
            'la misma zona que la estrella y Juniper no, así que Tinsel la '
            'encontró.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna dice que estaba en la **columna 2**. Su declaración permite '
            'las tres casillas con marca verde y ninguna otra. Lee así cada '
            'tarjeta.',
      Mode.christmas =>
        'Juniper dice que estaba en la **columna 2**. Su declaración permite '
            'las tres casillas con marca verde y ninguna otra. Lee así cada '
            'tarjeta.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna también dice que estaba en la **Cocina**, la fila de arriba. '
            'Solo una casilla está a la vez en la columna 2 y en la Cocina, '
            'así que Anna va ahí. Tacha las demás casillas de su fila y de su '
            'columna: nadie más puede estar en ellas.',
      Mode.cat =>
        'Anna también dice que estaba en la **Cocina**, la fila de arriba. '
            'Solo una casilla está a la vez en la columna 2 y en la Cocina, '
            'así que Anna va ahí. Tacha las demás casillas de su fila y de su '
            'columna: ningún otro gato puede estar en ellas.',
      Mode.christmas =>
        'Juniper también dice que estaba en la **Cocina**, la fila de '
            'arriba. Solo una casilla está a la vez en la columna 2 y en la '
            'Cocina, así que Juniper va ahí. Tacha las demás casillas de su '
            'fila y de su columna: ningún otro personaje puede estar en ellas.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective => 'Como mucho una persona por fila y por columna.',
      Mode.cat => 'Como mucho un gato por fila y por columna.',
      Mode.christmas => 'Como mucho un personaje por fila y por columna.',
    },
    // Per story (owner, 2026-12-09, B4). Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Puedes estar sobre:',
      Mode.cat => 'Los gatos pueden estar sobre:',
      Mode.christmas => 'Los personajes pueden estar sobre:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Nadie puede estar sobre:',
      Mode.cat => 'Ningún gato puede estar sobre:',
      Mode.christmas => 'Ningún personaje puede estar sobre:',
    },
  };

  @override
  String bookCase(int number) => 'Caso $number';

  @override
  String bookChapter(int number) => 'Capítulo $number';

  @override
  String bookPage(String page) => 'página $page';

  @override
  String bookPageAfter(String page) => ': página $page.';

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? '$squares casillas'
      : '$squares o $most casillas';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '$cases ${cases == 1 ? 'caso' : 'casos'}  ·  '
      '$places ${places == 1 ? 'lugar' : 'lugares'}  ·  de $from a $to';

  /// "¿Quién encontró el rubí?", "¿Quién encontró al ratón?"
  @override
  String bookAsk(CaseDef c, Mode mode) =>
      '¿Quién ${findWords(findOf(c, mode)).didIt}?';

  @override
  String bookVolume(int number) => 'Volumen $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142).
  @override
  String bookEdition(int number) => 'Edición $number';

  @override
  String bookLanguage() => 'Español';

  @override
  String bookPromoCover(int cases, int places) =>
      '$cases ${cases == 1 ? 'caso' : 'casos'}  ·  '
      '$places ${places == 1 ? 'lugar' : 'lugares'}  ·  A4 y Letter';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${pages == 1 ? 'página' : 'páginas'}, a todo color';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '$cases ${cases == 1 ? 'caso' : 'casos'} en $chapters '
      '${chapters == 1 ? 'capítulo' : 'capítulos'}';

  @override
  String bookFromTo(String from, String to) => 'De $from a $to';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Las columnas y las filas llevan **números** debajo y a la '
            'izquierda del tablero. Las columnas se numeran de izquierda a derecha y las '
            'filas de arriba abajo. Para nombrar una casilla, usa los dos '
            'números: **columna 3, fila 2**. En cada fila y en cada columna '
            'hay como mucho una persona.',
      Mode.cat =>
        'Las columnas y las filas llevan **números** debajo y a la '
            'izquierda del tablero. Las columnas se numeran de izquierda a derecha y las '
            'filas de arriba abajo. Para nombrar una casilla, usa los dos '
            'números: **columna 3, fila 2**. En cada fila y en cada columna '
            'hay como mucho un gato.',
      Mode.christmas =>
        'Las columnas y las filas llevan **números** debajo y a la '
            'izquierda del tablero. Las columnas se numeran de izquierda a derecha y las '
            'filas de arriba abajo. Para nombrar una casilla, usa los dos '
            'números: **columna 3, fila 2**. En cada fila y en cada columna '
            'hay como mucho un personaje.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'No cuentes a quien habla. Si la declaración dice que también '
            'debes contar el rubí, cuéntalo junto con las demás personas de '
            'la zona. Si nombra un grupo, como las personas con sombrero, '
            'cuenta solo ese grupo. **Exactamente 1 más** quiere decir que '
            'hay uno más, ni más ni menos.',
      Mode.cat =>
        'No cuentes a quien habla. Si la declaración dice que también '
            'debes contar el ratón, cuéntalo junto con los demás gatos de la '
            'zona. Si nombra un grupo, como los gatos con sombrero, cuenta '
            'solo ese grupo. **Exactamente 1 más** quiere decir que hay uno '
            'más, ni más ni menos.',
      Mode.christmas =>
        'No cuentes a quien habla. Si la declaración dice que también '
            'debes contar la estrella, cuéntala junto con los demás '
            'personajes de la zona. Si nombra un grupo, como los personajes '
            'con sombrero, '
            'cuenta solo ese grupo. **Exactamente 1 más** quiere decir que '
            'hay uno más, ni más ni menos.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'Quien habla es la única persona que cumple lo que dice la '
            'declaración. Si la declaración dice además que lo que se ha '
            'perdido no cumple esa condición, tenlo en cuenta.',
      Mode.cat =>
        'Quien habla es el único gato que cumple lo que dice la '
            'declaración. Si la declaración dice además que el ratón no '
            'cumple esa condición, tenlo en cuenta.',
      Mode.christmas =>
        'Quien habla es el único personaje que cumple lo que dice la '
            'declaración. Si la declaración dice además que lo que se ha '
            'perdido no cumple esa condición, tenlo en cuenta.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'Una declaración en el recuadro que hay encima de las tarjetas '
            'habla de todos y siempre es verdadera. Léela para saber a quién '
            'o qué debes contar.',
      Mode.cat =>
        'Una declaración en el recuadro que hay encima de las tarjetas '
            'habla de todos y siempre es verdadera. Léela para saber a quién '
            'o qué debes contar.',
      Mode.christmas =>
        'Una declaración en el recuadro que hay encima de las tarjetas '
            'habla de todos y siempre es verdadera. Léela para saber a quién '
            'o qué debes contar.',
    },
    _ => null,
  };
}
