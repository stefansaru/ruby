---
file: raw/shop_counter_lying_v2.png
id: shop_counter_lying
variant: v2
kind: shop counter
group: object
shows: "a dark wood shop counter with a black cash register, and a stray till fragment at the bottom edge; the cash register seen from the back"
matches_name: yes
canvas: 128x128
object_box: 96x118
squares: 2
orientation: lying
front_on: yes
modes: [detective, cats]
periods: [today]
places: [museum, paris]
areas: ["museum:Gift Shop", "paris:Bookshop"]
floors: [tile, carpet]
occupancy: behind
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: "yes (kind has a blank variant; this is the filled one)"
contains: [dark wood counter, drawer, planked front, black cash register at the right, stray fragment at the bottom left]
contains_other_kinds: []
issues: []
status: draft
---

A dark weathered counter with a drawer and planked front, an old black cash register at its right end. A second fragment of a till is cut off by the bottom edge of the canvas at the lower left.

Fix 2026-12-12 (free fixes, Pillow, no PixelLab): removed the stray second cash register fragment cut by the bottom edge (291 px).

Since 2026-12-12 night (owner, 22:18, input/behind_1-3.png: "it's unclear what "behind the counter" means because the objects on the counter are facing the opposite way"): an edit_image_pro_flash of the installed drawing, its props turned to show their backs to the customer's side (the camera); the counter itself unchanged.
The draft before: sprites/pixellab/replaced/shop_counter_lying_v2_r8.png.
