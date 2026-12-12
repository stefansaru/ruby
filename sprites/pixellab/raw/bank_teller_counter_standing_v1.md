---
file: raw/bank_teller_counter_standing_v1.png
id: bank_teller_counter_standing
variant: v1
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
contains: [dark wood front counter, brass-framed glass screen with arched opening, raised back desk, open ledger, ink pot and pen]
contains_other_kinds: []
issues: []
status: draft
review: ""
---

A dark wood counter front across the bottom with a brass-framed glass screen standing on it, and a second higher desk reaching up behind it to the top of the picture, so the whole reads as an L. An open ledger and an ink pot with a pen on the counter.

Redraw round 6 (2026-12-12, narrow): the old picture was wider than its one column (docs/Art.md 13); this one is 64 px wide and 109 tall (1-direction object, 128 canvas, 67 px wide, narrowed to 64 by taking out its 3 most repeated columns), prompt as before plus "narrow: exactly one board column wide, at most 60 px wide, running from the top of the picture to the bottom, lying on the floor, not upright, not wider than one column". The old picture is replaced/bank_teller_counter_standing_v1_r6.png.
