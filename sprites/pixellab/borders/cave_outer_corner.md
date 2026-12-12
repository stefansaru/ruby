---
file: borders/cave_outer_corner.png
id: border_cave
variant: v1
kind: cave wall
group: wall
material: "rough cave rock"
piece: outer_corner
seamless: no
shows: "a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col"
matches_name: yes
canvas: 64x64
cap_px: 7
wall_height_px: 40
front_on: yes
tool: create_tiles_pro d3221f0b-1681-4ddf-a3e7-f74e221335e5 (raw/cave/)
source: "tile 8 whole (seam ratio 0.91)"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The rough cave rock wall class of docs/drafts/Borders.md, piece `outer_corner`. a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
