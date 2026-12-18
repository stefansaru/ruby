/// Portuguese: the titles and explanations of the glossary. `**` marks
/// bold. Filled by [PtGlossary.termText]: `{V}` is the silent piece of the
/// story ("o que foi perdido", "o ratinho", "o que se perdeu"), `{um_dos}` is "uma
/// das pessoas" or "um dos gatos", `{um}` is "uma" or "um" to go with it.
///
/// Brazil's table is whole; Portugal's holds the entries that read
/// differently there ("tu" for "você", "grelha" for "grade", "num" for
/// "em um").
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
brGlossary = <String, (String, String)>{
  'rowcol': (
    'Linha e coluna',
    // ChatGPT review, 2026-12-07: a square is named by the two numbers, not
    // "tem o nome das duas" (as Portugal since 2026-12-06).
    'As colunas e as linhas têm **números**, escritos abaixo e à esquerda da grade: as colunas contam a partir da esquerda, e as linhas, a partir de cima. Cada quadrado é chamado pelos dois números: **coluna 3, linha 2**. Nunca há {dois} na mesma linha nem na mesma coluna.',
    // "Nunca há ... nem ..." (the coordinator under the owner's permission,
    // 2026-12-08, a tester's question: "Só uma das pessoas fica em cada
    // linha" read as if every row held one); as the grid card.
  ),
  'in': (
    'Em uma área',
    '**Na** Cozinha ou **no** Jardim: estar em uma área quer dizer estar em qualquer quadrado dela. As paredes grossas mostram onde a área termina, e o nome dela fica em uma plaquinha.',
  ),
  'on': (
    'Em um objeto',
    // ChatGPT + Gemini (second opinion), 2026-12-06: the inverted "pode
    // ficar alguém: uma cadeira" read awkwardly.
    'Estar **em** um objeto quer dizer estar no quadrado dele. Dá para ficar em um banquinho, em uma cama ou em um tapete. Outros objetos, como uma mesa, ocupam o quadrado inteiro. Ninguém pode ficar nesse quadrado.',
  ),
  'beside': (
    'Ao lado de',
    '**Ao lado de** um objeto quer dizer no quadrado logo acima, abaixo, à esquerda ou à direita dele, na mesma área; do outro lado da fronteira de uma área não conta. Um quadrado na diagonal também não conta. Quem está **em** um objeto comprido está nele, não ao lado dele.',
  ),
  'sides': (
    'Em exatamente N lados',
    'Conte os quadrados logo acima, abaixo, à esquerda e à direita, na mesma área, que têm o objeto. **Exatamente 2 lados** quer dizer dois deles: nem mais, nem menos.',
  ),
  'front': (
    'Em frente a',
    // ChatGPT review, 2026-12-07: Portugal's words of 2026-12-06, "em
    // frente à porta" and which two squares count.
    'Uma porta ou uma janela fica em um dos lados de um quadrado. Quem está nesse quadrado está **em frente à** porta ou à janela. Se a porta fica entre duas áreas, há um quadrado em frente à porta de cada lado.',
  ),
  'edge': (
    'Borda',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "pelo menos" keeps the
    // corners.
    'A **borda** é formada pelos quadrados que têm pelo menos um lado no contorno da grade.',
  ),
  'corner': (
    'Canto da grade',
    'Um **canto** da grade tem o contorno acima ou abaixo dele e também à esquerda ou à direita. Uma grade com um pedaço cortado tem mais de quatro cantos.',
  ),
  'areacorner': (
    'Canto de uma área',
    'Um **canto** de uma área tem uma parede acima ou abaixo dele e uma parede à esquerda ou à direita. O contorno da grade conta como parede.',
  ),
  'line': (
    'Na linha, na coluna',
    'Um objeto **na linha** está em outro quadrado da mesma linha. Paredes e distância não importam. Com a coluna é igual.',
  ),
  'see': (
    'Ver',
    'Olhe em linha reta para cima, para baixo, para a esquerda e para a direita. Você **vê** o primeiro objeto em cada direção. Qualquer objeto esconde o que está atrás dele. Uma parede barra a visão, a não ser que tenha uma janela ou uma porta aberta bem ali.',
  ),
  'above': (
    'Acima, abaixo',
    // ChatGPT review, 2026-12-07: "logo acima", not "a linha seguinte",
    // the next number, which is below.
    '**Em uma linha acima** quer dizer qualquer linha mais para cima na grade, em qualquer coluna. Não precisa ser a linha logo acima. Com **abaixo** é igual.',
  ),
  'left': (
    'À esquerda, à direita',
    '**Em uma coluna à esquerda** quer dizer qualquer coluna mais para a esquerda, em qualquer linha. Não precisa ser a coluna logo à esquerda. Com **à direita** é igual.',
  ),
  'both': (
    'Acima e à direita',
    'As duas coisas ao mesmo tempo: uma linha mais para cima **e** uma coluna mais para a direita. Qualquer distância em cada sentido, não só pela diagonal. Com os outros três pares é igual.',
  ),
  'exactly': (
    // 15 letters for a title of about 22 (30 until the ChatGPT + Gemini
    // review, 2026-12-06; the text still says "Exatamente").
    'Distância exata',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "é o contrário" left
    // a child unsure what is reversed. Read in Portugal too.
    '**Exatamente 2 linhas acima** fixa a distância em linhas e deixa a coluna livre. Se a afirmação dá a distância em colunas, ela deixa a linha livre.',
  ),
  'diagonal': (
    'Diagonal',
    'Na mesma **diagonal**: a mesma distância em linhas e em colunas.',
  ),
  'steps': (
    'Passos',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    'Os **passos** são quantas linhas para cima ou para baixo mais quantas colunas para a esquerda ou para a direita é preciso andar para ir de um quadrado ao outro. Duas linhas para baixo e uma coluna para o lado são 3 passos.',
  ),
  'samearea': (
    'Mesma área',
    'Uma **área** é tudo o que fica dentro das mesmas paredes grossas; o nome dela fica em uma plaquinha. Na **mesma área** quer dizer dentro das mesmas paredes, por mais longe que seja.',
  ),
  'alone': (
    'Sozinho, sozinha',
    '**Sozinho** ou **sozinha** quer dizer que não há mais ninguém na área, nem mesmo {V}.',
  ),
  'alonewith': (
    // 11 letters for about 22; the text gives both forms (ChatGPT + Gemini
    // review, 2026-12-06).
    'Sozinho com',
    // ChatGPT + Gemini (second opinion), 2026-12-06: not the bureaucratic
    // "os nomeados". Read in Portugal too.
    '**Sozinho com** alguém (ou **sozinha com** alguém) quer dizer que só estão na área quem fala e quem a afirmação cita.',
  ),
  'others': (
    'Outros na área',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059). "afirmação", the
    // one word for "statement", and "**Exatamente 1 outro**" as English
    // bolds it (ChatGPT + Gemini review, 2026-12-06). "incluindo" for
    // "também" (Gemini + ChatGPT (second opinion), 2026-12-06).
    // ChatGPT review, 2026-12-07: the opaque "por ele ou ela" told with a
    // group of the mode, {grupo}, as Portugal's.
    'Conte todos os outros que estão na área de quem fala. Conte também {V}, mas só quando a afirmação conta todos: nunca quando conta só um grupo, {grupo}. **Exatamente 1 outro** quer dizer um: nem dois, nem nenhum.',
  ),
  'only': (
    'O único, a única',
    'É verdade só para quem fala: para **mais ninguém**, nem para {V}.',
  ),
  'area': (
    'Área',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "grade", not "mapa",
    // and what makes the area the same.
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // Already "Uma área é uma parte da grade" (the English of 2026-12-08,
    // owner, input/6).
    'Uma área é uma parte da grade, como um cômodo ou um jardim. As paredes grossas marcam seus limites, e o nome fica em uma plaquinha.',
  ),
  'grid': (
    'Grade',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'O tabuleiro inteiro de quadrados. Nunca há {dois} na mesma linha ou na mesma coluna, e {thing} tem uma linha e uma coluna só suas. Alguns casos têm duas grades, cada uma com as suas próprias linhas e colunas.',
  ),
  'twogrids': (
    'Duas grades',
    'Alguns casos têm duas grades. Cada uma tem as suas linhas e colunas, e dentro dela nunca há {dois} na mesma linha nem na mesma coluna. Na **mesma grade** quer dizer que os dois estão em uma delas.',
  ),
  'position': (
    'Mesma posição',
    'A **mesma posição** em outra grade: o mesmo número de coluna e o mesmo número de linha, na outra grade.',
  ),
  'except': (
    'Todos, menos',
    'É verdade para todos os outros, {V} também, e **não** para quem fala.',
  ),
  'general': (
    'Afirmações sobre todos',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    // ChatGPT review, 2026-12-07: "que não é de ninguém" read as owned by
    // nobody; it is said by nobody.
    'Uma afirmação que ninguém diz fala de todos e é sempre verdadeira. Quando ela conta todos, conta também {V}.',
  ),
  'notouch': (
    'Sem vizinhos',
    'Uma regra de alguns casos: ninguém fica em um quadrado vizinho do de outro, **nem na diagonal**.',
  ),
  'liar': (
    'Uma afirmação falsa',  // owner, 2026-12-08: a statement, not a person
    'Uma regra de alguns casos: exatamente **uma** afirmação é falsa e todas as outras são verdadeiras. As afirmações que ninguém diz são sempre verdadeiras.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft; Portugal
  // says "num" and "numa" (below).
  'opendoor': (
    'Porta aberta',
    'Uma porta fica em um dos lados de um quadrado, em uma parede. Quem está nesse quadrado está em frente à porta. Ela está aberta: dá para ver através dela.',
  ),
  'closeddoor': (
    'Porta fechada',
    'Uma porta fica em um dos lados de um quadrado, em uma parede. Quem está nesse quadrado está em frente à porta. Ela está fechada: barra a visão como a parede.',
  ),
  'window': (
    'Janela',
    'Uma janela fica em um dos lados de um quadrado, em uma parede. Quem está nesse quadrado está em frente à janela. Dá para ver através dela.',
  ),
  // The card the word "door" of "in front of a door" opens (owner,
  // 2026-12-18: the door and the window of the statement tappable like
  // "in front of"; every door counts, open or closed, GEN-097).
  // Proposed copy, agent draft.
  'door': (
    'Porta',
    'Uma porta fica em um dos lados de um quadrado, em uma '
        'parede. Quem está nesse quadrado está em frente à porta. Aberta ou '
        'fechada, ela conta.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. Said with
  // {um_dos} and {dois}, so no word has to agree with "pessoa" or "gato";
  // Portugal's below.
  'tech_clue': (
    'Afirmação',
    'Uma afirmação sobre {um_dos} descarta todos os quadrados em que ela seria falsa. **Anna estava em uma cadeira**, e há duas cadeiras: Anna está em um desses dois quadrados.',
  ),
  'tech_single': (
    'Sobra um quadrado',
    'Quando sobra um só quadrado para {um_dos}, é ali que fica. Então mais ninguém pode estar na linha ou na coluna desse quadrado.',
  ),
  'tech_lastInLine': (
    'Último na linha',
    'Uma linha ou coluna que precisa ter alguém precisa de {um_dos}. Quando só sobra {um_dos} que pode estar ali, o lugar fica nessa linha ou coluna, e os outros quadrados que ainda tinha são descartados.',
  ),
  'tech_oneFreeSquare': (
    'Um quadrado livre',
    'Uma linha ou coluna que precisa ter alguém tem só um quadrado livre. Alguém está nele, mesmo antes de você saber quem, então mais ninguém pode estar na linha ou coluna que cruza esse quadrado.',
  ),
  'tech_intersection': (
    'Tudo alinhado',
    'Olhe os quadrados que sobram para {um_dos}. Se estão todos em uma coluna, essa coluna fica ocupada e mais ninguém pode estar nela. Se eles só se cruzam, um quadrado alinhado com todos eles fica descartado para todos os outros.',
  ),
  'tech_pair': (
    'Duas pessoas juntas',
    'Uma afirmação pode ligar {dois}: um acima do outro, na mesma área, a poucos passos. Um quadrado é descartado para um dos dois quando não deixa para o outro nenhum quadrado que combine com ele.',
  ),
  'tech_subset': (
    'Linhas compartilhadas',
    'Se {dois}, ou três, têm todos os quadrados que sobram em igual número de linhas, essas linhas ficam para esse grupo. Mais ninguém pode estar nelas. Com as colunas é igual.',
  ),
  'tech_counting': (
    'Contar',
    'Algumas afirmações contam: sozinho, com exatamente outros dois, exatamente um em uma cadeira. Quando a conta já fecha com certeza, mais ninguém pode estar ali; quando só podem estar ali os que bastam, ninguém pode faltar. A dica mostra a conta na plaquinha da área: **2 de 2**.',
  ),
  'tech_whatIf': (
    'Experimente e veja',
    'Suponha que {um_dos} está em um dos seus últimos quadrados e siga o que isso deixa. Se alguém ficar sem quadrado, uma linha ficar vazia ou uma conta não puder fechar, esse quadrado é descartado.',
  ),
  'tech_liarSplit': (
    'Uma afirmação é falsa',
    'Em um caso em que exatamente uma afirmação é falsa, teste cada afirmação por vez como a falsa, com todas as outras verdadeiras. Todos os testes menos um levam a algo impossível; o que sobra mostra a falsa.',
  ),
};

/// What Portugal reads differently.
const Map<String, (String title, String text)>
ptGlossary = <String, (String, String)>{
  'rowcol': (
    'Linha e coluna',
    // ChatGPT + Gemini (second opinion), 2026-12-06: not "tem o nome das
    // duas"; the rule of one per row as English says it.
    'As colunas e as linhas têm **números** por baixo e à esquerda da grelha: as colunas contam-se a partir da esquerda e as linhas a partir de cima. Cada quadrado identifica-se pelos dois números: **coluna 3, linha 2**. Nunca há {dois} na mesma linha nem na mesma coluna.',
    // As Brazil's (2026-12-08, a tester's question).
  ),
  'in': (
    'Numa área',
    '**Na** Cozinha ou **no** Jardim: estar numa área quer dizer estar em qualquer quadrado dela. As paredes grossas mostram onde a área acaba, e o nome dela está numa etiqueta.',
  ),
  // "numa etiqueta", as the area card (owner, 2026-12-09, R07).
  'samearea': (
    'Mesma área',
    'Uma **área** é tudo o que fica dentro das mesmas paredes grossas; o nome dela está numa etiqueta. Na **mesma área** quer dizer dentro das mesmas paredes, por mais longe que seja.',
  ),
  'on': (
    'Num objeto',
    'Estar **num** objeto quer dizer estar no quadrado dele. Em alguns objetos pode ficar alguém: um banquinho, uma cama, um tapete. Outros, como uma mesa, ocupam o quadrado inteiro e ninguém pode ficar ali.',
  ),
  'beside': (
    'Ao lado de',
    '**Ao lado de** um objeto quer dizer no quadrado logo acima, abaixo, à esquerda ou à direita dele, na mesma área; do outro lado da fronteira de uma área não conta. Um quadrado na diagonal também não conta. Quem está **num** objeto comprido está nele, não ao lado dele.',
  ),
  'sides': (
    'Em exatamente N lados',
    'Conta os quadrados logo acima, abaixo, à esquerda e à direita, na mesma área, que têm o objeto. **Exatamente 2 lados** quer dizer dois deles: nem mais, nem menos.',
  ),
  'front': (
    'Em frente a',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "em frente a ela" read
    // as Brazil's; which two squares count.
    'Uma porta ou uma janela fica num dos lados de um quadrado. Quem está nesse quadrado está **em frente à** porta ou à janela. Se a porta separar duas áreas, há um quadrado em frente à porta de cada lado.',
  ),
  'edge': (
    'Borda',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "pelo menos" keeps the
    // corners.
    // ChatGPT review, 2026-12-07: "A borda é", agreeing with its subject.
    'A **borda** é o conjunto dos quadrados que têm pelo menos um lado no contorno da grelha.',
  ),
  'corner': (
    'Canto da grelha',
    'Um **canto** da grelha tem o contorno acima ou abaixo dele e também à esquerda ou à direita. Uma grelha com um pedaço cortado tem mais de quatro cantos.',
  ),
  'areacorner': (
    'Canto de uma área',
    'Um **canto** de uma área tem uma parede acima ou abaixo dele e uma parede à esquerda ou à direita. O contorno da grelha conta como parede.',
  ),
  'line': (
    'Na linha, na coluna',
    'Um objeto **na linha** está noutro quadrado da mesma linha. As paredes e a distância não importam. Com a coluna é igual.',
  ),
  'see': (
    'Ver',
    // ChatGPT + Gemini (second opinion), 2026-12-06: "em linha reta", not
    // "a direito".
    'Olha em linha reta para cima, para baixo, para a esquerda e para a direita. **Vês** o primeiro objeto em cada direção. Qualquer objeto esconde o que está atrás dele. Uma parede tapa a vista, a não ser que tenha uma janela ou uma porta aberta mesmo ali.',
  ),
  'above': (
    'Acima, abaixo',
    // ChatGPT review, 2026-12-07: not "a linha seguinte", the next number.
    '**Numa linha acima** quer dizer qualquer linha mais para cima na grelha, em qualquer coluna. Não tem de ser a linha imediatamente acima. Com **abaixo** é igual.',
  ),
  'left': (
    'À esquerda, à direita',
    '**Numa coluna à esquerda** quer dizer qualquer coluna mais para a esquerda, em qualquer linha. Não tem de ser a coluna imediatamente à esquerda. Com **à direita** é igual.',
  ),
  'others': (
    'Outros na área',
    // "usa" (glasses are not "vestidos"), "afirmação" and "**Exatamente 1
    // outro**" (ChatGPT + Gemini review, 2026-12-06).
    // The opaque "conta por ele ou ela" told with a group of the mode,
    // {grupo} (ChatGPT + Gemini (second opinion), 2026-12-06).
    'Conta todos os outros que estão na área de quem fala. Conta também {V}, mas só quando a afirmação conta todos: nunca quando conta só um grupo, {grupo}. **Exatamente 1 outro** quer dizer um: nem dois, nem nenhum.',
  ),
  'area': (
    'Área',
    // ChatGPT + Gemini (second opinion), 2026-12-06: not "dentro de
    // paredes" nor "partilham-na".
    // ChatGPT review, 2026-12-07: "grelha", never "mapa" (owner's ruling).
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // "Uma área é uma parte da grelha" as the English of 2026-12-08
    // (owner, input/6); "Uma divisão ou zona da grelha" until then.
    'Uma área é uma parte da grelha, marcada por paredes grossas e com o nome numa etiqueta.',
  ),
  'grid': (
    'Grelha',
    // ChatGPT review, 2026-12-07: not "o tabuleiro inteiro de quadrados".
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'A grelha é o conjunto de todos os quadrados. Nunca há {dois} na mesma linha ou na mesma coluna, e {thing} tem uma linha e uma coluna só suas. Alguns casos têm duas grelhas, cada uma com as suas próprias linhas e colunas.',
  ),
  'twogrids': (
    'Duas grelhas',
    'Alguns casos têm duas grelhas. Cada uma tem as suas linhas e colunas, e dentro dela nunca há {dois} na mesma linha nem na mesma coluna. Na **mesma grelha** quer dizer que os dois estão numa delas.',
  ),
  'position': (
    'Mesma posição',
    'A **mesma posição** noutra grelha: o mesmo número de coluna e o mesmo número de linha, na outra grelha.',
  ),
  'general': (
    'Afirmações sobre todos',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    // ChatGPT + Gemini (second opinion), 2026-12-06: "sem nome" and
    // "entra na contagem", kept to the owner's "when it counts everyone".
    // ChatGPT review, 2026-12-07: "sem nome" read as unnamed; it is said
    // by nobody.
    'Uma afirmação que ninguém diz fala de todos e é sempre verdadeira. Quando conta todos, {V} também entra na contagem.',
  ),
  'notouch': (
    'Sem vizinhos',
    'Uma regra de alguns casos: ninguém fica num quadrado vizinho do de outro, **nem na diagonal**.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Porta aberta',
    'Uma porta fica num dos lados de um quadrado, numa parede. Quem está nesse quadrado está em frente à porta. Está aberta: vê-se através dela.',
  ),
  'closeddoor': (
    'Porta fechada',
    'Uma porta fica num dos lados de um quadrado, numa parede. Quem está nesse quadrado está em frente à porta. Está fechada: tapa a vista como a parede.',
  ),
  'window': (
    'Janela',
    'Uma janela fica num dos lados de um quadrado, numa parede. Quem está nesse quadrado está em frente à janela. Vê-se através dela.',
  ),
  // The card the word "door" of "in front of a door" opens (owner,
  // 2026-12-18: the door and the window of the statement tappable like
  // "in front of"; every door counts, open or closed, GEN-097).
  // Proposed copy, agent draft.
  'door': (
    'Porta',
    'Uma porta fica num dos lados de um quadrado, numa parede. '
        'Quem está nesse quadrado está em frente à porta. Aberta ou fechada, '
        'conta.',
  ),
  // The hint steps' cards as Portugal reads them ("tu", "num", "tem de",
  // "pista", "etiqueta", "bate certo"). Agent draft (2026-12-12), batch
  // 9/10 of 2026-12-11; no native speaker has read it.
  'tech_clue': (
    'Afirmação',
    'Uma afirmação sobre {um_dos} exclui todos os quadrados em que ela seria falsa. **A Anna estava numa cadeira**, e há duas cadeiras: a Anna está num desses dois quadrados.',
  ),
  'tech_lastInLine': (
    'Último na linha',
    'Uma linha ou coluna que tem de ter alguém precisa de {um_dos}. Quando só sobra {um_dos} que pode estar ali, o lugar fica nessa linha ou coluna, e os outros quadrados que ainda tinha são excluídos.',
  ),
  'tech_oneFreeSquare': (
    'Um quadrado livre',
    'Uma linha ou coluna que tem de ter alguém só tem um quadrado livre. Alguém está nele, mesmo antes de saberes quem, por isso mais ninguém pode estar na linha ou coluna que cruza esse quadrado.',
  ),
  'tech_intersection': (
    'Tudo alinhado',
    'Olha para os quadrados que sobram para {um_dos}. Se estão todos numa coluna, essa coluna fica ocupada e mais ninguém pode estar nela. Se só se cruzam, um quadrado alinhado com todos eles fica excluído para todos os outros.',
  ),
  'tech_pair': (
    'Duas pessoas juntas',
    'Uma afirmação pode ligar {dois}: um acima do outro, na mesma área, a poucos passos. Um quadrado fica excluído para um dos dois quando não deixa ao outro nenhum quadrado que bata certo com ele.',
  ),
  'tech_subset': (
    'Linhas partilhadas',
    'Se {dois}, ou três, têm todos os quadrados que sobram em igual número de linhas, essas linhas ficam para esse grupo. Mais ninguém pode estar nelas. Com as colunas é igual.',
  ),
  'tech_counting': (
    'Contar',
    'Algumas afirmações contam: sozinho, com exatamente outros dois, exatamente um numa cadeira. Quando a conta já fecha com certeza, mais ninguém pode estar ali; quando só podem estar ali os que bastam, ninguém pode faltar. A pista mostra a conta na etiqueta da área: **2 de 2**.',
  ),
  'tech_whatIf': (
    'Experimenta e vê',
    'Supõe que {um_dos} está num dos seus últimos quadrados e segue o que isso deixa. Se alguém ficar sem quadrado, uma linha ficar vazia ou uma conta não puder bater certo, esse quadrado é excluído.',
  ),
  'tech_liarSplit': (
    'Uma afirmação é falsa',
    'Num caso em que exatamente uma afirmação é falsa, testa cada afirmação à vez como a falsa, com todas as outras verdadeiras. Todos os testes menos um levam a algo impossível; o que sobra mostra a falsa.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent drafts (TODO 142): Brazil, and Portugal ("num"). The tree and the
/// bold "**In**" of English restored (ChatGPT + Gemini review, 2026-12-06;
/// Portugal: ChatGPT review + agent).
const String brOnCats =
    'Estar **em** um objeto quer dizer estar no quadrado dele. Um gato pode '
    // "estante grande", the large bookcase of the owner's ruling, not either
    // shelf (ChatGPT review, 2026-12-07).
    // "Estar em ... também conta como estar no objeto", the English "Being in
    // ... counts as being on it" (owner, 2026-12-08).
    'ficar em muitos objetos: um banquinho, uma estante grande, uma árvore. Estar '
    '**em** uma árvore, uma caixa ou um cesto também conta como estar no objeto. '
    // owner, 2026-12-06 (review walkthrough): a fireplace, not a table.
    'Outros, como uma lareira, ocupam o quadrado inteiro e nenhum gato pode '
    'ficar ali. Os gatos não entram na água.';
const String ptOnCats =
    'Estar **num** objeto quer dizer estar no quadrado dele. Um gato pode '
    'ficar em muitos objetos: um banquinho, uma estante grande, uma árvore. Estar '
    '**numa** árvore, numa caixa ou num cesto também conta como estar no objeto. '
    // owner, 2026-12-06 (review walkthrough): a fireplace, not a table.
    'Outros, como uma lareira, ocupam o quadrado inteiro e nenhum gato pode '
    'ficar ali. Os gatos não entram na água.';

mixin PtGlossary on WordingBase {
  /// The entry of term [id] in this country.
  (String, String) glossaryEntry(String id) => brGlossary[id]!;

  /// True where "personagem", the Christmas cast's word, is feminine
  /// (Portugal); `PtCommon` holds it.
  bool get personagemFem;

  @override
  String termTitle(String id) => glossaryEntry(id).$1;

  @override
  String termText(String id, Mode mode) =>
      // The plainer four of 2026-12-08, in the game and the books alike.
      plainTermText(id, mode) ??
      (id == 'on' && mode == Mode.cat ? onCats : glossaryEntry(id).$2)
      // The find as a thing (the Grid card, item 310, 2026-12-11).
      .replaceAll('{thing}', switch (mode) {
        Mode.detective => 'a coisa perdida',
        Mode.cat => 'a coisa escondida',
        Mode.christmas => 'a coisa perdida',
      })
      .replaceAll('{V}', switch (mode) {
        // "what was lost" (owner, 2026-12-07, problems 109 and 110; "o
        // que foi roubado" from 2026-12-02, GEN-059). Agent draft, TODO 142.
        Mode.detective => 'o que foi perdido',
        // "what was hidden" (owner, 2026-12-02; "o ratinho" until then).
        // "or lost": owner, 2026-12-06 (review walkthrough).
        Mode.cat => 'o que foi escondido ou perdido',
        Mode.christmas => 'o que se perdeu',
      })
      .replaceAll(
        '{um_dos}',
        switch (mode) {
          Mode.detective => 'uma das pessoas',
          Mode.cat => 'um dos gatos',
          // owner, 2026-12-08: characters ("um dos amigos" until then).
          Mode.christmas =>
            personagemFem ? 'uma das personagens' : 'um dos personagens',
        },
      )
      .replaceAll(
        '{um}',
        mode == Mode.detective || (mode == Mode.christmas && personagemFem)
            ? 'uma'
            : 'um',
      )
      // A group a statement can count by, for Portugal's "others" card
      // (ChatGPT + Gemini (second opinion), 2026-12-06).
      .replaceAll('{grupo}', switch (mode) {
        Mode.detective => 'como as mulheres ou quem usa óculos',
        // "os gatos machos", not "os gatos", which is every cat; and a
        // look, not "só eles ou só elas" (ChatGPT review, 2026-12-07).
        Mode.cat => 'como os gatos machos, as gatas ou quem usa chapéu',
        Mode.christmas => 'como os meninos, as meninas ou quem usa chapéu',
      })
      .replaceAll('{dois}', switch (mode) {
        Mode.detective => 'duas pessoas',
        Mode.cat => 'dois gatos',
        Mode.christmas =>
          personagemFem ? 'duas personagens' : 'dois personagens',
      });

  /// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
  /// Agent draft (TODO 142). Portugal says "num".
  String get onCats => brOnCats;
}
