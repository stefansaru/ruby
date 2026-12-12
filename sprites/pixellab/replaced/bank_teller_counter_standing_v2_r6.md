---
file: raw/bank_teller_counter_standing_v2.png
id: bank_teller_counter_standing
variant: v2
kind: bank teller counter
group: object
shows: "an L-shaped bank counter with a brass teller grille and a separate small side cabinet with a sign"
matches_name: yes
canvas: 128x128
object_box: 82x107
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
issues: ["an L-shaped layout, not one straight counter down the column (fault 4)", "a separate small cabinet with a framed sign stands beside it (where the owner's stool was)"]
status: draft
review: "owner 2026-12-12 (review 2): bank_teller_counter_standing -> not OK: v2 (pelase remove stool on v2)"
---

A dark wood counter with an arched brass grille on its front corner, a long back desk running up the picture, and beside it a separate small dark cabinet with a drawer and a framed notice on top. Reads as an L of furniture rather than one counter.
