/// Spanish: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for. The player is addressed as
/// "tú" ("Toca la silla", "Inténtalo de nuevo").
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'es_lessons.dart';
import 'es_names.dart';
import 'es_statements.dart';

mixin EsUi on WordingBase, EsNames, EsCommon {
  /// A working title, and a name: it stays as it is ("Ruby Detective
  /// Sudoku" since 2026-12-02, owner).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Cargando…';

  @override
  String get christmasTitleBar => 'Casos de Navidad';

  @override
  String get lessonsLabel => 'Tutorial';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Muy fácil',
    Tier.easy => 'Fácil',
    Tier.normal => 'Normal',
    Tier.hard => 'Difícil',
    Tier.expert => 'Experto',
    Tier.huge => 'Muy difícil',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    // The three doors of the main page (owner, 2026-12-02).
    Mode.detective => 'Detective',
    Mode.cat => 'Gatos',
    Mode.christmas => 'Navidad',
  };

  /// The menu's rules entries and their cards (APP-UX-028): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142).
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Reglas del detective',
    Mode.cat => 'Reglas de los gatos',
    Mode.christmas => 'Reglas de Navidad',
  };

  @override
  List<(String, String)> modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Nunca dos personas en una misma fila o columna.', 'person'),
      // ChatGPT + Gemini review, 2026-12-06: the cards' "ocupa su casilla".
      // "puede": a rule, not where people happen to be (ChatGPT review,
      // 2026-12-07).
      (
        'Nadie puede estar sobre un mueble que ocupa toda su casilla.',
        'person',
      ),
      // Owner, 2026-12-07 (problems 109 and 110; "El ladrón era la única
      // persona en una zona con el rubí." until then). DRAFT, TODO 142.
      // "la zona del rubí", not "su zona", the finder's own (ChatGPT
      // review, 2026-12-07).
      (
        // Owner, 2026-12-08: one pattern in every mode (ChatGPT's wording).
        'La única persona en la misma zona que el rubí lo encontró.',
        'thing',
      ),
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Nunca dos gatos en una misma fila o columna.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      // ChatGPT + Gemini review, 2026-12-06: "el gato solo" read as "the
      // lonely cat"; "a solas con" is the game's word for "alone with".
      ('El único gato en la misma zona que el ratón lo encontró.', 'mouse'),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Nunca dos personajes en una misma fila o columna.', 'friend'),
      (
        'Los renos no entran en casas, tiendas, salas ni vehículos.',
        'reindeer',
      ),
      // "está bajo techo", not "entra bajo techo"; "objeto perdido" for the
      // Christmas things (ChatGPT review, 2026-12-07).
      ('Frosty nunca está bajo techo ni dentro de un vehículo.', 'frosty'),
      // ChatGPT + Gemini review, 2026-12-06 (as the cats' line).
      (
        'El único personaje en la misma zona que el objeto perdido lo '
            'encontró.',
        'thing',
      ),
      (caseRuleLine, 'friend'),
    ],
  };

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "...,
  /// escrita bajo el tablero.", Christmas only, until then). Agent draft
  /// (TODO 142).
  static const String caseRuleLine =
      // "encima de": "sobre las declaraciones" can read "about the
      // statements" (ChatGPT, 2026-12-09).
      'Cada caso puede añadir su propia regla, escrita encima de las '
      'declaraciones.';

  /// The lines of an object's card in one story (GEN-078): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142).
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    final who = mode == Mode.christmas ? 'Los personajes' : 'Las personas';
    return switch (use) {
      ObjectUse.inside1 => '$who pueden ir dentro.',
      // The front and the back of the vehicle, inside it: "delante o
      // detrás" read as outside (ChatGPT review, 2026-12-07).
      ObjectUse.inside2 =>
        '$who pueden ir dentro, en la parte delantera o en la trasera.',
      ObjectUse.inside3 =>
        '$who pueden ir dentro, en la parte delantera, en el centro o en la '
            'trasera.',
      ObjectUse.tractorSeat => '$who solo pueden ir en el asiento de atrás.',
      // Where one may be, as the English "can be in it" (ChatGPT review,
      // 2026-12-07; "meterse dentro" until then).
      ObjectUse.getIn => '$who pueden estar dentro.',
      // "can be on it", not "stand" (owner, 2026-12-12, the gameplay audit A-06).
      ObjectUse.standOn => '$who pueden estar encima.',
      ObjectUse.nobody => 'Allí no había nadie.',
      // A kind a cat is in says so here too: a cardboard box the case lets
      // cats climb is still "en la caja de cartón" in the statements (owner's
      // GEN-070 words, "A cat can be in it."; exploratory play, 2026-12-07).
      // Agent draft (TODO 142).
      ObjectUse.catsOnTop =>
        esInKinds.contains(object)
            ? 'Los gatos pueden estar en '
                  '${esObjects[object] == null ? 'este objeto' : _ello(esObjects[object]!)}.'
            : 'Los gatos pueden sentarse encima.',
      // "sentarse", the English "sit"; "en él" for the kinds a cat is in, as
      // the statements say "en el manzano" ([esInKinds]; ChatGPT review +
      // agent, 2026-12-07; "ponerse encima" for every kind until then).
      ObjectUse.catsOn =>
        esInKinds.contains(object)
            ? 'Los gatos pueden estar en '
                  '${esObjects[object] == null ? 'este objeto' : _ello(esObjects[object]!)}.'
            : 'Los gatos pueden sentarse encima.',
      ObjectUse.noCat => 'Ningún gato puede estar aquí.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => 'Los gatos no entran: tiene agua.',
      ObjectUse.reindeerFrosty => 'Los renos y Frosty no pueden estar aquí.',
    };
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073; TODO 142).
  @override
  String catsClimbRule() =>
      'Los gatos también pueden subirse a mesas, estantes y otros muebles.';

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // [people] counts the silent piece too, and it is neither a cat nor
    // a character: those lists say one fewer.
    final n = people - 1;
    final who = switch (mode) {
      Mode.detective => n == 1 ? 'persona' : 'personas',
      Mode.cat => n == 1 ? 'gato' : 'gatos',
      Mode.christmas => n == 1 ? 'personaje' : 'personajes',
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $n $who';
  }

  @override
  String get solvedMark => 'Resuelto';

  @override
  String get menuLabel => 'Menú';
  @override
  String get headsLabel => 'Caras';
  @override
  String get lettersLabel => 'Letras';
  @override
  String get languageLabel => 'Idioma';
  @override
  String get gridNumbersLabel => 'Numerar tablero';
  @override
  String get soundLabel => 'Sonido';
  @override
  String get vibrationLabel => 'Vibración';
  @override
  String get licensesLabel => 'Licencias';

  /// The About card and the licences page (2026-12-05, agent drafts of the
  /// owner's English; APP-UX-023, APP-UX-024).
  @override
  String get aboutLabel => 'Acerca de';
  @override
  String aboutVersion(String version, String build) =>
      'Versión $version (compilación $build)';
  @override
  String get aboutStudio =>
      'Jini Solutions es un pequeño estudio independiente de aplicaciones '
      'en Bucarest, Rumanía.';

  @override
  String get aboutSprites =>
      'Todos los sprites que usa la app están a la venta.';

  @override
  String get exampleLabel => 'Ejemplo:';

  @override
  String quoteExample(String sentence) => '«$sentence»';

  /// Rating, feedback and sharing (2026-12-19, agent drafts read by
  /// nobody fluent; APP-UX-083, APP-UX-084).
  @override
  String get feedbackLabel => 'Valoración y comentarios';
  @override
  String get feedbackAsk =>
      '¿Has encontrado un problema? ¿Tienes una sugerencia o un comentario '
      'para nosotros? Escríbenos un correo a:';
  @override
  String get feedbackInclude => 'Incluir en el correo:';
  @override
  String get feedbackAppVersion => 'Versión de la app';
  @override
  String get feedbackPhoneModel => 'Modelo del teléfono';
  @override
  String get feedbackLanguage => 'Idioma usado';
  @override
  String get feedbackWrite => 'Escribir un correo';
  @override
  String get feedbackSubject => 'Comentarios sobre Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Copiar la dirección';
  @override
  String get feedbackCopied => 'Dirección copiada.';
  @override
  String get feedbackNoEmail =>
      'No se ha abierto ninguna app de correo. Puedes copiar la dirección '
      'de arriba.';
  @override
  String get rateLabel => 'Valorar el juego';
  @override
  String get shareLabel => 'Compartir el juego';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, un juego de lógica con un pequeño misterio '
      'dentro.';
  @override
  // Not the English "shoulders", as French (ChatGPT review, 2026-12-07).
  String get licencesThanks =>
      'Este juego se apoya en software de código abierto. Damos las gracias '
      'a todas las personas que lo crean y lo mantienen.';
  @override
  String get licencesSearchHint => 'Buscar licencias';
  @override
  String get glossarySearchHint => 'Buscar en el glosario';
  @override
  String get licencesTitleTick => 'Título';
  @override
  String get licencesContentTick => 'Contenido';
  @override
  String get licencesCaseTick => 'Distinguir mayúsculas';
  @override
  String get licencesNothing => 'No se ha encontrado nada.';
  @override
  String caseLine(int? number, Tier tier) =>
      number == null ? tierLabel(tier) : 'Caso $number · ${tierLabel(tier)}';

  @override
  String get randomLabel => 'Crear un caso al azar';
  @override
  String get randomMaking => 'Creando un caso…';
  @override
  // A capital after the ellipsis (ChatGPT review, 2026-12-07).
  String get randomMakingLong => 'Creando un caso… Puede tardar unos minutos';
  @override
  String get randomCancel => 'Cancelar';
  @override
  String get randomAnother => 'Crear otro caso';

  @override
  String get noticeBlocked => 'Allí no había nadie.';
  // A tap on a blocked square of a Cats case (owner, 2026-12-05,
  // problem 97: "instead of 'Nobody can stand there' perhaps we should
  // say something like 'No cats are there'"). Agent draft (TODO 142).
  @override
  String get noticeNoCat => 'Ningún gato puede ir ahí.';
  // The water rule of a Cats case (GEN-070), also what a tap on the
  // water says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => 'Los gatos no entran en el agua.';

  /// A boat, a raft or a canoe on the water (owner, 2026-12-09, R16; the
  /// canoe that afternoon). Agent draft. Every part starts with "en" or
  /// "sobre", so the "or" is always "o", never "u".
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'en una barca',
          // "sobre", the game's "on" (ChatGPT, 2026-12-09).
          CatFloat.raft => 'sobre una balsa',
          CatFloat.canoe => 'en una canoa',
        },
    ], 'o');
    return 'Los gatos no entran en el agua, pero pueden sentarse $where.';
  }

  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'agua';
  // The words the float line links to the floats' cards (TODO 313).
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'barca',
    CatFloat.raft => 'balsa',
    CatFloat.canoe => 'canoa',
  };
  @override
  String get noticeMisfit =>
      'Todos están colocados, pero algo no encaja todavía.';
  @override
  String get noticeSolved => 'Este caso está resuelto.';
  @override
  String get noticeNoRandomCase =>
      'No se ha podido crear un caso. Inténtalo de nuevo.';

  @override
  String get hintButton => 'Pista';
  @override
  String get restartButton => 'Empezar de nuevo';
  @override
  String get undoButton => 'Deshacer';
  @override
  String get xModeButton => 'Modo X';
  @override
  String get closeButton => 'Cerrar';
  @override
  String get zoomResetButton => 'Ver todo el tablero';
  @override
  String get moreButton => 'Una declaración más';
  @override
  String get fitsMark => 'Encaja';
  @override
  String get doesNotFitMark => 'No encaja';
  @override
  String get caseSolved => 'Caso resuelto';
  @override
  String get nextCase => 'Siguiente caso';
  @override
  String get nextLesson => 'Siguiente lección';
  @override
  String get backToList => 'Volver a la lista';

  @override
  String get walkStart => 'Empezar el tutorial';
  @override
  String get walkResume => 'Seguir con el tutorial';
  @override
  String get lastLessonLine => 'Esa fue la última lección.';
  @override
  String get backToCases => 'Volver a los casos';
  @override
  String get replayLesson => 'Repetir la lección';
  @override
  String get walkNext => 'Siguiente';
  @override
  String get walkDone => 'Listo';
  @override
  String get walkYourMove => 'Te toca';
  @override
  String get lessonLeaveAsk =>
      '¿Salir de la lección? La empezarás de nuevo desde el principio.';
  @override
  String get lessonLeave => 'Salir';
  @override
  String get lessonStay => 'Quedarme';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Libro';
  @override
  String get bookDoorLine => 'Prueba un caso de los libros impresos.';
  @override
  String get bookPageTitle => 'Casos de los libros';
  @override
  String get bookCodePrompt =>
      'Escribe el código de 6 cifras que aparece en el encabezado del caso '
      'en el libro.';
  @override
  String get bookRecentHeading => 'Casos recientes';
  @override
  String get bookCodeTypo =>
      'Puede que hayas escrito mal el código. Revisa cada cifra.';
  @override
  String get bookCodeUnknown =>
      'El juego no reconoce este código de libro. Revisa el código o '
      'actualiza el juego.';
  @override
  String get bookCodeNotDigit => 'Un código de libro solo tiene cifras.';
  @override
  String get bookCodeMenu => 'Código de libro';
  @override
  String get bookBack => 'Volver';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142).
  @override
  String get bookMarkButton => 'En el libro impreso';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Libro',
    BookFact.title => 'Título',
    BookFact.volume => 'Volumen',
    BookFact.edition => 'Edición',
    BookFact.caseNumber => 'Caso',
    BookFact.appCode => 'Código de la app',
    BookFact.app => 'App',
    BookFact.mode => 'Modo',
    BookFact.difficulty => 'Dificultad',
  };
  @override
  String get bookMoreOnSite => 'Descubre más en nuestra web.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 142).
  @override
  String get bookNotInBook => 'Este caso no está en ningún libro impreso.';
  @override
  String get bookPlayFromBook => 'Jugar un tablero de un libro';
  @override
  String get bookQuitAsk => '¿Salir del caso actual?';
  @override
  String get yesButton => 'Sí';
  @override
  String get noButton => 'No';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filtrar';
  @override
  String get filterLocation => 'Lugar';
  @override
  String get filterSize => 'Tamaño';
  @override
  String get filterBook => 'Libro';
  @override
  String get filterEdition => 'Edición';
  @override
  String get filterDifficulty => 'Dificultad';
  @override
  String get filterClear => 'Borrar';
  @override
  String get filterNoMatch => 'Ningún caso coincide con este filtro.';
  @override
  String get hideGrids => 'Ocultar tableros';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Del libro';
  @override
  String get filterNotFromBook => 'No del libro';
  @override
  String get filterAnyBook => 'Todos';
  @override
  String get recentDoorLabel => 'Recientes';
  @override
  String get recentDoorLine =>
      'Los últimos casos que jugaste, en todos los modos.';
  @override
  String get recentEmpty => 'Aún no has jugado ningún caso.';

  @override
  String get glossaryLabel => 'Glosario';
  @override
  String get objectsHeading => 'Objetos';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String get rulesHeading => 'Reglas del caso';
  @override
  String get statementsHeading => 'Declaraciones';

  /// The card is told which object it is of (2026-12-01), so "it" agrees
  /// with the object's noun: "sobre él", "sobre ella", "sobre ellos". An
  /// object the table does not know is "este objeto".
  @override
  String objectSits(String object, {Mode mode = Mode.detective}) {
    final n = esObjects[object];
    // The cats' card (owner, 2026-12-04, "Approve all"): "en" for the
    // kinds a cat is in ([esInKinds]). Agent draft (TODO 142).
    final who = mode == Mode.cat ? 'Un gato' : 'Alguien';
    // "en" for everyone in the bathtub (owner, 2026-12-07, problem 118;
    // ChatGPT review, 2026-12-07: the card still said "sobre ella"), and
    // for a person in a vehicle (owner, 2026-12-09, R08).
    // "dentro de" for a person in it (ChatGPT, 2026-12-09).
    final on = mode != Mode.cat && vehicleKinds.contains(object)
        ? 'dentro de'
        : esInKinds.contains(object)
        ? (mode == Mode.cat ? 'en' : 'dentro de')
        : 'sobre';
    if (n == null) return '$who puede estar $on este objeto.';
    return '$who puede estar $on ${_ello(n)}.';
  }

  /// "él", "ella", "ellos", "ellas".
  String _ello(EsNoun n) =>
      n.plural ? (n.fem ? 'ellas' : 'ellos') : (n.fem ? 'ella' : 'él');

  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    // One sentence, the size in it (owner, 2026-12-04, problem 76).
    final fills = most != null && most != squares
        ? 'todas sus casillas ($squares o $most)'
        : switch (squares) {
            1 => 'su casilla',
            2 => 'sus dos casillas',
            _ => 'sus $squares casillas',
          };
    final nobody = mode == Mode.cat
        ? 'ahí no puede estar ningún gato'
        : 'ahí no puede estar nadie';
    return '${esObjects[object]?.plural ?? false ? 'Ocupan' : 'Ocupa'} '
        '$fills: $nobody.';
  }

  /// The second sentence names the object ("sobre la alfombra, no junto
  /// a ella"): "ella" alone would be taken for one of the squares.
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
        : '$squares o $most';
    final n = esObjects[object];
    final covers = n != null && n.plural ? 'Ocupan' : 'Ocupa';
    final the = n == null ? 'el objeto' : n.withEl;
    final ofThe = the.startsWith('el ') ? 'del ${the.substring(3)}' : 'de $the';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) {
      return '$covers $many casillas.';
    }
    if (mode == Mode.cat) {
      // The owner's cat wording (2026-12-04, "Approve all"). Agent draft.
      final on = esInKinds.contains(object) ? 'en' : 'sobre';
      final other = squares == 2 && (most == null || most == 2)
          ? 'la otra casilla'
          : 'las otras casillas';
      return '$covers $many casillas. Si un gato está en una de las '
          'casillas, está «$on» $the, no «junto a» $other $ofThe.';
    }
    // The meaning of the owner's English of 2026-12-01: on one of the
    // squares is "on" the object, not "beside" the square next to it; "en"
    // the bathtub (owner, 2026-12-07, problem 118; ChatGPT review,
    // 2026-12-07: «sobre» la bañera until then).
    // Shorter since 2026-12-09 (owner, R41: "Someone on one of its
    // squares is "on" the bed, not "beside" it.").
    final on = esInKinds.contains(object) ? 'en' : 'sobre';
    final it = n == null ? 'él' : _ello(n);
    return '$covers $many casillas. Quien está en una de sus casillas está '
        '«$on» $the, no «junto a» $it.';
  }

  /// "ñ" is a letter of its own, after "n"; an accent does not count.
  @override
  Map<String, String> get sortLetters => const <String, String>{'ñ': 'n~'};

  /// What is the same word in Spanish and in English, on purpose.
  @override
  Set<String> get sameAsEnglish => const <String>{
    // The game's name is English in every language (owner, 2026-12-02).
    'Ruby Detective Sudoku',
    'Tutorial',
    'Normal',
    // Names that are the same word in both languages.
    'Hotel', 'Bar', 'Pub', 'Suite', 'Canal', 'Plaza', 'Chalet',
    'Detectives', 'Ghat', 'piano', 'cactus', 'tractor', 'rickshaw',
  };

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(esLessons, english, lessonId) ?? english;

  @override
  Iterable<String> get lessonSources => esLessons.keys;

  /// The forms of the word for one of those who make statements, by its
  /// gender: `{one}`, `{one:un}`, `{one:el}`, `{one:ese}`, `{one:sig}`,
  /// `{one:unico}`, `{one:otro}` ("otra", "otro": the noun is not said again); a capital first letter in the form
  /// gives one in the word (`{one:Un}`).
  String? _one(String noun, bool fem, String? form) => switch (form) {
    null => noun,
    'un' => '${fem ? 'una' : 'un'} $noun',
    'el' => '${fem ? 'la' : 'el'} $noun',
    'del' => '${fem ? 'de la' : 'del'} $noun',
    'ese' => '${fem ? 'esa' : 'ese'} $noun',
    'sig' => '${fem ? 'la siguiente' : 'el siguiente'} $noun',
    'alsig' => '${fem ? 'a la siguiente' : 'al siguiente'} $noun',
    'unico' => '${fem ? 'la única' : 'el único'} $noun',
    // "ninguna persona", "ningún gato" (lesson 3; ChatGPT review + agent,
    // 2026-12-07: "nadie" spoke of people to the cats).
    'ningun' => '${fem ? 'ninguna' : 'ningún'} $noun',
    'otro' => fem ? 'otra' : 'otro',
    _ => null,
  };

  /// The same for several: `{ones}`, `{ones:los}`, `{ones:algunos}`.
  String? _ones(String noun, bool fem, String? form) => switch (form) {
    null => noun,
    'los' => '${fem ? 'las' : 'los'} $noun',
    'algunos' => '${fem ? 'algunas' : 'algunos'} $noun',
    'dos' => 'dos $noun',
    _ => null,
  };

  /// What a placeholder stands for. The forms Spanish defines:
  ///
  /// - `{V}` "el rubí", `{V:de}` "del rubí" / "del ratón",
  ///   `{V:a}` "al rubí" / "al ratón", `{TheV}` "El rubí";
  /// - `{culprit}` "quien encontró el rubí" (nobody in particular),
  ///   `{culprit:es}` agreeing with the one it is in this lesson ("la gata
  ///   que encontró al ratón");
  /// - `{one}` and `{ones}` with the forms of [_one] and [_ones];
  /// - `{man}`, `{men}`, `{Men}`, `{women}`: "hombre", "hombres",
  ///   "Hombres", "mujeres"; for cats "gato macho", "gatos machos", "gatas"; at
  ///   Christmas "chico", "chicos", "chicas"; `{man:un}`, `{man:otro}`;
  /// - `{solo:A}` "solo" or "sola" and `{unico:B}` "la única persona" /
  ///   "el único personaje" / "el único" / "la única", agreeing with that
  ///   person of the lesson;
  /// - `{sq:D3}` a square.
  ///
  /// A form that begins with a capital gives the same words with a
  /// capital: `{ones:Los}` "Las personas".
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    if (key == 'sq') return lessonSquareWord(c, form);
    if (form != null &&
        form.isNotEmpty &&
        const <String>{'one', 'ones', 'man', 'men', 'women'}.contains(key) &&
        form[0] != form[0].toLowerCase()) {
      final lower = form[0].toLowerCase() + form.substring(1);
      final said = lessonWord(key, lower, c, mode);
      return said == null ? null : capital(said);
    }
    final find = findOf(c, mode);
    final cast = castOf(c, mode);
    // The thing or the animal by its name: "el rubí", "el ratón".
    final v = findWords(find).noun;
    final (one, ones, fem) = switch (cast) {
      EsCast.people => ('persona', 'personas', true),
      EsCast.cats => ('gato', 'gatos', false),
      // Owner, 2026-12-08: characters ("amigo", "amigos" until then).
      EsCast.christmas => ('personaje', 'personajes', false),
    };
    switch (key) {
      case 'V':
        return switch (form) {
          null => v.withEl,
          'de' => v.withDel,
          'a' => '${v.al} ${v.word}',
          _ => null,
        };
      case 'TheV':
        return form == null ? capital(v.withEl) : null;
      case 'culprit':
        if (form != null && form != 'es') return null;
        final solution = c.solution;
        final female =
            form == 'es' &&
            solution != null &&
            c.people[c.answerIn(solution)].gender == Gender.female;
        final found = findWords(find).didIt;
        return switch (cast) {
          // "the one who found the ruby" (owner, 2026-12-07, problems 109
          // and 110; "el ladrón" from 2026-12-02). DRAFT, TODO 142.
          EsCast.cats => '${female ? 'la gata' : 'el gato'} que $found',
          EsCast.people || EsCast.christmas => 'quien $found',
        };
      case 'one':
        return _one(one, fem, form);
      case 'ones':
        return _ones(ones, fem, form);
      case 'Ones':
        return form == null ? capital(ones) : null;
      case 'man':
        return _one(
          switch (cast) {
            EsCast.people => 'hombre',
            // "gato macho", "gatas" (owner, 2026-12-03, D3), as the
            // statements say.
            EsCast.cats => 'gato macho',
            EsCast.christmas => 'chico',
          },
          false,
          form,
        );
      case 'men' || 'Men':
        final men = _ones(
          switch (cast) {
            EsCast.people => 'hombres',
            EsCast.cats => 'gatos machos',
            EsCast.christmas => 'chicos',
          },
          false,
          form,
        );
        return key == 'Men' && men != null ? capital(men) : men;
      case 'women':
        return _ones(
          switch (cast) {
            EsCast.people => 'mujeres',
            EsCast.cats => 'gatas',
            EsCast.christmas => 'chicas',
          },
          true,
          form,
        );
      case 'unico':
        // "la única persona", "el único personaje" for him and her alike;
        // with cats, as their statements say it, "el único" or "la única"
        // by who it is (owner, 2026-12-08: characters; Christmas as the
        // cats until then).
        final who = form == null ? null : lessonPersonOf(c, form);
        if (who == null) return null;
        if (cast == EsCast.people) return 'la única persona';
        if (cast == EsCast.christmas) return 'el único personaje';
        return who.gender == Gender.female ? 'la única' : 'el único';
      case 'solo':
        // "solo" or "sola", agreeing with the person the form names.
        final who = form == null ? null : lessonPersonOf(c, form);
        if (who == null) return null;
        return who.gender == Gender.female ? 'sola' : 'solo';
    }
    final person = lessonPersonOf(c, key);
    return person == null ? null : personForm(person, form);
  }
}
