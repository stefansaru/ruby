/// German: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a
/// line that reads differently in one lesson gets a second
/// entry keyed `lesson-03|the line`. A test fails when a
/// line is missing here or is no longer a line of the
/// lessons. Agent draft of 2026-12-07; no native speaker has
/// read it (TODO 142). The player is "du".
///
/// The placeholders and their German forms (de_ui.dart, `lessonWord`):
///
/// - `{A}`, `{B}`, ...: a name in the nominative, "Anna", "der
///   Weihnachtsmann". `{A:Nom}`: the same at the start of a sentence
///   ("Der Weihnachtsmann"). `{A:acc}`: "den Weihnachtsmann". `{A:dat}`:
///   "dem Weihnachtsmann". `{A:von}`: "von Anna", "vom Weihnachtsmann"
///   (possession: "die Karte {A:von}", never "Annas Karte"). `{A:ihn}`
///   ("ihn", "sie") and `{A:sein}`, the possessive stem ("in {A:sein}er
///   Zeile").
/// - `{V}`: the lost or hidden thing with its article, "der Rubin", "die
///   Maus", "der Stern". `{TheV}`: "Der Rubin". `{V:acc}`, `{V:dat}`.
/// - `{culprit}`: "die Person, die den Rubin gefunden hat"; it ends with a
///   relative clause, so it stands at the end of a sentence.
/// - `{one}`: Person, Katze, Figur (all feminine; owner, 2026-12-08:
///   characters, "Freund" until then); `{one:eine}` "eine Person";
///   `{one:einer}` (dative) "einer Person"; `{one:die}` "die Person";
///   `{one:keine}` "keine Person".
/// - `{ones}`, `{Ones}`: Personen, Katzen, Figuren.
/// - `{man}`: Mann, Kater, Junge; `{men}`, `{Men}`; `{women}`: Frauen,
///   Katzendamen, Mädchen.
/// - `{sq:D3}`: "Spalte 4, Zeile 3", as `squareName` says it.
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

