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
import '../words.dart';
import 'es_names.dart';
import 'es_statements.dart';

mixin EsStory on WordingBase, EsNames, EsCommon {
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    final find = findOf(c, mode);
    if (p != c.victim || find.named) return personName(c.people[p]);
    return capital(findWords(find).noun.word);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "una persona", "un gato", "un amigo": exactly one of those who
  /// make statements.
  String oneOfThem(EsCast cast) => switch (cast) {
    EsCast.people => 'una persona',
    EsCast.cats => 'un gato',
    EsCast.christmas => 'un amigo',
  };

  @override
  String victimLine(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '**La víctima.** Estaba a solas con el asesino.';
    }
    final f = findWords(find);
    return '**${capital(f.noun.el)} ${f.noun.word} ${f.what}.** '
        'Exactamente ${oneOfThem(castOf(c, mode))} está en su '
        "${term('area', 'zona')}.";
  }

  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final who = c.people[c.murdererIn(pos)];
    final culprit = personName(who);
    final victim = personName(c.people[c.victim]);
    final where = inArea(c, c.cells[pos[c.victim]].area);
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '**$culprit** estaba a solas con $victim $where. $culprit es '
          '${who.gender == Gender.female ? 'la asesina' : 'el asesino'}.';
    }
    final f = findWords(find);
    final with_ = find.named ? victim : f.noun.withEl;
    return '**$culprit** estaba a solas con $with_ $where. '
        '$culprit ${f.didIt}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (who, last) = switch (mode) {
      Mode.detective => (
        'sospechoso',
        'No se dice nada de la **víctima**, ni de lo que se robó o se '
            'escondió: está en la casilla que queda. La única persona que '
            'está en la misma zona que la víctima es **el asesino**; quien '
            'está con un objeto **se lo llevó** o **lo escondió**.',
      ),
      Mode.cat => (
        'gato',
        'No se dice nada del **ratón**, ni de lo que esté escondido o '
            'perdido: está en la casilla que queda. El único gato que está '
            'en la misma zona lo **encontró**.',
      ),
      Mode.christmas => (
        'amigo',
        'No se dice nada de lo que se ha **perdido**: está en la casilla '
            'que queda. El único amigo que está en la misma zona lo '
            '**encontró**.',
      ),
    };
    final read =
        '**Lee.** Cada $who dice dónde estaba. Todas las declaraciones son '
        'verdaderas, salvo que el caso diga que una es falsa.';
    final place =
        '**Coloca.** Pon a cada $who en una casilla. Hay **uno** en cada '
        'fila y en cada columna, nunca dos. Un objeto oscuro bloquea su '
        'casilla; sobre uno claro sí se puede estar.';
    return <String>[read, place, '**Encuentra.** $last'];
  }
}

