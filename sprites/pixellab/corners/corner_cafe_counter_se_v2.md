---
file: corners/corner_cafe_counter_se_v2.png
id: corner_cafe_counter_se
variant: v2
kind: corner cafe counter
group: object
shows: "an L-shaped dark wood café counter with potted plants, jars, an espresso machine, a cookie bowl and papers"
matches_name: yes
canvas: 128x128
object_box: 110x110
squares: "corner"
orientation: se
front_on: yes
modes: ["detective", "cats", "christmas"]
periods: ["today"]
places: ["beach", "city", "park", "museum", "catcafe", "winterpark"]
areas: ["beach:Cafe", "city:Cafe", "park:Cafe", "museum:Cafe", "catcafe:Cafe Room", "winterpark:Cafe"]
floors: ["wood"]
occupancy: behind
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: "no (surface kind; this is the drawn-top variant, a blank variant exists)"
contains: ["dark wood L counter (empty quarter at bottom right)", "two small potted plants", "canisters", "black espresso machine", "grinder", "bowl of cookies", "papers", "small object on the bottom-right edge"]
contains_other_kinds: ["plant"]
issues: ["potted plants on the counter (plant is a kind of its own)", "crowded top (fault 3)", "a small object sits on the bottom-right edge of the front run (owner flagged it on the earlier set)"]
status: draft
review: "owner 2026-12-12 (second review, on the earlier set): not OK: v2 (please remove the small object on the edge of the bottom of the counter in v2)"
---
A dark weathered-wood L counter, empty in the bottom-right quarter. On the back run: two potted plants, canisters, a black espresso machine and a grinder; on the left run a bowl of cookies and loose papers. A small item perches on the right end of the lower run. Staff may stand behind it when it lies across (behindKinds).
