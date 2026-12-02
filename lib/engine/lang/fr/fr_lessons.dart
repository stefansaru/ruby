/// French: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a line that reads
/// differently in one lesson gets a second entry keyed
/// `lesson-03|the line`. A test fails when a line is missing here or is
/// no longer a line of the lessons.
///
/// The placeholders and their French forms (fr_ui.dart, `lessonWord`):
///
/// - `{A}`: a name. `{A:de}`: "d'Anna", "de Ben". `{A:que}`: "qu'Anna".
///   `{A:e}`: the ending of a word that agrees with A ("seul{A:e}").
///   `{A:leSeul}`: "le seul", "la seule".
/// - `{V}`, `{TheV}`: "la victime", "la souris", "l'étoile".
///   `{V:de}`: "de la victime", "du cadeau".
/// - `{culprit}`: of nobody in particular; `{culprit:C}`: of C, agreed.
/// - `{one}`, `{ones}`, `{Ones}` with a form: "une personne" or "un chat"
///   (`{one:une}`), and so on: the table is in fr_ui.dart.
///
/// Text is written with a plain apostrophe and a plain space before ":",
/// "?" and "!"; `frTypo` sets the typography.
// dart format off
// ignore_for_file: lines_longer_than_80_chars, prefer_single_quotes
library;

