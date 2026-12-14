/// Spanish: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and the
/// "How to play" sheet of the books.
library;

import '../../atoms.dart';
import '../../clue.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'es_names.dart';
import 'es_statements.dart';

mixin EsStory on WordingBase, EsNames, EsCommon {
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    // The mouse's card is headed "Ratón", as the ruby's is "Rubí"
    // (tutorial audit B1, owner 2026-12-03).
    if (p != c.silent) return personName(c.people[p]);
    return capital(findWords(findOf(c, mode)).noun.word);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "una persona", "un gato", "un personaje": exactly one of those who
  /// make statements.
  String oneOfThem(EsCast cast) => switch (cast) {
    EsCast.people => 'una persona',
    EsCast.cats => 'un gato',
    EsCast.christmas => 'un personaje',
  };

  /// "**El rubí perdido.** En la misma zona hay exactamente una persona."
  /// (English of the owner, 2026-12-07, problems 109 and 110; "El rubí
  /// robado" from 2026-12-02. DRAFT, TODO 142.)
  @override
  String silentLine(CaseDef c, Mode mode) {
    final f = findWords(findOf(c, mode));
    // "El cascabel perdido del collar", not "... del collar perdido",
    // which reads as a lost collar (review, 2026-12-04).
    final w = f.noun.word;
    final cut = w.indexOf(' del ');
    final named = w.startsWith('cascabel ') && cut > 0
        ? '${w.substring(0, cut)} ${f.what}${w.substring(cut)}'
        : '$w ${f.what}';
    return '**${capital(f.noun.el)} $named.** '
        // "En la misma zona hay ..." (ChatGPT and Gemini, 2026-12-07: "está en
        // su zona" could read as the finder's own area).
        "En la misma ${term('area', 'zona')} hay exactamente "
        '${oneOfThem(castOf(c, mode))}.';
  }

  /// "**Cora** era la única gata en el **Vestíbulo** con el ratón. Cora
  /// lo encontró." / "**Anna** era la única persona en la **Biblioteca**
  /// con el rubí. Anna lo encontró." (tutorial audit B1, owner
  /// 2026-12-03: the area before the find, and "it" at the end; until
  /// then "con Vera en el Vestíbulo. Cora encontró al ratón". DRAFT, TODO
  /// 142.)
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    // "**Dana** encontró al gatito sobre la cama en el **Dormitorio**."
    // (GEN-075; agent draft of the owner's English of 2026-12-05, TODO
    // 142). Until that day "De todos los gatos, solo **Anna** estaba ...".
    final taker = personName(c.people[c.answerIn(pos)]);
    final at = c.cells[pos[c.silent]];
    final f = findWords(findOf(c, mode));
    final n = f.noun;
    final what = '${f.animal ? n.al : n.el} ${n.word}';
    // The object first, where the thing lay: "encontró el rubí sobre la
    // silla en la Cocina" (owner, 2026-12-06 (review walkthrough); until
    // then "en la Cocina, sobre la silla"; "se llevó el rubí de la silla"
    // until 2026-12-07, problems 109 and 110).
    var on = '';
    if (at.kind >= 0) {
      final o = objectOf(c, at.kind);
      final inside =
          esInKinds.contains(c.kinds[at.kind].name) ||
          insideVehicle(c, at.kind, mode);
      // "sobre una trampilla" when the board has two (GEN-074; owner,
      // 2026-12-13, input/solved_a_hatch.png: as the statements say it).
      final art = onlyOne(c, at.kind) ? o.el : o.un;
      on = '${inside ? 'en' : 'sobre'} $art ${o.word} ';
    }
    return '**$taker** ${f.did} $what $on${inArea(c, at.area)}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    // "persona", not "sospechoso"; "Nunca dos ..."; the find "no tiene una
    // declaración propia" (owner, 2026-12-06 (review walkthrough)).
    final (who, whos, last) = switch (mode) {
      // The owner's English of 2026-12-07 (problems 109 and 110; "Lo que
      // se robó ... es el ladrón: se lo llevó." from 2026-12-02). DRAFT,
      // TODO 142.
      Mode.detective => (
        'persona',
        'personas',
        '**Lo que se ha perdido** no tiene una declaración propia: búscalo '
            'en la casilla que sobra. La única persona que está en la misma '
            'zona lo **encontró**.',
      ),
      Mode.cat => (
        'gato',
        'gatos',
        'El **ratón**, o lo que esté escondido o perdido, no tiene una '
            'declaración propia: búscalo en la casilla que sobra. El único '
            'gato que está en la misma zona lo **encontró**.',
      ),
      Mode.christmas => (
        'personaje',
        'personajes',
        '**Lo que se ha perdido** no tiene una declaración propia: búscalo '
            'en la casilla que sobra. El único personaje que está en la misma '
            'zona lo **encontró**.',
      ),
    };
    final read =
        '**Lee.** Cada $who dice dónde estaba. Todas las declaraciones son '
        'verdaderas, salvo que el caso diga que una es falsa.';
    final place =
        '**Coloca.** Pon a cada $who en una casilla. **Nunca dos** $whos en '
        'una misma fila o columna. Un objeto oscuro bloquea su '
        '${mode == Mode.cat ? 'casilla; un gato puede estar sobre uno claro. '
                  'Los gatos no entran en el agua.' : 'casilla; sobre uno claro sí '
                  'se puede estar.'}';
    return <String>[read, place, '**Encuentra.** $last'];
  }
}

