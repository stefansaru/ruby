/// The words of the printed books in Portuguese (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08): [PtBook] for Brazil ("você", "grade",
/// "sinal de certo", "xis"), and the lines Portugal says its own way
/// ("tu", "grelha", "visto", "cruz"), which pt_pt.dart reads from
/// [ptPtBookLine] and [ptPtBookModeLine]. Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142).
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'pt_names.dart';
import 'pt_statements.dart';
import 'pt_story.dart';

mixin PtBook on WordingBase, PtNames, PtCommon, PtStory {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Sumário',
    BookLine.howToPlay => 'Como jogar',
    BookLine.stuck => 'Se você travar',
    BookLine.tip1 =>
      'Use um lápis. Escreva uma letra em um quadrado quando tiver '
          'certeza e faça um xis pequeno em um quadrado onde ninguém pode '
          'ficar.',
    BookLine.tip2 =>
      'Comece pelas afirmações que deixam poucos quadrados, como as que '
          'indicam um objeto, uma linha e uma coluna ao mesmo tempo ou uma '
          'área pequena.',
    BookLine.tip3 =>
      'Assim que colocar alguém, marque com um xis os outros quadrados '
          'da linha e da coluna dessa pessoa.',
    BookLine.tip4 =>
      'Se só restar um quadrado possível em uma linha ou coluna, é ali '
          'que fica alguém ou o que está perdido.',
    BookLine.tip5 =>
      'Depois de colocar cada pessoa, releia uma afirmação. Uma '
          'afirmação que dizia pouco no começo pode agora deixar um único '
          'quadrado.',
    BookLine.tip6 =>
      'Se uma afirmação diz que alguém estava sozinho, o que está '
          'perdido não estava na área dessa pessoa.',
    BookLine.wordsTitle => 'O que as palavras querem dizer',
    BookLine.wordsNote =>
      'Um sinal de certo em um quadrado colorido indica que a afirmação '
          'permite ficar ali. Um xis vermelho marca um quadrado que não '
          'conta. Uma letra dentro de um círculo indica que alguém já foi '
          'colocado ali.',
    BookLine.seeTitle => 'O que você vai ver na grade',
    BookLine.canBeOnTitle => 'Dá para ficar nestes',
    BookLine.canBeOnNote =>
      'Uma afirmação pode dizer que alguém estava em um deles.',
    BookLine.nobodyOnTitle => 'Ninguém pode ficar nestes',
    BookLine.nobodyOnNote =>
      'Eles ocupam o quadrado inteiro. Dá para ficar ao lado de um deles.',
    BookLine.doorsTitle => 'Portas e janelas',
    BookLine.doorsNote => 'Ficam nas paredes. Quem está no quadrado ao lado de uma delas está em frente a ela.',
    BookLine.areasTitle => 'As áreas',
    BookLine.areasNote =>
      'Nem toda grade tem todas as áreas. O nome de cada área fica em uma '
          'plaquinha.',
    BookLine.practice => 'Teste suas ideias aqui',
    BookLine.solution => 'Solução',
    BookLine.solutions => 'Soluções',
    BookLine.notes => 'Anotações',
    BookLine.promoSpread => 'Afirmações à esquerda, grade à direita',
    BookLine.promoSpreadSub =>
      'Leia o que todos dizem. Descubra onde cada um estava.',
    BookLine.promoLearn => 'Aprenda em cinco minutos',
    BookLine.promoLearnSub =>
      'As regras em uma página, cada palavra com uma imagem.',
    BookLine.promoWords => 'Cada palavra tem um só sentido',
    BookLine.promoWordsSub =>
      'Ao lado, acima, sozinho: uma grade pequena ilustra cada '
          'expressão.',
    BookLine.promoLevelsSub =>
      'Do nível muito fácil ao mais difícil, capítulo por capítulo.',
    BookLine.promoSolutions => 'Soluções incluídas',
    BookLine.promoSolutionsSub =>
      'Cada caso tem exatamente uma resposta, conferida por computador.',
    BookLine.promoGet => 'O que você recebe',
    BookLine.promoGetSub =>
      'Imprima as páginas que quiser, quantas vezes quiser.',
    BookLine.promoFormats => 'PDF em A4 e PDF em US Letter',
    BookLine.promoHowTo => 'Como jogar e um glossário ilustrado',
    BookLine.promoAtBack => 'Todas as soluções no final',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'páginas {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'Código para o app {code}',
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of the "stuck" heading; the tip of the book code until then.
    BookLine.stuckApp =>
      'No app, uma pista guia você pelo caso na grade, passo a passo, com o '
          'motivo de cada passo. Este livro mostra só as grades resolvidas, a '
          'partir da página {page}. Saiba mais em jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent. Portugal
    // says the same.
    BookLine.examples => 'Exemplos',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    // Portugal says the edition, the rights and the fonts the same.
    BookLine.firstEdition => 'Primeira edição, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'Os casos correspondem à versão {version} do app. Saiba mais sobre o '
          'app no nosso site.',
    BookLine.rights => '© {year} Jini Solutions. Todos os direitos reservados.',
    BookLine.noCopy =>
      'Exceto nos casos previstos em lei, nenhuma parte deste livro pode ser '
          'reproduzida, armazenada em sistema de recuperação ou transmitida, '
          'de qualquer forma ou por qualquer meio, sem a autorização prévia, '
          'por escrito, da editora.',
    BookLine.pdfLicence =>
      'Este PDF é licenciado para seu uso pessoal e não comercial. Você pode '
          'imprimir quantas cópias quiser para uso próprio. Você não pode '
          'compartilhar, vender nem distribuir o arquivo ou suas páginas, em '
          'formato digital ou impresso.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "Uma afirmação falsa". Portugal
    // says the same (ptPtBookLine leaves it).
    BookLine.liarExample =>
      'Ben disse que estava na **linha 4**. Ele está na linha 3, então a '
          'afirmação dele é a **falsa**.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Enigmas de lógica com tesouros perdidos',
      // Owner, 2026-12-10 (TODO 315): not only about the mouse. Portugal
      // says the same (ptPtBookModeLine leaves it).
      Mode.cat => 'Enigmas de lógica com gatos',
      Mode.christmas => 'Enigmas de lógica de Natal',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        'Algo se perdeu. Cada um diz onde estava. Um deles achou.',
      Mode.cat => 'Cada gato diz onde estava. Um deles achou o ratinho.',
      Mode.christmas =>
        'Algo se perdeu na véspera de Natal. Cada um diz onde estava. Quem '
            'achou?',
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Algumas afirmações ajudam a descartar lugares onde o que está '
            'perdido poderia estar. Você pode usá-las antes de colocar todo '
            'mundo.',
      Mode.cat =>
        'Algumas afirmações ajudam a descartar lugares onde o ratinho ou '
            'o que estiver escondido poderia estar. Você pode usá-las antes '
            'de colocar todos os gatos.',
      Mode.christmas =>
        'Algumas afirmações ajudam a descartar lugares onde o que está '
            'perdido poderia estar. Você pode usá-las antes de colocar todos '
            'os personagens.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Leia.** O cartão de cada pessoa traz as afirmações dela. Todas '
            'são verdadeiras, a não ser que o caso diga que exatamente uma é '
            'falsa.',
      Mode.cat =>
        '**Leia.** O cartão de cada gato traz as afirmações dele. Todas '
            'são verdadeiras, a não ser que o caso diga que exatamente uma é '
            'falsa.',
      Mode.christmas =>
        '**Leia.** Cada personagem tem um cartão com as próprias afirmações. Todas '
            'são verdadeiras, a não ser que o caso diga que exatamente uma é '
            'falsa.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Coloque.** Ponha cada pessoa em um quadrado. **Nunca duas** '
            'pessoas na mesma linha ou na mesma coluna. Confira as listas de '
            'objetos do caso: em alguns objetos dá para ficar; outros '
            'bloqueiam o quadrado.',
      Mode.cat =>
        '**Coloque.** Ponha cada gato em um quadrado. **Nunca dois** '
            'gatos na mesma linha ou na mesma coluna. Confira as listas de '
            'objetos do caso: os gatos podem ficar em alguns objetos; outros '
            'bloqueiam o quadrado. Os gatos não entram na água.',
      Mode.christmas =>
        '**Coloque.** Ponha cada personagem em um quadrado. **Nunca dois** '
            'personagens na mesma linha ou na mesma coluna. Confira as listas de '
            'objetos do caso: em alguns objetos dá para ficar; outros '
            'bloqueiam o quadrado.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Descubra.** **O que está perdido** não tem cartão próprio. '
            'Depois que você colocar todo mundo, sobram uma linha e uma '
            'coluna sem ninguém. O que está perdido fica no quadrado onde '
            'elas se cruzam. Nessa área há exatamente uma pessoa. Foi ela '
            'quem **achou** o que estava perdido.',
      Mode.cat =>
        '**Descubra.** O **ratinho**, ou o que mais estiver escondido ou '
            'perdido, não tem cartão próprio. Depois que você colocar todos '
            'os gatos, sobram uma linha e uma coluna sem nenhum gato. O que '
            'você procura fica no quadrado onde elas se cruzam. Nessa área há '
            'exatamente um gato. Foi esse gato que **achou** o que você '
            'procura.',
      Mode.christmas =>
        '**Descubra.** O que está **perdido** não tem cartão próprio. '
            'Depois que você colocar todos os personagens, sobram uma linha e '
            'uma coluna sem nenhum personagem. O que está perdido fica no '
            'quadrado onde elas se cruzam. Nessa área há exatamente um '
            'personagem. Foi esse personagem que **achou** o que estava '
            'perdido.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'Nesta grade 3×3, Anna está na linha 1 e na coluna 2, e Ben está '
            'na linha 3 e na coluna 1. Sobram a linha 2 e a coluna 3: o rubi '
            'fica onde elas se cruzam. Ben está na mesma área que o rubi, mas '
            'Anna não. Foi Ben quem achou o rubi.',
      Mode.cat =>
        'Nesta grade 3×3, Anna está na linha 1 e na coluna 2, e Ben está '
            'na linha 3 e na coluna 1. Sobram a linha 2 e a coluna 3: o '
            'ratinho fica onde elas se cruzam. Ben está na mesma área que o '
            'ratinho, mas Anna não. Foi Ben quem achou o ratinho.',
      Mode.christmas =>
        'Nesta grade 3×3, Juniper está na linha 1 e na coluna 2, e Tinsel '
            'está na linha 3 e na coluna 1. Sobram a linha 2 e a coluna 3: a '
            'estrela fica onde elas se cruzam. Tinsel está na mesma área que '
            'a estrela, mas Juniper não. Foi Tinsel quem achou a estrela.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna diz que estava na **coluna 2**. A afirmação dela permite os '
            'três quadrados com sinal de certo e nenhum outro. Leia assim cada '
            'cartão.',
      Mode.christmas =>
        'Juniper diz que estava na **coluna 2**. A afirmação dela permite os '
            'três quadrados com sinal de certo e nenhum outro. Leia assim cada '
            'cartão.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna também diz que estava na **Cozinha**, a linha de cima. Só um '
            'quadrado fica ao mesmo tempo na coluna 2 e na Cozinha, então ela '
            'vai para lá. Marque com um xis os outros quadrados da linha e da '
            'coluna dela: ninguém mais pode ficar neles.',
      Mode.cat =>
        'Anna também diz que estava na **Cozinha**, a linha de cima. Só um '
            'quadrado fica ao mesmo tempo na coluna 2 e na Cozinha, então ela '
            'vai para lá. Marque com um xis os outros quadrados da linha e da '
            'coluna dela: nenhum outro gato pode ficar neles.',
      Mode.christmas =>
        'Juniper também diz que estava na **Cozinha**, a linha de cima. Só '
            'um quadrado fica ao mesmo tempo na coluna 2 e na Cozinha, então '
            'ela vai para lá. Marque com um xis os outros quadrados da linha e '
            'da coluna dela: nenhum outro personagem pode ficar neles.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective => 'No máximo uma pessoa por linha e por coluna.',
      Mode.cat => 'No máximo um gato por linha e por coluna.',
      Mode.christmas => 'No máximo um personagem por linha e por coluna.',
    },
    // Per story (owner, 2026-12-09, B4). Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Dá para ficar em:',
      Mode.cat => 'Os gatos podem ficar em:',
      Mode.christmas => 'Os personagens podem ficar em:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Ninguém pode ficar em:',
      Mode.cat => 'Nenhum gato pode ficar em:',
      Mode.christmas => 'Nenhum personagem pode ficar em:',
    },
  };

  @override
  String bookCase(int number) => 'Caso $number';

  @override
  String bookChapter(int number) => 'Capítulo $number';

  @override
  String bookPage(String page) => 'página $page';

  @override
  String bookPageAfter(String page) => ': página $page.';

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? '$squares quadrados'
      : '$squares ou $most quadrados';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '$cases ${cases == 1 ? 'caso' : 'casos'}  ·  '
      '$places ${places == 1 ? 'lugar' : 'lugares'}  ·  de $from a $to';

  /// "Quem achou o rubi?" ("encontrou" in Portugal: [findDid]).
  @override
  String bookAsk(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    return 'Quem ${findDid(find)} ${aCoisa(find)}?';
  }

  @override
  String bookVolume(int number) => 'Volume $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142).
  @override
  String bookEdition(int number) => 'Edição $number';

  @override
  String bookLanguage() => 'Português (Brasil)';

  @override
  String bookPromoCover(int cases, int places) =>
      '$cases ${cases == 1 ? 'caso' : 'casos'}  ·  '
      '$places ${places == 1 ? 'lugar' : 'lugares'}  ·  A4 e Letter';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${pages == 1 ? 'página' : 'páginas'}, todas coloridas';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '$cases ${cases == 1 ? 'caso' : 'casos'} em $chapters '
      '${chapters == 1 ? 'capítulo' : 'capítulos'}';

  @override
  String bookFromTo(String from, String to) => 'De $from a $to';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'As colunas e as linhas têm **números** escritos abaixo e à '
            'esquerda da grade. As colunas são numeradas da esquerda para a direita, e as '
            'linhas, de cima para baixo. Você identifica cada quadrado pelos '
            'dois números: **coluna 3, linha 2**. Em cada linha e em cada '
            'coluna pode haver no máximo uma pessoa.',
      Mode.cat =>
        'As colunas e as linhas têm **números** escritos abaixo e à '
            'esquerda da grade. As colunas são numeradas da esquerda para a direita, e as '
            'linhas, de cima para baixo. Você identifica cada quadrado pelos '
            'dois números: **coluna 3, linha 2**. Em cada linha e em cada '
            'coluna pode haver no máximo um gato.',
      Mode.christmas =>
        'As colunas e as linhas têm **números** escritos abaixo e à '
            'esquerda da grade. As colunas são numeradas da esquerda para a direita, e as '
            'linhas, de cima para baixo. Você identifica cada quadrado pelos '
            'dois números: **coluna 3, linha 2**. Em cada linha e em cada '
            'coluna pode haver no máximo um personagem.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'Não conte quem fala. Se a afirmação diz que o rubi também entra '
            'na contagem, conte o rubi junto com as outras pessoas da área. '
            'Se ela cita um grupo, como as pessoas de chapéu, conte só esse '
            'grupo. **Exatamente 1 outro** quer dizer um só, sem contar quem '
            'fala.',
      Mode.cat =>
        'Não conte quem fala. Se a afirmação diz que o ratinho também '
            'entra na contagem, conte o ratinho junto com os outros gatos da '
            'área. Se ela cita um grupo, como os gatos de chapéu, conte só '
            'esse grupo. **Exatamente 1 outro** quer dizer um só, sem contar '
            'quem fala.',
      Mode.christmas =>
        'Não conte quem fala. Se a afirmação diz que a estrela também '
            'entra na contagem, conte a estrela junto com os outros '
            'personagens da área. Se ela cita um grupo, como os personagens de '
            'chapéu, conte só '
            'esse grupo. **Exatamente 1 outro** quer dizer um só, sem contar '
            'quem fala.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'Quem fala é a única pessoa que se encaixa na descrição da '
            'afirmação. Se a afirmação também diz que o que está perdido não '
            'se encaixa, leve isso em conta.',
      Mode.cat =>
        'Quem fala é o único gato que se encaixa na descrição da '
            'afirmação. Se a afirmação também diz que o ratinho não se '
            'encaixa, leve isso em conta.',
      Mode.christmas =>
        'Quem fala é o único personagem que se encaixa na descrição da '
            'afirmação. Se a afirmação também diz que o que está perdido não '
            'se encaixa, leve isso em conta.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'Uma afirmação no quadro acima das cartas fala de todos e é '
            'sempre verdadeira. Leia a afirmação para saber quem ou o que '
            'entra na contagem.',
      Mode.cat =>
        'Uma afirmação no quadro acima das cartas fala de todos e é '
            'sempre verdadeira. Leia a afirmação para saber quem ou o que '
            'entra na contagem.',
      Mode.christmas =>
        'Uma afirmação no quadro acima das cartas fala de todos e é '
            'sempre verdadeira. Leia a afirmação para saber quem ou o que '
            'entra na contagem.',
    },
    _ => null,
  };
}

