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
///   "rato" (ratinho), "bate certo" (combina), and the
///   names of pt_names_pt.dart ("autocarro", "casa de banho", "relvado").
library;

import '../../model.dart';
import '../../story.dart';
import '../language.dart';
import '../words.dart';
import 'pt_book.dart';
import 'pt_br.dart';
import 'pt_glossary.dart';
import 'pt_lessons_pt.dart';
import 'pt_names.dart';
import 'pt_names_pt.dart';
import 'pt_pt_cat_names.dart';
import 'pt_statements.dart';

class WordingPtPt extends WordingPtBr {
  const WordingPtPt();

  @override
  Language get language => Language.ptPt;

  @override
  Map<String, String> get catNames => ptPtCatNames;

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

  /// Portugal's plural where it has its own name, Brazil's elsewhere
  /// (problem 127); none for a name of its own with no plural, so a test
  /// names it.
  @override
  N? pluralNoun(String key) =>
      ptObjects.containsKey(key) ? ptPlurals[key] : super.pluralNoun(key);

  /// Santa and Mrs Claus by Portugal's own names (owner, 2026-12-03): "o
  /// Pai Natal", "a Mãe Natal". The disc keeps S and M.
  @override
  String personName(Person person) => switch (person.name) {
    'Santa' => 'Pai Natal',
    'Mrs Claus' => 'Mãe Natal',
    _ => catSaid(person.name),
  };

  @override
  String emUm(N n) =>
      isPlural(n) ? (isFem(n) ? 'numas' : 'nuns') : (isFem(n) ? 'numa' : 'num');

  /// The About card and the licences page in Portugal's words (2026-12-05,
  /// agent drafts; APP-UX-023, APP-UX-024).
  @override
  String get aboutStudio =>
      'A Jini Solutions é um pequeno estúdio independente de aplicações em '
      'Bucareste, Roménia.';

  @override
  String get aboutSprites => 'Todos os sprites usados pela app estão à venda.';

  @override
  String quoteExample(String sentence) => '«$sentence»';
  // ChatGPT + Gemini (second opinion), 2026-12-06: "nos ombros do
  // software" read as a calque.
  @override
  String get licencesThanks =>
      'Este jogo foi feito com a ajuda de software de código aberto. '
      'Obrigado a todos os que o criam e mantêm.';
  @override
  String get licencesCaseTick => 'Distinguir maiúsculas';

  /// Rating, feedback and sharing in Portugal's words: "tu", "a app",
  /// "telemóvel", "partilhar" (2026-12-19, agent drafts read by nobody
  /// fluent; APP-UX-083, APP-UX-084).
  @override
  String get feedbackAsk =>
      'Encontraste um problema? Tens uma sugestão ou um comentário para '
      'nós? Envia-nos um e-mail para:';
  @override
  String get feedbackAppVersion => 'Versão da app';
  @override
  String get feedbackPhoneModel => 'Modelo do telemóvel';
  @override
  String get feedbackNoEmail =>
      'Não abriu nenhuma app de e-mail. Podes copiar o endereço acima.';
  @override
  String get shareLabel => 'Partilhar o jogo';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, um quebra-cabeças de lógica com um pequeno '
      'mistério lá dentro.';

  /// "a app" in Portugal, as its books' "Código para a app" (agent draft,
  /// 2026-12-13, read by nobody fluent).
  @override
  String bookFact(BookFact fact) =>
      fact == BookFact.appCode ? 'Código da app' : super.bookFact(fact);

  // ---- statements -----------------------------------------------------

  @override
  String get grade => 'grelha';

  /// Portugal's "tu" (owner, 2026-12-08, the en-US book review).
  @override
  String get conte => 'Conta';

  @override
  String get emOutra => 'noutra';

  @override
  bool get artigoNoNome => true;

  /// "a personagem", feminine in Portugal (owner, 2026-12-08: characters;
  /// "amigo" until then).
  @override
  bool get personagemFem => true;

  @override
  String emUmTerm(String id, N n) => term(id, emUm(n));

  /// "consegue-se **ver** a mesa", "**não** se consegue **ver** nenhuma
  /// mesa" from a square (ChatGPT review, 2026-12-07).
  @override
  String seenFrom(CaseDef c, int kind, {required bool neg}) =>
      '${neg ? '**não** se consegue' : 'consegue-se'} '
      '**${term('see', 'ver')}** ${umObjeto(c, kind, denied: neg)}';

  @override
  String seu(String prepA, String noun, Dono d) =>
      d == Dono.grupo ? '$prepA própria $noun' : '$prepA sua $noun';

  // ---- the lines of a case and the hints ------------------------------

  @override
  String get achou => 'encontrou';

  /// "A Cora encontrou-o." (2026-12-03).
  @override
  String fezIsso(String who, String verb, String it) => '$who $verb-$it';

  @override
  String get precisaTer => 'tem de ter';

  /// « » as Portugal quotes (ChatGPT + Gemini review, 2026-12-06).
  @override
  String aspas(String s) => '«$s»';