const Map<String, String> frLessons = <String, String>{
  // ---- lesson-01 ----
  'The First Case':
      "La première enquête",
  'The goal, the grid, the cards, and placing everyone':
      "Le but, la grille, les cartes, et comment placer tout le monde",
  'The scene':
      "Les lieux",
  "This is where it happened. Thick walls split the squares into [[area|areas]]. Each area's name hangs on a tab.":
      "C'est ici que tout s'est passé. Des murs épais partagent les cases en [[area|zones]]. Le nom de chaque zone est écrit sur une étiquette.",
  'The cards':
      "Les cartes",
  'Everyone who was here has a card. What a card says is true, and it tells you where that {one} stood.':
      "Tous ceux qui étaient là ont une carte. Ce que dit une carte est vrai, et vous apprend où se trouvait {one:cette}.",
  'Your goal':
      "Votre but",
  "Find everyone's square. Exactly one of them shared an [[area|area]] with {V}: that is {culprit}.":
      "Trouvez la case de chacun. {one:UneSeule} était dans la même [[area|zone]] que {V} : c'est {culprit}.",
  '{A} was on a chair':
      "{A} était sur une chaise",
  '**On** an object means standing on the square that holds it. This scene has one chair, in the Kitchen.':
      "**Sur** un objet veut dire sur la case où se trouve cet objet. Ici, il y a une seule chaise, dans la Cuisine.",
  'Place {A}':
      "Placez {A}",
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the chair.":
      "La carte {A:de} a la bordure épaisse : la prochaine case que vous touchez sera pour {A}. Touchez la chaise.",
  'One in each row and column':
      "Un par ligne et par colonne",
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      "Jamais deux dans la même ligne, ni dans la même colonne. Personne d'autre ne peut être dans la ligne ou la colonne {A:de} : le jeu barre donc ces cases.",
  'Squares have names':
      "Les cases ont un nom",
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      "Les colonnes et les lignes ont des numéros : les colonnes à partir de la gauche, les lignes à partir du haut. {A} est sur la case **{sq:B2}**.",
  'Beside the tree':
      "À côté de l'arbre",
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the tree.':
      "**À côté** veut dire juste au-dessus, en dessous, à gauche ou à droite, dans la [[samearea|même zone]]. Trois cases sont à côté de l'arbre.",
  'Place {B}':
      "Placez {B}",
  '{B} was beside a tree and in **row 1**. Only one of the three squares is in row 1.':
      "{B} était à côté d'un arbre et dans la **ligne 1**. Une seule des trois cases est dans la ligne 1.",
  'Place {C}':
      "Placez {C}",
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      "{C} était dans le Hall, dans la colonne 3. Le Hall a une seule case dans la colonne 3.",
  'The silent one':
      "Sans déclaration",
  '{TheV} has no statement. Place everyone else first: {V} takes the square that is left.':
      "{TheV} n'a pas de déclaration. Placez d'abord tous les autres : {V} prend la case qui reste.",
  'The last square':
      "La dernière case",
  'One row and one column are still free. They meet on one square.':
      "Une ligne et une colonne sont encore libres. Elles se croisent sur une seule case.",
  // ---- lesson-02 ----
  'The Controls':
      "Les commandes",
  'Selecting, lifting, ticks and crosses, hints, start again':
      "Choisir, retirer, coches et croix, indices, recommencer",
  'The buttons':
      "Les boutons",
  'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.':
      "Dans cette leçon, vous faites une erreur exprès, vous la corrigez, vous demandez un indice et vous recommencez.",
  'The selected card':
      "La carte choisie",
  'The card with the thick border is **selected**: the next square you tap is theirs.':
      "La carte à la bordure épaisse est **choisie** : la prochaine case que vous touchez sera la sienne.",
  'Choose someone else':
      "Choisir quelqu'un d'autre",
  "You can place them in any order. Tap {C}'s card to select it.":
      "Vous pouvez les placer dans l'ordre que vous voulez. Touchez la carte {C:de} pour la choisir.",
  'And back':
      "Et retour",
  "Tap {A}'s card.":
      "Touchez la carte {A:de}.",
  '{A} was on a towel':
      "{A} était sur une serviette",
  'There is one towel. Tap its square.':
      "Il y a une seule serviette. Touchez sa case.",
  'The tick':
      "La coche",
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      "Le pion {A:de} devient vert : c'est la bonne case. La coche verte dit que la déclaration convient. Le jeu choisit ensuite {one:suivante}.",
  'A mistake, on purpose':
      "Une erreur, exprès",
  '{B} was in the Sea, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      "{B} était dans la Mer, dans la ligne 3. Mettez quand même {B} dans la ligne 1 : touchez la case éclairée.",
  'The red cross':
      "La croix rouge",
  '{B} turns red: the wrong square. It is in the Sea, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      "Le pion {B:de} devient rouge : c'est la mauvaise case. Elle est dans la Mer, donc cette déclaration a une coche. Elle n'est pas dans la ligne 3, donc l'autre a une croix rouge.",
  'Take it back':
      "Revenir en arrière",
  'Tap {B} on the [[grid|grid]] to lift {B} off again.':
      "Touchez {B} sur la [[grid|grille]] pour retirer son pion.",
  'The right square':
      "La bonne case",
  'The Sea has one square in row 3. Tap it.':
      "La Mer a une seule case dans la ligne 3. Touchez-la.",
  'Stuck?':
      "Besoin d'aide ?",
  'Tap the lamp for hints.':
      "Touchez l'ampoule pour avoir un indice.",
  'The marks':
      "Les marques",
  'A mark is a square left for {C}. The bar says why; the lamp goes on.':
      "Une marque : une case possible pour {C}. La barre dit pourquoi ; l'ampoule continue.",
  'One green mark is left. Tap it.':
      "Il reste une marque verte. Touchez-la.",
  'One more statement':
      "Une déclaration de plus",
  'The **+** on a card gives another true statement. No case needs them; they are there when you want a nudge. Tap it.':
      "Le **+** d'une carte donne une autre déclaration vraie. Aucune enquête n'en a besoin ; elles sont là quand vous voulez un coup de pouce. Touchez-le.",
  'Start again':
      "Recommencer",
  'The round arrow clears the board. Tap it.':
      "La flèche ronde vide la grille. Touchez-la.",
  'Your turn':
      "À vous",
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      "Résolvez cette enquête sans aide. {TheV} se place en dernier, sur la case qui reste.",
  // ---- lesson-03 ----
  'On and Beside':
      "Sur et à côté",
  'Objects you can be on, objects that block, and what beside means':
      "Les objets où l'on peut être, ceux qui bloquent, et le sens de « à côté »",
  'Two kinds of objects':
      "Deux sortes d'objets",
  'Some objects can hold a {one}: a bed, a rug, a chair. Others block their square: a table, a shelf. Nobody stands there.':
      "Certains objets peuvent porter {one:une} : un lit, un tapis, une chaise. D'autres bloquent leur case : une table, une étagère. Personne ne peut s'y mettre.",
  'A wide object':
      "Un objet large",
  'The bed covers two squares. Someone **on** the bed stands on one of them.':
      "Le lit couvre deux cases. Quelqu'un qui est **sur** le lit est sur l'une des deux.",
  '{A} was on the bed':
      "{A} était sur le lit",
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      "{A} est donc sur l'une de ses deux cases. Dans les deux cas, {A} est dans la ligne 1, et personne d'autre n'y est. Laissez {A} pour l'instant.",
  '{C} was on the rug':
      "{C} était sur le tapis",
  'There is one rug. Tap it.':
      "Il y a un seul tapis. Touchez-le.",
  'Beside the table':
      "À côté de la table",
  '{B} was **beside** a table: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      "{B} était **à côté** d'une table : juste à gauche, à droite, au-dessus ou en dessous, dans la [[samearea|même zone]]. Dans la Cuisine, cela fait deux cases.",
  'Not through a wall':
      "Pas à travers un mur",
  'These two squares touch the table too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      "Ces deux cases touchent aussi la table, mais elles sont dans d'autres [[area|zones]]. Il y a un mur entre les deux : ce n'est pas à côté.",
  'Not at a corner':
      "Pas par un coin",
  'These two touch the table only at a corner. Diagonals never count.':
      "Ces deux-là ne touchent la table que par un coin. Les diagonales ne comptent jamais.",
  '{C} already has row 3, so the square in row 3 is out.':
      "{C} a déjà la ligne 3, donc la case de la ligne 3 est éliminée.",
  'Now {A}':
      "Maintenant, {A}",
  '{B} has column 2, so the right half of the bed is out.':
      "{B} a la colonne 2, donc la moitié droite du lit est éliminée.",
  'One row and one column are left.':
      "Il reste une ligne et une colonne.",
  // ---- lesson-04 ----
  'Rows and Columns':
      "Lignes et colonnes",
  'Empty columns, a row that must hold someone, and clashes':
      "Les colonnes vides, une ligne qui doit contenir quelqu'un, et les conflits",
  'More columns than rows':
      "Plus de colonnes que de lignes",
  'Four rows, five columns, four {ones}. Every row holds exactly one of them and one column stays empty. The game says so above the statements.':
      "Quatre lignes, cinq colonnes, quatre {ones}. Chaque ligne en contient exactement {one:num}, et une colonne reste vide. Le jeu le dit au-dessus des déclarations.",
  '{A} was beside a barrel':
      "{A} était à côté d'un tonneau",
  'The square to its left is across a wall, so only the square above the barrel is beside it.':
      "La case à sa gauche est de l'autre côté d'un mur : seule la case au-dessus du tonneau est donc à côté de lui.",
  'Tap {sq:E3}.':
      "Touchez la case {sq:E3}.",
  'A row with one free square':
      "Une ligne avec une seule case libre",
  'Trees block row 1 except for one square. Every row holds someone, so someone is on that square, whoever it is.':
      "Des arbres bloquent la ligne 1, sauf une case. Chaque ligne contient quelqu'un, donc quelqu'un est sur cette case, peu importe qui.",
  'Who is it?':
      "Qui est-ce ?",
  'Whoever is in row 1 is the one {one} of column 3. {C} was in column 3. So it is {C}.':
      "Celui qui est dans la ligne 1 est aussi {one:seule} de la colonne 3. {C} était dans la colonne 3. C'est donc {C}.",
  'Tap {sq:C1}.':
      "Touchez la case {sq:C1}.",
  'A clash, on purpose':
      "Un conflit, exprès",
  '{B} was beside a crate: left of it, above it or right of it. Try the square above it.':
      "{B} était à côté d'une caisse : à sa gauche, au-dessus ou à sa droite. Essayez la case au-dessus.",
  'Two in one row':
      "Deux dans la même ligne",
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      "{B} et {A} sont maintenant dans la ligne 3. C'est impossible : le pion {B:de} devient rouge, c'est la mauvaise case.",
  'Tap {B} to lift {B} off.':
      "Touchez {B} pour retirer son pion.",
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the crate.":
      "La ligne 3 est celle {A:de} et la colonne 3 celle {C:de}. Il reste la case à gauche de la caisse.",
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      "Il reste la ligne 2. Les colonnes 1, 3 et 5 sont prises et une vache occupe la colonne 4.",
  'A tip for later':
      "Un conseil pour plus tard",
  'When stuck, look along rows and columns. One with a single free square must hold someone, even before you know who.':
      "Quand vous n'avancez plus, regardez le long des lignes et des colonnes. Celle qui n'a qu'une seule case libre doit contenir quelqu'un, même si vous ne savez pas encore qui.",
  // ---- lesson-05 ----
  'Edges and Corners':
      "Bords et coins",
  'Corners, edges, doors and windows, and a grid with a piece missing':
      "Les coins, les bords, les portes et les fenêtres, et une grille à laquelle il manque un morceau",
  'A piece is missing':
      "Il manque un morceau",
  'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.':
      "Cette [[grid|grille]] n'a pas de case en haut à droite. Une case qui manque n'existe pas du tout : personne ne peut s'y mettre.",
  'In front of a window':
      "Devant une fenêtre",
  '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.':
      "**Devant** une fenêtre : la fenêtre est sur un côté de la case. La seule fenêtre est sur le côté droit de la case éclairée.",
  '{C} was in front of a window.':
      "{C} était devant une fenêtre.",
  'In front of a door':
      "Devant une porte",
  'A door sits on the wall between two squares. Both are in front of it.':
      "Une porte se trouve sur le mur entre deux cases. Les deux cases sont devant elle.",
  '{B} was in front of a door, and in the Hall.':
      "{B} était devant une porte, et dans le Hall.",
  'Corners of the grid':
      "Les coins de la grille",
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      "Un **coin** a le contour de la [[grid|grille]] au-dessus ou en dessous de lui, et aussi à sa gauche ou à sa droite. La case qui manque en crée deux de plus, tout près d'elle.",
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      "{A} était dans un coin. Les colonnes 1 et 5 sont prises. Il reste un seul coin.",
  'The edge':
      "Le bord",
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      "Au **bord** veut dire qu'au moins un côté de la case est sur le contour de la [[grid|grille]].",
  'Corners of an area':
      "Les coins d'une zone",
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      "Un coin d'une [[area|zone]] a un mur au-dessus ou en dessous, et un mur à gauche ou à droite. Un mur, c'est le contour de la grille ou la limite entre deux zones.",
  'Place {D}':
      "Placez {D}",
  '{D} was in a corner of the Garden, on the edge. That makes three squares, and two of them are in column 5, which is taken.':
      "{D} était dans un coin du Jardin, au bord. Cela fait trois cases, et deux d'entre elles sont dans la colonne 5, qui est prise.",
  'Row 3 and column 2 are left.':
      "Il reste la ligne 3 et la colonne 2.",
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      "Au-dessus, en dessous, à gauche, à droite",
  'Above, below, left and right of someone, exact distances, diagonals':
      "Au-dessus, en dessous, à gauche et à droite de quelqu'un, les distances exactes, les diagonales",
  'Comparing two':
      "Comparer deux places",
  'These statements say where one {one} stood compared with another. Each word has one meaning.':
      "Ces déclarations disent où se trouvait {one:une} par rapport à {one:uneAutre}. Chaque mot a un seul sens.",
  'In a row above':
      "Dans une ligne au-dessus",
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      "{B} était **dans une ligne au-dessus** {D:de} : n'importe quelle ligne plus haut, dans n'importe quelle colonne. Cela ne veut pas dire juste au-dessus.",
  'Exactly 2 columns':
      "Exactement 2 colonnes",
  '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.':
      "**Exactement 2 colonnes à gauche** {A:de} : la colonne est fixée, la ligne est libre.",
  'Same diagonal':
      "Même diagonale",
  'On the **same diagonal**: as many rows apart as columns apart.':
      "Sur la **même diagonale** : autant de lignes d'écart que de colonnes d'écart.",
  'Start with {C}':
      "Commencez par {C}",
  '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.':
      "{C} était dans un coin. {A} était une ligne en dessous {C:de}, et à sa gauche. Donc {C} n'est ni dans la ligne du bas, ni dans la colonne 1.",
  'One corner is left.':
      "Il reste un seul coin.",
  "{A}'s row":
      "La ligne {A:de}",
  'Exactly one row below {C}: {A} is in row 2.':
      "Exactement une ligne en dessous {C:de} : {A} est dans la ligne 2.",
  "{B}'s row":
      "La ligne {B:de}",
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      "{B} est 2 colonnes à gauche {A:de} et sur sa diagonale, donc aussi à 2 lignes d'écart. Aucune ligne n'est 2 lignes au-dessus de la ligne 2. {B} est dans la ligne 4.",
  "{D}'s row":
      "La ligne {D:de}",
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      "{D} était en dessous {A:de}, et {B} était au-dessus {D:de}. Seule la ligne 5 est en dessous de la ligne 4.",
  "{A}'s column":
      "La colonne {A:de}",
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      "{B} est 2 colonnes à gauche, {D} est à droite, et la colonne 5 est celle {C:de}. Il reste les colonnes 3 et 4 de la ligne 2.",
  'From column 4, {D} would need column 5, which is taken.':
      "Depuis la colonne 4, il faudrait à {D} la colonne 5, qui est prise.",
  'Two columns left of {A}, in row 4.':
      "Deux colonnes à gauche {A:de}, dans la ligne 4.",
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      "À droite {A:de}, dans la ligne 5 : colonne 4 ou 5, et la colonne 5 est prise.",
  // ---- lesson-07 ----
  'Not, Or, Only':
      "Pas, ou, le seul",
  'Not, either-or, the only one, and an object in the same row':
      "« Pas », « ou », « le seul », et un objet dans la même ligne",
  'The only one':
      "Le seul",
  '{B} was the **only** {one} on a chair. That is true of {B} and false of everybody else, {V} included.':
      "{B} était **{B:leSeul}** à être sur une chaise. C'est vrai pour {B} et faux pour tous les autres, y compris {V}.",
  '{B} was **not** in the Garden. That rules out the chair in the Garden.':
      "{B} n'était **pas** dans le Jardin. Cela élimine la chaise du Jardin.",
  'In the same row':
      "Dans la même ligne",
  '{C} had a table **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only table is in row 1.':
      "{C} avait une table **dans sa ligne** : quelque part dans la même ligne, à n'importe quelle distance. Les murs ne comptent pas. La seule table est dans la ligne 1.",
  '{C} was **not** in the Living Room, and the table itself blocks its square.':
      "{C} n'était **pas** dans le Salon, et la table elle-même bloque sa case.",
  'One of two areas':
      "L'une de deux zones",
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      "{A} était dans la Cuisine **ou** dans le Jardin. La déclaration ne dit pas laquelle des deux. Les autres déclarations le diront.",
  'The Kitchen?':
      "La Cuisine ?",
  "One of these is in {C}'s column. The other is beside the table, and {A} was **not** beside a table.":
      "L'une de ces cases est dans la colonne {C:de}. L'autre est à côté de la table, et {A} n'était **pas** à côté d'une table.",
  'So the Garden':
      "Donc le Jardin",
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The chair is out too: only {B} was on a chair.":
      "La colonne 1 est celle {C:de}. La ligne 3 et la colonne 4 sont celles {B:de}. La chaise est éliminée aussi : {B} était {B:leSeul} à être sur une chaise.",
  'One square of the Garden is left.':
      "Il reste une seule case du Jardin.",
  'Row 2 and column 2 are left.':
      "Il reste la ligne 2 et la colonne 2.",
  // ---- lesson-08 ----
  'Company':
      "En compagnie",
  'Alone, alone with, exactly one other, and how the silent one counts':
      "Seul, seul avec, exactement un autre, et comment compte celui qui ne dit rien",
  'These statements count who shared an [[area|area]]. Everyone counts, {V} too.':
      "Ces déclarations comptent qui était dans la même [[area|zone]]. Tout le monde compte, {V} aussi.",
  'Alone':
      "Seul",
  '**Alone**: nobody else was in that [[area|area]], not even {V}.':
      "**Seul** : personne d'autre n'était dans cette [[area|zone]], même pas {V}.",
  'Alone with':
      "Seul avec",
  '**Alone with** {C}: the [[area|area]] held exactly those two.':
      "**Seul avec** {C} : la [[area|zone]] contenait exactement ces deux-là.",
  'Exactly 1 other':
      "Exactement 1 autre",
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking.':
      "**Exactement 1 autre** : comptez tout le monde dans la [[area|zone]], sauf celui qui parle.",
  '{D} gives a row and a column. They meet on one square.':
      "{D} donne une ligne et une colonne. Elles se croisent sur une seule case.",
  '{B} and {C} share an area':
      "{B} et {C} sont dans la même zone",
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Pool fits, on these two squares.":
      "{B} est dans la colonne 3 et {C} dans la colonne 1, dans la même [[area|zone]], dans des lignes différentes, et la ligne 3 est celle {D:de}. Seule la Piscine convient, sur ces deux cases.",
  'Column 3 of the Pool.':
      "La colonne 3 de la Piscine.",
  "Column 1 of the Pool, not in {B}'s row.":
      "La colonne 1 de la Piscine, pas dans la ligne {B:de}.",
  '{A} was alone, in row 5':
      "{A} était seul{A:e}, dans la ligne 5",
  'Columns 1, 3 and 4 are taken. Column 5 is in the Terrace there, where {D} is: not alone. That leaves column 2.':
      "Les colonnes 1, 3 et 4 sont prises. Dans cette ligne, la colonne 5 est sur la Terrasse, où se trouve {D} : pas seul{A:e}. Il reste la colonne 2.",
  'Tap {sq:B5}.':
      "Touchez la case {sq:B5}.",
  'Row 4 and column 5 are left.':
      "Il reste la ligne 4 et la colonne 5.",
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      "{TheV} partage sa [[area|zone]] avec exactement {one:une}. Donc {V} n'est jamais dans la zone de quelqu'un qui était seul, ou seul avec quelqu'un d'autre.",
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      "Chapeaux, lunettes et comptes",
  'Hats and glasses, {men} and {women}, and statements about everyone':
      "Les chapeaux et les lunettes, les {ones:hommes} et les {ones:femmes}, et les déclarations sur tout le monde",
  'Hats and glasses':
      "Chapeaux et lunettes",
  'Some {ones} wear a hat or glasses. It shows on the token and on the card. It matters only when a statement names it.':
      "{ones:Certaines} portent un chapeau ou des lunettes. Cela se voit sur le pion et sur la carte. Cela ne compte que si une déclaration en parle.",
  'Statements about everyone':
      "Déclarations sur tout le monde",
  'The statements above the cards belong to nobody. They are true of the whole case.':
      "Les déclarations au-dessus des cartes ne sont à personne. Elles sont vraies pour toute l'enquête.",
  'Everyone with a hat':
      "Tous ceux qui ont un chapeau",
  '{A} and {D} wear hats, so both were on the edge. {D} was in column 4: at its top or at its bottom.':
      "{A} et {D} portent un chapeau : les deux étaient donc au bord. {D} était dans la colonne 4 : tout en haut ou tout en bas.",
  '{B} is in column 5':
      "{B} est dans la colonne 5",
  '{B} was in the Bar. Column 4 belongs to {D}, so {B} is in column 5.':
      "{B} était au Bar. La colonne 4 est celle {D:de}, donc {B} est dans la colonne 5.",
  '{A}':
      "{A}",
  "{A} was in a corner, and column 5 is {B}'s. That leaves the corners of column 1.":
      "{A} était dans un coin, et la colonne 5 est celle {B:de}. Il reste les coins de la colonne 1.",
  'Column 2':
      "La colonne 2",
  'Columns 1, 3, 4 and 5 each have their {one}. So {V} is in column 2.':
      "Les colonnes 1, 3, 4 et 5 ont déjà chacune quelqu'un. Donc {V} est dans la colonne 2.",
  'Two on a chair':
      "Deux sur une chaise",
  'Exactly **2** {ones} were on a chair. {A} and {D} cannot reach one. Three chairs are left, in the Lobby, the Bar and the Garden; exactly two of them were used.':
      "Exactement **2** {ones} étaient sur une chaise. {A} et {D} ne peuvent en atteindre aucune. Il reste trois chaises, dans le Hall, le Bar et le Jardin ; exactement deux d'entre elles étaient prises.",
  'Suppose {V} is on the Lobby chair':
      "Et si {V} était sur la chaise du Hall ?",
  "Then one {one} shares the Lobby with {V}. Not {A}: {A}'s statement allows no other {man} with {A}, and {V} is a {man}. So it would be {C}.":
      "Alors {one:une} partage le Hall avec {V}. Pas {A} : la déclaration {A:de} n'admet aucun autre {one:homme} avec {A}, et {V} est un {one:homme}. Ce serait donc {C}.",
  'That cannot be':
      "C'est impossible",
  "Then {C} is in the Lobby, not on the Garden chair, and {B} cannot be on the Bar chair, in {V}'s row. One chair in use, not two. So {V} is not on that chair.":
      "Alors {C} est dans le Hall, pas sur la chaise du Jardin, et {B} ne peut pas être sur la chaise du Bar, dans la ligne {V:de}. Une seule chaise est prise, pas deux. Donc {V} n'est pas sur cette chaise.",
  'So the other two chairs are both used.':
      "Donc les deux autres chaises sont prises toutes les deux.",
  'The chair in the Garden.':
      "La chaise du Jardin.",
  'Exactly 1 other {man}':
      "Exactement 1 {one:homme}",
  '{Men} count, {V} too. {D} is never in the Garden, so the {man} with {C} is {V}. An [[area|area]] with {V} holds two, so {A} is not there.':
      "Les {ones:hommes} comptent, {V} aussi. {D} n'est jamais dans le Jardin, donc {one:lHomme} avec {C}, c'est {V}. Dans une [[area|zone]] où se trouve {V}, ils sont deux, donc {A} n'y est pas.",
  'Not the bottom corner, which is in the Garden.':
      "Pas le coin du bas, qui est dans le Jardin.",
  "The top of column 4 is in {A}'s row.":
      "Le haut de la colonne 4 est dans la ligne {A:de}.",
  'Column 2, and row 3 is the row left.':
      "La colonne 2, et la ligne 3 est la ligne qui reste.",
  // ---- lesson-10 ----
  'Two Grids':
      "Deux grilles",
  'Two grids, the same grid, the same position on another grid':
      "Deux grilles, la même grille, la même position sur une autre grille",
  'Two grids':
      "Deux grilles",
  'This case has [[twogrids|two grids]]. One {one} per row and column holds **inside each grid**. A row of the Cabin has nothing to do with a row of the Yard.':
      "Cette enquête a [[twogrids|deux grilles]]. La règle « {one:une} par ligne et par colonne » vaut **dans chaque grille**. Une ligne de la Cabane n'a rien à voir avec une ligne de la Cour.",
  'Its own numbers':
      "Ses propres numéros",
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      "Chaque [[grid|grille]] a ses propres lignes et colonnes, numérotées à partir de 1 : une déclaration dit donc de quelle grille elle parle. Chacun peut être sur l'une ou l'autre grille.",
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      "{A} était dans la Cuisine, dans un coin de la [[grid|grille]]. La Cuisine en a un seul.",
  "{B} was on the bed, in column 3 of the Cabin: row 1 or row 2. Row 1 there is {A}'s.":
      "{B} était sur le lit, dans la colonne 3 de la Cabane : ligne 1 ou ligne 2. Là, la ligne 1 est celle {A:de}.",
  'Same position':
      "Même position",
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      "**Même position**, sur une [[twogrids|autre grille]] : la même ligne et la même colonne. {B} est sur la case {sq:1:C2}, donc {D} est sur la case {sq:2:C2}.",
  'Tap {sq:2:C2}.':
      "Touchez la case {sq:2:C2}.",
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 of the Cabin are taken.':
      "{C} était sur la [[twogrids|même grille]] {A:que}, dans la ligne 3. Les colonnes 1 et 3 de la Cabane sont prises.",
  'Place {E}':
      "Placez {E}",
  "{E} was on the Yard [[grid|grid]], in column 2. Row 2 is {D}'s and a tree blocks row 3.":
      "{E} était sur la [[grid|grille]] Cour, dans la colonne 2. La ligne 2 est celle {D:de} et un arbre bloque la ligne 3.",
  'The Cabin is full: three rows, three {ones}. In the Yard, row 3 and column 1 are left.':
      "La Cabane est pleine : trois lignes, trois {ones}. Dans la Cour, il reste la ligne 3 et la colonne 1.",
  'Another area':
      "Une autre zone",
  'The Yard has two [[area|areas]]. {D} was in the Shed, so only {E} was with {V} in the Garden.':
      "La Cour a deux [[area|zones]]. {D} était dans l'Abri, donc seul{E:e} {E} était avec {V} dans le Jardin.",
  // ---- lesson-11 ----
  'Looking and Steps':
      "Voir et compter les pas",
  'Seeing an object, steps apart, an object on two sides, more in one area':
      "Voir un objet, les pas d'écart, un objet sur deux côtés, plus de monde dans une zone",
  '{D} was on a bench. There is one.':
      "{D} était sur un banc. Il y en a un seul.",
  'On exactly 2 sides':
      "Sur exactement 2 côtés",
  '{C} had a tree on **exactly 2 sides**: two of the four squares around hold a tree, in the [[samearea|same area]]. Only one square has a tree above and a tree below.':
      "{C} avait un arbre sur **exactement 2 côtés** : deux des quatre cases autour contiennent un arbre, dans la [[samearea|même zone]]. Une seule case a un arbre au-dessus et un arbre en dessous.",
  'Tap {sq:E2}.':
      "Touchez la case {sq:E2}.",
  'Seeing':
      "Voir",
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these four squares it is.':
      "**Voir** une fontaine : regardez tout droit vers le haut, le bas, la gauche ou la droite. Le premier objet rencontré est une fontaine. Depuis ces quatre cases, c'est le cas.",
  'What stops the view':
      "Ce qui arrête le regard",
  'A wall stops the view, unless it has a door or window there. Any object stops it too. {Ones} do not.':
      "Un mur arrête le regard, sauf s'il a une porte ou une fenêtre à cet endroit. Tout objet l'arrête aussi. {ones:Les} ne l'arrêtent pas.",
  'Where {A} was':
      "Où était {A}",
  "The fourth, in row 2, is in {C}'s row. {B} was **above** and to the right of {A}, so {A} is not in row 1 either.":
      "La quatrième, dans la ligne 2, est dans la ligne {C:de}. {B} était **au-dessus** et à droite {A:de}, donc {A} n'est pas non plus dans la ligne 1.",
  'Tap {sq:B3}.':
      "Touchez la case {sq:B3}.",
  'Steps':
      "Les pas",
  '**3 steps**: rows apart plus columns apart make 3. Above and to the right of {A}, that makes two squares.':
      "**3 pas** : les lignes d'écart plus les colonnes d'écart font 3. Au-dessus et à droite {A:de}, cela fait deux cases.",
  "The one in row 2 is in {C}'s row.":
      "Celle de la ligne 2 est dans la ligne {C:de}.",
  'Row 5 and column 1 are left.':
      "Il reste la ligne 5 et la colonne 1.",
  'More in one area':
      "Plus de monde dans une zone",
  'The statement about everyone checks out: 2 in the Park, 1 in the Square. Such a statement can also be the one that decides.':
      "La déclaration sur tout le monde se vérifie : 2 au Parc, 1 sur la Place. Une telle déclaration peut aussi être celle qui décide.",
  // ---- lesson-12 ----
  'No Touching':
      "Sans voisin",
  'A case with its own rule: nobody next to anybody':
      "Une enquête avec sa propre règle : {one:personne} sur une case voisine d'un autre",
  'A rule for this case':
      "Une règle pour cette enquête",
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**.':
      "Une enquête peut avoir sa propre règle, affichée au-dessus des déclarations. Ici, {one:personne} n'était sur une case voisine d'un autre, **même pas en diagonale**.",
  '{D} and {A}':
      "{D} et {A}",
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      "{D} était exactement 1 colonne à droite {A:de}. Donc {A} est dans un coin de la colonne 1, pas de la colonne 5, et {D} est dans la colonne 2. La Gare y a une seule case.",
  'Tap {sq:B4}.':
      "Touchez la case {sq:B4}.",
  'Crossed out all round':
      "Barré tout autour",
  'The game also crosses out every square that touches {D}, corners included.':
      "Le jeu barre aussi toutes les cases qui touchent celle {D:de}, même par un coin.",
  'The bottom corner touches {D} at a corner.':
      "Le coin du bas touche la case {D:de} par un coin.",
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      "{B} était au Parc. Trois cases du Parc touchent celle {A:de}, et une autre est dans la ligne {A:de}.",
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      "{C} était sur la Route. Les lignes 1 et 2 sont prises. Dans la ligne 3, la colonne 3 est celle {B:de} et la colonne 4 touche sa case.",
  'Row 5 and column 4 are left, and that square touches nobody.':
      "Il reste la ligne 5 et la colonne 4, et cette case ne touche personne.",
  // ---- lesson-13 ----
  'One Liar':
      "Un menteur",
  'A case with its own rule: one statement is false':
      "Une enquête avec sa propre règle : une déclaration est fausse",
  'One liar':
      "Un seul mensonge",
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      "La règle de cette enquête : exactement **une** déclaration est fausse. Toutes les autres sont vraies.",
  'Two that cannot both be true':
      "Deux qui ne peuvent pas être vraies ensemble",
  '{A} says: in row 1, and on a chair. Row 1 has no chair. One of the two is the lie.':
      "{A} dit : dans la ligne 1, et sur une chaise. La ligne 1 n'a pas de chaise. L'une des deux déclarations est le mensonge.",
  'So the others are true':
      "Donc les autres sont vraies",
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      "Il n'y a qu'un seul mensonge, et il vient {A:de}. Tout ce que disent {B} et {C} est vrai.",
  'In the Hall, in a corner of the [[grid|grid]].':
      "Dans le Hall, dans un coin de la [[grid|grille]].",
  'Beside a tree, in row 2.':
      "À côté d'un arbre, dans la ligne 2.",
  'Which one is the lie?':
      "Où est le mensonge ?",
  "The chairs: one is in {C}'s row and the other in {B}'s row. {A} was on neither. The chair is the lie.":
      "Les chaises : l'une est dans la ligne {C:de} et l'autre dans la ligne {B:de}. {A} n'était sur aucune des deux. La chaise est le mensonge.",
  'So row 1 is true. Columns 1 and 3 are taken and a tree blocks column 4.':
      "Donc la ligne 1 est vraie. Les colonnes 1 et 3 sont prises et un arbre bloque la colonne 4.",
  'Row 3 and column 4 are left.':
      "Il reste la ligne 3 et la colonne 4.",
  'When you are stuck':
      "Quand vous n'avancez plus",
  'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.':
      "Commencez par celui qui a le moins de cases possibles. Relisez chaque mot. Regardez le long des lignes et des colonnes. Ou demandez un indice.",
  // ---- lesson-14 (agent draft, 2026-12-02) ----
  'Two in Two Columns':
      "Deux dans deux colonnes",
  'Two who fill two columns, and a row only one can reach':
      "Deux qui remplissent deux colonnes, et une ligne qu'un seul peut atteindre",
  'Chairs and rugs':
      "Chaises et tapis",
  '{A} was on a chair and {B} on a rug. There are two of each, and all four are in columns 1 and 2.':
      "{A} était sur une chaise et {B} sur un tapis. Il y en a deux de chaque, et les quatre sont dans les colonnes 1 et 2.",
  'Two {ones}, two columns':
      "Deux {ones}, deux colonnes",
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      "Quelles que soient leurs cases, {A} et {B} remplissent les colonnes 1 et 2, une colonne chacun. Personne d'autre ne peut être dans ces deux colonnes.",
  'Only one can reach row 4':
      "Un seul peut atteindre la ligne 4",
  'Every row holds someone. In row 4, trees and a table leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no rug there. It is {A}.':
      "Chaque ligne contient quelqu'un. Dans la ligne 4, des arbres et une table laissent deux cases, toutes deux dans les colonnes 1 et 2. C'est donc {A} ou {B}, et {B} n'a pas de tapis là. C'est {A}.",
  'The chair in row 4.':
      "La chaise de la ligne 4.",
  "Column 2 is {A}'s now. {B} takes the rug in column 1.":
      "La colonne 2 est maintenant celle {A:de}. {B} prend le tapis de la colonne 1.",
  'Beside a tree':
      "À côté d'un arbre",
  "{D} was beside a tree. Three squares of the Garden are beside one, and two of them are in {B}'s row.":
      "{D} était à côté d'un arbre. Trois cases du Jardin sont à côté d'un arbre, et deux d'entre elles sont dans la ligne {B:de}.",
  'Tap the one in row 3.':
      "Touchez celle de la ligne 3.",
  'One free square':
      "Une seule case libre",
  "Row 2 must hold someone too. The table, columns 1 and 2 and {D}'s column leave one square. Someone stands there, even before you know who.":
      "La ligne 2 doit aussi contenir quelqu'un. La table, les colonnes 1 et 2 et la colonne {D:de} ne laissent qu'une case. Quelqu'un s'y trouve, même si vous ne savez pas encore qui.",
  '{C} was on the edge, and the free square of row 2 is not. So it waits for {V}, and column 4 is taken. {C} has one square left in the Kitchen.':
      "{C} était au bord de la grille, et la case libre de la ligne 2 n'y est pas. Elle attend donc {V}, et la colonne 4 est prise. Il ne reste à {C} qu'une case dans la Cuisine.",
  '{TheV} goes on the free square of row 2.':
      "{TheV} va sur la case libre de la ligne 2.",
  'Rows and columns that are full':
      "Des lignes et des colonnes pleines",
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      "Deux {ones} qui ne peuvent être que dans les deux mêmes colonnes les occupent toutes les deux. De même pour deux dans deux lignes, ou trois dans trois. Personne d'autre n'y a sa place.",
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      "Cases croisées",
  'Crossing squares: where nobody else can be':
      "Les cases croisées : là où personne d'autre ne peut être",
  '{C} was on a rug. There is one.':
      "{C} était sur un tapis. Il y en a un seul.",
  'Two chairs':
      "Deux chaises",
  '{A} was on a chair. The two chairs are in different rows and different columns.':
      "{A} était sur une chaise. Les deux chaises sont dans des lignes différentes et dans des colonnes différentes.",
  'Crossing squares':
      "Cases croisées",
  "Picture the chairs as two corners of a rectangle. The other two corners share a row or a column with both chairs. Whichever chair is {A}'s, nobody else can stand on them.":
      "Imaginez les chaises comme deux coins d'un rectangle. Les deux autres coins partagent une ligne ou une colonne avec chacune des chaises. Quelle que soit la chaise {A:de}, personne d'autre ne peut se mettre sur ces coins.",
  '{B} was on a sofa':
      "{B} était sur un canapé",
  "One sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      "Un canapé est dans la ligne 1, l'autre dans la colonne 5. La colonne {C:de} élimine une case du premier : il reste trois cases pour {B}.",
  'One square lines up with all':
      "Une case alignée avec toutes",
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      "Le coin en haut à droite est dans la ligne 1 et dans la colonne 5 : il partage une ligne avec les trois cases qui restent pour {B}. Où que soit {B}, personne d'autre ne peut être dans ce coin.",
  '{D} was in a corner. A plant fills one, and the last two steps ruled out two more.':
      "{D} était dans un coin. Une plante en occupe un, et les deux étapes précédentes en ont éliminé deux autres.",
  "The chair in row 5 is in {D}'s row.":
      "La chaise de la ligne 5 est dans la ligne {D:de}.",
  "Column 5 is {D}'s, so {B} is on the sofa in row 1, on the square that is left.":
      "La colonne 5 est celle {D:de} : {B} est donc sur le canapé de la ligne 1, sur la case qui reste.",
  'Squares nobody else can take':
      "Des cases que personne d'autre ne peut prendre",
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      "Quand chaque case qui reste pour quelqu'un partage une ligne ou une colonne avec une même case, personne d'autre ne peut être sur celle-ci. Un indice éclaire aussi ces cases.",
};
