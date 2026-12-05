/// Portuguese (Portugal): the lesson lines that read differently from
/// Brazil's (pt_lessons.dart). A line that is not here is Brazil's.
///
/// What differs: the player is "tu" ("Toca", "Coloca", "vais errar"),
/// "num" and "numa" for "em um" and "em uma", "grelha" for "grade",
/// "pista" for "dica", "visto" and "cruz" for the tick and the cross, the
/// names Portugal has of its own ("Esplanada", "Átrio", "fonte"), and a few turns of phrase ("Cruzam-se", "algures", "bate
/// certo"). A person's name takes its article through the placeholders
/// ("{A:S}" is "A Anna", "{A:de}" is "da Anna").
///
/// 2026-12-03: the lines follow the English changed by WORDS (tutorial
/// audit B) and the rows of output/tutorial_audit/findings_ptpt.md (C).
/// Agent drafts, not read by a native speaker (TODO 142).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> ptptLessons = <String, String>{
  // ---- lesson-01 ----
  'The goal, the grid, the cards, and placing everyone':
      'O objetivo, a grelha, as cartas e como colocar toda a gente',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name hangs on a tab.":
      'Foi aqui que {V} desapareceu. Paredes grossas dividem os quadrados em [[area|áreas]]. O nome de cada área está numa pequena placa.',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
      'Cada um dos que aqui estiveram tem uma carta. O que a carta diz é verdade, e mostra onde {one:esse} {one} estava.',
  'Your goal':
      'O teu objetivo',
  "Find everyone's square. Exactly one of them shared an [[area|area]] with {V}: that is {culprit}.":
      'Descobre o quadrado de cada um. Exatamente um deles estava na mesma [[area|área]] que {V}: é {culprit:g}.',
  '{A} was on a chair':
      '{A:S} estava numa cadeira',
  '**On** an object means being on the square that holds it. This scene has one chair, in the Kitchen.':
      'Estar **num** objeto quer dizer estar no quadrado onde ele fica. Esta cena só tem uma cadeira, na Cozinha.',
  'Place {A}':
      'Coloca {A}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the chair.":
      'A carta {A:de} tem a moldura grossa: o próximo quadrado em que tocares será {A:de}. Toca na cadeira.',
  'Place {B}':
      'Coloca {B}',
  'Place {C}':
      'Coloca {C}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C:S} estava na Entrada, na coluna 3. A Entrada só tem um quadrado na coluna 3.',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      'Ninguém diz onde {V} estava. Coloca primeiro todos os outros: {V} fica com o quadrado que sobrar.',
  'Row 3 and column 1 are still free. They meet on one square.':
      'A linha 3 e a coluna 1 ainda estão livres. Cruzam-se num quadrado.',
  // ---- lesson-02 ----
  'The Controls':
      'Os controlos',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Selecionar, tirar, vistos e cruzes, pistas, recomeçar',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'Nesta lição vais errar de propósito, desfazer o erro, pedir uma pista e recomeçar.',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'A carta com a moldura grossa está **selecionada**: o próximo quadrado em que tocares vai para ela.',
  'Choose someone else':
      'Escolhe outra carta',
  "You can place them in any order. Tap {C}'s card to select it.":
      'Podes colocá-los por qualquer ordem. Toca na carta {C:de} para a selecionar.',
  "Tap {A}'s card.":
      'Toca na carta {A:de}.',
  '{A} was on a towel':
      '{A:S} estava numa toalha',
  'There is one towel. Tap its square.':
      'Só há uma toalha. Toca no quadrado dela.',
  'The tick':
      'O visto',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      '{A:S} fica verde: é o quadrado certo. O visto verde mostra que a afirmação bate certo. Depois o jogo seleciona {one:o} {one:proximo} {one}.',
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B:S} estava nas Colinas, na linha 3. Mesmo assim, coloca {B} na linha 1: toca no quadrado iluminado.',
  'The red cross':
      'A cruz vermelha',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B:S} fica vermelh{B:e}: é o quadrado errado. Esse quadrado fica nas Colinas, por isso essa afirmação tem um visto. Mas não fica na linha 3, por isso a outra tem uma cruz vermelha.',
  // Brazil says "Tire de volta" and "Empacou?" since 2026-12-03 (its
  // reader); Portugal keeps its words.
  'Take it back':
      'Desfazer',
  'Stuck?':
      'Sem ideias?',
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Toca {B:em} na [[grid|grelha]] para {B:pron} tirar de lá.',
  'The Hills have one square in row 3. Tap it.':
      'As Colinas só têm um quadrado na linha 3. Toca nele.',
  'Tap the lightbulb at the top for hints.':
      'Toca na lâmpada lá em cima para veres pistas.',
  'A mark is a square left for {C}. The bar says why. Tap Next.':
      'Uma marca é um quadrado que sobra para {C}. A barra diz porquê. Toca em Seguinte.',
  'One green mark is left. Tap it.':
      'Sobra uma marca verde. Toca nela.',
  'The lightbulb on a card gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      'A lâmpada de uma carta dá mais uma afirmação verdadeira. Nenhum caso precisa destas afirmações extra; estão lá para quando quiseres uma ajudinha. Toca nela.',
  'The round arrow clears the board. Tap it.':
      'A seta redonda limpa a grelha. Toca nela.',
  'On your own':
      'Agora é contigo',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Resolve este caso sem ajuda. {TheV} fica para o fim, no quadrado que sobrar.',
  // ---- lesson-03 ----
  'On and Beside':
      'Num objeto e ao lado',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
      'A cama ocupa dois quadrados. Quem estava **numa** cama está num deles.',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Então {A} está num dos dois quadrados dela. De qualquer maneira, {A} está na linha 1, e mais ninguém está. Deixa {A} para depois.',
  'There is one rug. Tap it.':
      'Só há um tapete. Toca nele.',
  'These two squares touch the table too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Estes dois quadrados também tocam na mesa, mas ficam noutras [[area|áreas]]. Há uma parede pelo meio: não é ao lado.',
  'These two touch the table only at a corner. Diagonals never count.':
      'Estes dois só tocam na mesa por uma ponta. A diagonal nunca conta.',
  // ---- lesson-04 ----
  'Empty columns, a row that must hold someone, and clashes':
      'Colunas vazias, uma linha que tem de ter alguém e conflitos',
  'Above the statements':
      'Por cima das afirmações',
  'The game tells you this here, above the statements.':
      'O jogo diz-te isso aqui, por cima das afirmações.',
  'Tap {sq:E3}.':
      'Toca na {sq:E3}.',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      'O quadrado à esquerda do porco fica do outro lado de uma parede, por isso só o quadrado acima do porco lhe fica ao lado.',
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      'Os arbustos de bagas e as vacas bloqueiam a linha 1, menos um quadrado. Todas as linhas têm alguém ou {V}, por isso um deles está nesse quadrado.',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
      'Quem está na linha 1 é o único na coluna 3. {C:S} estava na coluna 3, por isso é {C}.',
  'Tap {sq:C1}.':
      'Toca na {sq:C1}.',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B:S} estava ao lado de um poço: à esquerda, acima ou à direita dele. O quadrado acima dele está riscado, mas toca nele na mesma.',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      '{B:S} e {A} estão agora na linha 3. Isso não pode ser: {B} fica vermelh{B:e}, é o quadrado errado.',
  'Tap {B} to lift {B:him} off.':
      'Toca {B:em} para {B:pron} tirar de lá.',
  'A tip for later':
      'Um conselho para depois',
  'When stuck, look along rows and columns. One with a single free square must hold someone, even before you know who.':
      'Sem ideias? Olha para as linhas e as colunas. Uma que só tem um quadrado livre tem de ter alguém, mesmo antes de saberes quem.',
  // ---- lesson-05 ----
  'Corners, edges, doors and windows, and a grid with a square missing':
      'Cantos, bordas, portas e janelas, e uma grelha a que falta um quadrado',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'Esta [[grid|grelha]] não tem o quadrado de cima, à direita. Um quadrado que falta não existe: ninguém fica nele.',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**Em frente a** uma janela: a janela fica num dos lados do quadrado. A única janela fica no lado direito do quadrado iluminado.',
  'Corners of the grid':
      'Cantos da grelha',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Um **canto** tem o contorno da [[grid|grelha]] acima ou abaixo dele, e também à esquerda ou à direita. O quadrado que falta cria mais dois cantos, junto dele.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A:S} estava num canto. As colunas 1 e 5 estão ocupadas. Sobra um canto.',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Na **borda** quer dizer que pelo menos um lado do quadrado fica no contorno da [[grid|grelha]].',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Um canto de uma [[area|área]] tem uma parede acima ou abaixo, e uma parede à esquerda ou à direita. Uma parede é o contorno ou a divisão entre duas áreas.',
  'Place {D}':
      'Coloca {D}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D:S} estava num canto do Jardim. Sobram as linhas 4 e 5 e as colunas 2 e 3. Ali o Jardim tem dois quadrados, e um deles é um canto.',
  // ---- lesson-06 ----
  'In a row above':
      'Numa linha acima',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B:S} estava **numa linha acima** {D:de}: qualquer linha mais para cima, em qualquer coluna. Não quer dizer logo acima.',
  'Not the bottom row, not column 1: one corner is left.':
      'Nem a última linha, nem a coluna 1: sobra um canto.',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B:S} está 2 colunas à esquerda {A:de} e na mesma diagonal, por isso também a 2 linhas de distância. Não há nenhuma linha duas acima da linha 2. {B:S} está na linha 4.',
  'Start with {C}':
      'Começa {C:por}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C:S} estava num canto. {A:S} estava uma linha abaixo e à esquerda {C:de}. Então {C} não está na última linha, nem na coluna 1.',
  // ---- lesson-07 ----
  '{B} was the **only** {one} on a chair: nobody else, not even {V}, was on one.':
      '{B:S} era {B:co} **{B:cunico}** {B:cone} numa cadeira: mais ninguém, nem sequer {V}, estava numa.',
  '{B} was **not** in the Garden. That rules out the chair in the Garden.':
      '{B:S} **não** estava no Jardim. Isso exclui a cadeira do Jardim.',
  '{C} had a table **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only table is in row 1.':
      '{C:S} tinha uma mesa **na linha**: algures na mesma linha, a qualquer distância. As paredes não importam. A única mesa fica na linha 1.',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The chair is out too: only {B} was on a chair.":
      'A coluna 1 é {C:de}. A linha 3 e a coluna 4 são {B:de}. A cadeira também está fora: só {B} estava numa cadeira.',
  // ---- lesson-08 ----
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      '**Exatamente 1 outro**: conta todos os que estão na [[area|área]], menos quem fala, incluindo {V}.',
  'Alone, alone with, exactly one other, more in one area, and how the silent one counts':
      'Sozinho, sozinho com, exatamente um outro, mais numa área, e como conta quem não fala',
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      '{D:S} estava na linha 3. O Restaurante não tem nenhum quadrado livre nas linhas 4 e 5, e o único do Átrio fica na própria coluna {D:de}. A Esplanada tem um.',
  'Tap the square on the Terrace.':
      'Toca no quadrado da Esplanada.',
  'More in one area':
      'Mais numa área do que noutra',
  'Counting {V}, **more** were in the Garden than in the Lobby. Nobody is left for the Lobby, so someone was in the Garden. {TheV} is with {D}, so it is {A}.':
      'Contando {V}, estavam **mais** no Jardim do que no Átrio. Não sobra ninguém para o Átrio, por isso alguém estava no Jardim. {TheV} estava {D:com}, por isso é {A}.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} partilha a [[area|área]] com exatamente {one:um} {one}. Por isso {V} nunca está na área de quem estava sozinho, ou sozinho com outro.',
  // ---- lesson-09 ----
  'Only {B} wears glasses, so {B} was on a chair. {B} was in the Bar, and the Bar has one chair.':
      'Só {B} usa óculos, por isso {B} estava numa cadeira. {B:S} estava no Bar, e o Bar só tem uma cadeira.',
  'Tap the chair in the Bar.':
      'Toca na cadeira do Bar.',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A:S} e {D} usam chapéu, por isso estavam na borda. {A:S} também estava num canto, e a coluna 5 é {B:de}. Sobram dois cantos.',
  "Exactly **2** were on a chair, {V} counted too. {B} is on one. The Lobby chair is in {B}'s row, so someone, or {V}, was on the Garden chair.":
      'Exatamente **2** estavam numa cadeira, contando {V}. {B:S} está numa. A cadeira do Átrio fica na linha {B:de}, por isso alguém, ou {V}, estava na cadeira do Jardim.',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      '{TheV} nunca conta numa afirmação sobre {men} ou {women}. {B:S} está no Bar, por isso o {man} que está {C:com} no Jardim é {D}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Duas grelhas',
  'Two grids, the same grid, the same position on another grid':
      'Duas grelhas, a mesma grelha, a mesma posição noutra grelha',
  'Two grids':
      'Duas grelhas',
  'This case has [[twogrids|two grids]]. The rule of one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Este caso tem [[twogrids|duas grelhas]]. A regra de {one:um} {one} por linha e por coluna vale **dentro de cada grelha**. Uma linha do Andar de Baixo não tem nada a ver com uma linha do Andar de Cima.',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Cada [[grid|grelha]] tem as suas linhas e colunas, numeradas a partir de 1, por isso a afirmação diz de que grelha fala. Qualquer um pode estar em qualquer uma das duas.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A:S} estava na Cozinha, num canto da [[grid|grelha]]. A Cozinha tem um.',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**Mesma posição**, [[twogrids|noutra grelha]]: a mesma linha e a mesma coluna. {B:S} está na {sq:1:C2}, por isso {D} está na {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Toca na {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C:S} estava na [[twogrids|mesma grelha]] que {A}, na linha 3. As colunas 1 e 3 do Andar de Baixo estão ocupadas.',
  'Place {E}':
      'Coloca {E}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      '{E:S} estava na [[grid|grelha]] do Andar de Cima, na coluna 2. A linha 2 é {D:de} e uma planta em vaso bloqueia a linha 3.',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      'O Andar de Cima tem duas [[area|áreas]]. {D:S} estava no Quarto, por isso só {E} estava com {V} na Entrada.',
  // ---- lesson-11 ----
  '{D} was on a bench. There is one.':
      '{D:S} estava num banco. Só há um.',
  '{C} had a bin on **exactly 2 sides**: two of the four squares around hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C:S} tinha um caixote do lixo em **exatamente 2 lados**: dois dos quatro quadrados à volta têm um caixote do lixo, na [[samearea|mesma área]]. Só um quadrado tem um caixote do lixo acima e outro abaixo.',
  'Tap {sq:E2}.':
      'Toca na {sq:E2}.',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
      '**Ver** uma fonte: olha a direito para cima, para baixo, para a esquerda ou para a direita. O primeiro objeto que aparece é uma fonte. A partir destes dois quadrados, é uma fonte.',
  'What stops the view':
      'O que tapa a vista',
  'A wall stops the view, unless it has a door or window there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      'Uma parede tapa a vista, a não ser que tenha uma porta ou uma janela ali. Qualquer objeto também tapa: destes dois quadrados, uma parede ou um caixote do lixo esconde a fonte. {Ones:os} {ones} não tapam a vista.',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B:S} estava numa coluna à **esquerda** {A:de}. À esquerda da coluna 1 não há nada, por isso {A} está na coluna 3.',
  'Tap {sq:B3}.':
      'Toca na {sq:B3}.',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      'Um quadrado para cima e um para a direita são 2 passos, não 1. Conta as linhas de distância, depois as colunas, e soma.',
  // ---- lesson-12 ----
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**.':
      'Um caso pode ter uma regra própria, mostrada por cima das afirmações. Aqui ninguém estava num quadrado vizinho ao de outro, **nem na diagonal**.',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D:S} estava exatamente 1 coluna à direita {A:de}. Então {A} está num canto da coluna 1, não da coluna 5, e {D} está na coluna 2. A Estação tem um quadrado ali.',
  'Tap {sq:B4}.':
      'Toca na {sq:B4}.',
  'Crossed out all round':
      'Riscado a toda a volta',
  // ---- lesson-13 ----
  '{A} says: in row 1, and on a chair. Row 1 has no chair. One of the two is the lie.':
      '{A:S} diz: na linha 1, e numa cadeira. A linha 1 não tem cadeira. Uma das duas é a mentira.',
  "The chairs: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a chair' is the lie.":
      'As cadeiras: uma fica na linha {C:de} e a outra na linha {B:de}. {A:S} não estava em nenhuma. Então “numa cadeira” é a mentira.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'Na Entrada, num canto da [[grid|grelha]].',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Começa por quem tem menos quadrados possíveis. Lê outra vez cada palavra. Olha para as linhas e as colunas. Ou pede uma pista.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  '{A} was on a chair and {B} on a rug. All three chairs and both rugs are in columns 1 and 2.':
      '{A:S} estava numa cadeira e {B} num tapete. As três cadeiras e os dois tapetes ficam todos nas colunas 1 e 2.',
  'Every row holds someone. In row 4, a potted plant and two rose bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no rug there. It is {A}.':
      'Todas as linhas têm alguém. Na linha 4, uma planta em vaso e duas roseiras deixam dois quadrados, os dois nas colunas 1 e 2. Então é {A} ou {B}, e {B} não tem tapete ali. É {A}.',
  'Row 2 must hold someone too. Columns 1 and 2, the table and the shelf leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      'A linha 2 também tem de ter alguém. As colunas 1 e 2, a mesa e a prateleira deixam um quadrado. Alguém, ou {V}, está ali, mesmo antes de saberes quem. Por isso mais ninguém está na coluna 5.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  '{C} was on the rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C:S} estava no tapete. Ele fica no Quarto, por isso {C} estava no Quarto.',
  '{A} was on a chair. The two chairs are in different rows and different columns.':
      '{A:S} estava numa cadeira. As duas cadeiras ficam em linhas diferentes e em colunas diferentes.',
  "Picture the chairs as two corners of a rectangle. The other two corners share a row or a column with both chairs. Whichever chair is {A}'s, nobody else can be on them.":
      'Imagina as cadeiras como dois cantos de um retângulo. Os outros dois cantos partilham uma linha ou uma coluna com as duas cadeiras. Seja qual for a cadeira {A:de}, mais ninguém pode estar neles.',
  '{B} was on a sofa':
      '{B:S} estava num sofá',
  '{D} was in a corner':
      '{D:S} estava num canto',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      '{D:S} estava num canto. Uma planta em vaso ocupa um deles, e os dois quadrados de cruzamento que encontraste também são cantos.',
  'Tap the corner that is left.':
      'Toca no canto que sobra.',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Quando todos os quadrados que sobram para alguém ficam na mesma linha ou coluna que um quadrado, mais ninguém pode estar nele. A pista também ilumina esses quadrados.',
};
