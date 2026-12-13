---
file: raw/serving_counter_lying_v1.png
id: serving_counter_lying
variant: v1
kind: serving counter
group: object
shows: "a steel serving counter with trays of food, ladles and a stack of plates, a stray fragment at the bottom"
matches_name: yes
canvas: 128x128
object_box: 116x109
squares: 2
orientation: lying
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [school, school_xmas]
areas: ["school:Canteen", "school_xmas:Canteen"]
floors: [tile]
occupancy: block
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no   # a surface kind (table_tops.dart); this is the drawn-top variant
contains: [steel counter, food trays, ladles, stack of plates, utensil pot, sneeze guard]
contains_other_kinds: []
issues: ["crowded top (fault 3)"]
status: "not ok"
review: "owner 2026-12-13 (input/partB_choices.txt): out of the game (moved to the sapphire pack); never laid again"
---

A steel counter under a sneeze guard with six trays of food (stew, peas, pasta), ladles, a utensil pot at the left and a stack of plates at the right. A small grey piece of some other drawing pokes up from the bottom edge below it.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): removed the stray grey fragment of another drawing cut by the bottom edge (158 px).
