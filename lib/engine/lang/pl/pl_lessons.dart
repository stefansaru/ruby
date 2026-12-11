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
/// ("rubin był", "myszka była"), `{one:jeden} {one}` is "jedna osoba" or
/// "jeden kot". The forms are listed in pl_ui.dart (`plAgree`,
/// `lessonWord`).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> plLessons = <String, String>{
  // The ChatGPT review of 2026-12-07, read by the agent: about thirty lines
  // made plainer, each listed with its reason in
  // output/translation/ai/pl_1207_applied.md ("beside" as one square up,
  // down, left or right; a corner by the sides of its square; steps as how
  // far one moves; "Każdy rząd musi być zajęty", which {V} may fill).
  // ---- lesson-01 ----
  'The First Case':
      'Pierwsza sprawa',
  'The goal, the grid, the cards, and placing everyone':
      'Cel, plansza, karty i ustawianie wszystkich',
  // 2026-12-03: the lines of tutorial audit B (English) and of the
  // Polish reader (C), agent drafts (TODO 142). One-letter words are
  // tied to the next by lessonString (pl_ui.dart), not here.
  'The scene':
      'Tu wszystko się działo',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      'To tutaj {V:zniknal} {V}. Grube ściany dzielą pola na [[area|obszary]]. Nazwa każdego obszaru jest na tabliczce.',
  'The cards':
      'Karty',
  // ChatGPT + Gemini (second opinion), 2026-12-06: not "podpowiada", a hint's word.
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
      'Każdy, kto tu był, ma kartę. Wypowiedź na karcie jest prawdziwa. Mówi, gdzie {one:byl} {one:ten} {one}.',
  'Your goal':
      'Twój cel',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Ustal, kto był na którym polu. Dokładnie {one:jeden} {one} {one:byl} w [[area|obszarze]] tylko z {V:ins}. To {culprit}.',
  '{A} was on a stool':
      '{A} {A:byl} na stołku',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.':
      '**Na** obiekcie znaczy: na polu, na którym jest ten obiekt. Tutaj jest jeden stołek, w kuchni.',
  'Place {A}':
      'Postaw {A:acc}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'Karta {A:gen} ma grubą ramkę: pole, którego teraz dotkniesz, będzie polem {A:gen}. Dotknij stołka.',
  // ChatGPT + Gemini review, 2026-12-06 ("tylko raz" read as "only once").
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      'Najwyżej po jednym w rzędzie i kolumnie',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      '{one:Dwa} {ones} nie mogą być w tym samym rzędzie ani w tej samej kolumnie. W rzędzie i w kolumnie {A:gen} nie może być nikt inny, więc gra skreśla te pola.',
  'Squares have names':
      'Pola mają nazwy',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Kolumny i rzędy mają numery: kolumny od lewej, rzędy od góry. {A} jest na polu **{sq:B2}**.',
  'Beside the flower bush':
      'Obok krzewu z kwiatami',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.':
      '**Obok** znaczy: o jedno pole w górę, w dół, w lewo albo w prawo od obiektu, w [[samearea|tym samym obszarze]]. Obok krzewu z kwiatami są trzy pola.',
  'Place {B}':
      'Postaw {B:acc}',
  '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.':
      '{B} {B:byl} obok krzewu z kwiatami i w **rzędzie 1**. Tylko jedno z tych trzech pól jest w rzędzie 1.',
  'Place {C}':
      'Postaw {C:acc}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C} {C:byl} w holu, w kolumnie 3. Hol ma jedno pole w kolumnie 3.',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      'Nikt nie mówi, gdzie {V:byl} {V}. Najpierw postaw wszystkich innych: {V} zajmie pole, które zostanie.',
  'The last square':
      'Ostatnie pole',
  'Row 3 and column 1 are still free. They meet on one square.':
      'Rząd 3 i kolumna 1 są jeszcze wolne. Przecinają się na jednym polu.',
  // ---- lesson-02 ----
  'The Controls':
      'Sterowanie',
  // Within 60 letters (ChatGPT + Gemini review, 2026-12-06).
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Wybór, zdejmowanie, ptaszki i krzyżyki, podpowiedzi, od nowa',
  'The buttons':
      'Przyciski',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'W tej lekcji celowo zrobisz błąd, cofniesz go, poprosisz o podpowiedź i zaczniesz od nowa.',
  'The selected card':
      'Wybrana karta',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'Karta z grubą ramką jest **wybrana**: na polu, którego teraz dotkniesz, stanie {one} z tej karty.',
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
      '{A} jest teraz {A:zaznaczony} na zielono: to dobre pole. Zielony ptaszek mówi, że wypowiedź pasuje. Potem gra sama wybiera {one:nastepnego} {one:acc}.',
  'A mistake, on purpose':
      'Celowy błąd',
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} {B:byl} na pagórkach, w rzędzie 3. Mimo to postaw {B:acc} w rzędzie 1: dotknij podświetlonego pola.',
  'The red cross':
      'Czerwony krzyżyk',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B} jest teraz {B:zaznaczony} na czerwono: to złe pole. To pole jest na pagórkach, więc przy wypowiedzi o pagórkach jest ptaszek. Pole nie leży w rzędzie 3, więc przy wypowiedzi o rzędzie 3 jest czerwony krzyżyk.',
  'Take it back':
      'Cofnij ruch',
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Dotknij {B:gen} na [[grid|planszy]], żeby {B:go} z powrotem zdjąć.',
  'The right square':
      'Dobre pole',
  'The Hills have one square in row 3. Tap it.':
      'Pagórki mają jedno pole w rzędzie 3. Dotknij go.',
  'Stuck?':
      'Nie wiesz, co dalej?',
  'Tap the lightbulb at the top for hints.':
      'Dotknij żarówki na górze, żeby dostać podpowiedź.',
  'The marks':
      'Znaczki',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  // ChatGPT + Gemini (second opinion), 2026-12-06 (the words: Gemini), with the owner's "hint" of the same day in place of its "Pasek".
  'A mark is a square left for {C}. The hint says why. Tap Next.':
      'Znaczek wskazuje pole, na którym może być {C}. Podpowiedź wyjaśnia dlaczego. Dotknij „Dalej”.',
  'One green mark is left. Tap it.':
      'Został jeden zielony znaczek. Dotknij go.',
  'One more statement':
      'Jeszcze jedna wypowiedź',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      'Żarówka na karcie nie otwiera podpowiedzi: pokazuje jeszcze jedną prawdziwą wypowiedź. Każdą sprawę da się rozwiązać bez dodatkowych wypowiedzi. Skorzystaj z nich, jeśli potrzebujesz pomocy. Dotknij żarówki.',
  'Start again':
      'Zacznij od nowa',
  'The round arrow clears the board. Tap it.':
      'Okrągła strzałka czyści planszę. Dotknij jej.',
  'On your own':
      'Samodzielnie',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Rozwiąż tę sprawę samodzielnie. {TheV:acc} postaw na końcu, na polu, które zostanie.',
  // ---- lesson-03 ----
  'On and Beside':
      'Na i obok',
  // Within 60 letters (ChatGPT + Gemini review, 2026-12-06).
  'Objects you can be on, objects that block, and what beside means':
      'Na czym można być, co blokuje pole i co znaczy „obok”',
  'Two kinds of objects':
      'Dwa rodzaje obiektów',
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square: a fireplace, a potted plant. No {one} can be there.':
      'Na niektórych obiektach może być {one}: na przykład na łóżku, okrągłym dywanie albo stołku. Inne blokują swoje pole, na przykład kominek i roślina doniczkowa. {one:Zaden} {one} nie może być na zablokowanym polu.',
  'A wide object':
      'Szeroki obiekt',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
      'Łóżko zajmuje dwa pola. Kto jest **na** łóżku, jest na jednym z nich.',
  '{A} was on the bed':
      '{A} {A:byl} na łóżku',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Czyli {A} jest na jednym z jego dwóch pól. Tak czy inaczej {A} jest w rzędzie 1 i nikogo innego tam nie ma. Na razie zostaw {A:acc}.',
  '{C} was on the round rug':
      '{C} {C:byl} na okrągłym dywanie',
  'There is one round rug. Tap it.':
      'Okrągły dywan jest jeden. Dotknij go.',
  'Beside the fireplace':
      'Obok kominka',
  '{B} was **beside** a fireplace: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} {B:byl} **obok** kominka: o jedno pole w lewo, w prawo, w górę albo w dół od niego, w [[samearea|tym samym obszarze]]. W kuchni pasują dwa pola.',
  'Not through a wall':
      'Nie przez ścianę',
  // ChatGPT + Gemini (second opinion), 2026-12-06: not "to nie jest obok".
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Te dwa pola też stykają się z kominkiem, ale są w innych [[area|obszarach]]. Od kominka oddziela je ściana, więc nie są obok niego.',
  'Not at a corner':
      'Nie na ukos',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      'Te dwa stykają się z kominkiem tylko rogiem. Przy „obok” pola na ukos nigdy się nie liczą.',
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
  'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.':
      'Cztery rzędy, pięć kolumn, trzy {ones} i {V}. W każdym rzędzie jest dokładnie jedno z nich, a jedna kolumna zostaje pusta.',
  'Above the statements':
      'Nad wypowiedziami',
  'The game tells you this here, above the statements.':
      'Gra mówi ci o tym tutaj, nad wypowiedziami.',
  '{A} was beside a pig':
      '{A} {A:byl} obok świnki',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      'Pole z jej lewej strony jest za ścianą, więc obok świnki jest tylko pole nad nią.',
  'Tap {sq:E3}.':
      'Dotknij pola {sq:E3}.',
  'A row with one free square':
      'Rząd z jednym wolnym polem',
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      'Krzaki z jagodami i krowy blokują cały rząd 1 poza jednym polem. Każdy rząd musi być zajęty. Na tym jedynym wolnym polu musi więc być ktoś albo {V}.',
  'Who is it?':
      'Kto to?',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
      'Kto jest w rzędzie 1, jest też jedyny w kolumnie 3. {C} {C:byl} w kolumnie 3, więc to {C}.',
  'Tap {sq:C1}.':
      'Dotknij pola {sq:C1}.',
  'A clash, on purpose':
      'Celowa kolizja',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B} {B:byl} obok studni: o jedno pole w lewo, w górę albo w prawo od niej. Pole nad studnią jest skreślone, ale i tak go dotknij.',
  // Gemini review + agent, 2026-12-06: "postacie" is the Christmas word only.
  'Two in one row':
      '{one:Dwa} {ones} w jednym rzędzie',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      '{B} i {A} są teraz razem w rzędzie 3. Tak nie może być: {B} jest teraz {B:zaznaczony} na czerwono, bo to złe pole.',
  'Tap {B} to lift {B:him} off.':
      'Dotknij {B:gen}, żeby {B:go} zdjąć.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the well.":
      'Rząd 3 należy do {A:gen}, a kolumna 3 do {C:gen}. Zostaje pole z lewej strony studni.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'Został rząd 2. Kolumny 1, 3 i 5 są zajęte, a w kolumnie 4 stoi krowa.',
  'A tip for later':
      'Rada na później',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      'Kiedy nie wiesz, co dalej, sprawdź rzędy, w których ktoś musi być. Jeśli w takim rzędzie zostało tylko jedno wolne pole, jest tam ktoś albo {V}, nawet jeśli jeszcze nie wiesz kto.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Krawędzie i rogi',
  'Corners, edges, doors and windows, and a grid with a square missing':
      'Rogi, krawędzie, drzwi i okna oraz plansza bez jednego pola',
  'A square is missing':
      'Brakuje jednego pola',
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
  'The edge':
      'Krawędź',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Na **krawędzi** znaczy: co najmniej jeden bok pola leży na obrysie [[grid|planszy]].',
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
      '{B} {B:byl} przed drzwiami i na krawędzi. Na krawędzi leży tylko jedno z tych dwóch pól.',
  'Corners of the grid':
      'Rogi planszy',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Pole jest w **rogu**, jeśli obrys [[grid|planszy]] biegnie wzdłuż jego górnego lub dolnego boku oraz lewego lub prawego. Przy brakującym polu powstają dwa dodatkowe rogi.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A} {A:byl} w rogu. Kolumny 1 i 5 są zajęte. Został jeden róg.',
  'Corners of an area':
      'Rogi obszaru',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Pole jest w rogu [[area|obszaru]], jeśli ma ścianę na górnym lub dolnym boku oraz na lewym lub prawym. Ściana to obrys planszy albo granica między dwoma obszarami.',
  'Place {D}':
      'Postaw {D:acc}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D} {D:byl} w rogu ogrodu. Zostały rzędy 4 i 5 oraz kolumny 2 i 3. Ogród ma tam dwa pola, a jedno z nich to róg.',
  'Row 4 and column 2 are left.':
      'Zostały rząd 4 i kolumna 2.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Góra, dół, lewo, prawo',
  // Within 60 letters (ChatGPT + Gemini review, 2026-12-06).
  'Above, below, left and right of someone, exact distances, diagonals':
      'Wyżej, niżej, na lewo i na prawo, odległości, przekątne',
  'Comparing two':
      'Jedno względem drugiego',
  'These statements say where one {one} was compared with another. Each word has one meaning.':
      'Te wypowiedzi mówią, gdzie {one:jeden} {one} {one:byl} względem {one:innego}. Każde słowo ma jedno znaczenie.',
  'In a row above':
      'W wyższym rzędzie',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B} {B:byl} **w wyższym rzędzie** niż {D}: w dowolnym rzędzie powyżej, w dowolnej kolumnie. Nie musi być tuż nad {D:nim}.',
  'Exactly 2 columns':
      'Dokładnie 2 kolumny',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      '**Dokładnie 2 kolumny na lewo** od {A:gen}: kolumna jest ustalona, rząd jest dowolny.',
  'Same diagonal':
      'Ta sama przekątna',
  // ChatGPT + Gemini (second opinion), 2026-12-06 (the words: Gemini), as the glossary.
  'On the **same diagonal**: as many rows apart as columns apart.':
      'Na **tej samej przekątnej**: tyle samo rzędów w górę lub w dół co kolumn w lewo lub w prawo.',
  'Start with {C}':
      'Zacznij od {C:gen}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C} {C:byl} w rogu. {A} {A:byl} jeden rząd niżej niż {C} i na lewo od {C:gen}. Czyli {C} nie jest w dolnym rzędzie ani w kolumnie 1.',
  'Not the bottom row, not column 1: one corner is left.':
      'Nie dolny rząd, nie kolumna 1: został jeden róg.',
  "{A}'s row":
      'Rząd {A:gen}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Dokładnie jeden rząd niżej niż {C}: {A} jest w rzędzie 2.',
  "{B}'s row":
      'Rząd {B:gen}',
  // ChatGPT + Gemini (second opinion), 2026-12-06: both ways said.
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B} jest 2 kolumny na lewo od {A:gen} i na tej samej przekątnej. Musi więc być też 2 rzędy wyżej albo niżej. Nie ma rzędu o 2 wyżej niż rząd 2. {B} jest więc w rzędzie 4.',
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
  'Row 3 and column 2 are left.':
      'Zostały rząd 3 i kolumna 2.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'Nie, albo, tylko',
  'Not, either-or, the only one, and an object in the same row':
      'Nie, albo-albo, „tylko” i obiekt w tym samym rzędzie',
  'The only one':
      'Tylko on, tylko ona',
  // ChatGPT + Gemini (second opinion), 2026-12-06: "na żadnym krześle".
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
      '{B} {B:byl} **{one:jedynym}** {one:ins} na stołku. Nikt inny nie był na żadnym stołku. Na żadnym stołku nie było też {V:gen}.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B} **nie** {B:byl} w ogrodzie. Więc stołek w ogrodzie odpada.',
  'In the same row':
      'W tym samym rzędzie',
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
      '{C} {C:mial} kominek **w swoim rzędzie**: gdzieś w tym samym rzędzie, w dowolnej odległości. Ściany nie mają znaczenia. Jedyny kominek jest w rzędzie 1.',
  '{C} was **not** in the Living Room, and the fireplace itself blocks its square.':
      '{C} **nie** {C:byl} w salonie, a sam kominek blokuje swoje pole.',
  'One of two areas':
      'Jeden z dwóch obszarów',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A} {A:byl} w kuchni **albo** w ogrodzie. Wypowiedź nie mówi, w którym z nich. Rozstrzygną to inne wypowiedzi.',
  'The Kitchen?':
      'Kuchnia?',
  "One of these is in {C}'s column. The other is beside the fireplace, and {A} was **not** beside a fireplace.":
      'Jedno z tych pól jest w kolumnie {C:gen}. Drugie jest obok kominka, a {A} **nie** {A:byl} obok kominka.',
  'So the Garden':
      'Czyli ogród',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      'Kolumna 1 należy do {C:gen}. Rząd 3 i kolumna 4 należą do {B:gen}. Stołek też odpada: tylko {B} {B:byl} na stołku.',
  'Without the stool, one square of the Garden is left.':
      'Gdy stołek odpada, w ogrodzie zostaje jedno pole.',
  'Row 2 and column 2 are left.':
      'Zostały rząd 2 i kolumna 2.',
  // ---- lesson-08 ----
  'Company':
      'Towarzystwo',
  // Within 60 letters (ChatGPT + Gemini review, 2026-12-06).
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'Alone, alone with, exactly one other, more, and how {V} counts':
      'Sam, sam z kimś, 1 inny, więcej i jak liczy się {V}',
  // ChatGPT + Gemini (second opinion), 2026-12-06 (the words: Gemini): not "liczą, kto".
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      'Te wypowiedzi mówią, kto był razem w jednym [[area|obszarze]] i ile ich tam było. {TheV} też się liczy, a wypowiedź mówi to wprost.',
  'Alone':
      'Sam',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Sam** albo **sama**: w tym [[area|obszarze]] nie było nikogo innego, nawet {V:gen}.',
  'Alone with':
      'Sam z kimś',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**{B:Sam} z** {C:ins}: w tym [[area|obszarze]] nie było nikogo oprócz nich.',
  'Exactly 1 other':
      'Dokładnie 1 {one:liczinny} {one:licz}',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      '**Dokładnie 1 {one:liczinny} {one:licz}**: policz wszystkich w [[area|obszarze]] oprócz tego, kto mówi. Wlicz też {V:acc}.',
  '{B} and {C} share an area':
      '{B} i {C} razem',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
      '{B} jest w kolumnie 3, a {C} w kolumnie 1, w jednym [[area|obszarze]], w różnych rzędach, a rząd 3 należy do {D:gen}. Pasuje tylko bar, na tych dwóch polach.',
  'Column 3 of the Bar.':
      'Kolumna 3 w barze.',
  "Column 1 of the Bar, not in {B}'s row.":
      'Kolumna 1 w barze, ale nie w rzędzie {B:gen}.',
  "{D}'s one other":
      'Kto był z {D:ins}',
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      '{B} {B:byl} {B:sam} z {C:ins}, a {A} {A:byl} {A:sam}. Czyli z {D:ins} {V:byl} {V}, w rzędzie 4 albo 5.',
  'Where {D} was':
      'Gdzie {D:byl} {D}',
  // "samego" was said of a woman too (Gemini review + agent, 2026-12-06).
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      '{D} {D:byl} w rzędzie 3. Restauracja nie ma wolnego pola w rzędach 4 i 5, a jedyne takie pole holu jest w kolumnie {D:samego} {D:gen}. Taras ma takie pole.',
  'Tap the square on the Terrace.':
      'Dotknij pola na tarasie.',
  'More in one area':
      'Więcej w jednym obszarze',
  // ChatGPT + Gemini (second opinion), 2026-12-06: not the dangling "Licząc".
  // Owner, 2026-12-08 (the en-US book review): the statement in two
  // sentences, as the cards say it now.
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
      'Policz {ones} i {V:acc}. W ogrodzie było ich łącznie **więcej** niż w holu, więc ktoś był w ogrodzie. {TheV} {V:byl} z {D:ins}, a wszyscy inni są już na swoich miejscach. W ogrodzie {A:byl} więc {A}.',
  'In the Garden, columns 1, 3 and 4 are taken.':
      'W ogrodzie kolumny 1, 3 i 4 są zajęte.',
  'Row 4 and column 5 are left.':
      'Zostały rząd 4 i kolumna 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} jest w tym samym [[area|obszarze]] co dokładnie {one:jeden} {one}. Dlatego {V:gen} nigdy nie ma w obszarze, w którym ktoś był sam albo sam z kimś innym.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Kapelusze, okulary, liczenie',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Kapelusze, okulary, {ones:men}, {ones:women}, wypowiedzi o wszystkich',
  'Hats and glasses':
      'Kapelusze i okulary',
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      'Niektóre {ones} noszą kapelusz albo okulary. Widać to na ich portrecie i na karcie. Ma to znaczenie tylko wtedy, gdy mówi o tym wypowiedź.',
  'Statements about everyone':
      'Wypowiedzi o wszystkich',
  // Gemini + ChatGPT (second opinion), 2026-12-06 (the words: ChatGPT).
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
      'Te wypowiedzi nie należą do nikogo. Są zawsze prawdziwe. Mówią o wszystkich w tej sprawie naraz, a nie o jednym z nich.',
  'Everyone with glasses':
      'Każdy w okularach',
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Tylko {B} nosi okulary, więc {B} {B:byl} na stołku. {B} {B:byl} w barze, a w barze jest jeden stołek.',
  'Tap the stool in the Bar.':
      'Dotknij stołka w barze.',
  'Everyone with a hat':
      'Każdy w kapeluszu',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A} i {D} noszą kapelusze, więc {A} jest na krawędzi i {D} też. {A} {A:byl} do tego w rogu, a kolumna 5 należy do {B:gen}. Zostają dwa rogi.',
  '{D} was in row 5, so the bottom corner is out.':
      '{D} {D:byl} w rzędzie 5, więc dolny róg odpada.',
  'Two on a stool':
      'Dwa zajęte stołki',
  // ChatGPT + Gemini (second opinion), 2026-12-06 (the words: Gemini): not "licząc".
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      'Zajęte były dokładnie **2** stołki, jeśli doliczyć {V:acc}. {B} jest na jednym. Stołek w holu jest w rzędzie {B:gen}, więc na stołku w ogrodzie ktoś był albo {V:byl} tam {V}.',
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      'Stołek w ogrodzie jest w kolumnie 3, a kolumna 3 należy do {C:gen}.',
  'Exactly 1 other {man}':
      'Dokładnie 1 inny {one:man}',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      'Gdy w wypowiedzi liczą się tylko {ones:men} albo tylko {ones:women}, {V} nigdy się nie liczy. {B} jest w barze, więc {one:man} z {C:ins} w ogrodzie to {D}.',
  "Row 5 of the Garden, and column 1 is {A}'s.":
      'Rząd 5 w ogrodzie, a kolumna 1 należy do {A:gen}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Dwie plansze',
  // Within 60 letters (ChatGPT review + agent, 2026-12-06).
  'Two grids, the same grid, the same position on another grid':
      'Dwie plansze, ta sama plansza, to samo miejsce na innej',
  'Two grids':
      'Dwie plansze',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Ta sprawa ma [[twogrids|dwie plansze]]. Zasada „najwyżej {one:jeden} {one} w rzędzie i w kolumnie” działa **na każdej planszy osobno**. Rząd na parterze nie ma nic wspólnego z rzędem na piętrze.',
  'Its own numbers':
      'Własne numery',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Każda [[grid|plansza]] ma własne rzędy i kolumny, numerowane od 1, więc wypowiedź mówi, o którą planszę chodzi. Każdy może być na dowolnej z nich.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} {A:byl} w kuchni, w rogu [[grid|planszy]]. Kuchnia ma jeden taki róg.',
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} {B:byl} na kanapie dwuosobowej, w kolumnie 3 na parterze: w rzędzie 1 albo 2. Rząd 1 należy tam do {A:gen}.',
  'Same position':
      'To samo miejsce',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**To samo miejsce**, ale na [[twogrids|innej planszy]]: ten sam numer rzędu i ten sam numer kolumny. {B} jest na polu {sq:1:C2}, więc {D} jest na polu {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Dotknij pola {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C} {C:byl} na [[twogrids|tej samej planszy]] co {A}, w rzędzie 3. Kolumny 1 i 3 na parterze są zajęte.',
  'Place {E}':
      'Postaw {E:acc}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      '{E} {E:byl} na piętrze, w kolumnie 2 tej [[grid|planszy]]. Rząd 2 należy do {D:gen}, a pole w rzędzie 3 blokuje roślina doniczkowa.',
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      'Parter jest pełny: trzy rzędy, trzy {ones}. Na piętrze zostały rząd 3 i kolumna 1.',
  'Another area':
      'Inny obszar',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      'Piętro ma dwa [[area|obszary]]. {D} {D:byl} w sypialni, więc tylko {E} {E:byl} z {V:ins} w holu.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Widok i kroki',
  'Seeing an object, steps apart, an object on two sides':
      'Widzenie obiektu, odległość w krokach, obiekt z dwóch stron',
  '{D} was on a garden bench. There is one.':
      '{D} {D:byl} na ławce ogrodowej. Ławka ogrodowa jest jedna.',
  'On exactly 2 sides':
      'Z dokładnie 2 stron',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C} {C:mial} kosz **z dokładnie 2 stron**: na dwóch z czterech pól nad tym polem, pod nim, z lewej i z prawej jest kosz, w [[samearea|tym samym obszarze]]. Tylko jedno pole ma kosz nad sobą i kosz pod sobą.',
  'Tap {sq:E2}.':
      'Dotknij pola {sq:E2}.',
  'Seeing':
      'Widok',
  // ChatGPT + Gemini (second opinion), 2026-12-06: one way is enough, not every way.
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
      '**Widzieć** fontannę znaczy: spojrzeć prosto w górę, w dół, w lewo albo w prawo i jako pierwszy obiekt zobaczyć fontannę. Tak jest z tych dwóch pól.',
  'What stops the view':
      'Co zasłania widok',
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      'Ściana zasłania widok, chyba że właśnie tam ma okno albo otwarte drzwi. Każdy obiekt też go zasłania: z tych dwóch pól fontannę zasłania ściana albo kosz. {Ones} nie zasłaniają widoku.',
  'Where {A} was':
      'Gdzie {A:byl} {A}',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B} {B:byl} w kolumnie **na lewo** od {A:gen}. Na lewo od kolumny 1 nic nie ma, więc {A} jest w kolumnie 3.',
  'Tap {sq:B3}.':
      'Dotknij pola {sq:B3}.',
  'Steps':
      'Kroki',
  // ChatGPT + Gemini (second opinion), 2026-12-06 (the words: Gemini): not "między polami", one too few.
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      '**3 kroki**: policz, o ile rzędów i o ile kolumn trzeba się przesunąć, i dodaj te liczby — razem dają 3. Z pól, które zostały dla {B:gen} na lewo od {A:gen}, tylko jedno jest dokładnie 3 kroki od {A:gen}.',
  'Row 5 and column 1 are left.':
      'Zostały rząd 5 i kolumna 1.',
  'Steps are never diagonal':
      'Kroki nigdy nie idą na ukos',
  // No comma before a single "i" (ChatGPT + Gemini review, 2026-12-06).
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      'Jedno pole w górę i jedno w prawo to 2 kroki, nie 1. Policz, o ile rzędów i o ile kolumn trzeba się przesunąć, i dodaj te dwie liczby.',
  // ---- lesson-12 ----
  'No Touching':
      'Bez sąsiadów',
  'A case with its own rule: nobody next to anybody':
      'Sprawa z własną zasadą: nikt z nikim nie sąsiaduje',
  'A rule for this case':
      'Zasada tej sprawy',
  // Owner, 2026-12-08 (the en-US book review): the rule names the find.
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
      'Sprawa może mieć własną zasadę, pokazaną nad wypowiedziami. Tutaj żadne {one:dwa} {ones} nie sąsiadowały ze sobą, **nawet na ukos**, a {V} nie {V:sasiadowal} z nikim.',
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
  'The bottom corner touches {D} diagonally, so {A} takes the top one.':
      'Pole w dolnym rogu styka się z polem {D:gen} na ukos, więc {A} zajmuje pole w górnym rogu.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B} {B:byl} w parku. Trzy pola parku stykają się z polem {A:gen}, a jeszcze jedno jest w rzędzie {A:gen}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C} {C:byl} na drodze. Rzędy 1 i 2 są zajęte. W rzędzie 3 kolumna 3 należy do {B:gen}, a pole w kolumnie 4 styka się z polem {B:gen}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Zostały rząd 5 i kolumna 4, a to pole nie styka się z niczyim polem.',
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      'Jedna fałszywa wypowiedź',
  'A case with its own rule: one statement is false':
      'Sprawa z własną zasadą: jedna wypowiedź jest fałszywa',
  'One false statement':
      'Jedna fałszywa wypowiedź',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'Zasada tej sprawy: dokładnie **jedna** wypowiedź jest fałszywa. Wszystkie pozostałe są prawdziwe.',
  'Two that cannot both be true':
      'Dwie sprzeczne wypowiedzi',
  // ChatGPT + Gemini (second opinion), 2026-12-06 (the words: Gemini): two statements, not one.
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
      '{A} ma dwie wypowiedzi: „w rzędzie 1” i „na stołku”. W rzędzie 1 nie ma stołka. Jedna z tych dwóch wypowiedzi to kłamstwo.',
  'So the others are true':
      'Czyli pozostałe są prawdziwe',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Kłamstwo jest tylko jedno i jest nim jedna z wypowiedzi {A:gen}. Wszystko, co mówią {B} i {C}, jest prawdą.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'W holu, w rogu [[grid|planszy]].',
  'Beside a flower bush, in row 2.':
      'Obok krzewu z kwiatami, w rzędzie 2.',
  'Which one is the lie?':
      'Które to kłamstwo?',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      'Stołki: jeden jest w rzędzie {C:gen}, a drugi w rzędzie {B:gen}. {A} nie {A:byl} na żadnym z nich. Czyli kłamstwem jest wypowiedź o stołku.',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.":
      'Czyli wypowiedź {A:gen} o rzędzie 1 jest prawdziwa. Kolumny 1 i 3 są zajęte, a pole w kolumnie 4 blokuje krzew z kwiatami.',
  'Row 3 and column 4 are left.':
      'Zostały rząd 3 i kolumna 4.',
  'When you are stuck':
      'Kiedy nie wiesz, co dalej',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Zacznij od tego, kto ma najmniej możliwych pól. Przeczytaj jeszcze raz każde słowo. Popatrz wzdłuż rzędów i kolumn. Albo poproś o podpowiedź.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  // Gemini review + agent, 2026-12-06: "Dwie" and "postacie" were the Christmas words only
  // (the title has no placeholders); the subtitle within 60 letters
  // (ChatGPT + Gemini review, 2026-12-06).
  'Two in Two Columns':
      'Dwa pionki w dwóch kolumnach',
  'Two who fill two columns, and a row only one can reach':
      '{one:Dwa} {ones} w dwóch kolumnach i rząd tylko dla {one:jednego}',
  'Stools and round rugs':
      'Stołki i okrągłe dywany',
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A} {A:byl} na stołku, a {B} na okrągłym dywanie. Wszystkie trzy stołki i oba okrągłe dywany są w kolumnach 1 i 2.',
  'Two {ones}, two columns':
      '{one:Dwa} {ones}, dwie kolumny',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Bez względu na to, które pola zajmą {A} i {B}, jedno z nich będzie w kolumnie 1, a drugie w kolumnie 2. Nikt inny nie może być w tych dwóch kolumnach.',
  // Gemini review + agent, 2026-12-06: "jedna z nich" was wrong of two cats.
  'Only one can reach row 4':
      'Rząd 4: tylko jedno z nich',
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
      'Każdy rząd musi być zajęty. W rzędzie 4 roślina doniczkowa i dwa krzewy z kwiatami zostawiają dwa pola, oba w kolumnach 1 i 2. Czyli to {A} albo {B}, a {B} nie ma tam okrągłego dywanu. To {A}.',
  'The stool in row 4.':
      'Stołek w rzędzie 4.',
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      'Kolumna 2 należy teraz do {A:gen}. {B} zajmuje okrągły dywan w kolumnie 1.',
  'One free square':
      'Jedno wolne pole',
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      'Rząd 2 też musi być zajęty. Kolumny 1 i 2 są już zajęte, a kominek i roślina doniczkowa blokują po jednym polu. Zostaje tylko jedno wolne pole. Jest tam ktoś albo {V}, nawet jeśli jeszcze nie wiesz, kto lub co. Czyli w kolumnie 5 nie może być nikogo innego.',
  'Beside a flower bush':
      'Obok krzewu z kwiatami',
  "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      '{D} {D:byl} obok krzewu z kwiatami. W ogrodzie cztery pola są obok krzewu z kwiatami. Rząd 3 należy do {B:gen}, a kolumna 5 odpada.',
  'One of the four is left.':
      'Zostało jedno z czterech.',
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the fireplace, and {C} was not beside a fireplace.':
      '{C} i {V} zajmą wolne pole w rzędzie 2 i pole rzędu 1 w kolumnie 3. To drugie jest obok kominka, a {C} nie {C:byl} obok kominka.',
  'Row 1 and column 3 are left.':
      'Zostały rząd 1 i kolumna 3.',
  'Rows and columns that are full':
      'Pełne rzędy i kolumny',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Jeśli {one:dwa} {ones} mogą być tylko w tych samych dwóch kolumnach, zajmują je razem, po jednej kolumnie. Tak samo {one:dwa} w dwóch rzędach albo trzy w trzech. Nikt inny nie może tam być.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      'Skrzyżowania',
  'Crossing squares: where nobody else can be':
      'Pola na skrzyżowaniu: tam nie może być nikt inny',
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C} {C:byl} na okrągłym dywanie. Okrągły dywan jest w sypialni, więc {C} {C:byl} w sypialni.',
  'Two stools':
      'Dwa stołki',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A} {A:byl} na stołku. Oba stołki są w różnych rzędach i w różnych kolumnach.',
  'Crossing squares':
      'Pola na skrzyżowaniu',
  // ChatGPT + Gemini (second opinion), 2026-12-06: the two clashes spelled out.
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      'Wyobraź sobie, że stołki stoją w dwóch rogach prostokąta. Każdy z dwóch pozostałych rogów jest w tym samym rzędzie co jeden stołek i w tej samej kolumnie co drugi. Nieważne, na którym stołku {A:byl} {A}: nikt inny nie może być w tych dwóch rogach.',
  '{B} was on a two-seat sofa':
      '{B} {B:byl} na kanapie dwuosobowej',
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      'Jedna kanapa dwuosobowa leży w rzędzie 1, druga w kolumnie 5. Kolumna {C:gen} wyklucza jedno pole pierwszej, więc dla {B:gen} zostają trzy pola.',
  'One square lines up with all':
      'Pole w linii ze wszystkimi',
  // ChatGPT + Gemini (second opinion), 2026-12-06: not "w jednej linii", which can read as a diagonal.
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      'Prawy górny róg leży w rzędzie 1 i w kolumnie 5. Z każdym z trzech pól, które zostały dla {B:gen}, ma wspólny rząd albo wspólną kolumnę. Gdziekolwiek jest {B}, nikt inny nie może być w tym rogu.',
  '{D} was in a corner':
      '{D} {D:byl} w rogu',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      '{D} {D:byl} w rogu. Jeden róg zajmuje roślina doniczkowa, a dwa znalezione pola na skrzyżowaniu też są rogami.',
  'Tap the corner that is left.':
      'Dotknij rogu, który został.',
  "The stool in row 5 is in {D}'s row.":
      'Stołek w rzędzie 5 jest w rzędzie {D:gen}.',
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      'Kolumna 5 należy do {D:gen}, więc {B} jest na kanapie dwuosobowej w rzędzie 1, na polu, które zostało.',
  'Squares nobody else can take':
      'Pola wykluczone dla innych',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Kiedy każde pole, które komuś zostało, leży w jednym rzędzie albo w jednej kolumnie z tym samym polem, nikt inny nie może na nim stać. Podpowiedź też podświetla takie pola.',
};