const Map<String, String> deLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      'Der erste Fall',
  'The goal, the grid, the cards, and placing everyone':
      'Das Ziel, das Raster, die Karten und das Setzen',
  'The scene':
      'Der Ort',
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      'Hier ist {V} verschwunden. Dicke Wände teilen die Felder in [[area|Bereiche]]. Jeder Bereich hat seinen Namen auf einem Schild.',
  'The cards':
      'Die Karten',
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.':
      'Alle, die hier waren, haben eine Karte. Was auf einer Karte steht, ist wahr. Es sagt dir, wo {one:die} mit dieser Karte war.',
  'Your goal':
      'Dein Ziel',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      'Finde für alle das richtige Feld. Genau {one:eine} war mit {V:dat} allein in einem [[area|Bereich]]: Das ist {culprit}.',
  '{A} was on a stool':
      '{A:Nom} war auf einem Hocker',
  '**On** an object means being on the square that holds it. This scene has one stool, in the Living Room.':
      '**Auf** einem Gegenstand heißt: auf dem Feld, auf dem er steht. Hier gibt es nur einen Hocker, im Wohnzimmer.',
  'Place {A}':
      'Setze {A:acc}',
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      'Die Karte {A:von} hat den dicken Rand: Das nächste Feld, auf das du tippst, ist für {A:acc}. Tippe auf den Hocker.',
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      'Höchstens einer pro Zeile und Spalte',
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      'Nie sind zwei in derselben Zeile oder Spalte. Niemand sonst kann in der Zeile oder Spalte {A:von} sein. Darum streicht das Spiel diese Felder durch.',
  'Squares have names':
      'Felder haben Namen',
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      'Die Spalten sind von links nach rechts nummeriert, die Zeilen von oben nach unten. {A:Nom} ist auf dem Feld **{sq:B2}**.',
  'Beside the flower bush':
      'Neben dem Blütenstrauch',
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.':
      '**Neben** heißt: direkt darüber, darunter, links oder rechts davon, im [[samearea|selben Bereich]]. Drei Felder sind neben dem Blütenstrauch.',
  'Place {B}':
      'Setze {B:acc}',
  '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.':
      '{B:Nom} war neben einem Blütenstrauch und in **Zeile 1**. Nur eins der drei Felder ist in Zeile 1.',
  'Place {C}':
      'Setze {C:acc}',
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      '{C:Nom} war in der Diele, in Spalte 3. Die Diele hat nur ein Feld in Spalte 3.',
  '{TheV}':
      '{TheV}',
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      'Niemand sagt, wo {V} war. Setze zuerst alle anderen: {TheV} kommt auf das Feld, das übrig bleibt.',
  'The last square':
      'Das letzte Feld',
  'Row 3 and column 1 are still free. They meet on one square.':
      'Zeile 3 und Spalte 1 sind noch frei. Sie treffen sich auf einem Feld.',
  // ---- lesson-02 ----
  'The Controls':
      'Die Steuerung',
  'Selecting, lifting, ticks and crosses, hints, start again':
      'Auswählen, vom Feld nehmen, Haken, Kreuze, Tipps, neu starten',
  'The buttons':
      'Die Knöpfe',
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      'In dieser Lektion machst du mit Absicht einen Fehler, nimmst ihn zurück, fragst nach einem Tipp und fängst neu an.',
  'The selected card':
      'Die ausgewählte Karte',
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      'Die Karte mit dem dicken Rand ist **ausgewählt**: Wenn du auf ein Feld tippst, kommt {one:die} auf dieser Karte dorthin.',
  'Choose someone else':
      'Wähle jemand anderen',
  "You can place them in any order. Tap {C}'s card to select it.":
      'Du kannst alle in jeder Reihenfolge setzen. Tippe auf die Karte {C:von}, um sie auszuwählen.',
  'And back':
      'Und zurück',
  "Tap {A}'s card.":
      'Tippe auf die Karte {A:von}.',
  '{A} was on a hay bale':
      '{A:Nom} war auf einem Heuballen',
  'There is one hay bale. Tap its square.':
      'Es gibt nur einen Heuballen. Tippe auf sein Feld.',
  'The tick':
      'Der Haken',
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      '{A:Nom} wird grün: das richtige Feld. Der grüne Haken sagt: Die Aussage passt. Dann wählt das Spiel die nächste Karte aus, und {one:die} darauf ist an der Reihe.',
  'A mistake, on purpose':
      'Ein Fehler, mit Absicht',
  '{B} was in the Field, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B:Nom} war auf dem Acker, in Zeile 3. Setze {B:acc} trotzdem in Zeile 1: Tippe auf das leuchtende Feld.',
  'The red cross':
      'Das rote Kreuz',
  '{B} turns red: the wrong square. That square is in the Field, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      '{B:Nom} wird rot: das falsche Feld. Das Feld liegt auf dem Acker, also hat diese Aussage einen Haken. Es liegt nicht in Zeile 3, also hat die andere ein rotes Kreuz.',
  'Take it back':
      'Zurücknehmen',
  'Tap {B} on the [[grid|grid]] to lift {B:him} off again.':
      'Tippe im [[grid|Raster]] auf {B:acc}, um {B:ihn} wieder vom Feld zu nehmen.',
  'The right square':
      'Das richtige Feld',
  'The Field has one square in row 3. Tap it.':
      'Der Acker hat nur ein Feld in Zeile 3. Tippe darauf.',
  'Stuck?':
      'Du kommst nicht weiter?',
  'Tap the lightbulb at the top for hints.':
      'Tippe oben auf die Glühbirne, dann bekommst du Tipps.',
  'The marks':
      'Die Markierungen',
  'A mark is a square left for {C}. The hint says why. Tap Next.':
      'Jede Markierung zeigt ein Feld, das für {C:acc} noch übrig ist. Der Tipp erklärt, warum. Tippe auf „Weiter“.',
  'One green mark is left. Tap it.':
      'Eine grüne Markierung ist übrig. Tippe darauf.',
  'One more statement':
      'Noch eine Aussage',
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      'Die Glühbirne auf der Karte öffnet nicht den Tipp. Sie zeigt dir eine weitere wahre Aussage. Du kannst jeden Fall auch ohne diese zusätzlichen Aussagen lösen. Sie sind da, wenn du ein bisschen Hilfe möchtest. Tippe auf die Glühbirne.',
  'Start again':
      'Neu anfangen',
  'The round arrow clears the board. Tap it.':
      'Der runde Pfeil macht das Raster wieder leer. Tippe darauf.',
  'On your own':
      'Jetzt du',
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      'Löse diesen Fall jetzt selbst. {TheV} kommt zuletzt, auf das Feld, das übrig bleibt.',
  // ---- lesson-03 ----
  'On and Beside':
      'Auf und neben',
  'Objects you can be on, objects that block, and what beside means':
      'Worauf man sein kann, was ein Feld sperrt, was „neben“ heißt',
  'Two kinds of objects':
      'Zwei Arten von Gegenständen',
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square, like a potted plant. No {one} can be there.':
      'Auf manchen Gegenständen kann {one:eine} sein, zum Beispiel auf einem Bett, einem runden Teppich oder einem Hocker. Andere sperren ihr Feld, zum Beispiel eine Topfpflanze. Dort kann {one:keine} sein.',
  'A wide object':
      'Ein breiter Gegenstand',
  'The bed covers two squares. Whoever is **on** the bed is on one of them.':
      'Das Bett bedeckt zwei Felder. Wer **auf** dem Bett ist, ist auf einem davon.',
  '{A} was on the bed':
      '{A:Nom} war auf dem Bett',
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      '{A:Nom} ist also auf einem der beiden Felder. So oder so ist {A} in Zeile 1, und sonst niemand. Setze {A:acc} noch nicht.',
  '{C} was on the round rug':
      '{C:Nom} war auf dem runden Teppich',
  'There is one round rug. Tap it.':
      'Es gibt nur einen runden Teppich. Tippe darauf.',
  'Beside the plant':
      'Neben der Pflanze',
  '{B} was **beside** a potted plant: directly left, right, above or below it, in the [[samearea|same area]]. In the Hall that makes two squares.':
      '{B:Nom} war **neben** einer Topfpflanze: direkt links, rechts, darüber oder darunter, im [[samearea|selben Bereich]]. In der Diele sind das zwei Felder.',
  'Not through a wall':
      'Nicht durch eine Wand',
  'These two squares touch the plant too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      'Auch diese zwei Felder berühren die Pflanze, liegen aber in anderen [[area|Bereichen]]. Eine Wand trennt sie von der Pflanze: Sie sind nicht neben ihr.',
  'Not at a corner':
      'Nicht über Eck',
  'These two touch the plant only at a corner. For beside, diagonals never count.':
      'Diese zwei Felder berühren die Pflanze nur an einer Ecke. Bei „neben“ zählen diagonale Felder nie.',
  '{C} already has row 3, so the square in row 3 is out.':
      '{C:Nom} hat schon Zeile 3, also fällt das Feld in Zeile 3 weg.',
  'Now {A}':
      'Jetzt {A}',
  '{B} has column 2, so the right half of the bed is out.':
      '{B:Nom} hat Spalte 2, also fällt die rechte Hälfte vom Bett weg.',
  'One row and one column are left.':
      'Eine Zeile und eine Spalte sind übrig.',
  // ---- lesson-04 ----
  'Rows and Columns':
      'Zeilen und Spalten',
  'Empty columns, a row that must hold someone, and clashes':
      'Leere Spalten, eine Zeile, in der jemand sein muss, Konflikte',
  'More columns than rows':
      'Mehr Spalten als Zeilen',
  'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.':
      'Vier Zeilen, fünf Spalten, drei {ones} und {V}. In jeder Zeile ist genau einer von ihnen, und eine Spalte bleibt leer.',
  'Above the statements':
      'Über den Aussagen',
  'The game tells you this here, above the statements.':
      'Das Spiel sagt dir das hier, über den Aussagen.',
  '{A} was beside a pig':
      '{A:Nom} war neben einem Schwein',
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      'Das Feld links davon liegt hinter einer Wand. Also ist nur das Feld über dem Schwein neben ihm.',
  'Tap {sq:E3}.':
      'Tippe auf das Feld {sq:E3}.',
  'A row with one free square':
      'Nur ein freies Feld',
  'Two hedges block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      'Zwei Hecken sperren Zeile 1 bis auf ein Feld. In jeder Zeile ist jemand oder {V}. Also ist einer von ihnen auf diesem Feld.',
  'Who is it?':
      'Wer ist es?',
  'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.':
      // ChatGPT's alternative (2026-12-08, the German walkthrough, A9): the
      // English's two steps, no masculine "der Einzige" for Cora.
      'Wer in Zeile 1 steht, steht in Spalte 3. Dort kann niemand sonst stehen. {C:Nom} war in Spalte 3, also gehört {C} in Zeile 1.',
  'Tap {sq:C1}.':
      'Tippe auf das Feld {sq:C1}.',
  'A clash, on purpose':
      'Ein Konflikt, mit Absicht',
  '{B} was beside a cow: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      '{B:Nom} war neben einer Kuh: links davon, darüber oder rechts davon. Das Feld darüber ist durchgestrichen, aber tippe trotzdem darauf.',
  'Two in one row':
      'Zwei in einer Zeile',
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      '{B:Nom} und {A} sind jetzt beide in Zeile 3. Das geht nicht: {B:Nom} wird rot, das falsche Feld.',
  'Tap {B} to lift {B:him} off.':
      'Tippe auf {B:acc}, um {B:ihn} vom Feld zu nehmen.',
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the cow.":
      'Zeile 3 gehört {A:dat} und Spalte 3 gehört {C:dat}. Übrig bleibt das Feld links von der Kuh.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a trough stands in column 4.':
      'Zeile 2 ist übrig. Die Spalten 1, 3 und 5 sind besetzt, und in Spalte 4 steht ein Trog.',
  'A tip for later':
      'Ein Tipp für später',
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      'Wenn du nicht weiterkommst, schau dir die Zeilen an, in denen jemand sein muss. Hat eine nur ein freies Feld, ist dort jemand oder {V}, auch wenn du noch nicht weißt, wer.',
  // ---- lesson-05 ----
  'Edges and Corners':
      'Ränder und Ecken',
  'Corners, edges, doors and windows, and a grid with a square missing':
      'Ecken, Ränder, Türen, Fenster und ein fehlendes Feld',
  'A square is missing':
      'Ein Feld fehlt',
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      'Diesem [[grid|Raster]] fehlt oben rechts ein Feld. Ein fehlendes Feld gibt es gar nicht: Niemand steht darauf.',
  'In front of a window':
      'Vor einem Fenster',
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      '**Vor** einem Fenster: Das Fenster ist an einer Seite des Felds. Das einzige Fenster ist an der rechten Seite des leuchtenden Felds.',
  '{C} was in front of a window.':
      '{C:Nom} war vor einem Fenster.',
  'In front of a door':
      'Vor einer Tür',
  'A door sits on the wall between two squares. Both are in front of it.':
      'Eine Tür sitzt in der Wand zwischen zwei Feldern. Beide Felder sind vor der Tür.',
  'The edge':
      'Der Rand',
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      'Am **Rand** heißt: Mindestens eine Seite des Felds liegt auf dem Umriss des [[grid|Rasters]].',
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
      '{B:Nom} war vor einer Tür und am Rand. Nur eins der beiden Felder ist am Rand.',
  'Corners of the grid':
      'Ecken des Rasters',
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      'Eine **Ecke** hat den Umriss des [[grid|Rasters]] darüber oder darunter und auch links oder rechts. Das fehlende Feld macht zwei weitere Ecken, direkt daneben.',
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      '{A:Nom} war in einer Ecke. Die Spalten 1 und 5 sind besetzt. Eine Ecke ist übrig.',
  'Corners of an area':
      'Ecken eines Bereichs',
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      'Eine Ecke eines [[area|Bereichs]] hat eine Wand darüber oder darunter und eine Wand links oder rechts. Eine Wand ist der Umriss oder die Grenze zwischen zwei Bereichen.',
  'Place {D}':
      'Setze {D:acc}',
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      '{D:Nom} war in einer Ecke des Gartens. Die Zeilen 4 und 5 und die Spalten 2 und 3 sind übrig. Der Garten hat dort zwei Felder, und eins davon ist eine Ecke.',
  'Row 4 and column 2 are left.':
      'Zeile 4 und Spalte 2 sind übrig.',
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      'Oben, unten, links, rechts',
  'Above, below, left and right of someone, exact distances, diagonals':
      'Richtungen, genaue Abstände und Diagonalen',
  'Comparing two':
      'Zwei vergleichen',
  'These statements say where one {one} was compared with another. Each word has one meaning.':
      'Diese Aussagen sagen, wo {one:eine} war, im Vergleich zu noch {one:einer}. Jedes Wort hat genau eine Bedeutung.',
  'In a row above':
      'In einer Zeile weiter oben',
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      '{B:Nom} war **in einer Zeile weiter oben** als {D}: in irgendeiner höheren Zeile, in irgendeiner Spalte. Es heißt nicht direkt darüber.',
  'Exactly 2 columns':
      'Genau 2 Spalten',
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      '**Genau 2 Spalten weiter links** als {A}: Die Spalte steht fest, die Zeile ist frei.',
  'Same diagonal':
      'Dieselbe Diagonale',
  'On the **same diagonal**: as many rows apart as columns apart.':
      'Auf **derselben Diagonale**: so viele Zeilen auseinander wie Spalten auseinander.',
  'Start with {C}':
      'Fang mit {C:dat} an',
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      '{C:Nom} war in einer Ecke. {A:Nom} war eine Zeile weiter unten als {C} und weiter links als {C}. Also ist {C} nicht in der untersten Zeile und nicht in Spalte 1.',
  'Not the bottom row, not column 1: one corner is left.':
      'Nicht die unterste Zeile, nicht Spalte 1: Eine Ecke ist übrig.',
  "{A}'s row":
      'Die Zeile {A:von}',
  'Exactly one row below {C}: {A} is in row 2.':
      'Genau eine Zeile weiter unten als {C}: {A:Nom} ist in Zeile 2.',
  "{B}'s row":
      'Die Zeile {B:von}',
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      // ChatGPT's alternative (2026-12-08, the German walkthrough, A10).
      '{B:Nom} steht 2 Spalten weiter links als {A} und auf derselben Diagonale. Also liegen die beiden auch 2 Zeilen auseinander. Von Zeile 2 aus kannst du nicht 2 Zeilen nach oben gehen. {B:Nom} ist in Zeile 4.',
  "{D}'s row":
      'Die Zeile {D:von}',
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      '{D:Nom} war weiter unten als {A}, und {B} war weiter oben als {D}. Nur Zeile 5 liegt unter Zeile 4.',
  "{A}'s column":
      'Die Spalte {A:von}',
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      '{B:Nom} ist 2 Spalten weiter links, {D} weiter rechts, und Spalte 5 gehört {C:dat}. Übrig bleiben die Spalten 3 und 4 in Zeile 2.',
  'From column 4, {D} would need column 5, which is taken.':
      'Wäre {A} in Spalte 4, müsste {D} in Spalte 5 sein, und die ist besetzt.',
  'Two columns left of {A}, in row 4.':
      'Zwei Spalten weiter links als {A}, in Zeile 4.',
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      'Weiter rechts als {A}, in Zeile 5: Spalte 4 oder 5, und Spalte 5 ist besetzt.',
  'Row 3 and column 2 are left.':
      'Zeile 3 und Spalte 2 sind übrig.',
  // ---- lesson-07 ----
  'Not, Or, Only':
      'Nicht, oder, nur',
  'Not, either-or, the only one, and an object in the same row':
      'Nicht, oder, nur und ein Gegenstand in der Zeile',
  'The only one':
      'Das Wort „nur“',
  '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.':
      '**Nur** {B} war auf einem Hocker. Sonst war {one:keine} auf einem Hocker, auch {V} nicht.',
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      '{B:Nom} war **nicht** im Garten. Damit fällt der Hocker im Garten weg.',
  'In the same row':
      'In derselben Zeile',
  '{C} had a potted plant **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only one is in row 1.':
      '{C:Nom} hatte eine Topfpflanze **in {C:sein}er Zeile**: irgendwo in derselben Zeile, egal wie weit weg. Wände spielen keine Rolle. Die einzige ist in Zeile 1.',
  '{C} was **not** in the Living Room, and the plant itself blocks its square.':
      '{C:Nom} war **nicht** im Wohnzimmer, und die Pflanze selbst sperrt ihr Feld.',
  'One of two areas':
      'Einer von zwei Bereichen',
  '{A} was in the Hall **or** the Garden. The statement does not say which. The other statements decide.':
      '{A:Nom} war in der Diele **oder** im Garten. Die Aussage sagt nicht, in welchem von beiden. Das entscheiden die anderen Aussagen.',
  'The Hall?':
      'Die Diele?',
  "One of these is in {C}'s column. The other is beside the plant, and {A} was **not** beside a potted plant.":
      'Eins dieser Felder ist in der Spalte {C:von}. Das andere ist neben der Pflanze, und {A} war **nicht** neben einer Topfpflanze.',
  'So the Garden':
      'Also der Garten',
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      'Spalte 1 gehört {C:dat}. Zeile 3 und Spalte 4 gehören {B:dat}. Der Hocker fällt auch weg: Nur {B} war auf einem Hocker.',
  'Without the stool, one square of the Garden is left.':
      'Ohne den Hocker bleibt im Garten ein Feld übrig.',
  'Row 2 and column 2 are left.':
      'Zeile 2 und Spalte 2 sind übrig.',
  // ---- lesson-08 ----
  'Company':
      'Gesellschaft',
  'Alone, alone with, exactly one other, more, and how {V} counts':
      'Allein, allein mit, genau 1 anderer, mehr und wie {V} zählt',
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      'Diese Aussagen zählen, wie viele im selben [[area|Bereich]] waren. {TheV} zählt auch mit, und die Aussage sagt das.',
  'Alone':
      'Allein',
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      '**Allein**: Niemand sonst war in diesem [[area|Bereich]], nicht einmal {V}.',
  'Alone with':
      'Allein mit',
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      '**Allein mit** {C:dat}: In dem [[area|Bereich]] waren genau diese zwei.',
  'Exactly 1 other':
      'Genau 1 anderer',
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      '**Genau 1 anderer**: Zähle alle im [[area|Bereich]], auch {V:acc}, aber nicht den, der es sagt.',
  '{B} and {C} share an area':
      '{B:Nom} und {C} im selben Bereich',
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
      '{B:Nom} ist in Spalte 3 und {C} in Spalte 1, im selben [[area|Bereich]], in verschiedenen Zeilen, und Zeile 3 gehört {D:dat}. Nur die Bar passt, auf diesen zwei Feldern.',
  'Column 3 of the Bar.':
      'Spalte 3 der Bar.',
  "Column 1 of the Bar, not in {B}'s row.":
      'Spalte 1 der Bar, nicht in der Zeile {B:von}.',
  "{D}'s one other":
      'Wer war bei {D:dat}?',
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      '{B:Nom} war allein mit {C:dat}, und {A} war allein. Also war {V} mit {D:dat} im selben Bereich, in Zeile 4 oder Zeile 5.',
  'Where {D} was':
      'Wo {D} war',
  "{D} was in row 3. The Attic has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Suite has one.":
      '{D:Nom} war in Zeile 3. Auf dem Dachboden ist in den Zeilen 4 und 5 kein Feld frei, und das einzige freie Feld der Lobby liegt in der Spalte {D:von} selbst. In der Suite ist eins frei.',
  'Tap the square in the Suite.':
      'Tippe auf das Feld in der Suite.',
  'More in one area':
      'Mehr in einem Bereich',
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
      // The statement's own frame (ChatGPT's alternative, 2026-12-08, the
      // German walkthrough, A11), as lesson 9; in two sentences since the
      // owner's ruling of 2026-12-08 (the en-US book review).
      'Zähle die {ones} und {V:acc}. Die Gesamtzahl war im Garten **größer** als in der Lobby, also war jemand im Garten. {TheV} ist bei {D:dat}, und alle anderen sind schon platziert. Im Garten war also {A}.',
  'In the Garden, columns 1, 3 and 4 are taken.':
      'Im Garten sind die Spalten 1, 3 und 4 besetzt.',
  'Row 4 and column 5 are left.':
      'Zeile 4 und Spalte 5 sind übrig.',
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      '{TheV} ist mit genau {one:einer} im selben [[area|Bereich]]. Also ist {V} nie im Bereich von jemandem, der allein war oder allein mit jemand anderem.',
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      'Hüte, Brillen und Zählen',
  'Hats and glasses, {men} and {women}, and statements about everyone':
      'Hüte und Brillen, {men} und {women}, Aussagen über alle',
  'Hats and glasses':
      'Hüte und Brillen',
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      'Manche {ones} tragen einen Hut oder eine Brille. Das siehst du an ihrem Bild und auf ihrer Karte. Es zählt nur, wenn eine Aussage davon spricht.',
  'Statements about everyone':
      'Aussagen über alle',
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
      'Diese Aussagen sagt niemand, und sie sind immer wahr. Sie sprechen von allen im Fall zusammen, nicht nur von {one:einer}.',
  'Everyone with glasses':
      'Alle mit Brille',
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      'Nur {B} trägt eine Brille, also war {B} auf einem Hocker. {B:Nom} war in der Bar, und die Bar hat nur einen Hocker.',
  'Tap the stool in the Bar.':
      'Tippe auf den Hocker in der Bar.',
  'Everyone with a hat':
      'Alle mit Hut',
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      '{A:Nom} und {D} tragen beide einen Hut. Also waren beide am Rand. {A:Nom} war auch in einer Ecke, und Spalte 5 gehört {B:dat}. Zwei Ecken sind übrig.',
  '{D} was in row 5, so the bottom corner is out.':
      '{D:Nom} war in Zeile 5, also fällt die untere Ecke weg.',
  'Two on a stool':
      'Zwei auf Hockern',
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      'Zählt man {V:acc} mit, waren genau **2** auf einem Hocker. {B:Nom} ist auf einem. Der Hocker in der Lobby ist in der Zeile {B:von}, also war jemand oder {V} auf dem Hocker im Garten.',
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      'Der Hocker im Garten ist in Spalte 3, und Spalte 3 gehört {C:dat}.',
  'Exactly 1 other {man}':
      'Genau 1 anderer {man}',
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      '{TheV} zählt nie in einer Aussage über {men} oder {women}. {B:Nom} ist in der Bar, also ist der {man} bei {C:dat} im Garten {D}.',
  "Row 5 of the Garden, and column 1 is {A}'s.":
      'Zeile 5 im Garten, und Spalte 1 gehört {A:dat}.',
  'Row 3 and column 4 are left.':
      'Zeile 3 und Spalte 4 sind übrig.',
  // ---- lesson-10 ----
  'Two Grids':
      'Zwei Raster',
  'Two grids, the same grid, the same position on another grid':
      'Zwei Raster, dasselbe Raster, gleiche Stelle auf dem anderen',
  'Two grids':
      'Zwei Raster',
  'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.':
      'Dieser Fall hat [[twogrids|zwei Raster]]. Die Regel „höchstens {one:eine} pro Zeile und Spalte“ gilt **in jedem Raster für sich**. Eine Zeile im Erdgeschoss hat nichts mit einer Zeile im Obergeschoss zu tun.',
  'Its own numbers':
      'Eigene Nummern',
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      'Jedes [[grid|Raster]] hat eigene Zeilen und Spalten, ab 1 gezählt. Darum sagt eine Aussage, welches Raster sie meint. Jeder kann auf jedem der beiden Raster sein.',
  '{A} was in the Hall, in a corner of the [[grid|grid]]. The Hall has one.':
      '{A:Nom} war in der Diele, in einer Ecke des [[grid|Rasters]]. Die Diele hat nur eine.',
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      '{B:Nom} war auf dem Zweiersofa, in Spalte 3 im Erdgeschoss: Zeile 1 oder Zeile 2. Zeile 1 gehört dort {A:dat}.',
  'Same position':
      'Gleiche Stelle',
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      '**Gleiche Stelle** auf dem [[twogrids|anderen Raster]] heißt: dieselbe Zeilennummer und dieselbe Spaltennummer. {B:Nom} ist auf dem Feld {sq:1:C2}, also ist {D} auf dem Feld {sq:2:C2}.',
  'Tap {sq:2:C2}.':
      'Tippe auf das Feld {sq:2:C2}.',
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      '{C:Nom} war auf [[twogrids|demselben Raster]] wie {A}, in Zeile 3. Im Erdgeschoss sind die Spalten 1 und 3 besetzt.',
  'Place {E}':
      'Setze {E:acc}',
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      '{E:Nom} war auf dem [[grid|Raster]] Obergeschoss, in Spalte 2. Zeile 2 gehört {D:dat}, und eine Topfpflanze sperrt Zeile 3.',
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      'Das Erdgeschoss ist voll: drei Zeilen, drei {ones}. Im Obergeschoss sind Zeile 3 und Spalte 1 übrig.',
  'Another area':
      'Ein anderer Bereich',
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Landing.':
      'Das Obergeschoss hat zwei [[area|Bereiche]]. {D:Nom} war im Schlafzimmer, also war nur {E} mit {V:dat} im Treppenflur.',
  // ---- lesson-11 ----
  'Looking and Steps':
      'Sehen und Schritte',
  'Seeing an object, steps apart, an object on two sides':
      'Sehen, Schritte, ein Gegenstand auf genau 2 Seiten',
  '{D} was on a garden bench. There is one.':
      '{D:Nom} war auf einer Gartenbank. Es gibt nur eine.',
  'On exactly 2 sides':
      'Auf genau 2 Seiten',
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C:Nom} hatte auf **genau 2 Seiten** einen Mülleimer: Auf zwei der vier Felder darüber, darunter, links und rechts steht ein Mülleimer, im [[samearea|selben Bereich]]. Nur ein Feld hat einen Mülleimer darüber und einen darunter.',
  'Tap {sq:E2}.':
      'Tippe auf das Feld {sq:E2}.',
  'Seeing':
      'Sehen',
  'To **see** a street lamp: look straight up, down, left or right. The first object met is a street lamp. From these two squares it is.':
      'Eine Straßenlaterne **sehen**: Schau gerade nach oben, unten, links oder rechts. Der erste Gegenstand, auf den du triffst, ist eine Straßenlaterne. Von diesen zwei Feldern aus ist das so.',
  'What stops the view':
      'Was die Sicht versperrt',
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the street lamp. {Ones} do not.':
      'Eine Wand versperrt die Sicht, außer sie hat dort ein Fenster oder eine offene Tür. Jeder Gegenstand versperrt sie auch: Von diesen zwei Feldern aus verdeckt eine Wand oder ein Mülleimer die Straßenlaterne. {Ones} versperren sie nicht.',
  'Where {A} was':
      'Wo {A} war',
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      '{B:Nom} war in einer Spalte **weiter links** als {A}. Links von Spalte 1 gibt es nichts, also ist {A} in Spalte 3.',
  'Steps':
      'Schritte',
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      '**3 Schritte**: Zeilenabstand plus Spaltenabstand ergeben 3. Für {B:acc} sind nur Felder weiter links als {A} übrig. Nur eins davon ist 3 Schritte entfernt.',
  'Tap {sq:B3}.':
      'Tippe auf das Feld {sq:B3}.',
  'Row 5 and column 1 are left.':
      'Zeile 5 und Spalte 1 sind übrig.',
  'Steps are never diagonal':
      'Schritte gehen nie diagonal',
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      'Ein Feld nach oben und eins nach rechts sind 2 Schritte, nicht 1. Zähle den Zeilenabstand, dann den Spaltenabstand, und rechne beides zusammen.',
  // ---- lesson-12 ----
  'No Touching':
      'Nicht benachbart',
  'A case with its own rule: nobody next to anybody':
      'Ein Fall mit eigener Regel: niemand auf einem Nachbarfeld',
  'A rule for this case':
      'Eine Regel für diesen Fall',
  // The find named too (owner, 2026-12-08, the en-US book review).
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
      'Ein Fall kann eine eigene Regel haben. Sie steht über den Aussagen. Hier waren keine zwei {ones} auf benachbarten Feldern, **auch nicht diagonal**, und auch {V} hatte niemanden auf einem benachbarten Feld.',
  '{D} and {A}':
      '{D:Nom} und {A}',
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Shop has one square there.':
      '{D:Nom} war genau 1 Spalte weiter rechts als {A}. Also ist {A} in einer Ecke in Spalte 1, nicht in Spalte 5, und {D} ist in Spalte 2. Der Laden hat dort nur ein Feld.',
  'Tap {sq:B4}.':
      'Tippe auf das Feld {sq:B4}.',
  'Crossed out all round':
      'Ringsum durchgestrichen',
  'The game also crosses out every square that touches {D}, corners included.':
      'Das Spiel streicht auch alle Nachbarfelder des Feldes {D:von} durch, auch die diagonalen.',
  'The bottom corner touches {D} diagonally, so {A} takes the top one.':
      'Die untere Ecke ist ein diagonales Nachbarfeld {D:von}, also bekommt {A} die obere.',
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      '{B:Nom} war im Park. Drei Felder des Parks sind Nachbarfelder {A:von}, und noch eins ist in der Zeile {A:von}.',
  "{C} was in the Street. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      '{C:Nom} war auf der Straße. Die Zeilen 1 und 2 sind besetzt. In Zeile 3 gehört das Feld in Spalte 3 {B:dat}, und das Feld in Spalte 4 ist ein Nachbarfeld {B:von}.',
  'Row 5 and column 4 are left, and that square touches nobody.':
      'Zeile 5 und Spalte 4 sind übrig, und auf keinem seiner Nachbarfelder ist jemand.',
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      'Eine falsche Aussage',
  'A case with its own rule: one statement is false':
      'Ein Fall mit eigener Regel: Eine Aussage ist falsch',
  'One false statement':
      'Eine falsche Aussage',
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      'Die Regel dieses Falls: Genau **eine** Aussage ist falsch. Alle anderen sind wahr.',
  'Two that cannot both be true':
      'Zwei, die nicht beide stimmen',
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
      '{A:Nom} sagt: in Zeile 1 und auf einem Hocker. In Zeile 1 gibt es keinen Hocker. Eine der beiden Aussagen ist falsch.',
  'So the others are true':
      'Also stimmen die anderen',
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      'Die einzige falsche Aussage stammt {A:von}. Alles, was {B} und {C} sagen, ist wahr.',
  'In the Hall, in a corner of the [[grid|grid]].':
      'In der Diele, in einer Ecke des [[grid|Rasters]].',
  'Beside a flower bush, in row 2.':
      'Neben einem Blütenstrauch, in Zeile 2.',
  'Which one is the lie?':
      'Welche ist falsch?',
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      'Die Hocker: Einer ist in der Zeile {C:von}, der andere in der Zeile {B:von}. {A:Nom} war auf keinem. Also ist „auf einem Hocker“ falsch.',
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.":
      'Also stimmt die Aussage „in Zeile 1“. Die Spalten 1 und 3 sind besetzt, und ein Blütenstrauch sperrt das Feld in Spalte 4.',
  'When you are stuck':
      'Wenn du nicht weiterkommst',
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      'Fang bei der Karte an, für die am wenigsten Felder infrage kommen. Lies jedes Wort noch einmal. Schau die Zeilen und Spalten entlang. Oder frag nach einem Tipp.',
  // ---- lesson-14 ----
  'Two in Two Columns':
      'Zwei in zwei Spalten',
  'Two who fill two columns, and a row only one can reach':
      'Zwei füllen zwei Spalten, und eine Zeile für nur einen',
  'Stools and round rugs':
      'Hocker und runde Teppiche',
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      '{A:Nom} war auf einem Hocker und {B} auf einem runden Teppich. Alle drei Hocker und beide runden Teppiche sind in den Spalten 1 und 2.',
  'Two {ones}, two columns':
      'Zwei {ones}, zwei Spalten',
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      'Egal, auf welchen Feldern {A} und {B} sind: Zusammen besetzen sie die Spalten 1 und 2, jeweils eine. Niemand sonst kann in diesen zwei Spalten sein.',
  'Only one can reach row 4':
      'Nur einer kommt in Zeile 4',
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
      'In jeder Zeile ist jemand. In Zeile 4 lassen eine Topfpflanze und zwei Blütensträucher zwei Felder frei, beide in den Spalten 1 und 2. Also ist es {A} oder {B}, und für {B:acc} gibt es dort keinen runden Teppich. Es ist {A}.',
  'The stool in row 4.':
      'Der Hocker in Zeile 4.',
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      'Spalte 2 gehört jetzt {A:dat}. {B:Nom} bekommt den runden Teppich in Spalte 1.',
  'One free square':
      'Ein freies Feld',
  'Row 2 must hold someone too. Columns 1 and 2, a clothes rack and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      'Auch in Zeile 2 muss jemand sein. Die Spalten 1 und 2 sind schon belegt, und ein Kleiderständer und eine Topfpflanze blockieren je ein Feld. Es bleibt nur ein Feld übrig. Dort ist jemand oder {V}, auch wenn du noch nicht weißt, wer oder was dort ist. Also kann sonst niemand in Spalte 5 sein.',
  'Beside a flower bush':
      'Neben einem Blütenstrauch',
  "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      '{D:Nom} war neben einem Blütenstrauch. Vier Felder im Garten sind neben einem. Zeile 3 gehört {B:dat}, und Spalte 5 fällt weg.',
  'One of the four is left.':
      'Eins der vier ist übrig.',
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the clothes rack, and {C} was not beside a clothes rack.':
      '{C:Nom} und {V} bekommen das freie Feld in Zeile 2 und das Feld in Zeile 1, Spalte 3. Das Feld in Zeile 1 ist neben dem Kleiderständer, und {C} war nicht neben einem Kleiderständer.',
  'Row 1 and column 3 are left.':
      'Zeile 1 und Spalte 3 sind übrig.',
  'Rows and columns that are full':
      'Volle Zeilen und Spalten',
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      'Zwei {ones}, die nur in denselben zwei Spalten sein können, besetzen diese zusammen. Genauso zwei in zwei Zeilen oder drei in drei. Dort passt sonst niemand hin.',
  // ---- lesson-15 ----
  'Crossing Squares':
      'Kreuzungsfelder',
  'Crossing squares: where nobody else can be':
      'Kreuzungsfelder: wo sonst niemand sein kann',
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C:Nom} war auf dem runden Teppich. Er liegt im Schlafzimmer, also war {C} im Schlafzimmer.',
  'Two stools':
      'Zwei Hocker',
  '{A} was on a stool. The two stools are in different rows and different columns.':
      '{A:Nom} war auf einem Hocker. Die zwei Hocker sind in verschiedenen Zeilen und verschiedenen Spalten.',
  'Crossing squares':
      'Kreuzungsfelder',
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      'Stell dir die Hocker als zwei Ecken eines Rechtecks vor. Die anderen zwei Ecken teilen sich mit jedem der beiden Hocker eine Zeile oder eine Spalte. Egal, welcher Hocker {A:dat} gehört: In diesen beiden Ecken kann sonst niemand sein.',
  '{B} was on a two-seat sofa':
      '{B:Nom} war auf einem Zweiersofa',
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      'Ein Zweiersofa liegt in Zeile 1, das andere in Spalte 5. Die Spalte {C:von} schließt ein Feld des ersten aus, also bleiben drei Felder für {B:acc}.',
  'One square lines up with all':
      'Eine Zeile oder Spalte teilen',
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      'Die Ecke oben rechts ist in Zeile 1 und in Spalte 5. Jedes der drei Felder, die für {B:acc} übrig sind, liegt in Zeile 1 oder in Spalte 5. Wo {B} auch ist, in dieser Ecke kann sonst niemand sein.',
  '{D} was in a corner':
      '{D:Nom} war in einer Ecke',
  '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.':
      '{D:Nom} war in einer Ecke. In einer steht eine Topfpflanze, und die zwei Kreuzungsfelder, die du gefunden hast, sind auch Ecken.',
  'Tap the corner that is left.':
      'Tippe auf die Ecke, die übrig ist.',
  "The stool in row 5 is in {D}'s row.":
      'Der Hocker in Zeile 5 ist in der Zeile {D:von}.',
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      'Spalte 5 gehört {D:dat}, also ist {B} auf dem Zweiersofa in Zeile 1, auf dem Feld, das übrig ist.',
  'Squares nobody else can take':
      'Für andere gesperrte Felder',
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      'Wenn jedes Feld, das für jemanden übrig ist, eine Zeile oder Spalte mit einem bestimmten Feld teilt, kann sonst niemand auf diesem Feld sein. Ein Tipp lässt auch solche Felder leuchten.',
};
