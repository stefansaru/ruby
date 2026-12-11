/// Spanish: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a
/// line that reads differently in one lesson gets a second
/// entry keyed `lesson-03|the line`. A test fails when a
/// line is missing here or is no longer a line of the
/// lessons.
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> esLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      'El primer caso',
  'The goal, the grid, the cards, and placing everyone':
      'Objetivo, tablero, tarjetas y colocación',
  'The scene':
      'El lugar',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      'Aquí desapareció {V}. Las paredes gruesas dividen las casillas en [[area|zonas]]. Cada zona lleva su nombre en una etiqueta.',
  'The cards':
      'Las tarjetas',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
      'Todos los que estaban aquí tienen una tarjeta. Lo que dice cada tarjeta es verdad y te cuenta dónde estaba {one:ese}.',
  'Your goal':
      'Tu objetivo',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Encuentra la casilla de cada uno. Exactamente uno de ellos estaba a solas con {V} en una [[area|zona]]: es {culprit}.',
  '{A} was on a stool':
      '{A}, sobre un taburete',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.':
      '**Sobre** un objeto quiere decir en la casilla donde está ese objeto. Aquí solo hay un taburete, en la Cocina.',
  'Place {A}':
      'Coloca a {A}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'La tarjeta de {A} tiene el marco grueso: la próxima casilla que toques será para {A}. Toca el taburete.',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      'Como máximo uno por fila y columna',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Nunca hay dos en la misma fila ni en la misma columna. Nadie más puede estar en la fila ni en la columna de {A}, así que el juego tacha esas casillas.',
  'Squares have names':
      'Las casillas tienen nombre',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Las columnas se numeran desde la izquierda y las filas, desde arriba. {A} está en la **{sq:B2}**.',
  'Beside the flower bush':
      'Junto al arbusto de flores',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.':
      '**Junto a** quiere decir justo encima, debajo, a la izquierda o a la derecha, en la [[samearea|misma zona]]. Hay tres casillas junto al arbusto de flores.',
  'Place {B}':
      'Coloca a {B}',
  '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.':
      '{B} estaba junto a un arbusto de flores y en la **fila 1**. Solo una de las tres casillas está en la fila 1.',
  'Place {C}':
      'Coloca a {C}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C} estaba en el Pasillo, en la columna 3. El Pasillo solo tiene una casilla en la columna 3.',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      'Nadie dice dónde estaba {V}. Coloca primero a todos los demás: {V} va en la casilla que queda.',
  'The last square':
      'La última casilla',
  'Row 3 and column 1 are still free. They meet on one square.':
      'Aún quedan libres la fila 3 y la columna 1. Se cruzan en una sola casilla.',
  // ---- lesson-02 ----
  'The Controls':
      'Los controles',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Elegir, retirar, marca verde, equis roja, pistas y reiniciar',
  'The buttons':
      'Los botones',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'En esta lección te equivocas a propósito, deshaces el error, pides una pista y empiezas de nuevo.',
  'The selected card':
      'La tarjeta elegida',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'La tarjeta con el marco grueso está **elegida**: la próxima casilla que toques será la suya.',
  'Choose someone else':
      'Elige otra tarjeta',
  "You can place them in any order. Tap {C}'s card to select it.":
      'Puedes colocarlos en el orden que quieras. Toca la tarjeta de {C} para elegirla.',
  'And back':
      'Y vuelve a {A}',
  "Tap {A}'s card.":
      'Toca la tarjeta de {A}.',
  '{A} was on a towel':
      '{A} estaba sobre una toalla',
  'There is one towel. Tap its square.':
      'Solo hay una toalla. Toca su casilla.',
  'The tick':
      'La marca verde',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      '{A} se pone en verde: es la casilla correcta. La marca verde indica que la declaración encaja. Después, el juego elige {one:alsig}.',
  'A mistake, on purpose':
      'Un error, a propósito',
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} estaba en las Lomas, en la fila 3. Aun así, pon a {B} en la fila 1: toca la casilla iluminada.',
  'The red cross':
      'La equis roja',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B} se pone en rojo: es una casilla equivocada. Esa casilla está en las Lomas, así que la declaración sobre las Lomas tiene una marca verde. La casilla no está en la fila 3, así que la declaración sobre la fila 3 tiene una equis roja.',
  'Take it back':
      'Deshaz el error',
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Toca a {B} en el [[grid|tablero]]: sale de su casilla.',
  'The right square':
      'La casilla correcta',
  'The Hills have one square in row 3. Tap it.':
      'Las Lomas solo tienen una casilla en la fila 3. Tócala.',
  'Stuck?':
      '¿Sin ideas?',
  'Tap the lightbulb at the top for hints.':
      'Toca la bombilla de arriba para ver pistas.',
  'The marks':
      'Las marcas',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'A mark is a square left for {C}. The hint says why. Tap Next.':
      'Cada marca indica una casilla que aún es posible para {C}. La pista explica por qué. Toca Siguiente.',
  'One green mark is left. Tap it.':
      'Queda una marca verde. Tócala.',
  'One more statement':
      'Una declaración más',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      'La bombilla de la tarjeta no abre la pista: muestra otra declaración verdadera. Puedes resolver todos los casos sin estas declaraciones extra; están ahí por si quieres una ayudita. Toca la bombilla.',
  'Start again':
      'Empezar de nuevo',
  'The round arrow clears the board. Tap it.':
      'La flecha circular vacía el tablero. Tócala.',
  'On your own':
      'Por tu cuenta',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Resuelve este caso sin ayuda. {TheV} va al final, en la casilla que queda.',
  // ---- lesson-03 ----
  'On and Beside':
      'Sobre y junto a',
  'Objects you can be on, objects that block, and what beside means':
      'Sobre, junto a y objetos que bloquean',
  'Two kinds of objects':
      'Dos tipos de objetos',
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square: a fireplace, a potted plant. No {one} can be there.':
      'Sobre algunos objetos puede estar {one:un}: una cama, una alfombra redonda, un taburete. Otros bloquean su casilla: una chimenea, una planta en maceta. Ahí no puede estar {one:ningun}.',
  'A wide object':
      'Un objeto ancho',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
      'La cama ocupa dos casillas. Quien está **sobre** la cama está en una de ellas.',
  '{A} was on the bed':
      '{A} estaba sobre la cama',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Así que {A} está en una de sus dos casillas. En cualquiera de las dos, {A} está en la fila 1, y nadie más puede estar en esa fila. Deja a {A} para luego.',
  '{C} was on the round rug':
      '{C} estaba sobre la alfombra redonda',
  'There is one round rug. Tap it.':
      'Solo hay una alfombra redonda. Tócala.',
  'Beside the fireplace':
      'Junto a la chimenea',
  // ChatGPT + Gemini (second opinion), 2026-12-06: "...En la Cocina eso son
  // dos casillas." until then.
  '{B} was **beside** a fireplace: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} estaba **junto a** una chimenea: justo a su izquierda, a su derecha, encima o debajo, en la [[samearea|misma zona]]. En la Cocina hay dos casillas así.',
  'Not through a wall':
      'A través de una pared, no',
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Estas dos casillas también tocan la chimenea, pero están en otras [[area|zonas]]. Hay una pared en medio: no están junto a la chimenea.',
  'Not at a corner':
      'En diagonal, tampoco',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      'Estas dos casillas solo tocan la chimenea por una esquina. Las casillas en diagonal nunca cuentan como «junto a».',
  '{C} already has row 3, so the square in row 3 is out.':
      '{C} ya ocupa la fila 3, así que la casilla de la fila 3 queda descartada.',
  'Now {A}':
      'Ahora, {A}',
  '{B} has column 2, so the right half of the bed is out.':
      '{B} ocupa la columna 2, así que la mitad derecha de la cama queda descartada.',
  'One row and one column are left.':
      'Quedan una fila y una columna.',
  // ---- lesson-04 ----
  'Rows and Columns':
      'Filas y columnas',
  'Empty columns, a row that must hold someone, and clashes':
      'Filas, columnas vacías y conflictos',
  'More columns than rows':
      'Más columnas que filas',
  'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.':
      'Cuatro filas, cinco columnas, tres {ones} y {V}. En cada fila hay exactamente uno de ellos, y una columna queda vacía.',
  'Above the statements':
      'Encima de las declaraciones',
  'The game tells you this here, above the statements.':
      'El juego te lo dice aquí, encima de las declaraciones.',
  '{A} was beside a pig':
      '{A} estaba junto a un cerdo',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      'La casilla a la izquierda del cerdo está al otro lado de una pared, así que solo la casilla de encima del cerdo está junto a él.',
  'Tap {sq:E3}.':
      'Toca la casilla de la {sq:E3}.',
  'A row with one free square':
      'Una fila con una casilla libre',
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      'Los arbustos de bayas y las vacas bloquean todas las casillas de la fila 1 salvo una. En cada fila hay alguien o {V}, así que en esa casilla libre tiene que estar alguien o {V}.',
  'Who is it?':
      '¿Quién es?',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
      'Quien esté en la fila 1 es quien ocupa la columna 3. {C} estaba en la columna 3, así que es {C}.',
  'Tap {sq:C1}.':
      'Toca la casilla de la {sq:C1}.',
  'A clash, on purpose':
      'Un conflicto a propósito',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B} estaba junto a un pozo: a su izquierda, encima o a su derecha. La casilla de encima está tachada, pero tócala de todos modos.',
  'Two in one row':
      'Dos en una fila',
  // ChatGPT + Gemini (second opinion), 2026-12-06: no comma splice; the
  // square is wrong. "Eso no puede ser: {B} se pone en rojo, es una
  // casilla equivocada." until then.
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      'Ahora {B} y {A} comparten la fila 3. Eso no puede ser. {B} se pone en rojo porque está en una casilla equivocada.',
  'Tap {B} to lift {B:him} off.':
      'Toca a {B}: sale de su casilla.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the well.":
      'La fila 3 es de {A} y la columna 3 es de {C}. Solo queda la casilla que está a la izquierda del pozo.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'Queda la fila 2. Las columnas 1, 3 y 5 están ocupadas y en la columna 4 hay una vaca.',
  'A tip for later':
      'Un consejo para más adelante',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      'Si no sabes cómo seguir, repasa las filas en las que tiene que haber alguien. Si en una solo queda una casilla libre, ahí hay alguien, o {V}, aunque aún no sepas quién.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Bordes y esquinas',
  'Corners, edges, doors and windows, and a grid with a square missing':
      'Bordes, esquinas, puertas, ventanas y una casilla que falta',
  'A square is missing':
      'Falta una casilla',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'A este [[grid|tablero]] le falta la casilla de arriba a la derecha. Una casilla que falta no existe: nadie puede estar en ella.',
  'In front of a window':
      'Delante de una ventana',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**Delante de** una ventana: la ventana está en un lado de la casilla. La única ventana está en el lado derecho de la casilla iluminada.',
  '{C} was in front of a window.':
      '{C} estaba delante de una ventana.',
  'In front of a door':
      'Delante de una puerta',
  'A door sits on the wall between two squares. Both are in front of it.':
      'Una puerta está en la pared que hay entre dos casillas. Las dos están delante de la puerta.',
  // ChatGPT + Gemini review, 2026-12-06: "lo está" cannot stand for "en
  // el borde".
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
      '{B} estaba delante de una puerta y en el borde. Solo una de las dos casillas está en el borde.',
  'Corners of the grid':
      'Esquinas del tablero',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Una **esquina** toca el contorno del [[grid|tablero]] por arriba o por abajo y también por la izquierda o por la derecha. La casilla que falta crea dos esquinas más, a su lado.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A} estaba en una esquina. Las columnas 1 y 5 están ocupadas. Queda una sola esquina.',
  'The edge':
      'El borde',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'En el **borde** quiere decir que al menos un lado de la casilla está en el contorno del [[grid|tablero]].',
  'Corners of an area':
      'Esquinas de una zona',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Una esquina de una [[area|zona]] tiene una pared arriba o abajo y otra a la izquierda o a la derecha. Una pared puede formar parte del contorno del tablero o separar dos zonas.',
  'Place {D}':
      'Coloca a {D}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D} estaba en una esquina del Jardín. Quedan las filas 4 y 5 y las columnas 2 y 3. Ahí el Jardín tiene dos casillas, y una es una esquina.',
  'Row 4 and column 2 are left.':
      'Quedan la fila 4 y la columna 2.',
  // ---- lesson-06 ----
  'Row 3 and column 2 are left.':
      'Quedan la fila 3 y la columna 2.',
  'Above, Below, Left, Right':
      'Arriba, abajo, izquierda, derecha',
  // ChatGPT + Gemini review, 2026-12-06: 104 characters for about 60.
  'Above, below, left and right of someone, exact distances, diagonals':
      'Arriba, abajo, izquierda, derecha, distancias y diagonales',
  'Comparing two':
      'Comparar a dos',
  'These statements say where one {one} was compared with another. Each word has one meaning.':
      'Estas declaraciones dicen dónde estaba {one:un} en comparación con {one:otro}. Cada palabra tiene un solo significado.',
  'In a row above':
      'En una fila más arriba',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B} estaba **en una fila más arriba** que {D}: cualquier fila más alta, en cualquier columna. No quiere decir justo encima.',
  'Exactly 2 columns':
      'Exactamente 2 columnas',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      '**Exactamente 2 columnas más a la izquierda** que {A}: la columna queda fijada, la fila queda libre.',
  'Same diagonal':
      'La misma diagonal',
  'On the **same diagonal**: as many rows apart as columns apart.':
      'En la **misma diagonal**: tantas filas de distancia como columnas de distancia.',
  'Start with {C}':
      'Empieza por {C}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C} estaba en una esquina. {A} estaba una fila más abajo que {C} y más a la izquierda. Así que {C} no está en la fila de abajo ni en la columna 1.',
  'Not the bottom row, not column 1: one corner is left.':
      'Ni la fila de abajo ni la columna 1: queda una sola esquina.',
  "{A}'s row":
      'La fila de {A}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Exactamente una fila más abajo que {C}: {A} está en la fila 2.',
  "{B}'s row":
      'La fila de {B}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B} está 2 columnas más a la izquierda que {A} y en la misma diagonal. Por eso también está a 2 filas de distancia. No hay ninguna fila que esté 2 filas por encima de la fila 2, así que {B} está en la fila 4.',
  "{D}'s row":
      'La fila de {D}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D} estaba más abajo que {A}, y {B} estaba más arriba que {D}. Más abajo que la fila 4 solo está la fila 5.',
  "{A}'s column":
      'La columna de {A}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B} está 2 columnas más a la izquierda, {D} está más a la derecha, y la columna 5 es de {C}. Quedan las columnas 3 y 4 de la fila 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'Si eliges la columna 4, {D} tendría que estar en la columna 5, que ya está ocupada.',
  'Two columns left of {A}, in row 4.':
      'Dos columnas más a la izquierda que {A}, en la fila 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'Más a la derecha que {A}, en la fila 5: columna 4 o 5, y la columna 5 está ocupada.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'No, o y el único',
  'Not, either-or, the only one, and an object in the same row':
      'No, o, el único y objetos en la misma fila',
  'The only one':
      'El único',
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
      '{B} era **{unico:B}** que estaba sobre un taburete: nadie más, ni siquiera {V}, estaba sobre ninguno.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B} **no** estaba en el Jardín. Eso descarta el taburete del Jardín.',
  'In the same row':
      'En la misma fila',
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
      '{C} tenía una chimenea **en su fila**: en algún lugar de la misma fila, a cualquier distancia. Las paredes no importan. La única chimenea está en la fila 1.',
  '{C} was **not** in the Living Room, and the fireplace itself blocks its square.':
      '{C} **no** estaba en el Salón, y la propia chimenea bloquea su casilla.',
  'One of two areas':
      'Una de dos zonas',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A} estaba en la Cocina **o** en el Jardín. La declaración no dice en cuál. Lo deciden las otras declaraciones.',
  'The Kitchen?':
      '¿La Cocina?',
  "One of these is in {C}'s column. The other is beside the fireplace, and {A} was **not** beside a fireplace.":
      'Una de estas casillas está en la columna de {C}. La otra está junto a la chimenea, pero {A} **no** estaba junto a ninguna chimenea.',
  'So the Garden':
      'Entonces, el Jardín',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      'La columna 1 es de {C}. La fila 3 y la columna 4 son de {B}. El taburete también queda descartado: solo {B} estaba sobre un taburete.',
  'Without the stool, one square of the Garden is left.':
      'Sin el taburete, queda una sola casilla del Jardín.',
  'Row 2 and column 2 are left.':
      'Quedan la fila 2 y la columna 2.',
  // ---- lesson-08 ----
  'Company':
      'Compañía',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'Alone, alone with, exactly one other, more, and how {V} counts':
      'Solo, a solas con, contar en zonas y cómo cuenta {V}',
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      'Estas declaraciones cuentan cuántos compartían una [[area|zona]]. {TheV} también cuenta, y la declaración lo dice.',
  'Alone':
      'Solo, sola',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Solo** o **sola**: no había nadie más en esa [[area|zona]], ni siquiera {V}.',
  'Alone with':
      'A solas con',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**A solas con** {C}: en la [[area|zona]] había exactamente dos, {C} y quien lo dice.',
  'Exactly 1 other':
      'Exactamente 1 más',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      '**Exactamente 1 más**: cuenta a todos los que estaban en la [[area|zona]], menos a quien habla. {TheV} también cuenta.',
  '{B} and {C} share an area':
      'Zona de {B} y {C}',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
      '{B} está en la columna 3 y {C} en la columna 1. Comparten una [[area|zona]], pero están en filas distintas. La fila 3 es de {D}. Solo estas dos casillas del Bar cumplen todas las condiciones.',
  'Column 3 of the Bar.':
      'La columna 3 del Bar.',
  "Column 1 of the Bar, not in {B}'s row.":
      'La columna 1 del Bar, pero no en la fila de {B}.',
  "{D}'s one other":
      'Quién más estaba con {D}',
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      '{B} estaba a solas con {C}, y {A} estaba {solo:A}. Así que con {D} solo puede estar {V}, en la fila 4 o en la 5.',
  'Where {D} was':
      'Dónde estaba {D}',
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      '{D} estaba en la fila 3. El Restaurante no tiene ninguna casilla libre en las filas 4 y 5, y la única que tiene el Vestíbulo está en la propia columna de {D}. La Terraza tiene una.',
  'Tap the square on the Terrace.':
      'Toca la casilla de la Terraza.',
  'More in one area':
      'Más en una zona',
  // The statement's two sentences (owner, 2026-12-08, the en-US book
  // review).
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
      'Cuenta {ones:los} y {V}. El total en el Jardín era **mayor** que en el Vestíbulo, así que en el Jardín había alguien. {TheV} está con {D}, y todos los demás ya están colocados. Así que en el Jardín estaba {A}.',
  'In the Garden, columns 1, 3 and 4 are taken.':
      'En el Jardín, las columnas 1, 3 y 4 están ocupadas.',
  'Row 4 and column 5 are left.':
      'Quedan la fila 4 y la columna 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} comparte [[area|zona]] con exactamente {one:un}. Así que nunca está en la zona de alguien que estaba solo, ni en la de alguien que estaba a solas con otro.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Sombreros, gafas y recuentos',
  // ChatGPT + Gemini review, 2026-12-06: glasses are not "ropa".
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Sombreros, gafas, {men}, {women} y declaraciones generales',
  'Hats and glasses':
      'Sombreros y gafas',
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      '{ones:Algunos} llevan sombrero o gafas. Se ve en su retrato y en su tarjeta. Solo importa cuando una declaración habla de ello.',
  'Statements about everyone':
      'Declaración general',
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
      'Nadie dice estas declaraciones, y siempre son verdad. Hablan de todos los del caso a la vez, no de {one:un} en concreto.',
  'Everyone with glasses':
      'Todos los que llevaban gafas',
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Solo {B} lleva gafas, así que {B} estaba sobre un taburete. {B} estaba en el Bar, y el Bar tiene un solo taburete.',
  'Tap the stool in the Bar.':
      'Toca el taburete del Bar.',
  'Everyone with a hat':
      'Todos con sombrero',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A} y {D} llevan sombrero, así que los dos estaban en el borde. {A} además estaba en una esquina, y la columna 5 es de {B}. Quedan dos esquinas.',
  '{D} was in row 5, so the bottom corner is out.':
      '{D} estaba en la fila 5, así que la esquina de abajo queda descartada.',
  // ChatGPT + Gemini (second opinion), 2026-12-06: not two on one chair
  // ("Dos sobre una silla" until then).
  'Two on a stool':
      'Dos sobre taburetes',
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      'Contando {V}, había exactamente **2** sobre taburetes. {B} está sobre uno. El taburete del Vestíbulo está en su misma fila, así que sobre el taburete del Jardín estaba alguien o {V}.',
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      'El taburete del Jardín está en la columna 3, y la columna 3 es de {C}.',
  'Exactly 1 other {man}':
      'Exactamente 1 {man} más',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      '{TheV} nunca cuenta en una declaración sobre {men} o {women}. {B} está en el Bar, así que el {man} que está con {C} en el Jardín es {D}.',
  "Row 5 of the Garden, and column 1 is {A}'s.":
      'La fila 5 del Jardín, y la columna 1 es de {A}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Dos tableros',
  'Two grids, the same grid, the same position on another grid':
      'Dos tableros y posiciones iguales',
  'Two grids':
      'Dos tableros',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Este caso tiene [[twogrids|dos tableros]]. La regla de como máximo {one:un} por fila y por columna vale **dentro de cada tablero**. Una fila de la Planta baja no tiene nada que ver con una fila de la Planta alta.',
  'Its own numbers':
      'Sus propios números',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      // ChatGPT + Gemini (second opinion), 2026-12-06: which statements
      // name a grid; one "cualquiera". "..., así que una declaración dice de
      // qué tablero habla. Cualquiera puede estar en cualquiera de los dos
      // tableros." until then.
      'Cada [[grid|tablero]] tiene sus propias filas y columnas, numeradas desde el 1. Cuando una declaración indica una fila o una columna, dice de qué tablero es. Cualquiera puede estar en uno u otro tablero.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} estaba en la Cocina, en una esquina del [[grid|tablero]]. La Cocina solo tiene una.',
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} estaba sobre el sofá de dos plazas, en la columna 3 de la Planta baja: fila 1 o fila 2. Allí la fila 1 es de {A}.',
  'Same position':
      'La misma posición',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**La misma posición**, en [[twogrids|otro tablero]]: la misma fila y la misma columna. {B} está en la {sq:1:C2}, así que {D} está en la {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Toca la casilla de la {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C} estaba en el [[twogrids|mismo tablero]] que {A}, en la fila 3. Las columnas 1 y 3 de la Planta baja están ocupadas.',
  'Place {E}':
      'Coloca a {E}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      '{E} estaba en el [[grid|tablero]] de la Planta alta, en la columna 2. La fila 2 es de {D} y una planta en maceta bloquea la fila 3.',
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      'La Planta baja está completa: tres filas, tres {ones}. En la Planta alta quedan la fila 3 y la columna 1.',
  'Another area':
      'Otra zona',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      'La Planta alta tiene dos [[area|zonas]]. {D} estaba en el Dormitorio, así que solo {E} estaba con {V} en el Pasillo.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Ver y contar pasos',
  'Seeing an object, steps apart, an object on two sides':
      'Ver un objeto, pasos de distancia, un objeto en dos lados',
  '{D} was on a garden bench. There is one.':
      '{D} estaba sobre el banco de jardín. Solo hay uno.',
  'On exactly 2 sides':
      'En exactamente 2 lados',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C} tenía una papelera en **exactamente 2 lados**: en dos de las cuatro casillas de encima, debajo, a la izquierda y a la derecha de esa casilla hay una papelera, en la [[samearea|misma zona]]. Solo una casilla tiene una papelera encima y otra debajo.',
  'Tap {sq:E2}.':
      'Toca la casilla de la {sq:E2}.',
  'Seeing':
      'Ver',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
      '**Ver** una fuente: mira en línea recta hacia arriba, hacia abajo, a la izquierda o a la derecha. El primer objeto que encuentras tiene que ser una fuente. Eso ocurre desde estas dos casillas.',
  'What stops the view':
      'Lo que corta la vista',
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      'Una pared corta la vista, salvo que tenga ahí una ventana o una puerta abierta. Cualquier objeto también la corta: desde estas dos casillas, una pared o una papelera tapa la fuente. {ones:Los} no la cortan.',
  'Where {A} was':
      'Dónde estaba {A}',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B} estaba en una columna más a la **izquierda** que {A}. A la izquierda de la columna 1 no hay nada, así que {A} está en la columna 3.',
  'Steps':
      'Pasos',
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      '**3 pasos**: las filas de distancia más las columnas de distancia suman 3. De las casillas que le quedan a {B}, a la izquierda de {A}, solo una está a 3 pasos.',
  'Tap {sq:B3}.':
      'Toca la casilla de la {sq:B3}.',
  'Row 5 and column 1 are left.':
      'Quedan la fila 5 y la columna 1.',
  'Steps are never diagonal':
      'Los pasos no son diagonales',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      'Una casilla hacia arriba y una a la derecha son 2 pasos, no 1. Cuenta las filas de distancia, luego las columnas de distancia, y súmalas.',
  // ---- lesson-12 ----
  'No Touching':
      'Sin casillas contiguas',
  // ChatGPT review + agent, 2026-12-06: the line had lost the "nobody".
  'A case with its own rule: nobody next to anybody':
      'Sin casillas contiguas, ni siquiera en diagonal',
  'A rule for this case':
      'Una regla para este caso',
  // The find said too, as the rule line says it (owner, 2026-12-08, the
  // en-US book review).
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
      'Un caso puede tener una regla propia, que aparece encima de las declaraciones. Aquí no había dos {ones} en casillas contiguas, **ni siquiera en diagonal**, y {V} no estaba en una casilla contigua a la de nadie.',
  '{D} and {A}':
      '{D} y {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D} estaba exactamente 1 columna más a la derecha que {A}. Así que {A} está en una esquina de la columna 1, no de la columna 5, y {D} está en la columna 2. La Estación solo tiene ahí una casilla.',
  'Tap {sq:B4}.':
      'Toca la casilla de la {sq:B4}.',
  'Crossed out all round':
      'Casillas tachadas alrededor',
  'The game also crosses out every square that touches {D}, corners included.':
      'El juego también tacha todas las casillas contiguas a la de {D}, incluidas las diagonales.',
  'The bottom corner touches {D} diagonally, so {A} takes the top one.':
      'La esquina de abajo es contigua en diagonal a la casilla de {D}, así que {A} ocupa la de arriba.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B} estaba en el Parque. Tres de sus casillas son contiguas a la de {A}, y otra más está en la fila de {A}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C} estaba en la Carretera. Las filas 1 y 2 están ocupadas. En la fila 3, la casilla de la columna 3 es de {B} y la de la columna 4 es contigua a la casilla de {B}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Quedan la fila 5 y la columna 4, y esa casilla no es contigua a la de nadie.',
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      'Una declaración falsa',
  'A case with its own rule: one statement is false':
      'Un caso con su propia regla: una declaración es falsa',
  'One false statement':
      'Una declaración falsa',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'La regla de este caso: exactamente **una** declaración es falsa. Todas las demás son verdaderas.',
  'Two that cannot both be true':
      'Una de las dos es falsa',
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
      // ChatGPT + Gemini (second opinion), 2026-12-06: two statements, not
      // one with two conditions. "{A} dice: en la fila 1, y sobre una silla.
      // ... Una de las dos es la mentira." until then.
      '{A} dice dos cosas: «Estaba en la fila 1» y «Estaba sobre un taburete». En la fila 1 no hay ningún taburete. Una de las dos declaraciones es falsa.',
  'So the others are true':
      'Así que las demás son verdad',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Solo hay una mentira, y es una de las declaraciones de {A}. Todo lo que dicen {B} y {C} es verdad.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'En el Pasillo, en una esquina del [[grid|tablero]].',
  'Beside a flower bush, in row 2.':
      'Junto a un arbusto de flores, en la fila 2.',
  'Which one is the lie?':
      '¿Cuál es la mentira?',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      'Los taburetes: uno está en la fila de {C} y el otro en la fila de {B}. {A} no estaba sobre ninguno. Así que la mentira es «sobre un taburete».',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.":
      'Así que es verdad lo que dice {A}: «en la fila 1». Las columnas 1 y 3 están ocupadas y un arbusto de flores bloquea la casilla de la columna 4.',
  'Row 3 and column 4 are left.':
      'Quedan la fila 3 y la columna 4.',
  'When you are stuck':
      'Cuando no sepas cómo seguir',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Empieza por quien tenga menos casillas posibles. Vuelve a leer cada palabra. Repasa las filas y las columnas. O pide una pista.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  'Two in Two Columns':
      'Dos en dos columnas',
  'Two who fill two columns, and a row only one can reach':
      // ChatGPT + Gemini (second opinion), 2026-12-06: both deductions of
      // the English ("Grupos que ocupan filas o columnas" until then).
      'Dos en dos columnas y una fila que solo uno puede ocupar',
  'Stools and round rugs':
      'Taburetes y alfombras redondas',
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A} estaba sobre un taburete y {B} sobre una alfombra redonda. Los tres taburetes y las dos alfombras redondas están en las columnas 1 y 2.',
  'Two {ones}, two columns':
      'Dos {ones}, dos columnas',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      // ChatGPT + Gemini (second opinion), 2026-12-06: the game's "ocupan",
      // "cada cual" for two girls too. "Ocupen las casillas que ocupen, {A}
      // y {B} llenan entre los dos las columnas 1 y 2, una cada uno. ..."
      // until then.
      'Estén donde estén, {A} y {B} ocupan las columnas 1 y 2: cada cual ocupa una. Nadie más puede estar en esas dos columnas.',
  'Only one can reach row 4':
      'Solo uno llega a la fila 4',
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
      'En cada fila hay alguien. En la fila 4, una planta en maceta y dos arbustos de flores dejan libres dos casillas, las dos en las columnas 1 y 2. Así que en esa fila tiene que estar {A} o {B}. Como allí no hay ninguna alfombra redonda para {B}, tiene que estar {A}.',
  'The stool in row 4.':
      'El taburete de la fila 4.',
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      'Ahora la columna 2 es de {A}. {B} se queda con la alfombra redonda de la columna 1.',
  'One free square':
      'Una sola casilla libre',
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      // ChatGPT + Gemini (second opinion), 2026-12-06: the thing may hold
      // the row too; why one square is left. "En la fila 2 también tiene que
      // haber alguien. Las columnas 1 y 2, la mesa y el estante dejan una
      // casilla. Ahí hay alguien, o {V}, aunque aún no sepas cuál. ..."
      // until then.
      'La fila 2 tampoco puede quedar vacía. Las columnas 1 y 2 están ocupadas, y la chimenea y una planta en maceta bloquean otras dos casillas. Solo queda una. Ahí está alguien o está {V}, aunque aún no sepas quién o qué. Así que nadie más puede estar en la columna 5.',
  'Beside a flower bush':
      'Junto a un arbusto de flores',
  "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      '{D} estaba junto a un arbusto de flores. Cuatro casillas del Jardín están junto a uno. La fila 3 es de {B}, y la columna 5 queda descartada.',
  'One of the four is left.':
      'Queda una de las cuatro.',
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the fireplace, and {C} was not beside a fireplace.':
      '{C} y {V} ocupan la casilla libre de la fila 2 y la casilla de la fila 1 en la columna 3. La de la fila 1 está junto a la chimenea, y {C} no estaba junto a ninguna chimenea.',
  'Row 1 and column 3 are left.':
      'Quedan la fila 1 y la columna 3.',
  'Rows and columns that are full':
      'Filas y columnas llenas',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Dos {ones} que solo pueden estar en las mismas dos columnas ocupan una columna cada cual. Lo mismo ocurre con dos en dos filas, o tres en tres. Ahí no cabe nadie más.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      'Casillas de cruce',
  'Crossing squares: where nobody else can be':
      'Casillas de cruce: donde no puede estar nadie más',
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C} estaba sobre la alfombra redonda. Está en el Dormitorio, así que {C} estaba en el Dormitorio.',
  'Two stools':
      'Dos taburetes',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A} estaba sobre un taburete. Los dos taburetes están en filas distintas y en columnas distintas.',
  'Crossing squares':
      'Casillas de cruce',
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      'Imagina los taburetes como dos esquinas de un rectángulo. Las otras dos esquinas comparten fila o columna con cada taburete. Sea cual sea el taburete de {A}, nadie más puede estar en ellas.',
  '{B} was on a two-seat sofa':
      '{B} estaba sobre un sofá de dos plazas',
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      'Un sofá de dos plazas está en la fila 1 y el otro en la columna 5. La columna de {C} descarta una casilla del primero, así que a {B} le quedan tres casillas.',
  'One square lines up with all':
      'Una casilla en línea con todas',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      'La esquina de arriba a la derecha está en la fila 1 y en la columna 5: comparte fila o columna con cada una de las tres casillas que le quedan a {B}. Esté donde esté {B}, nadie más puede estar en esa esquina.',
  '{D} was in a corner':
      '{D} estaba en una esquina',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      '{D} estaba en una esquina. Una planta en maceta ocupa una, y las dos casillas de cruce que encontraste también son esquinas.',
  'Tap the corner that is left.':
      'Toca la esquina que queda.',
  "The stool in row 5 is in {D}'s row.":
      'El taburete de la fila 5 está en la fila de {D}.',
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      // ChatGPT + Gemini review, 2026-12-06: "sobre" is the word for "on".
      'La columna 5 es de {D}, así que {B} está sobre el sofá de dos plazas de la fila 1, en la casilla que queda.',
  'Squares nobody else can take':
      'Nadie más en esas casillas',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Cuando todas las casillas que le quedan a alguien comparten fila o columna con una misma casilla, nadie más puede estar en ella. La pista también ilumina esas casillas.',
};
