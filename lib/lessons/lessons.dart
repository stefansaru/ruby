// WRITTEN by `py -3 tool/write_lessons.py` from tool/lessons.txt and the
// steps in that script - change those, not this file.
//
// The tutorial lessons (docs/features/Tutorial.md): each is one hand-written
// case that shows one thing, and the walkthrough that leads through it.
// dart format off
// ignore_for_file: lines_longer_than_80_chars

import '../engine/lesson.dart';

const List<Lesson> lessons = <Lesson>[
  Lesson(
    teaches: 'The goal, the grid, the cards, and placing everyone',
    text: '''
case lesson-01
title The First Case
setting home
area K Living Room
area G Garden
area H Hall
kind c sit stool
kind p block plant
kind 3 block flower bush
kind d sit two-seat sofa
grid Home 4 4
Kd1 Kd1 G.. G..
K.. Kc. G.. G3.
H.. H.. G.. G..
H.. Hp. H.. G..
person A Anna f
person B Ben m
person C Cora f
silent V Vera f
clue A is on c
clue B is beside 3
clue B is row 1
clue C is in H
clue C is col 3
solution A=1:2:2 B=1:1:4 C=1:4:3 V=1:3:1
''',
    steps: <LessonStep>[
      LessonStep.say('The scene', "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.", spot: Spot.grid()),
      LessonStep.say('The cards', 'Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.', spot: Spot.cards()),
      LessonStep.say('Your goal', "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.", spot: Spot.card('V')),
      LessonStep.say('{A} was on a stool', '**On** an object means being on the square that holds it. This scene has one stool, in the Living Room.', spot: Spot.squares(<String>['B2'])),
      LessonStep.place('Place {A}', "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.", 'A', 'B2'),
      LessonStep.say('At most one per row and column', "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.", spot: Spot.squares(<String>['A2', 'C2', 'D2', 'B1', 'B3', 'B4'])),
      LessonStep.say('Squares have names', 'Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.', spot: Spot.grid()),
      LessonStep.say('Beside the flower bush', '**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.', spot: Spot.squares(<String>['D1', 'C2', 'D3'])),
      LessonStep.place('Place {B}', '{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.', 'B', 'D1'),
      LessonStep.place('Place {C}', '{C} was in the Hall, in column 3. The Hall has one square in column 3.', 'C', 'C4'),
      LessonStep.say('{TheV}', 'Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.', spot: Spot.card('V')),
      LessonStep.place('The last square', 'Row 3 and column 1 are still free. They meet on one square.', 'V', 'A3'),
    ],
  ),
  Lesson(
    teaches: 'Selecting, lifting, ticks and crosses, hints, start again',
    text: '''
case lesson-02
title The Controls
setting farm
area S Yard
area W Field
kind h sit hay bale
kind g block pig
grid Farm 4 4
S.. S.. W.. W..
S.. Sh. W.. W..
S.. S.. S.. W..
S.. Sg. S.. W..
person A Adam m
person B Bea f
person C Carl m
silent V Vlad m
clue A is on h
clue B is in W
clue B is row 3
clue C is beside g
clue C is col 1
extra A is in S
extra A is col 2
solution A=1:2:2 B=1:3:4 C=1:4:1 V=1:1:3
''',
    steps: <LessonStep>[
      LessonStep.say('The buttons', 'In this lesson you make a mistake on purpose, take it back, ask for a hint and start again.'),
      LessonStep.say('The selected card', 'The card with the thick border is **selected**: the next square you tap is theirs.', spot: Spot.card('A')),
      LessonStep.select('Choose someone else', "You can place them in any order. Tap {C}'s card to select it.", 'C'),
      LessonStep.select('And back', "Tap {A}'s card.", 'A'),
      LessonStep.place('{A} was on a hay bale', 'There is one hay bale. Tap its square.', 'A', 'B2'),
      LessonStep.say('The tick', '{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.', spot: Spot.squares(<String>['B2'])),
      LessonStep.place('A mistake, on purpose', '{B} was in the Field, in row 3. Put {B} in row 1 anyway: tap the lit square.', 'B', 'D1', wrong: true),
      LessonStep.say('The red cross', '{B} turns red: the wrong square. That square is in the Field, so that statement has a tick. It is not in row 3, so that one has a red cross.', spot: Spot.squares(<String>['D1'])),
      LessonStep.lift('Take it back', 'Tap {B} on the [[grid|grid]] to lift {B:him} off again.', 'B'),
      LessonStep.place('The right square', 'The Field has one square in row 3. Tap it.', 'B', 'D3'),
      LessonStep.hint('Stuck?', 'Tap the lightbulb at the top for hints.'),
      LessonStep.hintNext('The marks', 'A mark is a square left for {C}. The hint says why. Tap Next.'),
      LessonStep.place('Place {C}', 'One green mark is left. Tap it.', 'C', 'A4'),
      LessonStep.more('One more statement', 'The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.', 'A'),
      LessonStep.restart('Start again', 'The round arrow clears the board. Tap it.'),
      LessonStep.say('On your own', 'Solve this case on your own. {TheV} goes last, on the square that is left.'),
    ],
  ),
  Lesson(
    teaches: 'Objects you can be on, objects that block, and what beside means',
    text: '''
case lesson-03
title On and Beside
setting home
area B Bedroom
area L Living Room
area K Hall
kind b sit bed
kind r sit round rug
kind p block plant
kind d sit two-seat sofa
grid Home 4 4
Bb1 Bb1 L.. L..
B.. B.. L.. L..
K.. Kp. Lr. Ld1
K.. K.. K.. Ld1
person A Alma f
person B Bruno m
person C Cora f
silent V Viktor m
clue A is on b
clue B is beside p
clue C is on r
solution A=1:1:1 B=1:4:2 C=1:3:3 V=1:2:4
''',
    steps: <LessonStep>[
      LessonStep.say('Two kinds of objects', 'Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square, like a potted plant. No {one} can be there.', spot: Spot.grid()),
      LessonStep.say('A wide object', 'The bed covers two squares. Whoever is **on** the bed is on one of them.', spot: Spot.squares(<String>['A1', 'B1'])),
      LessonStep.say('{A} was on the bed', 'So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.', spot: Spot.row('1')),
      LessonStep.place('{C} was on the round rug', 'There is one round rug. Tap it.', 'C', 'C3'),
      LessonStep.say('Beside the plant', '{B} was **beside** a potted plant: directly left, right, above or below it, in the [[samearea|same area]]. In the Hall that makes two squares.', spot: Spot.squares(<String>['A3', 'B4'])),
      LessonStep.say('Not through a wall', 'These two squares touch the plant too, but they are in other [[area|areas]]. A wall is in between: not beside.', spot: Spot.squares(<String>['B2', 'C3'])),
      LessonStep.say('Not at a corner', 'These two touch the plant only at a corner. For beside, diagonals never count.', spot: Spot.squares(<String>['A4', 'C4'])),
      LessonStep.place('Place {B}', '{C} already has row 3, so the square in row 3 is out.', 'B', 'B4'),
      LessonStep.place('Now {A}', '{B} has column 2, so the right half of the bed is out.', 'A', 'A1'),
      LessonStep.place('The last square', 'One row and one column are left.', 'V', 'D2'),
    ],
  ),
  Lesson(
    teaches: 'Empty columns, a row that must hold someone, and clashes',
    text: '''
case lesson-04
title Rows and Columns
setting farm
area F Yard
area B Barn
area Y Field
kind z block hedge
kind o block cow
kind g block pig
kind u block trough
grid Farm 4 5
Fz1 Fz1 F.. Fz2 Fz2
F.. F.. F.. Bu1 B..
Y.. Y.. Y.. Bu1 B..
Y.. Yo. Y.. Y.. Bg.
person A Abel m
person B Beth f
person C Cora f
silent V Vito m
clue A is beside g
clue B is beside o
clue C is col 3
solution A=1:3:5 B=1:4:1 C=1:1:3 V=1:2:2
''',
    steps: <LessonStep>[
      LessonStep.say('More columns than rows', 'Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.', spot: Spot.grid()),
      LessonStep.say('Above the statements', 'The game tells you this here, above the statements.', spot: Spot.rules()),
      LessonStep.say('{A} was beside a pig', 'The square to its left is across a wall, so only the square above the pig is beside it.', spot: Spot.squares(<String>['E3', 'E4'])),
      LessonStep.place('Place {A}', 'Tap {sq:E3}.', 'A', 'E3'),
      LessonStep.say('A row with one free square', 'Two hedges block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.', spot: Spot.row('1')),
      LessonStep.say('Who is it?', 'Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.', spot: Spot.column('C')),
      LessonStep.place('Place {C}', 'Tap {sq:C1}.', 'C', 'C1'),
      LessonStep.place('A clash, on purpose', '{B} was beside a cow: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.', 'B', 'B3', wrong: true),
      LessonStep.say('Two in one row', '{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.', spot: Spot.row('3')),
      LessonStep.lift('Take it back', 'Tap {B} to lift {B:him} off.', 'B'),
      LessonStep.place('Place {B}', "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the cow.", 'B', 'A4'),
      LessonStep.place('The last square', 'Row 2 is left. Columns 1, 3 and 5 are taken and a trough stands in column 4.', 'V', 'B2'),
      LessonStep.tip('A tip for later', 'When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who.'),
    ],
  ),
  Lesson(
    teaches: 'Corners, edges, doors and windows, and a grid with a square missing',
    text: '''
case lesson-05
title Edges and Corners
setting home
area H Hall
area S Bedroom
area K Living Room
area G Garden
kind b sit bed
kind d sit two-seat sofa
kind 3 block flower bush
grid Home 5 5
H.. H.. Sb1 S.. ---
H.. H.. Sb1 S.. S..
K.. H.. G.. G3. G..
Kd1 K.. G.. G.. G..
Kd1 K.. G.. G.. G..
open Home 3 1 E door
open Home 2 5 E window
person A Ada f
person B Bo m
person C Carl m
person D Dana f
silent V Val f
clue A is corner
clue B is front door
clue B is border
clue C is front window
clue D is in G
clue D is areacorner
solution A=1:1:4 B=1:3:1 C=1:2:5 D=1:5:3 V=1:4:2
''',
    steps: <LessonStep>[
      LessonStep.say('A square is missing', 'This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.', spot: Spot.grid()),
      LessonStep.say('In front of a window', '**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.', spot: Spot.squares(<String>['E2'])),
      LessonStep.place('Place {C}', '{C} was in front of a window.', 'C', 'E2'),
      LessonStep.say('In front of a door', 'A door sits on the wall between two squares. Both are in front of it.', spot: Spot.squares(<String>['A3', 'B3'])),
      LessonStep.say('The edge', 'On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].', spot: Spot.squares(<String>['A1', 'B1', 'C1', 'D1', 'E2', 'A2', 'A3', 'A4', 'A5', 'B5', 'C5', 'D5', 'E5', 'E3', 'E4'])),
      LessonStep.place('Place {B}', '{B} was in front of a door, and on the edge. Only one of the two squares is.', 'B', 'A3'),
      LessonStep.say('Corners of the grid', 'A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.', spot: Spot.squares(<String>['A1', 'D1', 'E2', 'A5', 'E5'])),
      LessonStep.place('Place {A}', '{A} was in a corner. Columns 1 and 5 are taken. One corner is left.', 'A', 'D1'),
      LessonStep.say('Corners of an area', 'A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.', spot: Spot.squares(<String>['C3', 'E3', 'C5', 'E5'])),
      LessonStep.place('Place {D}', '{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.', 'D', 'C5'),
      LessonStep.place('The last square', 'Row 4 and column 2 are left.', 'V', 'B4'),
    ],
  ),
  Lesson(
    teaches: 'Above, below, left and right of someone, exact distances, diagonals',
    text: '''
case lesson-06
title Above, Below, Left, Right
setting city
area P Park
area R Street
area Q Square
area T Shop
kind h block hedge
kind m block street lamp
kind d block clothes rack
grid City 5 5
P.. Ph1 P.. R.. R..
P.. Ph1 P.. R.. R..
Q.. Q.. Q.. Rm. R..
Q.. Q.. Td1 T.. T..
Q.. Q.. Td1 T.. T..
person A Anna f
person B Bill m
person C Cass f
person D Dan m
silent V Vik m
clue A offset C 1 *
clue A dir C 0 -1
clue B diag A
clue B offset A * -2
clue B dir D -1 0
clue C is corner
clue D dir A 1 1
solution A=1:2:3 B=1:4:1 C=1:1:5 D=1:5:4 V=1:3:2
''',
    steps: <LessonStep>[
      LessonStep.say('Comparing two', 'These statements say where one {one} was compared with another. Each word has one meaning.', spot: Spot.cards()),
      LessonStep.say('In a row above', '{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.', spot: Spot.card('B')),
      LessonStep.say('Exactly 2 columns', '**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.', spot: Spot.card('B')),
      LessonStep.say('Same diagonal', 'On the **same diagonal**: as many rows apart as columns apart.', spot: Spot.card('B')),
      LessonStep.say('Start with {C}', '{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.', spot: Spot.squares(<String>['A1', 'E1', 'A5', 'E5'])),
      LessonStep.place('Place {C}', 'Not the bottom row, not column 1: one corner is left.', 'C', 'E1'),
      LessonStep.say("{A}'s row", 'Exactly one row below {C}: {A} is in row 2.', spot: Spot.row('2')),
      LessonStep.say("{B}'s row", "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.", spot: Spot.row('4')),
      LessonStep.say("{D}'s row", '{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.', spot: Spot.row('5')),
      LessonStep.say("{A}'s column", "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.", spot: Spot.squares(<String>['C2', 'D2'])),
      LessonStep.place('Place {A}', 'From column 4, {D} would need column 5, which is taken.', 'A', 'C2'),
      LessonStep.place('Place {B}', 'Two columns left of {A}, in row 4.', 'B', 'A4'),
      LessonStep.place('Place {D}', 'Right of {A}, in row 5: column 4 or 5, and column 5 is taken.', 'D', 'D5'),
      LessonStep.place('The last square', 'Row 3 and column 2 are left.', 'V', 'B3'),
    ],
  ),
  Lesson(
    teaches: 'Not, either-or, the only one, and an object in the same row',
    text: '''
case lesson-07
title Not, Or, Only
setting home
area K Hall
area L Living Room
area G Garden
kind c sit stool
kind p block plant
kind r sit round rug
kind d sit two-seat sofa
kind 3 block flower bush
grid Home 4 4
K.. Kp. Ld1 Ld1
K.. K.. Lr. L..
G3. G.. L.. Lc.
G.. Gc. G.. G..
person A Aron m
person B Bea f
person C Cleo f
silent V Vern m
clue A is in K|G
clue A is not beside p
clue B only on c
clue B is not in G
clue C is not in L
clue C is line row p
solution A=1:4:3 B=1:3:4 C=1:1:1 V=1:2:2
''',
    steps: <LessonStep>[
      LessonStep.say('The only one', '{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.', spot: Spot.squares(<String>['D3', 'B4'])),
      LessonStep.place('Place {B}', '{B} was **not** in the Garden. That rules out the stool in the Garden.', 'B', 'D3'),
      LessonStep.say('In the same row', '{C} had a potted plant **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only one is in row 1.', spot: Spot.row('1')),
      LessonStep.place('Place {C}', '{C} was **not** in the Living Room, and the plant itself blocks its square.', 'C', 'A1'),
      LessonStep.say('One of two areas', '{A} was in the Hall **or** the Garden. The statement does not say which. The other statements decide.', spot: Spot.card('A')),
      LessonStep.say('The Hall?', "One of these is in {C}'s column. The other is beside the plant, and {A} was **not** beside a potted plant.", spot: Spot.squares(<String>['A2', 'B2'])),
      LessonStep.say('So the Garden', "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.", spot: Spot.area('Garden')),
      LessonStep.place('Place {A}', 'Without the stool, one square of the Garden is left.', 'A', 'C4'),
      LessonStep.place('The last square', 'Row 2 and column 2 are left.', 'V', 'B2'),
    ],
  ),
  Lesson(
    teaches: 'Alone, alone with, exactly one other, more, and how {V} counts',
    text: '''
case lesson-08
title Company
setting hotel
area P Bar
area R Attic
area Q Lobby
area T Suite
area S Garden
kind 4 behind bar counter
kind b sit bed
kind p block plant
grid Hotel 5 5
P41 P41 P.. Rb1 Rb1
P.. P.. R.. R.. R..
Q.. Q.. Q.. Tb2 R..
Q.. Q.. Q.. Tb2 T..
S.. S.. S.. Sp. T..
person A Alex m
person B Bea f
person C Cara f
person D Dan m
silent V Vera f
clue A alone
clue B alonewith C
clue B is col 3
clue C is col 1
clue D others any 1
clue D is row 3
clue * more S Q
solution A=1:5:2 B=1:1:3 C=1:2:1 D=1:3:4 V=1:4:5
''',
    steps: <LessonStep>[
      LessonStep.say('Company', 'These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.', spot: Spot.cards()),
      LessonStep.say('Alone', '**Alone**: nobody else was in that [[area|area]], not even {V}.', spot: Spot.card('A')),
      LessonStep.say('Alone with', '**Alone with** {C}: the [[area|area]] held exactly those two.', spot: Spot.card('B')),
      LessonStep.say('Exactly 1 other', '**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.', spot: Spot.card('D')),
      LessonStep.say('{B} and {C} share an area', "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.", spot: Spot.squares(<String>['C1', 'A2'])),
      LessonStep.place('Place {B}', 'Column 3 of the Bar.', 'B', 'C1'),
      LessonStep.place('Place {C}', "Column 1 of the Bar, not in {B}'s row.", 'C', 'A2'),
      LessonStep.say("{D}'s one other", '{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.', spot: Spot.card('D')),
      LessonStep.say('Where {D} was', "{D} was in row 3. The Attic has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Suite has one.", spot: Spot.squares(<String>['B3', 'D3', 'E3'])),
      LessonStep.place('Place {D}', 'Tap the square in the Suite.', 'D', 'D3'),
      LessonStep.say('More in one area', 'Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.', spot: Spot.area('Garden')),
      LessonStep.place('Place {A}', 'In the Garden, columns 1, 3 and 4 are taken.', 'A', 'B5'),
      LessonStep.place('The last square', 'Row 4 and column 5 are left.', 'V', 'E4'),
      LessonStep.tip('A tip for later', '{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else.'),
    ],
  ),
  Lesson(
    teaches: 'Hats and glasses, {men} and {women}, and statements about everyone',
    text: '''
case lesson-09
title Hats, Glasses and Counting
setting hotel
area L Lobby
area B Bar
area G Garden
area R Suite
kind c sit stool
kind 4 behind bar counter
kind b sit bed
kind p block plant
grid Hotel 5 5
L.. L.. L.. B41 B41
L.. Lc. L.. B.. Bc.
Gp. G.. G.. B.. B..
G.. G.. Gc. R.. Rb1
G.. G.. R.. R.. Rb1
person A Anna f hat
person B Ben m glasses
person C Cora f
person D Dan m hat
silent V Vince m
clue * group hat border
clue * group glasses on c
clue * count 2 on c
clue A is corner
clue B is in B
clue C is col 3
clue C others m 1
clue D is row 5
solution A=1:1:1 B=1:2:5 C=1:4:3 D=1:5:2 V=1:3:4
''',
    steps: <LessonStep>[
      LessonStep.say('Hats and glasses', 'Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.', spot: Spot.cards()),
      LessonStep.say('Statements about everyone', 'Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.', spot: Spot.general()),
      LessonStep.say('Everyone with glasses', 'Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.', spot: Spot.squares(<String>['E2'])),
      LessonStep.place('Place {B}', 'Tap the stool in the Bar.', 'B', 'E2'),
      LessonStep.say('Everyone with a hat', "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.", spot: Spot.squares(<String>['A1', 'A5'])),
      LessonStep.place('Place {A}', '{D} was in row 5, so the bottom corner is out.', 'A', 'A1'),
      LessonStep.say('Two on a stool', "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.", spot: Spot.squares(<String>['B2', 'C4'])),
      LessonStep.place('Place {C}', "The Garden stool is in column 3, and column 3 is {C}'s.", 'C', 'C4'),
      LessonStep.say('Exactly 1 other {man}', '{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.', spot: Spot.card('C')),
      LessonStep.place('Place {D}', "Row 5 of the Garden, and column 1 is {A}'s.", 'D', 'B5'),
      LessonStep.place('The last square', 'Row 3 and column 4 are left.', 'V', 'D3'),
    ],
  ),
  Lesson(
    teaches: 'Two grids, the same grid, the same position on another grid',
    text: '''
case lesson-10
title Two Grids
setting home
area K Hall
area L Living Room
area H Landing
area B Bedroom
kind d sit two-seat sofa
kind b sit bed
kind p block plant
grid Downstairs 3 3
K.. K.. Ld1
K.. Kp. Ld1
L.. L.. L..
grid Upstairs 3 3
H.. H.. Bb1
H.. H.. Bb1
H.. Hp. H..
person A Adam m
person B Bea f
person C Cal m
person D Dee f
person E Eli m
silent V Val f
clue A is in K
clue A is corner
clue B is on d
clue C samegrid A
clue C is row 3
clue D samepos B
clue E is grid Upstairs
clue E is col 2
solution A=1:1:1 B=1:2:3 C=1:3:2 D=2:2:3 E=2:1:2 V=2:3:1
''',
    steps: <LessonStep>[
      LessonStep.say('Two grids', 'This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.', spot: Spot.squares(<String>['1:A1', '1:B1', '1:C1', '1:A2', '1:B2', '1:C2', '1:A3', '1:B3', '1:C3', '2:A1', '2:B1', '2:C1', '2:A2', '2:B2', '2:C2', '2:A3', '2:B3', '2:C3'])),
      LessonStep.say('Its own numbers', 'Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.', spot: Spot.grid(1)),
      LessonStep.place('Place {A}', '{A} was in the Hall, in a corner of the [[grid|grid]]. The Hall has one.', 'A', '1:A1'),
      LessonStep.place('Place {B}', "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.", 'B', '1:C2'),
      LessonStep.say('Same position', '**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.', spot: Spot.squares(<String>['1:C2', '2:C2'])),
      LessonStep.place('Place {D}', 'Tap {sq:2:C2}.', 'D', '2:C2'),
      LessonStep.place('Place {C}', '{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.', 'C', '1:B3'),
      LessonStep.place('Place {E}', "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.", 'E', '2:B1'),
      LessonStep.place('The last square', 'Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.', 'V', '2:A3'),
      LessonStep.tip('Another area', 'Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Landing.'),
    ],
  ),
  Lesson(
    teaches: 'Seeing an object, steps apart, an object on two sides',
    text: '''
case lesson-11
title Looking and Steps
setting city
area P Park
area Q Street
area M Square
kind m block street lamp
kind i block bin
kind n sit garden bench
kind h block hedge
kind a sit car
grid City 5 5
P.. Pm. P.. Q.. Qi.
P.. Pi. Ph1 Qa1 Q..
P.. P.. Ph1 Qa1 Qi.
M.. M.. M.. Mn. Q..
M.. Mi. M.. M.. M..
person A Ava f
person B Ben m
person C Cy m
person D Dana f
silent V Vic m
clue A is sees m
clue B dist A 3
clue B dir A 0 -1
clue C is beside i x2
clue D is on n
solution A=1:1:3 B=1:3:2 C=1:2:5 D=1:4:4 V=1:5:1
''',
    steps: <LessonStep>[
      LessonStep.place('Place {D}', '{D} was on a garden bench. There is one.', 'D', 'D4'),
      LessonStep.say('On exactly 2 sides', '{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.', spot: Spot.squares(<String>['E2'])),
      LessonStep.place('Place {C}', 'Tap {sq:E2}.', 'C', 'E2'),
      LessonStep.say('Seeing', 'To **see** a street lamp: look straight up, down, left or right. The first object met is a street lamp. From these two squares it is.', spot: Spot.squares(<String>['A1', 'C1'])),
      LessonStep.say('What stops the view', 'A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the street lamp. {Ones} do not.', spot: Spot.squares(<String>['D1', 'B3'])),
      LessonStep.say('Where {A} was', '{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.', spot: Spot.squares(<String>['C1'])),
      LessonStep.place('Place {A}', 'Tap {sq:C1}.', 'A', 'C1'),
      LessonStep.say('Steps', '**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.', spot: Spot.squares(<String>['A3', 'B3', 'A5'])),
      LessonStep.place('Place {B}', 'Tap {sq:B3}.', 'B', 'B3'),
      LessonStep.place('The last square', 'Row 5 and column 1 are left.', 'V', 'A5'),
      LessonStep.tip('Steps are never diagonal', 'One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them.'),
    ],
  ),
  Lesson(
    teaches: 'A case with its own rule: nobody next to anybody',
    text: '''
case lesson-12
title No Touching
setting city
rule notouch
area P Park
area R Street
area Q Square
area S Shop
kind h block hedge
kind m block street lamp
kind d block clothes rack
grid City 5 5
P.. Ph1 P.. Rm. R..
P.. Ph1 P.. R.. R..
Q.. Q.. R.. R.. R..
Q.. S.. S.. S.. Sd1
Q.. Q.. S.. S.. Sd1
person A Adam m
person B Bea f
person C Cal m
person D Dee f
silent V Viv f
clue A is corner
clue B is in P
clue C is in R
clue D is in S
clue D offset A * 1
solution A=1:1:1 B=1:2:3 C=1:3:5 D=1:4:2 V=1:5:4
''',
    steps: <LessonStep>[
      LessonStep.say('A rule for this case', 'A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.', spot: Spot.rules()),
      LessonStep.say('{D} and {A}', '{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Shop has one square there.', spot: Spot.squares(<String>['B4'])),
      LessonStep.place('Place {D}', 'Tap {sq:B4}.', 'D', 'B4'),
      LessonStep.say('Crossed out all round', 'The game also crosses out every square that touches {D}, corners included.', spot: Spot.squares(<String>['A3', 'B3', 'C3', 'A4', 'C4', 'A5', 'B5', 'C5'])),
      LessonStep.place('Place {A}', 'The bottom corner touches {D} diagonally, so {A} takes the top one.', 'A', 'A1'),
      LessonStep.place('Place {B}', "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.", 'B', 'C2'),
      LessonStep.place('Place {C}', "{C} was in the Street. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.", 'C', 'E3'),
      LessonStep.place('The last square', 'Row 5 and column 4 are left, and that square touches nobody.', 'V', 'D5'),
    ],
  ),
  Lesson(
    teaches: 'A case with its own rule: one statement is false',
    text: '''
case lesson-13
title One False Statement
setting home
rule liar
area K Living Room
area G Garden
area H Hall
kind c sit stool
kind p block plant
kind 3 block flower bush
kind d sit two-seat sofa
grid Home 4 4
Kd1 K.. G.. G3.
Kd1 Kc. G.. G3.
H.. H.. G.. G..
H.. Hp. H.. Gc.
person A Anna f
person B Ben m
person C Cora f
silent V Vera f
clue A is row 1
clue A is on c
clue B is in H
clue B is corner
clue C is beside 3
clue C is row 2
solution A=1:1:2 B=1:4:1 C=1:2:3 V=1:3:4
''',
    steps: <LessonStep>[
      LessonStep.say('One false statement', 'The rule of this case: exactly **one** statement is false. All the others are true.', spot: Spot.rules()),
      LessonStep.say('Two that cannot both be true', '{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.', spot: Spot.card('A')),
      LessonStep.say('So the others are true', "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.", spot: Spot.cards()),
      LessonStep.place('Place {B}', 'In the Hall, in a corner of the [[grid|grid]].', 'B', 'A4'),
      LessonStep.place('Place {C}', 'Beside a flower bush, in row 2.', 'C', 'C2'),
      LessonStep.say('Which one is the lie?', "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.", spot: Spot.squares(<String>['B2', 'D4'])),
      LessonStep.place('Place {A}', "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.", 'A', 'B1'),
      LessonStep.place('The last square', 'Row 3 and column 4 are left.', 'V', 'D3'),
      LessonStep.tip('When you are stuck', 'Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint.'),
    ],
  ),
  Lesson(
    teaches: 'Two who fill two columns, and a row only one can reach',
    text: '''
case lesson-14
title Two in Two Columns
setting home
area L Living Room
area K Hall
area B Bedroom
area G Garden
kind c sit stool
kind r sit round rug
kind 3 block flower bush
kind x block clothes rack
kind p block plant
kind d sit two-seat sofa
kind b sit bed
grid Home 5 5
Lc. Lc. K.. K.. K..
Ld1 Ld1 Kx1 Kp. K..
Br. B.. Kx1 G.. G..
Bb1 Bc. Gp. G3. G3.
Bb1 Br. G.. G.. G..
person A Ada f
person B Hugo m
person C Cora f
person D Max m
silent V Vito m
clue A is on c
clue B is on r
clue C is not beside x
clue D is beside 3
solution A=1:4:2 B=1:3:1 C=1:2:5 D=1:5:4 V=1:1:3
''',
    steps: <LessonStep>[
      LessonStep.say('Stools and round rugs', '{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.', spot: Spot.squares(<String>['A1', 'B1', 'B4', 'A3', 'B5'])),
      LessonStep.say('Two {ones}, two columns', 'Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.', spot: Spot.squares(<String>['A1', 'A2', 'A3', 'A4', 'A5', 'B1', 'B2', 'B3', 'B4', 'B5'])),
      LessonStep.say('Only one can reach row 4', 'Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.', spot: Spot.row('4')),
      LessonStep.place('Place {A}', 'The stool in row 4.', 'A', 'B4'),
      LessonStep.place('Place {B}', "Column 2 is {A}'s now. {B} takes the round rug in column 1.", 'B', 'A3'),
      LessonStep.say('One free square', 'Row 2 must hold someone too. Columns 1 and 2, a clothes rack and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.', spot: Spot.row('2')),
      LessonStep.say('Beside a flower bush', "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.", spot: Spot.squares(<String>['D3', 'E3', 'D5', 'E5'])),
      LessonStep.place('Place {D}', 'One of the four is left.', 'D', 'D5'),
      LessonStep.place('Place {C}', '{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the clothes rack, and {C} was not beside a clothes rack.', 'C', 'E2'),
      LessonStep.place('The last square', 'Row 1 and column 3 are left.', 'V', 'C1'),
      LessonStep.tip('Rows and columns that are full', 'Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there.'),
    ],
  ),
  Lesson(
    teaches: 'Crossing squares: where nobody else can be',
    text: '''
case lesson-15
title Crossing Squares
setting home
area K Garden
area L Living Room
area B Bedroom
area G Hall
kind c sit stool
kind d sit two-seat sofa
kind r sit round rug
kind p block plant
kind b sit bed
grid Home 5 5
Kp. K.. Ld1 Ld1 L..
Kc. K.. L.. L.. Ld2
Bb1 B.. B.. L.. Ld2
Bb1 B.. Br. L.. L..
B.. Bc. B.. G.. G..
person A Alma f
person B Leo m
person C Cora f
person D Otto m
silent V Viktor m
clue A is on c
clue B is on d
clue C is on r
clue D is corner
solution A=1:2:1 B=1:1:4 C=1:4:3 D=1:5:5 V=1:3:2
''',
    steps: <LessonStep>[
      LessonStep.place('Place {C}', '{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.', 'C', 'C4'),
      LessonStep.say('Two stools', '{A} was on a stool. The two stools are in different rows and different columns.', spot: Spot.squares(<String>['A2', 'B5'])),
      LessonStep.say('Crossing squares', "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.", spot: Spot.squares(<String>['A5', 'B2'])),
      LessonStep.say('{B} was on a two-seat sofa', "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.", spot: Spot.squares(<String>['D1', 'E2', 'E3'])),
      LessonStep.say('One square lines up with all', 'The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.', spot: Spot.squares(<String>['E1', 'D1', 'E2', 'E3'])),
      LessonStep.say('{D} was in a corner', '{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.', spot: Spot.squares(<String>['A1', 'A5', 'E1'])),
      LessonStep.place('Place {D}', 'Tap the corner that is left.', 'D', 'E5'),
      LessonStep.place('Place {A}', "The stool in row 5 is in {D}'s row.", 'A', 'A2'),
      LessonStep.place('Place {B}', "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.", 'B', 'D1'),
      LessonStep.place('The last square', 'Row 3 and column 2 are left.', 'V', 'B3'),
      LessonStep.tip('Squares nobody else can take', 'When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too.'),
    ],
  ),
];
