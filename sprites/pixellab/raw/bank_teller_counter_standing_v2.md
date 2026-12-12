---
file: raw/bank_teller_counter_standing_v2.png
id: bank_teller_counter_standing
variant: v2
kind: bank teller counter
group: object
shows: "redrawn narrow: 64 px wide, 109 tall, down one column"
matches_name: yes
canvas: 128x128
object_box: 64x109
squares: 2
orientation: standing
front_on: no
modes: [detective, cats]
periods: [today]
places: [city]
areas: ["city:Bank"]
floors: [carpet]
occupancy: behind   # in Detective and Christmas; in a Cats case a cat is on it
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no   # a surface kind (table_tops.dart); this is the drawn-top variant
contains: [dark wood counter, brass teller grille, back desk, small cabinet with drawer, framed sign]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A dark wood counter with an arched brass grille on its front corner, a long back desk running up the picture, and beside it a separate small dark cabinet with a drawer and a framed notice on top. Reads as an L of furniture rather than one counter.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 64 px wide and 109 tall (1-direction object, 128 canvas, 67 px wide, narrowed to 64 by taking out its 3 most repeated columns), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/bank_teller_counter_standing_v2_r6.png.
