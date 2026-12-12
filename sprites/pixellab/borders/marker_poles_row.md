---
file: borders/marker_poles_row.png
id: border_marker_poles
variant: v1
kind: "snow marker poles"
group: strip
material: "snow marker poles"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x18
front_on: yes
tool: create_1_direction_object 7291fc28-a484-47fd-aace-1c2e740cdce6 frame 8 (raw/s5/8.png)
contains_other_kinds: []
issues: ["rises 18 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The snow marker poles strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
