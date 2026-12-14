/// The scenes on the three mode doors of the main page (owner, 2026-12-14:
/// "each door shows a tiny board scene in the game's own art ... illustrating
/// the rule printed under it"; APP-UX-017). Each is a small case, in the
/// text format of docs/Levels.md, that no pack holds and nobody plays: the
/// board widget draws it as it draws a case, with its floors, walls,
/// objects, heads and life. Before 2026-12-14 the doors showed drawn doors
/// (`ui/door_detective`, `ui/door_cats`, `ui/door_christmas`).
///
/// Each text has a `solution` line, as every case the board draws must,
/// with the silent piece in it; the door places only the people it shows
/// ([doorSceneShown]).
library;

/// Detective, "Never two people in one row or one column": a corner of a
/// house, the Living Room on the left with its door onto the Garden, Anna
/// inside beside the door and Ben out in the Garden, on another row and
/// another column. The ruby (V) stands in the Garden in the solution and
/// is not shown.
const String detectiveScene = '''
case door-detective
setting home
area L Living Room
area G Garden
kind Z block floor lamp
kind p block plant
kind e block tree
kind 3 block flower bush
grid Home 3 4
LZ. L.. G.. Ge.
L.. L.. G.. G3.
Lp. L.. G.. G..
open Home 2 2 E door
open Home 1 1 N window
person A Anna f
person B Ben m
silent V Vera f
solution A=1:2:2 B=1:3:4 V=1:1:3
''';

/// Cats, "Cats don't go in the water": a cat on the meadow of an orchard,
/// at the edge of a pond with a duck on it, the water closed to cats
/// (GEN-070). The mouse (V) is in the Orchard in the solution and is not
/// shown.
const String catScene = '''
case door-cats
setting farm_cat
area O Orchard
area P Pond
closed P
kind x block apple tree
kind k block small rock
kind e block duck
grid Farm 3 4
Ox. O.. O.. Ok.
O.. O.. P.. P..
O.. P.. Pe. P..
person A Ada f
silent V Vera f
solution A=1:2:2 V=1:1:3
''';

/// Christmas, "Frosty never goes indoors or into vehicles": Frosty out on
/// the snow of the village lane, a lantern and a fir tree beside him, the
/// Bakery's door behind and a sledge he keeps off. The lost star (?) lies
/// on the lane in the solution and is not shown. Its id is one on which
/// the snow falls from the start (`WeatherPlan`: two Christmas ids in
/// three; `door-christmas` is not one).
const String christmasScene = '''
case door-frosty
setting village
lost star
area B Bakery
area S Snowy Lane
kind Z block floor lamp
kind x block fir tree
kind l block lantern
kind j sit sledge
grid Village 3 4
BZ. B.. Sx. S..
S.. S.. S.. Sl.
S.. Sj. S.. S..
open Village 1 2 S door
open Village 1 1 W window
person F Frosty m
silent ? Star m
solution F=1:2:2 ?=1:3:4
''';

/// The people each scene shows, by letter: everyone but the silent piece.
const Map<String, List<String>> doorSceneShown = <String, List<String>>{
  'door-detective': <String>['A', 'B'],
  'door-cats': <String>['A'],
  'door-frosty': <String>['F'],
};
