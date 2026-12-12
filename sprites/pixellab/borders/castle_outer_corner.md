---
file: borders/castle_outer_corner.png
id: border_castle
variant: v1
kind: castle wall
group: wall
material: "rough castle blocks, narrow shuttered opening"
piece: outer_corner
seamless: no
shows: "a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col"
matches_name: yes
canvas: 64x64
cap_px: 9
wall_height_px: 40
front_on: yes
tool: create_tiles_pro 19a8f9f1-b62e-4d32-9afe-9f3ed57672b2 (raw/castle/)
source: "tile 2 whole (seam ratio 0.97)"
contains_other_kinds: []
issues: []
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The rough castle blocks, narrow shuttered opening wall class of docs/drafts/Borders.md, piece `outer_corner`. a room's corner: the wall runs right, the cap runs down from its left end; assembled by code from wall_row and cap_col. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
