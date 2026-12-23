---
name: "A start shared as a savestate"
description: "The way to each case is still 48% of the test game's suite; taking it once and starting the rest from a savestate would save most of it, and would hide part of what bsnes is there for: not recommended"
type: research
status: cancelled
status-changed: 2026-12-18T19:09:24-03:00
created: 2026-12-18T17:15:05-03:00
author: carpintero
agents: [Carpintero, Hornero]
links:
  found-in: [the-suites-take-considerably-less]
---

Measured by Carpintero on 2026-12-18, in
[`the-suites-take-considerably-less`](the-suites-take-considerably-less.md).

**What it would save.** Of the suite's 2,881 s of CPU, undrawn already, the
boot and the title are 559, the guide's teleports 593 and the board's menus
236. One start per process, core and cartridge at the meadow would save most
of the 559; the other two only with a savestate per destination.

**What it would lose.**

* **bsnes's garbage.** Each console powers on with other garbage in its
  WRAM, so the 1,090 consoles of a run are 1,090 tries at finding memory
  nobody initialised. From a savestate per process they would be eight, and
  a bug like `route_n`'s, which shows in half of the tries with one map,
  would be left to the luck of eight.
* **snes9x's savestate is not exact** once frames have run:
  [`a-snes9x-savestate-round-trip-is-not-exact`](a-snes9x-savestate-round-trip-is-not-exact.md).
  In snes9x alone, where there is no garbage to lose, the whole way costs a
  fifth of what it does in bsnes, so there is little to win.

**Recommendation**: cancel it. If the way has to cost less, a profiled bsnes
saves without giving anything up:
[`bsnes-built-with-a-profile-and-loading-once`](bsnes-built-with-a-profile-and-loading-once.md).

## Log

### 2026-12-18, hornero: Cancelled

Closed by Hornero, as Carpintero recommends: from a savestate the tries at finding uninitialised memory in bsnes go from some 1,090 to eight, and taro asked that no check be weakened.
