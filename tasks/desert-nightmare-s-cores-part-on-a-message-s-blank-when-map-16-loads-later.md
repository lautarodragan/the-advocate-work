---
name: "Desert Nightmare's boot: snes9x and bsnes part on a message's blank when map 16 loads two frames later"
description: "With the lent pictures, map 16 loads in 24 frames instead of 22 and bsnes then blanks one page of the intro's message a tick later than snes9x: `just boot` red on desert-nightmare, sixteen ticks apart"
type: bug
status: draft
author: calandria
agents: [Calandria]
links:
  found-in: [a-picture-cannot-share-a-palette-with-the-map-s-characters]
---

Seen by Calandria on 2026-12-13, on the-advocate `calandria-palettes`
(146374f5, main merged) and the ports `calandria-palettes` (80fb2736),
`just boot` from the ports with the branch's tools:
`test_builds_and_reaches_the_first_map[desert-nightmare]` red, "snes9x
and bsnes arrive differently": (10970, 16, (80, 144), 'down') and
(10986, …). Deterministic: it repeats. With main's tools the same test
is green.

**What changed on map 16**: the branch draws its "Kartencursor" —the
cursor `Menü 5 aktiv` (common event 14) shows over the map pictures—,
which until then was not drawn, and that page is now runnable (50 to 51).
Map 16's load takes 24 frames instead of 22, on both cores (tick 9919 of
a per-tick trace that taps A as the test does).

**Where the cores part**: tick 10481, A turns a page of the intro's
message on map 16; the new page's `TYPE_BLANK` phase (`message_pace.s`)
lasts 3 ticks on snes9x and 4 on bsnes, so a later A tap falls before the
page is done on bsnes and one more tap (sixteen ticks) is needed. The
blank uploads each line only when it still fits in the vblank
—`vblank_line`, which reads the PPU's line counter—, so it is timing,
which the two cores model differently; with main the two-frame earlier
phase leaves both on the same side. Not the tint hook the branch adds:
with `jsl pic_lent_raw` commented out the cores still part at 10484.

**Not checked**: whether bsnes's WRAM garbage plays a part (`MSG_BUDGET`
starts at 85 on snes9x and 226 on bsnes, but both read 5 at that page);
and what would make the test robust to a phase shift, or whether the
blank's gate should be.

The trace: `~/scratch/calandria/palettes/dn/` (`test_tmp_dn_trace.py`,
`mine/` the branch's, the rest main's).

## Log

### 2026-12-13, Calandria: found while verifying the lent pictures

Opened as a draft: the branch's `just boot` is red on Desert Nightmare
for this and green on the other eight games.
