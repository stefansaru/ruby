---
file: raw/corner_counter_ne_v2.png
id: corner_counter_ne
variant: v2
kind: corner counter
group: object
shows: "an L-shaped cream kitchen counter with a sink, a potted herb plant, jars, a frying pan and a tea towel"
matches_name: yes
canvas: 128x128
object_box: 112x111
squares: corner
orientation: ne
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [home, ship, camp, hotel, ship_vintage, hotel_vintage, home_cat, paris, catcafe, rooftops, cabin, grandma]
areas: ["home:Kitchen", "ship:Galley", "camp:Kitchen", "hotel:Kitchen", "ship_vintage:Galley", "hotel_vintage:Kitchen", "home_cat:Kitchen", "paris:Bakery", "catcafe:Kitchen", "rooftops:Bakery", "cabin:Kitchen", "grandma:Kitchen"]
floors: [tile]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: "no (surface kind; this is the dressed variant, a blank one exists)"
contains: [cream worktop, sink and tap, reddish wood cupboards, potted plant, jars, frying pan, tea towel]
contains_other_kinds: [plant]
issues: ["a potted plant on the worktop: another kind of the game (8b fault 1)", "props crowding the top: jars, a frying pan and a tea towel (8b fault 3)"]
status: draft
review: ""
prompt: "L-shaped kitchen corner counter: wooden cupboard doors below, a light stone worktop, a sink in the bend, an L of three squares: the left arm two squares tall and the bottom arm two squares wide, the top-right quarter empty"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

The cream L counter with a small potted herb plant and spice jars on the upper arm, a black frying pan and a folded tea towel on the bottom run, sink and tap in the corner.
