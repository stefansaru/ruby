---
file: borders/station_railing_row.png
id: border_station_railing
variant: v1
kind: "station railing"
group: strip
material: "station railing"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x31
front_on: yes
tool: create_1_direction_object 973438ad-8ad9-40a7-811f-0ac23d341bb5 frame 12 (raw/s6/12.png)
contains_other_kinds: []
issues: ["rises 31 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The station railing strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
