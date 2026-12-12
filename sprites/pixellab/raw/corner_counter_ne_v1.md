---
file: raw/corner_counter_ne_v1.png
id: corner_counter_ne
variant: v1
kind: corner counter
group: object
shows: "an L-shaped grey kitchen counter with a sink, bread on a cutting board with a knife, a stack of bowls and a hanging tea towel"
matches_name: yes
canvas: 128x128
object_box: 113x112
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
contains: [grey worktop, sink and tap, dark wood cupboards, bread loaf on cutting board, knife, stack of bowls/plates, tea towel]
contains_other_kinds: []
issues: ["props crowding the top: bread board with knife, a stack of bowls and a tea towel (8b fault 3)"]
status: draft
review: ""
prompt: "L-shaped kitchen corner counter: wooden cupboard doors below, a light stone worktop, a sink in the bend, an L of three squares: the left arm two squares tall and the bottom arm two squares wide, the top-right quarter empty"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
---

The grey L counter of blank v1 dressed with a loaf on a cutting board and a knife on the upper arm, a stack of plates and bowls and a hanging tea towel at the right end.