mixin EsHints on WordingBase, EsNames, EsCommon, EsStatements, EsStory {
  @override
  String hintStepOf(int number, int of) => 'Paso $number de $of';

  @override
  String get hintLastButton => 'Último paso';

  @override
  String get hintPreviousButton => 'Anterior';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCount(int have, int need) => '$have de $need';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} aún puede estar en estas '
      'casillas.';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      '${piece(c, person, mode, first: true)} no estaba en una fila o columna '
      'ya ocupada.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'Queda una casilla para ${piece(c, person, mode)}.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Solo queda esta casilla para ${piece(c, person, mode)}.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} Esta casilla no encaja con esa '
      'declaración.';

  @override
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  ) {
    final who = piece(c, person, mode);
    final there = piece(c, other, mode, first: true);
    return switch (clash) {
      Clash.row =>
        '$there ya está en esta fila, así que $who no puede estar aquí.',
      Clash.column =>
        '$there ya está en esta columna, así que $who no puede estar aquí.',
      Clash.touch =>
        '$there está en una casilla contigua a esta, y '
            '${_lower(noTouching(castOf(c, mode)))}.',
    };
  }

  String _lower(String s) => s[0].toLowerCase() + s.substring(1);

  /// "Casilla equivocada: esta casilla no está en la fila 3." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason; the
  /// square as the subject, in the present, since 2026-12-03, tutorial
  /// audit B6: "allí no estaba en la fila 3" was muddled.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Casilla equivocada';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          // The count of sides denied (2026-12-07, open rows).
          if (notExactSides(said.test, denied: true) case (
            final int k,
            final int n,
          )) {
            return stripLinks(
              '$head: en esta casilla, ${notExactly(c, k, n, now: true)}.',
            );
          }
          final seen = _seeing(c, said.test, true);
          if (seen != null) return '$head: desde aquí ${stripLinks(seen)}.';
          final not = stripLinks(
            phrase(c, said.test, neg: true, now: true, mode: mode),
          );
          return '$head: esta casilla $not.';
        }
        // A statement about others too ("sola", "la única", "debajo de
        // Bea") has no plain opposite: whose statement it breaks
        // (2026-12-02, TODO 186).
        final what = why.said;
        if (what is Rel) {
          return '$head: eso contradice su declaración sobre '
              '${piece(c, what.other, mode)}.';
        }
        return '$head: eso contradice su declaración.';
      case WrongReason.clash:
        final both =
            '${piece(c, person, mode)} y ${piece(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both están en la fila $n.',
          Clash.column => '$head: $both están en la columna $n.',
          Clash.touch => '$head: $both están en casillas contiguas.',
        };
      case WrongReason.walk:
    }
    // Just the head since the owner's ruling of 2026-12-08 (input/3): the
    // lightbulb beside the checklist adds a statement and does not show
    // why; "Wrong square: the hint shows why." earlier that day.
    return '$head.';
  }

  @override
  String hintRuledOut(CaseDef c, int person, Mode mode) =>
      'Esta casilla no encaja: otras declaraciones la descartan.';

  /// "Ya solo **Frosty** puede estar sobre un **tronco**." (R12 a,
  /// owner, 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[
      for (final q in people) piece(c, q, mode),
    ], 'y');
    final was = phrase(c, OnKind(kind), mode: mode);
    final on = was.substring(was.indexOf(' ') + 1);
    return 'Ya solo $who ${people.length == 1 ? 'puede' : 'pueden'} estar '
        '$on.';
  }

  /// "La casilla **columna 6, fila 2** está junto a ..., así que **Anna**
  /// no puede estar ahí." (GEN-068, 2026-12-04; agent draft.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    // The count of sides denied (2026-12-07, open rows).
    if (notExactSides(test, denied: !holds) case (final int k, final int n)) {
      return 'En la casilla **${square(c, cell)}**, '
          '${notExactly(c, k, n, now: true)}, así que '
          '${piece(c, person, mode)} no puede estar ahí.';
    }
    final seen = _seeing(c, test, !holds);
    if (seen != null) {
      return 'Desde la casilla **${square(c, cell)}** $seen, así que '
          '${piece(c, person, mode)} no puede estar ahí.';
    }
    final what = phrase(c, test, neg: !holds, now: true, mode: mode);
    return 'La casilla **${square(c, cell)}** $what, así que '
        '${piece(c, person, mode)} no puede estar ahí.';
  }

  /// "se puede [[see|ver]] una **mesa**", "**no** se puede ver ninguna
  /// **mesa**": what a square sees, said from it (review, 2026-12-04: "tiene
  /// vista a" read oddly). Null for a test that is not about seeing.
  String? _seeing(CaseDef c, CellTest test, bool neg) {
    var t = test;
    var no = neg;
    while (t is Not) {
      no = !no;
      t = t.inner;
    }
    if (t is! Sees) return null;
    return '${no ? '**no** ' : ''}se puede **${term('see', 'ver')}** '
        '${aObject(c, t.kind, denied: no, bare: true)}';
  }

  /// "La casilla **columna 5, fila 2** tiene ...: estar **encima** no es
  /// estar **junto a** él." (GEN-068, 2026-12-04; agent draft.)
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      'Las casillas ${inArea(c, area)} son de otra zona, así que no cuentan '
      'como **junto a**.';

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) =>
      !several && onlyOne(c, kind)
      // "en su zona" where the statement says "la alfombra" (owner,
      // 2026-12-14: "in its area"; an agent draft).
      ? ', en su ${term('samearea', 'zona')}'
      : ', ${term('samearea', 'en la misma zona')}';

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    // "tiene la **silla**" when the case has one, "tiene una **silla**"
    // when it has more (owner, 2026-12-13: the hints as the statements;
    // the definite article everywhere from 2026-12-06, ChatGPT + Gemini).
    final n = objectOf(c, kind);
    final what = 'tiene ${onlyOne(c, kind) ? n.el : n.un} **${n.word}**';
    // "estar sobre ella no es estar junto a ella": the pronoun agrees
    // with the object (review, 2026-12-04).
    final it = n.plural ? (n.fem ? 'ellas' : 'ellos') : (n.fem ? 'ella' : 'él');
    final on =
        (esInKinds.contains(c.kinds[kind].name) || insideVehicle(c, kind, mode))
        ? 'en'
        : 'sobre';
    return 'La casilla **${square(c, cell)}** $what: estar **$on** $it no '
        'es estar **junto a** $it.';
  }

  /// "Quita a **Cora** de esta casilla y colócala en otra."; a thing has
  /// no "a" and the pronoun of its noun: "Quita el **collar** ... y
  /// colócalo en otra."; the mouse "Quita al **ratón** ... y colócalo".
  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    final noun = findWords(findOf(c, mode)).noun;
    final fem = who.isSilent ? noun.fem : who.gender == Gender.female;
    return 'Quita ${piece(c, person, mode, a: true)} de esta casilla y '
        'colóca${fem ? 'la' : 'lo'} en otra.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "La zona del rubí", not "esa zona": said also when the area is
      // not yet one the grid can light (2026-12-02, TODO 186). The mouse
      // the same since 2026-12-03: "Solo un gato encontró al ratón, así
      // que en la zona del ratón están el ratón y exactamente un gato."
      final f = findWords(find);
      final (one, counted) = switch (castOf(c, mode)) {
        EsCast.people => ('Solo una persona', '**una** persona'),
        EsCast.cats => ('Solo un gato', '**un** gato'),
        EsCast.christmas => ('Solo un personaje', '**un** personaje'),
      };
      // Owner, 2026-12-08 (ChatGPT): the find named once; "así que en la
      // zona de la estrella están la estrella y exactamente un personaje"
      // until then.
      return '$one ${f.didIt}, así que hay exactamente $counted en la misma '
          "${term('area', 'zona')} que ${f.noun.withEl}.";
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    // The rule as the case says it (owner, 2026-12-08, the en-US book
    // review; "Nadie estaba en una casilla contigua a la de otro." until
    // then).
    if (index == noTouchRule) return noTouchLine(c, mode);
    final what = c.clues[index];
    // The statement keeps its links, as in English (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      final whose = speaker == null
          ? 'de alguien'
          : piece(c, speaker, mode, de: true);
      return 'La declaración falsa es la $whose: ${quoted(text)}';
    }
    // "Declaración general:", the glossary's and lesson 9's name (ChatGPT
    // + Gemini review, 2026-12-06); "Sobre todos:" until then, which read
    // as unfinished and used "sobre", the word for "on". The statement in
    // «» after the colon (ChatGPT + Gemini (second opinion), 2026-12-06).
    return speaker == null
        ? 'Declaración general: ${quoted(text)}'
        : '${piece(c, speaker, mode, first: true)} dijo: ${quoted(text)}';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? 'alguien' : piece(c, p, mode);
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "tiene que estar", the English "must be on" (owner, 2026-12-08).
        return '${piece(c, s.person!, mode, first: true)} tiene que estar en la '
            '**${square(c, s.placed!)}**, así que la '
            '**fila ${cell.row + 1}** y la **columna ${cell.col + 1}** '
            '${two ? 'de ese tablero ' : ''}están ocupadas.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' del tablero «${gridName(c, grid)}»' : '';
        final line = isRow
            ? '**fila ${index + 1}**'
            : '**columna ${index + 1}**';
        return 'En la $line$where tiene que haber alguien, y ya solo '
            '${named(s.person)} puede estar ahí.';
      case Technique.oneFreeSquare:
        // Agent draft (2026-12-02), not read by a native speaker.
        final (grid, isRow, index) = s.line!;
        final where = two ? ' del tablero «${gridName(c, grid)}»' : '';
        final cell = c.cells[s.square!];
        final line = isRow
            ? '**fila ${index + 1}**'
            : '**columna ${index + 1}**';
        final across = isRow
            ? '**columna ${cell.col + 1}**'
            : '**fila ${cell.row + 1}**';
        return 'En la $line$where solo queda una casilla libre, así que '
            'alguien está en la **${square(c, s.square!)}**, y nadie más '
            'puede estar en la $across${two ? ' de ese tablero' : ''}.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' del tablero «${gridName(c, grid)}»' : '';
          final what = isRow ? 'fila' : 'columna';
          return 'Todas las casillas que quedan para ${named(s.person)} '
              'están en la **$what ${index + 1}**$where, así que nadie más '
              'puede estar en esa $what.';
        }
        // The English of 2026-12-08 (owner, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with ... and with .... So
        // nobody else can be on those squares." Until then "Todas las
        // casillas que quedan para **Anna** están en la misma fila o
        // columna que las casillas ...". Agent draft (TODO 142).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'con la casilla **${square(c, x)}**',
        ], 'y');
        final p = s.person;
        final many =
            p != null &&
            p == c.silent &&
            findWords(findOf(c, mode)).noun.plural;
        final lead = many
            ? 'Estén donde estén ${named(p)}, comparten'
            : 'Esté donde esté ${named(p)}, comparte';
        return '$lead una fila o una columna $list. Así que nadie más puede '
            'estar ${out.length == 1 ? 'ahí' : 'en esas casillas'}.';
      case Technique.subset:
        // The group named and its lines listed (2026-12-02, TODO 186).
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group)
              piece(c, q, mode, first: q == s.group.first),
          ], 'y');
          // "la **fila 4**", "las **filas 4, 5 y 6**".
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = rows ? 'fila' : 'columna';
            return n.length == 1
                ? 'la **$word ${n.first}**'
                : 'las **${word}s ${joined(n, 'y')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two
              ? ' del tablero «${gridName(c, s.lines.first.$1)}»'
              : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' y ');
          // The simpler sentence (owner ruling 2026-12-02).
          return '$who ocupan $lines$where, así que nadie más puede estar '
              'ahí.';
        }
        final (some, many) = switch (castOf(c, mode)) {
          EsCast.people => ('varias', 'personas'),
          EsCast.cats => ('varios', 'gatos'),
          EsCast.christmas => ('varios', 'personajes'),
        };
        // The review's sentence (2026-12-04).
        return 'Si $some $many solo pueden estar en tantas filas o '
            'columnas como $many hay en ese grupo, nadie más puede ocupar '
            'esas filas o columnas.';
      case Technique.whatIf:
        // The square tried and what goes wrong there (2026-12-02, TODO 186).
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = piece(c, s.person!, mode);
          return 'Si $who estuviera en la **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, así que $who no puede estar ahí.';
        }
        // The placement is impossible, not the square (ChatGPT + Gemini
        // (second opinion), 2026-12-06; "Una de las casillas de **Ben** no
        // es posible, así que queda descartada." until then).
        final who = s.person == null
            ? 'Alguien'
            : piece(c, s.person!, mode, first: true);
        return '$who no puede estar en una de las casillas que le quedaban, '
            'así que esa casilla queda descartada.';
      case Technique.liarSplit:
        return 'Exactamente una declaración es falsa: prueba con cada una '
            'como si fuera la mentira.';
    }
  }

  /// What goes wrong at a dead end: "**Ben** se quedaría sin casilla".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return '${piece(c, dead.person!, mode)} se quedaría sin casilla';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? ' del tablero «${gridName(c, grid)}»' : '';
        return 'nadie podría estar en la '
            '**${isRow ? 'fila' : 'columna'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'y');
        return '$who no tendrían filas o columnas suficientes para todos';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'lo que dice la tarjeta '
              '${piece(c, c.silent, mode, de: true)} no podría ser cierto';
        }
        if (i == noTouchRule) return 'habría dos en casillas contiguas';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'la declaración no podría ser cierta'
            : 'lo que dijo ${piece(c, speaker, mode)} no podría ser cierto';
    }
  }
}
