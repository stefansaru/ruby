/// Portuguese: every word of the screens that is not about one case, and
/// the words a lesson's placeholders stand for. Brazil is written here
/// (the player is "você"); Portugal overrides what it says differently
/// (pt_pt.dart, where the player is "tu").
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'pt_lessons.dart';
import 'pt_names.dart';
import 'pt_statements.dart';
import 'pt_story.dart';

/// The forms a lesson placeholder can ask for that follow a gender:
/// `{A:ele}` is "ele" or "ela", `{one:um}` is "um" or "uma".
const Map<String, (String, String)> _gendered = <String, (String, String)>{
  // The article, and the ending of an adjective ("sozinh{A:e}").
  'o': ('o', 'a'),
  'e': ('o', 'a'),
  // The object pronoun ("para {B:pron} tirar").
  'pron': ('o', 'a'),
  // The same after an infinitive ("tirá-{B:lo}").
  'lo': ('lo', 'la'),
  'um': ('um', 'uma'),
  'Um': ('Um', 'Uma'),
  'esse': ('esse', 'essa'),
  'proximo': ('próximo', 'próxima'),
  'unico': ('único', 'única'),
  'outro': ('outro', 'outra'),
  'seu': ('seu', 'sua'),
  'ele': ('ele', 'ela'),
  'dele': ('dele', 'dela'),
};

/// The same for a plural: `{Ones:os}` is "Os" or "As".
const Map<String, (String, String)> _genderedPlural =
    <String, (String, String)>{
      'os': ('os', 'as'),
      'Os': ('Os', 'As'),
      'alguns': ('alguns', 'algumas'),
      'Alguns': ('Alguns', 'Algumas'),
    };

/// The prepositions a placeholder can stand behind: `{A:de}` is "de Anna"
/// in Brazil and "da Anna" in Portugal, `{V:a}` is "ao rubi".
const Set<String> _preps = <String>{'de', 'em', 'a', 'por', 'para', 'com'};

