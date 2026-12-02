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
      'El objetivo, el tablero, las tarjetas y cómo colocar a todos',
  'The scene':
      'El lugar',
  "This is where it happened. Thick walls split the squares into [[area|areas]]. Each area's name hangs on a tab.":
      'Aquí ocurrió todo. Las paredes gruesas dividen las casillas en [[area|zonas]]. El nombre de cada zona cuelga de una etiqueta.',
  'The cards':
      'Las tarjetas',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} stood.':
      'Todos los que estaban aquí tienen una tarjeta. Lo que dice una tarjeta es verdad, y te cuenta dónde estaba {one:ese}.',
  'Your goal':
      'Tu objetivo',
  "Find everyone's square. Exactly one of them shared an [[area|area]] with {V}: that is {culprit}.":
      'Encuentra la casilla de cada uno. Exactamente uno de ellos compartía [[area|zona]] con {V}: es {culprit}.',
  '{A} was on a chair':
      '{A} estaba sobre una silla',
  '**On** an object means standing on the square that holds it. This scene has one chair, in the Kitchen.':
      '**Sobre** un objeto quiere decir en la casilla donde está ese objeto. Aquí solo hay una silla, en la Cocina.',
  'Place {A}':
      'Coloca a {A}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the chair.":
      'La tarjeta de {A} tiene el marco grueso: la próxima casilla que toques será para {A}. Toca la silla.',
  'One in each row and column':
      'Uno en cada fila y columna',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Nunca hay dos en la misma fila ni en la misma columna. Nadie más puede estar en la fila ni en la columna de {A}, así que el juego tacha esas casillas.',
  'Squares have names':
      'Las casillas tienen nombre',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Las columnas y las filas tienen números: las columnas desde la izquierda, las filas desde arriba. {A} está en la **{sq:B2}**.',
  'Beside the tree':
      'Junto al árbol',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the tree.':
      '**Junto a** quiere decir justo encima, debajo, a la izquierda o a la derecha, en la [[samearea|misma zona]]. Hay tres casillas junto al árbol.',
  'Place {B}':
      'Coloca a {B}',
  '{B} was beside a tree and in **row 1**. Only one of the three squares is in row 1.':
      '{B} estaba junto a un árbol y en la **fila 1**. Solo una de las tres casillas está en la fila 1.',
  'Place {C}':
      'Coloca a {C}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C} estaba en el Pasillo, en la columna 3. El Pasillo solo tiene una casilla en la columna 3.',
  'The silent one':
      'Quien no dice nada',
  '{TheV} has no statement. Place everyone else first: {V} takes the square that is left.':
      '{TheV} no tiene ninguna declaración. Coloca primero a todos los demás: {V} va en la casilla que queda.',
  'The last square':
      'La última casilla',
  'One row and one column are still free. They meet on one square.':
      'Aún quedan libres una fila y una columna. Se cruzan en una sola casilla.',
  // ---- lesson-02 ----
  'The Controls':
      'Los controles',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Elegir, quitar, marcas verdes y equis rojas, pistas, empezar de nuevo',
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
      'Y vuelve atrás',
  "Tap {A}'s card.":
      'Toca la tarjeta de {A}.',
  '{A} was on a towel':
      '{A} estaba sobre una toalla',
  'There is one towel. Tap its square.':
      'Solo hay una toalla. Toca su casilla.',
  'The tick':
      'La marca verde',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      '{A} se pone en verde: es la casilla correcta. La marca verde dice que la declaración encaja. Después, el juego elige {one:alsig}.',
  'A mistake, on purpose':
      'Un error, a propósito',
  '{B} was in the Sea, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} estaba en el Mar, en la fila 3. Aun así, pon a {B} en la fila 1: toca la casilla iluminada.',
  'The red cross':
      'La equis roja',
  '{B} turns red: the wrong square. It is in the Sea, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B} se pone en rojo: es una casilla equivocada. Está en el Mar, así que esa declaración tiene una marca verde. No está en la fila 3, así que esa otra tiene una equis roja.',
  'Take it back':
      'Deshaz el error',
  'Tap {B} on the [[grid|grid]] to lift {B} off again.':
      'Toca a {B} en el [[grid|tablero]] para retirar su ficha.',
  'The right square':
      'La casilla correcta',
  'The Sea has one square in row 3. Tap it.':
      'El Mar solo tiene una casilla en la fila 3. Tócala.',
  'Stuck?':
      '¿Sin ideas?',
  'Tap the lamp for hints.':
      'Toca la bombilla para ver pistas.',
  'The marks':
      'Las marcas',
  'A mark is a square left for {C}. The bar says why; the lamp goes on.':
      'Una marca es una casilla libre para {C}. La barra dice por qué; la bombilla sigue.',
  'One green mark is left. Tap it.':
      'Queda una marca verde. Tócala.',
  'One more statement':
      'Una declaración más',
  'The **+** on a card gives another true statement. No case needs them; they are there when you want a nudge. Tap it.':
      'El **+** de una tarjeta da otra declaración verdadera. Ningún caso las necesita; están ahí por si quieres un empujoncito. Tócalo.',
  'Start again':
      'Empezar de nuevo',
  'The round arrow clears the board. Tap it.':
      'La flecha circular vacía el tablero. Tócala.',
  'Your turn':
      'Te toca',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Resuelve este caso por tu cuenta. {TheV} va al final, en la casilla que queda.',
  // ---- lesson-03 ----
  'On and Beside':
      'Sobre y junto a',
  'Objects you can be on, objects that block, and what beside means':
      'Objetos sobre los que se puede estar, objetos que bloquean y qué quiere decir «junto a»',
  'Two kinds of objects':
      'Dos tipos de objetos',
  'Some objects can hold a {one}: a bed, a rug, a chair. Others block their square: a table, a shelf. Nobody stands there.':
      'Sobre algunos objetos puede estar {one:un}: una cama, una alfombra, una silla. Otros bloquean su casilla: una mesa, un estante. Ahí no puede estar nadie.',
  'A wide object':
      'Un objeto ancho',
  'The bed covers two squares. Someone **on** the bed stands on one of them.':
      'La cama ocupa dos casillas. Quien está **sobre** la cama está en una de ellas.',
  '{A} was on the bed':
      '{A} estaba sobre la cama',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Así que {A} está en una de sus dos casillas. En cualquiera de las dos, {A} está en la fila 1, y nadie más puede estar en esa fila. Deja a {A} para luego.',
  '{C} was on the rug':
      '{C} estaba sobre la alfombra',
  'There is one rug. Tap it.':
      'Solo hay una alfombra. Tócala.',
  'Beside the table':
      'Junto a la mesa',
  '{B} was **beside** a table: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} estaba **junto a** una mesa: justo a su izquierda, a su derecha, encima o debajo, en la [[samearea|misma zona]]. En la Cocina eso son dos casillas.',
  'Not through a wall':
      'A través de una pared, no',
  'These two squares touch the table too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Estas dos casillas también tocan la mesa, pero están en otras [[area|zonas]]. Hay una pared en medio: no están junto a la mesa.',
  'Not at a corner':
      'En diagonal, tampoco',
  'These two touch the table only at a corner. Diagonals never count.':
      'Estas dos solo tocan la mesa en diagonal. Las diagonales nunca cuentan.',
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
      'Columnas vacías, una fila donde tiene que haber alguien, y choques',
  'More columns than rows':
      'Más columnas que filas',
  'Four rows, five columns, four {ones}. Every row holds exactly one of them and one column stays empty. The game says so above the statements.':
      'Cuatro filas, cinco columnas, cuatro {ones}. En cada fila hay exactamente {one:un}, y una columna queda vacía. El juego lo dice encima de las declaraciones.',
  '{A} was beside a barrel':
      '{A} estaba junto a un barril',
  'The square to its left is across a wall, so only the square above the barrel is beside it.':
      'La casilla de su izquierda está al otro lado de una pared, así que solo la casilla de encima del barril está junto a él.',
  'Tap {sq:E3}.':
      'Toca la {sq:E3}.',
  'A row with one free square':
      'Una fila con una casilla libre',
  'Trees block row 1 except for one square. Every row holds someone, so someone is on that square, whoever it is.':
      'Los árboles bloquean la fila 1, menos una casilla. En cada fila hay alguien, así que alguien está en esa casilla, sea quien sea.',
  'Who is it?':
      '¿Quién es?',
  'Whoever is in row 1 is the one {one} of column 3. {C} was in column 3. So it is {C}.':
      'Quien esté en la fila 1 es {one:unico} de la columna 3. {C} estaba en la columna 3. Así que es {C}.',
  'Tap {sq:C1}.':
      'Toca la {sq:C1}.',
  'A clash, on purpose':
      'Un choque, a propósito',
  '{B} was beside a crate: left of it, above it or right of it. Try the square above it.':
      '{B} estaba junto a una caja: a su izquierda, encima o a su derecha. Prueba con la casilla de encima.',
  'Two in one row':
      'Dos en una fila',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      'Ahora {B} y {A} comparten la fila 3. Eso no puede ser: {B} se pone en rojo, es una casilla equivocada.',
  'Tap {B} to lift {B} off.':
      'Toca a {B} para retirar su ficha.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the crate.":
      'La fila 3 es de {A} y la columna 3 es de {C}. Solo queda la casilla que está a la izquierda de la caja.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'Queda la fila 2. Las columnas 1, 3 y 5 están ocupadas y en la columna 4 hay una vaca.',
  'A tip for later':
      'Un consejo para más adelante',
  'When stuck, look along rows and columns. One with a single free square must hold someone, even before you know who.':
      'Si no sabes cómo seguir, repasa las filas y las columnas. Si en una solo queda una casilla libre, ahí tiene que haber alguien, aunque aún no sepas quién.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Bordes y esquinas',
  'Corners, edges, doors and windows, and a grid with a piece missing':
      'Esquinas, bordes, puertas y ventanas, y un tablero al que le falta un trozo',
  'A piece is missing':
      'Falta un trozo',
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
  '{B} was in front of a door, and in the Hall.':
      '{B} estaba delante de una puerta, y en el Pasillo.',
  'Corners of the grid':
      'Esquinas del tablero',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Una **esquina** tiene el contorno del [[grid|tablero]] encima o debajo, y también a la izquierda o a la derecha. La casilla que falta crea dos esquinas más, a su lado.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A} estaba en una esquina. Las columnas 1 y 5 están ocupadas. Queda una sola esquina.',
  'The edge':
      'El borde',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'En el **borde** quiere decir que al menos un lado de la casilla está en el contorno del [[grid|tablero]].',
  'Corners of an area':
      'Esquinas de una zona',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Una esquina de una [[area|zona]] tiene una pared encima o debajo, y una pared a la izquierda o a la derecha. Una pared es el contorno del tablero o el límite entre dos zonas.',
  'Place {D}':
      'Coloca a {D}',
  '{D} was in a corner of the Garden, on the edge. That makes three squares, and two of them are in column 5, which is taken.':
      '{D} estaba en una esquina del Jardín, en el borde. Eso son tres casillas, y dos de ellas están en la columna 5, que está ocupada.',
  'Row 3 and column 2 are left.':
      'Quedan la fila 3 y la columna 2.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Arriba, abajo, izquierda, derecha',
  'Above, below, left and right of someone, exact distances, diagonals':
      'Más arriba, más abajo, más a la izquierda y más a la derecha que alguien, distancias exactas, diagonales',
  'Comparing two':
      'Comparar dos casillas',
  'These statements say where one {one} stood compared with another. Each word has one meaning.':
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
  'One corner is left.':
      'Queda una sola esquina.',
  "{A}'s row":
      'La fila de {A}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Exactamente una fila más abajo que {C}: {A} está en la fila 2.',
  "{B}'s row":
      'La fila de {B}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B} está 2 columnas más a la izquierda que {A} y en la diagonal de {A}, así que también a 2 filas de distancia. Dos filas más arriba que la fila 2 no hay ninguna fila. {B} está en la fila 4.',
  "{D}'s row":
      'La fila de {D}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D} estaba más abajo que {A}, y {B} estaba más arriba que {D}. Más abajo que la fila 4 solo está la fila 5.',
  "{A}'s column":
      'La columna de {A}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B} está 2 columnas más a la izquierda, {D} está más a la derecha, y la columna 5 es de {C}. Quedan las columnas 3 y 4 de la fila 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'Desde la columna 4, {D} necesitaría la columna 5, que está ocupada.',
  'Two columns left of {A}, in row 4.':
      'Dos columnas más a la izquierda que {A}, en la fila 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'Más a la derecha que {A}, en la fila 5: columna 4 o 5, y la columna 5 está ocupada.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'No, o, único',
  'Not, either-or, the only one, and an object in the same row':
      'No, una zona o la otra, el único, y un objeto en la misma fila',
  'The only one':
      'El único',
  '{B} was the **only** {one} on a chair. That is true of {B} and false of everybody else, {V} included.':
      '{B} era **{unico:B}** que estaba sobre una silla. Es verdad para {B} y falso para todos los demás, también para {V}.',
  '{B} was **not** in the Garden. That rules out the chair in the Garden.':
      '{B} **no** estaba en el Jardín. Eso descarta la silla del Jardín.',
  'In the same row':
      'En la misma fila',
  '{C} had a table **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only table is in row 1.':
      '{C} tenía una mesa **en su fila**: en algún lugar de la misma fila, a cualquier distancia. Las paredes no importan. La única mesa está en la fila 1.',
  '{C} was **not** in the Living Room, and the table itself blocks its square.':
      '{C} **no** estaba en el Salón, y la propia mesa bloquea su casilla.',
  'One of two areas':
      'Una de dos zonas',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A} estaba en la Cocina **o** en el Jardín. La declaración no dice en cuál. Lo deciden las otras declaraciones.',
  'The Kitchen?':
      '¿La Cocina?',
  "One of these is in {C}'s column. The other is beside the table, and {A} was **not** beside a table.":
      'Una de estas está en la columna de {C}. La otra está junto a la mesa, y {A} **no** estaba junto a ninguna mesa.',
  'So the Garden':
      'Entonces, el Jardín',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The chair is out too: only {B} was on a chair.":
      'La columna 1 es de {C}. La fila 3 y la columna 4 son de {B}. La silla también queda descartada: solo {B} estaba sobre una silla.',
  'One square of the Garden is left.':
      'Queda una sola casilla del Jardín.',
  'Row 2 and column 2 are left.':
      'Quedan la fila 2 y la columna 2.',
  // ---- lesson-08 ----
  'Company':
      'Compañía',
  'Alone, alone with, exactly one other, and how the silent one counts':
      'Solo, a solas con, exactamente uno más, y cómo cuenta quien no dice nada',
  'These statements count who shared an [[area|area]]. Everyone counts, {V} too.':
      'Estas declaraciones cuentan quién compartía una [[area|zona]]. Todos cuentan, {V} también.',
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
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking.':
      '**Exactamente 1 más**: cuenta a todos los que estaban en la [[area|zona]], menos a quien habla.',
  '{D} gives a row and a column. They meet on one square.':
      '{D} da una fila y una columna. Se cruzan en una sola casilla.',
  '{B} and {C} share an area':
      '{B} y {C} comparten zona',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Pool fits, on these two squares.":
      '{B} está en la columna 3 y {C} en la columna 1, en la misma [[area|zona]] y en filas distintas, y la fila 3 es de {D}. Solo encaja la Piscina, en estas dos casillas.',
  'Column 3 of the Pool.':
      'La columna 3 de la Piscina.',
  "Column 1 of the Pool, not in {B}'s row.":
      'La columna 1 de la Piscina, pero no en la fila de {B}.',
  '{A} was alone, in row 5':
      '{A} estaba {solo:A}, en la fila 5',
  'Columns 1, 3 and 4 are taken. Column 5 is in the Terrace there, where {D} is: not alone. That leaves column 2.':
      'Las columnas 1, 3 y 4 están ocupadas. Ahí la columna 5 está en la Terraza, donde está {D}: {A} no estaría {solo:A}. Queda la columna 2.',
  'Tap {sq:B5}.':
      'Toca la {sq:B5}.',
  'Row 4 and column 5 are left.':
      'Quedan la fila 4 y la columna 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} comparte [[area|zona]] con exactamente {one:un}. Así que {V} nunca está en la zona de alguien que estaba solo, ni en la de alguien que estaba a solas con otro.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Sombreros, gafas y cuentas',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Sombreros y gafas, {men} y {women}, y declaraciones sobre todos',
  'Hats and glasses':
      'Sombreros y gafas',
  'Some {ones} wear a hat or glasses. It shows on the token and on the card. It matters only when a statement names it.':
      '{ones:Algunos} llevan sombrero o gafas. Se ve en la ficha y en la tarjeta. Solo importa cuando una declaración lo menciona.',
  'Statements about everyone':
      'Declaraciones sobre todos',
  'The statements above the cards belong to nobody. They are true of the whole case.':
      'Las declaraciones que están encima de las tarjetas no son de nadie. Valen para todo el caso.',
  'Everyone with a hat':
      'Todos los que llevaban sombrero',
  '{A} and {D} wear hats, so both were on the edge. {D} was in column 4: at its top or at its bottom.':
      '{A} y {D} llevan sombrero, así que los dos estaban en el borde. {D} estaba en la columna 4: arriba del todo o abajo del todo.',
  '{B} is in column 5':
      '{B} está en la columna 5',
  '{B} was in the Bar. Column 4 belongs to {D}, so {B} is in column 5.':
      '{B} estaba en el Bar. La columna 4 es de {D}, así que {B} está en la columna 5.',
  '{A}':
      '{A}',
  "{A} was in a corner, and column 5 is {B}'s. That leaves the corners of column 1.":
      '{A} estaba en una esquina, y la columna 5 es de {B}. Quedan las esquinas de la columna 1.',
  'Column 2':
      'La columna 2',
  'Columns 1, 3, 4 and 5 each have their {one}. So {V} is in column 2.':
      'Las columnas 1, 3, 4 y 5 ya tienen cada una a alguien. Así que {V} está en la columna 2.',
  'Two on a chair':
      'Dos sobre una silla',
  'Exactly **2** {ones} were on a chair. {A} and {D} cannot reach one. Three chairs are left, in the Lobby, the Bar and the Garden; exactly two of them were used.':
      'Exactamente **2** estaban sobre una silla. {A} y {D} no llegan a ninguna. Quedan tres sillas, en el Vestíbulo, el Bar y el Jardín; exactamente dos de ellas se usaron.',
  'Suppose {V} is on the Lobby chair':
      'Supón que {V} está en la silla del Vestíbulo',
  "Then one {one} shares the Lobby with {V}. Not {A}: {A}'s statement allows no other {man} with {A}, and {V} is a {man}. So it would be {C}.":
      'Entonces {one:un} comparte el Vestíbulo con {V}. No es {A}: la declaración de {A} no permite ningún otro {man} con {A}, y {V} es un {man}. Así que sería {C}.',
  'That cannot be':
      'No puede ser',
  "Then {C} is in the Lobby, not on the Garden chair, and {B} cannot be on the Bar chair, in {V}'s row. One chair in use, not two. So {V} is not on that chair.":
      'Entonces {C} está en el Vestíbulo, no en la silla del Jardín, y {B} no puede estar en la silla del Bar, que está en la fila {V:de}. Una silla usada, no dos. Así que {V} no está en esa silla.',
  'So the other two chairs are both used.':
      'Así que se usan las otras dos sillas.',
  'The chair in the Garden.':
      'La silla del Jardín.',
  'Exactly 1 other {man}':
      'Exactamente 1 {man} más',
  '{Men} count, {V} too. {D} is never in the Garden, so the {man} with {C} is {V}. An [[area|area]] with {V} holds two, so {A} is not there.':
      '{men:Los} cuentan, {V} también. {D} nunca está en el Jardín, así que el {man} que está con {C} es {V}. En una [[area|zona]] con {V} hay dos, así que {A} no está ahí.',
  'Not the bottom corner, which is in the Garden.':
      'No en la esquina de abajo, que está en el Jardín.',
  "The top of column 4 is in {A}'s row.":
      'La casilla de arriba de la columna 4 está en la fila de {A}.',
  'Column 2, and row 3 is the row left.':
      'La columna 2, y la fila 3 es la que queda.',
  // ---- lesson-10 ----
  'Two Grids':
      'Dos tableros',
  'Two grids, the same grid, the same position on another grid':
      'Dos tableros, el mismo tablero, la misma posición en otro tablero',
  'Two grids':
      'Dos tableros',
  'This case has [[twogrids|two grids]]. One {one} per row and column holds **inside each grid**. A row of the Cabin has nothing to do with a row of the Yard.':
      'Este caso tiene [[twogrids|dos tableros]]. La regla de {one:un} por fila y por columna vale **dentro de cada tablero**. Una fila de la Cabaña no tiene nada que ver con una fila del Patio.',
  'Its own numbers':
      'Sus propios números',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Cada [[grid|tablero]] tiene sus propias filas y columnas, numeradas desde el 1, así que una declaración dice de qué tablero habla. Cualquiera puede estar en cualquiera de los dos tableros.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} estaba en la Cocina, en una esquina del [[grid|tablero]]. La Cocina solo tiene una.',
  "{B} was on the bed, in column 3 of the Cabin: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} estaba sobre la cama, en la columna 3 de la Cabaña: fila 1 o fila 2. Allí la fila 1 es de {A}.',
  'Same position':
      'La misma posición',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**La misma posición**, en [[twogrids|otro tablero]]: la misma fila y la misma columna. {B} está en la {sq:1:C2}, así que {D} está en la {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Toca la {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 of the Cabin are taken.':
      '{C} estaba en el [[twogrids|mismo tablero]] que {A}, en la fila 3. Las columnas 1 y 3 de la Cabaña están ocupadas.',
  'Place {E}':
      'Coloca a {E}',
  "{E} was on the Yard [[grid|grid]], in column 2. Row 2 is {D}'s and a tree blocks row 3.":
      '{E} estaba en el [[grid|tablero]] Patio, en la columna 2. La fila 2 es de {D} y un árbol bloquea la fila 3.',
  'The Cabin is full: three rows, three {ones}. In the Yard, row 3 and column 1 are left.':
      'La Cabaña está completa: tres filas, tres {ones}. En el Patio quedan la fila 3 y la columna 1.',
  'Another area':
      'Otra zona',
  'The Yard has two [[area|areas]]. {D} was in the Shed, so only {E} was with {V} in the Garden.':
      'El Patio tiene dos [[area|zonas]]. {D} estaba en el Cobertizo, así que solo {E} estaba con {V} en el Jardín.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Ver y contar pasos',
  'Seeing an object, steps apart, an object on two sides, more in one area':
      'Ver un objeto, pasos de distancia, un objeto en dos lados, más en una zona',
  '{D} was on a bench. There is one.':
      '{D} estaba sobre un banco. Solo hay uno.',
  'On exactly 2 sides':
      'En exactamente 2 lados',
  '{C} had a tree on **exactly 2 sides**: two of the four squares around hold a tree, in the [[samearea|same area]]. Only one square has a tree above and a tree below.':
      '{C} tenía un árbol en **exactamente 2 lados**: en dos de las cuatro casillas de alrededor hay un árbol, en la [[samearea|misma zona]]. Solo una casilla tiene un árbol encima y otro debajo.',
  'Tap {sq:E2}.':
      'Toca la {sq:E2}.',
  'Seeing':
      'Ver',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these four squares it is.':
      '**Ver** una fuente: mira en línea recta hacia arriba, hacia abajo, a la izquierda o a la derecha. El primer objeto que encuentras tiene que ser una fuente. Desde estas cuatro casillas, lo es.',
  'What stops the view':
      'Lo que corta la vista',
  'A wall stops the view, unless it has a door or window there. Any object stops it too. {Ones} do not.':
      'Una pared corta la vista, salvo que tenga ahí una puerta o una ventana. Cualquier objeto también la corta. {ones:Los} no.',
  'Where {A} was':
      'Dónde estaba {A}',
  "The fourth, in row 2, is in {C}'s row. {B} was **above** and to the right of {A}, so {A} is not in row 1 either.":
      'La cuarta, en la fila 2, está en la fila de {C}. {B} estaba **más arriba** y más a la derecha que {A}, así que {A} tampoco está en la fila 1.',
  'Tap {sq:B3}.':
      'Toca la {sq:B3}.',
  'Steps':
      'Pasos',
  '**3 steps**: rows apart plus columns apart make 3. Above and to the right of {A}, that makes two squares.':
      '**3 pasos**: las filas de distancia más las columnas de distancia suman 3. Más arriba y más a la derecha que {A}, eso son dos casillas.',
  "The one in row 2 is in {C}'s row.":
      'La de la fila 2 está en la fila de {C}.',
  'Row 5 and column 1 are left.':
      'Quedan la fila 5 y la columna 1.',
  'More in one area':
      'Más en una zona',
  'The statement about everyone checks out: 2 in the Park, 1 in the Square. Such a statement can also be the one that decides.':
      'La declaración sobre todos se cumple: 2 en el Parque, 1 en la Plaza. Una declaración así también puede ser la que decida.',
  // ---- lesson-12 ----
  'No Touching':
      'Sin vecinos',
  'A case with its own rule: nobody next to anybody':
      'Un caso con su propia regla: nadie en una casilla vecina a la de otro',
  'A rule for this case':
      'Una regla para este caso',
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**.':
      'Un caso puede tener una regla propia, que aparece encima de las declaraciones. Aquí nadie estaba en una casilla vecina a la de otro, **ni siquiera en diagonal**.',
  '{D} and {A}':
      '{D} y {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D} estaba exactamente 1 columna más a la derecha que {A}. Así que {A} está en una esquina de la columna 1, no de la columna 5, y {D} está en la columna 2. La Estación solo tiene ahí una casilla.',
  'Tap {sq:B4}.':
      'Toca la {sq:B4}.',
  'Crossed out all round':
      'Tachadas todo alrededor',
  'The game also crosses out every square that touches {D}, corners included.':
      'El juego también tacha todas las casillas vecinas a la de {D}, también las que están en diagonal.',
  'The bottom corner touches {D} at a corner.':
      'La esquina de abajo es vecina en diagonal a la casilla de {D}.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B} estaba en el Parque. Tres de sus casillas son vecinas a la de {A}, y otra más está en la fila de {A}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C} estaba en la Carretera. Las filas 1 y 2 están ocupadas. En la fila 3, la columna 3 es de {B} y la columna 4 es vecina a la casilla de {B}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Quedan la fila 5 y la columna 4, y esa casilla no es vecina a la de nadie.',
  // ---- lesson-13 ----
  'One Liar':
      'Una mentira',
  'A case with its own rule: one statement is false':
      'Un caso con su propia regla: una declaración es falsa',
  'One liar':
      'Una mentira',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'La regla de este caso: exactamente **una** declaración es falsa. Todas las demás son verdaderas.',
  'Two that cannot both be true':
      'Dos que no pueden ser verdad a la vez',
  '{A} says: in row 1, and on a chair. Row 1 has no chair. One of the two is the lie.':
      '{A} dice: en la fila 1, y sobre una silla. En la fila 1 no hay ninguna silla. Una de las dos es la mentira.',
  'So the others are true':
      'Así que las demás son verdad',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Solo hay una mentira, y es una de las declaraciones de {A}. Todo lo que dicen {B} y {C} es verdad.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'En el Pasillo, en una esquina del [[grid|tablero]].',
  'Beside a tree, in row 2.':
      'Junto a un árbol, en la fila 2.',
  'Which one is the lie?':
      '¿Cuál es la mentira?',
  "The chairs: one is in {C}'s row and the other in {B}'s row. {A} was on neither. The chair is the lie.":
      'Las sillas: una está en la fila de {C} y la otra en la fila de {B}. {A} no estaba sobre ninguna. La mentira es lo de la silla.',
  'So row 1 is true. Columns 1 and 3 are taken and a tree blocks column 4.':
      'Así que lo de la fila 1 es verdad. Las columnas 1 y 3 están ocupadas y un árbol bloquea la columna 4.',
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
      'Dos que llenan dos columnas, y una fila a la que solo llega uno',
  'Chairs and rugs':
      'Sillas y alfombras',
  '{A} was on a chair and {B} on a rug. There are two of each, and all four are in columns 1 and 2.':
      '{A} estaba sobre una silla y {B} sobre una alfombra. Hay dos sillas y dos alfombras, y las cuatro están en las columnas 1 y 2.',
  'Two {ones}, two columns':
      'Dos {ones}, dos columnas',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Ocupen las casillas que ocupen, {A} y {B} llenan entre los dos las columnas 1 y 2, una cada uno. Nadie más puede estar en esas dos columnas.',
  'Only one can reach row 4':
      'Solo uno llega a la fila 4',
  'Every row holds someone. In row 4, trees and a table leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no rug there. It is {A}.':
      'En cada fila hay alguien. En la fila 4, los árboles y una mesa dejan dos casillas, las dos en las columnas 1 y 2. Así que es {A} o {B}, y {B} no tiene alfombra ahí. Es {A}.',
  'The chair in row 4.':
      'La silla de la fila 4.',
  "Column 2 is {A}'s now. {B} takes the rug in column 1.":
      'Ahora la columna 2 es de {A}. {B} se queda con la alfombra de la columna 1.',
  'Beside a tree':
      'Junto a un árbol',
  "{D} was beside a tree. Three squares of the Garden are beside one, and two of them are in {B}'s row.":
      '{D} estaba junto a un árbol. Tres casillas del Jardín están junto a uno, y dos de ellas están en la fila de {B}.',
  'Tap the one in row 3.':
      'Toca la de la fila 3.',
  'One free square':
      'Una sola casilla libre',
  "Row 2 must hold someone too. The table, columns 1 and 2 and {D}'s column leave one square. Someone stands there, even before you know who.":
      'En la fila 2 también tiene que haber alguien. La mesa, las columnas 1 y 2 y la columna de {D} dejan una casilla. Ahí hay alguien, aunque aún no sepas quién.',
  '{C} was on the edge, and the free square of row 2 is not. So it waits for {V}, and column 4 is taken. {C} has one square left in the Kitchen.':
      '{C} estaba en el borde, y la casilla libre de la fila 2 no lo está. Así que es {V:de}, y la columna 4 queda ocupada. A {C} le queda una sola casilla en la Cocina.',
  '{TheV} goes on the free square of row 2.':
      '{TheV} va a la casilla libre de la fila 2.',
  'Rows and columns that are full':
      'Filas y columnas llenas',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Dos {ones} que solo pueden estar en las mismas dos columnas las llenan entre los dos. Igual con dos en dos filas, o tres en tres. Ahí no cabe nadie más.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      'Casillas cruzadas',
  'Crossing squares: where nobody else can be':
      'Casillas cruzadas: donde no puede estar nadie más',
  '{C} was on a rug. There is one.':
      '{C} estaba sobre una alfombra. Solo hay una.',
  'Two chairs':
      'Dos sillas',
  '{A} was on a chair. The two chairs are in different rows and different columns.':
      '{A} estaba sobre una silla. Las dos sillas están en filas distintas y en columnas distintas.',
  'Crossing squares':
      'Casillas cruzadas',
  "Picture the chairs as two corners of a rectangle. The other two corners share a row or a column with both chairs. Whichever chair is {A}'s, nobody else can stand on them.":
      'Imagina las sillas como dos esquinas de un rectángulo. Las otras dos esquinas comparten fila o columna con cada silla. Sea cual sea la silla de {A}, nadie más puede estar en ellas.',
  '{B} was on a sofa':
      '{B} estaba sobre un sofá',
  "One sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      'Un sofá está en la fila 1 y el otro en la columna 5. La columna de {C} descarta una casilla del primero, así que a {B} le quedan tres casillas.',
  'One square lines up with all':
      'Una casilla en línea con todas',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      'La esquina de arriba a la derecha está en la fila 1 y en la columna 5: comparte línea con las tres casillas que le quedan a {B}. Esté donde esté {B}, nadie más puede estar en esa esquina.',
  '{D} was in a corner. A plant fills one, and the last two steps ruled out two more.':
      '{D} estaba en una esquina. Una planta ocupa una, y los dos últimos pasos descartaron otras dos.',
  "The chair in row 5 is in {D}'s row.":
      'La silla de la fila 5 está en la fila de {D}.',
  "Column 5 is {D}'s, so {B} is on the sofa in row 1, on the square that is left.":
      'La columna 5 es de {D}, así que {B} está en el sofá de la fila 1, en la casilla que queda.',
  'Squares nobody else can take':
      'Casillas que nadie más puede ocupar',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Cuando todas las casillas que le quedan a alguien comparten fila o columna con una misma casilla, nadie más puede estar en ella. La pista también ilumina esas casillas.',
};
