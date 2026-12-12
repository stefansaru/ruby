---
file: raw/corner_cafe_counter_sw_v2.png
id: corner_cafe_counter_sw
variant: v2
kind: corner cafe counter
group: object
shows: "a stepped dark cafe counter with an espresso machine, grinder, jars, two potted plants, a cookie dome and a coffee bag"
matches_name: yes
canvas: 128x128
object_box: 110x110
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
contains: [dark counter, espresso machine, grinder, jars, two potted plants, cookie dome, coffee bag, menu cards]
contains_other_kinds: [plant, cake stand]
issues: [two potted plants on it (fault 1), the small coffee bag on the lower edge the owner asked to remove is still there, stepped outline, crowded top (fault 3)]
status: draft
review: "owner 2026-12-12 (review 2): corner_cafe_counter_sw -> not OK: v2 (please remove the small object on the edge of the bottom of the counter in v2)"
---

A dark counter with a stepped outline: espresso machine and grinder at the top left, jars and two potted plants at the top right, a glass cookie dome on the corner, and on the lower block a small coffee bag and menu cards.
