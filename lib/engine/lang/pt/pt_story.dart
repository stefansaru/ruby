/// Portuguese: the lines of a case that are not statements (the card of
/// the silent piece, the solved line, the name on a card), the hints, and
/// the "How to play" sheet of the books. Brazil is written here; Portugal
/// overrides what it says differently (pt_pt.dart).
library;

import '../../atoms.dart';
import '../../clue.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'pt_names.dart';
import 'pt_statements.dart';

/// What happened to each cat find, as the stem of a participle:
/// "escondid" gives "escondida" for a feminine noun and "escondido" for a
/// masculine one. What is not here is lost, "perdid": every detective find
/// since 2026-12-07 (owner, problems 109 and 110; stolen, "roubad", from
/// 2026-12-02, GEN-059) and what is lost at Christmas. Agent draft, not
/// read by a native speaker (TODO 142).
const Map<String, String> _what = <String, String>{
  'mouse': 'escondid',
  'kitten': 'perdid',
  'fish': 'escondid',
  'wool': 'perdid',
  'toy_bird': 'escondid',
  'collar_bell': 'perdid',
  'feather_toy': 'escondid',
  'treat_bag': 'escondid',
  'sardine_tin': 'escondid',
  'sock': 'perdid',
};

mixin PtStory on WordingBase, PtNames, PtCommon {
  /// "achou" in Brazil, "encontrou" in Portugal.
  String get achou => 'achou';

  /// "Cora o achou." in Brazil; Portugal puts the pronoun after the verb,
  /// "A Cora encontrou-o." ([who] has done [verb] to [it], "o" or "a").
  String fezIsso(String who, String verb, String it) => '$who $it $verb';

  /// "escondido", "perdida": what happened to [find], agreed
  /// with its noun.
  String findWhat(Find find) {
    final n = findNoun(find);
    return '${_what[find.key] ?? 'perdid'}${isFem(n) ? 'a' : 'o'}'
        '${isPlural(n) ? 's' : ''}';
  }

  /// "achou": what the one who shares its area did with [find], in every
  /// mode since 2026-12-07 (the detective "pegou" until then).
  String findDid(Find find) => achou;

  /// "está", "estão": the verb of [find] as a subject.
  String esta(Find find) => isPlural(findNoun(find)) ? 'estão' : 'está';

  /// "uma" and "pessoa", "um" and "gato", "um" and "personagem"
  /// (Christmas; "uma personagem" in Portugal, [personagemFem]; owner,
  /// 2026-12-08: characters, "amigo" until then): one of those who make
  /// statements.
  (String, String) umDeles(CaseDef c, Mode mode) => c.lost != null
      ? (personagemFem ? 'uma' : 'um', 'personagem')
      : (gatos(c, mode) ? ('um', 'gato') : ('uma', 'pessoa'));

  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    // The mouse's card is headed "Ratinho", as the ruby's is "Rubi"
    // (tutorial audit B1, owner 2026-12-03).
    if (p != c.silent) return personName(c.people[p]);
    return capital(findNoun(findOf(c, mode)).$1);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  /// "**O rubi perdido.** Exatamente uma pessoa estava na mesma área que o rubi."
  /// (2026-12-07, after the owner's English, problems 109 and 110; "O rubi
  /// roubado" from 2026-12-02; agent draft, TODO 142).
  /// "estava" as every card says it, not "está" (tutorial audit pt-BR,
  /// 2026-12-03).
  @override
  String silentLine(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final (String um, String quem) = umDeles(c, mode);
    return '**${capital(aCoisa(find))} ${findWhat(find)}.** '
        // "... que o rubi" (ChatGPT, Gemini and the agent, 2026-12-07: "na
        // mesma área" alone did not say which; the same frame for Portugal).
        "Exatamente $um $quem estava na mesma ${term('area', 'área')} que ${aCoisa(find)}.";
  }

  /// "**Dana** achou o gatinho na cama no **Quarto**.", "**Ben** achou o
  /// rubi no tapete na **Sala**." ("pegou o rubi do tapete" until
  /// 2026-12-07): who, the find, the object on the find's
  /// square when there is one, and its area (GEN-075; agent draft of the
  /// owner's English of 2026-12-05, TODO 142). A cat on a vehicle is "em
  /// cima do carro" (GEN-078). Until that day "**Cora** era a única gata na
  /// **Sala** com o ratinho. Cora o achou." (tutorial audit B1).
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final who = c.answerIn(pos);
    final taker = quem(c, who, mode, first: true);
    final at = c.cells[pos[c.silent]];
    final find = findOf(c, mode);
    // The object first, where the thing lay: "achou o rubi na cadeira na
    // Cozinha" (owner, 2026-12-06 (review walkthrough); until then "na
    // Cozinha, na cadeira"; "pegou o rubi da cadeira" until 2026-12-07,
    // problems 109 and 110).
    var on = '';
    if (at.kind >= 0) {
      final n = objectNoun(c, at.kind);
      final onTop = isVehicle(c, at.kind) && !insideVehicle(c, at.kind, mode);
      // "em uma escotilha" (Portugal "numa") when the board has two
      // (GEN-074; owner, 2026-12-13, input/solved_a_hatch.png: as the
      // statements say it).
      final one = onlyOne(c, at.kind);
      final de = one ? contrair('de', artigo(n)) : 'de ${um(n)}';
      on = onTop
          ? 'em cima $de ${n.$1} '
          : '${one ? contrair('em', artigo(n)) : emUm(n)} ${n.$1} ';
    }
    return '$taker ${findDid(find)} ${aCoisa(find)} '
        '$on${emArea(c, at.area)}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    // "pessoa", not "suspeito"; "Nunca duas ..."; the find "não tem uma
    // afirmação própria" (owner, 2026-12-06 (review walkthrough)).
    final (who, never, find) = switch (mode) {
      // "**Nunca duas** pessoas" and "**O que está perdido**", bold as
      // English's (ChatGPT review, 2026-12-07).
      Mode.detective => (
        'pessoa',
        '**Nunca duas** pessoas',
        // After the owner's English of 2026-12-07 (problems 109 and 110;
        // "O que foi roubado ... é o ladrão" from 2026-12-02). Agent draft.
        '**Descubra.** **O que está perdido** não tem uma afirmação própria: '
            'procure-o no quadrado que sobrar. A única pessoa na mesma área '
            'foi quem o **achou**.',
      ),
      Mode.cat => (
        'gato',
        '**Nunca dois** gatos',
        '**Descubra.** O **ratinho**, ou o que mais estiver escondido ou '
            'perdido, não tem uma afirmação própria: procure-o no quadrado '
            'que sobrar. O único gato na mesma área foi quem o **achou**.',
      ),
      Mode.christmas => (
        'personagem',
        '**Nunca dois** personagens',
        '**Descubra.** O que está **perdido** não tem uma afirmação própria: '
            'procure-o no quadrado que sobrar. O único personagem na mesma área '
            'foi quem o **achou**.',
      ),
    };
    final read =
        '**Leia.** Cada $who diz onde estava. Toda afirmação é verdadeira, a '
        'não ser que o caso diga que uma é falsa.';
    final place =
        '**Coloque.** Ponha cada $who em um quadrado. $never na mesma '
        'linha ou na mesma coluna. Um objeto escuro bloqueia o '
        '${mode == Mode.cat ? 'quadrado; um gato pode ficar em um objeto '
                  'claro. Os gatos não entram na água.' : 'quadrado; em um objeto '
                  'claro dá para ficar.'}';
    return <String>[read, place, find];
  }
}

