---
file: replaced/serving_counter_standing_v2_r4.png
id: serving_counter_standing
variant: v2
kind: serving counter
group: object
shows: "a steel canteen counter with salads, sandwiches and cakes under a glass guard and stacks of plates"
matches_name: yes
canvas: 128x128
object_box: 79x128
squares: 2
orientation: standing
front_on: no
modes: [detective, cats, christmas]
periods: [today]
places: [school, school_xmas]
areas: ["school:Canteen", "school_xmas:Canteen"]
floors: [tile]
occupancy: block
backed: no
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: "no (surface kind; this is the dressed variant, a blank one exists)"
contains: [steel counter, glass guard, salads, sandwiches, cakes, stacks of plates, tray rail]
contains_other_kinds: []
issues: ["an angled assemblage, not a straight counter running down the column (8b fault 4)", touches the top and bottom edges of the canvas (cut)]
status: replaced
review: ""
prompt: "canteen serving counter: stainless steel with trays of food under a glass sneeze guard, standing down a column: seen from its short end, the long top a strip running up the picture, the front panel along the LEFT side, the staff side on the right left open with room for a person, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: an angled assemblage, cut by the canvas edge"
---

Steel counter with salads, sandwiches and little cakes behind glass, stacks of white plates at the bottom, a tray rail on the left and a side unit. Fills the canvas height and touches both edges.