mixin PtUi on WordingBase, PtNames, PtCommon, PtStatements, PtStory, PtHints {
  /// The working name "Ruby Detective Sudoku", English in every language
  /// (owner, 2026-12-02).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Carregando…';

  /// The title of the case list in Christmas mode.
  @override
  String get christmasTitleBar => 'Casos de Natal';

  /// The name of the tab that holds the lessons.
  @override
  String get lessonsLabel => 'Tutorial';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Muito fácil',
    Tier.easy => 'Fácil',
    Tier.normal => 'Médio',
    Tier.hard => 'Difícil',
    Tier.expert => 'Especialista',
    Tier.huge => 'Muito difícil',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    // The three doors of the main page (owner, 2026-12-02: "Detective /
    // Cats / Christmas").
    Mode.detective => 'Detetive',
    Mode.cat => 'Gatos',
    Mode.christmas => 'Natal',
  };

  /// The menu's rules entries and their cards (APP-UX-028): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142). The mouse and "found"
  /// are each variant's own ("ratinho achou", "rato encontrou").
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Regras do detetive',
    Mode.cat => 'Regras dos gatos',
    Mode.christmas => 'Regras do Natal',
  };

  @override
  List<(String, String)> modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Nunca duas pessoas na mesma linha ou na mesma coluna.', 'person'),
      ('Ninguém fica sobre um móvel que ocupa um quadrado.', 'person'),
      // After the owner's English of 2026-12-07 (problems 109 and 110;
      // "O ladrão era a única pessoa em uma área com o rubi." until then):
      // "achou" in Brazil, "encontrou" in Portugal. Agent draft, TODO 142.
      // "na área do rubi", English's "its area": "dele" could be the
      // finder's (ChatGPT review, 2026-12-07).
      // Owner, 2026-12-08: one pattern in every mode (ChatGPT's wording);
      // the plain verb since the same evening (owner, taking ChatGPT's
      // check of the rule lines, output/translation/ai/
      // rule_lines_chatgpt.md): Brazil "o achou", Portugal "encontrou-o"
      // ([fezIsso]); "foi quem o achou" until then.
      (
        '${fezIsso('A única pessoa na mesma área que o rubi', achou, 'o')}.',
        'thing',
      ),
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Nunca dois gatos na mesma linha ou na mesma coluna.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      // The plain verb (owner, 2026-12-08, as the detective's line);
      // "foi quem o achou" from 2026-12-06 (ChatGPT + Gemini review) until
      // then.
      (
        '${fezIsso('O único gato na mesma área que o ${name(NameKind.find, 'mouse')}', achou, 'o')}.',
        'mouse',
      ),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      // "personagens" (owner, 2026-12-08: characters; "amigos" until
      // then), feminine in Portugal ([personagemFem]).
      (
        'Nunca ${personagemFem ? 'duas' : 'dois'} personagens na mesma '
            'linha ou na mesma coluna.',
        'friend',
      ),
      ('As renas não entram em casas, lojas, salões nem veículos.', 'reindeer'),
      (frostyRule, 'frosty'),
      // As the cats' line (ChatGPT + Gemini review, 2026-12-06).
      // The plain verb (owner, 2026-12-08, as the detective's line).
      (
        '${fezIsso('${personagemFem ? 'A única personagem' : 'O único personagem'} na mesma área que a coisa perdida', achou, 'a')}.',
        'thing',
      ),
      (caseRuleLine, 'friend'),
    ],
  };

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "..., escrita
  /// debaixo da grade.", Christmas only, until then). The same in Brazil
  /// and Portugal. Agent draft (TODO 142).
  static const String caseRuleLine =
      'Cada caso pode ter uma regra própria, escrita acima das afirmações.';

  /// Frosty's line of the Christmas rules; Portugal names him with the
  /// article (pt_pt.dart).
  String get frostyRule =>
      'Frosty nunca entra em lugares fechados nem em veículos.';

  /// The lines of an object's card in one story (GEN-078): agent draft of
  /// the owner's English of 2026-12-05 (TODO 142), the same in both
  /// variants.
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    final who = mode == Mode.christmas
        ? (personagemFem ? 'As personagens' : 'Os personagens')
        : 'As pessoas';
    return switch (use) {
      ObjectUse.inside1 => '$who podem estar dentro.',
      // "na parte da frente", inside: "à frente" read as in front of it,
      // outside (ChatGPT review, 2026-12-07).
      ObjectUse.inside2 =>
        '$who podem estar dentro, na parte da frente ou na de trás.',
      ObjectUse.inside3 =>
        '$who podem estar dentro, na parte da frente, no meio ou na de '
            'trás.',
      ObjectUse.tractorSeat => '$who só podem estar no banco de trás.',
      ObjectUse.getIn => '$who podem estar dentro.',
      ObjectUse.standOn => '$who podem ficar em cima.',
      ObjectUse.nobody => 'Ninguém estava lá.',
      // A kind a cat is in says so (the English "Cats can be in it.",
      // owner, 2026-12-08; [ptInKinds]).
      ObjectUse.catsOnTop || ObjectUse.catsOn =>
        ptInKinds.contains(object)
            ? 'Os gatos podem ficar dentro.'
            : 'Os gatos podem ficar em cima.',
      ObjectUse.noCat => 'Nenhum gato pode estar aqui.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => 'Os gatos não entram: tem água.',
      ObjectUse.reindeerFrosty => renasEFrosty,
    };
  }

  /// The reindeer and Frosty card line; Portugal names him with the
  /// article (R37, 2026-12-09; pt_pt.dart).
  String get renasEFrosty => 'As renas e Frosty não podem estar aqui.';

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073; TODO 142).
  @override
  String catsClimbRule() =>
      'Os gatos também podem ficar sobre mesas, prateleiras e outros móveis.';

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // Who the list counts follows the story: "gatos" with the cats,
    // "personagens" at Christmas (owner, 2026-12-08; "amigos" until
    // then). [people] counts the silent piece too, which is no cat and no
    // character: those two say one fewer.
    final n = people - 1;
    final who = switch (mode) {
      Mode.detective => n == 1 ? 'pessoa' : 'pessoas',
      Mode.cat => n == 1 ? 'gato' : 'gatos',
      Mode.christmas => n == 1 ? 'personagem' : 'personagens',
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $n $who';
  }

  @override
  String get solvedMark => 'Resolvido';

  @override
  String get menuLabel => 'Menu';
  @override
  String get headsLabel => 'Rostos';
  @override
  String get lettersLabel => 'Letras';
  @override
  String get languageLabel => 'Idioma';
  @override
  String get gridNumbersLabel => 'Números da $grade';
  @override
  String get soundLabel => 'Som';
  @override
  String get vibrationLabel => 'Vibração';
  @override
  String get licensesLabel => 'Licenças';

  /// The About card and the licences page (2026-12-05, agent drafts of the
  /// owner's English; APP-UX-023, APP-UX-024). Brazil's words; Portugal's
  /// own where they differ (pt_pt.dart).
  @override
  String get aboutLabel => 'Sobre';
  @override
  String aboutVersion(String version, String build) =>
      'Versão $version (compilação $build)';
  @override
  String get aboutStudio =>
      'A Jini Solutions é um pequeno estúdio independente de aplicativos em '
      'Bucareste, Romênia.';

  @override
  String get aboutSprites => 'Todos os sprites usados pelo app estão à venda.';

  @override
  String get exampleLabel => 'Exemplo:';

  /// Rating, feedback and sharing (2026-12-19, agent drafts read by
  /// nobody fluent; APP-UX-083, APP-UX-084); Portugal's in pt_pt.dart.
  @override
  String get feedbackLabel => 'Avaliação e comentários';
  @override
  String get feedbackAsk =>
      'Encontrou um problema? Tem uma sugestão ou um comentário para nós? '
      'Mande um e-mail para:';
  @override
  String get feedbackInclude => 'Incluir no e-mail:';
  @override
  String get feedbackAppVersion => 'Versão do app';
  @override
  String get feedbackPhoneModel => 'Modelo do celular';
  @override
  String get feedbackLanguage => 'Idioma usado';
  @override
  String get feedbackWrite => 'Escrever um e-mail';
  @override
  String get feedbackSubject => 'Comentários sobre o Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Copiar o endereço';
  @override
  String get feedbackCopied => 'Endereço copiado.';
  @override
  String get feedbackNoEmail =>
      'Nenhum app de e-mail foi aberto. Você pode copiar o endereço acima.';
  @override
  String get rateLabel => 'Avaliar o jogo';
  @override
  String get shareLabel => 'Compartilhar o jogo';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, um quebra-cabeça de lógica com um pequeno '
      'mistério dentro.';
  // ChatGPT + Gemini (second opinion), 2026-12-06: "se apoia nos ombros"
  // read as a calque.
  @override
  String get licencesThanks =>
      'Este jogo usa software de código aberto. Agradecemos a todas as '
      'pessoas que desenvolvem e mantêm esse software.';
  @override
  String get licencesSearchHint => 'Pesquisar licenças';
  @override
  String get glossarySearchHint => 'Pesquisar no glossário';
  @override
  String get licencesTitleTick => 'Título';
  @override
  String get licencesContentTick => 'Conteúdo';
  @override
  String get licencesCaseTick => 'Diferenciar maiúsculas';
  @override
  String get licencesNothing => 'Nada encontrado.';
  @override
  String caseLine(int? number, Tier tier) =>
      number == null ? tierLabel(tier) : 'Caso $number · ${tierLabel(tier)}';

  @override
  String get randomLabel => 'Gerar um caso aleatório';
  @override
  String get randomMaking => 'Criando um caso…';
  @override
  // 42 letters, about 44 (ChatGPT + Gemini review, 2026-12-06).
  String get randomMakingLong => 'Criando um caso… pode levar alguns minutos';
  @override
  String get randomCancel => 'Cancelar';
  @override
  String get randomAnother => 'Gerar outro caso';

  @override
  String get noticeBlocked => 'Ninguém estava lá.';
  // A tap on a blocked square of a Cats case (owner, 2026-12-05,
  // problem 97: "instead of 'Nobody can stand there' perhaps we should
  // say something like 'No cats are there'"). Agent draft (TODO 142).
  @override
  // "ficar", as "Ninguém pode ficar aí" (ChatGPT review, 2026-12-07).
  String get noticeNoCat => 'Nenhum gato pode ficar aí.';
  // The water rule of a Cats case (GEN-070), also what a tap on the
  // water says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => 'Os gatos não entram na água.';

  /// A boat or a raft on the water (owner, 2026-12-09, R16): "em um
  /// barco" in Brazil, "num barco" in Portugal ([emUm]); the raft is each
  /// country's word. Agent draft.
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    // "dentro de um barco", "em cima de uma balsa" (ChatGPT, 2026-12-09:
    // "em" said both).
    String a(String key) {
      final n = _cardNoun(key)!;
      return '${um(n)} ${n.$1}';
    }

    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'dentro de ${a('boat')}',
          CatFloat.raft => 'em cima de ${a('raft')}',
          // The canoe since the afternoon of 2026-12-09 (the cat table).
          CatFloat.canoe => 'dentro de ${a('canoe')}',
        },
    ], 'ou');
    return 'Os gatos não entram na água, mas podem ficar $where.';
  }

  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'água';
  // The words the float line links to the floats' cards (TODO 313): the
  // nouns the line itself uses.
  @override
  String catsFloatWord(CatFloat f) => _cardNoun(switch (f) {
    CatFloat.boat => 'boat',
    CatFloat.raft => 'raft',
    CatFloat.canoe => 'canoe',
  })!.$1;
  // ChatGPT + Gemini review, 2026-12-06 ("estão colocados" read stiff).
  @override
  String get noticeMisfit =>
      'Todos já foram colocados, mas alguma coisa ainda não combina.';
  @override
  String get noticeSolved => 'Este caso está resolvido.';
  @override
  String get noticeNoRandomCase =>
      'Não foi possível criar um caso. Tente de novo.';

  @override
  String get hintButton => 'Dica';
  @override
  String get restartButton => 'Recomeçar';
  @override
  String get undoButton => 'Desfazer';
  @override
  String get xModeButton => 'Modo X';
  @override
  String get closeButton => 'Fechar';
  @override
  String get zoomResetButton => 'Mostrar a $grade toda';
  @override
  String get moreButton => 'Mais uma afirmação';
  @override
  String get fitsMark => 'Combina';
  @override
  String get doesNotFitMark => 'Não combina';
  @override
  String get caseSolved => 'Caso resolvido';
  @override
  String get nextCase => 'Próximo caso';
  @override
  String get nextLesson => 'Próxima lição';
  @override
  String get backToList => 'Voltar para a lista';

  @override
  String get walkStart => 'Começar o tutorial';
  @override
  String get walkResume => 'Retomar o tutorial';
  @override
  String get lastLessonLine => 'Essa foi a última lição.';
  @override
  String get backToCases => 'Voltar para os casos';
  @override
  String get replayLesson => 'Repetir a lição';
  @override
  String get walkNext => 'Próximo';
  @override
  String get walkDone => 'Pronto';
  @override
  String get walkYourMove => 'Sua vez';
  // ChatGPT + Gemini (second opinion), 2026-12-06: "de novo do início"
  // said it twice.
  @override
  String get lessonLeaveAsk =>
      'Sair da lição? Se voltar, você vai começar do início.';
  @override
  String get lessonLeave => 'Sair';
  @override
  String get lessonStay => 'Ficar';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Livro';
  @override
  String get bookDoorLine => 'Resolva um caso dos livros impressos.';
  @override
  String get bookPageTitle => 'Casos dos livros';
  @override
  String get bookCodePrompt =>
      'Digite o código de 6 dígitos que aparece no cabeçalho do caso no livro.';
  @override
  String get bookRecentHeading => 'Abertos recentemente';
  @override
  String get bookCodeTypo =>
      'Pode haver um erro de digitação no código. Confira cada dígito.';
  @override
  String get bookCodeUnknown =>
      'O jogo não reconhece esse código do livro. Confira o código ou '
      'atualize o jogo.';
  @override
  String get bookCodeNotDigit => 'Um código do livro só tem dígitos.';
  @override
  String get bookCodeMenu => 'Código do livro';
  @override
  String get bookBack => 'Voltar';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142); the same
  // words serve Portugal (pt_pt.dart changes nothing here).
  @override
  String get bookMarkButton => 'No livro impresso';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Livro',
    BookFact.title => 'Título',
    BookFact.volume => 'Volume',
    BookFact.edition => 'Edição',
    BookFact.caseNumber => 'Caso',
    BookFact.appCode => 'Código do app',
    BookFact.app => 'App',
    BookFact.mode => 'Modo',
    BookFact.difficulty => 'Dificuldade',
  };
  @override
  String get bookMoreOnSite => 'Saiba mais no nosso site.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 142); Portugal's grid is
  // "grelha" (pt_pt.dart).
  @override
  String get bookNotInBook => 'Este caso não está em nenhum livro impresso.';
  @override
  String get bookPlayFromBook => 'Jogar uma grade de um livro';
  @override
  String get bookQuitAsk => 'Sair do caso atual?';
  @override
  String get yesButton => 'Sim';
  @override
  String get noButton => 'Não';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filtrar';
  @override
  String get filterLocation => 'Local';
  @override
  String get filterSize => 'Tamanho';
  @override
  String get filterBook => 'Livro';
  @override
  String get filterEdition => 'Edição';
  @override
  String get filterDifficulty => 'Dificuldade';
  @override
  String get filterClear => 'Limpar';
  @override
  String get filterNoMatch => 'Nenhum caso corresponde a este filtro.';
  @override
  String get hideGrids => 'Ocultar ${grade}s';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Do livro';
  @override
  String get filterNotFromBook => 'Fora do livro';
  @override
  String get filterAnyBook => 'Todos';
  @override
  String get recentDoorLabel => 'Recentes';
  @override
  String get recentDoorLine =>
      'Os últimos casos que você jogou, em todos os modos.';
  @override
  String get recentEmpty => 'Nenhum caso jogado ainda.';

  @override
  String get glossaryLabel => 'Glossário';
  @override
  String get objectsHeading => 'Objetos';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it. Brazil and Portugal alike.
  @override
  String get rulesHeading => 'Regras do caso';
  @override
  String get statementsHeading => 'Afirmações';

  /// The noun of the object whose card is read, or null for a key the
  /// tables do not have: the card then says "objeto".
  N? _cardNoun(String object) => noun(NameKind.object, object);

  /// "ele", "ela", "eles", "elas" for [n], behind [prep] ("nele",
  /// "dela").
  String _ele(String prep, N n) =>
      contrair(prep, '${isFem(n) ? 'ela' : 'ele'}${isPlural(n) ? 's' : ''}');

  /// "Alguém pode estar nele." / "nela.": the card names the object just
  /// above, so the pronoun of its noun is enough.
  @override
  String objectSits(String object, {Mode mode = Mode.detective}) {
    final n = _cardNoun(object);
    // The cats' card (owner, 2026-12-04, "Approve all"); "em" says both
    // "on" and "in". Agent draft (TODO 142).
    final who = mode == Mode.cat ? 'Um gato' : 'Alguém';
    // "dentro dele" for a person in a vehicle, the bathtub and the tent
    // (owner, 2026-12-09, R08; ChatGPT, the same day: "nele" said both).
    final inside =
        mode != Mode.cat &&
        (vehicleKinds.contains(object) || inObjectKinds.contains(object));
    if (n == null) return '$who pode estar neste objeto.';
    return inside
        ? '$who pode estar dentro ${_ele('de', n)}.'
        : '$who pode estar ${_ele('em', n)}.';
  }

  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    final n = _cardNoun(object);
    // One sentence, the size in it (owner, 2026-12-04, problem 76).
    final fills = most != null && most != squares
        ? 'todos os seus quadrados ($squares ou $most)'
        : switch (squares) {
            1 => 'o quadrado inteiro',
            2 => 'os dois quadrados inteiros',
            _ => 'os $squares quadrados inteiros',
          };
    final nobody = mode == Mode.cat ? 'nenhum gato' : 'ninguém';
    // "ali", as the "on" card and lesson 3, not the tap's "aí" (Gemini +
    // ChatGPT (second opinion), 2026-12-06).
    return '${n != null && isPlural(n) ? 'Ocupam' : 'Ocupa'} $fills: '
        '$nobody pode ficar ali.';
  }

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
        : '$squares ou $most';
    // "está no sofá, não ao lado dele", "está na rede, não ao lado dela".
    final n = _cardNoun(object) ?? const ('objeto', 'm');
    final covers = '${isPlural(n) ? 'Ocupam' : 'Ocupa'} $many quadrados.';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) {
      return covers;
    }
    final on = '${contrair('em', artigo(n))} ${n.$1}';
    // "do outro quadrado do sofá": the other square is the object's own,
    // as English says ("the sofa's other square", "the adjacent sofa
    // square"); and the two words in quotes, “ ” in Brazil, « » in
    // Portugal (ChatGPT + Gemini review, 2026-12-06; "quadrado vizinho"
    // until then, the word of the no-touching rule).
    final one = squares == 2 && (most == null || most == 2);
    final other =
        '${one ? 'do outro quadrado' : 'dos outros quadrados'} '
        '${contrair('de', artigo(n))} ${n.$1}';
    if (mode == Mode.cat) {
      // The owner's cat wording (2026-12-04, "Approve all"). Agent draft.
      return '$covers Se um gato está ${emUm(const ('quadrado', 'm'))} '
          'deles, está ${aspas(on)}, não ${aspas('ao lado')} $other.';
    }
    // The meaning of the owner's English of 2026-12-01: on one of the
    // squares is "on" the object, not "beside" it; shorter since
    // 2026-12-09 (owner, R41: "... conta como estando “na cama”, não “ao
    // lado” do outro quadrado da cama." until then).
    return '$covers Quem está ${emUm(const ('quadrado', 'm'))} deles está '
        '${aspas(on)}, não ${aspas('ao lado')} ${_ele('de', n)}.';
  }

  /// [s] in quotation marks: “ ” in Brazil, « » in Portugal (pt_pt.dart).
  String aspas(String s) => '“$s”';

  @override
  Set<String> get sameAsEnglish => const <String>{
    'Menu',
    // The game's name is English in every language (owner, 2026-12-02).
    'Ruby Detective Sudoku',
    'Tutorial',
    'Bar',
    'Pub',
    'Canal',
    'Ghat',
    'piano',
    'Paris',
    'Hotel',
    // Portugal's Bistro (owner, 2026-12-12, the gameplay audit C-54).
    'Bistro',
    'Diagonal',
    'Suite',
  };

  // ---- lessons ------------------------------------------------------

  /// The lesson table of this country.
  Map<String, String> get lessonTable => ptbrLessons;

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(lessonTable, english, lessonId) ?? english;

  @override
  Iterable<String> get lessonSources => lessonTable.keys;

  /// [word] behind its article [art] ("", "o", "a") in [form]: null as it
  /// stands inside a sentence, "S" at the start of one, a preposition
  /// joined to the article ("de", "em", "a", "por", "para", "com"), or a
  /// word that follows the gender ([_gendered]).
  String? _piece(String? form, String art, String word, bool fem) {
    if (form == null) return art.isEmpty ? word : '$art $word';
    if (form == 'S') return art.isEmpty ? word : '${capital(art)} $word';
    if (_preps.contains(form)) return '${contrair(form, art)} $word';
    final g = _gendered[form];
    return g == null ? null : (fem ? g.$2 : g.$1);
  }

  /// What a placeholder of a lesson stands for. The forms Portuguese
  /// defines, after the colon:
  ///
  /// - for a person (`{A}`) and the silent one (`{V}`): `S` at the start
  ///   of a sentence ("A Anna" in Portugal), `de`, `em`, `a`, `por`,
  ///   `para`, `com` behind that preposition ("do rubi", "pelo Ben"),
  ///   and the words that follow the gender: `o`, `e` (an ending), `pron`,
  ///   `um`, `esse`, `proximo`, `unico`, `outro`, `seu`, `ele`, `dele`;
  /// - for a person also `co`, `cunico`, `cone`: "a **única** pessoa",
  ///   "o **único** gato", "a **única** gata", "o **único** personagem"
  ///   ("a **única** personagem" in Portugal) as
  ///   `{B:co} **{B:cunico}** {B:cone}`: the word of the story, agreed with
  ///   the person (tutorial audit, 2026-12-03: "a Bella era o único gato"
  ///   was wrong);
  /// - for `{one}`: the same gender words ("{one:um} {one}" is "uma
  ///   pessoa", "um gato" or "um personagem", "uma personagem" in
  ///   Portugal);
  /// - for `{ones}`: `os`, `alguns`; for `{Ones}`: `os` ("As"), `alguns`
  ///   ("Algumas");
  /// - `{man}`, `{men}`, `{Men}`, `{women}`: whom a statement counts by
  ///   "ele" and "ela": "homem", "homens", "Homens", "mulheres"; among the
  ///   cats "gato macho", "gatos machos", "Gatos machos", "gatas" (owner,
  ///   2026-12-03: softer than "macho", "fêmea"); at Christmas "menino",
  ///   "meninos", "Meninos", "meninas". `{Men:os}` is "Os homens";
  /// - for `{culprit}`: `g` for whoever it may be ("quem achou o rubi").
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final christmas = c.lost != null;
    final cats = mode == Mode.cat && !christmas;
    // "gato" is masculine, "pessoa" feminine, "personagem" masculine in
    // Brazil and feminine in Portugal ([personagemFem]; owner, 2026-12-08:
    // characters, "amigo" until then).
    final masc = cats || (christmas && !personagemFem);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
      case 'TheV':
        // The thing or the animal by its name: "o rubi", "o ratinho".
        final n = findNoun(find);
        return _piece(key == 'TheV' ? 'S' : form, artigo(n), n.$1, isFem(n));
      case 'culprit':
        // "quem achou o rubi" since 2026-12-07 (owner, problems 109 and
        // 110; "o ladrão" / "a ladra" from 2026-12-02).
        final solution = c.solution;
        final male =
            form == 'g' ||
            solution == null ||
            c.answerIn(solution) < 0 ||
            c.people[c.answerIn(solution)].gender == Gender.male;
        if (form != null && form != 'g') return null;
        if (cats) {
          return '${male ? 'o gato' : 'a gata'} que $achou ${aCoisa(find)}';
        }
        return 'quem $achou ${aCoisa(find)}';
      case 'one':
        switch (form) {
          case null:
            return christmas ? 'personagem' : (cats ? 'gato' : 'pessoa');
        }
        final g = _gendered[form];
        return g == null ? null : (masc ? g.$1 : g.$2);
      case 'ones':
        switch (form) {
          case null:
            return christmas ? 'personagens' : (cats ? 'gatos' : 'pessoas');
        }
        final g = _genderedPlural[form];
        return g == null ? null : (masc ? g.$1 : g.$2);
      case 'Ones':
        switch (form) {
          case null:
            return christmas ? 'Personagens' : (cats ? 'Gatos' : 'Pessoas');
          case 'os':
            return masc ? 'Os' : 'As';
          case 'alguns':
            return masc ? 'Alguns' : 'Algumas';
        }
        return null;
      case 'man':
        if (form != null) return null;
        return christmas ? 'menino' : (cats ? 'gato macho' : 'homem');
      case 'men':
        if (form != null) return null;
        return christmas ? 'meninos' : (cats ? 'gatos machos' : 'homens');
      case 'Men':
        final men = christmas ? 'meninos' : (cats ? 'gatos machos' : 'homens');
        if (form == 'os') return 'Os $men';
        return form == null ? capital(men) : null;
      case 'women':
        if (form != null) return null;
        return christmas ? 'meninas' : (cats ? 'gatas' : 'mulheres');
    }
    final person = lessonPersonOf(c, key);
    if (person == null) return null;
    final male = person.gender == Gender.male;
    // "a única pessoa" whoever she or he is; "o único gato", "a única
    // gata" by the person; "o único personagem" (Brazil), "a única
    // personagem" (Portugal) whoever it is.
    final fem = christmas ? personagemFem : (!masc || !male);
    switch (form) {
      case 'co':
        return fem ? 'a' : 'o';
      case 'cunico':
        return fem ? 'única' : 'único';
      case 'cone':
        if (christmas) return 'personagem';
        return cats ? (male ? 'gato' : 'gata') : 'pessoa';
    }
    return _piece(
      form,
      artigoNoNome ? (male ? 'o' : 'a') : '',
      personName(person),
      !male,
    );
  }
}
