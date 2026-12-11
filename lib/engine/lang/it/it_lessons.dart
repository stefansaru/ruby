/// Italian: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a
/// line that reads differently in one lesson gets a second
/// entry keyed `lesson-03|the line`. A test fails when a
/// line is missing here or is no longer a line of the
/// lessons. Agent draft of 2026-12-07 (TODO 142).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> itLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      'Il primo caso',
  'The goal, the grid, the cards, and placing everyone':
      'Obiettivo, griglia, schede e come posizionare le pedine',
  'The scene':
      'Il luogo',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      "Qui si sono perse le tracce {V:di}. I muri spessi dividono le caselle in [[area|zone]]. Il nome di ogni zona è scritto su un'etichetta.",
  'The cards':
      'Le schede',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
      'Chi era qui ha una scheda. Quello che leggi sulla scheda è vero: ti dice dove si trovava {one:quel}.',
  'Your goal':
      'Il tuo obiettivo',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Trova la casella di ognuno. Esattamente uno di loro era da solo con {V} nella stessa [[area|zona]]: è {culprit}.',
  '{A} was on a stool':
      '{A} era su uno sgabello',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.':
      "**Su** un oggetto vuol dire nella casella dove si trova quell'oggetto. Qui c'è un solo sgabello, nella Cucina.",
  'Place {A}':
      'Posiziona {A}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'La scheda di {A} ha il bordo spesso: quando tocchi una casella, ci posizioni {A}. Tocca lo sgabello.',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      'Al massimo uno per riga e per colonna',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Mai due nella stessa riga o nella stessa colonna. Nessun altro può stare nella riga o nella colonna di {A}, quindi il gioco barra quelle caselle.',
  'Squares have names':
      'Le caselle hanno un nome',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      "Le colonne e le righe hanno dei numeri: le colonne da sinistra, le righe dall'alto. Ecco la casella di {A}: **{sq:B2}**.",
  'Beside the flower bush':
      'Accanto al cespuglio fiorito',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.':
      '**Accanto a** vuol dire subito sopra, sotto, a sinistra o a destra, nella [[samearea|stessa zona]]. Tre caselle sono accanto al cespuglio fiorito.',
  'Place {B}':
      'Posiziona {B}',
  '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.':
      '{B} era accanto a un cespuglio fiorito e nella **riga 1**. Solo una delle tre caselle è nella riga 1.',
  'Place {C}':
      'Posiziona {C}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      "{C} era nell'Ingresso, nella colonna 3. L'Ingresso ha una sola casella nella colonna 3.",
  '{TheV}':
      '{TheV}',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      'Nessuno dice dove fosse {V}. Posiziona prima tutti gli altri: {V} va nella casella che resta.',
  'The last square':
      "L'ultima casella",
  'Row 3 and column 1 are still free. They meet on one square.':
      'La riga 3 e la colonna 1 sono ancora libere. Si incrociano in una sola casella.',
  // ---- lesson-02 ----
  'The Controls':
      'I comandi',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Scegliere, togliere, segni, croci, indizi, ricominciare',
  'The buttons':
      'I pulsanti',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      "In questa lezione sbagli apposta, annulli l'errore, chiedi un indizio e ricominci.",
  'The selected card':
      'La scheda scelta',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'La scheda con il bordo spesso è quella **selezionata**: quando tocchi una casella, ci posizioni la pedina di quella scheda.',
  'Choose someone else':
      "Scegli un'altra scheda",
  "You can place them in any order. Tap {C}'s card to select it.":
      "Puoi posizionarli nell'ordine che vuoi. Tocca la scheda di {C} per sceglierla.",
  'And back':
      'E torna indietro',
  "Tap {A}'s card.":
      'Tocca la scheda di {A}.',
  '{A} was on a towel':
      '{A} era su un asciugamano',
  'There is one towel. Tap its square.':
      "C'è un solo asciugamano. Tocca la sua casella.",
  'The tick':
      'Il segno verde',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      'La pedina di {A} diventa verde: è nella casella giusta. Il segno verde indica che la dichiarazione corrisponde alla casella. Poi il gioco sceglie {one:prossimo}.',
  'A mistake, on purpose':
      'Un errore, apposta',
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} era sulle Colline, nella riga 3. Metti comunque {B} nella riga 1: tocca la casella illuminata.',
  'The red cross':
      'La croce rossa',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      'La pedina di {B} diventa rossa: è nella casella sbagliata. La casella è sulle Colline, quindi la dichiarazione sulle Colline ha un segno verde. La casella non è nella riga 3, quindi la dichiarazione sulla riga 3 ha una croce rossa.',
  'Take it back':
      "Annulla l'errore",
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Tocca {B} sulla [[grid|griglia]]: esce dalla sua casella.',
  'The right square':
      'La casella giusta',
  'The Hills have one square in row 3. Tap it.':
      'Le Colline hanno una sola casella nella riga 3. Toccala.',
  'Stuck?':
      'Non sai come andare avanti?',
  'Tap the lightbulb at the top for hints.':
      'Tocca la lampadina in alto per avere degli indizi.',
  'The marks':
      'I segni',
  'A mark is a square left for {C}. The hint says why. Tap Next.':
      "Ogni segno indica una casella ancora possibile per {C}. L'indizio spiega perché. Tocca Avanti.",
  'One green mark is left. Tap it.':
      'Resta un segno verde. Toccalo.',
  'One more statement':
      'Una dichiarazione in più',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      "La lampadina sulla scheda non apre l'indizio: mostra una dichiarazione vera in più. Puoi risolvere ogni caso senza queste dichiarazioni: servono solo se vuoi un po' di aiuto. Tocca la lampadina.",
  'Start again':
      'Ricomincia',
  'The round arrow clears the board. Tap it.':
      'La freccia circolare svuota la griglia. Toccala.',
  'On your own':
      'Senza aiuto',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Risolvi questo caso senza aiuto. {TheV} va nella casella che resta, alla fine.',
  // ---- lesson-03 ----
  'On and Beside':
      'Su e accanto a',
  'Objects you can be on, objects that block, and what beside means':
      'Su, accanto a e oggetti che bloccano',
  'Two kinds of objects':
      'Due tipi di oggetti',
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square: a fireplace, a potted plant. No {one} can be there.':
      'Su alcuni oggetti si può stare: un letto, un tappeto rotondo, uno sgabello. Altri bloccano la loro casella: un camino, una pianta in vaso. Lì non può stare nessuno.',
  'A wide object':
      'Un oggetto largo',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
      'Il letto occupa due caselle. Chi è **sul** letto è in una delle due.',
  '{A} was on the bed':
      '{A} era sul letto',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Quindi {A} è in una delle due caselle del letto. In tutti e due i casi {A} è nella riga 1, e nessun altro può starci. Lascia {A} per dopo.',
  '{C} was on the round rug':
      '{C} era sul tappeto rotondo',
  'There is one round rug. Tap it.':
      "C'è un solo tappeto rotondo. Toccalo.",
  'Beside the fireplace':
      'Accanto al camino',
  '{B} was **beside** a fireplace: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} era **accanto a** un camino: subito a sinistra, a destra, sopra o sotto, nella [[samearea|stessa zona]]. Nella Cucina ci sono due caselle così.',
  'Not through a wall':
      'Non attraverso un muro',
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      "Anche queste due caselle toccano il camino, ma sono in altre [[area|zone]]. In mezzo c'è un muro: non sono accanto al camino.",
  'Not at a corner':
      'Non in diagonale',
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      // ChatGPT, 2026-12-08 (the Italian walkthrough, IT27): "at a corner", as the English.
      'Queste due caselle toccano quella del camino solo in un angolo. Per «accanto a», le caselle in diagonale non contano.',
  '{C} already has row 3, so the square in row 3 is out.':
      '{C} occupa già la riga 3, quindi la casella nella riga 3 è esclusa.',
  'Now {A}':
      'Ora {A}',
  '{B} has column 2, so the right half of the bed is out.':
      '{B} occupa la colonna 2, quindi la metà destra del letto è esclusa.',
  'One row and one column are left.':
      'Restano una riga e una colonna.',
  // ---- lesson-04 ----
  'Rows and Columns':
      'Righe e colonne',
  'Empty columns, a row that must hold someone, and clashes':
      'Colonne vuote, righe da occupare e conflitti',
  'More columns than rows':
      'Più colonne che righe',
  'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.':
      "Quattro righe, cinque colonne, tre {ones} e {V}. In ogni riga c'è esattamente uno di loro, e una colonna resta vuota.",
  'Above the statements':
      'Sopra le dichiarazioni',
  'The game tells you this here, above the statements.':
      'Il gioco te lo dice qui, sopra le dichiarazioni.',
  '{A} was beside a pig':
      '{A} era accanto a un maiale',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      "La casella a sinistra del maiale è dall'altra parte di un muro. Quindi solo la casella subito sopra è accanto al maiale.",
  'Tap {sq:E3}.':
      'Tocca questa casella: {sq:E3}.',
  'A row with one free square':
      'Una riga con una casella libera',
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      "I cespugli di bacche e le mucche bloccano la riga 1, tranne una casella. In ogni riga c'è qualcuno oppure {V}, quindi uno di loro è in quella casella.",
  'Who is it?':
      'Chi è?',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
      "Chi è nella riga 1 è l'unico nella colonna 3. {C} era nella colonna 3, quindi è {C}.",
  'Tap {sq:C1}.':
      'Tocca questa casella: {sq:C1}.',
  'A clash, on purpose':
      'Un conflitto, apposta',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B} era accanto a un pozzo: a sinistra, sopra o a destra del pozzo. La casella sopra è barrata, ma toccala lo stesso.',
  'Two in one row':
      'Due nella stessa riga',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      'Ora {B} e {A} sono tutti e due nella riga 3. Non può essere. La pedina di {B} diventa rossa perché è nella casella sbagliata.',
  'Tap {B} to lift {B:him} off.':
      'Tocca {B}: esce dalla sua casella.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the well.":
      'La riga 3 è di {A} e la colonna 3 è di {C}. Resta solo la casella a sinistra del pozzo.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      "Resta la riga 2. Le colonne 1, 3 e 5 sono occupate e nella colonna 4 c'è una mucca.",
  'A tip for later':
      'Un consiglio per dopo',
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      "Quando non sai come andare avanti, guarda le righe che devono essere occupate. Se in una riga resta una sola casella libera, lì c'è per forza qualcuno oppure {V}, anche se non sai ancora chi o che cosa.",
  // ---- lesson-05 ----
  'Edges and Corners':
      'Bordi e angoli',
  'Corners, edges, doors and windows, and a grid with a square missing':
      'Bordi, angoli, porte, finestre e una casella mancante',
  'A square is missing':
      'Manca una casella',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'A questa [[grid|griglia]] manca la casella in alto a destra. Una casella che manca non esiste: nessuno può starci.',
  'In front of a window':
      'Davanti a una finestra',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      "**Davanti a** una finestra: la finestra è su un lato della casella. L'unica finestra è sul lato destro della casella illuminata.",
  '{C} was in front of a window.':
      '{C} era davanti a una finestra.',
  'In front of a door':
      'Davanti a una porta',
  'A door sits on the wall between two squares. Both are in front of it.':
      'Una porta sta sul muro tra due caselle. Tutte e due sono davanti alla porta.',
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
      '{B} era davanti a una porta e sul bordo. Solo una delle due caselle è sul bordo.',
  'Corners of the grid':
      'Angoli della griglia',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Una casella è in un **angolo** se ha il contorno della [[grid|griglia]] sopra o sotto e anche a sinistra o a destra. La casella mancante crea altri due angoli nelle caselle che ne toccano un lato.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A} era in un angolo. Le colonne 1 e 5 sono occupate. Resta un solo angolo.',
  'The edge':
      'Il bordo',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Sul **bordo** vuol dire che almeno un lato della casella è sul contorno della [[grid|griglia]].',
  'Corners of an area':
      'Angoli di una zona',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Un angolo di una [[area|zona]] ha un muro sopra o sotto, e un muro a sinistra o a destra. Un muro è il contorno della griglia o il confine tra due zone.',
  'Place {D}':
      'Posiziona {D}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D} era in un angolo del Giardino. Restano le righe 4 e 5 e le colonne 2 e 3. Lì il Giardino ha due caselle, e una è un angolo.',
  'Row 4 and column 2 are left.':
      'Restano la riga 4 e la colonna 2.',
  // ---- lesson-06 ----
  'Row 3 and column 2 are left.':
      'Restano la riga 3 e la colonna 2.',
  'Above, Below, Left, Right':
      'Sopra, sotto, sinistra, destra',
  'Above, below, left and right of someone, exact distances, diagonals':
      'Posizioni a confronto, distanze esatte e diagonali',
  'Comparing two':
      'Un confronto',
  'These statements say where one {one} was compared with another. Each word has one meaning.':
      'Queste dichiarazioni dicono dove si trovava {one:un} rispetto a {one:altro}. Ogni parola ha un solo significato.',
  'In a row above':
      'In una riga più in alto',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B} era **in una riga più in alto** di {D}: qualsiasi riga più alta, in qualsiasi colonna. Non vuol dire subito sopra.',
  'Exactly 2 columns':
      'Esattamente 2 colonne',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      '**Esattamente 2 colonne più a sinistra** di {A}: la colonna è fissata, la riga è libera.',
  'Same diagonal':
      'Stessa diagonale',
  'On the **same diagonal**: as many rows apart as columns apart.':
      'Sulla **stessa diagonale**: lo stesso numero di righe e di colonne di distanza.',
  'Start with {C}':
      'Comincia da {C}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      "{C} era in un angolo. Rispetto a {C}, {A} era una riga più in basso e più a sinistra. Quindi {C} non è né nell'ultima riga né nella colonna 1.",
  'Not the bottom row, not column 1: one corner is left.':
      'Né la riga in basso né la colonna 1: resta un solo angolo.',
  "{A}'s row":
      'La riga di {A}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Esattamente una riga più in basso di {C}: {A} è nella riga 2.',
  "{B}'s row":
      'La riga di {B}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B} è 2 colonne più a sinistra di {A} e sulla stessa diagonale di {A}, quindi è anche a 2 righe di distanza. Non si può salire di 2 righe partendo dalla riga 2. Quindi {B} è nella riga 4.',
  "{D}'s row":
      'La riga di {D}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      "{D} era più in basso di {A}, e {B} era più in alto di {D}. Sotto la riga 4 c'è solo la riga 5.",
  "{A}'s column":
      'La colonna di {A}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B} è 2 colonne più a sinistra, {D} è più a destra, e la colonna 5 è di {C}. Restano le colonne 3 e 4 della riga 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'Se scegli la colonna 4, a {D} resta solo la colonna 5, che è già occupata.',
  'Two columns left of {A}, in row 4.':
      'Due colonne più a sinistra di {A}, nella riga 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'Più a destra di {A}, nella riga 5: colonna 4 o 5, e la colonna 5 è occupata.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      "Non, o, l'unico",
  'Not, either-or, the only one, and an object in the same row':
      "Non, o, l'unico e oggetti nella stessa riga",
  'The only one':
      "L'unico",
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
      '{B} era **{unico:B}** su uno sgabello: nessun altro, nemmeno {V}, era su uno sgabello.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B} **non** era nel Giardino. Questo esclude lo sgabello del Giardino.',
  'In the same row':
      'Nella stessa riga',
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
      "{C} aveva un camino **nella sua riga**: da qualche parte nella stessa riga, a qualsiasi distanza. I muri non contano. L'unico camino è nella riga 1.",
  '{C} was **not** in the Living Room, and the fireplace itself blocks its square.':
      '{C} **non** era nel Salotto, e il camino stesso blocca la sua casella.',
  'One of two areas':
      'Una di due zone',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A} era nella Cucina **o** nel Giardino. Questa dichiarazione non dice in quale zona. Le altre ti aiutano a capirlo.',
  'The Kitchen?':
      'La Cucina?',
  "One of these is in {C}'s column. The other is beside the fireplace, and {A} was **not** beside a fireplace.":
      "Una di queste è nella colonna di {C}. L'altra è accanto al camino, e {A} **non** era accanto a nessun camino.",
  'So the Garden':
      'Allora il Giardino',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      'La colonna 1 è di {C}. La riga 3 e la colonna 4 sono di {B}. Anche lo sgabello è escluso: solo {B} era su uno sgabello.',
  'Without the stool, one square of the Garden is left.':
      'Senza lo sgabello, resta una sola casella del Giardino.',
  'Row 2 and column 2 are left.':
      'Restano la riga 2 e la colonna 2.',
  // ---- lesson-08 ----
  'Company':
      'In compagnia',
  'Alone, alone with, exactly one other, more, and how {V} counts':
      'Da solo, da solo con e conteggi (anche con {V})',
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      'Queste dichiarazioni contano chi era nella stessa [[area|zona]]. Quando nel conteggio rientra anche {V}, la dichiarazione lo dice.',
  'Alone':
      'Da solo, da sola',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      "**Da solo** o **da sola**: in quella [[area|zona]] non c'era nessun altro, nemmeno {V}.",
  'Alone with':
      'Da solo con',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**Da solo con** o **da sola con** {C}: nella [[area|zona]] erano esattamente in due: {C} e chi parla.',
  'Exactly 1 other':
      'Esattamente 1 altro',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      '**Esattamente 1 altro**: conta tutti quelli che erano nella [[area|zona]], tranne chi parla. Conta anche {V}.',
  '{B} and {C} share an area':
      '{B} e {C} nella stessa zona',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
      '{B} è nella colonna 3 e {C} nella colonna 1. Sono nella stessa [[area|zona]] ma in righe diverse, e la riga 3 è di {D}. Vanno bene solo queste due caselle del Bar.',
  'Column 3 of the Bar.':
      'La colonna 3 del Bar.',
  "Column 1 of the Bar, not in {B}'s row.":
      'La colonna 1 del Bar, ma non nella riga di {B}.',
  "{D}'s one other":
      "Chi altro c'era con {D}?",
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      "{B} e {C} erano nella stessa zona e non c'era nessun altro con loro. {A} era {solo:A}. Quindi con {D} può esserci solo {V}, nella riga 4 o nella riga 5.",
  'Where {D} was':
      'Dove era {D}',
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      "{D} era nella riga 3. Il Ristorante non ha nessuna casella libera nelle righe 4 e 5, e l'unica dell'Atrio è proprio nella colonna di {D}. La Terrazza ne ha una.",
  'Tap the square on the Terrace.':
      'Tocca la casella sulla Terrazza.',
  'More in one area':
      'Di più in una zona',
  // The statement's two sentences (owner, 2026-12-08, the en-US book review).
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
      "Conta {ones:i} e {V}. Il totale nel Giardino era **maggiore** del totale nell'Atrio, quindi nel Giardino c'era qualcuno. {TheV} è con {D}, e tutti gli altri sono già piazzati: nel Giardino c'era {A}.",
  'In the Garden, columns 1, 3 and 4 are taken.':
      'Nel Giardino, le colonne 1, 3 e 4 sono occupate.',
  'Row 4 and column 5 are left.':
      'Restano la riga 4 e la colonna 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} è in una [[area|zona]] con esattamente {one:un}. Quindi {V} non è mai nella zona di chi era da solo o da sola, né di chi era da solo o da sola con qualcun altro.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Cappelli, occhiali e conti',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Cappelli, occhiali, {men}, {women} e dichiarazioni generali',
  'Hats and glasses':
      'Cappelli e occhiali',
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      '{ones:Alcuni} portano un cappello o gli occhiali. Si vede nel ritratto e sulla scheda. Conta solo quando una dichiarazione ne parla.',
  'Statements about everyone':
      'Dichiarazioni generali',
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
      // ChatGPT's alternative, 2026-12-08 (the Italian walkthrough, IT28).
      'Queste dichiarazioni non le dice nessuno e sono sempre vere. Riguardano tutto il gruppo, non uno solo.',
  'Everyone with glasses':
      'Tutti quelli con gli occhiali',
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Solo {B} porta gli occhiali, quindi {B} era su uno sgabello. {B} era al Bar, e il Bar ha un solo sgabello.',
  'Tap the stool in the Bar.':
      'Tocca lo sgabello del Bar.',
  'Everyone with a hat':
      'Tutti quelli con il cappello',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A} e {D} portano il cappello, quindi tutti e due erano sul bordo. {A} era anche in un angolo, e la colonna 5 è di {B}. Restano due angoli.',
  '{D} was in row 5, so the bottom corner is out.':
      "{D} era nella riga 5, quindi l'angolo in basso è escluso.",
  'Two on a stool':
      'Due sugli sgabelli',
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      "Esattamente **2** erano su uno sgabello, contando anche {V}. {B} è su uno. Lo sgabello dell'Atrio è nella riga di {B}, quindi qualcuno, oppure {V}, era sullo sgabello del Giardino.",
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      'Lo sgabello del Giardino è nella colonna 3, e la colonna 3 è di {C}.',
  'Exactly 1 other {man}':
      'Esattamente 1 altro {man}',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      "{TheV} non conta mai in una dichiarazione su {men} o {women}. {B} è al Bar, quindi a stare con {C} nel Giardino è {D}, l'unico {man} possibile.",
  "Row 5 of the Garden, and column 1 is {A}'s.":
      'La riga 5 del Giardino, e la colonna 1 è di {A}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Due griglie',
  'Two grids, the same grid, the same position on another grid':
      "Stessa griglia, stessa posizione su un'altra griglia",
  'Two grids':
      'Due griglie',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Questo caso ha [[twogrids|due griglie]]. La regola «al massimo {one:un} per riga e per colonna» vale **dentro ogni griglia**. Una riga del Piano di sotto non ha niente a che fare con una riga del Piano di sopra.',
  'Its own numbers':
      'I suoi numeri',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      "Ogni [[grid|griglia]] ha le sue righe e colonne, numerate da 1. Quando una dichiarazione nomina una riga o una colonna, dice di quale griglia è. Chiunque può stare nell'una o nell'altra griglia.",
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} era nella Cucina, in un angolo della [[grid|griglia]]. La Cucina ne ha uno solo.',
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} era sul divano a due posti, nella colonna 3 del Piano di sotto: riga 1 o riga 2. Lì la riga 1 è di {A}.',
  'Same position':
      'Stessa posizione',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      "**Stessa posizione**, in [[twogrids|un'altra griglia]]: lo stesso numero di riga e lo stesso numero di colonna. Casella di {B}: {sq:1:C2}. Casella di {D}: {sq:2:C2}.",
  'Tap {sq:2:C2}.':
      'Tocca questa casella: {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C} era nella [[twogrids|stessa griglia]] di {A}, nella riga 3. Le colonne 1 e 3 del Piano di sotto sono occupate.',
  'Place {E}':
      'Posiziona {E}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      '{E} era nella [[grid|griglia]] del Piano di sopra, nella colonna 2. La riga 2 è di {D} e una pianta in vaso blocca la riga 3.',
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      'Il Piano di sotto è pieno: tre righe, tre {ones}. Al Piano di sopra restano la riga 3 e la colonna 1.',
  'Another area':
      "Un'altra zona",
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      "Il Piano di sopra ha due [[area|zone]]. {D} era nella Camera, quindi solo {E} era con {V} nell'Ingresso.",
  // ---- lesson-11 ----
  'Looking and Steps':
      'Vedere e contare i passi',
  'Seeing an object, steps apart, an object on two sides':
      'Vedere un oggetto, passi di distanza, un oggetto su due lati',
  '{D} was on a garden bench. There is one.':
      "{D} era su una panchina da giardino. Ce n'è una sola.",
  'On exactly 2 sides':
      'Su esattamente 2 lati',
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C} aveva una pattumiera su **esattamente 2 lati**. Guarda le quattro caselle che toccano un lato della casella di {C}: esattamente due contengono una pattumiera e sono nella [[samearea|stessa zona]] di {C}. Solo una casella ha una pattumiera sopra e una sotto.',
  'Tap {sq:E2}.':
      'Tocca questa casella: {sq:E2}.',
  'Seeing':
      'Vedere',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
      'Per **vedere** una fontana, guarda in linea retta in alto, in basso, a sinistra o a destra. La fontana deve essere il primo oggetto in quella direzione. Da queste due caselle la fontana si vede.',
  'What stops the view':
      'Cosa blocca la vista',
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      "Un muro blocca la vista, a meno che lì ci sia una finestra o una porta aperta. Anche gli oggetti bloccano la vista: da una di queste due caselle la fontana è nascosta da un muro, dall'altra da una pattumiera. {ones:I} invece non bloccano la vista.",
  'Where {A} was':
      'Dove era {A}',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      "{B} era in una colonna **più a sinistra** di {A}. A sinistra della colonna 1 non c'è nessuna colonna, quindi {A} è nella colonna 3.",
  'Steps':
      'Passi',
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      '**3 passi**: sommando il numero di righe e il numero di colonne che separano le due caselle, ottieni 3. Tra le caselle rimaste per {B}, solo una è a sinistra di {A} e a 3 passi di distanza.',
  'Tap {sq:B3}.':
      'Tocca questa casella: {sq:B3}.',
  'Row 5 and column 1 are left.':
      'Restano la riga 5 e la colonna 1.',
  'Steps are never diagonal':
      'Mai passi in diagonale',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      "Spostarsi di una casella verso l'alto e di una verso destra richiede 2 passi, non 1. Conta le righe e le colonne che separano le due caselle e somma i due numeri.",
  // ---- lesson-12 ----
  'No Touching':
      'Mai adiacenti',
  'A case with its own rule: nobody next to anybody':
      'Nessuno in caselle adiacenti, nemmeno in diagonale',
  'A rule for this case':
      'Una regola per questo caso',
  // The rule line's words, the find included (owner, 2026-12-08, the
  // en-US book review).
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
      'Un caso può avere una regola sua, che compare sopra le dichiarazioni. Qui nessuno era in una casella adiacente a quella di un altro, **nemmeno in diagonale**, e nessuno era adiacente {V:a}.',
  '{D} and {A}':
      '{D} e {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D} era esattamente 1 colonna più a destra di {A}. Quindi {A} è in un angolo nella colonna 1, non nella colonna 5, e {D} è nella colonna 2. Lì la Stazione ha una sola casella.',
  'Tap {sq:B4}.':
      'Tocca questa casella: {sq:B4}.',
  'Crossed out all round':
      'Caselle barrate tutto intorno',
  'The game also crosses out every square that touches {D}, corners included.':
      'Il gioco barra anche tutte le caselle adiacenti a quella di {D}, comprese quelle in diagonale.',
  'The bottom corner touches {D} diagonally, so {A} takes the top one.':
      "L'angolo in basso è adiacente in diagonale alla casella di {D}, quindi {A} occupa quello in alto.",
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      "{B} era nel Parco. Tre delle sue caselle sono adiacenti a quella di {A}, e un'altra è nella riga di {A}.",
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C} era nella Strada. Le righe 1 e 2 sono occupate. Nella riga 3, la casella della colonna 3 è di {B} e quella della colonna 4 è adiacente alla casella di {B}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Restano la riga 5 e la colonna 4, e quella casella non è adiacente a quella di nessuno.',
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      'Una dichiarazione falsa',
  'A case with its own rule: one statement is false':
      'Un caso con una regola sua: una dichiarazione è falsa',
  'One false statement':
      'Una dichiarazione falsa',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'La regola di questo caso: esattamente **una** dichiarazione è falsa. Tutte le altre sono vere.',
  'Two that cannot both be true':
      'Una delle due è falsa',
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
      "{A} dice che era nella riga 1 e che era su uno sgabello. Nella riga 1 non c'è nessuno sgabello. Una delle due dichiarazioni è falsa.",
  'So the others are true':
      'Quindi le altre sono vere',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      "C'è una sola bugia, ed è una delle dichiarazioni di {A}. Tutto quello che dicono {B} e {C} è vero.",
  'In the Hall, in a corner of the [[grid|grid]].':
      "Nell'Ingresso, in un angolo della [[grid|griglia]].",
  'Beside a flower bush, in row 2.':
      'Accanto a un cespuglio fiorito, nella riga 2.',
  'Which one is the lie?':
      'Qual è la bugia?',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      "Gli sgabelli: uno è nella riga di {C} e l'altro nella riga di {B}. {A} non era su nessuno dei due. Quindi la bugia è «su uno sgabello».",
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.":
      'Quindi è vero quello che dice {A}: «nella riga 1». Le colonne 1 e 3 sono occupate e un cespuglio fiorito blocca la casella nella colonna 4.',
  'Row 3 and column 4 are left.':
      'Restano la riga 3 e la colonna 4.',
  'When you are stuck':
      'Se ti blocchi',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Comincia da chi ha meno caselle possibili. Rileggi ogni parola. Guarda lungo le righe e le colonne. Oppure chiedi un indizio.',
  // ---- lesson-14 ----
  'Two in Two Columns':
      'Due in due colonne',
  'Two who fill two columns, and a row only one can reach':
      'Due in due colonne e una riga con una sola scelta',
  'Stools and round rugs':
      'Sgabelli e tappeti rotondi',
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A} era su uno sgabello e {B} su un tappeto rotondo. Tutti e tre gli sgabelli e tutti e due i tappeti rotondi sono nelle colonne 1 e 2.',
  'Two {ones}, two columns':
      'Due {ones}, due colonne',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Ovunque siano, {A} e {B} occupano le colonne 1 e 2: una ciascuno. Nessun altro può stare in quelle due colonne.',
  'Only one can reach row 4':
      'Solo uno può stare nella riga 4',
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
      "In ogni riga c'è qualcuno. Nella riga 4, una pianta in vaso e due cespugli fioriti lasciano due caselle, tutte e due nelle colonne 1 e 2. Quindi è {A} o {B}, e lì {B} non ha nessun tappeto rotondo. È {A}.",
  'The stool in row 4.':
      'Lo sgabello nella riga 4.',
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      'Ora la colonna 2 è di {A}. {B} prende il tappeto rotondo nella colonna 1.',
  'One free square':
      'Una sola casella libera',
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      "Anche nella riga 2 ci deve essere qualcuno. Le colonne 1 e 2 sono già occupate, e il camino e una pianta in vaso bloccano altre due caselle. Ne resta una sola. Lì c'è qualcuno oppure {V}, anche se non sai ancora chi o che cosa ci sia. Quindi nessun altro può stare nella colonna 5.",
  'Beside a flower bush':
      'Accanto a un cespuglio fiorito',
  "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      '{D} era accanto a un cespuglio fiorito. Quattro caselle del Giardino sono accanto a un cespuglio fiorito. La riga 3 è di {B}, e la colonna 5 è esclusa.',
  'One of the four is left.':
      'Ne resta una delle quattro.',
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the fireplace, and {C} was not beside a fireplace.':
      '{C} e {V} si dividono le due caselle rimaste: quella libera nella riga 2 e quella della riga 1 nella colonna 3. La casella della riga 1 è accanto al camino, ma {C} non era accanto a nessun camino.',
  'Row 1 and column 3 are left.':
      'Restano la riga 1 e la colonna 3.',
  'Rows and columns that are full':
      'Righe e colonne piene',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Se per due {ones} restano solo le stesse due colonne, ognuna di quelle colonne è occupata. Vale anche per due in due righe, o per tre in tre righe o colonne. Lì non può stare nessun altro.',
  // ---- lesson-15 ----
  'Crossing Squares':
      "Caselle d'incrocio",
  'Crossing squares: where nobody else can be':
      "Caselle d'incrocio: dove nessun altro può stare",
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C} era sul tappeto rotondo. Il tappeto rotondo è nella Camera, quindi {C} era nella Camera.',
  'Two stools':
      'Due sgabelli',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A} era su uno sgabello. I due sgabelli sono in righe diverse e in colonne diverse.',
  'Crossing squares':
      "Caselle d'incrocio",
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      "Immagina un rettangolo con gli sgabelli in due angoli opposti. Ciascuno degli altri due angoli è nella stessa riga di uno sgabello e nella stessa colonna dell'altro. Qualunque sia lo sgabello di {A}, nessun altro può stare in quegli angoli.",
  '{B} was on a two-seat sofa':
      '{B} era su un divano a due posti',
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      "Un divano a due posti è nella riga 1, l'altro nella colonna 5. La colonna di {C} esclude una casella del primo, quindi per {B} restano tre caselle.",
  'One square lines up with all':
      'Una casella in linea con tutte',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      "L'angolo in alto a destra è nella riga 1 e nella colonna 5: è nella stessa riga o colonna di ognuna delle tre caselle che restano per {B}. Ovunque sia {B}, nessun altro può stare in quell'angolo.",
  '{D} was in a corner':
      '{D} era in un angolo',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      "{D} era in un angolo. Una pianta in vaso ne occupa uno, e anche le due caselle d'incrocio che hai trovato sono angoli.",
  'Tap the corner that is left.':
      "Tocca l'angolo che resta.",
  "The stool in row 5 is in {D}'s row.":
      'Lo sgabello nella riga 5 è nella riga di {D}.',
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      'La colonna 5 è di {D}, quindi {B} è sul divano a due posti della riga 1, nella casella che resta.',
  'Squares nobody else can take':
      'Caselle riservate',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Prendi una casella. Se ciascuna delle caselle ancora possibili per qualcuno è nella stessa riga o nella stessa colonna di quella casella, nessun altro può occuparla. Anche gli indizi illuminano queste caselle.',
};
