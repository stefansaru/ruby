---
file: borders/gutter_row.png
id: border_gutter
variant: v1
kind: "roof edge gutter"
group: strip
material: "roof edge gutter"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x49
front_on: yes
tool: create_1_direction_object 973438ad-8ad9-40a7-811f-0ac23d341bb5 frame 0 (raw/s6/0.png)
contains_other_kinds: []
issues: ["a whole band of roof tiles above the gutter, 49 px tall", "rises 49 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The roof edge gutter strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
