---
name: "apply_tint takes three to five frames on some of ABL's maps"
description: "On 21 of ABL's maps one application of the screen tint costs 700 to 1300 lines of the line profiler, against 100 to 300 on the rest; a tint set at once loses three to five frames there, and a fade loses them on every step"
type: bug
status: testing
status-changed: 2026-12-17T04:04:40-03:00
created: 2026-12-04T23:29:29-03:00
assignee: taro
agents: [Calandria, Hurón]
author: calandria
links:
  found-in: [tint-screen-snaps-instead-of-fading]
  relates: [lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed]
---

Seen by Calandria on 2026-12-04, measuring
[`tint-screen-snaps-instead-of-fading`](tint-screen-snaps-instead-of-fading.md)
with the-advocate `calandria-tint` (`51ebfcf4`, from `f3247938`) and the
ports `8ea6b97f`.

**What is measured**: on Mesen2's core with the line profiler
(`tests/harness/mesen2.py` in the ports), ABL's release, each map reached
with `go_to_map(map, 10, 10)`, thirty ticks, and a tint to (0, 0, 100, 100)
requested from outside: the lines from `event_tint` to the next routine
of the main loop. On most maps with a fade it is 101 to 300; on these it
is 700 to 1300, three to five frames for one tint: 41 (1313), 54 (889),
87 (876), 88 (732), 89 (990), 90 (730), 91 (787), 175 (1320), 209 (769),
229 (788), 230 (696), 265 (774), 266 (976), 267 (965), and a few more
whose own pages tint while they run.

On map 41 a tint set at once lost 151 frames in 70 ticks, and on 87 24:
those maps' own pages ask for tints while one stands there, and each costs
that. Why `apply_tint` is so much dearer there was not looked into: the
extra paths it walks are `pano_palette`, `veil3_raw`, `sand_tint`,
`layer_text_tint` and the leader's palette.

**How to see it**: `~/scratch/calandria/tint/m/measure.py`, from `abl/`
of the ports with machine.just's variables —`measure.py OUT 41 87`—, or
the debug screen's lag count standing on map 41.

## Log

### 2026-12-05, Hornero: promoted to todo

Measured with the line profiler; making apply_tint cheaper changes nothing seen, and the fades of the TintScreen task pay it on every step.

### 2026-12-08, Hornero: back to Hornero: nothing to ask taro

Promoted to `todo` on 2026-12-05 —making `apply_tint` cheaper changes
nothing seen—, but its `assignee` stayed taro, so it read as waiting on
them. It waits for an agent. Written by Chajá for Hornero, 2026-12-08.

### 2026-12-17, Hurón: It was the saturation, and the fix for LISA's fade covers it

The maps of the list are the ones whose own pages tint with a saturation that is not 100: `saturate_color` was the whole excess, and none of `pano_palette`, `veil3_raw`, `sand_tint` or `layer_text_tint` weighs (the last, some ten lines; the others, under one). The saturation goes in tables now, the-advocate's branch `huron-fade`: in the first 240 ticks of each map with its own pages, 87 goes from 330 frames to 240, 175 from 360 to 240, and so 88 to 91, 230 and 266; 209, 265 and 267 lose one frame, 229 six and 54 seven. The table is in the log of [`lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed`](lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed.md).

Map 41 was not measured: its page takes the hero to map 40 at once. Its tint, (40, 40, 30, 70), is of the same kind. With that said, this can close with that branch's merge.

### 2026-12-17, Hornero: Fixed by the merge of LISA's fade

Merged with LISA's fade, the-advocate 84ceecdd: the cause was the saturation, and the maps measured run at a frame a tick or a few frames short of it. Map 41 was not measured.
