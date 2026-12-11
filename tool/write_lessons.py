"""Writes lib/lessons/lessons.dart: the tutorial lessons.

  py -3 tool/write_lessons.py

The cases are in tool/lessons.txt (the text format of docs/Levels.md, one
case after another, separated by a line "===="); the walkthrough of each is
below. The Dart file is written from both so that a step never has to be
typed twice. Everything written here is checked by `lessonProblems`
(lib/engine/lesson.dart) in test/data/lessons_test.dart and by
`dart run tool/check_cases.dart`: change a lesson here, run this, run those.

Words a step may use: {A} {B} ... the suspects by their place in the case,
{V} "the ruby" / "the mouse" / "the star", {TheV} the same at the start
of a sentence, {culprit} who the case looks for ("the one who found the ruby"), {one} {ones}
{Ones} "person" / "people" / "People" or cats, {man} {men} {Men} {women}.
No "he" or "she": the Christmas telling has a different cast. The silent
piece is a thing (GEN-059): it is never a man or a woman and never wears
a hat, so no step may count it as one.

A square is never written as a player would read it: {sq:D3} stands for
its name in the language in use ("column 4, row 3"; {sq:2:C2} on the second
grid, "column 3, row 2 (Yard)"). The key inside is the notation of the
steps below (place(..., "D3"), sq("A1")): a letter for the column, a number
for the row; no player sees it. Columns and rows are numbers in a text:
"column 3", "row 2" (APP-GAM-014, 2026-12-01). Name a square only where it
must be named; a step lights the squares it speaks of, so "these two
squares" is usually better than two names.
"""
import io
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def sq(*names):
    return "Spot.squares(<String>[%s])" % ", ".join("'%s'" % n for n in names)


def say(title, text, spot=None):
    return ("say", title, text, spot)


def tip(title, text):
    """A line of the solved card, after every step (owner, 2026-12-02: one
    card at the end). The step before the tips solves the case."""
    return ("tip", title, text)


def place(title, text, person, square, wrong=False):
    return ("place", title, text, person, square, wrong)


def lift(title, text, person):
    return ("lift", title, text, person)


def select(title, text, person):
    return ("select", title, text, person)


def hint(title, text):
    return ("hint", title, text)


def hint_next(title, text):
    return ("hintNext", title, text)


def restart(title, text):
    return ("restart", title, text)


def more(title, text, person):
    return ("more", title, text, person)


GRID = "Spot.grid()"
CARDS = "Spot.cards()"
MESSAGE = "Spot.message()"
# The rule lines above the statements, and the statements about everyone
# (owner, 2026-12-03: a step lights what it speaks of; problems 43, 45).
RULES = "Spot.rules()"
GENERAL = "Spot.general()"


def card(p):
    return "Spot.card('%s')" % p


def area(name):
    return "Spot.area('%s')" % name


def row(n, grid=0):
    return "Spot.row('%s', %d)" % (n, grid) if grid else "Spot.row('%s')" % n


def column(c):
    return "Spot.column('%s')" % c


