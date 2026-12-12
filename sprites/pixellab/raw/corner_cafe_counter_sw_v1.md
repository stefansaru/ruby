---
file: raw/corner_cafe_counter_sw_v1.png
id: corner_cafe_counter_sw
variant: v1
kind: corner cafe counter
group: object
shows: "a stepped dark cafe counter with a cake dome, an espresso machine, bottles, cups and stacked plates"
matches_name: yes
canvas: 128x128
object_box: 110x112
squares: corner
orientation: sw
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [beach, city, park, museum, catcafe, winterpark]
areas: ["beach:Cafe", "city:Cafe", "park:Cafe", "museum:Cafe", "catcafe:Cafe Room", "winterpark:Cafe"]
floors: [wood]
occupancy: behind   # in Detective and Christmas; in a Cats case a cat is on it
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no   # a surface kind (table_tops.dart); this is the drawn-top variant
contains: [dark counter, glass cake dome, jar, espresso machine, bottles, cups, stacked plates]
contains_other_kinds: [cake stand]
issues: ["stepped, Z-like outline rather than a clean L", crowded top (fault 3)]
status: draft
review: "owner 2026-12-12 (review 2): corner_cafe_counter_sw -> not OK: v2 (please remove the small object on the edge of the bottom of the counter in v2)"
---

A dark counter running across the top and down the right, with an extra block jutting at the bottom so the outline steps. A glass cake dome, a jar, a copper espresso machine, bottles, cups and a pile of plates crowd its top.
