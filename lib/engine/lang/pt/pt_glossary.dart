/// Portuguese: the titles and explanations of the glossary. `**` marks
/// bold. Filled by [PtGlossary.termText]: `{V}` is the silent piece of the
/// story ("o que foi roubado", "o ratinho", "o que se perdeu"), `{um_dos}` is "uma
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
    'As colunas e as linhas têm **números**, escritos em volta da grade: as colunas a partir da esquerda, as linhas a partir de cima. Um quadrado tem o nome das duas: **coluna 3, linha 2**. Só {um_dos} fica em cada linha, e só {um} em cada coluna.',
  ),
  'in': (
    'Em uma área',
    '**Na** Cozinha ou **no** Jardim: estar em uma área quer dizer estar em qualquer quadrado dela. As paredes grossas mostram onde a área termina, e o nome dela está escrito na parede.',
  ),
  'on': (
    'Em um objeto',
    'Estar **em** um objeto quer dizer estar no quadrado dele. Em alguns objetos pode ficar alguém: uma cadeira, uma cama, um tapete. Outros, como uma mesa, ocupam o quadrado inteiro e ninguém pode ficar ali.',
  ),
  'beside': (
    'Ao lado de',
    '**Ao lado de** um objeto quer dizer no quadrado logo acima, abaixo, à esquerda ou à direita dele, na mesma área. Um quadrado na diagonal não conta. Um quadrado do outro lado de uma parede também não conta. Quem está **em** um objeto comprido está nele, não ao lado dele.',
  ),
  'sides': (
    'Em exatamente N lados',
    'Conte os quadrados logo acima, abaixo, à esquerda e à direita, na mesma área, que têm o objeto. **Exatamente 2 lados** quer dizer dois deles: nem mais, nem menos.',
  ),
  'front': (
    'Em frente a',
    'Uma porta ou uma janela fica em um dos lados de um quadrado. Quem está nesse quadrado está **em frente a** ela. Uma porta entre duas áreas tem um quadrado em frente de cada lado.',
  ),
  'edge': (
    'Borda',
    'A **borda** são todos os quadrados que têm um lado no contorno da grade.',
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
    'Olhe em linha reta para cima, para baixo, para a esquerda e para a direita. Você **vê** o primeiro objeto em cada direção. Qualquer objeto esconde o que está atrás dele. Uma parede barra a visão, a não ser que tenha uma porta ou uma janela bem ali.',
  ),
  'above': (
    'Acima, abaixo',
    '**Em uma linha acima** quer dizer qualquer linha mais para cima na grade, em qualquer coluna. Não precisa ser a linha seguinte. Com **abaixo** é igual.',
  ),
  'left': (
    'À esquerda, à direita',
    '**Em uma coluna à esquerda** quer dizer qualquer coluna mais para a esquerda, em qualquer linha. Não precisa ser a coluna seguinte. Com **à direita** é igual.',
  ),
  'both': (
    'Acima e à direita',
    'As duas coisas ao mesmo tempo: uma linha mais para cima **e** uma coluna mais para a direita. Qualquer distância em cada sentido, não só pela diagonal. Com os outros três pares é igual.',
  ),
  'exactly': (
    'Exatamente N linhas ou colunas',
    '**Exatamente 2 linhas acima** fixa a distância em linhas e deixa a coluna livre. Com colunas é o contrário.',
  ),
  'diagonal': (
    'Diagonal',
    'Na mesma **diagonal**: a mesma distância em linhas e em colunas.',
  ),
  'steps': (
    'Passos',
    'Os **passos** contam as linhas de distância mais as colunas de distância. Duas linhas para baixo e uma coluna para o lado são 3 passos.',
  ),
  'samearea': (
    'Mesma área',
    'Uma **área** é tudo o que fica dentro das mesmas paredes grossas; o nome dela está escrito na parede. Na **mesma área** quer dizer dentro das mesmas paredes, por mais longe que seja.',
  ),
  'alone': (
    'Sozinho, sozinha',
    '**Sozinho** ou **sozinha** quer dizer que não há mais ninguém na área, nem mesmo {V}.',
  ),
  'alonewith': (
    'Sozinho com, sozinha com',
    '**Sozinho com** alguém (ou **sozinha com** alguém) quer dizer que na área estão quem fala e os nomeados, e mais ninguém.',
  ),
  'others': (
    'Outros na área',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059).
    'Conte todos os outros que estão na área de quem fala, também {V}, mas só quando a frase conta todos: nunca quando conta por ele ou ela, ou pelo que alguém usa. **Exatamente 1** quer dizer um: nem dois, nem nenhum.',
  ),
  'only': (
    'O único, a única',
    'É verdade só para quem fala: para **mais ninguém**, nem para {V}.',
  ),
  'area': (
    'Área',
    'Um cômodo ou uma zona do mapa, dentro de paredes grossas, com o nome em uma etiqueta. Todos que estão na mesma área a compartilham.',
  ),
  'grid': (
    'Grade',
    'O tabuleiro inteiro de quadrados. Nunca há {dois} na mesma linha ou na mesma coluna. Alguns casos têm duas grades, cada uma com as suas próprias linhas e colunas.',
  ),
  'twogrids': (
    'Duas grades',
    'Alguns casos têm duas grades. Cada uma tem as suas linhas e colunas, e dentro dela só {um_dos} fica em cada linha e em cada coluna. Na **mesma grade** quer dizer que os dois estão em uma delas.',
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
    'Uma afirmação que não é de ninguém fala de todos e é sempre verdadeira. Ela conta {V} como qualquer outro.',
  ),
  'notouch': (
    'Sem vizinhos',
    'Uma regra de alguns casos: ninguém fica em um quadrado vizinho ao de outro, **nem na diagonal**.',
  ),
  'liar': (
    'Um mentiroso',
    'Uma regra de alguns casos: exatamente **uma** afirmação é falsa e todas as outras são verdadeiras. As afirmações que não são de ninguém são sempre verdadeiras.',
  ),
};

