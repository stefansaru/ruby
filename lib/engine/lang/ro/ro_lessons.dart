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
  // Changed lines of 2026-12-06 (lessons 2, 3, 4, 5, 6, 8, 9, 15): ChatGPT + Gemini review, 2026-12-06 (lesson 3 step 3 and lesson 2 step 7:
  // Gemini review + agent; lesson 15 step 5: ChatGPT review + agent).
  // ---- lesson-01 ----
  'The First Case':
      'Primul caz',
  'The goal, the grid, the cards, and placing everyone':
      // Within the subtitle's 60 (ChatGPT review + agent, 2026-12-07).
      'Scopul, grila, cartonașele și cum îi pui pe grilă',
  'The scene':
      'Locul întâmplării',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      'Aici a dispărut {V}. Pereții groși împart căsuțele în [[area|zone]]. Numele fiecărei zone este scris pe o etichetă.',
  'The cards':
      'Cartonașele',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
      'Fiecare {one} de aici are un cartonaș. Ce scrie pe cartonaș este adevărat și îți spune unde era {one:acea}.',
  'Your goal':
      'Scopul tău',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Găsește căsuța fiecăruia. Exact {one:o} a fost într-o [[area|zonă]] doar cu {V}: este {culprit:cine}.',
  '{A} was on a stool':
      '{A} era pe un taburet',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.':
      '**Pe** un obiect înseamnă pe căsuța pe care se află obiectul. Aici este un singur taburet, în bucătărie.',
  'Place {A}':
      'Pune{A:lpe}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'Cartonașul {A:gen} are chenarul gros: următoarea căsuță pe care o atingi va fi a {A:gen}. Atinge taburetul.',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      // owner, 2026-12-06 (review walkthrough); "Cel mult": owner, 2026-12-08.
      'Cel mult unul pe rând și pe coloană',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      // owner, 2026-12-06 (review walkthrough); "câte" dropped (owner,
      // 2026-12-08, row 18: "câte doi" read as pairs).
      'Nu pot sta doi pe același rând sau pe aceeași coloană. Nimeni altcineva nu poate sta pe rândul sau pe coloana {A:gen}. De aceea jocul marchează acele căsuțe cu X.',
  'Squares have names':
      'Căsuțele au nume',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Coloanele și rândurile au numere: coloanele de la stânga, rândurile de sus. {A} este pe **{sq:B2}**.',
  'Beside the rose bush':
      'Lângă tufa de trandafiri',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the rose bush.':
      '**Lângă** înseamnă chiar deasupra, dedesubt, la stânga sau la dreapta, în [[samearea|aceeași zonă]]. Trei căsuțe sunt lângă tufa de trandafiri.',
  'Place {B}':
      'Pune{B:lpe}',
  '{B} was beside a rose bush and in **row 1**. Only one of the three squares is in row 1.':
      '{B} era lângă o tufă de trandafiri și pe **rândul 1**. Doar una dintre cele trei căsuțe este pe rândul 1.',
  'Place {C}':
      'Pune{C:lpe}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C} era pe hol, pe coloana 3. Holul are o singură căsuță pe coloana 3.',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      // owner, 2026-12-06 (review walkthrough).
      'Nimeni nu spune unde era {V}. Pune-i mai întâi pe toți ceilalți. Pe căsuța rămasă se pune {V}.',
  'The last square':
      'Ultima căsuță',
  'Row 3 and column 1 are still free. They meet on one square.':
      // ChatGPT review + agent, 2026-12-07 (was "Ele se întâlnesc pe").
      'Rândul 3 și coloana 1 sunt încă libere. Se întâlnesc într-o singură căsuță.',
  // ---- lesson-02 ----
  'The Controls':
      'Comenzile',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Alegerea, ridicarea, bifele și X-urile, indiciile, reluarea',
  'The buttons':
      'Butoanele',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      // owner, 2026-12-06 (review walkthrough).
      'În această lecție faci intenționat o greșeală, o anulezi, ceri un indiciu și o iei de la capăt.',
  'The selected card':
      'Cartonașul ales',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'Cartonașul cu chenar gros este cel **ales**: următoarea căsuță pe care o atingi este pentru cel de pe cartonaș.',
  'Choose someone else':
      // owner, 2026-12-06 (review walkthrough); "pe altcineva" since
      // 2026-12-09 (R39: "personaj" is the Christmas word).
      'Alege pe altcineva',
  "You can place them in any order. Tap {C}'s card to select it.":
      // owner, 2026-12-06 (review walkthrough).
      'Îi poți pune pe grilă în orice ordine. Atinge cartonașul {C:gen} ca să-l alegi.',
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
      // owner, 2026-12-06 (review walkthrough).
      'Marcajul pentru {A} devine verde: ai ales căsuța bună. Bifa verde arată că afirmația se potrivește. Apoi jocul alege {one:urm}.',
  'A mistake, on purpose':
      'O greșeală, intenționat',
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B} era printre movile, pe rândul 3. Totuși, pune{B:lpe} pe rândul 1: atinge căsuța luminată.',
  'The red cross':
      'X-ul roșu',
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      // The mark turns red, as it turns green in the step before: "{B} se
      // înroșește" said that Ben blushes (ChatGPT review + agent, 2026-12-07).
      'Marcajul pentru {B} devine roșu: căsuța este greșită. Căsuța aceasta este printre movile, deci acea afirmație are o bifă. Căsuța nu este pe rândul 3, deci cealaltă afirmație are un X roșu.',
  'Take it back':
      // ChatGPT + Gemini review, 2026-12-06 (was "Ia înapoi").
      'Ridică de pe grilă',
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Atinge{B:lpe} pe [[grid|grilă]] ca să {B:il} ridici de acolo.',
  'The right square':
      'Căsuța bună',
  'The Hills have one square in row 3. Tap it.':
      'Movilele au o singură căsuță pe rândul 3. Atinge-o.',
  'Stuck?':
      'Te-ai blocat?',
  'Tap the lightbulb at the top for hints.':
      'Atinge becul de sus pentru indicii.',
  'The marks':
      'Semnele',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'A mark is a square left for {C}. The hint says why. Tap Next.':
      // owner, 2026-12-06 (review walkthrough).
      'Fiecare semn arată o căsuță în care mai poate sta {C}. Indiciul îți spune de ce. Atinge „Înainte”.',
  'One green mark is left. Tap it.':
      'A rămas un singur semn verde. Atinge-l.',
  'One more statement':
      'Încă o afirmație',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      // ChatGPT review + agent, 2026-12-07 (was "...; sunt acolo când vrei
      // un mic ajutor. Atinge-l.").
      'Becul de pe cartonaș nu deschide indiciul: îți arată încă o afirmație adevărată. Poți rezolva orice caz fără aceste afirmații. Folosește-le dacă ai nevoie de puțin ajutor. Atinge becul.',
  'Start again':
      'De la capăt',
  'The round arrow clears the board. Tap it.':
      'Săgeata rotundă golește grila. Atinge-o.',
  'On your own':
      'Fără ajutor',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Rezolvă acest caz fără ajutor. {TheV} vine la urmă, pe căsuța care rămâne.',
  // ---- lesson-03 ----
  'On and Beside':
      'Pe și lângă',
  'Objects you can be on, objects that block, and what beside means':
      // owner, 2026-12-06 (review walkthrough).
      'Pe ce poți sta, ce blochează și ce înseamnă „lângă”',
  'Two kinds of objects':
      'Două feluri de obiecte',
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square: a fireplace, a potted plant. No {one} can be there.':
      // owner, 2026-12-06 (review walkthrough).
      'Pe un pat, pe un covor rotund sau pe un taburet poate sta {one:o}. Alte obiecte, cum ar fi un șemineu sau o plantă în ghiveci, blochează căsuța pe care o ocupă. Acolo nu poate sta {one:nicio}.',
  'A wide object':
      'Un obiect lat',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
      'Patul acoperă două căsuțe. Cine este **pe** pat este pe una dintre ele.',
  '{A} was on the bed':
      '{A} era pe pat',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      // "pe acel rând", "Revino mai târziu" (ChatGPT review + agent,
      // 2026-12-07; "acolo", "Deocamdată treci peste {A}" until then).
      'Deci {A} este pe una dintre cele două căsuțe ale patului. În ambele cazuri, {A} este pe rândul 1 și nimeni altcineva nu poate sta pe acel rând. Revino mai târziu la {A}.',
  '{C} was on the round rug':
      '{C} era pe covorul rotund',
  'There is one round rug. Tap it.':
      'Este un singur covor rotund. Atinge-l.',
  'Beside the fireplace':
      'Lângă șemineu',
  '{B} was **beside** a fireplace: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      '{B} era **lângă** un șemineu: chiar la stânga, la dreapta, deasupra sau dedesubtul lui, în [[samearea|aceeași zonă]]. În bucătărie sunt două astfel de căsuțe.',
  'Not through a wall':
      'Nu prin perete',
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Și aceste două căsuțe ating șemineul, dar sunt în alte [[area|zone]]. Între ele și șemineu este un perete: nu sunt lângă el.',
  'Not at a corner':
      // "colț" is the glossary's corner of a grid or area (ChatGPT review +
      // agent, 2026-12-07; "Nu la colț" until then).
      'Nu pe diagonală',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      'Acestea două ating șemineul doar într-un colț. Pentru „lângă”, diagonalele nu contează niciodată.',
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
      // owner, 2026-12-06 (review walkthrough).
      'Coloane goale, rânduri obligatorii, mutări greșite',
  'More columns than rows':
      // owner, 2026-12-06 (review walkthrough).
      'Mai multe coloane',
  'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.':
      'Patru rânduri, cinci coloane, trei {ones} și {V}. Pe fiecare rând este exact unul dintre ele, iar o coloană rămâne goală.',
  'Above the statements':
      'Deasupra afirmațiilor',
  'The game tells you this here, above the statements.':
      'Jocul îți spune asta aici, deasupra afirmațiilor.',
  '{A} was beside a pig':
      '{A} era lângă un porc',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      'Căsuța din stânga porcului este dincolo de un perete, deci doar căsuța de deasupra lui este lângă el.',
  'Tap {sq:E3}.':
      'Atinge căsuța de pe {sq:E3}.',
  'A row with one free square':
      // owner, 2026-12-06 (review walkthrough).
      'O căsuță liberă pe rând',
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      // owner, 2026-12-06 (review walkthrough).
      'Tufișurile cu bobițe și vacile blochează rândul 1, în afară de o căsuță. Pe fiecare rând este cineva sau {V}, deci pe acea căsuță este unul dintre ei.',
  'Who is it?':
      'Cine este?',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
      // owner, 2026-12-06 (review walkthrough).
      'Pe rândul 1, singura căsuță liberă este pe coloana 3. {C} era pe coloana 3, deci {C} stă pe acea căsuță.',
  'Tap {sq:C1}.':
      'Atinge căsuța de pe {sq:C1}.',
  'A clash, on purpose':
      'Un conflict, intenționat',
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      // owner, 2026-12-06 (review walkthrough).
      '{B} era lângă un puț: la stânga, deasupra sau la dreapta lui. Căsuța de deasupra lui este marcată cu X, dar atinge-o totuși.',
  'Two in one row':
      'Doi pe același rând',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      // The mark turns red, not Ben (ChatGPT review + agent, 2026-12-07).
      '{B} și {A} sunt acum pe același rând, rândul 3. Așa ceva nu se poate. Marcajul pentru {B} devine roșu: căsuța este greșită.',
  'Tap {B} to lift {B:him} off.':
      'Atinge{B:lpe} ca să {B:il} ridici.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the well.":
      'Rândul 3 este al {A:gen}, iar coloana 3 este a {C:gen}. Rămâne căsuța din stânga puțului.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      'A rămas rândul 2. Coloanele 1, 3 și 5 sunt ocupate, iar pe coloana 4 stă o vacă.',
  'A tip for later':
      'Un sfat pentru mai târziu',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      'Când te blochezi, uită-te de-a lungul rândurilor pe care trebuie să stea cineva. Dacă unul are o singură căsuță liberă, acolo este cineva sau {V}, chiar dacă nu știi încă cine.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Margini și colțuri',
  'Corners, edges, doors and windows, and a grid with a square missing':
      'Colțuri, margini, uși, ferestre și o grilă cu o căsuță lipsă',
  'A square is missing':
      'Lipsește o căsuță',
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
      'O ușă se află în peretele dintre două căsuțe. Amândouă sunt în fața ei.',
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
      '{B} era în fața unei uși și pe margine. Doar una dintre cele două căsuțe este pe margine.',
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
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D} era într-un colț al grădinii. Au rămas rândurile 4 și 5 și coloanele 2 și 3. Acolo grădina are două căsuțe, iar una dintre ele este un colț.',
  'Row 4 and column 2 are left.':
      'Au rămas rândul 4 și coloana 2.',
  'Row 3 and column 2 are left.':
      'Au rămas rândul 3 și coloana 2.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Sus, jos, stânga, dreapta',
  'Above, below, left and right of someone, exact distances, diagonals':
      'Sus, jos, stânga, dreapta; distanțe exacte și diagonale',
  'Comparing two':
      'Unul față de altul',
  'These statements say where one {one} was compared with another. Each word has one meaning.':
      'Aceste afirmații spun unde era {one:o} față de {one:alta}. Fiecare cuvânt are un singur înțeles.',
  // "Mai sus decât", with no "pe un rând" (owner, 2026-12-03, problem 59).
  'In a row above':
      'Mai sus',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B} era **mai sus** decât {D}: pe oricare rând aflat mai sus, pe orice coloană. Nu înseamnă chiar deasupra.',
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
  'Not the bottom row, not column 1: one corner is left.':
      'Nu pe ultimul rând, nu pe coloana 1: a rămas un singur colț.',
  "{A}'s row":
      'Rândul {A:gen}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Cu exact un rând mai jos decât {C}: {A} este pe rândul 2.',
  "{B}'s row":
      'Rândul {B:gen}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      // owner, 2026-12-06 (review walkthrough).
      '{B} este cu 2 coloane mai la stânga decât {A} și pe aceeași diagonală, deci este și la 2 rânduri distanță. De pe rândul 2 nu poți urca două rânduri. Așadar, {B} este pe rândul 4.',
  "{D}'s row":
      'Rândul {D:gen}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D} era mai jos decât {A}, iar {B} era mai sus decât {D}. Doar rândul 5 este mai jos decât rândul 4.',
  "{A}'s column":
      'Coloana {A:gen}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B} este cu 2 coloane mai la stânga, {D} este mai la dreapta, iar coloana 5 este a {C:gen}. Rămân coloanele 3 și 4 de pe rândul 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'Dacă {A} ar fi pe coloana 4, {D} ar avea nevoie de coloana 5, care este ocupată.',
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
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
      '**Doar** {B} era pe un taburet: nimeni altcineva, nici măcar {V}, nu era pe vreun taburet.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B} **nu** era în grădină. Așa că taburetul din grădină nu mai e bun.',
  'In the same row':
      'Pe același rând',
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
      '{C} avea un șemineu **pe rândul său**: undeva pe același rând, la orice distanță. Pereții nu contează. Singurul șemineu este pe rândul 1.',
  '{C} was **not** in the Living Room, and the fireplace itself blocks its square.':
      '{C} **nu** era în living, iar șemineul își blochează căsuța.',
  'One of two areas':
      'Una din două zone',
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      // owner, 2026-12-06 (review walkthrough).
      '{A} era în bucătărie **sau** în grădină. Afirmația nu spune în care dintre ele. Celelalte afirmații te ajută să afli.',
  'The Kitchen?':
      'Bucătăria?',
  "One of these is in {C}'s column. The other is beside the fireplace, and {A} was **not** beside a fireplace.":
      'Una dintre acestea este pe coloana {C:gen}. Cealaltă este lângă șemineu, iar {A} **nu** era lângă niciun șemineu.',
  'So the Garden':
      'Deci grădina',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      'Coloana 1 este a {C:gen}. Rândul 3 și coloana 4 sunt ale {B:gen}. Nici taburetul nu e bun: doar {B} era pe un taburet.',
  'Without the stool, one square of the Garden is left.':
      'Fără taburet, a rămas o singură căsuță din grădină.',
  'Row 2 and column 2 are left.':
      'Au rămas rândul 2 și coloana 2.',
  // ---- lesson-08 ----
  'Company':
      'Cine cu cine',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'Alone, alone with, exactly one other, more, and how {V} counts':
      // owner, 2026-12-08, row 20: shorter (78 letters until then).
      'Singur, singur cu, mai era 1, mai mulți; cum numeri {V}',
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      // owner, 2026-12-06 (review walkthrough).
      'Aceste afirmații spun cine sau câți au fost în aceeași [[area|zonă]]. Dacă se numără și {V}, afirmația spune asta.',
  'Alone':
      'Singur',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Singur** sau **singură**: nimeni altcineva nu era în acea [[area|zonă]], nici măcar {V}.',
  'Alone with':
      'Singur cu',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**Singur cu** {C} sau **singură cu** {C}: în [[area|zonă]] erau doar cei doi.',
  'Exactly 1 other':
      'Mai era exact 1',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      // ChatGPT review + agent, 2026-12-07 ("..., inclusiv {V}" after the
      // exception until then).
      '**Mai era exact 1**: numără-i pe toți cei din [[area|zonă]], în afară de cel care vorbește. Numără și {V}.',
  '{B} and {C} share an area':
      '{B} și {C}, în aceeași zonă',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
      '{B} este pe coloana 3 și {C} pe coloana 1, în aceeași [[area|zonă]], pe rânduri diferite, iar rândul 3 este al {D:gen}. Se potrivește doar barul, cu aceste două căsuțe.',
  'Column 3 of the Bar.':
      'Coloana 3 din bar.',
  "Column 1 of the Bar, not in {B}'s row.":
      'Coloana 1 din bar, dar nu pe rândul {B:gen}.',
  "{D}'s one other":
      'Cine mai era cu {D}',
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      // owner, 2026-12-06 (review walkthrough).
      'În zona în care erau {B} și {C} nu mai era nimeni altcineva, iar {A} era {A:singur}. Deci cu {D} mai era doar {V}, pe rândul 4 sau 5.',
  'Where {D} was':
      'Unde era {D}',
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      // owner, 2026-12-06 (review walkthrough).
      '{D} era pe rândul 3. Restaurantul nu are nicio căsuță liberă pe rândurile 4 și 5, iar singura din hol este chiar pe coloana {D:gen}. Terasa are una.',
  'Tap the square on the Terrace.':
      'Atinge căsuța de pe terasă.',
  'More in one area':
      'Mai mulți într-o zonă',
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
      // owner, 2026-12-06 (review walkthrough); the statement's two
      // sentences (owner, 2026-12-08, the en-US book review; "Dacă numărăm
      // și {V}, în grădină erau mai mulți decât în hol." until then).
      'Numără {ones:le} și {V}. Totalul din grădină era **mai mare** decât cel din hol, deci în grădină era cineva. {TheV} este cu {D}, iar toți ceilalți sunt deja la locurile lor: în grădină era {A}.',
  'In the Garden, columns 1, 3 and 4 are taken.':
      'În grădină, coloanele 1, 3 și 4 sunt ocupate.',
  'Row 4 and column 5 are left.':
      'Au rămas rândul 4 și coloana 5.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} este în aceeași [[area|zonă]] cu exact {one:o}. Deci {V} nu este niciodată în zona cuiva care era singur sau singur cu altcineva.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      // owner, 2026-12-06 (review walkthrough).
      'Pălării și ochelari',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Pălării, ochelari, {men}, {women} și afirmații despre toți',
  'Hats and glasses':
      'Pălării și ochelari',
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      '{Ones:unele} poartă pălărie sau ochelari. Se vede pe portretul și pe cartonașul lor. Contează doar când o afirmație vorbește despre asta.',
  'Statements about everyone':
      'Afirmații despre toți',
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
      // owner, 2026-12-06 (review walkthrough).
      'Aceste afirmații nu vin de la cineva anume și sunt mereu adevărate. Ele se referă la toți cei din caz sau la un grup, nu la {one:o} anume.',
  'Everyone with a hat':
      'Cine poartă pălărie',
  'Everyone with glasses':
      'Cine poartă ochelari',
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Doar {B} poartă ochelari, deci {B} era pe un taburet. {B} era la bar, iar barul are un singur taburet.',
  'Tap the stool in the Bar.':
      'Atinge taburetul de la bar.',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A} și {D} poartă pălărie, deci și {A}, și {D} erau pe margine. {A} era și într-un colț, iar coloana 5 este a {B:gen}. Rămân două colțuri.',
  '{D} was in row 5, so the bottom corner is out.':
      '{D} era pe rândul 5, deci colțul de jos nu mai e bun.',
  'Two on a stool':
      'Doi pe câte un taburet',
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      // ChatGPT's final line (owner, 2026-12-08, the walkthrough of the open
      // rows, rows 2 and 21: the counting lead-in "Dacă numărăm și" first,
      // the Garden chair first in the end).
      'Dacă numărăm și {V}, exact **2** erau pe câte un taburet. {B} stă pe un taburet. Taburetul din hol e pe același rând cu {B}, așa că pe taburetul din grădină era cineva sau {V}.',
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      'Taburetul din grădină este pe coloana 3, iar coloana 3 este a {C:gen}.',
  'Exactly 1 other {man}':
      'Mai era exact 1 {man}',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      // ChatGPT review + agent, 2026-12-07 (was "deci {one:barbatul} din
      // grădină, cu {C}, este {D}").
      '{TheV} nu se numără niciodată într-o afirmație despre {men} sau {women}. {B} este la bar. Așadar, {one:barbatul} care era în grădină cu {C} este {D}.',
  "Row 5 of the Garden, and column 1 is {A}'s.":
      'Rândul 5 din grădină, iar coloana 1 este a {A:gen}.',
  // ---- lesson-10 ----
  'Two Grids':
      'Două grile',
  'Two grids, the same grid, the same position on another grid':
      'Două grile, aceeași grilă, aceeași poziție pe altă grilă',
  'Two grids':
      'Două grile',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Acest caz are [[twogrids|două grile]]. Regula „cel mult {one:o} pe rând și pe coloană” este valabilă **în fiecare grilă** separat. Un rând de la parter nu are nicio legătură cu un rând de la etaj.',
  'Its own numbers':
      'Numere proprii',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Fiecare [[grid|grilă]] are rândurile și coloanele ei, numerotate de la 1, așa că o afirmație spune despre ce grilă este vorba. Oricine poate fi pe oricare dintre grile.',
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      '{A} era în bucătărie, într-un colț al [[grid|grilei]]. Bucătăria are unul singur.',
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      '{B} era pe canapeaua de două locuri, pe coloana 3 de la parter: rândul 1 sau rândul 2. Acolo, rândul 1 este al {A:gen}.',
  'Same position':
      'Aceeași poziție',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**Aceeași poziție**, pe [[twogrids|altă grilă]]: același rând și aceeași coloană. {B} este pe {sq:1:C2}, deci {D} este pe {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Atinge căsuța de pe {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C} era pe [[twogrids|aceeași grilă]] cu {A}, pe rândul 3. Coloanele 1 și 3 de la parter sunt ocupate.',
  'Place {E}':
      'Pune{E:lpe}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      // owner, 2026-12-06 (review walkthrough).
      '{E} era pe [[grid|grila]] de la etaj, pe coloana 2. Rândul 2 este al {D:gen}, iar pe rândul 3 planta în ghiveci blochează căsuța din această coloană.',
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      'Parterul este plin: trei rânduri, trei {ones}. La etaj au rămas rândul 3 și coloana 1.',
  'Another area':
      'Altă zonă',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      'Etajul are două [[area|zone]]. {D} era în dormitor, deci doar {E} era cu {V} pe hol.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Privirea și pașii',
  'Seeing an object, steps apart, an object on two sides':
      'A vedea un obiect, distanța în pași, un obiect pe două laturi',
  '{D} was on a garden bench. There is one.':
      '{D} era pe o bancă de grădină. Este una singură.',
  'On exactly 2 sides':
      'Pe exact 2 laturi',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C} avea câte un coș de gunoi pe **exact 2 laturi**: pe două dintre cele patru căsuțe de deasupra, de dedesubt, din stânga și din dreapta acelei căsuțe este câte un coș de gunoi, în [[samearea|aceeași zonă]]. O singură căsuță are un coș de gunoi deasupra și un coș de gunoi dedesubt.',
  'Tap {sq:E2}.':
      'Atinge căsuța de pe {sq:E2}.',
  'Seeing':
      'Ce se vede',
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
      // ChatGPT review + agent, 2026-12-07 (was "dacă, privind ..., primul
      // obiect întâlnit este o fântână. De pe aceste două căsuțe, așa este.").
      '**Vezi** o fântână dacă te uiți drept în sus, în jos, la stânga sau la dreapta și primul obiect pe care îl întâlnești este o fântână. De pe aceste două căsuțe se vede o fântână.',
  'What stops the view':
      'Ce oprește privirea',
  'A wall stops the view, unless it has a door or window there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      'Un perete oprește privirea, dacă nu are acolo o ușă sau o fereastră. Și orice obiect o oprește: de pe aceste două căsuțe, un perete sau un coș de gunoi ascunde fântâna. {Ones:le} nu o opresc.',
  'Where {A} was':
      'Unde era {A}',
  // "Mai la stânga decât", with no "pe o coloană" (owner, 2026-12-03,
  // problem 59).
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B} era **mai la stânga** decât {A}. La stânga coloanei 1 nu mai este nimic, deci {A} este pe coloana 3.',
  'Tap {sq:B3}.':
      'Atinge căsuța de pe {sq:B3}.',
  'Steps':
      'Pași',
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      '**3 pași**: diferența de rânduri plus diferența de coloane face 3. Dintre căsuțele rămase pentru {B}, mai la stânga decât {A}, doar una este la 3 pași de {A}.',
  'Row 5 and column 1 are left.':
      'Au rămas rândul 5 și coloana 1.',
  'Steps are never diagonal':
      'Pașii nu merg pe diagonală',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      // owner, 2026-12-06 (review walkthrough).
      'O căsuță în sus și una la dreapta înseamnă 2 pași, nu 1. Numără câte rânduri urci sau cobori și câte coloane mergi la stânga sau la dreapta. Adună cele două numere.',
  // ---- lesson-12 ----
  'No Touching':
      'Fără vecini',
  'A case with its own rule: nobody next to anybody':
      'Un caz cu o regulă proprie: nimeni nu are vecini',
  'A rule for this case':
      'O regulă pentru acest caz',
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
      // owner, 2026-12-06 (review walkthrough); the find named, as the
      // rule line names it (owner, 2026-12-08, the en-US book review).
      'Un caz poate avea o regulă proprie, afișată deasupra afirmațiilor. Aici, nicio pereche de {ones} nu ocupa căsuțe vecine, **nici măcar pe diagonală**, iar {V} nu era pe o căsuță vecină cu cea a cuiva.',
  '{D} and {A}':
      '{D} și {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      '{D} era cu exact 1 coloană mai la dreapta decât {A}. Deci {A} este într-un colț de pe coloana 1, nu de pe coloana 5, iar {D} este pe coloana 2. Gara are acolo o singură căsuță.',
  'Tap {sq:B4}.':
      'Atinge căsuța de pe {sq:B4}.',
  'Crossed out all round':
      // owner, 2026-12-06 (review walkthrough).
      'Cu X de jur împrejur',
  'The game also crosses out every square that touches {D}, corners included.':
      // owner, 2026-12-06 (review walkthrough); square beside square, as
      // steps 5 to 8 (owner, 2026-12-08, row 22).
      'Jocul marchează cu X și toate căsuțele vecine cu cea pe care stă {D}, inclusiv cele de pe diagonală.',
  'The bottom corner touches {D} diagonally, so {A} takes the top one.':
      // Square beside square, as in step 7 (ChatGPT review + agent,
      // 2026-12-07; "vecin cu {D} pe diagonală, deci {A} îl ia" until then).
      'Colțul de jos este vecin pe diagonală cu căsuța pe care stă {D}. Așadar, {A} stă în colțul de sus.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      // ChatGPT review + agent, 2026-12-07 (was "vecine cu {A}").
      '{B} era în parc. Trei dintre căsuțele parcului sunt vecine cu cea pe care stă {A}, iar încă una este pe rândul {A:gen}.',
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      // owner, 2026-12-06 (review walkthrough).
      '{C} era pe drum. Rândurile 1 și 2 sunt ocupate. Coloana 3 este a {B:gen}, iar pe rândul 3, căsuța din coloana 4 este vecină cu cea pe care stă {B}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      // ChatGPT review + agent, 2026-12-07 (was "acea căsuță nu este vecină
      // cu nimeni").
      'Au rămas rândul 5 și coloana 4, iar căsuța unde se întâlnesc nu este vecină cu nicio căsuță ocupată.',
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      'O afirmație falsă',
  'A case with its own rule: one statement is false':
      'Un caz cu o regulă proprie: o afirmație este falsă',
  'One false statement':
      'O afirmație falsă',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'Regula acestui caz: exact **o** afirmație este falsă. Toate celelalte sunt adevărate.',
  'Two that cannot both be true':
      'Nu pot fi ambele adevărate',
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
      // owner, 2026-12-06 (review walkthrough).
      '{A} face două afirmații: „Pe rândul 1” și „Pe un taburet”. Pe rândul 1 nu este niciun taburet. Una dintre cele două afirmații este falsă.',
  'So the others are true':
      'Deci celelalte sunt adevărate',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Este o singură minciună și este una dintre afirmațiile {A:gen}. Tot ce spun {B} și {C} este adevărat.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'În hol, într-un colț al [[grid|grilei]].',
  'Beside a rose bush, in row 2.':
      'Lângă o tufă de trandafiri, pe rândul 2.',
  'Which one is the lie?':
      'Care este minciuna?',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      'Un taburet este pe rândul {C:gen}, iar celălalt pe rândul {B:gen}. {A} nu era pe niciunul. Deci „pe un taburet” este minciuna.',
  // owner, 2026-12-06 (review walkthrough): the English changed.
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a rose bush blocks the square in column 4.":
      'Deci afirmația {A:gen}, „pe rândul 1”, este adevărată. Coloanele 1 și 3 sunt ocupate, iar o tufă de trandafiri blochează căsuța de pe coloana 4.',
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
      // owner, 2026-12-06 (review walkthrough).
      'Două coloane ocupate și un rând cu o singură opțiune',
  'Stools and round rugs':
      'Taburete și covoare rotunde',
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A} era pe un taburet, iar {B} pe un covor rotund. Toate cele trei taburete și ambele covoare rotunde sunt pe coloanele 1 și 2.',
  'Two {ones}, two columns':
      // owner, 2026-12-06 (review walkthrough).
      '2 {ones}, 2 coloane',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      // owner, 2026-12-06 (review walkthrough).
      'Oricare ar fi căsuțele lor, {A} și {B} ocupă coloanele 1 și 2, fiecare pe altă coloană. Nimeni altcineva nu poate sta pe aceste două coloane.',
  'Only one can reach row 4':
      'Doar unul ajunge la rândul 4',
  'Every row holds someone. In row 4, a potted plant and two rose bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
      // owner, 2026-12-06 (review walkthrough).
      'Pe fiecare rând este cineva. Pe rândul 4, o plantă în ghiveci și două tufe de trandafiri lasă două căsuțe, amândouă pe coloanele 1 și 2. Deci este {A} sau {B}, iar {B} nu are niciun covor rotund acolo. Este {A}.',
  'The stool in row 4.':
      'Taburetul de pe rândul 4.',
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      // owner, 2026-12-06 (review walkthrough).
      'Coloana 2 este acum a {A:gen}. {B} stă pe covorul rotund de pe coloana 1.',
  'One free square':
      'O singură căsuță liberă',
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      'Și pe rândul 2 trebuie să fie cineva. Coloanele 1 și 2 sunt deja ocupate, iar șemineul și o plantă în ghiveci blochează alte două căsuțe. Mai rămâne una singură. Acolo se află cineva sau {V}, chiar dacă nu știi încă cine sau ce se află acolo. Așadar, nimeni altcineva nu poate fi în coloana 5.',
  'Beside a rose bush':
      'Lângă o tufă de trandafiri',
  "{D} was beside a rose bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      '{D} era lângă o tufă de trandafiri. În grădină, patru căsuțe sunt lângă o tufă de trandafiri. Rândul 3 este al {B:gen}, iar coloana 5 nu mai e bună.',
  'One of the four is left.':
      'A rămas una dintre cele patru.',
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the fireplace, and {C} was not beside a fireplace.':
      // owner, 2026-12-06 (review walkthrough).
      '{C} și {V} iau căsuța liberă de pe rândul 2 și căsuța de pe rândul 1 de pe coloana 3. Aceasta din urmă este lângă șemineu, iar {C} nu era lângă niciun șemineu.',
  'Row 1 and column 3 are left.':
      'Au rămas rândul 1 și coloana 3.',
  'Rows and columns that are full':
      'Rânduri și coloane pline',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      // owner, 2026-12-06 (review walkthrough).
      'Dacă 2 {ones} pot sta doar pe aceleași două coloane, ocupă câte o coloană fiecare. La fel se întâmplă pe două rânduri sau când trei ocupă trei coloane ori trei rânduri. Nimeni altcineva nu mai poate sta acolo.',
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      // owner, 2026-12-06 (review walkthrough), "Rânduri și coloane"; but
      // lesson 4 is already "Rânduri și coloane" and titles are unique
      // (GEN-033): "Căsuțe excluse", ChatGPT's own word for these squares
      // (TODO 254: for the owner to confirm).
      'Căsuțe excluse',
  'Crossing squares: where nobody else can be':
      // owner, 2026-12-06 (review walkthrough).
      'Cum excluzi căsuțe folosind rândurile și coloanele',
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C} era pe covorul rotund. Covorul rotund este în dormitor, deci {C} era în dormitor.',
  'Two stools':
      'Două taburete',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A} era pe un taburet. Cele două taburete sunt pe rânduri diferite și pe coloane diferite.',
  'Crossing squares':
      // owner, 2026-12-06 (review walkthrough).
      'Rânduri și coloane',
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      // owner, 2026-12-06 (review walkthrough).
      'Închipuie-ți un dreptunghi cu câte un taburet în două colțuri opuse. Fiecare dintre celelalte colțuri este pe același rând cu un taburet și pe aceeași coloană cu celălalt. Oricare ar fi taburetul {A:gen}, nimeni altcineva nu poate sta în cele două colțuri fără taburet.',
  '{B} was on a two-seat sofa':
      '{B} era pe o canapea de două locuri',
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      // owner, 2026-12-06 (review walkthrough).
      'O canapea de două locuri este pe rândul 1, cealaltă pe coloana 5. O căsuță a primei canapele este pe coloana {C:gen}, deci nu poate fi folosită. Pentru {B} rămân trei căsuțe.',
  'One square lines up with all':
      'O căsuță aliniată cu toate',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      // ChatGPT review + agent, 2026-12-06.
      'Colțul din dreapta sus este pe rândul 1 și pe coloana 5. Fiecare dintre cele trei căsuțe rămase pentru {B} este fie pe același rând, fie pe aceeași coloană cu acel colț. Oriunde ar sta {B}, nimeni altcineva nu poate sta în colț.',
  '{D} was in a corner':
      '{D} era într-un colț',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      // owner, 2026-12-06 (review walkthrough).
      '{D} era într-un colț. O plantă în ghiveci ocupă un colț. Cele două căsuțe pe care tocmai le-ai exclus sunt și ele în colțuri.',
  'Tap the corner that is left.':
      'Atinge colțul care a rămas.',
  "The stool in row 5 is in {D}'s row.":
      'Taburetul de pe rândul 5 este pe rândul {D:gen}.',
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      'Coloana 5 este a {D:gen}, deci {B} este pe canapeaua de două locuri de pe rândul 1, pe căsuța care a rămas.',
  'Squares nobody else can take':
      'Unde nu mai poate fi nimeni',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Când fiecare căsuță rămasă pentru cineva este pe același rând sau pe aceeași coloană cu o anumită căsuță, nimeni altcineva nu poate sta pe ea. Și indiciul luminează astfel de căsuțe.',
};
