/// Portuguese: the lines of a case that are not statements (the card of
/// the silent piece, the solved line, the name on a card), the hints, and
/// the "How to play" sheet of the books. Brazil is written here; Portugal
/// overrides what it says differently (pt_pt.dart).
library;

import '../../atoms.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'pt_names.dart';
import 'pt_statements.dart';

/// What happened to each find, as the stem of a participle: "roubad" gives
/// "roubada" for the wallet and "roubado" for the necklace. What is lost
/// at Christmas is "perdid".
const Map<String, String> _what = <String, String>{
  'wallet': 'roubad',
  'gun': 'escondid',
  'necklace': 'roubad',
  'mouse': 'escondid',
  'kitten': 'perdid',
  'fish': 'escondid',
  'wool': 'perdid',
};

mixin PtStory on WordingBase, PtNames, PtCommon {
  /// "pegou" in Brazil, "levou" in Portugal: what a thief did.
  String get pegou => 'pegou';

  /// "achou" in Brazil, "encontrou" in Portugal.
  String get achou => 'achou';

  /// "roubada", "escondido", "perdida": what happened to [find], agreed
  /// with its noun.
  String findWhat(Find find) =>
      '${_what[find.key] ?? 'perdid'}${isFem(findNoun(find)) ? 'a' : 'o'}';

  /// "pegou", "escondeu", "achou": what the culprit did with [find].
  String findDid(Find find) => switch (find.key) {
    'wallet' || 'necklace' => pegou,
    'gun' => 'escondeu',
    _ => achou,
  };

  /// "uma" and "pessoa", "um" and "gato", "um" and "amigo" (Christmas):
  /// one of those who make statements.
  (String, String) umDeles(CaseDef c, Mode mode) => c.lost != null
      ? ('um', 'amigo')
      : (gatos(c, mode) ? ('um', 'gato') : ('uma', 'pessoa'));

  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    final find = findOf(c, mode);
    if (p != c.victim || find.named) return personName(c.people[p]);
    return capital(findNoun(find).$1);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  @override
  String victimLine(CaseDef c, Mode mode) {
    final v = c.people[c.victim];
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return v.gender == Gender.male
          ? '**A vítima.** Ele estava sozinho com o assassino.'
          : '**A vítima.** Ela estava sozinha com o assassino.';
    }
    final (String um, String quem) = umDeles(c, mode);
    return '**${capital(aCoisa(find))} ${findWhat(find)}.** '
        'Exatamente $um $quem está na mesma área.';
  }

  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final who = c.murdererIn(pos);
    final male = c.people[who].gender == Gender.male;
    final culprit = quem(c, who, mode, first: true);
    final again = quem(c, who, mode, first: true, bold: false);
    final area = emArea(c, c.cells[pos[c.victim]].area);
    final withWhom = quem(c, c.victim, mode, bold: false);
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '$culprit estava ${male ? 'sozinho' : 'sozinha'} com $withWhom '
          '$area. $again é ${male ? 'o assassino' : 'a assassina'}.';
    }
    // "o único gato", "a única amiga": the thing or the mouse is named
    // right after, so the noun leaves nobody out.
    final cat = c.lost != null
        ? (male ? ' amigo' : ' amiga')
        : (gatos(c, mode) ? (male ? ' gato' : ' gata') : '');
    return '$culprit era ${male ? 'o único' : 'a única'}$cat com $withWhom '
        '$area. $again ${findDid(find)} ${aCoisa(find)}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (who, find) = switch (mode) {
      Mode.detective => (
        'suspeito',
        '**Descubra.** Nada se diz sobre a **vítima**, ou sobre a coisa que '
            'foi roubada ou escondida: ela fica no quadrado que sobrar. A '
            'única pessoa na mesma área que a vítima é o **assassino**; a '
            'única na mesma área que uma coisa foi quem a **pegou** ou '
            '**escondeu**.',
      ),
      Mode.cat => (
        'gato',
        '**Descubra.** Nada se diz sobre o **ratinho**, ou sobre o que mais '
            'estiver escondido ou perdido: ele fica no quadrado que sobrar. '
            'O único gato na mesma área foi quem o **achou**.',
      ),
      Mode.christmas => (
        'amigo',
        '**Descubra.** Nada se diz sobre o que está **perdido**: fica no '
            'quadrado que sobrar. O único amigo na mesma área foi quem o '
            '**achou**.',
      ),
    };
    final read =
        '**Leia.** Cada $who diz onde estava. Toda afirmação é verdadeira, a '
        'não ser que o caso diga que uma é falsa.';
    final place =
        '**Coloque.** Ponha cada $who em um quadrado. Há **um** em cada '
        'linha e em cada coluna, nunca dois. Um objeto escuro bloqueia o '
        'quadrado; em um objeto claro dá para ficar.';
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

  /// "try each one as the lie", to the player.
  String get testeCadaUma => 'teste cada uma como se fosse a mentira';

  @override
  String hintStepOf(int number, int of) => 'Etapa $number de $of';

  @override
  String get hintLastButton => 'Última etapa';

  @override
  String get hintPreviousButton => 'Anterior';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      'Não pode ser ${emUm(_linha)} linha ou coluna já ocupada.';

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
    final rule = semVizinhos();
    return switch (clash) {
      Clash.row =>
        '$there já está nesta linha, por isso $who não pode ficar aqui.',
      Clash.column =>
        '$there já está nesta coluna, por isso $who não pode ficar aqui.',
      Clash.touch =>
        '$there está ${emUm(_quadrado)} quadrado vizinho a este, e '
            '${rule[0].toLowerCase()}${rule.substring(1)}',
    };
  }

  /// "Quadrado errado: ali ela não estava ao lado de uma **cerca**."
  /// (owner, 2026-12-02: one line in every story, the hint's first
  /// reason.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Quadrado errado';
    switch (why.reason) {
      case WrongReason.statement:
        final said = denied(c, why.said!, mode);
        if (said != null) return '$head: ali $said.';
      case WrongReason.clash:
        final both = '${quem(c, person, mode)} e ${quem(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both estão na linha $n.',
          Clash.column => '$head: $both estão na coluna $n.',
          Clash.touch => '$head: $both $seTocam.',
        };
      case WrongReason.walk:
    }
    return '$head.';
  }

  @override
  String hintNotAmong(CaseDef c, int person, Mode mode) =>
      'Portanto, este quadrado não é um dos que sobram '
      '${quem(c, person, mode, prep: 'para')}.';

  /// "o" or "a": the pronoun of the piece, by the sex of a person or a
  /// cat and by the gender of the noun of a thing.
  String pronome(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    final find = findOf(c, mode);
    if (who.isVictim && !find.named) return isFem(findNoun(find)) ? 'a' : 'o';
    return who.gender == Gender.male ? 'o' : 'a';
  }

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) =>
      'Tire ${quem(c, person, mode)} deste quadrado e '
      'coloque-${pronome(c, person, mode)} em outro lugar.';

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == victimRule) {
      final find = findOf(c, mode);
      if (find.key == 'victim') {
        return 'A vítima estava sozinha com o assassino, por isso essa área '
            'tem exatamente **duas** pessoas.';
      }
      if (find.named) {
        return 'Um gato ${findDid(find)} ${aCoisa(find)}, por isso essa '
            'área tem exatamente **dois**.';
      }
      final (String um, String quem) = umDeles(c, mode);
      return 'Só $um $quem ${findDid(find)} ${aCoisa(find)}, por isso essa '
          'área tem ${aCoisa(find)} e exatamente **$um** $quem.';
    }
    if (index == noTouchRule) return semVizinhos();
    final what = c.clues[index];
    final text = stripLinks(clue(c, what, mode));
    final speaker = what.subject;
    if (index == lie) {
      final whose = speaker == null
          ? 'de alguém'
          : quem(c, speaker, mode, prep: 'de');
      return 'A afirmação falsa é a $whose: $text';
    }
    return speaker == null
        ? 'Afirmação: $text'
        : '${quem(c, speaker, mode, first: true)} disse: $text';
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
        return '${quem(c, s.person!, mode, first: true)} está na '
            '**${square(c, s.placed!)}**, por isso a '
            '**linha ${cell.row + 1}** e a **coluna ${cell.col + 1}**'
            '${two ? ' dessa $grade' : ''} estão ocupadas.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' da $grade ${gridName(c, grid)}' : '';
        final line = isRow
            ? 'A **linha ${index + 1}**'
            : 'A **coluna ${index + 1}**';
        final who = s.person == null ? 'alguém' : quem(c, s.person!, mode);
        return '$line$where $precisaTer alguém, e só $who ainda pode estar '
            'lá.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' da $grade ${gridName(c, grid)}' : '';
          final what = isRow ? 'linha' : 'coluna';
          return 'Todos os quadrados que sobram ${para(s.person)} ficam na '
              '**$what ${index + 1}**$where, por isso mais ninguém pode '
              'estar nessa $what.';
        }
        final out = s.squaresOut;
        final list = out.map((int x) => '**${square(c, x)}**').join(' e ');
        return 'Todos os quadrados que sobram ${para(s.person)} ficam na '
            'mesma linha ou coluna que '
            '${out.length == 1 ? 'o quadrado' : 'os quadrados'} $list, por '
            'isso mais ninguém pode estar '
            '${out.length == 1 ? 'lá' : 'neles'}.';
      case Technique.subset:
        return 'Alguns só podem estar em tantas linhas ou colunas quantos '
            'eles são, por isso mais ninguém pode estar nessas linhas ou '
            'colunas.';
      case Technique.whatIf:
        return 'Um dos quadrados possíveis ${para(s.person)} leva a um beco '
            'sem saída, por isso está descartado.';
      case Technique.liarSplit:
        return 'Exatamente uma afirmação é falsa: $testeCadaUma.';
    }
  }
}
