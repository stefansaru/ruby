---
file: raw/serving_counter_lying_v2.png
id: serving_counter_lying
variant: v2
kind: serving counter
group: object
shows: "a steel serving counter with bowls and trays of food, a side tray stack, a stray fragment at the bottom"
matches_name: yes
canvas: 128x128
object_box: 117x111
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
contains: [steel counter, bowls of soup, food trays, tray stack, control panel, sneeze guard]
contains_other_kinds: []
issues: ["crowded top (fault 3)"]
status: "not ok"
review: "owner 2026-12-13 (input/partB_choices.txt): out of the game (moved to the sapphire pack); never laid again"
---

A steel counter with soup bowls and trays of salad and cakes under a guard, a stack of trays on a side shelf at the left and a small control panel in the front. A stray grey fragment shows at the bottom edge.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): removed the stray grey fragment of another drawing cut by the bottom edge (159 px).