# (what it teaches, told at Christmas too, steps), in the order of lessons.txt.
LESSONS = [
    ("The goal, the grid, the cards, and placing everyone", True, [
        say("The scene", "This is where {V} went missing. Thick walls split the squares into [[area|areas]]. Each area's name is on a tag.", GRID),
        say("The cards", "Everyone who was here has a card. What a card says is true, and it tells you where that {one} was.", CARDS),
        say("Your goal", "Find everyone's square. Exactly one of them was alone in an [[area|area]] with {V}: that is {culprit}.", card("V")),  # owner, 2026-12-08 (the rule's own words; "shared an area with" until then)
        say("{A} was on a stool", "**On** an object means being on the square that holds it. This scene has one stool, in the Living Room.", sq("B2")),
        place("Place {A}", "{A}'s card has the thick border: the next square you tap is {A}'s. Tap the stool.", "A", "B2"),
        say("At most one per row and column", "No two share a row or a column. Nobody else can be in {A}'s row or column, so the game crosses those squares out.",
            sq("A2", "C2", "D2", "B1", "B3", "B4")),  # owner, 2026-12-08 ("at most one": a row may be empty; "One in each row and column" until then)
        say("Squares have names", "Columns and rows have numbers: columns from the left, rows from the top. {A} is on **{sq:B2}**.", GRID),
        say("Beside the flower bush", "**Beside** means directly above, below, left or right, in the [[samearea|same area]]. Three squares are beside the flower bush.", sq("D1", "C2", "D3")),
        place("Place {B}", "{B} was beside a flower bush and in **row 1**. Only one of the three squares is in row 1.", "B", "D1"),
        place("Place {C}", "{C} was in the Hall, in column 3. The Hall has one square in column 3.", "C", "C4"),
        say("{TheV}", "Nobody says where {V} was. Place everyone else first: {V} takes the square that is left.", card("V")),
        place("The last square", "Row 3 and column 1 are still free. They meet on one square.", "V", "A3"),
    ]),
    ("Selecting, lifting, ticks and crosses, hints, start again", True, [
        say("The buttons", "In this lesson you make a mistake on purpose, take it back, ask for a hint and start again."),
        say("The selected card", "The card with the thick border is **selected**: the next square you tap is theirs.", card("A")),
        select("Choose someone else", "You can place them in any order. Tap {C}'s card to select it.", "C"),
        select("And back", "Tap {A}'s card.", "A"),
        place("{A} was on a hay bale", "There is one hay bale. Tap its square.", "A", "B2"),
        say("The tick", "{A} turns green: the right square. The green tick says the statement fits. The game then selects the next {one}.", sq("B2")),
        place("A mistake, on purpose", "{B} was in the Field, in row 3. Put {B} in row 1 anyway: tap the lit square.", "B", "D1", wrong=True),
        say("The red cross", "{B} turns red: the wrong square. That square is in the Field, so that statement has a tick. It is not in row 3, so that one has a red cross.", sq("D1")),
        lift("Take it back", "Tap {B} on the [[grid|grid]] to lift {B:him} off again.", "B"),
        place("The right square", "The Field has one square in row 3. Tap it.", "B", "D3"),
        hint("Stuck?", "Tap the lightbulb at the top for hints."),
        hint_next("The marks", "A mark is a square left for {C}. The hint says why. Tap Next."),  # owner, 2026-12-06 (review walkthrough)
        place("Place {C}", "One green mark is left. Tap it.", "C", "A4"),
        more("One more statement", "The lightbulb on a card is not the hint: it gives one more true statement. No case needs these extra statements; they are there when you want a little help. Tap it.", "A"),
        restart("Start again", "The round arrow clears the board. Tap it."),
        say("On your own", "Solve this case on your own. {TheV} goes last, on the square that is left."),
    ]),
    ("Objects you can be on, objects that block, and what beside means", True, [
        say("Two kinds of objects", "Some objects can hold a {one}: a bed, a round rug, a stool. Others block their square, like a potted plant. No {one} can be there.", GRID),
        say("A wide object", "The bed covers two squares. Whoever is **on** the bed is on one of them.", sq("A1", "B1")),
        say("{A} was on the bed", "So {A} is on one of its two squares. Either way {A} is in row 1, and nobody else is. Leave {A} for now.", row("1")),
        place("{C} was on the round rug", "There is one round rug. Tap it.", "C", "C3"),
        say("Beside the plant", "{B} was **beside** a potted plant: directly left, right, above or below it, in the [[samearea|same area]]. In the Hall that makes two squares.", sq("A3", "B4")),
        say("Not through a wall", "These two squares touch the plant too, but they are in other [[area|areas]]. A wall is in between: not beside.", sq("B2", "C3")),
        say("Not at a corner", "These two touch the plant only at a corner. For beside, diagonals never count.", sq("A4", "C4")),  # owner, 2026-12-06 (review walkthrough)
        place("Place {B}", "{C} already has row 3, so the square in row 3 is out.", "B", "B4"),
        place("Now {A}", "{B} has column 2, so the right half of the bed is out.", "A", "A1"),
        place("The last square", "One row and one column are left.", "V", "D2"),
    ]),
    ("Empty columns, a row that must hold someone, and clashes", True, [
        say("More columns than rows", "Four rows, five columns, three {ones} and {V}. Every row holds exactly one of them, and one column stays empty.", GRID),
        say("Above the statements", "The game tells you this here, above the statements.", RULES),
        say("{A} was beside a pig", "The square to its left is across a wall, so only the square above the pig is beside it.", sq("E3", "E4")),
        place("Place {A}", "Tap {sq:E3}.", "A", "E3"),
        say("A row with one free square", "Two hedges block row 1 except for one square. Every row holds someone or {V}, so one of them is on that square.", row("1")),
        say("Who is it?", "Whoever is in row 1 is the only one in column 3. {C} was in column 3, so it is {C}.", column("C")),
        place("Place {C}", "Tap {sq:C1}.", "C", "C1"),
        place("A clash, on purpose", "{B} was beside a cow: left of it, above it or right of it. The square above it is crossed out, but tap it anyway.", "B",
              "B3", wrong=True),
        say("Two in one row", "{B} and {A} now share row 3. That cannot be: {B} turns red, the wrong square.", row("3")),
        lift("Take it back", "Tap {B} to lift {B:him} off.", "B"),
        place("Place {B}", "Row 3 is {A}'s and column 3 is {C}'s. That leaves the square left of the cow.", "B", "A4"),
        place("The last square", "Row 2 is left. Columns 1, 3 and 5 are taken and a trough stands in column 4.", "V", "B2"),
        tip("A tip for later", "When stuck, look along the rows that must hold someone. One with a single free square has someone, or {V}, there, even before you know who."),  # owner, 2026-12-06 (review walkthrough)
    ]),
    ("Corners, edges, doors and windows, and a grid with a square missing", True, [
        say("A square is missing", "This [[grid|grid]] has no square at the top right. A missing square is not there at all: nobody stands on it.", GRID),
        say("In front of a window", "**In front of** a window: the window is on one side of the square. The only window is on the right side of the lit square.", sq("E2")),
        place("Place {C}", "{C} was in front of a window.", "C", "E2"),
        say("In front of a door", "A door sits on the wall between two squares. Both are in front of it.", sq("A3", "B3")),
        say("The edge", "On the **edge** means at least one side of the square lies on the outline of the [[grid|grid]].",
            sq("A1", "B1", "C1", "D1", "E2", "A2", "A3", "A4", "A5", "B5", "C5", "D5", "E5", "E3", "E4")),
        place("Place {B}", "{B} was in front of a door, and on the edge. Only one of the two squares is.", "B", "A3"),
        say("Corners of the grid", "A **corner** has the outline of the [[grid|grid]] above or below it, and also left or right. The missing square makes two more, beside it.",
            sq("A1", "D1", "E2", "A5", "E5")),
        place("Place {A}", "{A} was in a corner. Columns 1 and 5 are taken. One corner is left.", "A", "D1"),
        say("Corners of an area", "A corner of an [[area|area]] has a wall above or below, and a wall left or right. A wall is the outline or the border between two areas.",
            sq("C3", "E3", "C5", "E5")),
        place("Place {D}", "{D} was in a corner of the Garden. Rows 4 and 5 and columns 2 and 3 are left. The Garden has two squares there, and one is a corner.", "D", "C5"),
        place("The last square", "Row 4 and column 2 are left.", "V", "B4"),
    ]),
    ("Above, below, left and right of someone, exact distances, diagonals", True, [
        say("Comparing two", "These statements say where one {one} was compared with another. Each word has one meaning.", CARDS),
        say("In a row above", "{B} was **in a row above** {D}: any higher row, in any column. It does not mean directly above.", card("B")),
        say("Exactly 2 columns", "**Exactly 2 columns to the left** of {A}: the column is fixed, the row is free.", card("B")),
        say("Same diagonal", "On the **same diagonal**: as many rows apart as columns apart.", card("B")),
        say("Start with {C}", "{C} was in a corner. {A} was one row below {C} and to the left of {C}. So {C} is not in the bottom row, nor in column 1.",
            sq("A1", "E1", "A5", "E5")),
        place("Place {C}", "Not the bottom row, not column 1: one corner is left.", "C", "E1"),
        say("{A}'s row", "Exactly one row below {C}: {A} is in row 2.", row("2")),
        say("{B}'s row", "{B} is 2 columns left of {A} and on {A}'s diagonal, so 2 rows away as well. No row lies 2 above row 2. {B} is in row 4.", row("4")),
        say("{D}'s row", "{D} was below {A}, and {B} was above {D}. Only row 5 is below row 4.", row("5")),
        say("{A}'s column", "{B} is 2 columns to the left, {D} is to the right, and column 5 is {C}'s. That leaves columns 3 and 4 of row 2.", sq("C2", "D2")),
        place("Place {A}", "From column 4, {D} would need column 5, which is taken.", "A", "C2"),
        place("Place {B}", "Two columns left of {A}, in row 4.", "B", "A4"),
        place("Place {D}", "Right of {A}, in row 5: column 4 or 5, and column 5 is taken.", "D",
              "D5"),
        place("The last square", "Row 3 and column 2 are left.", "V", "B3"),
    ]),
    ("Not, either-or, the only one, and an object in the same row", True, [
        say("The only one", "{B} was the **only** {one} on a stool: nobody else, not even {V}, was on one.", sq("D3", "B4")),
        place("Place {B}", "{B} was **not** in the Garden. That rules out the stool in the Garden.",
              "B", "D3"),
        say("In the same row", "{C} had a potted plant **in the row**: somewhere in the same row, at any distance. Walls do not matter. The only one is in row 1.", row("1")),
        place("Place {C}", "{C} was **not** in the Living Room, and the plant itself blocks its square.", "C", "A1"),
        say("One of two areas", "{A} was in the Hall **or** the Garden. The statement does not say which. The other statements decide.", card("A")),
        say("The Hall?", "One of these is in {C}'s column. The other is beside the plant, and {A} was **not** beside a potted plant.", sq("A2", "B2")),
        say("So the Garden", "Column 1 is {C}'s. Row 3 and column 4 are {B}'s. The stool is out too: only {B} was on a stool.", area("Garden")),
        place("Place {A}", "Without the stool, one square of the Garden is left.", "A", "C4"),
        place("The last square", "Row 2 and column 2 are left.", "V", "B2"),
    ]),
    ("Alone, alone with, exactly one other, more, and how {V} counts", True, [  # owner, 2026-12-06 (review walkthrough)
        say("Company", "These statements count who shared an [[area|area]]. {TheV} counts too, and the statement says so.", CARDS),
        say("Alone", "**Alone**: nobody else was in that [[area|area]], not even {V}.", card("A")),
        say("Alone with", "**Alone with** {C}: the [[area|area]] held exactly those two.", card("B")),
        say("Exactly 1 other", "**Exactly 1 other**: count everyone in the [[area|area]] except the one speaking, {V} included.", card("D")),
        say("{B} and {C} share an area", "{B} is in column 3 and {C} in column 1, in one [[area|area]], in different rows, and row 3 is {D}'s. Only the Bar fits, on these two squares.",
            sq("C1", "A2")),
        place("Place {B}", "Column 3 of the Bar.", "B", "C1"),
        place("Place {C}", "Column 1 of the Bar, not in {B}'s row.", "C", "A2"),
        say("{D}'s one other", "{B} and {C} were alone together, and {A} was alone. So the one other with {D} is {V}, in row 4 or row 5.", card("D")),
        say("Where {D} was", "{D} was in row 3. The Attic has no free square in rows 4 and 5, and the Lobby's only one is in {D}'s own column. The Suite has one.",
            sq("B3", "D3", "E3")),
        place("Place {D}", "Tap the square in the Suite.", "D", "D3"),
        say("More in one area", "Count the {ones} and {V}. The total in the Garden was **greater** than the total in the Lobby, so the Garden held someone. {TheV} is with {D}, and everyone else is placed: it is {A}.", area("Garden")),
        place("Place {A}", "In the Garden, columns 1, 3 and 4 are taken.", "A", "B5"),
        place("The last square", "Row 4 and column 5 are left.", "V", "E4"),
        tip("A tip for later", "{TheV} shares an [[area|area]] with exactly one {one}. So {V} is never in the area of someone who was alone, or alone with somebody else."),
    ]),
    ("Hats and glasses, {men} and {women}, and statements about everyone", True, [  # at Christmas too since 2026-12-11 (owner, batch 2, item 154)
        say("Hats and glasses", "Some {ones} wear a hat or glasses. You see it on their portrait and on their card. It only matters when a statement talks about it.", CARDS),
        say("Statements about everyone", "Nobody says these statements, and they are always true. They are about everyone in the case together, not about one {one}.", GENERAL),
        say("Everyone with glasses", "Only {B} wears glasses, so {B} was on a stool. {B} was in the Bar, and the Bar has one stool.", sq("E2")),
        place("Place {B}", "Tap the stool in the Bar.", "B", "E2"),
        say("Everyone with a hat", "{A} and {D} wear hats, so both were on the edge. {A} was in a corner too, and column 5 is {B}'s. Two corners are left.",
            sq("A1", "A5")),
        place("Place {A}", "{D} was in row 5, so the bottom corner is out.", "A", "A1"),
        say("Two on a stool", "Exactly **2** were on a stool, {V} counted too. {B} is on one. The Lobby stool is in {B}'s row, so someone, or {V}, was on the Garden stool.",
            sq("B2", "C4")),
        place("Place {C}", "The Garden stool is in column 3, and column 3 is {C}'s.", "C", "C4"),
        say("Exactly 1 other {man}", "{TheV} never counts in a statement about {men} or {women}. {B} is in the Bar, so the {man} with {C} in the Garden is {D}.",
            card("C")),
        place("Place {D}", "Row 5 of the Garden, and column 1 is {A}'s.", "D", "B5"),
        place("The last square", "Row 3 and column 4 are left.", "V", "D3"),
    ]),
    ("Two grids, the same grid, the same position on another grid", True, [
        say("Two grids", "This case has [[twogrids|two grids]]. The rule of at most one {one} per row and column holds **inside each grid**. A row Downstairs has nothing to do with a row Upstairs.",
            sq("1:A1", "1:B1", "1:C1", "1:A2", "1:B2", "1:C2", "1:A3", "1:B3", "1:C3", "2:A1", "2:B1", "2:C1", "2:A2", "2:B2", "2:C2", "2:A3", "2:B3", "2:C3")),
        say("Its own numbers", "Each [[grid|grid]] has its own rows and columns, numbered from 1, so a statement says which grid it means. Anyone can be on either grid.",
            "Spot.grid(1)"),
        place("Place {A}", "{A} was in the Hall, in a corner of the [[grid|grid]]. The Hall has one.", "A", "1:A1"),
        place("Place {B}", "{B} was on the two-seat sofa, in column 3 Downstairs: row 1 or row 2. Row 1 there is {A}'s.", "B", "1:C2"),
        say("Same position", "**Same position**, on [[twogrids|another grid]]: the same row and the same column. {B} is on {sq:1:C2}, so {D} is on {sq:2:C2}.",
            sq("1:C2", "2:C2")),
        place("Place {D}", "Tap {sq:2:C2}.", "D", "2:C2"),
        place("Place {C}", "{C} was on the [[twogrids|same grid]] as {A}, in row 3. Columns 1 and 3 Downstairs are taken.", "C", "1:B3"),
        place("Place {E}", "{E} was on the Upstairs [[grid|grid]], in column 2. Row 2 is {D}'s and a potted plant blocks row 3.", "E", "2:B1"),
        place("The last square", "Downstairs is full: three rows, three {ones}. Upstairs, row 3 and column 1 are left.", "V", "2:A3"),
        tip("Another area", "Upstairs has two [[area|areas]]. {D} was in the Bedroom, so only {E} was with {V} in the Landing."),
    ]),
    ("Seeing an object, steps apart, an object on two sides", True, [
        place("Place {D}", "{D} was on a garden bench. There is one.", "D", "D4"),
        say("On exactly 2 sides", "{C} had a bin on **exactly 2 sides**: two of the four squares above, below, left and right of that square hold a bin, in the [[samearea|same area]]. Only one square has a bin above and a bin below.", sq("E2")),  # owner, 2026-12-06 (review walkthrough)
        place("Place {C}", "Tap {sq:E2}.", "C", "E2"),
        say("Seeing", "To **see** a street lamp: look straight up, down, left or right. The first object met is a street lamp. From these two squares it is.",
            sq("A1", "C1")),
        say("What stops the view", "A wall stops the view, unless it has a window or an open door there. Any object stops it too: from these two squares, a wall or a bin hides the street lamp. {Ones} do not.",
            sq("D1", "B3")),
        say("Where {A} was", "{B} was in a column to the **left** of {A}. Nothing is left of column 1, so {A} is in column 3.", sq("C1")),
        place("Place {A}", "Tap {sq:C1}.", "A", "C1"),
        say("Steps", "**3 steps**: rows apart plus columns apart make 3. Of the squares left for {B}, left of {A}, only one is 3 steps away.", sq("A3", "B3", "A5")),
        place("Place {B}", "Tap {sq:B3}.", "B", "B3"),
        place("The last square", "Row 5 and column 1 are left.", "V", "A5"),
        tip("Steps are never diagonal", "One square up and one to the right is 2 steps, not 1. Count the rows apart, then the columns apart, and add them."),
    ]),
    ("A case with its own rule: nobody next to anybody", True, [
        say("A rule for this case", "A case can have a rule of its own, shown above the statements. Here no two {ones} were next to each other, **not even diagonally**, and {V} was next to nobody.", RULES),
        say("{D} and {A}", "{D} was exactly 1 column to the right of {A}. So {A} is in a corner of column 1, not of column 5, and {D} is in column 2. The Shop has one square there.", sq("B4")),
        place("Place {D}", "Tap {sq:B4}.", "D", "B4"),
        say("Crossed out all round", "The game also crosses out every square that touches {D}, corners included.", sq("A3", "B3", "C3", "A4", "C4", "A5", "B5", "C5")),
        place("Place {A}", "The bottom corner touches {D} diagonally, so {A} takes the top one.", "A", "A1"),
        place("Place {B}", "{B} was in the Park. Three of its squares touch {A}, and one more is in {A}'s row.", "B", "C2"),
        place("Place {C}", "{C} was in the Street. Rows 1 and 2 are taken. In row 3, column 3 is {B}'s and column 4 touches {B}.", "C", "E3"),
        place("The last square", "Row 5 and column 4 are left, and that square touches nobody.", "V",
              "D5"),
    ]),
    ("A case with its own rule: one statement is false", True, [
        say("One false statement", "The rule of this case: exactly **one** statement is false. All the others are true.", RULES),  # owner, 2026-12-08 ("One liar" until then)
        say("Two that cannot both be true", "{A} says: in row 1, and on a stool. Row 1 has no stool. One of the two is the lie.", card("A")),
        say("So the others are true", "There is only one lie, and it is one of {A}'s. Everything {B} and {C} say is true.", CARDS),
        place("Place {B}", "In the Hall, in a corner of the [[grid|grid]].", "B", "A4"),
        place("Place {C}", "Beside a flower bush, in row 2.", "C", "C2"),
        say("Which one is the lie?", "The stools: one is in {C}'s row and the other in {B}'s row. {A} was on neither. So 'on a stool' is the lie.", sq("B2", "D4")),
        place("Place {A}", "So {A}'s 'row 1' is true. Columns 1 and 3 are taken and a flower bush blocks the square in column 4.", "A", "B1"),  # owner, 2026-12-06 (review walkthrough)
        place("The last square", "Row 3 and column 4 are left.", "V", "D3"),
        tip("When you are stuck", "Start with whoever has the fewest possible squares. Read every word again. Look along rows and columns. Or ask for a hint."),
    ]),
    # Lessons 14 and 15 (owner, 2026-12-02: "teach in the tutorials, also the
    # topics" of two pages of another book): the ideas only, on boards of our
    # own. 14 needs the solver's subset and then a last in line, and later
    # its one free square (board remade 2026-12-02 when the solver learnt
    # that technique: the old board fell to it without the subset); 15 needs
    # its intersection, both the crossing kind (asserted in
    # test/data/lessons_test.dart).
    ("Two who fill two columns, and a row only one can reach", True, [
        say("Stools and round rugs", "{A} was on a stool and {B} on a round rug. All three stools and both round rugs are in columns 1 and 2.",
            sq("A1", "B1", "B4", "A3", "B5")),
        say("Two {ones}, two columns", "Whichever squares they take, {A} and {B} fill columns 1 and 2 between them, one each. Nobody else can be in those two columns.",
            sq("A1", "A2", "A3", "A4", "A5", "B1", "B2", "B3", "B4", "B5")),
        say("Only one can reach row 4", "Every row holds someone. In row 4, a potted plant and two flower bushes leave two squares, both in columns 1 and 2. So it is {A} or {B}, and {B} has no round rug there. It is {A}.",
            row("4")),
        place("Place {A}", "The stool in row 4.", "A", "B4"),
        place("Place {B}", "Column 2 is {A}'s now. {B} takes the round rug in column 1.", "B", "A3"),
        say("One free square", "Row 2 must hold someone too. Columns 1 and 2, a clothes rack and a potted plant leave one square. Someone, or {V}, is there, even before you know which. So nobody else is in column 5.",
            row("2")),
        say("Beside a flower bush", "{D} was beside a flower bush. Four squares of the Garden are beside one. Row 3 is {B}'s, and column 5 is out.",
            sq("D3", "E3", "D5", "E5")),
        place("Place {D}", "One of the four is left.", "D", "D5"),
        place("Place {C}", "{C} and {V} take the free square of row 2 and the square of row 1 in column 3. That one is beside the clothes rack, and {C} was not beside a clothes rack.", "C", "E2"),
        place("The last square", "Row 1 and column 3 are left.", "V", "C1"),
        tip("Rows and columns that are full", "Two {ones} who can only be in the same two columns fill them between them. So do two in two rows, or three in three. Nobody else fits there."),
    ]),
    ("Crossing squares: where nobody else can be", True, [
        place("Place {C}", "{C} was on the round rug. It is in the Bedroom, so {C} was in the Bedroom.", "C", "C4"),
        say("Two stools", "{A} was on a stool. The two stools are in different rows and different columns.", sq("A2", "B5")),
        say("Crossing squares", "Picture the stools as two corners of a rectangle. The other two corners share a row or a column with both stools. Whichever stool is {A}'s, nobody else can be on them.",
            sq("A5", "B2")),
        say("{B} was on a two-seat sofa", "One two-seat sofa lies in row 1, the other in column 5. {C}'s column rules out one square of the first, so three squares are left for {B}.",
            sq("D1", "E2", "E3")),
        say("One square lines up with all", "The top right corner is in row 1 and in column 5: it shares a line with all three squares left for {B}. Wherever {B} is, nobody else can be on that corner.",
            sq("E1", "D1", "E2", "E3")),
        say("{D} was in a corner", "{D} was in a corner. A potted plant fills one, and the two crossing squares you found are corners too.",
            sq("A1", "A5", "E1")),
        place("Place {D}", "Tap the corner that is left.", "D", "E5"),
        place("Place {A}", "The stool in row 5 is in {D}'s row.", "A", "A2"),
        place("Place {B}", "Column 5 is {D}'s, so {B} is on the two-seat sofa in row 1, on the square that is left.", "B", "D1"),
        place("The last square", "Row 3 and column 2 are left.", "V", "B3"),
        tip("Squares nobody else can take", "When every square left for someone shares a row or a column with one square, nobody else can be on it. A hint lights such squares too."),
    ]),
]


