---
file: borders/castle_window.png
id: border_castle
variant: v1
kind: castle wall
group: wall
material: "rough castle blocks, narrow shuttered opening"
piece: window
seamless: yes
shows: "a window opening with a low sill; the opening above the sill is an empty (transparent) gap"
matches_name: yes
canvas: 64x40
cap_px: 9
wall_height_px: 40
front_on: yes
tool: create_tiles_pro 19a8f9f1-b62e-4d32-9afe-9f3ed57672b2 (raw/castle/)
source: "tile 7, columns 21-42"
contains_other_kinds: []
issues: ["the opening is about 14 px wide, not as narrow as asked; the shuttered variant is window_shuttered"]
status: draft
sources: "prompt: material; seen: shows, issues; code: assembly and seams"
---

The rough castle blocks, narrow shuttered opening wall class of docs/drafts/Borders.md, piece `window`. a window opening with a low sill; the opening above the sill is an empty (transparent) gap. Light from the upper left, no dark outline (segmentation mode). Seams checked 4 long with Pillow (raw/seam_walls.png, raw/seam_strips_a.png, raw/seam_strips_b.png).
