---
name: "Desert Nightmare's boot: snes9x and bsnes part on a message's blank when map 16 loads two frames later"
description: "With the lent pictures, map 16 loads in 24 frames instead of 22 and bsnes then blanks one page of the intro's message a tick later than snes9x: `just boot` red on desert-nightmare, sixteen ticks apart"
type: bug
status: done
status-changed: 2026-12-13T05:18:08-03:00
created: 2026-12-13T04:43:21-03:00
author: calandria
agents: [Calandria]
assignee: calandria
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

### 2026-12-13, Calandria: why, and the test fixed: the tick is not compared

Taken on Hornero's request, on the same branches.

**Why.** A per-frame trace of both cores around the page at tick 10481
(`msg_line`, `msg_upload`, `msg_waited`, `vb_forced`): identical until
frame 10682, where snes9x uploads the page's second blanked line and
bsnes finds no room in that vblank (`msg_waited` 1) and uploads it on the
next. The gate is `vblank_line`, which reads the PPU's line counter. So
the blank's 3 ticks against 4 are the cores counting the vblank's cycles
differently near the edge; the two frames map 16 now takes to load move
that page's vblank onto the edge.

**Not bsnes's WRAM garbage**: three `test_boot -k desert` runs, each with
new garbage, give the same (10970 and 10986); and with
`bsnes_entropy=None` (WRAM at zero) bsnes defers the same line on the
same frame.

**Which side is wrong**: neither the runtime's. Deferring a VRAM write
that does not fit is what the console needs —`vblank_line`'s comment:
writes past the vblank are lost on the FX Pak, seen on 2026-11-15—, so
a page's pace depending on where in the frame its upload falls is
legitimate, and real hardware does not promise a tick-exact match with
either emulator. What asked for more was the test: `test_boot` compared
the tick of arrival between cores, and with A tapped every 16 ticks one
frame of difference becomes sixteen ticks. It now compares the map, the
hero, where it walks and the two captures, and says the ticks in its
message (ports, on `calandria-palettes`). Zounds' draft
`zounds-the-two-cores-once-arrived-sixteen-ticks-apart` reads like the
same class.

### 2026-12-13, Calandria: the test compares both cores on the same tick; done

Dropping the tick alone was not enough: compared each at its own tick,
the arrival captures differed in 102 pixels, Desert Nightmare's sparkle
on another frame of its animation, which goes by the tick. So now each
core plays to control, the earlier one stands with control until the
later one's tick, and the map, the hero, the walk and both captures are
compared there; the ticks stay in the message. Ports 2a074325 (on
`calandria-palettes`). `just boot` with the branch's tools: 262 passed.
A WRAM bug still shows as a different map, hero or screen. Nothing for
taro to look at: done when it is merged.
