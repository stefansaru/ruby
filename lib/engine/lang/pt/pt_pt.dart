/// Portuguese (Portugal): Portuguese (Brazil) with what Portugal says
/// differently. Only the differences are here and in pt_names_pt.dart,
/// pt_lessons_pt.dart and the second table of pt_glossary.dart; every
/// sentence frame is pt_br's.
///
/// The kinds of difference:
///
/// - the player is "tu" ("Toca", "Tira", "Tenta de novo"), where Brazil
///   says "você" ("Toque", "Tire", "Tente de novo");
/// - a person's name takes the article: "a Cora", "da Cora", "com o Ben";
/// - "num" and "numa" for "em um" and "em uma", "noutra" for "em outra";
/// - "na sua área" where Brazil says "na área dela";
/// - "a + infinitive" for the gerund ("A criar um caso…");
/// - other words: "grelha" (grade), "pista" (dica), "encontrou" (achou),
///   "levou" (pegou), "rato" (ratinho), "bate certo" (combina), and the
///   names of pt_names_pt.dart ("autocarro", "casa de banho", "relvado").
library;

import '../../model.dart';
import '../../story.dart';
import '../language.dart';
import '../words.dart';
import 'pt_br.dart';
import 'pt_glossary.dart';
import 'pt_lessons_pt.dart';
import 'pt_names.dart';
import 'pt_names_pt.dart';
import 'pt_statements.dart';

class WordingPtPt extends WordingPtBr {
  const WordingPtPt();

  @override
  Language get language => Language.ptPt;

  @override
  bool get ready => true;

  // ---- names ----------------------------------------------------------

  @override
  N? noun(NameKind kind, String key, [String? place]) {
    // A name of one place first (Portugal's, then Brazil's), then the
    // general one.
    if (place != null) {
      final there = noun(kind, '$place|$key');
      if (there != null) return there;
    }
    return ptTable(kind)?[key] ?? super.noun(kind, key);
  }

  @override
  Adj? adjective(String key) => ptTitleAdjectives[key] ?? super.adjective(key);

  @override
  String emUm(N n) => isFem(n) ? 'numa' : 'num';

  // ---- statements -----------------------------------------------------

  @override
  String get grade => 'grelha';

  @override
  String get emOutra => 'noutra';

  @override
  bool get artigoNoNome => true;

  @override
  String emUmTerm(String id, N n) => term(id, emUm(n));

  @override
  String seu(String prepA, String noun, Dono d) =>
      d == Dono.grupo ? '$prepA própria $noun' : '$prepA sua $noun';

  // ---- the lines of a case and the hints ------------------------------

  @override
  String get pegou => 'levou';

  @override
  String get achou => 'encontrou';

  @override
  String get precisaTer => 'tem de ter';

  @override
  String get naoCombina => 'Este quadrado não bate certo com essa afirmação.';

  @override
  String get testeCadaUma => 'experimenta cada uma como se fosse a mentira';

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) =>
      'Tira ${quem(c, person, mode)} deste quadrado e '
      'coloca-${pronome(c, person, mode)} noutro sítio.';

  @override
  List<String> howToPlay(Mode mode) {
    final (who, find) = switch (mode) {
      Mode.detective => (
        'suspeito',
        '**Descobre.** Nada se diz sobre a **vítima**, ou sobre a coisa que '
            'foi roubada ou escondida: fica no quadrado que sobrar. A única '
            'pessoa na mesma área que a vítima é o **assassino**; a única '
            'na mesma área que uma coisa foi quem a **levou** ou '
            '**escondeu**.',
      ),
      Mode.cat => (
        'gato',
        '**Descobre.** Nada se diz sobre o **rato**, ou sobre o que mais '
            'estiver escondido ou perdido: fica no quadrado que sobrar. O '
            'único gato na mesma área foi quem o **encontrou**.',
      ),
      Mode.christmas => (
        'amigo',
        '**Descobre.** Nada se diz sobre o que está **perdido**: fica no '
            'quadrado que sobrar. O único amigo na mesma área foi quem o '
            '**encontrou**.',
      ),
    };
    final read =
        '**Lê.** Cada $who diz onde estava. Todas as afirmações são '
        'verdadeiras, a não ser que o caso diga que uma é falsa.';
    final place =
        '**Coloca.** Põe cada $who num quadrado. Há **um** em cada linha e '
        'em cada coluna, nunca dois. Um objeto escuro bloqueia o quadrado; '
        'num objeto claro pode-se ficar.';
    return <String>[read, place, find];
  }

  // ---- the screens ----------------------------------------------------

  @override
  String get headsLabel => 'Caras';

  @override
  String get randomMaking => 'A criar um caso…';
  @override
  String get randomMakingLong => 'A criar um caso… pode demorar alguns minutos';

  @override
  String get noticeMisfit =>
      'Estão todos colocados, mas ainda há alguma coisa que não bate certo.';
  @override
  String get noticeNoRandomCase =>
      'Não foi possível criar um caso. Tenta de novo.';
  @override
  String noticeFitsButWrong(CaseDef c, int person, Mode mode) =>
      'Coloca-${pronome(c, person, mode)} noutro quadrado que cumpra estas '
      'condições.';

  @override
  String get hintButton => 'Pista';
  @override
  String get fitsMark => 'Bate certo';
  @override
  String get doesNotFitMark => 'Não bate certo';
  @override
  String get backToList => 'Voltar à lista';

  @override
  String get walkSkip => 'Saltar';
  @override
  String get walkNext => 'Seguinte';
  @override
  String get walkDone => 'Feito';
  @override
  String get walkYourMove => 'É a tua vez';

  // ---- the glossary ---------------------------------------------------

  @override
  (String, String) glossaryEntry(String id) =>
      ptGlossary[id] ?? super.glossaryEntry(id);

  @override
  String get oRato => 'o rato';

  // ---- the lessons ----------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(ptptLessons, english, lessonId) ??
      super.lessonString(english, lessonId);

  @override
  Iterable<String> get lessonSources => <String>{
    ...super.lessonSources,
    ...ptptLessons.keys,
  };
}
