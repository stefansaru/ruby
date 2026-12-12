---
file: borders/wood_railing_row.png
id: border_wood_railing
variant: v1
kind: "wooden porch railing"
group: strip
material: "wooden porch railing"
piece: row
seamless: yes
shows: "the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns)"
matches_name: yes
canvas: 64x26
front_on: yes
tool: create_1_direction_object e9a9dbd2-151c-454f-98a6-5d5552f6118f frame 4 (raw/s3/4.png)
contains_other_kinds: []
issues: ["the 16 px repeat keeps balusters only: no post in the run (posts in corner and end)", "rises 26 px, over the 16 px a low wall may stand (Borders.md 1)"]
status: draft
sources: "prompt: material; seen: shows, issues; code: crop and seams"
---

The wooden porch railing strip of docs/drafts/Borders.md 5.2, piece `row`: the strip along a row, made to repeat every 64 px (a segment cut where it matches itself, widened by repeating flat columns). Transparent background, bold dark outline, light from the upper left. Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