mixin EsHints on WordingBase, EsNames, EsCommon, EsStory {
  @override
  String hintStepOf(int number, int of) => 'Paso $number de $of';

  @override
  String get hintLastButton => 'Último paso';

  @override
  String get hintPreviousButton => 'Anterior';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      'No puede estar en una fila o columna ya ocupada.';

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
        '$there está en una casilla vecina a esta, y '
            '${_lower(noTouching(castOf(c, mode)))}.',
    };
  }

  String _lower(String s) => s[0].toLowerCase() + s.substring(1);

  /// "Casilla equivocada: allí no estaba junto a una **valla**." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Casilla equivocada';
    switch (why.reason) {
      case WrongReason.statement:
        final said = denied(c, why.said!, mode);
        if (said != null) return '$head: allí $said.';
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
          Clash.touch => '$head: $both se tocan.',
        };
      case WrongReason.walk:
    }
    return '$head.';
  }

  @override
  String hintNotAmong(CaseDef c, int person, Mode mode) =>
      'Así que esta casilla no es una de las que quedan para '
      '${piece(c, person, mode)}.';

  /// "Quita a **Cora** de esta casilla y colócala en otra."; a thing has
  /// no "a" and the pronoun of its noun: "Quita el **collar** ... y
  /// colócalo en otra."
  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    final find = findOf(c, mode);
    final thing = who.isVictim && !find.named;
    final fem = thing ? findWords(find).noun.fem : who.gender == Gender.female;
    return 'Quita ${piece(c, person, mode, a: true)} de esta casilla y '
        'colóca${fem ? 'la' : 'lo'} en otra.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == victimRule) {
      final find = findOf(c, mode);
      // "La zona de la víctima", not "esa zona": said also when the area
      // is not yet one the grid can light (2026-12-02, TODO 186).
      if (find.key == 'victim') {
        return 'La víctima estaba a solas con el asesino, así que en la '
            "${term('area', 'zona')} de la víctima hay exactamente **dos** "
            'personas.';
      }
      final f = findWords(find);
      final zone = "la ${term('area', 'zona')} ${f.noun.withDel}";
      if (find.named) {
        return 'Un gato ${f.didIt}, así que en $zone hay exactamente '
            '**dos**.';
      }
      final (one, counted) = switch (castOf(c, mode)) {
        EsCast.people => ('Solo una persona', '**una** persona'),
        EsCast.cats => ('Solo un gato', '**un** gato'),
        EsCast.christmas => ('Solo un amigo', '**un** amigo'),
      };
      return '$one ${f.didIt}, así que en $zone están ${f.noun.withEl} '
          'y exactamente $counted.';
    }
    if (index == noTouchRule) return '${noTouching(castOf(c, mode))}.';
    final what = c.clues[index];
    // The statement keeps its links, as in English (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      final whose = speaker == null
          ? 'de alguien'
          : piece(c, speaker, mode, de: true);
      return 'La declaración falsa es la $whose: $text';
    }
    return speaker == null
        ? 'Sobre todos: $text'
        : '${piece(c, speaker, mode, first: true)} dijo: $text';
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
        return '${piece(c, s.person!, mode, first: true)} está en la '
            '**${square(c, s.placed!)}**, así que la '
            '**fila ${cell.row + 1}** y la **columna ${cell.col + 1}** '
            '${two ? 'de ese tablero ' : ''}están ocupadas.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' del tablero ${gridName(c, grid)}' : '';
        final line = isRow
            ? '**fila ${index + 1}**'
            : '**columna ${index + 1}**';
        return 'En la $line$where tiene que haber alguien, y ya solo '
            '${named(s.person)} puede estar ahí.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' del tablero ${gridName(c, grid)}' : '';
          final what = isRow ? 'fila' : 'columna';
          return 'Todas las casillas que quedan para ${named(s.person)} '
              'están en la **$what ${index + 1}**$where, así que nadie más '
              'puede estar en esa $what.';
        }
        final out = s.squaresOut;
        final list = out.map((int x) => '**${square(c, x)}**').join(' y ');
        return 'Todas las casillas que quedan para ${named(s.person)} '
            'están en la misma fila o columna que '
            '${out.length == 1 ? 'la casilla' : 'las casillas'} $list, así '
            'que nadie más puede estar '
            '${out.length == 1 ? 'ahí' : 'en esas casillas'}.';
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
              ? ' del tablero ${gridName(c, s.lines.first.$1)}'
              : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' y ');
          // The simpler sentence (owner ruling 2026-12-02).
          return '$who ocupan $lines$where, así que nadie más puede estar '
              'ahí.';
        }
        return 'Algunos solo pueden estar en tantas filas o columnas como '
            'son ellos, así que nadie más puede estar en esas líneas.';
      case Technique.whatIf:
        // The square tried and what goes wrong there (2026-12-02, TODO 186).
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = piece(c, s.person!, mode);
          return 'Si $who estuviera en la **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, así que $who no puede estar ahí.';
        }
        final whose = s.person == null
            ? 'de alguien'
            : piece(c, s.person!, mode, de: true);
        return 'Una de las casillas $whose no es posible, así que queda '
            'descartada.';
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
        final where = two ? ' del tablero ${gridName(c, grid)}' : '';
        return 'nadie podría estar en la '
            '**${isRow ? 'fila' : 'columna'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) piece(c, q, mode),
        ], 'y');
        return '$who no tendrían filas o columnas suficientes para todos';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == victimRule) {
          return 'lo que dice la tarjeta '
              '${piece(c, c.victim, mode, de: true)} no podría ser cierto';
        }
        if (i == noTouchRule) return 'habría dos en casillas vecinas';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'la declaración no podría ser cierta'
            : 'lo que dijo ${piece(c, speaker, mode)} no podría ser cierto';
    }
  }
}