/// What Portugal reads differently.
const Map<String, (String title, String text)>
ptGlossary = <String, (String, String)>{
  'rowcol': (
    'Linha e coluna',
    'As colunas e as linhas têm **números**, escritos à volta da grelha: as colunas a partir da esquerda, as linhas a partir de cima. Um quadrado tem o nome das duas: **coluna 3, linha 2**. Só {um_dos} fica em cada linha, e só {um} em cada coluna.',
  ),
  'in': (
    'Numa área',
    '**Na** Cozinha ou **no** Jardim: estar numa área quer dizer estar em qualquer quadrado dela. As paredes grossas mostram onde a área acaba, e o nome dela está escrito na parede.',
  ),
  'on': (
    'Num objeto',
    'Estar **num** objeto quer dizer estar no quadrado dele. Em alguns objetos pode ficar alguém: uma cadeira, uma cama, um tapete. Outros, como uma mesa, ocupam o quadrado inteiro e ninguém pode ficar ali.',
  ),
  'beside': (
    'Ao lado de',
    '**Ao lado de** um objeto quer dizer no quadrado logo acima, abaixo, à esquerda ou à direita dele, na mesma área. Um quadrado na diagonal não conta. Um quadrado do outro lado de uma parede também não conta. Quem está **num** objeto comprido está nele, não ao lado dele.',
  ),
  'sides': (
    'Em exatamente N lados',
    'Conta os quadrados logo acima, abaixo, à esquerda e à direita, na mesma área, que têm o objeto. **Exatamente 2 lados** quer dizer dois deles: nem mais, nem menos.',
  ),
  'front': (
    'Em frente a',
    'Uma porta ou uma janela fica num dos lados de um quadrado. Quem está nesse quadrado está **em frente a** ela. Uma porta entre duas áreas tem um quadrado em frente de cada lado.',
  ),
  'edge': (
    'Borda',
    'A **borda** são todos os quadrados que têm um lado no contorno da grelha.',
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
    'Olha a direito para cima, para baixo, para a esquerda e para a direita. **Vês** o primeiro objeto em cada direção. Qualquer objeto esconde o que está atrás dele. Uma parede tapa a vista, a não ser que tenha uma porta ou uma janela mesmo ali.',
  ),
  'above': (
    'Acima, abaixo',
    '**Numa linha acima** quer dizer qualquer linha mais para cima na grelha, em qualquer coluna. Não tem de ser a linha seguinte. Com **abaixo** é igual.',
  ),
  'left': (
    'À esquerda, à direita',
    '**Numa coluna à esquerda** quer dizer qualquer coluna mais para a esquerda, em qualquer linha. Não tem de ser a coluna seguinte. Com **à direita** é igual.',
  ),
  'others': (
    'Outros na área',
    'Conta todos os outros que estão na área de quem fala, também {V}, mas só quando a frase conta todos: nunca quando conta por ele ou ela, ou pelo que alguém traz vestido. **Exatamente 1** quer dizer um: nem dois, nem nenhum.',
  ),
  'area': (
    'Área',
    'Uma divisão ou zona do mapa, dentro de paredes grossas, com o nome numa etiqueta. Todos os que estão na mesma área partilham-na.',
  ),
  'grid': (
    'Grelha',
    'O tabuleiro inteiro de quadrados. Nunca há {dois} na mesma linha ou na mesma coluna. Alguns casos têm duas grelhas, cada uma com as suas próprias linhas e colunas.',
  ),
  'twogrids': (
    'Duas grelhas',
    'Alguns casos têm duas grelhas. Cada uma tem as suas linhas e colunas, e dentro dela só {um_dos} fica em cada linha e em cada coluna. Na **mesma grelha** quer dizer que os dois estão numa delas.',
  ),
  'position': (
    'Mesma posição',
    'A **mesma posição** noutra grelha: o mesmo número de coluna e o mesmo número de linha, na outra grelha.',
  ),
  'general': (
    'Afirmações sobre todos',
    'Uma afirmação que não é de ninguém fala de todos e é sempre verdadeira. Conta {V} como qualquer outro.',
  ),
  'notouch': (
    'Sem vizinhos',
    'Uma regra de alguns casos: ninguém fica num quadrado vizinho ao de outro, **nem na diagonal**.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent drafts (TODO 142): Brazil, and Portugal ("num").
const String brOnCats =
    'Estar **em** um objeto quer dizer estar no quadrado dele. Um gato pode '
    'ficar em muitos objetos: uma cadeira, uma estante, uma árvore. Dentro de '
    'uma caixa ou de um cesto também conta como estar no objeto. Outros, como '
    'uma mesa, ocupam o quadrado inteiro e nenhum gato pode ficar ali. Os '
    'gatos não entram na água.';
const String ptOnCats =
    'Estar **num** objeto quer dizer estar no quadrado dele. Um gato pode '
    'ficar em muitos objetos: uma cadeira, uma estante, uma árvore. Dentro de '
    'uma caixa ou de um cesto também conta como estar no objeto. Outros, como '
    'uma mesa, ocupam o quadrado inteiro e nenhum gato pode ficar ali. Os '
    'gatos não entram na água.';

mixin PtGlossary on WordingBase {
  /// The entry of term [id] in this country.
  (String, String) glossaryEntry(String id) => brGlossary[id]!;

  @override
  String termTitle(String id) => glossaryEntry(id).$1;

  @override
  String termText(String id, Mode mode) =>
      (id == 'on' && mode == Mode.cat ? onCats : glossaryEntry(id).$2)
      .replaceAll('{V}', switch (mode) {
        // "what was stolen" (owner, 2026-12-02; GEN-059). Agent draft,
        // TODO 142.
        Mode.detective => 'o que foi roubado',
        // "what was hidden" (owner, 2026-12-02; "o ratinho" until then).
        Mode.cat => 'o que foi escondido',
        Mode.christmas => 'o que se perdeu',
      })
      .replaceAll(
        '{um_dos}',
        switch (mode) {
          Mode.detective => 'uma das pessoas',
          Mode.cat => 'um dos gatos',
          Mode.christmas => 'um dos amigos',
        },
      )
      .replaceAll('{um}', mode == Mode.detective ? 'uma' : 'um')
      .replaceAll('{dois}', switch (mode) {
        Mode.detective => 'duas pessoas',
        Mode.cat => 'dois gatos',
        Mode.christmas => 'dois amigos',
      });

  /// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
  /// Agent draft (TODO 142). Portugal says "num".
  String get onCats => brOnCats;
}
