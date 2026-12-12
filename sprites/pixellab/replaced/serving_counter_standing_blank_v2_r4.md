---
file: replaced/serving_counter_standing_blank_v2_r4.png
id: serving_counter_standing
variant: blank_v2
kind: serving counter
group: object
shows: "a stainless steel canteen counter with a glass guard, empty wells, tray rail and a fridge base, angled"
matches_name: yes
canvas: 128x128
object_box: 74x112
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
blank_top: yes (surface kind; this is the blank variant)
contains: [steel counter, glass guard, empty wells, tray rail, fridge base with glass doors]
contains_other_kinds: []
issues: ["not a straight counter running down the column: an angled assemblage (8b fault 4)"]
status: replaced
review: ""
prompt: "canteen serving counter: stainless steel with trays of food under a glass sneeze guard, standing down a column: seen from its short end, the long top a strip running up the picture, the front panel along the LEFT side, the staff side on the right left open with room for a person, two squares long"
sources: "data: kind, squares, orientation, modes, periods, places, areas, floors, occupancy, backed, tall, emits_light, animated, casts_shadow, blank_top (prompts.json, lib/data, lib/widgets, anim/); prompt: prompt; seen: shows, matches_name, canvas, object_box, front_on, contains, contains_other_kinds, issues"
replaced_note: "fix round 4: an angled assemblage"
---

Like blank v1 with a glass-fronted fridge base at the bottom right; steel units at different angles, not one straight counter.
