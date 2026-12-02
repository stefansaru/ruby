/// Romanian: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a
/// line that reads differently in one lesson gets a second
/// entry keyed `lesson-03|the line`. A test fails when a
/// line is missing here or is no longer a line of the
/// lessons.
///
/// The forms of the placeholders (`{A:gen}`, `{B:lpe}`, `{one:o}`) are
/// explained at `RoUi.lessonWord` (ro_ui.dart).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> roLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      'Primul caz',
  'The goal, the grid, the cards, and placing everyone':
      'Scopul, grila, cartonașele și cum îi pui pe toți la locul lor',
  'The scene':
      'Locul întâmplării',
  "This is where it happened. Thick walls split the squares into [[area|areas]]. Each area's name hangs on a tab.":
      'Aici s-a întâmplat totul. Pereții groși împart căsuțele în [[area|zone]]. Numele fiecărei zone este scris pe o etichetă.',
  'The cards':
      'Cartonașele',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} stood.':
      'Oricine a fost aici are un cartonaș. Ce scrie pe cartonaș este adevărat și îți spune unde a stat {one:acea}.',
  'Your goal':
      'Scopul tău',
  "Find everyone's square. Exactly one of them shared an [[area|area]] with {V}: that is {culprit}.":
      'Găsește căsuța fiecăruia. Exact {one:o} a fost în aceeași [[area|zonă]] cu {V}: este {culprit:cine}.',
  '{A} was on a chair':
      '{A} era pe un scaun',
  '**On** an object means standing on the square that holds it. This scene has one chair, in the Kitchen.':
      '**Pe** un obiect înseamnă pe căsuța pe care se află obiectul. Aici este un singur scaun, în bucătărie.',
  'Place {A}':
      'Pune{A:lpe}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the chair.":
      'Cartonașul {A:gen} are chenarul gros: următoarea căsuță pe care o atingi va fi a {A:gen}. Atinge scaunul.',
  'One in each row and column':
      'Câte unul pe fiecare rând și coloană',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Doi nu pot fi niciodată pe același rând sau pe aceeași coloană. Nimeni altcineva nu poate fi pe rândul sau pe coloana {A:gen}, așa că jocul taie acele căsuțe.',
  'Squares have names':
      'Căsuțele au nume',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Coloanele și rândurile au numere: coloanele de la stânga, rândurile de sus. {A} este pe **{sq:B2}**.',
  'Beside the tree':
      'Lângă copac',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the tree.':
      '**Lângă** înseamnă chiar deasupra, dedesubt, la stânga sau la dreapta, în [[samearea|aceeași zonă]]. Trei căsuțe sunt lângă copac.',
  'Place {B}':
      'Pune{B:lpe}',
  '{B} was beside a tree and in **row 1**. Only one of the three squares is in row 1.':
      '{B} era lângă un copac și pe **rândul 1**. Doar una dintre cele trei căsuțe este pe rândul 1.',
  'Place {C}':
      'Pune{C:lpe}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C} era în hol, pe coloana 3. Holul are o singură căsuță pe coloana 3.',
  'The silent one':
      'Cine tace',
  '{TheV} has no statement. Place everyone else first: {V} takes the square that is left.':
      '{TheV} nu are nicio afirmație. Pune mai întâi {ones:celelalte}: {V} ia căsuța care rămâne.',
  'The last square':
      'Ultima căsuță',
  'One row and one column are still free. They meet on one square.':
      'Un rând și o coloană sunt încă libere. Ele se întâlnesc pe o singură căsuță.',
  // ---- lesson-02 ----
  'The Controls':
      'Comenzile',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Alegi, ridici, bife și X-uri, indicii, de la capăt',
  'The buttons':
      'Butoanele',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'În această lecție faci intenționat o greșeală, o îndrepți, ceri un indiciu și o iei de la capăt.',
  'The selected card':
      'Cartonașul ales',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'Cartonașul cu chenar gros este cel **ales**: următoarea căsuță pe care o atingi este pentru cel de pe cartonaș.',
  'Choose someone else':
      'Alege pe altcineva',
  "You can place them in any order. Tap {C}'s card to select it.":
      'Poți începe cu oricine. Atinge cartonașul {C:gen} ca să îl alegi.',
  'And back':
      'Și înapoi',
  "Tap {A}'s card.":
      'Atinge cartonașul {A:gen}.',
  '{A} was on a towel':
      '{A} era pe un prosop',
  'There is one towel. Tap its square.':
      'Este un singur prosop. Atinge căsuța lui.',
  'The tick':
      'Bifa',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      '{A} se face verde: căsuța bună. Bifa verde arată că afirmația se potrivește. Apoi jocul alege {one:urm}.',
  'A mistake, on purpose':
      'O greșeală, intenționat',
  '{B} was in the Sea, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} era în mare, pe rândul 3. Pune{B:lpe} totuși pe rândul 1: atinge căsuța luminată.',
  'The red cross':
      'X-ul roșu',
  '{B} turns red: the wrong square. It is in the Sea, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B} se înroșește: căsuța greșită. Este în mare, deci acea afirmație are o bifă. Nu este pe rândul 3, deci cealaltă are un X roșu.',
  'Take it back':
      'Ia înapoi',
  'Tap {B} on the [[grid|grid]] to lift {B} off again.':
      'Atinge{B:lpe} pe [[grid|grilă]] ca să {B:il} ridici de acolo.',
  'The right square':
      'Căsuța bună',
  'The Sea has one square in row 3. Tap it.':
      'Marea are o singură căsuță pe rândul 3. Atinge-o.',
  'Stuck?':
      'Te-ai blocat?',
  'Tap the lamp for hints.':
      'Atinge becul pentru indicii.',
  'The marks':
      'Semnele',
  'A mark is a square left for {C}. The bar says why; the lamp goes on.':
      'Un semn e o căsuță rămasă pentru {C}. Bara spune de ce; becul continuă.',
  'One green mark is left. Tap it.':
      'A rămas un singur semn verde. Atinge-l.',
  'One more statement':
      'Încă o afirmație',
  'The **+** on a card gives another true statement. No case needs them; they are there when you want a nudge. Tap it.':
      'Semnul **+** de pe un cartonaș îți dă încă o afirmație adevărată. Niciun caz nu are nevoie de ele; sunt acolo când vrei un mic ajutor. Atinge-l.',
  'Start again':
      'De la capăt',
  'The round arrow clears the board. Tap it.':
      'Săgeata rotundă golește grila. Atinge-o.',
  'Your turn':
      'Acum tu',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Rezolvă acest caz fără ajutor. {TheV} vine la urmă, pe căsuța care rămâne.',
  // ---- lesson-03 ----
  'On and Beside':
      'Pe și lângă',
  'Objects you can be on, objects that block, and what beside means':
      'Obiecte pe care poți sta, obiecte care blochează și ce înseamnă „lângă”',
  'Two kinds of objects':
      'Două feluri de obiecte',
  'Some objects can hold a {one}: a bed, a rug, a chair. Others block their square: a table, a shelf. Nobody stands there.':
      'Pe unele obiecte poate sta {one:o}: un pat, un covor, un scaun. Altele își blochează căsuța: o masă, un raft. Acolo nu stă nimeni.',
  'A wide object':
      'Un obiect lat',
  'The bed covers two squares. Someone **on** the bed stands on one of them.':
      'Patul acoperă două căsuțe. Cine este **pe** pat stă pe una dintre ele.',
  '{A} was on the bed':
      '{A} era pe pat',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      'Deci {A} este pe una dintre cele două căsuțe ale patului. Oricum ar fi, {A} este pe rândul 1 și nimeni altcineva nu mai poate fi acolo. Deocamdată mergi mai departe.',
  '{C} was on the rug':
      '{C} era pe covor',
  'There is one rug. Tap it.':
      'Este un singur covor. Atinge-l.',
  'Beside the table':
      'Lângă masă',
  '{B} was **beside** a table: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} era **lângă** o masă: chiar la stânga, la dreapta, deasupra sau dedesubtul ei, în [[samearea|aceeași zonă]]. În bucătărie sunt două astfel de căsuțe.',
  'Not through a wall':
      'Nu prin perete',
  'These two squares touch the table too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Și aceste două căsuțe ating masa, dar sunt în alte [[area|zone]]. Între ele și masă este un perete: nu sunt lângă.',
  'Not at a corner':
      'Nu la colț',
  'These two touch the table only at a corner. Diagonals never count.':
      'Acestea două ating masa doar într-un colț. Diagonalele nu contează niciodată.',
  '{C} already has row 3, so the square in row 3 is out.':
      '{C} are deja rândul 3, deci căsuța de pe rândul 3 nu mai e bună.',
  'Now {A}':
      'Acum {A}',
  '{B} has column 2, so the right half of the bed is out.':
      '{B} are coloana 2, deci jumătatea din dreapta a patului nu mai e bună.',
  'One row and one column are left.':
      'Au rămas un rând și o coloană.',
  // ---- lesson-04 ----
  'Rows and Columns':
      'Rânduri și coloane',
  'Empty columns, a row that must hold someone, and clashes':
      'Coloane goale, un rând pe care trebuie să fie cineva și ciocniri',
  'More columns than rows':
      'Mai multe coloane decât rânduri',
  'Four rows, five columns, four {ones}. Every row holds exactly one of them and one column stays empty. The game says so above the statements.':
      'Patru rânduri, cinci coloane, patru {ones}. Pe fiecare rând este exact {one:o}, iar o coloană rămâne goală. Jocul spune asta deasupra afirmațiilor.',
  '{A} was beside a barrel':
      '{A} era lângă un butoi',
  'The square to its left is across a wall, so only the square above the barrel is beside it.':
      'Căsuța din stânga butoiului este după un perete, deci doar căsuța de deasupra lui este lângă el.',
  'Tap {sq:E3}.':
      'Atinge căsuța de pe {sq:E3}.',
  'A row with one free square':
      'Un rând cu o singură căsuță liberă',
  'Trees block row 1 except for one square. Every row holds someone, so someone is on that square, whoever it is.':
      'Copacii blochează rândul 1, în afară de o căsuță. Pe fiecare rând este cineva, deci pe acea căsuță stă cineva, oricine ar fi.',
  'Who is it?':
      'Cine este?',
  'Whoever is in row 1 is the one {one} of column 3. {C} was in column 3. So it is {C}.':
      'Cine este pe rândul 1 este și {one:singura} de pe coloana 3. {C} era pe coloana 3. Deci este {C}.',
  'Tap {sq:C1}.':
      'Atinge căsuța de pe {sq:C1}.',
  'A clash, on purpose':
      'O ciocnire, intenționat',
  '{B} was beside a crate: left of it, above it or right of it. Try the square above it.':
      '{B} era lângă o ladă: la stânga, deasupra sau la dreapta ei. Încearcă căsuța de deasupra ei.',
  'Two in one row':
      'Doi pe același rând',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      '{B} și {A} sunt acum pe același rând, rândul 3. Așa ceva nu se poate: {B} se înroșește, căsuța este greșită.',
  'Tap {B} to lift {B} off.':
      'Atinge{B:lpe} ca să {B:il} ridici.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the crate.":
      'Rândul 3 este al {A:gen}, iar coloana 3 este a {C:gen}. Rămâne căsuța din stânga lăzii.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'A rămas rândul 2. Coloanele 1, 3 și 5 sunt ocupate, iar pe coloana 4 stă o vacă.',
  'A tip for later':
      'Un sfat pentru mai târziu',
  'When stuck, look along rows and columns. One with a single free square must hold someone, even before you know who.':
      'Când te blochezi, uită-te de-a lungul rândurilor și al coloanelor. Dacă unul are o singură căsuță liberă, acolo sigur stă cineva, chiar dacă nu știi încă cine.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Margini și colțuri',
  'Corners, edges, doors and windows, and a grid with a piece missing':
      'Colțuri, margini, uși și ferestre și o grilă din care lipsește o bucată',
  'A piece is missing':
      'Lipsește o bucată',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'Această [[grid|grilă]] nu are căsuță în dreapta sus. O căsuță care lipsește nu există deloc: nimeni nu stă pe ea.',
  'In front of a window':
      'În fața unei ferestre',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**În fața** unei ferestre: fereastra este pe una dintre laturile căsuței. Singura fereastră este pe latura din dreapta a căsuței luminate.',
  '{C} was in front of a window.':
      '{C} era în fața unei ferestre.',
  'In front of a door':
      'În fața unei uși',
  'A door sits on the wall between two squares. Both are in front of it.':
      'O ușă stă pe peretele dintre două căsuțe. Amândouă sunt în fața ei.',
  '{B} was in front of a door, and in the Hall.':
      '{B} era în fața unei uși și în hol.',
  'Corners of the grid':
      'Colțurile grilei',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Un **colț** are conturul [[grid|grilei]] deasupra sau dedesubt și, de asemenea, la stânga sau la dreapta. Căsuța care lipsește mai face două colțuri, de o parte și de alta a ei.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A} era într-un colț. Coloanele 1 și 5 sunt ocupate. A rămas un singur colț.',
  'The edge':
      'Marginea',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Pe **margine** înseamnă că cel puțin o latură a căsuței este pe conturul [[grid|grilei]].',
  'Corners of an area':
      'Colțurile unei zone',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Un colț al unei [[area|zone]] are un perete deasupra sau dedesubt și un perete la stânga sau la dreapta. Un perete este conturul grilei sau granița dintre două zone.',
  'Place {D}':
      'Pune{D:lpe}',
  '{D} was in a corner of the Garden, on the edge. That makes three squares, and two of them are in column 5, which is taken.':
      '{D} era într-un colț al grădinii, pe margine. Sunt trei astfel de căsuțe, iar două dintre ele sunt pe coloana 5, care este ocupată.',
  'Row 3 and column 2 are left.':
      'Au rămas rândul 3 și coloana 2.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Sus, jos, stânga, dreapta',
  'Above, below, left and right of someone, exact distances, diagonals':
      'Mai sus, mai jos, mai la stânga și mai la dreapta decât cineva, distanțe exacte, diagonale',
  'Comparing two':
      'Unul față de altul',
  'These statements say where one {one} stood compared with another. Each word has one meaning.':
      'Aceste afirmații spun unde a stat {one:o} față de {one:alta}. Fiecare cuvânt are un singur înțeles.',
  'In a row above':
      'Pe un rând mai sus',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B} era **pe un rând mai sus** decât {D}: pe oricare rând aflat mai sus, pe orice coloană. Nu înseamnă chiar deasupra.',
  'Exactly 2 columns':
      'Exact 2 coloane',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      '**Cu exact 2 coloane mai la stânga** decât {A}: coloana este stabilită, rândul este liber.',
  'Same diagonal':
      'Aceeași diagonală',
  'On the **same diagonal**: as many rows apart as columns apart.':
      'Pe **aceeași diagonală**: la tot atâtea rânduri distanță câte coloane.',
  'Start with {C}':
      'Începe cu {C}',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C} era într-un colț. {A} era cu un rând mai jos decât {C} și mai la stânga decât {C}. Deci {C} nu este pe ultimul rând și nici pe coloana 1.',
  'One corner is left.':
      'A rămas un singur colț.',
  "{A}'s row":
      'Rândul {A:gen}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Cu exact un rând mai jos decât {C}: {A} este pe rândul 2.',
  "{B}'s row":
      'Rândul {B:gen}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      '{B} este cu 2 coloane mai la stânga decât {A} și pe aceeași diagonală, deci și la 2 rânduri distanță. Cu 2 rânduri mai sus decât rândul 2 nu există niciun rând. {B} este pe rândul 4.',
  "{D}'s row":
      'Rândul {D:gen}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D} era mai jos decât {A}, iar {B} era mai sus decât {D}. Doar rândul 5 este mai jos decât rândul 4.',
  "{A}'s column":
      'Coloana {A:gen}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B} este cu 2 coloane mai la stânga, {D} este mai la dreapta, iar coloana 5 este a {C:gen}. Rămân coloanele 3 și 4 de pe rândul 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'De pe coloana 4, {D} ar avea nevoie de coloana 5, care este ocupată.',
  'Two columns left of {A}, in row 4.':
      'Cu două coloane mai la stânga decât {A}, pe rândul 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'Mai la dreapta decât {A}, pe rândul 5: coloana 4 sau 5, iar coloana 5 este ocupată.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'Nu, sau, doar',
  'Not, either-or, the only one, and an object in the same row':
      '„Nu”, „sau”, „doar” și un obiect pe același rând',
  'The only one':
      'Doar',
  '{B} was the **only** {one} on a chair. That is true of {B} and false of everybody else, {V} included.':
      '**Doar** {B} era pe un scaun. Este adevărat despre {B} și fals despre oricine altcineva: nici {V} nu era pe un scaun.',
  '{B} was **not** in the Garden. That rules out the chair in the Garden.':
      '{B} **nu** era în grădină. Așa că scaunul din grădină nu mai e bun.',
  'In the same row':
      'Pe același rând',
  '{C} had a table **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only table is in row 1.':
      '{C} avea o masă **pe rândul său**: undeva pe același rând, la orice distanță. Pereții nu contează. Singura masă este pe rândul 1.',
  '{C} was **not** in the Living Room, and the table itself blocks its square.':
      '{C} **nu** era în living, iar masa își blochează căsuța.',
  'One of two areas':
      'Una din două zone',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      '{A} era în bucătărie **sau** în grădină. Afirmația nu spune în care. Celelalte afirmații hotărăsc.',
  'The Kitchen?':
      'Bucătăria?',
  "One of these is in {C}'s column. The other is beside the table, and {A} was **not** beside a table.":
      'Una dintre acestea este pe coloana {C:gen}. Cealaltă este lângă masă, iar {A} **nu** era lângă nicio masă.',
  'So the Garden':
      'Deci grădina',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The chair is out too: only {B} was on a chair.":
      'Coloana 1 este a {C:gen}. Rândul 3 și coloana 4 sunt ale {B:gen}. Nici scaunul nu e bun: doar {B} era pe un scaun.',
  'One square of the Garden is left.':
      'A rămas o singură căsuță din grădină.',
  'Row 2 and column 2 are left.':
      'Au rămas rândul 2 și coloana 2.',
  // ---- lesson-08 ----
  'Company':
      'Cine cu cine',
  'Alone, alone with, exactly one other, and how the silent one counts':
      'Singur, singur cu cineva, cine mai era în zonă și cum se numără cel care tace',
  'These statements count who shared an [[area|area]]. Everyone counts, {V} too.':
      'Aceste afirmații numără cine a fost în aceeași [[area|zonă]]. Se numără toată lumea, și {V}.',
  'Alone':
      'Singur',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Singur** sau **singură**: nimeni altcineva nu era în acea [[area|zonă]], nici măcar {V}.',
  'Alone with':
      'Singur cu',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**Singur cu** {C} sau **singură cu** {C}: în [[area|zonă]] erau exact ei doi.',
  'Exactly 1 other':
      'Mai era exact 1',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking.':
      '**Mai era exact 1**: numără pe toată lumea din [[area|zonă]], în afară de cel care vorbește.',
  '{D} gives a row and a column. They meet on one square.':
      '{D} dă un rând și o coloană. Ele se întâlnesc pe o singură căsuță.',
  '{B} and {C} share an area':
      '{B} și {C} sunt în aceeași zonă',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Pool fits, on these two squares.":
      '{B} este pe coloana 3 și {C} pe coloana 1, în aceeași [[area|zonă]], pe rânduri diferite, iar rândul 3 este al {D:gen}. Se potrivește doar piscina, cu aceste două căsuțe.',
  'Column 3 of the Pool.':
      'Coloana 3 din piscină.',
  "Column 1 of the Pool, not in {B}'s row.":
      'Coloana 1 din piscină, dar nu pe rândul {B:gen}.',
  '{A} was alone, in row 5':
      '{A} era {A:singur}, pe rândul 5',
  'Columns 1, 3 and 4 are taken. Column 5 is in the Terrace there, where {D} is: not alone. That leaves column 2.':
      'Coloanele 1, 3 și 4 sunt ocupate. Acolo, coloana 5 este pe terasă, unde este {D}: {A} n-ar mai fi {A:singur}. Rămâne coloana 2.',
  'Tap {sq:B5}.':
      'Atinge căsuța de pe {sq:B5}.',
  'Row 4 and column 5 are left.':
      'Au rămas rândul 4 și coloana 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} este în aceeași [[area|zonă]] cu exact {one:o}. Deci {V} nu este niciodată în zona cuiva care era singur sau singur cu altcineva.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Pălării, ochelari și numărat',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Pălării și ochelari, {men} și {women}, și afirmații despre toți',
  'Hats and glasses':
      'Pălării și ochelari',
  'Some {ones} wear a hat or glasses. It shows on the token and on the card. It matters only when a statement names it.':
      '{Ones:unele} poartă pălărie sau ochelari. Se vede pe pion și pe cartonaș. Contează doar când o afirmație vorbește despre asta.',
  'Statements about everyone':
      'Afirmații despre toți',
  'The statements above the cards belong to nobody. They are true of the whole case.':
      'Afirmațiile de deasupra cartonașelor nu sunt ale nimănui. Ele sunt adevărate pentru tot cazul.',
  'Everyone with a hat':
      'Cine poartă pălărie',
  '{A} and {D} wear hats, so both were on the edge. {D} was in column 4: at its top or at its bottom.':
      '{A} și {D} poartă pălărie, deci și {A}, și {D} erau pe margine. {D} era pe coloana 4: sus de tot sau jos de tot.',
  '{B} is in column 5':
      '{B} este pe coloana 5',
  '{B} was in the Bar. Column 4 belongs to {D}, so {B} is in column 5.':
      '{B} era la bar. Coloana 4 este a {D:gen}, deci {B} este pe coloana 5.',
  '{A}':
      '{A}',
  "{A} was in a corner, and column 5 is {B}'s. That leaves the corners of column 1.":
      '{A} era într-un colț, iar coloana 5 este a {B:gen}. Rămân colțurile de pe coloana 1.',
  'Column 2':
      'Coloana 2',
  'Columns 1, 3, 4 and 5 each have their {one}. So {V} is in column 2.':
      'Coloanele 1, 3, 4 și 5 au fiecare câte {one:o}. Deci {V} este pe coloana 2.',
  'Two on a chair':
      'Doi pe câte un scaun',
  'Exactly **2** {ones} were on a chair. {A} and {D} cannot reach one. Three chairs are left, in the Lobby, the Bar and the Garden; exactly two of them were used.':
      'Exact **2** {ones} erau pe un scaun. {A} și {D} nu pot ajunge la niciunul. Rămân trei scaune, în foaier, la bar și în grădină; exact două dintre ele au fost folosite.',
  'Suppose {V} is on the Lobby chair':
      'Să zicem că {V} e pe scaunul din foaier',
  "Then one {one} shares the Lobby with {V}. Not {A}: {A}'s statement allows no other {man} with {A}, and {V} is a {man}. So it would be {C}.":
      'Atunci {one:o} este în foaier cu {V}. Nu {A}: afirmația {A:gen} nu permite niciun alt {man} cu {A}, iar {V} este {man}. Deci ar fi {C}.',
  'That cannot be':
      'Nu se poate',
  "Then {C} is in the Lobby, not on the Garden chair, and {B} cannot be on the Bar chair, in {V}'s row. One chair in use, not two. So {V} is not on that chair.":
      'Atunci {C} este în foaier, nu pe scaunul din grădină, iar {B} nu poate fi pe scaunul de la bar, care este pe rândul {V:gen}. Un singur scaun folosit, nu două. Deci {V} nu este pe acel scaun.',
  'So the other two chairs are both used.':
      'Deci celelalte două scaune sunt amândouă folosite.',
  'The chair in the Garden.':
      'Scaunul din grădină.',
  'Exactly 1 other {man}':
      'Mai era exact 1 {man}',
  '{Men} count, {V} too. {D} is never in the Garden, so the {man} with {C} is {V}. An [[area|area]] with {V} holds two, so {A} is not there.':
      'Se numără {ones:barbatii}, și {V}. {D} nu este niciodată în grădină, deci {one:barbatul} din [[area|zona]] {C:gen} este {V}. Într-o zonă cu {V} sunt doi, deci {A} nu este acolo.',
  'Not the bottom corner, which is in the Garden.':
      'Nu colțul de jos, care este în grădină.',
  "The top of column 4 is in {A}'s row.":
      'Capătul de sus al coloanei 4 este pe rândul {A:gen}.',
  'Column 2, and row 3 is the row left.':
      'Coloana 2, iar rândul 3 este cel rămas.',
  // ---- lesson-10 ----
  'Two Grids':
      'Două grile',
  'Two grids, the same grid, the same position on another grid':
      'Două grile, aceeași grilă, aceeași poziție pe altă grilă',
  'Two grids':
      'Două grile',
  'This case has [[twogrids|two grids]]. One {one} per row and column holds **inside each grid**. A row of the Cabin has nothing to do with a row of the Yard.':
      'Acest caz are [[twogrids|două grile]]. Regula cu {one:osingura} pe rând și pe coloană este valabilă **în fiecare grilă** separat. Un rând de pe grila Cabană nu are nicio legătură cu un rând de pe grila Curte.',
  'Its own numbers':
      'Numere proprii',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Fiecare [[grid|grilă]] are rândurile și coloanele ei, numărate de la 1, așa că o afirmație spune despre ce grilă este vorba. Oricine poate fi pe oricare dintre grile.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} era în bucătărie, într-un colț al [[grid|grilei]]. Bucătăria are unul singur.',
  "{B} was on the bed, in column 3 of the Cabin: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} era pe pat, pe coloana 3 de pe grila Cabană: rândul 1 sau rândul 2. Acolo, rândul 1 este al {A:gen}.',
  'Same position':
      'Aceeași poziție',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**Aceeași poziție**, pe [[twogrids|altă grilă]]: același rând și aceeași coloană. {B} este pe {sq:1:C2}, deci {D} este pe {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Atinge căsuța de pe {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 of the Cabin are taken.':
      '{C} era pe [[twogrids|aceeași grilă]] cu {A}, pe rândul 3. Coloanele 1 și 3 de pe grila Cabană sunt ocupate.',
  'Place {E}':
      'Pune{E:lpe}',
  "{E} was on the Yard [[grid|grid]], in column 2. Row 2 is {D}'s and a tree blocks row 3.":
      '{E} era pe [[grid|grila]] Curte, pe coloana 2. Rândul 2 este al {D:gen}, iar un copac blochează rândul 3.',
  'The Cabin is full: three rows, three {ones}. In the Yard, row 3 and column 1 are left.':
      'Grila Cabană este plină: trei rânduri, trei {ones}. Pe grila Curte au rămas rândul 3 și coloana 1.',
  'Another area':
      'Altă zonă',
  'The Yard has two [[area|areas]]. {D} was in the Shed, so only {E} was with {V} in the Garden.':
      'Curtea are două [[area|zone]]. {D} era în șopron, deci doar {E} era cu {V} în grădină.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Privit și pași',
  'Seeing an object, steps apart, an object on two sides, more in one area':
      'A vedea un obiect, distanța în pași, un obiect pe două laturi, mai mulți într-o zonă',
  '{D} was on a bench. There is one.':
      '{D} era pe o bancă. Este una singură.',
  'On exactly 2 sides':
      'Pe exact 2 laturi',
  '{C} had a tree on **exactly 2 sides**: two of the four squares around hold a tree, in the [[samearea|same area]]. Only one square has a tree above and a tree below.':
      '{C} avea câte un copac pe **exact 2 laturi**: pe două dintre cele patru căsuțe din jur este câte un copac, în [[samearea|aceeași zonă]]. O singură căsuță are un copac deasupra și un copac dedesubt.',
  'Tap {sq:E2}.':
      'Atinge căsuța de pe {sq:E2}.',
  'Seeing':
      'A vedea',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these four squares it is.':
      'Ca să poți **vedea** o fântână: privește drept în sus, în jos, la stânga sau la dreapta. Primul obiect întâlnit este o fântână. De pe aceste patru căsuțe, așa este.',
  'What stops the view':
      'Ce oprește privirea',
  'A wall stops the view, unless it has a door or window there. Any object stops it too. {Ones} do not.':
      'Un perete oprește privirea, dacă nu are acolo o ușă sau o fereastră. Și orice obiect o oprește. {Ones:le} nu o opresc.',
  'Where {A} was':
      'Unde era {A}',
  "The fourth, in row 2, is in {C}'s row. {B} was **above** and to the right of {A}, so {A} is not in row 1 either.":
      'A patra, de pe rândul 2, este pe rândul {C:gen}. {B} era **mai sus** și mai la dreapta decât {A}, deci {A} nu este nici pe rândul 1.',
  'Tap {sq:B3}.':
      'Atinge căsuța de pe {sq:B3}.',
  'Steps':
      'Pași',
  '**3 steps**: rows apart plus columns apart make 3. Above and to the right of {A}, that makes two squares.':
      '**3 pași**: rândurile plus coloanele dintre ei fac 3. Mai sus și mai la dreapta decât {A}, sunt două astfel de căsuțe.',
  "The one in row 2 is in {C}'s row.":
      'Cea de pe rândul 2 este pe rândul {C:gen}.',
  'Row 5 and column 1 are left.':
      'Au rămas rândul 5 și coloana 1.',
  'More in one area':
      'Mai mulți într-o zonă',
  'The statement about everyone checks out: 2 in the Park, 1 in the Square. Such a statement can also be the one that decides.':
      'Afirmația despre toți se verifică: 2 în parc, 1 în piață. O astfel de afirmație poate fi chiar cea care hotărăște.',
  // ---- lesson-12 ----
  'No Touching':
      'Fără vecini',
  'A case with its own rule: nobody next to anybody':
      'Un caz cu regula lui: nimeni nu are vecini',
  'A rule for this case':
      'O regulă pentru acest caz',
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**.':
      'Un caz poate avea o regulă a lui, arătată deasupra afirmațiilor. Aici nimeni nu era pe o căsuță vecină cu altcineva, **nici măcar pe diagonală**.',
  '{D} and {A}':
      '{D} și {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D} era cu exact 1 coloană mai la dreapta decât {A}. Deci {A} este într-un colț de pe coloana 1, nu de pe coloana 5, iar {D} este pe coloana 2. Gara are acolo o singură căsuță.',
  'Tap {sq:B4}.':
      'Atinge căsuța de pe {sq:B4}.',
  'Crossed out all round':
      'Tăiate de jur împrejur',
  'The game also crosses out every square that touches {D}, corners included.':
      'Jocul taie și toate căsuțele vecine cu {D}, inclusiv pe cele de pe diagonală.',
  'The bottom corner touches {D} at a corner.':
      'Colțul de jos este vecin cu {D} pe diagonală.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B} era în parc. Trei dintre căsuțele parcului sunt vecine cu {A} și încă una este pe rândul {A:gen}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C} era pe drum. Rândurile 1 și 2 sunt ocupate. Pe rândul 3, coloana 3 este a {B:gen}, iar coloana 4 este vecină cu {B}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Au rămas rândul 5 și coloana 4, iar acea căsuță nu este vecină cu nimeni.',
  // ---- lesson-13 ----
  'One Liar':
      'Un mincinos',
  'A case with its own rule: one statement is false':
      'Un caz cu regula lui: o afirmație este falsă',
  'One liar':
      'Un singur mincinos',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'Regula acestui caz: exact **o** afirmație este falsă. Toate celelalte sunt adevărate.',
  'Two that cannot both be true':
      'Două care nu pot fi amândouă adevărate',
  '{A} says: in row 1, and on a chair. Row 1 has no chair. One of the two is the lie.':
      '{A} spune: pe rândul 1 și pe un scaun. Pe rândul 1 nu este niciun scaun. Una dintre cele două este minciuna.',
  'So the others are true':
      'Deci celelalte sunt adevărate',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Este o singură minciună și este una dintre afirmațiile {A:gen}. Tot ce spun {B} și {C} este adevărat.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'În hol, într-un colț al [[grid|grilei]].',
  'Beside a tree, in row 2.':
      'Lângă un copac, pe rândul 2.',
  'Which one is the lie?':
      'Care este minciuna?',
  "The chairs: one is in {C}'s row and the other in {B}'s row. {A} was on neither. The chair is the lie.":
      'Scaunele: unul este pe rândul {C:gen}, iar celălalt pe rândul {B:gen}. {A} nu era pe niciunul. Scaunul este minciuna.',
  'So row 1 is true. Columns 1 and 3 are taken and a tree blocks column 4.':
      'Deci rândul 1 este adevărat. Coloanele 1 și 3 sunt ocupate, iar un copac blochează coloana 4.',
  'Row 3 and column 4 are left.':
      'Au rămas rândul 3 și coloana 4.',
  'When you are stuck':
      'Când te blochezi',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Începe cu cine are cele mai puține căsuțe posibile. Citește din nou fiecare cuvânt. Uită-te de-a lungul rândurilor și al coloanelor. Sau cere un indiciu.',
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  'Two in Two Columns':
      'Doi pe două coloane',
  'Two who fill two columns, and a row only one can reach':
      'Doi care umplu două coloane și un rând la care ajunge unul singur',
  'Chairs and rugs':
      'Scaune și covoare',
  '{A} was on a chair and {B} on a rug. There are two of each, and all four are in columns 1 and 2.':
      '{A} era pe un scaun, iar {B} pe un covor. Sunt câte două din fiecare și toate patru sunt pe coloanele 1 și 2.',
  'Two {ones}, two columns':
      'Două coloane pentru doi',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Oricare ar fi căsuțele lor, {A} și {B} umplu împreună coloanele 1 și 2, câte una fiecare. Nimeni altcineva nu poate fi pe aceste două coloane.',
  'Only one can reach row 4':
      'Doar unul ajunge la rândul 4',
  'Every row holds someone. In row 4, trees and a table leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no rug there. It is {A}.':
      'Pe fiecare rând este cineva. Pe rândul 4, copacii și o masă lasă două căsuțe, amândouă pe coloanele 1 și 2. Deci este {A} sau {B}, iar {B} nu are niciun covor acolo. Este {A}.',
  'The chair in row 4.':
      'Scaunul de pe rândul 4.',
  "Column 2 is {A}'s now. {B} takes the rug in column 1.":
      'Coloana 2 este acum a {A:gen}. {B} ia covorul de pe coloana 1.',
  'Beside a tree':
      'Lângă un copac',
  "{D} was beside a tree. Three squares of the Garden are beside one, and two of them are in {B}'s row.":
      '{D} era lângă un copac. În grădină, trei căsuțe sunt lângă un copac, iar două dintre ele sunt pe rândul {B:gen}.',
  'Tap the one in row 3.':
      'Atinge-o pe cea de pe rândul 3.',
  'One free square':
      'O singură căsuță liberă',
  "Row 2 must hold someone too. The table, columns 1 and 2 and {D}'s column leave one square. Someone stands there, even before you know who.":
      'Și pe rândul 2 trebuie să fie cineva. Masa, coloanele 1 și 2 și coloana {D:gen} lasă o singură căsuță. Acolo stă cineva, chiar dacă nu știi încă cine.',
  '{C} was on the edge, and the free square of row 2 is not. So it waits for {V}, and column 4 is taken. {C} has one square left in the Kitchen.':
      '{C} era pe marginea grilei, iar căsuța liberă de pe rândul 2 nu este pe margine. Deci e pentru {V}, iar coloana 4 este ocupată. {C} mai are o singură căsuță în bucătărie.',
  '{TheV} goes on the free square of row 2.':
      '{TheV} merge pe căsuța liberă de pe rândul 2.',
  'Rows and columns that are full':
      'Rânduri și coloane pline',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Doi care pot fi doar pe aceleași două coloane le umplu împreună. La fel doi pe două rânduri sau trei pe trei. Nimeni altcineva nu mai încape acolo.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      'Căsuțe încrucișate',
  'Crossing squares: where nobody else can be':
      'Căsuțe încrucișate: unde nu mai poate fi nimeni altcineva',
  '{C} was on a rug. There is one.':
      '{C} era pe un covor. Este unul singur.',
  'Two chairs':
      'Două scaune',
  '{A} was on a chair. The two chairs are in different rows and different columns.':
      '{A} era pe un scaun. Cele două scaune sunt pe rânduri diferite și pe coloane diferite.',
  'Crossing squares':
      'Căsuțe încrucișate',
  "Picture the chairs as two corners of a rectangle. The other two corners share a row or a column with both chairs. Whichever chair is {A}'s, nobody else can stand on them.":
      'Închipuie-ți scaunele ca două colțuri ale unui dreptunghi. Celelalte două colțuri sunt pe același rând sau pe aceeași coloană cu fiecare scaun. Oricare ar fi scaunul {A:gen}, nimeni altcineva nu poate sta pe ele.',
  '{B} was on a sofa':
      '{B} era pe o canapea',
  "One sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      'O canapea este pe rândul 1, cealaltă pe coloana 5. Coloana {C:gen} scoate o căsuță a primei canapele, deci pentru {B} rămân trei căsuțe.',
  'One square lines up with all':
      'O căsuță aliniată cu toate',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      'Colțul din dreapta sus este pe rândul 1 și pe coloana 5: e pe aceeași linie cu toate cele trei căsuțe rămase pentru {B}. Oriunde ar fi {B}, nimeni altcineva nu poate sta în acel colț.',
  '{D} was in a corner. A plant fills one, and the last two steps ruled out two more.':
      '{D} era într-un colț. O plantă ocupă unul, iar ultimii doi pași au scos încă două.',
  "The chair in row 5 is in {D}'s row.":
      'Scaunul de pe rândul 5 este pe rândul {D:gen}.',
  "Column 5 is {D}'s, so {B} is on the sofa in row 1, on the square that is left.":
      'Coloana 5 este a {D:gen}, deci {B} este pe canapeaua de pe rândul 1, pe căsuța care a rămas.',
  'Squares nobody else can take':
      'Căsuțe pe care nu le poate lua nimeni altcineva',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Când fiecare căsuță rămasă pentru cineva este pe același rând sau pe aceeași coloană cu o anumită căsuță, nimeni altcineva nu poate sta pe ea. Și indiciul luminează astfel de căsuțe.',
};
