---
file: borders/plank_wall_row.png
id: border_plank
variant: v1
kind: plank wall
group: wall
material: "weathered weatherboard planks"
piece: wall_row
seamless: yes
shows: "wall along a row, drawn solid (the view makes the face see-through); its top 4 px are the cap"
matches_name: yes
canvas: 64x40
cap_px: 4
wall_height_px: 40
front_on: yes
tool: create_tiles_pro 48fbb328-c592-4cf5-884e-42c61d96733f (raw/plank/)
source: "tile 8 made periodic (seam ratio was 2.48)"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The weathered weatherboard planks wall class of docs/drafts/Borders.md, piece `wall_row`. wall along a row, drawn solid (the view makes the face see-through); its top 4 px are the cap. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