/// The book lines Portugal says its own way ("tu", "grelha", "visto",
/// "cruz", "rato"); null where Brazil's line is Portugal's too.
String? ptPtBookLine(BookLine line) => switch (line) {
  BookLine.contents => 'Índice',
  BookLine.stuck => 'Quando não souberes como avançar',
  BookLine.tip1 =>
    'Usa um lápis. Escreve uma letra num quadrado quando tiveres a '
        'certeza e marca com uma cruz pequena os quadrados onde ninguém '
        'pode ficar.',
  BookLine.tip2 =>
    'Começa pelas afirmações que deixam poucos quadrados possíveis: '
        'as que indicam um objeto, uma linha e uma coluna em conjunto ou '
        'uma área pequena.',
  BookLine.tip3 =>
    'Assim que colocares alguém, risca os outros quadrados da linha e '
        'da coluna dessa pessoa.',
  BookLine.tip4 =>
    'Se numa linha ou coluna só restar um quadrado possível, é aí que '
        'fica alguém ou o que está perdido.',
  BookLine.tip5 =>
    'Volta a ler uma afirmação sempre que colocares alguém. Uma '
        'afirmação que dizia pouco no início pode agora deixar um único '
        'quadrado possível.',
  BookLine.tip6 =>
    'Se uma afirmação disser que alguém estava sozinho, o que está '
        'perdido não estava na área dessa pessoa.',
  BookLine.wordsNote =>
    'Um quadrado com fundo colorido e um visto é um quadrado que a '
        'afirmação permite. Uma cruz vermelha indica que o quadrado não '
        'conta. Uma letra dentro de um círculo indica que já colocaste '
        'alguém nesse quadrado.',
  BookLine.wordsTitle => 'O que significam as palavras',
  BookLine.seeTitle => 'O que vais ver na grelha',
  BookLine.canBeOnTitle => 'Podes ficar nestes',
  BookLine.canBeOnNote =>
    'Uma afirmação pode dizer que alguém estava num deles.',
  BookLine.nobodyOnNote =>
    'Ocupam o quadrado inteiro. Podes ficar ao lado de um deles.',
  BookLine.doorsNote => 'Estão nas paredes. Quem está no quadrado ao lado de uma delas está em frente a ela.',
  BookLine.areasNote =>
    'Nem todas as áreas aparecem em todas as grelhas. O nome de cada área '
        'está numa etiqueta.',
  BookLine.practice => 'Experimenta aqui as tuas ideias',
  BookLine.notes => 'Notas',
  BookLine.promoSpread => 'Afirmações à esquerda, grelha à direita',
  BookLine.promoSpreadSub =>
    'Lê o que todos dizem. Descobre onde cada um estava.',
  BookLine.promoLearn => 'Aprende a jogar em cinco minutos',
  BookLine.promoLearnSub =>
    'As regras numa página e uma imagem para cada palavra.',
  BookLine.promoWordsSub =>
    'Ao lado, acima, sozinho: uma pequena grelha ilustra cada '
        'expressão.',
  BookLine.promoSolutionsSub =>
    'Cada caso tem uma única resposta, verificada por computador.',
  BookLine.promoGet => 'O que recebes',
  BookLine.promoGetSub =>
    'Imprime as páginas que quiseres, quantas vezes quiseres.',
  BookLine.promoAtBack => 'Todas as soluções no fim',
  BookLine.appCode => 'Código para a app {code}',
  // Agent draft (2026-12-12), read by nobody fluent.
  BookLine.appVersion =>
    'Os casos correspondem à versão {version} da app. Sabe mais sobre a '
        'app no nosso site.',
  // Agent drafts (2026-12-10, TODO 296 and 298), read by nobody fluent.
  BookLine.stuckApp =>
    'Na app, uma pista guia-te pelo caso na grelha, passo a passo, com o '
        'motivo de cada passo. Este livro mostra apenas as grelhas resolvidas, '
        'a partir da página {page}. Sabe mais em jini.solutions/ruby.',
  BookLine.noCopy =>
    'Salvo nos casos previstos na lei, nenhuma parte deste livro pode ser '
        'reproduzida, armazenada num sistema de recuperação ou transmitida, '
        'por qualquer forma ou por qualquer meio, sem autorização prévia, por '
        'escrito, do editor.',
  BookLine.pdfLicence =>
    'Este PDF é licenciado para o teu uso pessoal e não comercial. Podes '
        'imprimir quantas cópias quiseres para uso próprio. Não podes '
        'partilhar, vender nem distribuir o ficheiro ou as suas páginas, em '
        'formato digital ou impresso.',
  _ => null,
};

