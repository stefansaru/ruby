/// Portuguese (Brazil): the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included. A test fails when
/// a line is missing here or is no longer a line of the lessons.
///
/// The placeholders and their forms are explained at
/// `PtUi.lessonWord` (pt_ui.dart): `{A:S}` is a name at the start of a
/// sentence, `{A:de}` is "de Anna" ("da Anna" in Portugal), `{one:um}
/// {one}` is "uma pessoa" or "um gato", `sozinh{A:e}` agrees with A.
/// Never "ele" or "ela" for a placeholder: the same line is read with
/// three casts.
///
/// 2026-12-03: the lines follow the English changed by WORDS (tutorial
/// audit B) and the rows of output/tutorial_audit/findings_ptbr.md (C).
/// Agent drafts, not read by a native speaker (TODO 142).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> ptbrLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      'O primeiro caso',
  'The goal, the grid, the cards, and placing everyone':
      'O objetivo, a grade, as cartas e como colocar todo mundo',
  'The scene':
      'A cena',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      'Foi aqui que {V} sumiu. Paredes grossas dividem os quadrados em [[area|áreas]]. O nome de cada área fica em uma plaquinha.',
  'The cards':
      'As cartas',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: no comma before "e".
      'Cada um que estava aqui tem uma carta. O que a carta diz é verdade e mostra onde {one:esse} {one} estava.',
  'Your goal':
      'Seu objetivo',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Descubra o quadrado de cada um. Exatamente um deles estava sozinho com {V} em uma [[area|área]]: é {culprit:g}.',
  '{A} was on a stool':
  // ChatGPT review, 2026-12-07: the one chair is "a cadeira", as the card
  // says it (GEN-074).
      '{A:S} estava no banquinho',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.':
      'Estar **em** um objeto quer dizer estar no quadrado onde ele fica. Esta cena tem um banquinho só, na Cozinha.',
  'Place {A}':
      'Coloque {A}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'A carta {A:de} tem a moldura grossa: o próximo quadrado que você tocar será {A:de}. Toque no banquinho.',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      'No máximo um por linha e coluna',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Nunca há dois na mesma linha ou coluna. Mais ninguém pode ficar na linha ou na coluna {A:de}, por isso o jogo risca esses quadrados.',
  'Squares have names':
      'Os quadrados têm nome',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'As colunas e as linhas têm números: as colunas a partir da esquerda, as linhas a partir de cima. {A:S} está na **{sq:B2}**.',
  'Beside the flower bush':
      'Ao lado do arbusto florido',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.':
      '**Ao lado** quer dizer logo acima, abaixo, à esquerda ou à direita, na [[samearea|mesma área]]. Três quadrados ficam ao lado do arbusto florido.',
  'Place {B}':
      'Coloque {B}',
  '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.':
      '{B:S} estava ao lado de um arbusto florido e na **linha 1**. Só um dos três quadrados fica na linha 1.',
  'Place {C}':
      'Coloque {C}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C:S} estava na Entrada, na coluna 3. A Entrada tem um quadrado só na coluna 3.',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      'Ninguém diz onde {V} estava. Coloque primeiro todos os outros: {V} fica com o quadrado que sobrar.',
  'The last square':
      'O último quadrado',
  'Row 3 and column 1 are still free. They meet on one square.':
      'A linha 3 e a coluna 1 ainda estão livres. Elas se cruzam em um quadrado.',
  // ---- lesson-02 ----
  'The Controls':
      'Os controles',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Selecionar, tirar, sinais de certo e xis, dicas, recomeçar',
  'The buttons':
      'Os botões',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'Nesta lição você erra de propósito, desfaz o erro, pede uma dica e recomeça.',
  'The selected card':
      'A carta selecionada',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'A carta com a moldura grossa está **selecionada**: o próximo quadrado que você tocar vai para ela.',
  'Choose someone else':
      'Escolha outra carta',
  "You can place them in any order. Tap {C}'s card to select it.":
  // ChatGPT review, 2026-12-07: "colocar" wants its object.
      'Você pode colocá-los em qualquer ordem. Toque na carta {C:de} para selecioná-la.',
  'And back':
  // ChatGPT review, 2026-12-07: "E de volta" read as half a phrase. Read
  // in Portugal too.
      'De volta à carta anterior',
  "Tap {A}'s card.":
      'Toque na carta {A:de}.',
  '{A} was on a towel':
  // ChatGPT review, 2026-12-07: the one towel (GEN-074).
      '{A:S} estava na toalha',
  'There is one towel. Tap its square.':
      'Só há uma toalha. Toque no quadrado dela.',
  'The tick':
      'O sinal de certo',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
  // ChatGPT + Gemini review, 2026-12-06: "combina", the word of the mark.
      '{A:S} fica verde: é o quadrado certo. O sinal de certo verde mostra que a afirmação combina. Depois o jogo seleciona {one:o} {one:proximo} {one}.',
  'A mistake, on purpose':
      'Um erro de propósito',
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B:S} estava nos Morros, na linha 3. Mesmo assim, coloque {B} na linha 1: toque no quadrado iluminado.',
  'The red cross':
      'O xis vermelho',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B:S} fica vermelh{B:e}: é o quadrado errado. Esse quadrado fica nos Morros, por isso essa afirmação tem um sinal de certo. Mas não fica na linha 3, por isso a outra tem um xis vermelho.',
  'Take it back':
  // ChatGPT + Gemini review, 2026-12-06: "Tire de volta" was a calque.
      'Tire de lá',
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Toque em {B} na [[grid|grade]] para tirá-{B:lo} de lá.',
  'The right square':
      'O quadrado certo',
  'The Hills have one square in row 3. Tap it.':
      'Os Morros têm um quadrado só na linha 3. Toque nele.',
  'Stuck?':
  // ChatGPT + Gemini (second opinion), 2026-12-06: not the slang "Empacou?".
      'Precisa de ajuda?',
  'Tap the lightbulb at the top for hints.':
      'Toque na lâmpada lá em cima para ver dicas.',
  'The marks':
      'As marcas',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'A mark is a square left for {C}. The hint says why. Tap Next.':
  // ChatGPT + Gemini review, 2026-12-06: not "mapa" (the grid is the "grade").
  // ChatGPT review, 2026-12-07: a mark shows a square, as Portugal's.
      'Cada marca mostra um quadrado onde {C} ainda pode ficar. A dica diz por quê. Toque em Próximo.',
  'One green mark is left. Tap it.':
      'Sobrou uma marca verde. Toque nela.',
  'One more statement':
      'Mais uma afirmação',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      'A lâmpada na carta não abre a dica: ela revela mais uma afirmação verdadeira. Dá para resolver qualquer caso sem essas afirmações extras. Elas estão aí para quando você quiser uma ajudinha. Toque na lâmpada.',
  'Start again':
      'Recomeçar',
  'The round arrow clears the board. Tap it.':
      'A seta redonda limpa a grade. Toque nela.',
  'On your own':
      'Agora é com você',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Resolva este caso por conta própria. {TheV} fica por último, no quadrado que sobrar.',
  // ---- lesson-03 ----
  'On and Beside':
      'Em um objeto e ao lado',
  'Objects you can be on, objects that block, and what beside means':
  // ChatGPT + Gemini review, 2026-12-06 (76 letters, about 60).
      'Objetos onde ficar, objetos que bloqueiam e o que é ao lado',
  'Two kinds of objects':
      'Dois tipos de objetos',
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square: a fireplace, a potted plant. No {one} can be there.':
      'Em alguns objetos pode ficar {one:um} {one}: uma cama, um tapete redondo, um banquinho. Outros bloqueiam o quadrado: uma lareira, uma planta em vaso. Ninguém pode ficar ali.',
  'A wide object':
  // ChatGPT + Gemini (second opinion), 2026-12-06: wide, not big.
      'Um objeto largo',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
  // ChatGPT + Gemini review, 2026-12-06: this bed, now.
      'A cama ocupa dois quadrados. Quem está **na** cama está em um deles.',
  '{A} was on the bed':
      '{A:S} estava na cama',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
  // ChatGPT review, 2026-12-07: "da cama", not "dela"; the row said plainly.
      'Então {A} está em um dos dois quadrados da cama. Em qualquer um deles, {A} está na linha 1, e mais ninguém pode ficar nessa linha. Deixe {A} para depois.',
  '{C} was on the round rug':
      '{C:S} estava no tapete redondo',
  'There is one round rug. Tap it.':
      'Só há um tapete redondo. Toque nele.',
  'Beside the fireplace':
      'Ao lado da lareira',
  '{B} was **beside** a fireplace: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B:S} estava **ao lado** de uma lareira: logo à esquerda, à direita, acima ou abaixo dela, na [[samearea|mesma área]]. Na Cozinha, isso dá dois quadrados.',
  'Not through a wall':
      'Através da parede, não',
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
  // ChatGPT review, 2026-12-07: "não é ao lado" had no subject.
      'Estes dois quadrados também encostam na lareira, mas ficam em outras [[area|áreas]]. Como há uma parede no meio, nenhum dos dois fica ao lado da lareira.',
  'Not at a corner':
      'Na diagonal, não',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      'Estes dois só encostam na lareira por uma ponta. Para “ao lado de”, a diagonal nunca conta.',
  '{C} already has row 3, so the square in row 3 is out.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: not the calque "já tem a linha 3". Read in Portugal too.
      '{C:S} já está na linha 3. Por isso, o quadrado dessa linha está descartado.',
  'Now {A}':
      'Agora {A}',
  '{B} has column 2, so the right half of the bed is out.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: as the step before. Read in Portugal too.
      '{B:S} já está na coluna 2. Por isso, a metade direita da cama está descartada.',
  'One row and one column are left.':
      'Sobram uma linha e uma coluna.',
  // ---- lesson-04 ----
  'Rows and Columns':
      'Linhas e colunas',
  'Empty columns, a row that must hold someone, and clashes':
      'Colunas vazias, uma linha que precisa ter alguém e conflitos',
  'More columns than rows':
      'Mais colunas do que linhas',
  'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.':
      'Quatro linhas, cinco colunas, três {ones} e {V}. Cada linha tem exatamente um deles, e uma coluna fica vazia.',
  'Above the statements':
      'Acima das afirmações',
  'The game tells you this here, above the statements.':
      'O jogo diz isso aqui, acima das afirmações.',
  '{A} was beside a pig':
      '{A:S} estava ao lado de um porco',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      'O quadrado à esquerda do porco fica do outro lado de uma parede, por isso só o quadrado acima do porco está ao lado dele.',
  'Tap {sq:E3}.':
      'Toque na {sq:E3}.',
  'A row with one free square':
  // ChatGPT review + agent, 2026-12-06 (34 letters, about 30).
      'Linha com um só quadrado livre',
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
  // owner, 2026-12-06 (review walkthrough): Brazil's "frutinhas", as the
  // object (Portugal keeps "bagas", pt_lessons_pt.dart).
  // ChatGPT review, 2026-12-07: objects block squares, not the row; not
  // the unclear "um deles".
      'Os arbustos de frutinhas e as vacas bloqueiam todos os quadrados da linha 1, menos um. Como toda linha tem alguém ou {V}, esse quadrado tem que estar ocupado.',
  'Who is it?':
      'Quem é?',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
  // ChatGPT review, 2026-12-07: the deduction said, and no masculine "o
  // único" for whoever it turns out to be.
      'O único quadrado livre da linha 1 fica na coluna 3. {C:S} estava na coluna 3, então é {C} que fica nesse quadrado.',
  'Tap {sq:C1}.':
      'Toque na {sq:C1}.',
  'A clash, on purpose':
      'Um conflito de propósito',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B:S} estava ao lado de um poço: à esquerda, acima ou à direita dele. O quadrado acima dele está riscado, mas toque nele mesmo assim.',
  'Two in one row':
      'Dois na mesma linha',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: no comma splice.
      '{B:S} e {A} agora estão na linha 3. Isso não pode acontecer. {B} fica vermelh{B:e} porque está no quadrado errado.',
  'Tap {B} to lift {B:him} off.':
      'Toque em {B} para tirá-{B:lo} de lá.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the well.":
      'A linha 3 é {A:de} e a coluna 3 é {C:de}. Sobra o quadrado à esquerda do poço.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'Sobra a linha 2. As colunas 1, 3 e 5 estão ocupadas e há uma vaca na coluna 4.',
  'A tip for later':
      'Uma dica para depois',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: "Precisa de ajuda?" for "Empacou?", on the owner's new English of the tip.
  // ChatGPT review, 2026-12-07: the second sentence made plain.
      'Precisa de ajuda? Olhe as linhas que precisam ter alguém. Se uma delas só tem um quadrado livre, é ali que fica alguém ou {V}, mesmo antes de você saber quem.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Bordas e cantos',
  'Corners, edges, doors and windows, and a grid with a square missing':
  // ChatGPT + Gemini review, 2026-12-06 (70 letters, about 60).
      'Cantos, bordas, portas, janelas e uma grade sem um quadrado',
  'A square is missing':
      'Falta um quadrado',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'Esta [[grid|grade]] não tem o quadrado de cima, à direita. Um quadrado que falta não existe: ninguém fica nele.',
  'In front of a window':
      'Em frente a uma janela',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**Em frente a** uma janela: a janela fica em um dos lados do quadrado. A única janela fica no lado direito do quadrado iluminado.',
  '{C} was in front of a window.':
      '{C:S} estava em frente a uma janela.',
  'In front of a door':
      'Em frente a uma porta',
  'A door sits on the wall between two squares. Both are in front of it.':
      'Uma porta fica na parede entre dois quadrados. Os dois estão em frente a ela.',
  'The edge':
      'A borda',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Na **borda** quer dizer que pelo menos um lado do quadrado fica no contorno da [[grid|grade]].',
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: no comma. Read in Portugal too.
      '{B:S} estava em frente a uma porta e na borda. Só um dos dois quadrados fica na borda.',
  'Corners of the grid':
      'Cantos da grade',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
  // Gemini review + agent, 2026-12-06: English "beside" is "ao lado", one word.
      'Um **canto** tem o contorno da [[grid|grade]] acima ou abaixo dele, e também à esquerda ou à direita. O quadrado que falta cria mais dois cantos, ao lado dele.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A:S} estava em um canto. As colunas 1 e 5 estão ocupadas. Sobra um canto.',
  'Corners of an area':
      'Cantos de uma área',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Um canto de uma [[area|área]] tem uma parede acima ou abaixo, e uma parede à esquerda ou à direita. Uma parede pode ser o contorno da grade ou a divisa entre duas áreas.',
  'Place {D}':
      'Coloque {D}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D:S} estava em um canto do Jardim. Sobram as linhas 4 e 5 e as colunas 2 e 3. Ali o Jardim tem dois quadrados, e um deles é um canto.',
  'Row 4 and column 2 are left.':
      'Sobram a linha 4 e a coluna 2.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Acima, abaixo, esquerda, direita',
  'Above, below, left and right of someone, exact distances, diagonals':
  // ChatGPT + Gemini review, 2026-12-06 (77 letters, about 60).
      'Posição em relação a alguém, distâncias exatas e diagonais',
  'Comparing two':
      'Comparar dois',
  'These statements say where one {one} was compared with another. Each word has one meaning.':
      'Estas afirmações dizem onde {one:um} {one} estava em relação a {one:outro}. Cada palavra tem um só significado.',
  'In a row above':
      'Em uma linha acima',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B:S} estava **em uma linha acima** {D:de}: qualquer linha mais para cima, em qualquer coluna. Não precisa ser a linha logo acima.',
  'Exactly 2 columns':
      'Exatamente 2 colunas',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
  // ChatGPT review, 2026-12-07: "a linha é livre" read as an empty row.
      '**Exatamente 2 colunas à esquerda** {A:de}: a afirmação fixa a coluna, mas não diz qual é a linha.',
  'Same diagonal':
      'Mesma diagonal',
  'On the **same diagonal**: as many rows apart as columns apart.':
      'Na **mesma diagonal**: a mesma distância em linhas e em colunas.',
  'Start with {C}':
      'Comece {C:por}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C:S} estava em um canto. {A:S} estava uma linha abaixo e à esquerda {C:de}. Então {C} não está na última linha, nem na coluna 1.',
  'Not the bottom row, not column 1: one corner is left.':
      'Nem a última linha, nem a coluna 1: sobra um canto.',
  "{A}'s row":
      'A linha {A:de}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Exatamente uma linha abaixo {C:de}: {A} está na linha 2.',
  "{B}'s row":
      'A linha {B:de}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
  // ChatGPT + Gemini review, 2026-12-06: "nenhuma linha duas acima" read awkwardly.
  // ChatGPT review, 2026-12-07: the first sentence whole, the elimination
  // easier to follow.
      '{B:S} está 2 colunas à esquerda {A:de} e na mesma diagonal, então também está a 2 linhas de distância. A grade não tem espaço para subir 2 linhas a partir da linha 2. Por isso, {B} está na linha 4.',
  "{D}'s row":
      'A linha {D:de}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D:S} estava abaixo {A:de}, e {B} estava acima {D:de}. Abaixo da linha 4 só há a linha 5.',
  "{A}'s column":
      'A coluna {A:de}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B:S} está 2 colunas à esquerda, {D} está à direita, e a coluna 5 é {C:de}. Sobram as colunas 3 e 4 da linha 2.',
  'From column 4, {D} would need column 5, which is taken.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: {D} does not start in column 4. Read in Portugal too.
      'Se a coluna 4 fosse a escolhida, só sobraria a coluna 5 para {D}. Mas ela já está ocupada.',
  'Two columns left of {A}, in row 4.':
      'Duas colunas à esquerda {A:de}, na linha 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'À direita {A:de}, na linha 5: coluna 4 ou 5, e a coluna 5 está ocupada.',
  'Row 3 and column 2 are left.':
      'Sobram a linha 3 e a coluna 2.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'Não, ou, só',
  'Not, either-or, the only one, and an object in the same row':
  // ChatGPT + Gemini (second opinion), 2026-12-06: the clue's own word "ou". Read in Portugal too.
      'Não, ou, o único e um objeto na mesma linha',
  'The only one':
      'O único, a única',
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
  // ChatGPT review, 2026-12-07: "que estava", where the piece was.
      '{B:S} era {B:co} **{B:cunico}** {B:cone} que estava em um banquinho: mais ninguém, nem mesmo {V}, estava em um.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B:S} **não** estava no Jardim. Isso descarta o banquinho do Jardim.',
  'In the same row':
      'Na mesma linha',
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
  // ChatGPT review, 2026-12-07 (Portugal's row): the one table (GEN-074).
      '{C:S} tinha a lareira **na linha**: em algum lugar da mesma linha, a qualquer distância. As paredes não importam. A única lareira fica na linha 1.',
  '{C} was **not** in the Living Room, and the fireplace itself blocks its square.':
      '{C:S} **não** estava na Sala, e a própria lareira bloqueia o quadrado dela.',
  'One of two areas':
      'Uma de duas áreas',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A:S} estava na Cozinha **ou** no Jardim. A afirmação não diz em qual. As outras afirmações decidem.',
  'The Kitchen?':
      'A Cozinha?',
  "One of these is in {C}'s column. The other is beside the fireplace, and {A} was **not** beside a fireplace.":
      'Um destes fica na coluna {C:de}. O outro fica ao lado da lareira, e {A} **não** estava ao lado de nenhuma lareira.',
  'So the Garden':
      'Então, o Jardim',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      'A coluna 1 é {C:de}. A linha 3 e a coluna 4 são {B:de}. O quadrado do banquinho também está descartado: só {B} estava em um banquinho.',
  'Without the stool, one square of the Garden is left.':
      'Sem o banquinho, sobra um quadrado do Jardim.',
  'Row 2 and column 2 are left.':
      'Sobram a linha 2 e a coluna 2.',
  // ---- lesson-08 ----
  'Company':
      'Companhia',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'Alone, alone with, exactly one other, more, and how {V} counts':
  // ChatGPT + Gemini review, 2026-12-06 (87 letters, about 60).
      'Sozinho, sozinho com, exatamente 1 outro, mais e como {V} conta',
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      'Estas afirmações contam quem estava na mesma [[area|área]]. {TheV} também conta, e a afirmação diz isso.',
  'Alone':
      'Sozinho, sozinha',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Sozinho** ou **sozinha**: não havia mais ninguém nessa [[area|área]], nem mesmo {V}.',
  'Alone with':
      'Sozinho com, sozinha com',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**Sozinho com** {C} (ou **sozinha com** {C}): na [[area|área]] estavam exatamente os dois.',
  'Exactly 1 other':
      'Exatamente 1 outro',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
  // ChatGPT review, 2026-12-07: what to count and what not, apart, as
  // Portugal's.
      '**Exatamente 1 outro**: não conte quem fala. Conte todos os outros na [[area|área]], incluindo {V}.',
  '{B} and {C} share an area':
      '{B:S} e {C} na mesma área',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
  // ChatGPT + Gemini (second opinion), 2026-12-06: short sentences. Read in Portugal too.
      '{B:S} está na coluna 3 e {C} está na coluna 1. Estão na mesma [[area|área]], mas em linhas diferentes. A linha 3 é {D:de}. Só estes dois quadrados do Bar permitem isso.',
  'Column 3 of the Bar.':
      'Coluna 3 do Bar.',
  "Column 1 of the Bar, not in {B}'s row.":
      'Coluna 1 do Bar, fora da linha {B:de}.',
  "{D}'s one other":
      'Quem estava {D:com}',
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      '{B:S} estava sozinh{B:e} com {C}, e {A} estava sozinh{A:e}. Então só {V} estava {D:com}, na linha 4 ou na 5.',
  'Where {D} was':
      'Onde {D} estava',
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      '{D:S} estava na linha 3. O Restaurante não tem nenhum quadrado livre nas linhas 4 e 5, e o único do Saguão fica na própria coluna {D:de}. O Terraço tem um.',
  'Tap the square on the Terrace.':
      'Toque no quadrado do Terraço.',
  'More in one area':
      'Mais em uma área',
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
  // Owner, 2026-12-08 (the en-US book review): the statement's new
  // two-sentence frame.
  // ChatGPT + Gemini (second opinion), 2026-12-06: not "então é {A}".
  // ChatGPT review, 2026-12-07: {TheV} opens a sentence ("Como O rubi"
  // showed a capital mid-sentence).
      'Conte {ones:os} {ones} e {V}. O total no Jardim era **maior** do que no Saguão, então havia alguém no Jardim. {TheV} está {D:com}, e todos os outros já estão no lugar: quem estava no Jardim era {A}.',
  'In the Garden, columns 1, 3 and 4 are taken.':
      'No Jardim, as colunas 1, 3 e 4 estão ocupadas.',
  'Row 4 and column 5 are left.':
      'Sobram a linha 4 e a coluna 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: "mesma área" and the whole "sozinho com".
      '{TheV} está na mesma [[area|área]] que exatamente {one:um} {one}. Por isso, {V} nunca está na área de quem estava sozinho ou sozinho com mais alguém.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Chapéus, óculos e contagens',
  'Hats and glasses, {men} and {women}, and statements about everyone':
  // ChatGPT + Gemini (second opinion), 2026-12-06: shorter for "gatos machos". Read in Portugal too.
      'Óculos, chapéus, {men}, {women} e afirmações gerais',
  'Hats and glasses':
      'Chapéus e óculos',
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      '{Ones:alguns} {ones} usam chapéu ou óculos. Isso aparece no retrato e na carta. Só importa quando uma afirmação fala disso.',
  'Statements about everyone':
      'Afirmações sobre todos',
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
  // ChatGPT review, 2026-12-07: English's {one} restored.
      'Ninguém diz essas afirmações, e elas são sempre verdadeiras. Falam de todos no caso ao mesmo tempo, não de {one:um} {one} só.',
  'Everyone with glasses':
      'Todos com óculos',
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Só {B} usa óculos, por isso {B} estava em um banquinho. {B:S} estava no Bar, e o Bar tem um banquinho só.',
  'Tap the stool in the Bar.':
      'Toque no banquinho do Bar.',
  'Everyone with a hat':
      'Todos com chapéu',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A:S} e {D} usam chapéu, por isso estavam na borda. {A:S} também estava em um canto, e a coluna 5 é {B:de}. Sobram dois cantos.',
  '{D} was in row 5, so the bottom corner is out.':
      '{D:S} estava na linha 5, por isso o canto de baixo está descartado.',
  'Two on a stool':
      'Dois em banquinhos',
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      'Contando {V}, havia exatamente **2** em um banquinho. {B:S} está em um. O banquinho do Saguão fica na linha {B:de}, por isso alguém, ou {V}, estava no banquinho do Jardim.',
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      'O banquinho do Jardim fica na coluna 3, e a coluna 3 é {C:de}.',
  'Exactly 1 other {man}':
      'Exatamente 1 outro {man}',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      '{TheV} nunca conta em uma afirmação sobre {men} ou {women}. {B:S} está no Bar, por isso o {man} que está {C:com} no Jardim é {D}.',
  "Row 5 of the Garden, and column 1 is {A}'s.":
      'Linha 5 do Jardim, e a coluna 1 é {A:de}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Duas grades',
  'Two grids, the same grid, the same position on another grid':
      'Duas grades, a mesma grade, a mesma posição em outra grade',
  'Two grids':
      'Duas grades',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Este caso tem [[twogrids|duas grades]]. A regra de no máximo {one:um} {one} por linha e por coluna vale **dentro de cada grade**. Uma linha do Andar de Baixo não tem nada a ver com uma linha do Andar de Cima.',
  'Its own numbers':
      'Números próprios',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Cada [[grid|grade]] tem as suas linhas e colunas, numeradas a partir de 1, por isso a afirmação diz de qual grade fala. Qualquer um pode estar em qualquer uma das duas.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A:S} estava na Cozinha, em um canto da [[grid|grade]]. A Cozinha tem um.',
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      '{B:S} estava no sofá de dois lugares, na coluna 3 do Andar de Baixo: linha 1 ou linha 2. No Andar de Baixo, a linha 1 é {A:de}.',
  'Same position':
      'Mesma posição',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**Mesma posição**, em [[twogrids|outra grade]]: a mesma linha e a mesma coluna. {B:S} está na {sq:1:C2}, então {D} está na {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Toque na {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C:S} estava na [[twogrids|mesma grade]] que {A}, na linha 3. As colunas 1 e 3 do Andar de Baixo estão ocupadas.',
  'Place {E}':
      'Coloque {E}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      '{E:S} estava na [[grid|grade]] do Andar de Cima, na coluna 2. A linha 2 é {D:de} e uma planta em vaso bloqueia o quadrado da linha 3.',
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      'O Andar de Baixo está cheio: três linhas, três {ones}. No Andar de Cima, sobram a linha 3 e a coluna 1.',
  'Another area':
      'Outra área',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      'O Andar de Cima tem duas [[area|áreas]]. {D:S} estava no Quarto, então só {E} estava com {V} na Entrada.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Ver e passos',
  'Seeing an object, steps apart, an object on two sides':
      'Ver um objeto, passos de distância, um objeto em dois lados',
  '{D} was on a garden bench. There is one.':
  // ChatGPT review, 2026-12-07: the one bench (GEN-074).
      '{D:S} estava no banco de jardim. Só há um.',
  'On exactly 2 sides':
      'Em exatamente 2 lados',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
  // ChatGPT review, 2026-12-07: the squares right beside it, and the bins
  // in the same area, both said.
      '{C:S} tinha uma lixeira em **exatamente 2 lados**: dos quatro quadrados logo acima, abaixo, à esquerda e à direita do quadrado {C:de}, dois têm uma lixeira e ficam na [[samearea|mesma área]]. Só um quadrado tem uma lixeira logo acima e outra logo abaixo.',
  'Tap {sq:E2}.':
      'Toque na {sq:E2}.',
  'Seeing':
      'Ver',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
  // ChatGPT review, 2026-12-07: the first object as a condition, as
  // Portugal's.
      'Para **ver** um chafariz, olhe em linha reta para cima, para baixo, para a esquerda ou para a direita. O chafariz tem que ser o primeiro objeto nessa direção. É o que acontece a partir destes dois quadrados.',
  'What stops the view':
      'O que barra a visão',
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      'Uma parede barra a visão, a não ser que tenha uma janela ou uma porta aberta ali. Qualquer objeto também barra: destes dois quadrados, uma parede ou uma lixeira esconde o chafariz. {Ones:os} {ones} não barram a visão.',
  'Where {A} was':
      'Onde {A} estava',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B:S} estava em uma coluna à **esquerda** {A:de}. À esquerda da coluna 1 não há nada, por isso {A} está na coluna 3.',
  'Steps':
      'Passos',
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      '**3 passos**: linhas de distância mais colunas de distância dão 3. Dos quadrados que sobram para {B}, à esquerda {A:de}, só um fica a 3 passos.',
  'Tap {sq:B3}.':
      'Toque na {sq:B3}.',
  'Row 5 and column 1 are left.':
      'Sobram a linha 5 e a coluna 1.',
  'Steps are never diagonal':
  // ChatGPT review + agent, 2026-12-06 (31 letters, about 30).
      'Passos nunca são na diagonal',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      'Um quadrado para cima e um para a direita são 2 passos, não 1. Conte as linhas de distância, depois as colunas, e some.',
  // ---- lesson-12 ----
  'No Touching':
      'Sem vizinhos',
  'A case with its own rule: nobody next to anybody':
      'Um caso com regra própria: ninguém vizinho de ninguém',
  'A rule for this case':
      'Uma regra para este caso',
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
  // Owner, 2026-12-08 (the en-US book review): the rule names the find.
  // ChatGPT review, 2026-12-07: English's {ones} restored.
      'Um caso pode ter uma regra própria, mostrada acima das afirmações. Aqui, nenhum par de {ones} estava em quadrados vizinhos, **nem na diagonal**, e {V} não estava ao lado de ninguém.',
  '{D} and {A}':
      '{D:S} e {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D:S} estava exatamente 1 coluna à direita {A:de}. Então {A} está em um canto da coluna 1, não da coluna 5, e {D} está na coluna 2. A Estação tem um quadrado ali.',
  'Tap {sq:B4}.':
      'Toque na {sq:B4}.',
  'Crossed out all round':
      'Riscados ao redor',
  'The game also crosses out every square that touches {D}, corners included.':
  // ChatGPT review, 2026-12-07: squares are neighbours of a square, here
  // and in the next steps.
      'O jogo também risca todos os quadrados vizinhos do quadrado {D:de}, inclusive na diagonal.',
  'The bottom corner touches {D} diagonally, so {A} takes the top one.':
      'O canto de baixo é vizinho do quadrado {D:de} na diagonal, por isso {A} fica com o de cima.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B:S} estava no Parque. Três quadrados do Parque são vizinhos do quadrado {A:de}, e mais um fica na linha {A:de}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C:S} estava na Estrada. As linhas 1 e 2 estão ocupadas. Na linha 3, o quadrado da coluna 3 é {B:de}, e o da coluna 4 é vizinho do quadrado {B:de}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Sobram a linha 5 e a coluna 4, e nenhum quadrado vizinho desse está ocupado.',
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      'Uma afirmação falsa',
  'A case with its own rule: one statement is false':
      'Um caso com regra própria: uma afirmação é falsa',
  'One false statement':
      'Uma afirmação falsa',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'A regra deste caso: exatamente **uma** afirmação é falsa. Todas as outras são verdadeiras.',
  'Two that cannot both be true':
  // ChatGPT + Gemini review, 2026-12-06: "ambas" is formal for a child.
  // ChatGPT review, 2026-12-07: "As duas não podem ser verdade" could read
  // as neither; "not both" said as its sense.
      'Pelo menos uma é falsa',
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: two statements, quoted.
      '{A:S} diz duas coisas: “na linha 1” e “em um banquinho”. A linha 1 não tem banquinho. Uma das duas afirmações é falsa.',
  'So the others are true':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): "verdadeiras", the glossary's word. Read in Portugal too.
      'As outras são verdadeiras',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
  // ChatGPT review, 2026-12-07: one of the speaker's statements.
      'Só há uma mentira, e é uma das afirmações {A:de}. Tudo o que {B} e {C} dizem é verdade.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'Na Entrada, em um canto da [[grid|grade]].',
  'Beside a flower bush, in row 2.':
      'Ao lado de um arbusto florido, na linha 2.',
  'Which one is the lie?':
      'Qual é a mentira?',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      'Os banquinhos: um fica na linha {C:de} e o outro na linha {B:de}. {A:S} não estava em nenhum. Então “em um banquinho” é a mentira.',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.":
  // ChatGPT + Gemini (second opinion), 2026-12-06: the statement is true, not the row; kept to the owner's "the square in column 4". Read in Portugal too.
      'Então a afirmação {A:de} sobre a linha 1 é verdadeira. As colunas 1 e 3 estão ocupadas e um arbusto florido bloqueia o quadrado da coluna 4.',
  'Row 3 and column 4 are left.':
      'Sobram a linha 3 e a coluna 4.',
  'When you are stuck':
      'Quando ficar difícil',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Comece por quem tem menos quadrados possíveis. Leia de novo cada palavra. Olhe as linhas e as colunas. Ou peça uma dica.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  'Two in Two Columns':
      'Dois em duas colunas',
  'Two who fill two columns, and a row only one can reach':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): not "aonde só um chega". Read in Portugal too.
      'Dois em duas colunas e uma linha onde só um pode ficar',
  'Stools and round rugs':
      'Banquinhos e tapetes redondos',
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A:S} estava em um banquinho e {B} em um tapete redondo. Os três banquinhos e os dois tapetes redondos ficam todos nas colunas 1 e 2.',
  'Two {ones}, two columns':
  // ChatGPT review, 2026-12-07: English's {ones} restored; digits, so
  // no numeral to agree.
      '2 {ones}, 2 colunas',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Sejam quais forem os quadrados, {A} e {B} ocupam as colunas 1 e 2, uma coluna cada. Mais ninguém pode estar nessas duas colunas.',
  'Only one can reach row 4':
      'Só um chega à linha 4',
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
  // ChatGPT review, 2026-12-07: no rug there, not {B} without a rug.
      'Toda linha tem alguém. Na linha 4, uma planta em vaso e dois arbustos floridos deixam só dois quadrados livres, os dois nas colunas 1 e 2. Quem está nessa linha é {A} ou {B}. Como não há tapete redondo ali, não pode ser {B}. É {A}.',
  'The stool in row 4.':
      'O banquinho da linha 4.',
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      'Agora a coluna 2 é {A:de}. {B:S} fica com o tapete redondo da coluna 1.',
  'One free square':
      'Um só quadrado livre',
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
  // ChatGPT review, 2026-12-07: taken columns and blocking objects apart,
  // as Portugal's.
      'A linha 2 também precisa ter alguém. As colunas 1 e 2 já estão ocupadas, e a lareira e uma planta em vaso bloqueiam mais dois quadrados. Só sobra um. Ali está alguém ou {V}, mesmo que você ainda não saiba quem ou o que está ali. Então mais ninguém pode ficar na coluna 5.',
  'Beside a flower bush':
      'Ao lado de um arbusto florido',
  "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      '{D:S} estava ao lado de um arbusto florido. Quatro quadrados do Jardim ficam ao lado de um. A linha 3 é {B:de}, e a coluna 5 está descartada.',
  'One of the four is left.':
      'Sobra um dos quatro.',
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the fireplace, and {C} was not beside a fireplace.':
      '{C:S} e {V} ficam com o quadrado livre da linha 2 e com o quadrado da linha 1 na coluna 3. Esse fica ao lado da lareira, e {C} não estava ao lado de nenhuma lareira.',
  'Row 1 and column 3 are left.':
      'Sobram a linha 1 e a coluna 3.',
  'Rows and columns that are full':
      'Linhas e colunas cheias',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): not "cabe". Read in Portugal too.
  // ChatGPT review, 2026-12-07: English's {ones} restored, digits so no
  // numeral agrees.
      'Se 2 {ones} só podem ficar nas mesmas duas colunas, essas duas colunas ficam ocupadas. O mesmo vale para 2 em duas linhas, ou 3 em três. Mais ninguém pode ficar ali.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      'Quadrados de cruzamento',
  'Crossing squares: where nobody else can be':
      'Quadrados de cruzamento: onde mais ninguém pode estar',
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
  // ChatGPT + Gemini review, 2026-12-06: "Ele" read as a person.
      '{C:S} estava no tapete redondo. O tapete redondo fica no Quarto, então {C} estava no Quarto.',
  'Two stools':
      'Dois banquinhos',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A:S} estava em um banquinho. Os dois banquinhos ficam em linhas diferentes e em colunas diferentes.',
  'Crossing squares':
      'Quadrados de cruzamento',
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      'Imagine os banquinhos como dois cantos de um retângulo. Cada um dos outros dois cantos fica na linha de um banquinho e na coluna do outro. Seja qual for o banquinho {A:de}, mais ninguém pode ocupar esses dois cantos.',
  '{B} was on a two-seat sofa':
      '{B:S} estava em um sofá de dois lugares',
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
  // ChatGPT + Gemini (second opinion), 2026-12-06: the square is ruled out, not taken off. Read in Portugal too.
      'Um sofá de dois lugares fica na linha 1, e o outro na coluna 5. A coluna {C:de} elimina um dos quadrados do primeiro sofá. Por isso, sobram três quadrados para {B}.',
  'One square lines up with all':
      'Um quadrado alinhado com todos',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: the row-or-column test, not one line. Read in Portugal too.
      'O canto de cima à direita fica na linha 1 e na coluna 5. Cada quadrado que sobra para {B} está nessa linha ou nessa coluna. Onde quer que {B} fique, mais ninguém pode ocupar esse canto.',
  '{D} was in a corner':
      '{D:S} estava em um canto',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      '{D:S} estava em um canto. Uma planta em vaso ocupa um deles, e os dois quadrados de cruzamento que você achou também são cantos.',
  'Tap the corner that is left.':
      'Toque no canto que sobra.',
  "The stool in row 5 is in {D}'s row.":
      'O banquinho da linha 5 está na linha {D:de}.',
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      'A coluna 5 é {D:de}, por isso {B} está no sofá de dois lugares da linha 1, no quadrado que sobra.',
  'Squares nobody else can take':
  // ChatGPT + Gemini review, 2026-12-06 (38 letters, about 30).
      'Onde mais ninguém pode ficar',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
  // ChatGPT review, 2026-12-07: each square left shares the row or the
  // column of one same square, not all one line.
      'Quando cada quadrado que sobra para alguém fica na linha ou na coluna de um mesmo quadrado, mais ninguém pode ficar nesse quadrado. Uma dica também ilumina quadrados assim.',
};