mixin PtHints on WordingBase, PtNames, PtCommon, PtStatements, PtStory {
  static const N _linha = ('linha', 'f');
  static const N _quadrado = ('quadrado', 'm');

  /// "precisa ter" in Brazil, "tem de ter" in Portugal.
  String get precisaTer => 'precisa ter';

  /// "This square does not fit that statement."
  String get naoCombina => 'Este quadrado não combina com essa afirmação.';

  /// "try each one as the lie", to the player: one at a time, the others
  /// true (ChatGPT review, 2026-12-07; "como se fosse a mentira" until
  /// then).
  String get testeCadaUma =>
      'teste uma de cada vez, como se só ela fosse falsa';

  @override
  String hintStepOf(int number, int of) => 'Etapa $number de $of';

  @override
  String get hintLastButton => 'Última etapa';

  @override
  String get hintPreviousButton => 'Anterior';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. Brazil and Portugal alike.
  @override
  String hintCount(int have, int need) => '$have de $need';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. Brazil and Portugal alike ([quem] gives Portugal its "a
  // Cora").
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      '${quem(c, person, mode, first: true)} ainda pode estar nestes '
      'quadrados.';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      '${quem(c, person, mode, first: true)} não estava ${emUm(_linha)} linha '
      'ou coluna já ocupada.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'Sobra um quadrado ${quem(c, person, mode, prep: 'para')}.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Só sobra este quadrado ${quem(c, person, mode, prep: 'para')}.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} $naoCombina';

  @override
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  ) {
    final who = quem(c, person, mode);
    final there = quem(c, other, mode, first: true);
    final rule = semVizinhos(c, mode);
    return switch (clash) {
      Clash.row =>
        '$there já está nesta linha, por isso $who não pode ficar aqui.',
      Clash.column =>
        '$there já está nesta coluna, por isso $who não pode ficar aqui.',
      Clash.touch =>
        '$there está ${emUm(_quadrado)} quadrado vizinho deste, e '
            '${rule[0].toLowerCase()}${rule.substring(1)}',
    };
  }

  /// "Quadrado errado: este quadrado não fica na linha 3." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason; the
  /// square as the subject since 2026-12-03, tutorial audit B6: "ali ela
  /// não estava na linha 3" read backwards.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Quadrado errado';
    switch (why.reason) {
      case WrongReason.statement:
        final said = why.said!;
        if (said is Is) {
          // Seeing is said from the square: "deste quadrado não dá para
          // ver nenhuma mesa" (ChatGPT review, 2026-12-07).
          final seen = seesOf(said.test, neg: true);
          if (seen != null) {
            final what = stripLinks(seenFrom(c, seen.$1, neg: seen.$2));
            return '$head: deste quadrado $what.';
          }
          final not = stripLinks(
            phrase(c, said.test, Dono.ele, neg: true, now: true, mode: mode),
          );
          return '$head: este quadrado $not.';
        }
        // A statement about others too ("sozinha", "a única", "abaixo de
        // Bea") has no plain opposite: whose statement it breaks
        // (2026-12-02, TODO 186). Brazil "a afirmação dela", Portugal "a
        // sua afirmação".
        final dono = c.people[person].gender == Gender.male
            ? Dono.ele
            : Dono.ela;
        final whose = seu('a', 'afirmação', dono);
        final what = why.said;
        if (what is Rel) {
          return '$head: isso contraria $whose sobre '
              '${quem(c, what.other, mode)}.';
        }
        return '$head: isso contraria $whose.';
      case WrongReason.clash:
        final both = '${quem(c, person, mode)} e ${quem(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both estão na linha $n.',
          Clash.column => '$head: $both estão na coluna $n.',
          Clash.touch => '$head: $both $emVizinhos.',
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
      'Este quadrado não serve: outras afirmações o descartam.';

  /// "Só **Frosty** ainda pode estar em um **tronco**." (R12 a, owner,
  /// 2026-12-09; agent draft.)
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) {
    final who = joined(<String>[for (final q in people) quem(c, q, mode)], 'e');
    final was = phrase(c, OnKind(kind), Dono.ele, mode: mode);
    final on = was.substring(was.indexOf(' ') + 1);
    return 'Só $who ainda ${people.length == 1 ? 'pode' : 'podem'} estar '
        '$on.';
  }

  /// "o" or "a": the pronoun of the piece, by the sex of a person or a
  /// cat and by the gender of the noun of a thing.
  String pronome(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    if (who.isSilent) return artigo(findNoun(findOf(c, mode)));
    return who.gender == Gender.male ? 'o' : 'a';
  }

  /// "O quadrado **coluna 6, linha 2** fica ao lado de ..., então **Anna**
  /// não pode estar lá." (GEN-068, 2026-12-04; agent draft.)
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) {
    final who = quem(c, person, mode);
    // "Do quadrado **coluna 2, linha 2**, dá para ver a mesa, ..." (ChatGPT
    // review, 2026-12-07: not "o quadrado ... deixa ver").
    final seen = seesOf(test, neg: !holds);
    if (seen != null) {
      return 'Do quadrado **${square(c, cell)}**, '
          '${seenFrom(c, seen.$1, neg: seen.$2)}, $entao $who não pode '
          'estar $la.';
    }
    final what = phrase(c, test, Dono.ele, neg: !holds, now: true, mode: mode);
    return 'O quadrado **${square(c, cell)}** $what, $entao '
        '$who não pode estar $la.';
  }

  /// "lá" in Brazil; Portugal "nesse quadrado", so it does not read as the
  /// area (ChatGPT + Gemini (second opinion), 2026-12-06).
  String get la => 'lá';

  /// "por isso" in both countries (the coordinator under the owner's
  /// permission, 2026-12-08, a tester's question: every other hint says
  /// "por isso"). "então" in Brazil from 2026-12-06 until then.
  String get entao => 'por isso';

  /// "O quadrado **coluna 5, linha 2** tem a cadeira: estar **nela** não
  /// é estar **ao lado**." (GEN-068, 2026-12-04; agent draft.) "nela",
  /// the "em" of "on", not "em cima" (ChatGPT + Gemini review,
  /// 2026-12-06).
  /// The squares of another area are not beside it (GEN-106; owner,
  /// 2026-12-14; an agent draft).
  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      'Os quadrados ${emArea(c, area)} são de outra área, por isso não '
      'contam como **ao lado**.';

  /// What a statement about being beside an object adds where its area
  /// matters (GEN-106; an agent draft).
  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) {
    // "na área dele" where the statement says "o tapete" (owner,
    // 2026-12-14: "in its area"; an agent draft): "dele" agrees with the
    // object, where "sua" could be hers.
    if (!several && onlyOne(c, kind)) {
      final n = objectNoun(c, kind);
      final its = 'del${isFem(n) ? 'a' : 'e'}${isPlural(n) ? 's' : ''}';
      return ', na ${term('samearea', 'área')} $its';
    }
    return ', ${term('samearea', 'na mesma área')}';
  }

  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) {
    final what = stripLinks(
      phrase(c, OnKind(kind), Dono.ele, now: true, mode: mode),
    );
    final n = objectNoun(c, kind);
    final ele = '${isFem(n) ? 'ela' : 'ele'}${isPlural(n) ? 's' : ''}';
    final nele = contrair('em', ele);
    return 'O quadrado **${square(c, cell)}** $what: estar **$nele** não '
        'é estar **ao lado**.';
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) =>
      'Tire ${quem(c, person, mode)} deste quadrado e '
      'coloque-${pronome(c, person, mode)} em outro lugar.';

  /// The false statement as a hint quotes it: in “ ” in Brazil, so it does
  /// not read as a fact (ChatGPT + Gemini (second opinion), 2026-12-06);
  /// Portugal as it was (pt_pt.dart; its review kept it).
  String citaFalsa(String s) => '“$s”';

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == silentRule) {
      final find = findOf(c, mode);
      // "A área do rubi", not "essa área": said also when the area is
      // not yet one the grid can light (2026-12-02, TODO 186). "Só uma
      // pessoa achou o rubi, por isso a área do rubi tem o rubi e
      // exatamente uma pessoa." (after the owner's English, 2026-12-02);
      // the mouse the same since 2026-12-03 ("Só um gato achou o ratinho").
      final n = findNoun(find);
      // "por isso na área do rubi há exatamente uma pessoa": the ruby said
      // twice, not three times (ChatGPT + Gemini (second opinion),
      // 2026-12-06; "a área do rubi tem o rubi e" until then).
      final area =
          "na ${term('area', 'área')} ${contrair('de', artigo(n))} ${n.$1}";
      final (String um, String quem) = umDeles(c, mode);
      return 'Só $um $quem ${findDid(find)} ${aCoisa(find)}, por isso $area '
          'há exatamente **$um** $quem.';
    }
    // A rule that keeps people out of areas says itself (GEN-071).
    if (barredOfIndex(index) >= 0) {
      return barredRule(c, c.barred[barredOfIndex(index)], mode);
    }
    // The rule as the case says it (owner, 2026-12-08), with "nem na
    // diagonal" (AI cross-review, 2026-12-12).
    if (index == noTouchRule) return semVizinhos(c, mode, full: true);
    final what = c.clues[index];
    // The statement keeps its links, as in English (2026-12-02).
    final text = clue(c, what, mode);
    final speaker = what.subject;
    if (index == lie) {
      final whose = speaker == null
          ? 'de alguém'
          : quem(c, speaker, mode, prep: 'de');
      return 'A afirmação falsa é a $whose: ${citaFalsa(text)}';
    }
    return speaker == null
        ? 'Afirmação: $text'
        // "A carta de Tinsel diz: ...": "Tinsel disse: Ele ..." read as
        // about someone else (tutorial audit pt-BR, 2026-12-03).
        : 'A carta ${quem(c, speaker, mode, prep: 'de')} diz: $text';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String para(int? p) =>
        p == null ? 'para alguém' : quem(c, p, mode, prep: 'para');
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        // "deve estar", the English "must be on" (owner, 2026-12-08).
        return '${quem(c, s.person!, mode, first: true)} deve estar na '
            '**${square(c, s.placed!)}**, por isso a '
            '**linha ${cell.row + 1}** e a **coluna ${cell.col + 1}**'
            '${two ? ' dessa $grade' : ''} estão ocupadas.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? daGrade(c, grid) : '';
        final line = isRow
            ? 'A **linha ${index + 1}**'
            : 'A **coluna ${index + 1}**';
        final who = s.person == null ? 'alguém' : quem(c, s.person!, mode);
        return '$line$where $precisaTer alguém, e só $who ainda pode estar '
            'lá.';
      case Technique.oneFreeSquare:
        // Agent draft (2026-12-02), not read by a native speaker; the
        // same words in Brazil and Portugal but the grid's name.
        final (grid, isRow, index) = s.line!;
        final where = two ? daGrade(c, grid) : '';
        final cell = c.cells[s.square!];
        final line = isRow
            ? 'A **linha ${index + 1}**'
            : 'A **coluna ${index + 1}**';
        final across = isRow
            ? '**coluna ${cell.col + 1}**'
            : '**linha ${cell.row + 1}**';
        return '$line$where só tem um quadrado livre, por isso alguém está '
            'na **${square(c, s.square!)}**, e mais ninguém pode estar na '
            '$across${two ? ' dessa $grade' : ''}.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? daGrade(c, grid) : '';
          final what = isRow ? 'linha' : 'coluna';
          return 'Todos os quadrados que sobram ${para(s.person)} ficam na '
              '**$what ${index + 1}**$where, por isso mais ninguém pode '
              'estar nessa $what.';
        }
        // The English of 2026-12-08 (owner, input/4): "Wherever **Anna**
        // goes, she shares a row or a column with ... and with .... So
        // nobody else can be on those squares." Until then "Todos os
        // quadrados que sobram para **Anna** ficam na mesma linha ou coluna
        // que os quadrados ...". Agent draft (TODO 142).
        final out = s.squaresOut;
        final list = joined(<String>[
          for (final x in out) 'que o quadrado **${square(c, x)}**',
        ], 'e');
        final p = s.person;
        final many =
            p != null && p == c.silent && isPlural(findNoun(findOf(c, mode)));
        final who = p == null ? 'alguém' : quem(c, p, mode);
        return 'Onde quer que $who ${many ? 'estejam' : 'esteja'}, '
            '${many ? 'ficam' : 'fica'} na mesma linha ou na mesma coluna '
            '$list. Por isso mais ninguém pode estar '
            // Portugal "nesse quadrado", as its other hints (ChatGPT
            // review, 2026-12-07: "lá" could be the row or the column).
            '${out.length == 1 ? la : 'nesses quadrados'}.';
      case Technique.subset:
        // The group named and its lines listed (2026-12-02, TODO 186).
        if (s.group.isNotEmpty && s.lines.isNotEmpty) {
          final who = joined(<String>[
            for (final q in s.group) quem(c, q, mode),
          ], 'e');
          // "a **linha 4**", "as **linhas 4, 5 e 6**".
          String list(bool rows) {
            final n = <String>[
              for (final l in s.lines)
                if (l.$2 == rows) '${l.$3 + 1}',
            ];
            if (n.isEmpty) return '';
            final word = rows ? 'linha' : 'coluna';
            return n.length == 1
                ? 'a **$word ${n.first}**'
                : 'as **${word}s ${joined(n, 'e')}**';
          }

          final rows = list(true);
          final cols = list(false);
          final where = two ? daGrade(c, s.lines.first.$1) : '';
          final lines = <String>[
            if (rows.isNotEmpty) rows,
            if (cols.isNotEmpty) cols,
          ].join(' e ');
          // The simpler sentence (owner ruling 2026-12-02).
          return '${capital(who)} ocupam $lines$where, por isso mais ninguém '
              'pode estar lá.';
        }
        // ChatGPT + Gemini review, 2026-12-06 ("em tantas ... quantos eles
        // são" was heavy for a child).
        return 'Alguns só podem ficar ${emUm(const ('número', 'm'))} número '
            'de linhas ou colunas igual ao número deles, por isso mais '
            'ninguém pode estar nessas linhas ou colunas.';
      case Technique.whatIf:
        // The square tried and what goes wrong there (2026-12-02, TODO 186).
        final dead = s.deadEnd;
        final out = s.squaresOut;
        if (dead != null && s.person != null && out.length == 1) {
          final who = quem(c, s.person!, mode);
          return 'Se $who estivesse na **${square(c, out.first)}**, '
              '${_deadEnd(c, dead, mode)}, por isso $who não pode estar lá.';
        }
        // "não funciona", English "cannot work" ("não pode ser" until the
        // ChatGPT + Gemini review, 2026-12-06).
        return 'Um dos quadrados possíveis ${para(s.person)} não funciona, '
            'por isso está descartado.';
      case Technique.liarSplit:
        return 'Exatamente uma afirmação é falsa: $testeCadaUma.';
    }
  }

  /// What goes wrong at a dead end: "**Ben** ficaria sem quadrado".
  String _deadEnd(CaseDef c, DeadEnd dead, Mode mode) {
    final two = c.grids.length > 1;
    switch (dead.kind) {
      case DeadEndKind.noSquare:
        return '${quem(c, dead.person!, mode)} ficaria sem quadrado';
      case DeadEndKind.noOne:
        final (grid, isRow, index) = dead.line!;
        final where = two ? daGrade(c, grid) : '';
        return 'ninguém poderia estar na '
            '**${isRow ? 'linha' : 'coluna'} ${index + 1}**$where';
      case DeadEndKind.tooFew:
        final who = joined(<String>[
          for (final q in dead.group) quem(c, q, mode),
        ], 'e');
        return '$who não teriam linhas ou colunas suficientes para todos';
      case DeadEndKind.count:
        final i = dead.clue;
        if (i == null || i == silentRule) {
          return 'o que diz a carta ${quem(c, c.silent, mode, prep: 'de')} '
              'não poderia ser verdade';
        }
        if (i == noTouchRule) return 'dois estariam em quadrados vizinhos';
        final speaker = c.clues[i].subject;
        return speaker == null
            ? 'a afirmação não poderia ser verdade'
            : 'o que ${quem(c, speaker, mode)} disse não poderia ser verdade';
    }
  }
}
