/// Spanish: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for. The player is addressed as
/// "tú" ("Toca la silla", "Inténtalo de nuevo").
library;

import '../../model.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'es_lessons.dart';
import 'es_names.dart';
import 'es_statements.dart';

mixin EsUi on WordingBase, EsNames, EsCommon {
  /// A working title, and a name: it stays as it is.
  @override
  String get appTitle => 'Detective Sudoku';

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
    Mode.detective => 'Modo detective',
    Mode.cat => 'Modo gatos',
    Mode.christmas => 'Modo Navidad',
  };

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // [people] counts the silent piece too, and it is neither a cat nor
    // a friend: those lists say one fewer.
    final n = mode == Mode.detective ? people : people - 1;
    final who = switch (mode) {
      Mode.detective => n == 1 ? 'persona' : 'personas',
      Mode.cat => n == 1 ? 'gato' : 'gatos',
      Mode.christmas => n == 1 ? 'amigo' : 'amigos',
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
  String get gridNumbersLabel => 'Números del tablero';
  @override
  String get soundLabel => 'Sonido';
  @override
  String get licensesLabel => 'Licencias';

  @override
  String get randomLabel => 'Crear un caso al azar';
  @override
  String get randomMaking => 'Creando un caso…';
  @override
  String get randomMakingLong => 'Creando un caso… puede tardar unos minutos';
  @override
  String get randomCancel => 'Cancelar';
  @override
  String get randomAnother => 'Crear otro caso';

  @override
  String get noticeBlocked => 'Ahí no puede estar nadie.';
  @override
  String get noticeMisfit =>
      'Todos están colocados, pero algo no encaja todavía.';
  @override
  String get noticeSolved => 'Este caso está resuelto.';
  @override
  String get noticeNoRandomCase =>
      'No se ha podido crear un caso. Inténtalo de nuevo.';

  /// The noun the piece [person] agrees as: the thing's own noun for a
  /// thing in the silent place ("la cartera"), else the person's gender
  /// (a cat is a cat of its own sex).
  EsNoun _pieceNoun(CaseDef c, int person, Mode mode) {
    final find = findOf(c, mode);
    if (person == c.victim && !find.named) return findWords(find).noun;
    return c.people[person].gender == Gender.female
        ? const EsNoun.f('')
        : const EsNoun.m('');
  }

  /// "Mal colocada.", "Mal colocado.": it agrees with the piece since
  /// 2026-12-01, when the card began to say whose it is (before that:
  /// "Casilla equivocada.").
  @override
  String noticeMisplaced(CaseDef c, int person, Mode mode) {
    final n = _pieceNoun(c, person, mode);
    return 'Mal colocad${n.o}${n.plural ? 's' : ''}.';
  }

  /// "Colócala en otra casilla ...", "Colócalo ...".
  @override
  String noticeFitsButWrong(CaseDef c, int person, Mode mode) {
    final n = _pieceNoun(c, person, mode);
    return 'Colócal${n.o}${n.plural ? 's' : ''} en otra casilla que cumpla '
        'estas condiciones.';
  }

  @override
  String get hintButton => 'Pista';
  @override
  String get restartButton => 'Empezar de nuevo';
  @override
  String get restartAsk => '¿Borrar el tablero?';
  @override
  String get restartClear => 'Borrar';
  @override
  String get restartCancel => 'Cancelar';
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
  String get walkSkip => 'Saltar';
  @override
  String get walkNext => 'Siguiente';
  @override
  String get walkDone => 'Listo';
  @override
  String get walkYourMove => 'Te toca';

  @override
  String get glossaryLabel => 'Glosario';
  @override
  String get objectsHeading => 'Objetos';

  /// The card is told which object it is of (2026-12-01), so "it" agrees
  /// with the object's noun: "sobre él", "sobre ella", "sobre ellos". An
  /// object the table does not know is "este objeto".
  @override
  String objectSits(String object) {
    final n = esObjects[object];
    if (n == null) return 'Alguien puede estar sobre este objeto.';
    return 'Alguien puede estar sobre ${_ello(n)}.';
  }

  /// "él", "ella", "ellos", "ellas".
  String _ello(EsNoun n) =>
      n.plural ? (n.fem ? 'ellas' : 'ellos') : (n.fem ? 'ella' : 'él');

  @override
  String objectBlocks(String object) =>
      '${esObjects[object]?.plural ?? false ? 'Ocupan' : 'Ocupa'} su '
      'casilla: ahí no puede estar nadie.';

  /// The second sentence names the object ("sobre la alfombra, no junto
  /// a ella"): "ella" alone would be taken for one of the squares.
  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
  }) {
    final many = most == null || most == squares
        ? '$squares'
        : '$squares o $most';
    final n = esObjects[object];
    final covers = n != null && n.plural ? 'Ocupan' : 'Ocupa';
    // The meaning of the owner's English of 2026-12-01: on one of the
    // squares is "on" the object, not "beside" the square next to it.
    final the = n == null ? 'el objeto' : n.withEl;
    final ofThe = the.startsWith('el ') ? 'del ${the.substring(3)}' : 'de $the';
    return '$covers $many casillas.'
        '${sit ? ' Si alguien está en una de las casillas, se considera que '
                  'está «sobre» $the, no «junto a» la casilla vecina '
                  '$ofThe.' : ''}';
  }

  /// "ñ" is a letter of its own, after "n"; an accent does not count.
  @override
  Map<String, String> get sortLetters => const <String, String>{'ñ': 'n~'};

  /// What is the same word in Spanish and in English, on purpose.
  @override
  Set<String> get sameAsEnglish => const <String>{
    'Detective Sudoku',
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
  /// - `{V}` "la víctima", `{V:de}` "de la víctima" / "del ratón",
  ///   `{V:a}` "a la víctima" / "al ratón", `{TheV}` "La víctima";
  /// - `{culprit}` "el asesino" (nobody in particular), `{culprit:es}`
  ///   agreeing with the one it is in this lesson ("la asesina");
  /// - `{one}` and `{ones}` with the forms of [_one] and [_ones];
  /// - `{man}`, `{men}`, `{Men}`, `{women}`: "hombre", "hombres",
  ///   "Hombres", "mujeres"; for cats "macho", "machos", "hembras"; at
  ///   Christmas "chico", "chicos", "chicas"; `{man:un}`, `{man:otro}`;
  /// - `{solo:A}` "solo" or "sola" and `{unico:B}` "la única persona" /
  ///   "el único" / "la única", agreeing with that person of the lesson;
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
    // "la víctima" in the detective's story; the thing or the animal by
    // its name in the others.
    final v = find.named && cast == EsCast.people
        ? esFinds['victim']!.noun
        : findWords(find).noun;
    final (one, ones, fem) = switch (cast) {
      EsCast.people => ('persona', 'personas', true),
      EsCast.cats => ('gato', 'gatos', false),
      EsCast.christmas => ('amigo', 'amigos', false),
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
            c.people[c.murdererIn(solution)].gender == Gender.female;
        final found = findWords(find).didIt;
        return switch (cast) {
          EsCast.people => female ? 'la asesina' : 'el asesino',
          EsCast.cats => '${female ? 'la gata' : 'el gato'} que $found',
          EsCast.christmas => 'quien $found',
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
            EsCast.cats => 'macho',
            EsCast.christmas => 'chico',
          },
          false,
          form,
        );
      case 'men' || 'Men':
        final men = _ones(
          switch (cast) {
            EsCast.people => 'hombres',
            EsCast.cats => 'machos',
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
            EsCast.cats => 'hembras',
            EsCast.christmas => 'chicas',
          },
          true,
          form,
        );
      case 'unico':
        // "la única persona"; with cats and at Christmas, as their
        // statements say it, "el único" or "la única" by who it is.
        final who = form == null ? null : lessonPersonOf(c, form);
        if (who == null) return null;
        if (cast == EsCast.people) return 'la única persona';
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