/// The story lines Portugal says its own way: "encontrou", the "rato";
/// null where Brazil's line is Portugal's too.
String? ptPtBookModeLine(BookModeLine line, Mode mode) => switch (line) {
  BookModeLine.sub => switch (mode) {
    Mode.detective => 'Enigmas de lógica: o tesouro perdido',
    // Brazil's "Enigmas de lógica com gatos" (owner, 2026-12-10, TODO 315).
    Mode.cat => null,
    Mode.christmas => null,
  },
  BookModeLine.story => switch (mode) {
    Mode.detective =>
      'Algo se perdeu. Cada um diz onde estava. Um deles encontrou-o.',
    Mode.cat => 'Cada gato diz onde estava. Um deles encontrou o rato.',
    Mode.christmas =>
      'Algo se perdeu na véspera de Natal. Cada um diz onde estava. Quem o '
          'encontrou?',
  },
  BookModeLine.lastTip => switch (mode) {
    Mode.detective =>
      'Algumas afirmações ajudam a reduzir o número de quadrados onde o '
          'que está perdido pode estar. Podes usá-las antes de colocar toda '
          'a gente.',
    Mode.cat =>
      'Algumas afirmações ajudam a reduzir o número de quadrados onde '
          'pode estar o rato ou o que estiver escondido. Podes usá-las '
          'antes de colocar todos os gatos.',
    Mode.christmas =>
      'Algumas afirmações ajudam a reduzir o número de quadrados onde o '
          'que está perdido pode estar. Podes usá-las antes de colocar '
          'todas as personagens.',
  },
  BookModeLine.step1 => switch (mode) {
    Mode.detective =>
      '**Lê.** As afirmações de cada pessoa estão no seu cartão. São '
          'todas verdadeiras, a não ser que o caso diga que exatamente uma '
          'é falsa.',
    Mode.cat =>
      '**Lê.** As afirmações de cada gato estão no seu cartão. São '
          'todas verdadeiras, a não ser que o caso diga que exatamente uma '
          'é falsa.',
    Mode.christmas =>
      '**Lê.** As afirmações de cada personagem estão no seu cartão. São '
          'todas verdadeiras, a não ser que o caso diga que exatamente uma '
          'é falsa.',
  },
  BookModeLine.step2 => switch (mode) {
    Mode.detective =>
      '**Coloca.** Põe cada pessoa num quadrado. **Nunca duas** pessoas '
          'na mesma linha ou na mesma coluna. Vê as listas de objetos do '
          'caso: em alguns pode ficar alguém; outros bloqueiam os quadrados '
          'onde estão.',
    Mode.cat =>
      '**Coloca.** Põe cada gato num quadrado. **Nunca dois** gatos na '
          'mesma linha ou na mesma coluna. Vê as listas de objetos do caso: '
          'um gato pode ficar em alguns; outros bloqueiam os quadrados onde '
          'estão. Nenhum gato entra na água.',
    Mode.christmas =>
      '**Coloca.** Põe cada personagem num quadrado. **Nunca duas** '
          'personagens na mesma linha ou na mesma coluna. Vê as listas de objetos do '
          'caso: em alguns pode ficar alguém; outros bloqueiam os quadrados '
          'onde estão.',
  },
  BookModeLine.step3 => switch (mode) {
    Mode.detective =>
      '**Descobre.** **O que está perdido** não tem cartão próprio. '
          'Depois de colocares toda a gente, sobram uma linha e uma coluna '
          'sem ninguém. Procura o que está perdido no quadrado onde se '
          'cruzam. Na área desse quadrado há exatamente uma pessoa, e foi '
          'ela quem o **encontrou**.',
    Mode.cat =>
      '**Descobre.** O **rato**, ou o que estiver escondido ou perdido, '
          'não tem cartão próprio. Depois de colocares todos os gatos, '
          'sobram uma linha e uma coluna sem gatos. Procura-o no quadrado '
          'onde se cruzam. Na área desse quadrado há exatamente um gato, e '
          'foi ele quem o **encontrou**.',
    Mode.christmas =>
      '**Descobre.** O que está **perdido** não tem cartão próprio. '
          'Depois de colocares todas as personagens, sobram uma linha e uma '
          'coluna sem personagens. Procura-o no quadrado onde se cruzam. Na '
          'área desse quadrado há exatamente uma personagem, e foi ela quem '
          'o **encontrou**.',
  },
  BookModeLine.example => switch (mode) {
    Mode.detective =>
      'Nesta grelha 3×3, a Anna está na linha 1 e na coluna 2, e o Ben '
          'na linha 3 e na coluna 1. Para o rubi sobram a linha 2 e a '
          'coluna 3. O rubi e o Ben estão na mesma área, e a Anna não: foi '
          'o Ben que o encontrou.',
    Mode.cat =>
      'Nesta grelha 3×3, a Anna está na linha 1 e na coluna 2, e o Ben '
          'na linha 3 e na coluna 1. Para o rato sobram a linha 2 e a '
          'coluna 3. O rato e o Ben estão na mesma área, e a Anna não: foi '
          'o Ben que o encontrou.',
    Mode.christmas =>
      'Nesta grelha 3×3, a Juniper está na linha 1 e na coluna 2, e o '
          'Tinsel na linha 3 e na coluna 1. Para a estrela sobram a linha 2 '
          'e a coluna 3. A estrela e o Tinsel estão na mesma área, e a '
          'Juniper não: foi o Tinsel que a encontrou.',
  },
  // The first two of the three examples (owner, 2026-12-10, TODO 295).
  // Agent draft, read by nobody fluent: "tu", "visto", "a Anna".
  BookModeLine.exampleRead => switch (mode) {
    Mode.detective || Mode.cat =>
      'A Anna diz que estava na **coluna 2**. A afirmação dela permite os '
          'três quadrados com um visto e nenhum outro. Lê assim cada cartão.',
    Mode.christmas =>
      'A Juniper diz que estava na **coluna 2**. A afirmação dela permite os '
          'três quadrados com um visto e nenhum outro. Lê assim cada cartão.',
  },
  BookModeLine.examplePlace => switch (mode) {
    Mode.detective =>
      'A Anna também diz que estava na **Cozinha**, a linha de cima. Só um '
          'quadrado está ao mesmo tempo na coluna 2 e na Cozinha, por isso é '
          'aí que ela fica. Risca os outros quadrados da linha e da coluna '
          'dela: mais ninguém pode lá ficar.',
    Mode.cat =>
      'A Anna também diz que estava na **Cozinha**, a linha de cima. Só um '
          'quadrado está ao mesmo tempo na coluna 2 e na Cozinha, por isso é '
          'aí que ela fica. Risca os outros quadrados da linha e da coluna '
          'dela: nenhum outro gato pode lá ficar.',
    Mode.christmas =>
      'A Juniper também diz que estava na **Cozinha**, a linha de cima. Só '
          'um quadrado está ao mesmo tempo na coluna 2 e na Cozinha, por isso '
          'é aí que ela fica. Risca os outros quadrados da linha e da coluna '
          'dela: nenhuma outra personagem pode lá ficar.',
  },
  BookModeLine.onePerLine => switch (mode) {
    Mode.detective => 'No máximo uma pessoa por linha e por coluna.',
    Mode.cat => 'No máximo um gato por linha e por coluna.',
    Mode.christmas => 'No máximo uma personagem por linha e por coluna.',
  },
  // Per story (owner, 2026-12-09, B4); "tu", the personagem feminine.
  BookModeLine.canBeOnLead => switch (mode) {
    Mode.detective => 'Podes ficar em:',
    Mode.cat => null,
    Mode.christmas => 'As personagens podem ficar em:',
  },
  BookModeLine.nobodyOnLead => switch (mode) {
    Mode.christmas => 'Nenhuma personagem pode ficar em:',
    _ => null,
  },
};

