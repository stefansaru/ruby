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

  /// Santa and Mrs Claus by Portugal's own names (owner, 2026-12-03): "o
  /// Pai Natal", "a Mãe Natal". The disc keeps S and M.
  @override
  String personName(Person person) => switch (person.name) {
    'Santa' => 'Pai Natal',
    'Mrs Claus' => 'Mãe Natal',
    _ => person.name,
  };

  @override
  String emUm(N n) => isFem(n) ? 'numa' : 'num';

  /// The About card and the licences page in Portugal's words (2026-12-05,
  /// agent drafts; APP-UX-023, APP-UX-024).
  @override
  String get aboutStudio =>
      'A Jini Solutions é um pequeno estúdio independente de aplicações em '
      'Bucareste, Roménia.';
  @override
  String get licencesThanks =>
      'Este jogo apoia-se nos ombros do software de código aberto. '
      'Agradecemos a todos os que o criam e mantêm.';
  @override
  String get licencesCaseTick => 'Distinguir maiúsculas';

  // ---- statements -----------------------------------------------------

  @override
  String get grade => 'grelha';

  @override
  String get seTocam => 'tocam-se';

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

  /// "A Cora encontrou-o." (2026-12-03).
  @override
  String fezIsso(String who, String verb, String it) => '$who $verb-$it';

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
        // After the owner's English of 2026-12-02 (agent draft, TODO 142).
        '**Descobre.** Nada se diz sobre **o que foi roubado**: está no '
            'quadrado que sobrar. A única pessoa na mesma área que ele é o '
            '**ladrão**: foi quem o levou.',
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
        '${mode == Mode.cat ? 'um gato pode ficar num objeto claro. Nenhum '
                  'gato entra na água.' : 'num objeto claro pode-se ficar.'}';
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
  String get hintButton => 'Pista';
  @override
  String get fitsMark => 'Bate certo';
  @override
  String get doesNotFitMark => 'Não bate certo';
  @override
  String get backToList => 'Voltar à lista';

  @override
  String get walkStart => 'Começar o tutorial';
  @override
  String get walkResume => 'Retomar o tutorial';
  @override
  String get lastLessonLine => 'Esta foi a última lição.';
  @override
  String get backToCases => 'Voltar aos casos';
  @override
  String get replayLesson => 'Repetir a lição';
  @override
  String get walkNext => 'Seguinte';
  @override
  String get walkDone => 'Feito';
  @override
  String get walkYourMove => 'É a tua vez';
  @override
  String get lessonLeaveAsk => 'Sair da lição? Vais começar de novo do início.';

  // ---- the glossary ---------------------------------------------------

  @override
  (String, String) glossaryEntry(String id) =>
      ptGlossary[id] ?? super.glossaryEntry(id);

  @override
  String get onCats => ptOnCats;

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
