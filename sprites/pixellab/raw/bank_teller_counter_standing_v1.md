---
file: raw/bank_teller_counter_standing_v1.png
id: bank_teller_counter_standing
variant: v1
kind: bank teller counter
group: object
shows: "an L-shaped bank counter with a brass-framed glass screen, a desk behind, papers and an ink pot"
matches_name: yes
canvas: 128x128
object_box: 82x114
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
issues: ["an L-shaped layout seen from the front, not one straight counter running down the column (fault 4)", "props on top: ledger and ink pot"]
status: draft
review: "owner 2026-12-12 (review 2): bank_teller_counter_standing -> not OK: v2 (pelase remove stool on v2)"
---

A dark wood counter front across the bottom with a brass-framed glass screen standing on it, and a second higher desk reaching up behind it to the top of the picture, so the whole reads as an L. An open ledger and an ink pot with a pen on the counter.
