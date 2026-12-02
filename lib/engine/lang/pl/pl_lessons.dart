/// Polish: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a line that reads
/// differently in one lesson gets a second entry keyed
/// `lesson-03|` and the line. A test fails when a line is missing here or is
/// no longer a line of the lessons.
///
/// The same line is read in three stories and with two casts, so nothing
/// here says "był" or "była" of a placeholder by hand: `{A:byl}` gives the
/// verb in the gender of whoever A is, `{A:gen}` the name in the genitive
/// ("karta Anny"), `{V:byl}` agrees with the noun of the silent one
/// ("ofiara była", "prezent był"), `{one:jeden} {one}` is "jedna osoba" or
/// "jeden kot". The forms are listed in pl_ui.dart (`plAgree`,
/// `lessonWord`).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> plLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      'Pierwsza sprawa',
  'The goal, the grid, the cards, and placing everyone':
      'Cel, plansza, karty i ustawianie wszystkich',
  'The scene':
      'Miejsce zdarzenia',
  "This is where it happened. Thick walls split the squares into [[area|areas]]. Each area's name hangs on a tab.":
      'To tutaj wszystko się stało. Grube ściany dzielą pola na [[area|obszary]]. Nazwa każdego obszaru wisi na tabliczce.',
  'The cards':
      'Karty',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} stood.':
      'Każdy, kto tu był, ma swoją kartę. To, co mówi karta, jest prawdą i podpowiada, gdzie {one:stal} {one:ten} {one}.',
  'Your goal':
      'Twój cel',
  "Find everyone's square. Exactly one of them shared an [[area|area]] with {V}: that is {culprit}.":
      'Znajdź pole każdego. Dokładnie {one:jeden} {one} {one:byl} w tym samym [[area|obszarze]] co {V}: to {culprit}.',
  '{A} was on a chair':
      '{A} {A:byl} na krześle',
  '**On** an object means standing on the square that holds it. This scene has one chair, in the Kitchen.':
      '**Na** obiekcie znaczy: na polu, na którym jest ten obiekt. Tutaj jest jedno krzesło, w kuchni.',
  'Place {A}':
      'Postaw {A:acc}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the chair.":
      'Karta {A:gen} ma grubą ramkę: pole, którego teraz dotkniesz, będzie polem {A:gen}. Dotknij krzesła.',
  'One in each row and column':
      'Tylko raz w rzędzie i w kolumnie',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Nikt nie dzieli rzędu ani kolumny z nikim innym. W rzędzie i w kolumnie {A:gen} nie może być nikt inny, więc gra skreśla te pola.',
  'Squares have names':
      'Pola mają nazwy',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Kolumny i rzędy mają numery: kolumny od lewej, rzędy od góry. {A} jest na polu **{sq:B2}**.',
  'Beside the tree':
      'Obok drzewa',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the tree.':
      '**Obok** znaczy: tuż nad, tuż pod, tuż z lewej albo tuż z prawej strony, w [[samearea|tym samym obszarze]]. Obok drzewa są trzy pola.',
  'Place {B}':
      'Postaw {B:acc}',
  '{B} was beside a tree and in **row 1**. Only one of the three squares is in row 1.':
      '{B} {B:byl} obok drzewa i w **rzędzie 1**. Tylko jedno z tych trzech pól jest w rzędzie 1.',
  'Place {C}':
      'Postaw {C:acc}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C} {C:byl} w holu, w kolumnie 3. Hol ma jedno pole w kolumnie 3.',
  'The silent one':
      'Bez zeznania',
  '{TheV} has no statement. Place everyone else first: {V} takes the square that is left.':
      '{TheV} nie ma zeznania. Najpierw postaw wszystkich innych: {V} zajmie pole, które zostanie.',
  'The last square':
      'Ostatnie pole',
  'One row and one column are still free. They meet on one square.':
      'Jeden rząd i jedna kolumna są jeszcze wolne. Przecinają się na jednym polu.',
  // ---- lesson-02 ----
  'The Controls':
      'Sterowanie',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Wybieranie, zdejmowanie, ptaszki i krzyżyki, podpowiedzi, start od nowa',
  'The buttons':
      'Przyciski',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'W tej lekcji celowo zrobisz błąd, cofniesz go, poprosisz o podpowiedź i zaczniesz od nowa.',
  'The selected card':
      'Wybrana karta',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'Karta z grubą ramką jest **wybrana**: na polu, którego teraz dotkniesz, stanie ten, czyja to karta.',
  'Choose someone else':
      'Wybierz kogoś innego',
  "You can place them in any order. Tap {C}'s card to select it.":
      'Kolejność ustawiania jest dowolna. Dotknij karty {C:gen}, żeby ją wybrać.',
  'And back':
      'I z powrotem',
  "Tap {A}'s card.":
      'Dotknij karty {A:gen}.',
  '{A} was on a towel':
      '{A} {A:byl} na ręczniku',
  'There is one towel. Tap its square.':
      'Ręcznik jest jeden. Dotknij jego pola.',
  'The tick':
      'Ptaszek',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      '{A} zmienia kolor na zielony: to dobre pole. Zielony ptaszek mówi, że zeznanie pasuje. Potem gra sama wybiera {one:nastepnego} {one:acc}.',
  'A mistake, on purpose':
      'Celowy błąd',
  '{B} was in the Sea, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} {B:byl} w morzu, w rzędzie 3. Mimo to postaw {B:acc} w rzędzie 1: dotknij podświetlonego pola.',
  'The red cross':
      'Czerwony krzyżyk',
  '{B} turns red: the wrong square. It is in the Sea, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B} zmienia kolor na czerwony: to złe pole. To pole jest w morzu, więc tamto zeznanie ma ptaszka. Nie jest w rzędzie 3, więc to drugie ma czerwony krzyżyk.',
  'Take it back':
      'Cofnij ruch',
  'Tap {B} on the [[grid|grid]] to lift {B} off again.':
      'Dotknij {B:gen} na [[grid|planszy]], żeby zdjąć {B:go} z pola.',
  'The right square':
      'Dobre pole',
  'The Sea has one square in row 3. Tap it.':
      'Morze ma jedno pole w rzędzie 3. Dotknij go.',
  'Stuck?':
      'Nie wiesz, co dalej?',
  'Tap the lamp for hints.':
      'Dotknij żarówki, żeby dostać podpowiedź.',
  'The marks':
      'Znaczki',
  'A mark is a square left for {C}. The bar says why; the lamp goes on.':
      'Znaczek to pole, gdzie {C} może być. Pasek mówi, dlaczego; żarówka – dalej.',
  'One green mark is left. Tap it.':
      'Został jeden zielony znaczek. Dotknij go.',
  'One more statement':
      'Jeszcze jedno zeznanie',
  'The **+** on a card gives another true statement. No case needs them; they are there when you want a nudge. Tap it.':
      '**+** na karcie daje jeszcze jedno prawdziwe zeznanie. Żadna sprawa ich nie wymaga; są po to, żeby trochę ci pomóc, kiedy zechcesz. Dotknij go.',
  'Start again':
      'Zacznij od nowa',
  'The round arrow clears the board. Tap it.':
      'Okrągła strzałka czyści planszę. Dotknij jej.',
  'Your turn':
      'Twoja kolej',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Rozwiąż tę sprawę samodzielnie. {TheV} idzie na końcu, na pole, które zostanie.',
  // ---- lesson-03 ----
  'On and Beside':
      'Na i obok',
  'Objects you can be on, objects that block, and what beside means':
      'Obiekty, na których można być, obiekty, które blokują, i co znaczy „obok”',
  'Two kinds of objects':
      'Dwa rodzaje obiektów',
  'Some objects can hold a {one}: a bed, a rug, a chair. Others block their square: a table, a shelf. Nobody stands there.':
      'Na niektórych obiektach może być {one}: na łóżku, dywanie, krześle. Inne blokują swoje pole: stół, regał. Tam nikt nie stanie.',
  'A wide object':
      'Szeroki obiekt',
  'The bed covers two squares. Someone **on** the bed stands on one of them.':
      'Łóżko zajmuje dwa pola. Kto jest **na** łóżku, stoi na jednym z nich.',
  '{A} was on the bed':
      '{A} {A:byl} na łóżku',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Czyli {A} jest na jednym z jego dwóch pól. Tak czy inaczej {A} jest w rzędzie 1 i nikogo innego tam nie ma. Na razie zostaw {A:acc}.',
  '{C} was on the rug':
      '{C} {C:byl} na dywanie',
  'There is one rug. Tap it.':
      'Dywan jest jeden. Dotknij go.',
  'Beside the table':
      'Obok stołu',
  '{B} was **beside** a table: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} {B:byl} **obok** stołu: tuż z lewej, tuż z prawej, tuż nad nim albo tuż pod nim, w [[samearea|tym samym obszarze]]. W kuchni to dwa pola.',
  'Not through a wall':
      'Nie przez ścianę',
  'These two squares touch the table too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Te dwa pola też stykają się ze stołem, ale są w innych [[area|obszarach]]. Między nimi a stołem jest ściana: to nie jest obok.',
  'Not at a corner':
      'Nie na ukos',
  'These two touch the table only at a corner. Diagonals never count.':
      'Te dwa stykają się ze stołem tylko rogiem. Pola na ukos nigdy się nie liczą.',
  '{C} already has row 3, so the square in row 3 is out.':
      '{C} ma już rząd 3, więc pole w rzędzie 3 odpada.',
  'Now {A}':
      'Teraz {A}',
  '{B} has column 2, so the right half of the bed is out.':
      '{B} ma kolumnę 2, więc prawa połowa łóżka odpada.',
  'One row and one column are left.':
      'Został jeden rząd i jedna kolumna.',
  // ---- lesson-04 ----
  'Rows and Columns':
      'Rzędy i kolumny',
  'Empty columns, a row that must hold someone, and clashes':
      'Puste kolumny, rząd, w którym ktoś musi być, i kolizje',
  'More columns than rows':
      'Więcej kolumn niż rzędów',
  'Four rows, five columns, four {ones}. Every row holds exactly one of them and one column stays empty. The game says so above the statements.':
      'Cztery rzędy, pięć kolumn, cztery {ones}. W każdym rzędzie jest dokładnie {one:jeden} z nich, a jedna kolumna zostaje pusta. Gra mówi o tym nad zeznaniami.',
  '{A} was beside a barrel':
      '{A} {A:byl} obok beczki',
  'The square to its left is across a wall, so only the square above the barrel is beside it.':
      'Pole z jej lewej strony jest za ścianą, więc obok beczki jest tylko pole nad nią.',
  'Tap {sq:E3}.':
      'Dotknij pola {sq:E3}.',
  'A row with one free square':
      'Rząd z jednym wolnym polem',
  'Trees block row 1 except for one square. Every row holds someone, so someone is on that square, whoever it is.':
      'Drzewa blokują cały rząd 1 poza jednym polem. W każdym rzędzie ktoś jest, więc ktoś jest na tym polu, kimkolwiek jest.',
  'Who is it?':
      'Kto to?',
  'Whoever is in row 1 is the one {one} of column 3. {C} was in column 3. So it is {C}.':
      'Kto jest w rzędzie 1, jest też {one:jedynym} {one:ins} w kolumnie 3. {C} {C:byl} w kolumnie 3. Czyli to {C}.',
  'Tap {sq:C1}.':
      'Dotknij pola {sq:C1}.',
  'A clash, on purpose':
      'Celowa kolizja',
  '{B} was beside a crate: left of it, above it or right of it. Try the square above it.':
      '{B} {B:byl} obok skrzyni: tuż z jej lewej strony, tuż nad nią albo tuż z jej prawej strony. Wypróbuj pole nad nią.',
  'Two in one row':
      'Dwa pionki w jednym rzędzie',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      '{B} i {A} są teraz razem w rzędzie 3. Tak nie może być: {B} zmienia kolor na czerwony, bo to złe pole.',
  'Tap {B} to lift {B} off.':
      'Dotknij {B:gen}, żeby zdjąć {B:go} z pola.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the crate.":
      'Rząd 3 należy do {A:gen}, a kolumna 3 do {C:gen}. Zostaje pole z lewej strony skrzyni.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'Został rząd 2. Kolumny 1, 3 i 5 są zajęte, a w kolumnie 4 stoi krowa.',
  'A tip for later':
      'Rada na później',
  'When stuck, look along rows and columns. One with a single free square must hold someone, even before you know who.':
      'Kiedy nie wiesz, co dalej, popatrz wzdłuż rzędów i kolumn. Jeśli któryś ma tylko jedno wolne pole, ktoś musi tam być, nawet jeśli jeszcze nie wiesz kto.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Krawędzie i rogi',
  'Corners, edges, doors and windows, and a grid with a piece missing':
      'Rogi, krawędzie, drzwi i okna oraz plansza bez jednego kawałka',
  'A piece is missing':
      'Brakuje kawałka',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'Ta [[grid|plansza]] nie ma pola u góry po prawej. Brakującego pola po prostu nie ma: nikt na nim nie stanie.',
  'In front of a window':
      'Przed oknem',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**Przed** oknem: okno jest na jednym z boków pola. Jedyne okno jest na prawym boku podświetlonego pola.',
  '{C} was in front of a window.':
      '{C} {C:byl} przed oknem.',
  'In front of a door':
      'Przed drzwiami',
  'A door sits on the wall between two squares. Both are in front of it.':
      'Drzwi są w ścianie między dwoma polami. Oba te pola są przed drzwiami.',
  '{B} was in front of a door, and in the Hall.':
      '{B} {B:byl} przed drzwiami i w holu.',
  'Corners of the grid':
      'Rogi planszy',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      '**Róg** ma obrys [[grid|planszy]] nad sobą albo pod sobą, a do tego z lewej albo z prawej strony. Brakujące pole tworzy dwa dodatkowe rogi, tuż przy sobie.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A} {A:byl} w rogu. Kolumny 1 i 5 są zajęte. Został jeden róg.',
  'The edge':
      'Krawędź',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Na **krawędzi** znaczy: co najmniej jeden bok pola leży na obrysie [[grid|planszy]].',
  'Corners of an area':
      'Rogi obszaru',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Róg [[area|obszaru]] ma ścianę nad sobą albo pod sobą i ścianę z lewej albo z prawej strony. Ściana to obrys planszy albo granica między dwoma obszarami.',
  'Place {D}':
      'Postaw {D:acc}',
  '{D} was in a corner of the Garden, on the edge. That makes three squares, and two of them are in column 5, which is taken.':
      '{D} {D:byl} w rogu ogrodu, na krawędzi. To trzy pola, a dwa z nich są w kolumnie 5, która jest zajęta.',
  'Row 3 and column 2 are left.':
      'Zostały rząd 3 i kolumna 2.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Wyżej, niżej, na lewo, na prawo',
  'Above, below, left and right of someone, exact distances, diagonals':
      'Wyżej, niżej, na lewo i na prawo od kogoś, dokładne odległości, przekątne',
  'Comparing two':
      'Jedno względem drugiego',
  'These statements say where one {one} stood compared with another. Each word has one meaning.':
      'Te zeznania mówią, gdzie {one:jeden} {one} {one:stal} względem {one:innego}. Każde słowo ma jedno znaczenie.',
  'In a row above':
      'W rzędzie wyżej',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B} {B:byl} **w rzędzie wyżej** niż {D}: w dowolnym wyższym rzędzie, w dowolnej kolumnie. To nie znaczy: tuż nad.',
  'Exactly 2 columns':
      'Dokładnie 2 kolumny',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      '**Dokładnie 2 kolumny na lewo** od {A:gen}: kolumna jest ustalona, rząd jest dowolny.',
  'Same diagonal':
      'Ta sama przekątna',
  'On the **same diagonal**: as many rows apart as columns apart.':
      'Na **tej samej przekątnej**: o tyle samo rzędów dalej, o ile kolumn dalej.',
  'Start with {C}':
      'Zacznij od {C:gen}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C} {C:byl} w rogu. {A} {A:byl} jeden rząd niżej niż {C} i na lewo od {C:gen}. Czyli {C} nie jest w dolnym rzędzie ani w kolumnie 1.',
  'One corner is left.':
      'Został jeden róg.',
  "{A}'s row":
      'Rząd {A:gen}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Dokładnie jeden rząd niżej niż {C}: {A} jest w rzędzie 2.',
  "{B}'s row":
      'Rząd {B:gen}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B} jest 2 kolumny na lewo od {A:gen} i na tej samej przekątnej, czyli też 2 rzędy dalej. Nie ma rzędu o 2 wyżej niż rząd 2. {B} jest w rzędzie 4.',
  "{D}'s row":
      'Rząd {D:gen}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D} {D:byl} niżej niż {A}, a {B} {B:byl} wyżej niż {D}. Niżej niż rząd 4 jest tylko rząd 5.',
  "{A}'s column":
      'Kolumna {A:gen}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B} jest 2 kolumny na lewo, {D} jest na prawo, a kolumna 5 należy do {C:gen}. Zostają kolumny 3 i 4 w rzędzie 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'Gdyby to była kolumna 4, dla {D:gen} zostałaby tylko kolumna 5, a ta jest zajęta.',
  'Two columns left of {A}, in row 4.':
      'Dwie kolumny na lewo od {A:gen}, w rzędzie 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'Na prawo od {A:gen}, w rzędzie 5: kolumna 4 albo 5, a kolumna 5 jest zajęta.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'Nie, albo, tylko',
  'Not, either-or, the only one, and an object in the same row':
      'Nie, albo-albo, „tylko” i obiekt w tym samym rzędzie',
  'The only one':
      'Tylko on, tylko ona',
  '{B} was the **only** {one} on a chair. That is true of {B} and false of everybody else, {V} included.':
      '**Tylko** {B} {B:byl} na krześle. To prawda o {B:loc}, a o wszystkich innych nieprawda, także o {V:loc}.',
  '{B} was **not** in the Garden. That rules out the chair in the Garden.':
      '{B} **nie** {B:byl} w ogrodzie. Krzesło w ogrodzie więc odpada.',
  'In the same row':
      'W tym samym rzędzie',
  '{C} had a table **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only table is in row 1.':
      '{C} {C:mial} stół **w swoim rzędzie**: gdzieś w tym samym rzędzie, w dowolnej odległości. Ściany nie mają znaczenia. Jedyny stół jest w rzędzie 1.',
  '{C} was **not** in the Living Room, and the table itself blocks its square.':
      '{C} **nie** {C:byl} w salonie, a sam stół blokuje swoje pole.',
  'One of two areas':
      'Jeden z dwóch obszarów',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A} {A:byl} w kuchni **albo** w ogrodzie. Zeznanie nie mówi, w którym z nich. Rozstrzygną to inne zeznania.',
  'The Kitchen?':
      'Kuchnia?',
  "One of these is in {C}'s column. The other is beside the table, and {A} was **not** beside a table.":
      'Jedno z tych pól jest w kolumnie {C:gen}. Drugie jest obok stołu, a {A} **nie** {A:byl} obok stołu.',
  'So the Garden':
      'Czyli ogród',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The chair is out too: only {B} was on a chair.":
      'Kolumna 1 należy do {C:gen}. Rząd 3 i kolumna 4 należą do {B:gen}. Krzesło też odpada: tylko {B} {B:byl} na krześle.',
  'One square of the Garden is left.':
      'W ogrodzie zostało jedno pole.',
  'Row 2 and column 2 are left.':
      'Zostały rząd 2 i kolumna 2.',
  // ---- lesson-08 ----
  'Company':
      'Towarzystwo',
  'Alone, alone with, exactly one other, and how the silent one counts':
      'Sam, sam z kimś, dokładnie 1 inny i jak liczy się ten, kto nie ma zeznania',
  'These statements count who shared an [[area|area]]. Everyone counts, {V} too.':
      'Te zeznania liczą, kto był razem w jednym [[area|obszarze]]. Liczy się każdy, {V} też.',
  'Alone':
      'Sam',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Sam** albo **sama**: w tym [[area|obszarze]] nie było nikogo innego, nawet {V:gen}.',
  'Alone with':
      'Sam z kimś',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**{B:Sam} z** {C:ins}: w tym [[area|obszarze]] nie było nikogo oprócz nich.',
  'Exactly 1 other':
      'Dokładnie 1 {one:inny} {one}',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking.':
      '**Dokładnie 1 {one:inny} {one}**: policz wszystkich w [[area|obszarze]] oprócz tego, kto mówi.',
  '{D} gives a row and a column. They meet on one square.':
      '{D} podaje rząd i kolumnę. Przecinają się na jednym polu.',
  '{B} and {C} share an area':
      '{B} i {C} są w jednym obszarze',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Pool fits, on these two squares.":
      '{B} jest w kolumnie 3, a {C} w kolumnie 1, w jednym [[area|obszarze]], w różnych rzędach, a rząd 3 należy do {D:gen}. Pasuje tylko basen, na tych dwóch polach.',
  'Column 3 of the Pool.':
      'Kolumna 3 w basenie.',
  "Column 1 of the Pool, not in {B}'s row.":
      'Kolumna 1 w basenie, ale nie w rzędzie {B:gen}.',
  '{A} was alone, in row 5':
      '{A} {A:byl} {A:sam}, w rzędzie 5',
  'Columns 1, 3 and 4 are taken. Column 5 is in the Terrace there, where {D} is: not alone. That leaves column 2.':
      'Kolumny 1, 3 i 4 są zajęte. Kolumna 5 jest tam na tarasie, gdzie jest {D}, a {A} {A:byl} {A:sam}. Zostaje kolumna 2.',
  'Tap {sq:B5}.':
      'Dotknij pola {sq:B5}.',
  'Row 4 and column 5 are left.':
      'Zostały rząd 4 i kolumna 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} dzieli [[area|obszar]] z dokładnie {one:jednym} {one:ins}. Dlatego {V:gen} nigdy nie ma w obszarze kogoś, kto był sam albo sam z kimś innym.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Kapelusze, okulary i liczenie',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Kapelusze i okulary, {ones:men} i {ones:women} oraz zeznania o wszystkich',
  'Hats and glasses':
      'Kapelusze i okulary',
  'Some {ones} wear a hat or glasses. It shows on the token and on the card. It matters only when a statement names it.':
      'Niektóre {ones} noszą kapelusz albo okulary. Widać to na pionku i na karcie. Ma to znaczenie tylko wtedy, gdy mówi o tym zeznanie.',
  'Statements about everyone':
      'Zeznania o wszystkich',
  'The statements above the cards belong to nobody. They are true of the whole case.':
      'Zeznania nad kartami nie należą do nikogo. Są prawdą o całej sprawie.',
  'Everyone with a hat':
      'Każdy w kapeluszu',
  '{A} and {D} wear hats, so both were on the edge. {D} was in column 4: at its top or at its bottom.':
      '{A} i {D} noszą kapelusze, więc {A} jest na krawędzi i {D} też. {D} {D:byl} w kolumnie 4: na jej górze albo na jej dole.',
  '{B} is in column 5':
      '{B} jest w kolumnie 5',
  '{B} was in the Bar. Column 4 belongs to {D}, so {B} is in column 5.':
      '{B} {B:byl} w barze. Kolumna 4 należy do {D:gen}, więc {B} jest w kolumnie 5.',
  '{A}':
      '{A}',
  "{A} was in a corner, and column 5 is {B}'s. That leaves the corners of column 1.":
      '{A} {A:byl} w rogu, a kolumna 5 należy do {B:gen}. Zostają rogi w kolumnie 1.',
  'Column 2':
      'Kolumna 2',
  'Columns 1, 3, 4 and 5 each have their {one}. So {V} is in column 2.':
      'Każda z kolumn 1, 3, 4 i 5 ma już kogoś. Czyli {V} jest w kolumnie 2.',
  'Two on a chair':
      'Dwa zajęte krzesła',
  'Exactly **2** {ones} were on a chair. {A} and {D} cannot reach one. Three chairs are left, in the Lobby, the Bar and the Garden; exactly two of them were used.':
      'Dokładnie **2** {ones} były na krześle. {A} i {D} nie mogą być na żadnym. Zostają trzy krzesła: w holu, w barze i w ogrodzie; dokładnie dwa z nich były zajęte.',
  'Suppose {V} is on the Lobby chair':
      'Załóżmy, że {V} jest na krześle w holu',
  "Then one {one} shares the Lobby with {V}. Not {A}: {A}'s statement allows no other {man} with {A}, and {V} is a {man}. So it would be {C}.":
      'Wtedy {one:jeden} {one} jest w holu razem z {V:ins}. Nie {A}: zeznanie {A:gen} nie dopuszcza z {A:ins} żadnego innego {one:mangen}, a {V} to {one:man}. Czyli {C:bylby} to {C}.',
  'That cannot be':
      'Tak nie może być',
  "Then {C} is in the Lobby, not on the Garden chair, and {B} cannot be on the Bar chair, in {V}'s row. One chair in use, not two. So {V} is not on that chair.":
      'Wtedy {C} jest w holu, a nie na krześle w ogrodzie, a {B} nie może być na krześle w barze, bo to rząd {V:gen}. Zajęte byłoby jedno krzesło, a nie dwa. Czyli {V} nie jest na tym krześle.',
  'So the other two chairs are both used.':
      'Czyli dwa pozostałe krzesła są zajęte.',
  'The chair in the Garden.':
      'Krzesło w ogrodzie.',
  'Exactly 1 other {man}':
      'Dokładnie 1 inny {one:man}',
  '{Men} count, {V} too. {D} is never in the Garden, so the {man} with {C} is {V}. An [[area|area]] with {V} holds two, so {A} is not there.':
      '{Ones:men} się liczą, {V} też. {D} nigdy nie jest w ogrodzie, więc {one:man} razem z {C:ins} to {V}. W [[area|obszarze]] z {V:ins} są tylko dwa pionki, więc {A:gen} tam nie ma.',
  'Not the bottom corner, which is in the Garden.':
      'Nie dolny róg, bo on jest w ogrodzie.',
  "The top of column 4 is in {A}'s row.":
      'Góra kolumny 4 jest w rzędzie {A:gen}.',
  'Column 2, and row 3 is the row left.':
      'Kolumna 2, a jedyny wolny rząd to rząd 3.',
  // ---- lesson-10 ----
  'Two Grids':
      'Dwie plansze',
  'Two grids, the same grid, the same position on another grid':
      'Dwie plansze, ta sama plansza, to samo miejsce na innej planszy',
  'Two grids':
      'Dwie plansze',
  'This case has [[twogrids|two grids]]. One {one} per row and column holds **inside each grid**. A row of the Cabin has nothing to do with a row of the Yard.':
      'Ta sprawa ma [[twogrids|dwie plansze]]. Zasada „{one:jeden} {one} w rzędzie i w kolumnie” działa **na każdej planszy osobno**. Rząd planszy Chata nie ma nic wspólnego z rzędem planszy Podwórko.',
  'Its own numbers':
      'Własne numery',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Każda [[grid|plansza]] ma własne rzędy i kolumny, numerowane od 1, więc zeznanie mówi, o którą planszę chodzi. Każdy może być na dowolnej z nich.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} {A:byl} w kuchni, w rogu [[grid|planszy]]. Kuchnia ma jeden taki róg.',
  "{B} was on the bed, in column 3 of the Cabin: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} {B:byl} na łóżku, w kolumnie 3 planszy Chata: w rzędzie 1 albo 2. Rząd 1 należy tam do {A:gen}.',
  'Same position':
      'To samo miejsce',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**To samo miejsce**, ale na [[twogrids|innej planszy]]: ten sam rząd i ta sama kolumna. {B} jest na polu {sq:1:C2}, więc {D} jest na polu {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Dotknij pola {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 of the Cabin are taken.':
      '{C} {C:byl} na [[twogrids|tej samej planszy]] co {A}, w rzędzie 3. Kolumny 1 i 3 planszy Chata są zajęte.',
  'Place {E}':
      'Postaw {E:acc}',
  "{E} was on the Yard [[grid|grid]], in column 2. Row 2 is {D}'s and a tree blocks row 3.":
      '{E} {E:byl} na [[grid|planszy]] Podwórko, w kolumnie 2. Rząd 2 należy do {D:gen}, a rząd 3 blokuje drzewo.',
  'The Cabin is full: three rows, three {ones}. In the Yard, row 3 and column 1 are left.':
      'Plansza Chata jest pełna: trzy rzędy, trzy {ones}. Na planszy Podwórko zostały rząd 3 i kolumna 1.',
  'Another area':
      'Inny obszar',
  'The Yard has two [[area|areas]]. {D} was in the Shed, so only {E} was with {V} in the Garden.':
      'Podwórko ma dwa [[area|obszary]]. {D} {D:byl} w szopie, więc tylko {E} {E:byl} z {V:ins} w ogrodzie.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Patrzenie i kroki',
  'Seeing an object, steps apart, an object on two sides, more in one area':
      'Widzenie obiektu, odległość w krokach, obiekt z dwóch stron, więcej w jednym obszarze',
  '{D} was on a bench. There is one.':
      '{D} {D:byl} na ławce. Ławka jest jedna.',
  'On exactly 2 sides':
      'Z dokładnie 2 stron',
  '{C} had a tree on **exactly 2 sides**: two of the four squares around hold a tree, in the [[samearea|same area]]. Only one square has a tree above and a tree below.':
      '{C} {C:mial} drzewo **z dokładnie 2 stron**: na dwóch z czterech pól dookoła jest drzewo, w [[samearea|tym samym obszarze]]. Tylko jedno pole ma drzewo nad sobą i drzewo pod sobą.',
  'Tap {sq:E2}.':
      'Dotknij pola {sq:E2}.',
  'Seeing':
      'Widzenie',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these four squares it is.':
      '**Widzieć** fontannę: popatrz prosto w górę, w dół, w lewo albo w prawo. Pierwszy napotkany obiekt to fontanna. Z tych czterech pól tak właśnie jest.',
  'What stops the view':
      'Co zasłania widok',
  'A wall stops the view, unless it has a door or window there. Any object stops it too. {Ones} do not.':
      'Ściana zasłania widok, chyba że właśnie tam ma drzwi albo okno. Każdy obiekt też go zasłania. {Ones} nie.',
  'Where {A} was':
      'Gdzie {A:byl} {A}',
  "The fourth, in row 2, is in {C}'s row. {B} was **above** and to the right of {A}, so {A} is not in row 1 either.":
      'Czwarte, w rzędzie 2, jest w rzędzie {C:gen}. {B} {B:byl} **wyżej** i na prawo od {A:gen}, więc {A} nie jest też w rzędzie 1.',
  'Tap {sq:B3}.':
      'Dotknij pola {sq:B3}.',
  'Steps':
      'Kroki',
  '**3 steps**: rows apart plus columns apart make 3. Above and to the right of {A}, that makes two squares.':
      '**3 kroki**: rzędy plus kolumny między polami dają razem 3. Wyżej i na prawo od {A:gen} to dwa pola.',
  "The one in row 2 is in {C}'s row.":
      'To w rzędzie 2 jest w rzędzie {C:gen}.',
  'Row 5 and column 1 are left.':
      'Zostały rząd 5 i kolumna 1.',
  'More in one area':
      'Więcej w jednym obszarze',
  'The statement about everyone checks out: 2 in the Park, 1 in the Square. Such a statement can also be the one that decides.':
      'Zeznanie o wszystkich się zgadza: 2 w parku, 1 na placu. Takie zeznanie też może rozstrzygać.',
  // ---- lesson-12 ----
  'No Touching':
      'Bez sąsiadów',
  'A case with its own rule: nobody next to anybody':
      'Sprawa z własną zasadą: nikt z nikim nie sąsiaduje',
  'A rule for this case':
      'Zasada tej sprawy',
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**.':
      'Sprawa może mieć własną zasadę, pokazaną nad zeznaniami. Tutaj nikt z nikim nie sąsiadował, **nawet na ukos**.',
  '{D} and {A}':
      '{D} i {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D} {D:byl} dokładnie 1 kolumnę na prawo od {A:gen}. Czyli {A} jest w rogu w kolumnie 1, a nie w kolumnie 5, a {D} jest w kolumnie 2. Stacja ma tam jedno pole.',
  'Tap {sq:B4}.':
      'Dotknij pola {sq:B4}.',
  'Crossed out all round':
      'Skreślone dookoła',
  'The game also crosses out every square that touches {D}, corners included.':
      'Gra skreśla też każde pole, które styka się z polem {D:gen}, nawet rogiem.',
  'The bottom corner touches {D} at a corner.':
      'Dolny róg styka się z polem {D:gen} rogiem.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B} {B:byl} w parku. Trzy pola parku stykają się z polem {A:gen}, a jeszcze jedno jest w rzędzie {A:gen}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C} {C:byl} na drodze. Rzędy 1 i 2 są zajęte. W rzędzie 3 kolumna 3 należy do {B:gen}, a pole w kolumnie 4 styka się z polem {B:gen}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Zostały rząd 5 i kolumna 4, a to pole nie styka się z niczyim polem.',
  // ---- lesson-13 ----
  'One Liar':
      'Jeden kłamca',
  'A case with its own rule: one statement is false':
      'Sprawa z własną zasadą: jedno zeznanie jest fałszywe',
  'One liar':
      'Jeden kłamca',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'Zasada tej sprawy: dokładnie **jedno** zeznanie jest fałszywe. Wszystkie pozostałe są prawdziwe.',
  'Two that cannot both be true':
      'Dwa, które nie mogą być razem prawdą',
  '{A} says: in row 1, and on a chair. Row 1 has no chair. One of the two is the lie.':
      '{A} mówi: w rzędzie 1 i na krześle. W rzędzie 1 nie ma krzesła. Jedno z tych dwóch zeznań to kłamstwo.',
  'So the others are true':
      'Czyli pozostałe są prawdziwe',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Kłamstwo jest tylko jedno i jest nim jedno z zeznań {A:gen}. Wszystko, co mówią {B} i {C}, jest prawdą.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'W holu, w rogu [[grid|planszy]].',
  'Beside a tree, in row 2.':
      'Obok drzewa, w rzędzie 2.',
  'Which one is the lie?':
      'Które to kłamstwo?',
  "The chairs: one is in {C}'s row and the other in {B}'s row. {A} was on neither. The chair is the lie.":
      'Krzesła: jedno jest w rzędzie {C:gen}, a drugie w rzędzie {B:gen}. {A} nie {A:byl} na żadnym z nich. Kłamstwem jest krzesło.',
  'So row 1 is true. Columns 1 and 3 are taken and a tree blocks column 4.':
      'Czyli rząd 1 to prawda. Kolumny 1 i 3 są zajęte, a kolumnę 4 blokuje drzewo.',
  'Row 3 and column 4 are left.':
      'Zostały rząd 3 i kolumna 4.',
  'When you are stuck':
      'Kiedy nie wiesz, co dalej',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Zacznij od tego, kto ma najmniej możliwych pól. Przeczytaj jeszcze raz każde słowo. Popatrz wzdłuż rzędów i kolumn. Albo poproś o podpowiedź.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  'Two in Two Columns':
      'Dwa pionki w dwóch kolumnach',
  'Two who fill two columns, and a row only one can reach':
      'Dwa pionki, które wypełniają dwie kolumny, i rząd, do którego sięga tylko jeden',
  'Chairs and rugs':
      'Krzesła i dywany',
  '{A} was on a chair and {B} on a rug. There are two of each, and all four are in columns 1 and 2.':
      '{A} {A:byl} na krześle, a {B} na dywanie. Są dwa krzesła i dwa dywany, a wszystkie cztery stoją w kolumnach 1 i 2.',
  'Two {ones}, two columns':
      'Dwa pionki, dwie kolumny',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Jakiekolwiek pola zajmą, {A} i {B} wypełnią razem kolumny 1 i 2, każde po jednej. Nikt inny nie może być w tych dwóch kolumnach.',
  'Only one can reach row 4':
      'Do rzędu 4 sięga tylko jeden pionek',
  'Every row holds someone. In row 4, trees and a table leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no rug there. It is {A}.':
      'W każdym rzędzie ktoś jest. W rzędzie 4 drzewa i stół zostawiają dwa pola, oba w kolumnach 1 i 2. Czyli to {A} albo {B}, a {B} nie ma tam dywanu. To {A}.',
  'The chair in row 4.':
      'Krzesło w rzędzie 4.',
  "Column 2 is {A}'s now. {B} takes the rug in column 1.":
      'Kolumna 2 należy teraz do {A:gen}. {B} zajmuje dywan w kolumnie 1.',
  'Beside a tree':
      'Obok drzewa',
  "{D} was beside a tree. Three squares of the Garden are beside one, and two of them are in {B}'s row.":
      '{D} {D:byl} obok drzewa. W ogrodzie trzy pola są obok drzewa, a dwa z nich leżą w rzędzie {B:gen}.',
  'Tap the one in row 3.':
      'Dotknij tego w rzędzie 3.',
  'One free square':
      'Jedno wolne pole',
  "Row 2 must hold someone too. The table, columns 1 and 2 and {D}'s column leave one square. Someone stands there, even before you know who.":
      'W rzędzie 2 też ktoś musi być. Stół, kolumny 1 i 2 oraz kolumna {D:gen} zostawiają jedno pole. Ktoś tam stoi, nawet jeśli jeszcze nie wiesz kto.',
  '{C} was on the edge, and the free square of row 2 is not. So it waits for {V}, and column 4 is taken. {C} has one square left in the Kitchen.':
      '{C} {C:byl} na krawędzi planszy, a wolne pole w rzędzie 2 nie leży na krawędzi. Czeka więc na {V:acc}, a kolumna 4 jest zajęta. {C} ma w kuchni już tylko jedno pole.',
  '{TheV} goes on the free square of row 2.':
      '{TheV} idzie na wolne pole w rzędzie 2.',
  'Rows and columns that are full':
      'Pełne rzędy i kolumny',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Dwa pionki, które mogą stać tylko w tych samych dwóch kolumnach, wypełniają je razem. Tak samo dwa w dwóch rzędach albo trzy w trzech. Nikt inny się tam nie zmieści.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      'Pola na skrzyżowaniu',
  'Crossing squares: where nobody else can be':
      'Pola na skrzyżowaniu: tam nie może być nikt inny',
  '{C} was on a rug. There is one.':
      '{C} {C:byl} na dywanie. Jest tylko jeden.',
  'Two chairs':
      'Dwa krzesła',
  '{A} was on a chair. The two chairs are in different rows and different columns.':
      '{A} {A:byl} na krześle. Oba krzesła są w różnych rzędach i w różnych kolumnach.',
  'Crossing squares':
      'Pola na skrzyżowaniu',
  "Picture the chairs as two corners of a rectangle. The other two corners share a row or a column with both chairs. Whichever chair is {A}'s, nobody else can stand on them.":
      'Wyobraź sobie krzesła jako dwa rogi prostokąta. Dwa pozostałe rogi leżą w jednym rzędzie albo w jednej kolumnie z każdym z krzeseł. Na którymkolwiek krześle {A:byl} {A}, nikt inny nie stanie na tych rogach.',
  '{B} was on a sofa':
      '{B} {B:byl} na kanapie',
  "One sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      'Jedna kanapa leży w rzędzie 1, druga w kolumnie 5. Kolumna {C:gen} wyklucza jedno pole pierwszej, więc dla {B:gen} zostają trzy pola.',
  'One square lines up with all':
      'Jedno pole w linii ze wszystkimi',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      'Prawy górny róg jest w rzędzie 1 i w kolumnie 5: leży w jednej linii z każdym z trzech pól, które zostały dla {B:gen}. Gdziekolwiek jest {B}, nikt inny nie może stać w tym rogu.',
  '{D} was in a corner. A plant fills one, and the last two steps ruled out two more.':
      '{D} {D:byl} w rogu. Jeden róg zajmuje roślina, a dwa ostatnie kroki wykluczyły dwa kolejne.',
  "The chair in row 5 is in {D}'s row.":
      'Krzesło w rzędzie 5 jest w rzędzie {D:gen}.',
  "Column 5 is {D}'s, so {B} is on the sofa in row 1, on the square that is left.":
      'Kolumna 5 należy do {D:gen}, więc {B} jest na kanapie w rzędzie 1, na polu, które zostało.',
  'Squares nobody else can take':
      'Pola, których nikt inny nie zajmie',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Kiedy każde pole, które komuś zostało, leży w jednym rzędzie albo w jednej kolumnie z tym samym polem, nikt inny nie może na nim stać. Podpowiedź też podświetla takie pola.',
};