/// The book's own glossary texts in Portugal ("tu", "grelha", "rato";
/// 2026-12-08); pt_pt.dart reads them.
String? ptPtBookTermText(String id, Mode mode) => switch (id) {
  'rowcol' => switch (mode) {
    Mode.detective =>
      'As colunas e as linhas têm **números** por baixo e à esquerda da '
          'grelha: as '
          'colunas contam-se a partir da esquerda e as linhas a partir de '
          'cima. Cada quadrado identifica-se pelos dois números: **coluna '
          '3, linha 2**. Em cada linha e em cada coluna há no máximo uma '
          'pessoa.',
    Mode.cat =>
      'As colunas e as linhas têm **números** por baixo e à esquerda da '
          'grelha: as '
          'colunas contam-se a partir da esquerda e as linhas a partir de '
          'cima. Cada quadrado identifica-se pelos dois números: **coluna '
          '3, linha 2**. Em cada linha e em cada coluna há no máximo um '
          'gato.',
    Mode.christmas =>
      'As colunas e as linhas têm **números** por baixo e à esquerda da '
          'grelha: as '
          'colunas contam-se a partir da esquerda e as linhas a partir de '
          'cima. Cada quadrado identifica-se pelos dois números: **coluna '
          '3, linha 2**. Em cada linha e em cada coluna há no máximo uma '
          'personagem.',
  },
  'others' => switch (mode) {
    Mode.detective =>
      'Não contes quem fala. Se a afirmação disser que o rubi também '
          'entra na contagem, conta-o além das outras pessoas da área. Se a '
          'afirmação mencionar um grupo, como as pessoas de chapéu, conta '
          'só esse grupo. **Exatamente 1 outro** quer dizer que, sem contar '
          'quem fala, contas um só, nem mais nem menos.',
    Mode.cat =>
      'Não contes quem fala. Se a afirmação disser que o rato também '
          'entra na contagem, conta-o além dos outros gatos da área. Se a '
          'afirmação mencionar um grupo, como os gatos de chapéu, conta só '
          'esse grupo. **Exatamente 1 outro** quer dizer que, sem contar '
          'quem fala, contas um só, nem mais nem menos.',
    Mode.christmas =>
      'Não contes quem fala. Se a afirmação disser que a estrela também '
          'entra na contagem, conta-a além das outras personagens da área. '
          'Se a afirmação mencionar um grupo, como as personagens de chapéu, '
          'conta só '
          'esse grupo. **Exatamente 1 outro** quer dizer que, sem contar '
          'quem fala, contas um só, nem mais nem menos.',
  },
  'only' => switch (mode) {
    Mode.detective =>
      'Quem fala é a única pessoa que corresponde à descrição. Se a '
          'afirmação também disser que o que está perdido não corresponde à '
          'descrição, tem isso em conta.',
    Mode.cat =>
      'Quem fala é o único gato que corresponde à descrição. Se a '
          'afirmação também disser que o rato não corresponde à descrição, '
          'tem isso em conta.',
    Mode.christmas =>
      'Quem fala é a única personagem que corresponde à descrição. Se a '
          'afirmação também disser que o que está perdido não corresponde à '
          'descrição, tem isso em conta.',
  },
  'general' => switch (mode) {
    Mode.detective =>
      'Uma afirmação no quadro por cima das cartas das pessoas diz respeito a '
          'todos e é sempre verdadeira. Lê-a para saber quem ou o que deves '
          'contar.',
    Mode.cat =>
      'Uma afirmação no quadro por cima das cartas dos gatos diz respeito a '
          'todos e é sempre verdadeira. Lê-a para saber quem ou o que deves '
          'contar.',
    Mode.christmas =>
      'Uma afirmação no quadro por cima das cartas das personagens diz respeito a '
          'todos e é sempre verdadeira. Lê-a para saber quem ou o que deves '
          'contar.',
  },
  _ => null,
};