  /// The false statement in « » (owner, 2026-12-12, the gameplay audit
  /// C-53: "a do Eli: Ele estava ..." read as a fact). Unquoted from
  /// 2026-12-06 (Portugal's review kept the line as it was) until then.
  @override
  String citaFalsa(String s) => aspas(s);

  /// "não pode estar nesse quadrado", not "lá", which could read as the
  /// area (ChatGPT + Gemini (second opinion), 2026-12-06).
  @override
  String get la => 'nesse quadrado';

  /// "O Frosty", with the article every name takes here (ChatGPT + Gemini
  /// review, 2026-12-06); "fica sempre ao ar livre" (ChatGPT and Gemini,
  /// 2026-12-07: "espaços fechados" read like a public notice).
  @override
  String get frostyRule =>
      'O Frosty fica sempre ao ar livre e nunca entra em veículos.';

  /// "o Frosty" (R37, 2026-12-09).
  @override
  String get renasEFrosty => 'As renas e o Frosty não podem estar aqui.';

  @override
  String get naoCombina => 'Este quadrado não bate certo com essa afirmação.';

  @override
  String get testeCadaUma =>
      'experimenta uma de cada vez, como se só ela fosse falsa';

  /// TODO 130 (owner, 2026-12-11, night); agent draft, the clitic after
  /// the verb as in Portugal.
  @override
  String hintRuledOut(CaseDef c, int person, Mode mode) =>
      'Este quadrado não serve: outras afirmações excluem-no.';

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) =>
      'Tira ${quem(c, person, mode)} deste quadrado e '
      'coloca-${pronome(c, person, mode)} noutro sítio.';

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
        // "O que foi roubado ... é o ladrão" from 2026-12-02). Agent draft,
        // TODO 142.
        '**Descobre.** **O que está perdido** não tem uma afirmação própria: '
            'procura-o no quadrado que sobrar. A única pessoa na mesma área '
            'foi quem o **encontrou**.',
      ),
      Mode.cat => (
        'gato',
        '**Nunca dois** gatos',
        '**Descobre.** O **rato**, ou o que mais estiver escondido ou '
            'perdido, não tem uma afirmação própria: procura-o no quadrado '
            'que sobrar. O único gato na mesma área foi quem o **encontrou**.',
      ),
      Mode.christmas => (
        'personagem',
        '**Nunca duas** personagens',
        '**Descobre.** O que está **perdido** não tem uma afirmação própria: '
            'procura-o no quadrado que sobrar. A única personagem na mesma área '
            'foi quem o **encontrou**.',
      ),
    };
    final read =
        '**Lê.** Cada $who diz onde estava. Todas as afirmações são '
        'verdadeiras, a não ser que o caso diga que uma é falsa.';
    // "pode ficar alguém", not the stiff "pode-se ficar" (ChatGPT + Gemini
    // review, 2026-12-06).
    final place =
        '**Coloca.** Põe cada $who num quadrado. $never na mesma linha '
        'ou na mesma coluna. Um objeto escuro bloqueia o quadrado; '
        '${mode == Mode.cat ? 'um gato pode ficar num objeto claro. Nenhum '
                  'gato entra na água.' : 'num objeto claro pode ficar alguém.'}';
    return <String>[read, place, find];
  }

  // ---- the screens ----------------------------------------------------

  @override
  String get headsLabel => 'Caras';

  @override
  String get loadingArt => 'A carregar…';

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
  // ChatGPT + Gemini (second opinion), 2026-12-06: "de novo do início"
  // said it twice. ChatGPT review, 2026-12-07: the lesson starts over
  // when the player comes back, not at once.
  @override
  String get lessonLeaveAsk =>
      'Sair da lição? Quando voltares, terás de começar do início.';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLine => 'Resolve um caso dos livros impressos.';
  @override
  String get recentDoorLine =>
      'Os últimos casos que jogaste, em todos os modos.';
  @override
  String get bookCodePrompt =>
      'Introduz o código de 6 dígitos que aparece no cabeçalho do caso no '
      'livro.';
  @override
  String get bookCodeTypo =>
      'Pode haver um erro no código. Verifica cada dígito.';
  @override
  String get bookCodeUnknown =>
      'O jogo não reconhece este código do livro. Verifica o código ou '
      'atualiza o jogo.';
  // Agent draft, 2026-12-11 (APP-UX-039): Portugal's grid is "grelha".
  @override
  String get bookPlayFromBook => 'Jogar uma grelha de um livro';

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

  // ---- the books (2026-12-08, APP-L10N-004) ---------------------------

  @override
  String bookLine(BookLine line) => ptPtBookLine(line) ?? super.bookLine(line);

  @override
  String bookModeLine(BookModeLine line, Mode mode) =>
      ptPtBookModeLine(line, mode) ?? super.bookModeLine(line, mode);

  @override
  String? plainTermText(String id, Mode mode) =>
      ptPtBookTermText(id, mode) ?? super.plainTermText(id, mode);

  @override
  String bookLanguage() => 'Português (Portugal)';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${pages == 1 ? 'página' : 'páginas'}, a cores';
}
