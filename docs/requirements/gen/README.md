# GEN register — engine and generator requirements

These are the rules the engine, the generator and the shipped packs must keep.
They are machine-checked: `test/requirements_test.dart` fails when a requirement
here is not cited by a test, or when a test cites an id that is not here.
(2026-11-24: copied from the register pushy uses, because a requirement nobody
tests is a wish.)

Conventions:

- One file per id, from `_TEMPLATE.md`: Requirement, Why, How it is enforced, Covered by.
- A test cites a requirement by putting the id at the start of its name.
- Ids are never reused or renumbered. A retired requirement keeps its file with
  `**Status:** retired` and the date (GEN-092, 2026-12-12), and stays cited by a
  test that checks it is retired.
- Player-facing behaviour (screens, hints as shown, the purchase) is in the APP
  requirements, see [../Requirements.md](../Requirements.md).

| Id | Requirement |
|---|---|
| [GEN-001](GEN-001.md) | One person per row and column on each grid |
| [GEN-002](GEN-002.md) | A person stands on floor or on an object that can hold one |
| [GEN-003](GEN-003.md) | The answer is the one other person in the silent piece's area |
| [GEN-004](GEN-004.md) | Every clue has one meaning |
| [GEN-005](GEN-005.md) | Words about a square mean one thing |
| [GEN-006](GEN-006.md) | The parser is the validator |
| [GEN-007](GEN-007.md) | A stated solution must solve the case |
| [GEN-008](GEN-008.md) | The silent piece gives no statement |
| [GEN-009](GEN-009.md) | Writing a parsed case gives the same text back |
| [GEN-010](GEN-010.md) | A shipped case has exactly one solution |
| [GEN-011](GEN-011.md) | One liar means exactly one false statement |
| [GEN-012](GEN-012.md) | No-touch means not even diagonally |
| [GEN-013](GEN-013.md) | The logic solver is never wrong |
| [GEN-014](GEN-014.md) | Every shipped case is solved without guessing |
| [GEN-015](GEN-015.md) | A case's tier is the hardest technique it needs |
| [GEN-016](GEN-016.md) | The same config gives the same case |
| [GEN-017](GEN-017.md) | A config that makes no sense is refused by field |
| [GEN-018](GEN-018.md) | Gates run in a fixed order and are counted |
| [GEN-019](GEN-019.md) | No statement can be left out |
| [GEN-020](GEN-020.md) | Every suspect says something |
| [GEN-021](GEN-021.md) | No statement gives the answer away |
| [GEN-022](GEN-022.md) | Packs are generated source and can be rebuilt exactly |
| [GEN-023](GEN-023.md) | The engine decides, the view draws |
| [GEN-024](GEN-024.md) | Wording is plain and exact |
| [GEN-025](GEN-025.md) | Clues in a case are a mix |
| [GEN-026](GEN-026.md) | The solver explains itself and accepts the player's placements |
| [GEN-027](GEN-027.md) | Grids need not be square |
| [GEN-028](GEN-028.md) | Packs are well formed as a set |
| [GEN-029](GEN-029.md) | Every object stands in an area it belongs in |
| [GEN-030](GEN-030.md) | The silent piece is listed last and has the letter V |
| [GEN-031](GEN-031.md) | The silent piece is placed last |
| [GEN-032](GEN-032.md) | Tutorial and easy cases need no technique beyond clue and single |
| [GEN-033](GEN-033.md) | A case has no title; only a lesson has its own (amended 2026-12-11: the case titles retired) |
| [GEN-034](GEN-034.md) | No door or window unless a clue uses it |
| [GEN-035](GEN-035.md) | Extra statements are true and never needed |
| [GEN-036](GEN-036.md) | A statement's mark follows the placements |
| [GEN-037](GEN-037.md) | A case made on request is as sound as a shipped one |
| [GEN-038](GEN-038.md) | The rules have a second witness |
| [GEN-039](GEN-039.md) | A case seen in a mirror is the same puzzle |
| [GEN-040](GEN-040.md) | Play never breaks the board |
| [GEN-041](GEN-041.md) | The sentence says what the clue means |
| [GEN-042](GEN-042.md) | A Christmas case has its own places, the fixed cast and something lost |
| [GEN-043](GEN-043.md) | A case told about a thing says so wherever the thing is counted |
| [GEN-044](GEN-044.md) | A door joins a building |
| [GEN-045](GEN-045.md) | A landmark stands once in a room |
| [GEN-046](GEN-046.md) | One name, one meaning, one or more shapes; long and cornered objects lie whole |
| [GEN-047](GEN-047.md) | The object someone is on is not beside them |
| [GEN-048](GEN-048.md) | A room named after a thing shows that thing |
| [GEN-049](GEN-049.md) | Nobody on an X is said to be beside an X |
| [GEN-050](GEN-050.md) | A diving board is fixed at the pool's edge |
| [GEN-051](GEN-051.md) | A pier touches water |
| [GEN-052](GEN-052.md) | A hint walk uses nothing it has not shown |
| [GEN-053](GEN-053.md) | A footbridge crosses water |
| [GEN-054](GEN-054.md) | An outdoor room reaches the open air |
| [GEN-055](GEN-055.md) | A room of water has four squares or more |
| [GEN-056](GEN-056.md) | Objects of one kind can be counted at a glance |
| [GEN-057](GEN-057.md) | A grid's name agrees with its rooms |
| [GEN-058](GEN-058.md) | Nothing but what belongs on ice stands on an ice floor |
| [GEN-059](GEN-059.md) | No victim: every case is about something to find, and the find is never a person to the rules |
| [GEN-060](GEN-060.md) | No player-facing English speaks of a crime of violence, and no language speaks of a theft |
| [GEN-061](GEN-061.md) | Three modes, each with its own places and its own six levels of a hundred |
| [GEN-062](GEN-062.md) | An extra narrows its speaker's squares, never to one square |
| [GEN-063](GEN-063.md) | No two people make the same statement |
| [GEN-064](GEN-064.md) | A kind not drawn yet, and a room that needs one, wait outside the packs |
| [GEN-065](GEN-065.md) | Every case is one puzzle with only the statements on its cards |
| [GEN-066](GEN-066.md) | Who had an X in their row or column was not on an X |
| [GEN-067](GEN-067.md) | Generation is bounded and needs no hand-searched seed |
| [GEN-068](GEN-068.md) | A hint step says which square a statement about others takes, and why |
| [GEN-069](GEN-069.md) | No two object names one could take for the other |
| [GEN-070](GEN-070.md) | In Cats mode a cat is only on what a cat can be on, and never in the water |
| [GEN-071](GEN-071.md) | In Christmas mode the reindeer stay out of people's buildings and Frosty never goes indoors |
| [GEN-072](GEN-072.md) | Furniture comes in groups: a table with a chair, a desk with a chair, a sofa with a rug or an armchair |
| [GEN-073](GEN-073.md) | In Cats mode a cat also sits on furniture tops that block for people |
| [GEN-074](GEN-074.md) | The one object of its kind takes the definite article |
| [GEN-075](GEN-075.md) | The solved line says who, the find, its area, and the object on the find's square |
| [GEN-076](GEN-076.md) | An area named after a plant drawn in it reads as its garden |
| [GEN-077](GEN-077.md) | People sit only at the back of a tractor; a cat is on either square |
| [GEN-078](GEN-078.md) | A person is in a vehicle and a cat on it; the card of an object speaks of the mode in play |
| [GEN-079](GEN-079.md) | A corner bench has one back against its area's edge |
| [GEN-080](GEN-080.md) | A window seat has its window on an outer wall |
| [GEN-081](GEN-081.md) | In Cats mode no cat and no find stands on anything holding water |
| [GEN-082](GEN-082.md) | A book slot has a random code, at least three digits from every code ever issued |
| [GEN-083](GEN-083.md) | A printed book is in the app: its cases are the packs', numbered in page order |
| [GEN-084](GEN-084.md) | A liar case does not give its lie away at a glance |
| [GEN-085](GEN-085.md) | A printed book's cases stand among the game's cases of their level |
| [GEN-086](GEN-086.md) | The rooms of a home keep their sizes in order: no bathroom or hall larger than a bedroom or a kitchen, the living room the largest |
| [GEN-087](GEN-087.md) | Every room indoors has its windows: one per four pieces of outer wall, at most three |
| [GEN-088](GEN-088.md) | A room indoors with no window keeps a lamp |
| [GEN-089](GEN-089.md) | A place lays out its areas by a plan, and a place without one grows as before |
| [GEN-090](GEN-090.md) | A house is laid out as a plan: rooms as rectangles round a spine, the outdoors along a side |
| [GEN-091](GEN-091.md) | Doors are a plan: every room of a building is reached through doors, one door leads outside, no door opens onto an object |
| [GEN-092](GEN-092.md) | A train is a row of cars from the engine, with the outdoors beside it (retired 2026-12-12: GEN-100) |
| [GEN-093](GEN-093.md) | A place by the water lays its canal as a band and its sheds as rectangles |
| [GEN-094](GEN-094.md) | An open-air place lays a stream one square wide, crossed by two plank bridges |
| [GEN-095](GEN-095.md) | A place in a second period is a copy with a base |
| [GEN-096](GEN-096.md) | No two areas of water side by side |
| [GEN-097](GEN-097.md) | A door is open or closed: a closed door stops the view |
| [GEN-098](GEN-098.md) | A counter never shows the player its back |
| [GEN-099](GEN-099.md) | A person can stand behind a counter where staff stand (retired 2026-12-13: nobody stands on one; "beside") |
| [GEN-100](GEN-100.md) | A train is a station: cars two squares wide, a car an area, the engine a nose and a cab (tracks one square wide until 2026-12-12) |
| [GEN-101](GEN-101.md) | In Cats mode "Cats don't go in the water" covers every object that holds water |
| [GEN-102](GEN-102.md) | In Cats mode one rule names every object a cat cannot sit on |
| [GEN-103](GEN-103.md) | A ski resort's lift: pylons in one line from the Car Park to the Summit, a ski chair between each two, the Piste along it |
| [GEN-104](GEN-104.md) | A station's engine has no window |
| [GEN-105](GEN-105.md) | A case made on request follows the filter of the mode's list |
| [GEN-106](GEN-106.md) | "Beside" says its area where it matters |
| [GEN-107](GEN-107.md) | No window or door on the board's bottom edge |
| [GEN-108](GEN-108.md) | The printed books' cases are frozen: each code keeps its case |
| [GEN-109](GEN-109.md) | A waterfall stands on the stream only, one square, never on a bridge |
