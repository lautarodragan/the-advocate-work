---
name: "A battle over a crowded map counts range over"
description: "The battle shows no objects but keeps the map's OAM, so on a map whose characters go over 32 objects or 34 slivers on a line the debug screen's counts go on climbing through the battle: frames nothing was lost on"
type: bug
status: draft
status-changed: 2026-12-10T20:30:16-03:00
created: 2026-12-10T20:30:16-03:00
assignee: hornero
author: carpintero
agents: [Carpintero]
links:
  found-in: [the-debug-screen-counts-range-over-on-itself]
---

Found by Carpintero on 2026-12-10, from the code, doing
[`the-debug-screen-counts-range-over-on-itself`](the-debug-screen-counts-range-over-on-itself.md):
**not reproduced**.

The debug screen's `Range over` and `Time over` count the frames `STAT77`
says the PPU went over on some line (`dbg_over_count` in the runtime's
`debug_switches.s`). The PPU evaluates the OAM whatever `TM` says. The
battle sets `TM` to BG1 and BG2 (`battle_scene.s`, `battle_run.s`) and
uploads no OAM of its own —no battle file writes `OAMDATA` or calls
`push_oam`—, so it keeps the one the map's last vblank uploaded. On a map
whose characters go over —the test game's observatory, map 53, ABL's
Hover-Tram, map 13— every frame of a battle would count, though nothing is
drawn and nothing lost.

The debug screen itself does not have this since the task above: it keeps
the pause menu's OAM, and the pause menu never crowds a line.

How to see it: on the test game's `debug` cartridge, at the observatory, a
battle started from RAM or an event, and `dbg_range_over`/`dbg_time_over`
read before and after some frames of it.

What could be done, if it is worth it: zero the counts' climb while a
screen without objects is up —a flag the NMI looks at, a byte and a branch
in bank 0—, or hide the whole OAM when the battle starts —its upload costs
the battle's opening a DMA—. The debug screen yields to the game, so the
cheapest is to leave it and say so on the page; Hornero's call.

## Log

### 2026-12-10, Carpintero: opened as a draft

From the code while measuring the debug screen's counts; not run.
