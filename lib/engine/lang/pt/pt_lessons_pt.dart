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
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      'Foi aqui que {V} desapareceu. Paredes grossas dividem os quadrados em [[area|áreas]]. O nome de cada área está numa etiqueta.',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
  // ChatGPT + Gemini review, 2026-12-06: plainer for a child. ChatGPT
  // review, 2026-12-07: plainer still, no comma before "e".
      'Quem estava aqui tem uma carta. O que a carta diz é verdade e mostra onde {one:esse} {one} estava.',
  'Your goal':
      'O teu objetivo',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Descobre o quadrado de cada um. Exatamente um deles estava sozinho com {V} numa [[area|área]]: é {culprit:g}.',
  '{A} was on a stool':
  // ChatGPT review, 2026-12-07: the one chair (GEN-074).
      '{A:S} estava no banquinho',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: "esta cena" read as a
  // film's.
      'Estar **num** objeto quer dizer estar no quadrado onde ele fica. Aqui só há um banquinho, na Cozinha.',
  'Place {A}':
      'Coloca {A}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'A carta {A:de} tem a moldura grossa: o próximo quadrado em que tocares será {A:de}. Toca no banquinho.',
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
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): a
  // square does not "go to" the card.
  // ChatGPT review, 2026-12-07: the one on the card goes there, not the
  // card.
      'A carta com a moldura grossa está **selecionada**: o próximo quadrado em que tocares é para quem está nessa carta.',
  'Choose someone else':
      'Escolhe outra carta',
  "You can place them in any order. Tap {C}'s card to select it.":
      'Podes colocá-los por qualquer ordem. Toca na carta {C:de} para a selecionar.',
  "Tap {A}'s card.":
      'Toca na carta {A:de}.',
  '{A} was on a towel':
  // ChatGPT review, 2026-12-07: the one towel (GEN-074).
      '{A:S} estava na toalha',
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
  // Brazil says "Tire de lá" (since the review of 2026-12-06) and
  // "Empacou?" since 2026-12-03 (its reader); Portugal keeps its words.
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
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'A mark is a square left for {C}. The hint says why. Tap Next.':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text, with the
  // owner's "pista" for its "barra"): a mark shows a square.
      'Cada marca mostra um quadrado onde {C} ainda pode ficar. A pista diz porquê. Toca em Seguinte.',
  'One green mark is left. Tap it.':
      'Sobra uma marca verde. Toca nela.',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      'A lâmpada na carta não abre a pista: revela mais uma afirmação verdadeira. Podes resolver qualquer caso sem estas afirmações extra. Estão lá para quando quiseres uma ajudinha. Toca na lâmpada.',
  'The round arrow clears the board. Tap it.':
  // ChatGPT review, 2026-12-07: "circular" names the restart icon.
      'A seta circular limpa a grelha. Toca nela.',
  'On your own':
      'Agora é contigo',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Resolve este caso sem ajuda. {TheV} fica para o fim, no quadrado que sobrar.',
  // ---- lesson-03 ----
  'On and Beside':
      'Num objeto e ao lado',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
  // ChatGPT review + agent, 2026-12-06: this bed, now (as Brazil).
      'A cama ocupa dois quadrados. Quem está **na** cama está num deles.',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
  // ChatGPT + Gemini review, 2026-12-06: Por isso, as the other lessons here.
  // ChatGPT review, 2026-12-07 (Brazil's row): "da cama", the row said
  // plainly.
      'Por isso {A} está num dos dois quadrados da cama. Em qualquer um deles, {A} está na linha 1, e mais ninguém pode ficar nessa linha. Deixa {A} para depois.',
  'There is one round rug. Tap it.':
      'Só há um tapete redondo. Toca nele.',
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: not the clipped "não é
  // ao lado".
      'Estes dois quadrados também tocam na lareira, mas ficam noutras [[area|áreas]]. Há uma parede pelo meio, por isso não ficam ao lado da lareira.',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      'Estes dois só tocam na lareira por uma ponta. Para «ao lado de», a diagonal nunca conta.',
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
  // ChatGPT + Gemini (second opinion), 2026-12-06: not "bloqueiam a linha
  // 1, menos" nor "um deles"; "bagas" kept (owner, 2026-12-06).
      'Na linha 1, os arbustos de bagas e as vacas deixam só um quadrado livre. Em cada linha há alguém ou {V}. Por isso, esse quadrado tem de estar ocupado.',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
  // ChatGPT review, 2026-12-07 (Brazil's row): the deduction said.
      'O único quadrado livre da linha 1 fica na coluna 3. {C:S} estava na coluna 3, por isso é {C} que fica nesse quadrado.',
  'Tap {sq:C1}.':
      'Toca na {sq:C1}.',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B:S} estava ao lado de um poço: à esquerda, acima ou à direita dele. O quadrado acima dele está riscado, mas toca nele na mesma.',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
  // ChatGPT review, 2026-12-07: no comma splice (as Brazil).
      '{B:S} e {A} estão agora na linha 3. Isso não pode ser. {B} fica vermelh{B:e} porque está no quadrado errado.',
  'Tap {B} to lift {B:him} off.':
      'Toca {B:em} para {B:pron} tirar de lá.',
  'A tip for later':
      'Um conselho para depois',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      'Sem ideias? Olha para as linhas que têm de ter alguém. Uma que só tem um quadrado livre tem lá alguém, ou {V}, mesmo antes de saberes quem.',
  // ---- lesson-05 ----
  'Corners, edges, doors and windows, and a grid with a square missing':
  // ChatGPT + Gemini review, 2026-12-06 (70 letters, about 60).
      'Cantos, bordas, portas, janelas e uma grelha sem um quadrado',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'Esta [[grid|grelha]] não tem o quadrado de cima, à direita. Um quadrado que falta não existe: ninguém fica nele.',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**Em frente a** uma janela: a janela fica num dos lados do quadrado. A única janela fica no lado direito do quadrado iluminado.',
  'Corners of the grid':
      'Cantos da grelha',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
  // ChatGPT review + agent, 2026-12-06: English beside is ao lado, one word.
      'Um **canto** tem o contorno da [[grid|grelha]] acima ou abaixo dele, e também à esquerda ou à direita. O quadrado que falta cria mais dois cantos, ao lado dele.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A:S} estava num canto. As colunas 1 e 5 estão ocupadas. Sobra um canto.',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Na **borda** quer dizer que pelo menos um lado do quadrado fica no contorno da [[grid|grelha]].',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
  // Gemini + ChatGPT (second opinion), 2026-12-06: "divisão" is also a
  // room here.
      'Um canto de uma [[area|área]] tem uma parede acima ou abaixo, e uma parede à esquerda ou à direita. Uma parede pode ser o contorno da grelha ou a separação entre duas áreas.',
  'Place {D}':
      'Coloca {D}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D:S} estava num canto do Jardim. Sobram as linhas 4 e 5 e as colunas 2 e 3. Ali o Jardim tem dois quadrados, e um deles é um canto.',
  // ---- lesson-06 ----
  'In a row above':
      'Numa linha acima',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B:S} estava **numa linha acima** {D:de}: qualquer linha mais para cima, em qualquer coluna. Não tem de ser a linha imediatamente acima.',
  'Not the bottom row, not column 1: one corner is left.':
      'Nem a última linha, nem a coluna 1: sobra um canto.',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
  // ChatGPT review + agent, 2026-12-06: nenhuma linha duas acima read awkwardly (as Brazil).
  // ChatGPT review, 2026-12-07: the first sentence whole, the elimination
  // easier to follow (as Brazil).
      '{B:S} está 2 colunas à esquerda {A:de} e na mesma diagonal, por isso também está a 2 linhas de distância. A grelha não tem espaço para subir 2 linhas a partir da linha 2. Por isso, {B} está na linha 4.',
  'Start with {C}':
      'Começa {C:por}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C:S} estava num canto. {A:S} estava uma linha abaixo e à esquerda {C:de}. Então {C} não está na última linha, nem na coluna 1.',
  // ---- lesson-07 ----
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
      '{B:S} era {B:co} **{B:cunico}** {B:cone} que estava num banquinho: mais ninguém, nem sequer {V}, estava num.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B:S} **não** estava no Jardim. Isso exclui o banquinho do Jardim.',
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
  // ChatGPT review, 2026-12-07: the one table (GEN-074).
      '{C:S} tinha a lareira **na linha**: algures na mesma linha, a qualquer distância. As paredes não importam. A única lareira fica na linha 1.',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
  // ChatGPT + Gemini (second opinion), 2026-12-06: "está fora" read as
  // outside the room.
      'A coluna 1 é {C:de}. A linha 3 e a coluna 4 são {B:de}. O banquinho também não serve: só {B} estava num banquinho.',
  // ---- lesson-08 ----
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): {V}
  // plainly counted in.
      '**Exatamente 1 outro**: não contes quem fala. Conta todos os outros na [[area|área]], incluindo {V}.',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'Alone, alone with, exactly one other, more, and how {V} counts':
  // ChatGPT + Gemini review, 2026-12-06 (85 letters, about 60).
      'Sozinho, sozinho com, exatamente 1 outro, mais e como {V} conta',
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      '{D:S} estava na linha 3. O Restaurante não tem nenhum quadrado livre nas linhas 4 e 5, e o único do Átrio fica na própria coluna {D:de}. A Esplanada tem um.',
  'Tap the square on the Terrace.':
      'Toca no quadrado da Esplanada.',
  'More in one area':
      'Mais numa área do que noutra',
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
  // Owner, 2026-12-08 (the en-US book review): the statement's new
  // two-sentence frame.
  // ChatGPT + Gemini review, 2026-12-06: havia mais, as the statement says it.
      'Conta {ones:os} {ones} e {V}. O total no Jardim era **maior** do que no Átrio, por isso havia alguém no Jardim. {TheV} está {D:com}, e todos os outros já estão nos seus lugares: quem estava no Jardim era {A}.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
  // ChatGPT review, 2026-12-07: "sozinho com mais alguém", somebody else.
      '{TheV} está na mesma [[area|área]] que exatamente {one:um} {one}. Por isso, {V} nunca está na área de quem estava sozinho ou sozinho com mais alguém.',
  // ---- lesson-09 ----
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Só {B} usa óculos, por isso {B} estava num banquinho. {B:S} estava no Bar, e o Bar só tem um banquinho.',
  'Tap the stool in the Bar.':
      'Toca no banquinho do Bar.',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A:S} e {D} usam chapéu, por isso estavam na borda. {A:S} também estava num canto, e a coluna 5 é {B:de}. Sobram dois cantos.',
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      'Contando {V}, havia exatamente **2** num banquinho. {B:S} está num. O banquinho do Átrio fica na linha {B:de}, por isso alguém, ou {V}, estava no banquinho do Jardim.',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      '{TheV} nunca conta numa afirmação sobre {men} ou {women}. {B:S} está no Bar, por isso o {man} que está {C:com} no Jardim é {D}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Duas grelhas',
  'Two grids, the same grid, the same position on another grid':
      'Duas grelhas, a mesma grelha, a mesma posição noutra grelha',
  'Two grids':
      'Duas grelhas',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Este caso tem [[twogrids|duas grelhas]]. A regra de no máximo {one:um} {one} por linha e por coluna aplica-se **dentro de cada grelha**. Uma linha do Andar de Baixo não tem nada a ver com uma linha do Andar de Cima.',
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
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): the
  // plant blocks a square, not the row.
      '{E:S} estava na [[grid|grelha]] do Andar de Cima, na coluna 2. A linha 2 é {D:de} e uma planta em vaso bloqueia o quadrado da linha 3.',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      'O Andar de Cima tem duas [[area|áreas]]. {D:S} estava no Quarto, por isso só {E} estava com {V} na Entrada.',
  // ---- lesson-11 ----
  '{D} was on a garden bench. There is one.':
  // ChatGPT review, 2026-12-07: the one bench (GEN-074).
      '{D:S} estava no banco de jardim. Só há um.',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C:S} tinha um caixote do lixo em **exatamente 2 lados**: dois dos quatro quadrados acima, abaixo, à esquerda e à direita desse quadrado têm um caixote do lixo, na [[samearea|mesma área]]. Só um quadrado tem um caixote do lixo acima e outro abaixo.',
  'Tap {sq:E2}.':
      'Toca na {sq:E2}.',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: "em linha reta", as the
  // glossary, and a last sentence with a subject.
      'Para **ver** uma fonte, olha em linha reta para cima, para baixo, para a esquerda ou para a direita. A fonte tem de ser o primeiro objeto nessa direção. É o que acontece nestes dois quadrados.',
  'What stops the view':
      'O que tapa a vista',
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
  // ChatGPT + Gemini (second opinion), 2026-12-06: "tapa a vista" whole,
  // and where it is seen from.
      'Uma parede tapa a vista, a não ser que tenha uma janela ou uma porta aberta ali. Qualquer objeto também tapa a vista. A partir destes dois quadrados, a fonte fica escondida por uma parede ou por um caixote do lixo. {Ones:os} {ones} não tapam a vista.',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B:S} estava numa coluna à **esquerda** {A:de}. À esquerda da coluna 1 não há nada, por isso {A} está na coluna 3.',
  'Tap {sq:B3}.':
      'Toca na {sq:B3}.',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      'Um quadrado para cima e um para a direita são 2 passos, não 1. Conta quantas linhas separam os dois quadrados, faz o mesmo com as colunas e soma os dois números.',
  // ---- lesson-12 ----
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
  // Owner, 2026-12-08 (the en-US book review): the rule names the find.
      'Um caso pode ter uma regra própria, mostrada por cima das afirmações. Aqui, nenhum par de {ones} estava em quadrados vizinhos, **nem na diagonal**, e {V} não estava ao lado de ninguém.',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D:S} estava exatamente 1 coluna à direita {A:de}. Então {A} está num canto da coluna 1, não da coluna 5, e {D} está na coluna 2. A Estação tem um quadrado ali.',
  'Tap {sq:B4}.':
      'Toca na {sq:B4}.',
  'Crossed out all round':
  // ChatGPT review, 2026-12-07: the squares named.
      'Quadrados riscados à volta',
  // ---- lesson-13 ----
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): not the
  // telegraphic "diz: na linha 1, e".
      '{A:S} diz que estava na linha 1 e que estava num banquinho. A linha 1 não tem banquinho. Uma das duas é a mentira.',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
  // ChatGPT + Gemini review, 2026-12-06: "Por isso" and Portugal's « ».
      'Os banquinhos: um fica na linha {C:de} e o outro na linha {B:de}. {A:S} não estava em nenhum. Por isso, «num banquinho» é a mentira.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'Na Entrada, num canto da [[grid|grelha]].',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Começa por quem tem menos quadrados possíveis. Lê outra vez cada palavra. Olha para as linhas e as colunas. Ou pede uma pista.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A:S} estava num banquinho e {B} num tapete redondo. Os três banquinhos e os dois tapetes redondos ficam todos nas colunas 1 e 2.',
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
  // ChatGPT + Gemini review, 2026-12-06: Por isso, as the other lessons here.
  // ChatGPT review, 2026-12-07: there is no rug there for {B}.
      'Todas as linhas têm alguém. Na linha 4, uma planta em vaso e dois arbustos floridos deixam só dois quadrados livres, nas colunas 1 e 2. Só {A} ou {B} pode ficar nessa linha. Como não há lá um tapete redondo para {B}, é {A}.',
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
  // ChatGPT + Gemini (second opinion), 2026-12-06 (Gemini's text): how the
  // squares are ruled out.
      'A linha 2 também tem de ter alguém. As colunas 1 e 2 já estão ocupadas, e a lareira e uma planta em vaso bloqueiam mais dois quadrados. Só fica um livre. Está lá alguém ou {V}, mesmo que ainda não saibas quem ou o quê. Por isso, mais ninguém está na coluna 5.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
  // ChatGPT + Gemini review, 2026-12-06: Ele read as a person.
      '{C:S} estava no tapete redondo. O tapete redondo fica no Quarto, por isso {C} estava no Quarto.',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A:S} estava num banquinho. Os dois banquinhos ficam em linhas diferentes e em colunas diferentes.',
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
  // ChatGPT + Gemini (second opinion), 2026-12-06: each corner in the row
  // of one chair and the column of the other, as Brazil.
      'Imagina os banquinhos como dois cantos de um retângulo. Cada um dos outros dois cantos fica na linha de um banquinho e na coluna do outro. Seja qual for o banquinho {A:de}, mais ninguém pode ficar nesses dois cantos.',
  '{B} was on a two-seat sofa':
      '{B:S} estava num sofá de dois lugares',
  '{D} was in a corner':
      '{D:S} estava num canto',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      '{D:S} estava num canto. Uma planta em vaso ocupa um deles, e os dois quadrados de cruzamento que encontraste também são cantos.',
  'Tap the corner that is left.':
      'Toca no canto que sobra.',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
  // ChatGPT review, 2026-12-07: each square left shares the row or the
  // column of one same square.
      'Quando cada quadrado que sobra para alguém fica na linha ou na coluna de um mesmo quadrado, mais ninguém pode ficar nesse quadrado. Uma pista também ilumina quadrados assim.',
};
