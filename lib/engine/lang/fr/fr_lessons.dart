/// French: the lessons. Keyed by the English line, exactly as
/// tool/write_lessons.py has it, placeholders included; a line that reads
/// differently in one lesson gets a second entry keyed
/// `lesson-03|the line`. A test fails when a line is missing here or is
/// no longer a line of the lessons.
///
/// The placeholders and their French forms (fr_ui.dart, `lessonWord`):
///
/// - `{A}`: a name, "le Père Noël" with its article at Christmas.
///   `{A:Le}`: the same at the start of a sentence, "Le Père Noël" (owner,
///   2026-12-06 (review walkthrough): Santa and Mrs Claus are {A} and {B}
///   in the Christmas telling, and take "le", "la" in a sentence).
///   `{A:de}`: "d'Anna", "de Ben", "du Père Noël". `{A:que}`: "qu'Anna".
///   `{A:e}`: the ending of a word that agrees with A ("seul{A:e}").
///   `{A:leSeul}`: "le seul", "la seule".
/// - `{V}`, `{TheV}`: "le rubis", "la souris", "l'étoile".
///   `{V:de}`: "du rubis", "du cadeau".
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
      "Le but, la grille, les cartes et comment placer tout le monde",
  'The scene':
      "Les lieux",
  "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.":
      "C'est ici que {V} a disparu. Des murs épais partagent les cases en [[area|zones]]. Le nom de chaque zone est écrit sur une étiquette.",
  'The cards':
      "Les cartes",
  "Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.":
      // No comma before "et" (Gemini review; ChatGPT reworded it; 2026-12-06).
      "Tous ceux qui étaient là ont une carte. Ce que dit une carte est vrai et vous indique où se trouvait {one:la} qui y figure.",
  'Your goal':
      "Votre but",
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.":
      "Trouvez la case de chacun. {one:UneSeule} était dans une [[area|zone]] avec {V}, et personne d'autre : c'est {culprit}.",
  '{A} was on a stool':
      "{A:Le} était sur un tabouret",
  "**On** an object means being on the square that holds it. This scene has one stool, in the Kitchen.":
      "**Sur** un objet veut dire sur la case où se trouve cet objet. Ici, il y a un seul tabouret, dans la Cuisine.",
  'Place {A}':
      "Placez {A}",
  "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.":
      "La carte {A:de} est entourée d'un trait épais : la prochaine case que vous touchez sera pour {A}. Touchez le tabouret.",
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'At most one per row and column':
      "Au plus un par ligne et par colonne",
  "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.":
      "Jamais deux dans la même ligne, ni dans la même colonne. Personne d'autre ne peut être dans la ligne ou la colonne {A:de} : le jeu barre donc ces cases.",
  'Squares have names':
      "Les cases ont un nom",
  'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.':
      "Les colonnes et les lignes ont des numéros : les colonnes à partir de la gauche, les lignes à partir du haut. {A:Le} est sur la case **{sq:B2}**.",
  'Beside the flower bush':
      "À côté de l'arbuste à fleurs",
  '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.':
      "**À côté** veut dire juste au-dessus, en dessous, à gauche ou à droite, dans la [[samearea|même zone]]. Trois cases sont à côté de l'arbuste à fleurs.",
  'Place {B}':
      "Placez {B}",
  '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.':
      "{B:Le} était à côté d'un arbuste à fleurs et dans la **ligne 1**. Une seule des trois cases est dans la ligne 1.",
  'Place {C}':
      "Placez {C}",
  '{C} was in the Hall, in column 3. The Hall has one square in column 3.':
      "{C} était dans l'Entrée, dans la colonne 3. L'Entrée a une seule case dans la colonne 3.",
  '{TheV}':
      "{TheV}",
  'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.':
      "Personne ne dit où était {V}. Placez d'abord tous les autres : {V} prend la case qui reste.",
  'The last square':
      "La dernière case",
  "Row 3 and column 1 are still free. They meet on one square.":
      "La ligne 3 et la colonne 1 sont encore libres. Elles se croisent sur une seule case.",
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
      "La carte à la bordure épaisse est **choisie** : la prochaine case que vous touchez sera pour son pion.",
  'Choose someone else':
      "Choisir quelqu'un d'autre",
  "You can place them in any order. Tap {C}'s card to select it.":
      "Vous pouvez les placer dans l'ordre que vous voulez. Touchez la carte {C:de} pour la choisir.",
  'And back':
      "Et retour",
  "Tap {A}'s card.":
      "Touchez la carte {A:de}.",
  '{A} was on a towel':
      "{A:Le} était sur une serviette",
  'There is one towel. Tap its square.':
      "Il y a une seule serviette. Touchez sa case.",
  'The tick':
      "La coche",
  '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.':
      "{A:Le} passe au vert : c'est la bonne case. La coche verte dit que la déclaration convient. Le jeu choisit ensuite {one:suivante}.",
  'A mistake, on purpose':
      "Une erreur, exprès",
  '{B} was in the Hills, in row 3. Put {B} in row 1 anyway: tap the lit square.':
      '{B:Le} était dans les Collines, dans la ligne 3. Mettez quand même {B} dans la ligne 1 : touchez la case éclairée.',
  'The red cross':
      "La croix rouge",
  '{B} turns red: the wrong square. That square is in the Hills, so that statement has a tick. It is not in row 3, so that one has a red cross.':
      "{B:Le} passe au rouge : c'est la mauvaise case. Cette case est dans les Collines, donc la déclaration sur les Collines a une coche. Cette case n'est pas dans la ligne 3, donc la déclaration sur la ligne 3 a une croix rouge.",
  'Take it back':
      "Revenir en arrière",
  "Tap {B} on the [[grid|grid]] to lift {B:him} off again.":
      "Touchez {B} sur la [[grid|grille]] pour l'enlever.",
  'The right square':
      "La bonne case",
  'The Hills have one square in row 3. Tap it.':
      'Les Collines ont une seule case dans la ligne 3. Touchez-la.',
  'Stuck?':
      "Besoin d'aide ?",
  'Tap the lightbulb at the top for hints.':
      "Touchez l'ampoule en haut pour avoir un indice.",
  'The marks':
      "Les marques",
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'A mark is a square left for {C}. The hint says why. Tap Next.':
      // ChatGPT + Gemini (second opinion), 2026-12-06: "Chaque marque
      // montre", the button in « »; "L'indice", not Gemini's "La barre", as
      // the English of the same day ("The hint says why").
      "Chaque marque montre une case possible pour {C}. L'indice explique pourquoi. Touchez « Suivant ».",
  'One green mark is left. Tap it.':
      "Il reste une marque verte. Touchez-la.",
  'One more statement':
      "Une déclaration de plus",
  'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.':
      "L'ampoule sur une carte ne donne pas accès à l'indice : elle révèle une déclaration vraie de plus. Vous pouvez résoudre chaque enquête sans ces déclarations ; elles sont là si vous voulez un peu d'aide. Touchez l'ampoule.",
  'Start again':
      "Recommencer",
  'The round arrow clears the board. Tap it.':
      "La flèche ronde vide la grille. Touchez-la.",
  "On your own":
      "Par vous-même",
  'Solve this case on your own. {TheV} goes last, on the square that is left.':
      "Résolvez cette enquête vous-même. {TheV} se place en dernier, sur la case qui reste.",
  // ---- lesson-03 ----
  'On and Beside':
      "Sur et à côté",
  'Objects you can be on, objects that block, and what beside means':
      // Within the 60 of a subtitle (ChatGPT + Gemini review, 2026-12-06).
      "Être sur un objet, cases bloquées et sens de « à côté »",
  'Two kinds of objects':
      "Deux sortes d'objets",
  'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square: a fireplace, a potted plant. No {one} can be there.':
      "On peut être sur certains objets : un lit, un tapis rond, un tabouret. D'autres bloquent leur case : une cheminée, une plante en pot. {one:Aucun} ne peut y être.",
  // "{one:Aucun}" above: "No {one}", so "Aucun chat" to the cats (ChatGPT +
  // Gemini review, 2026-12-06; "Personne" in every story until then).
  'A wide object':
      "Un objet large",
  "The bed covers two squares. Whoever is **on** the bed is on one of them.":
      "Le lit couvre deux cases. Quelqu'un qui est **sur** le lit est sur l'une des deux.",
  '{A} was on the bed':
      "{A:Le} était sur le lit",
  'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.':
      "{A:Le} est donc sur l'une de ses deux cases. Dans les deux cas, {A} est dans la ligne 1, et personne d'autre n'y est. Laissez {A} pour l'instant.",
  '{C} was on the round rug':
      "{C} était sur le tapis rond",
  'There is one round rug. Tap it.':
      "Il y a un seul tapis rond. Touchez-le.",
  'Beside the fireplace':
      'À côté de la cheminée',
  '{B} was **beside** a fireplace: directly left, right, above or below it, in the [[samearea|same area]]. In the Kitchen that makes two squares.':
      "{B:Le} était **à côté** d'une cheminée : juste à gauche, à droite, au-dessus ou en dessous, dans la [[samearea|même zone]]. Dans la Cuisine, cela fait deux cases.",
  'Not through a wall':
      "Pas à travers un mur",
  'These two squares touch the fireplace too, but they are in other [[area|areas]]. A wall is in between: not beside.':
      "Ces deux cases touchent aussi la cheminée, mais elles sont dans d'autres [[area|zones]]. Un mur les sépare de la cheminée : elles ne sont donc pas à côté de la cheminée.",
  'Not at a corner':
      "Pas par un coin",
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'These two touch the fireplace only at a corner. For beside, diagonals never count.':
      'Ces deux-là ne touchent la cheminée que par un coin. Pour « à côté », les diagonales ne comptent jamais.',
  '{C} already has row 3, so the square in row 3 is out.':
      "{C} est déjà dans la ligne 3, donc la case de la ligne 3 est éliminée.",
  'Now {A}':
      "Maintenant, {A}",
  '{B} has column 2, so the right half of the bed is out.':
      "{B:Le} est dans la colonne 2, donc la moitié droite du lit est éliminée.",
  'One row and one column are left.':
      "Il reste une ligne et une colonne.",
  // ---- lesson-04 ----
  'Rows and Columns':
      "Lignes et colonnes",
  'Empty columns, a row that must hold someone, and clashes':
      // Within 60 (ChatGPT + Gemini review, 2026-12-06).
      "Colonnes vides, une ligne forcément occupée et conflits",
  'More columns than rows':
      "Plus de colonnes que de lignes",
  "Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.":
      "Quatre lignes, cinq colonnes, trois {ones} et {V}. Chaque ligne contient exactement l'un d'entre eux, et une colonne reste vide.",
  // "l'un d'entre eux" above (Gemini review; ChatGPT reworded it; 2026-12-06).
  'Above the statements':
      'Au-dessus des déclarations',
  'The game tells you this here, above the statements.':
      'Le jeu vous le dit ici, au-dessus des déclarations.',
  '{A} was beside a pig':
      "{A:Le} était à côté d'un cochon",
  'The square to its left is across a wall, so only the square above the pig is beside it.':
      "La case à sa gauche est de l'autre côté d'un mur : seule la case au-dessus du cochon est donc à côté de lui.",
  'Tap {sq:E3}.':
      "Touchez la case {sq:E3}.",
  'A row with one free square':
      // Within 30, "libre" kept (ChatGPT + Gemini (second opinion), 2026-12-06).
      "Ligne à une seule case libre",
  'Berry bushes and cows block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.':
      "Des buissons à baies et des vaches bloquent toutes les cases de la ligne 1 sauf une. Chaque ligne contient quelqu'un ou {V} : quelqu'un ou {V} est donc sur cette case.",
  'Who is it?':
      "Qui est-ce ?",
  "Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.":
      "Celui qui est dans la ligne 1 est le seul de la colonne 3. {C} était dans la colonne 3 : c'est donc {C}.",
  'Tap {sq:C1}.':
      "Touchez la case {sq:C1}.",
  'A clash, on purpose':
      "Un conflit, exprès",
  '{B} was beside a well: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.':
      "{B:Le} était à côté d'un puits : à sa gauche, au-dessus ou à sa droite. La case au-dessus est barrée, mais touchez-la quand même.",
  'Two in one row':
      "Deux dans la même ligne",
  '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.':
      "{B:Le} et {A} sont maintenant dans la ligne 3. C'est impossible : {B} passe au rouge, c'est la mauvaise case.",
  "Tap {B} to lift {B:him} off.":
      "Touchez {B} pour l'enlever.",
  "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the well.":
      'La ligne 3 est celle {A:de} et la colonne 3 celle {C:de}. Il reste la case à gauche du puits.',
  'Row 2 is left. Columns 1, 3 and 5 are taken and a cow stands in column 4.':
      "Il reste la ligne 2. Les colonnes 1, 3 et 5 sont prises et une vache bloque la case de la colonne 4.",
  'A tip for later':
      "Un conseil pour plus tard",
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.':
      "Quand vous n'avancez plus, regardez le long des lignes qui doivent contenir quelqu'un. Si l'une n'a qu'une seule case libre, quelqu'un, ou {V}, s'y trouve, même si vous ne savez pas encore qui.",
  // ---- lesson-05 ----
  'Edges and Corners':
      "Bords et coins",
  'Corners, edges, doors and windows, and a grid with a square missing':
      // Within 60 (ChatGPT + Gemini review, 2026-12-06).
      'Coins, bords, portes, fenêtres et case manquante',
  'A square is missing':
      'Il manque une case',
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
  'The edge':
      "Le bord",
  'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].':
      "Au **bord** veut dire qu'au moins un côté de la case est sur le contour de la [[grid|grille]].",
  '{B} was in front of a door, and on the edge. Only one of the two squares is.':
      // Not "l'est" after "au bord" (ChatGPT + Gemini (second opinion), 2026-12-06).
      "{B:Le} était devant une porte et au bord de la grille. Une seule des deux cases est au bord.",
  'Corners of the grid':
      "Les coins de la grille",
  'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.':
      "Un **coin** touche le contour de la [[grid|grille]] en haut ou en bas, et aussi à gauche ou à droite. La case qui manque en crée deux de plus, à côté d'elle.",
  // "à côté d'elle", the English "beside it", not "tout près", near
  // (ChatGPT + Gemini review, 2026-12-06).
  '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.':
      "{A:Le} était dans un coin. Les colonnes 1 et 5 sont prises. Il reste un seul coin.",
  'Corners of an area':
      "Les coins d'une zone",
  'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.':
      "Un coin d'une [[area|zone]] a un mur au-dessus ou en dessous, et un mur à gauche ou à droite. Un mur, c'est le contour de la grille ou la limite entre deux zones.",
  'Place {D}':
      "Placez {D}",
  '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.':
      // Not "Le Jardin y a"; an area's corner (ChatGPT + Gemini (second
      // opinion), 2026-12-06).
      "{D} était dans un coin du Jardin. Il reste les lignes 4 et 5 et les colonnes 2 et 3. Parmi les cases qui restent, deux sont dans le Jardin. Une seule est un coin de cette zone.",
  'Row 4 and column 2 are left.':
      "Il reste la ligne 4 et la colonne 2.",
  // ---- lesson-06 ----
  'Above, Below, Left, Right':
      "Haut, bas, gauche, droite",
  'Above, below, left and right of someone, exact distances, diagonals':
      // Within 60, all four ways kept (ChatGPT + Gemini review, 2026-12-06).
      "Haut, bas, gauche, droite, distances exactes, diagonales",
  'Comparing two':
      "Comparer deux positions",
  "These statements say where one {one} was compared with another. Each word has one meaning.":
      "Ces déclarations disent où se trouvait {one:une} par rapport à {one:uneAutre}. Chaque mot a un seul sens.",
  'In a row above':
      "Dans une ligne au-dessus",
  '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.':
      "{B:Le} était **dans une ligne au-dessus** {D:de} : n'importe quelle ligne plus haut, dans n'importe quelle colonne. Cela ne veut pas dire juste au-dessus.",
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
      "{C} était dans un coin. {A:Le} était une ligne en dessous {C:de}, et à sa gauche. Donc {C} n'est ni dans la ligne du bas, ni dans la colonne 1.",
  "Not the bottom row, not column 1: one corner is left.":
      "Ni la ligne du bas, ni la colonne 1 : il reste un seul coin.",
  "{A}'s row":
      "La ligne {A:de}",
  'Exactly one row below {C}: {A} is in row 2.':
      "Exactement une ligne en dessous {C:de} : {A} est dans la ligne 2.",
  "{B}'s row":
      "La ligne {B:de}",
  "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.":
      "{B:Le} est à 2 colonnes à gauche {A:de} et sur la même diagonale. Il y a donc aussi 2 lignes d'écart. On ne peut pas remonter de 2 lignes à partir de la ligne 2. {B:Le} est donc dans la ligne 4.",
  "{D}'s row":
      "La ligne {D:de}",
  '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.':
      "{D} était en dessous {A:de}, et {B} était au-dessus {D:de}. Seule la ligne 5 est en dessous de la ligne 4.",
  "{A}'s column":
      "La colonne {A:de}",
  "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.":
      "{B:Le} est à 2 colonnes à gauche et {D} est à droite. La colonne 5 est celle {C:de}. Il reste les colonnes 3 et 4 de la ligne 2.",
  'From column 4, {D} would need column 5, which is taken.':
      "Si {A} était dans la colonne 4, {D} devrait être dans la colonne 5, qui est prise.",
  'Two columns left of {A}, in row 4.':
      "Deux colonnes à gauche {A:de}, dans la ligne 4.",
  'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.':
      "À droite {A:de}, dans la ligne 5 : colonne 4 ou 5, et la colonne 5 est prise.",
  'Row 3 and column 2 are left.':
      "Il reste la ligne 3 et la colonne 2.",
  // ---- lesson-07 ----
  'Not, Or, Only':
      // "Pas", the word of the statements, as the subtitle (ChatGPT review +
      // agent, 2026-12-06; "Non" until then).
      "Pas, ou, le seul",
  'Not, either-or, the only one, and an object in the same row':
      "« Pas », « ou », « le seul », et un objet dans la même ligne",
  'The only one':
      "Le seul",
  "{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.":
      "{B:Le} était **{B:leSeul}** à être sur un tabouret : personne d'autre, même pas {V}, n'était sur un tabouret.",
  '{B} was **not** in the Garden. That rules out the stool in the Garden.':
      "{B:Le} n'était **pas** dans le Jardin. Cela élimine le tabouret du Jardin.",
  'In the same row':
      "Dans la même ligne",
  '{C} had a fireplace **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only fireplace is in row 1.':
      "{C} avait une cheminée **dans sa ligne** : quelque part dans la même ligne, à n'importe quelle distance. Les murs ne comptent pas. La seule cheminée est dans la ligne 1.",
  '{C} was **not** in the Living Room, and the fireplace itself blocks its square.':
      "{C} n'était **pas** dans le Salon, et la cheminée elle-même bloque sa case.",
  'One of two areas':
      // ChatGPT + Gemini (second opinion), 2026-12-06 ("L'une de deux zones").
      "L'une des deux zones",
  '{A} was in the Kitchen **or** the Garden. The statement does not say which. The other statements decide.':
      "{A:Le} était dans la Cuisine **ou** dans le Jardin. La déclaration ne dit pas laquelle des deux. Les autres déclarations le diront.",
  'The Kitchen?':
      "La Cuisine ?",
  "One of these is in {C}'s column. The other is beside the fireplace, and {A} was **not** beside a fireplace.":
      "L'une de ces cases est dans la colonne {C:de}. L'autre est à côté de la cheminée, et {A} n'était **pas** à côté d'une cheminée.",
  'So the Garden':
      "Donc le Jardin",
  "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.":
      "La colonne 1 est celle {C:de}. La ligne 3 et la colonne 4 sont celles {B:de}. Le tabouret est éliminé aussi : {B} était {B:leSeul} à être sur un tabouret.",
  "Without the stool, one square of the Garden is left.":
      "Sans le tabouret, il reste une seule case du Jardin.",
  'Row 2 and column 2 are left.':
      "Il reste la ligne 2 et la colonne 2.",
  // ---- lesson-08 ----
  'Company':
      "En compagnie",
  // owner, 2026-12-06 (review walkthrough): the English changed.
  'Alone, alone with, exactly one other, more, and how {V} counts':
      // Within 60 (ChatGPT + Gemini review, 2026-12-06).
      'Seul, seul avec, 1 autre, plus et comment compte {V}',
  'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.':
      "Ces déclarations comptent qui était dans la même [[area|zone]]. {TheV} compte aussi, et la déclaration le dit.",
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
  '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.':
      "**Exactement 1 autre** : comptez tout le monde dans la [[area|zone]], {V} compris, sauf celui qui parle.",
  '{B} and {C} share an area':
      // Within a step title (ChatGPT + Gemini (second opinion), 2026-12-06).
      "{B:Le} et {C} : même zone",
  "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.":
      '{B:Le} est dans la colonne 3 et {C} dans la colonne 1, dans la même [[area|zone]], dans des lignes différentes, et la ligne 3 est celle {D:de}. Seul le Bar convient, sur ces deux cases.',
  'Column 3 of the Bar.':
      'La colonne 3 du Bar.',
  "Column 1 of the Bar, not in {B}'s row.":
      'La colonne 1 du Bar, pas dans la ligne {B:de}.',
  "{D}'s one other":
      "Qui était avec {D} ?",
  '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.':
      // Not "l'autre avec Dan, c'est" (ChatGPT + Gemini (second opinion), 2026-12-06).
      "{B:Le} était seul{B:e} avec {C}, et {A} était seul{A:e}. Il ne reste que {V} pour partager la zone avec {D}, dans la ligne 4 ou la ligne 5.",
  'Where {D} was':
      "Où était {D}",
  "{D} was in row 3. The Restaurant has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Terrace has one.":
      "{D} était dans la ligne 3. Le Restaurant n'a aucune case libre dans les lignes 4 et 5, et la seule du Hall est dans la même colonne {D:que}. La Terrasse en a une.",
  // "dans la même colonne que Dan" above (ChatGPT + Gemini review,
  // 2026-12-06; "la colonne même de Dan" until then).
  "Tap the square on the Terrace.":
      "Touchez la case de la Terrasse.",
  'More in one area':
      // owner, 2026-12-08 (TODO 267 b): "nombreux" fits people and cats
      // alike; "Plus de monde dans une zone" until then.
      'Plus nombreux dans une zone',
  // The statement's two sentences (owner, 2026-12-08, the en-US book
  // review; "En comptant {V}, il y en avait plus ..." until then).
  'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.':
      "Comptez les {ones} et {V}. Le total était **plus élevé** dans le Jardin que dans le Hall, donc il y avait quelqu'un dans le Jardin. {TheV} est avec {D}, et tous les autres sont déjà placés. C'est donc {A} qui était dans le Jardin.",
  'In the Garden, columns 1, 3 and 4 are taken.':
      'Dans le Jardin, les colonnes 1, 3 et 4 sont prises.',
  'Row 4 and column 5 are left.':
      "Il reste la ligne 4 et la colonne 5.",
  '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.':
      "{TheV} partage sa [[area|zone]] avec exactement {one:une}. Donc {V} n'est jamais dans la zone de quelqu'un qui était seul, ou seul avec quelqu'un d'autre.",
  // ---- lesson-09 ----
  'Hats, Glasses and Counting':
      "Chapeaux, lunettes et décompte",
  'Hats and glasses, {men} and {women}, and statements about everyone':
      // Within 60 (ChatGPT + Gemini review, 2026-12-06).
      "Chapeaux, lunettes, {ones:hommes}, {ones:femmes} et déclarations générales",
  'Hats and glasses':
      "Chapeaux et lunettes",
  'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.':
      '{ones:Certaines} portent un chapeau ou des lunettes. Cela se voit sur leur portrait et sur leur carte. Cela ne compte que si une déclaration en parle.',
  'Statements about everyone':
      // The glossary's title (ChatGPT review + agent, 2026-12-06).
      "Déclarations générales",
  'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.':
      // "{one}" said again (ChatGPT + Gemini review, 2026-12-06; "pas d'un
      // seul" until then).
      "Personne ne fait ces déclarations, et elles sont toujours vraies. Elles parlent de tout le monde dans l'enquête à la fois, pas {one:dUnSeul}.",
  'Everyone with glasses':
      "Tous ceux qui ont des lunettes",
  'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.':
      "Seul{B:e} {B} porte des lunettes, donc {B} était sur un tabouret. {B:Le} était au Bar, et le Bar a un seul tabouret.",
  'Tap the stool in the Bar.':
      "Touchez le tabouret du Bar.",
  'Everyone with a hat':
      "Tous ceux qui ont un chapeau",
  "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.":
      "{A:Le} et {D} portent un chapeau : tous deux étaient donc au bord. {A:Le} était aussi dans un coin, et la colonne 5 est celle {B:de}. Il reste deux coins.",
  '{D} was in row 5, so the bottom corner is out.':
      "{D} était dans la ligne 5, donc le coin du bas est éliminé.",
  'Two on a stool':
      "Deux sur un tabouret",
  "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.":
      // "Il y en avait", as the statement (ChatGPT + Gemini review, 2026-12-06).
      "Il y en avait exactement **2** sur un tabouret, y compris {V}. {B:Le} est sur l'un d'eux. Le tabouret du Hall est dans la ligne {B:de}, donc quelqu'un, ou {V}, était sur le tabouret du Jardin.",
  "The Garden stool is in column 3, and column 3 is {C}'s.":
      "Le tabouret du Jardin est dans la colonne 3, et la colonne 3 est celle {C:de}.",
  'Exactly 1 other {man}':
      // "autre", the word the step teaches (ChatGPT review + agent, 2026-12-06).
      "Exactement 1 autre {one:homme}",
  '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.':
      "{TheV} ne compte jamais dans une déclaration sur les {men} ou les {women}. {B:Le} est au Bar, donc {one:lHomme} avec {C} dans le Jardin, c'est {D}.",
  "Row 5 of the Garden, and column 1 is {A}'s.":
      "La ligne 5 du Jardin, et la colonne 1 est celle {A:de}.",
  // ---- lesson-10 ----
  'Two Grids':
      "Deux grilles",
  'Two grids, the same grid, the same position on another grid':
      // Within 60 (ChatGPT + Gemini review, 2026-12-06).
      "Deux grilles, même grille et même position sur l'autre",
  'Two grids':
      "Deux grilles",
  "This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.":
      "Cette enquête a [[twogrids|deux grilles]]. La règle « au plus {one:une} par ligne et par colonne » vaut **dans chaque grille**. Une ligne du Rez-de-chaussée n'a rien à voir avec une ligne de l'Étage.",
  'Its own numbers':
      "Ses propres numéros",
  'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.':
      "Chaque [[grid|grille]] a ses propres lignes et colonnes, numérotées à partir de 1 : une déclaration dit donc de quelle grille elle parle. Chacun peut être sur l'une ou l'autre grille.",
  '{A} was in the Kitchen, in a corner of the [[grid|grid]]. The Kitchen has one.':
      "{A:Le} était dans la Cuisine, dans un coin de la [[grid|grille]]. La Cuisine en a un seul.",
  "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.":
      "{B:Le} était sur le canapé deux places, dans la colonne 3 du Rez-de-chaussée : ligne 1 ou ligne 2. Là, la ligne 1 est celle {A:de}.",
  'Same position':
      "Même position",
  '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.':
      "**Même position**, sur une [[twogrids|autre grille]] : le même numéro de ligne et le même numéro de colonne. {B:Le} est sur la case {sq:1:C2}, donc {D} est sur la case {sq:2:C2}.",
  'Tap {sq:2:C2}.':
      "Touchez la case {sq:2:C2}.",
  '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.':
      "{C} était sur la [[twogrids|même grille]] {A:que}, dans la ligne 3. Les colonnes 1 et 3 du Rez-de-chaussée sont prises.",
  'Place {E}':
      "Placez {E}",
  "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.":
      "{E} était sur la [[grid|grille]] de l'Étage, dans la colonne 2. La ligne 2 est celle {D:de} et une plante en pot bloque la ligne 3.",
  'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.':
      "Le Rez-de-chaussée est plein : trois lignes, trois {ones}. À l'Étage, il reste la ligne 3 et la colonne 1.",
  'Another area':
      "Une autre zone",
  'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Hall.':
      // "seul avec" kept together (ChatGPT + Gemini (second opinion), 2026-12-06).
      "L'Étage a deux [[area|zones]]. {D} était dans la Chambre. Dans l'Entrée, {E} était seul{E:e} avec {V}.",
  // ---- lesson-11 ----
  'Looking and Steps':
      "Voir et compter les pas",
  'Seeing an object, steps apart, an object on two sides':
      "Voir un objet, les pas d'écart, un objet sur deux côtés",
  '{D} was on a garden bench. There is one.':
      "{D} était sur un banc de jardin. Il y en a un seul.",
  'On exactly 2 sides':
      "Sur exactement 2 côtés",
  // owner, 2026-12-06 (review walkthrough): the English changed.
  '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.':
      '{C} avait une poubelle sur **exactement 2 côtés** : deux des quatre cases au-dessus, en dessous, à gauche et à droite de cette case contiennent une poubelle, dans la [[samearea|même zone]]. Une seule case a une poubelle au-dessus et une poubelle en dessous.',
  'Tap {sq:E2}.':
      "Touchez la case {sq:E2}.",
  'Seeing':
      "Voir",
  'To **see** a fountain: look straight up, down, left or right. The first object met is a fountain. From these two squares it is.':
      "**Voir** une fontaine : regardez tout droit vers le haut, le bas, la gauche ou la droite. Le premier objet rencontré est une fontaine. Depuis ces deux cases, c'est le cas.",
  'What stops the view':
      "Ce qui arrête le regard",
  'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the fountain. {Ones} do not.':
      "Un mur arrête le regard, sauf s'il a une fenêtre ou une porte ouverte à cet endroit. Tout objet l'arrête aussi : depuis ces deux cases, un mur ou une poubelle cache la fontaine. {ones:Les} ne l'arrêtent pas.",
  'Where {A} was':
      "Où était {A}",
  '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.':
      "{B:Le} était dans une colonne **à gauche** {A:de}. Il n'y a rien à gauche de la colonne 1, donc {A} est dans la colonne 3.",
  'Steps':
      "Les pas",
  '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.':
      "**3 pas** : les lignes d'écart plus les colonnes d'écart font 3. Parmi les cases qui restent pour {B}, à gauche {A:de}, une seule est à 3 pas.",
  'Tap {sq:B3}.':
      "Touchez la case {sq:B3}.",
  'Row 5 and column 1 are left.':
      "Il reste la ligne 5 et la colonne 1.",
  'Steps are never diagonal':
      "Jamais de pas en diagonale",
  'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.':
      "Une case vers le haut et une vers la droite, c'est 2 pas et non 1. Comptez les lignes d'écart, puis les colonnes d'écart, et additionnez-les.",
  // ---- lesson-12 ----
  'No Touching':
      "Pas de cases voisines",
  'A case with its own rule: nobody next to anybody':
      // "cases voisines", the rule's word: "côte à côte" reads as "à côté"
      // (ChatGPT + Gemini review, 2026-12-06).
      "Règle de l'enquête : jamais sur des cases voisines",
  'A rule for this case':
      "Une règle pour cette enquête",
  // The find named, as the rule now says it (owner, 2026-12-08, the
  // en-US book review).
  'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.':
      "Une enquête peut avoir sa propre règle, affichée au-dessus des déclarations. Ici, deux {ones} ne sont jamais sur des cases voisines, **même pas en diagonale**, et {V} n'est voisin{V:e} de personne.",
  // "sur des cases voisines" above (ChatGPT + Gemini review, 2026-12-06).
  '{D} and {A}':
      "{D} et {A}",
  '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Station has one square there.':
      "{D} était exactement 1 colonne à droite {A:de}. Le coin où se trouve {A} est donc dans la colonne 1, pas dans la colonne 5. {D} est dans la colonne 2, où la Gare n'a qu'une case.",
  'Tap {sq:B4}.':
      "Touchez la case {sq:B4}.",
  'Crossed out all round':
      "Barré tout autour",
  'The game also crosses out every square that touches {D}, corners included.':
      // The rule's words (ChatGPT + Gemini (second opinion), 2026-12-06).
      "Le jeu barre aussi toutes les cases voisines de celle {D:de}, même en diagonale.",
  "The bottom corner touches {D} diagonally, so {A} takes the top one.":
      "Le coin du bas est sur une case voisine de celle {D:de}, en diagonale. {A} est donc dans le coin du haut.",
  "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.":
      "{B:Le} était au Parc. Trois cases du Parc sont voisines de celle {A:de}, et une autre est dans la ligne {A:de}.",
  "{C} was in the Road. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.":
      "{C} était sur la Route. Les lignes 1 et 2 sont prises. Dans la ligne 3, la case de la colonne 3 est celle {B:de}, et la case de la colonne 4 est voisine de sa case.",
  'Row 5 and column 4 are left, and that square touches nobody.':
      "Il reste la ligne 5 et la colonne 4, et cette case n'est voisine d'aucune case occupée.",
  // ---- lesson-13 ----
  // Owner, 2026-12-08 (the German and Italian walkthrough): the English line changed.
  'One False Statement':
      "Une déclaration fausse",
  'A case with its own rule: one statement is false':
      "Une enquête avec sa propre règle : une déclaration est fausse",
  'One false statement':
      "Une déclaration fausse",
  'The rule of this case: exactly **one** statement is false. All the others are true.':
      "La règle de cette enquête : exactement **une** déclaration est fausse. Toutes les autres sont vraies.",
  'Two that cannot both be true':
      "Deux déclarations incompatibles",
  '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.':
      "{A:Le} dit être dans la ligne 1 et sur un tabouret. Il n'y a pas de tabouret dans la ligne 1. L'une des deux déclarations est le mensonge.",
  'So the others are true':
      "Donc les autres sont vraies",
  "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.":
      "Il n'y a qu'un seul mensonge, et il vient {A:de}. Tout ce que disent {B} et {C} est vrai.",
  'In the Hall, in a corner of the [[grid|grid]].':
      "Dans l'Entrée, dans un coin de la [[grid|grille]].",
  'Beside a flower bush, in row 2.':
      "À côté d'un arbuste à fleurs, dans la ligne 2.",
  'Which one is the lie?':
      "Où est le mensonge ?",
  "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.":
      "Les tabourets : l'un est dans la ligne {C:de} et l'autre dans la ligne {B:de}. {A:Le} n'était sur aucun des deux. C'est donc « sur un tabouret » qui est le mensonge.",
  // owner, 2026-12-06 (review walkthrough): the English changed.
  "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.":
      // Not "dit par" (ChatGPT + Gemini review, 2026-12-06).
      'Donc « dans la ligne 1 » est vrai pour {A}. Les colonnes 1 et 3 sont prises et un arbuste à fleurs bloque la case de la colonne 4.',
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
      // Within 60 (ChatGPT + Gemini review, 2026-12-06).
      "Deux qui occupent deux colonnes et une ligne pour un seul",
  'Stools and round rugs':
      "Tabourets et tapis ronds",
  '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.':
      "{A:Le} était sur un tabouret et {B} sur un tapis rond. Les trois tabourets et les deux tapis ronds sont tous dans les colonnes 1 et 2.",
  'Two {ones}, two columns':
      "Deux {ones}, deux colonnes",
  'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.':
      "Quelles que soient leurs cases, {A} et {B} occupent les colonnes 1 et 2, une colonne chacun. Personne d'autre ne peut être dans ces deux colonnes.",
  'Only one can reach row 4':
      // Within 30, no movement verb (ChatGPT + Gemini (second opinion), 2026-12-06).
      "Un seul pour la ligne 4",
  'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.':
      "Chaque ligne contient quelqu'un. Dans la ligne 4, une plante en pot et deux arbustes à fleurs laissent deux cases, toutes deux dans les colonnes 1 et 2. C'est donc {A} ou {B}, et il n'y a pas de tapis rond pour {B} dans cette ligne. C'est {A}.",
  'The stool in row 4.':
      "Le tabouret de la ligne 4.",
  "Column 2 is {A}'s now. {B} takes the round rug in column 1.":
      "La colonne 2 est maintenant celle {A:de}. {B:Le} prend le tapis rond de la colonne 1.",
  'One free square':
      "Une seule case libre",
  'Row 2 must hold someone too. Columns 1 and 2, the fireplace and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.':
      "La ligne 2 ne peut pas rester vide non plus. Les colonnes 1 et 2 sont déjà prises, et la cheminée et une plante en pot bloquent chacune une case. Il en reste une. Quelqu'un ou {V} s'y trouve, même si vous ne savez pas encore qui ou quoi. Personne d'autre n'est donc dans la colonne 5.",
  'Beside a flower bush':
      "À côté d'un arbuste à fleurs",
  "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.":
      "{D} était à côté d'un arbuste à fleurs. Quatre cases du Jardin sont à côté d'un arbuste à fleurs. La ligne 3 est celle {B:de}, et la colonne 5 est éliminée.",
  'One of the four is left.':
      "Il en reste une seule sur les quatre.",
  '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the fireplace, and {C} was not beside a fireplace.':
      "{C} et {V} prennent la case libre de la ligne 2 et la case de la ligne 1 dans la colonne 3. Celle-ci est à côté de la cheminée, et {C} n'était pas à côté d'une cheminée.",
  'Row 1 and column 3 are left.':
      "Il reste la ligne 1 et la colonne 3.",
  'Rows and columns that are full':
      // "prises", the hints' word (ChatGPT + Gemini (second opinion), 2026-12-06).
      "Lignes et colonnes prises",
  'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.':
      "Deux {ones} qui ne peuvent être que dans les deux mêmes colonnes les occupent toutes les deux. De même pour deux dans deux lignes, ou trois dans trois. Personne d'autre n'y a sa place.",
  // ---- lesson-15 (agent draft, 2026-12-02) ----
  'Crossing Squares':
      "Cases croisées",
  'Crossing squares: where nobody else can be':
      "Les cases croisées : là où personne d'autre ne peut être",
  '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.':
      '{C} était sur le tapis rond. Il est dans la Chambre, donc {C} était dans la Chambre.',
  'Two stools':
      "Deux tabourets",
  '{A} was on a stool. The two stools are in different rows and different columns.':
      "{A:Le} était sur un tabouret. Les deux tabourets sont dans des lignes différentes et dans des colonnes différentes.",
  'Crossing squares':
      "Cases croisées",
  "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.":
      "Imaginez que les deux tabourets forment deux coins opposés d'un rectangle. Chacun des deux autres coins est dans la même ligne que l'un des tabourets et dans la même colonne que l'autre. Quel que soit le tabouret {A:de}, personne d'autre ne peut se mettre sur ces coins.",
  '{B} was on a two-seat sofa':
      "{B:Le} était sur un canapé deux places",
  "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.":
      "Un canapé deux places est dans la ligne 1, l'autre dans la colonne 5. La colonne {C:de} élimine une case du premier : il reste trois cases pour {B}.",
  'One square lines up with all':
      "Une case alignée avec les trois",
  'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.':
      "Le coin en haut à droite est dans la ligne 1 et dans la colonne 5 : il est dans la même ligne ou la même colonne que chacune des trois cases qui restent pour {B}. Où que soit {B}, personne d'autre ne peut être dans ce coin.",
  "{D} was in a corner":
      "{D} était dans un coin",
  "{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.":
      "{D} était dans un coin. Une plante en pot en occupe un, et les deux cases croisées que vous avez trouvées sont aussi des coins.",
  "Tap the corner that is left.":
      "Touchez le coin qui reste.",
  "The stool in row 5 is in {D}'s row.":
      "Le tabouret de la ligne 5 est dans la ligne {D:de}.",
  "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.":
      "La colonne 5 est celle {D:de} : {B} est donc sur le canapé deux places de la ligne 1, sur la case qui reste.",
  'Squares nobody else can take':
      // Within a step title (ChatGPT + Gemini review, 2026-12-06; 46 letters
      // until then).
      "Cases interdites aux autres",
  'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.':
      "Quand chaque case qui reste pour quelqu'un partage une ligne ou une colonne avec une même case, personne d'autre ne peut être sur celle-ci. Un indice éclaire aussi ces cases.",
};
