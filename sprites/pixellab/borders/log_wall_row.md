---
file: borders/log_wall_row.png
id: border_log
variant: v1
kind: log wall
group: wall
material: "stacked round logs"
piece: wall_row
seamless: yes
shows: "wall along a row, drawn solid (the view makes the face see-through); its top 9 px are the cap"
matches_name: yes
canvas: 64x40
cap_px: 9
wall_height_px: 40
front_on: yes
tool: create_tiles_pro 8f2ab4be-682a-4256-8cde-4267919d01f3 (raw/log/)
source: "tile 0 made periodic (seam ratio was 2.67)"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The stacked round logs wall class of docs/drafts/Borders.md, piece `wall_row`. wall along a row, drawn solid (the view makes the face see-through); its top 9 px are the cap. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
