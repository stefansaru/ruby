---
file: raw/park_bench_lying_v1.png
id: park_bench_lying
variant: v1
kind: park bench
group: object
shows: "a wooden slatted park bench with black iron ends, front-on"
matches_name: yes
canvas: 192x192
object_box: 192x65
squares: 3
orientation: lying
front_on: yes
modes: [detective, cats, christmas]
periods: [today]
places: [train, park, train_vintage, snowtrain, winterpark]
areas: ["train:Platform 1", "train:Platform 2", "train:Platform 3", "train:Garden", "park:Lawn", "park:Path", "train_vintage:Platform 1", "train_vintage:Platform 2", "train_vintage:Platform 3", "train_vintage:Garden", "snowtrain:Platform 1", "snowtrain:Platform 2", "snowtrain:Platform 3", "winterpark:Snowy Lawn", "winterpark:Snowy Path"]
floors: [stone, grass, path, snowy_path, snow]
occupancy: sit
tall: no
emits_light: no
animated: no
casts_shadow: yes
blank_top: no
contains: [wooden seat slats, wooden backrest slats, black iron arm-ends and legs]
contains_other_kinds: []
issues: []
status: draft
review: "owner 2026-12-12 (review_2.txt): park_bench_lying -> not OK: v1 (please remove grassland under v1)"
---

A park bench seen from the front: brown wooden slats for its seat and back, curled black iron arm-ends and legs. No ground under it. At 142 px it is short for three squares (192); the gaps between slats are natural.

Fix round 7 (2026-12-12, minor list): lengthened to 180 px of the 192 canvas so it fills its three squares (one slat column in its middle repeated, Pillow; no rescaling, every pixel kept whole). The old picture is replaced/park_bench_lying_v1_r7.png.

Replaced on 2026-12-12 by the gameplay audit fix: three squares long, low (A-08) (old drawing in replaced/park_bench_lying_v1_r7.png).

Merge of 2026-12-12 (main's fix round 7 and the gameplay audit both changed this drawing): the audit's kept: three squares long and low, which covers main's fault (short) too. Main's round-7 picture is kept as replaced/park_bench_lying_v1_r7main.png.