def dart(text):
    assert '"' not in text and "$" not in text and "\\" not in text, text
    return ('"%s"' if "'" in text else "'%s'") % text


def step_code(s):
    kind, title, text = s[0], dart(s[1]), dart(s[2])
    if kind == "say":
        tail = ", spot: %s" % s[3] if s[3] else ""
        return "LessonStep.say(%s, %s%s)" % (title, text, tail)
    if kind == "place":
        tail = ", wrong: true" if s[5] else ""
        return "LessonStep.place(%s, %s, '%s', '%s'%s)" % (title, text, s[3], s[4], tail)
    if kind == "tip":
        return "LessonStep.tip(%s, %s)" % (title, text)
    if kind in ("lift", "select", "more"):
        return "LessonStep.%s(%s, %s, '%s')" % (kind, title, text, s[3])
    return "LessonStep.%s(%s, %s)" % (kind, title, text)


def main():
    cases = (ROOT / "tool" / "lessons.txt").read_text(encoding="utf-8").split("\n====\n")
    cases = [c.strip() for c in cases if c.strip()]
    assert len(cases) == len(LESSONS), (len(cases), len(LESSONS))
    out = [
        "// WRITTEN by `py -3 tool/write_lessons.py` from tool/lessons.txt and the",
        "// steps in that script - change those, not this file.",
        "//",
        "// The tutorial lessons (docs/features/Tutorial.md): each is one hand-written",
        "// case that shows one thing, and the walkthrough that leads through it.",
        "// dart format off",
        "// ignore_for_file: lines_longer_than_80_chars",
        "",
        "import '../engine/lesson.dart';",
        "",
        "const List<Lesson> lessons = <Lesson>[",
    ]
    for n, (case, (teaches, christmas, steps)) in enumerate(zip(cases, LESSONS), start=1):
        assert case.startswith("case lesson-%02d\n" % n), case[:20]
        assert "'''" not in case
        out.append("  Lesson(")
        out.append("    teaches: %s," % dart(teaches))
        if not christmas:
            out.append("    atChristmas: false,")
        out.append("    text: '''\n%s\n'''," % case)
        out.append("    steps: <LessonStep>[")
        out.extend("      %s," % step_code(s) for s in steps)
        out.append("    ],")
        out.append("  ),")
    out.append("];")
    path = ROOT / "lib" / "lessons" / "lessons.dart"
    io.open(path, "w", encoding="utf-8", newline="\n").write("\n".join(out) + "\n")
    print("wrote %s: %d lessons, %d steps" % (path, len(LESSONS), sum(len(l[2]) for l in LESSONS)))


if __name__ == "__main__":
    main()
