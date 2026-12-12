---
file: borders/ship_rail_row.png
id: border_ship_rail
variant: v1
kind: "ship's rail"
group: strip
material: "ship's rail"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x20
front_on: yes
tool: create_1_direction_object e9a9dbd2-151c-454f-98a6-5d5552f6118f frame 12 (raw/s3/12.png)
contains_other_kinds: []
issues: ["rises 20 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The ship's rail strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
