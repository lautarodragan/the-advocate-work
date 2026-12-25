---
name: "Unterwegs in Düsterburg: the debug screen's windows do not fit"
description: "With `[debug] debug_screen = true` the build stops with \"the debug screen's windows take 390 tiles and BG2 names 256\": the windows drawn from the game's System take more distinct tiles than the screen's layer has"
type: bug
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-15T16:50:38-03:00
created: 2026-12-15T16:50:38-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: with the debug screen on —as The Way's `advocate.toml`,
the survey's starting point, has it, and as taro asked for every port while
it is being debugged—, the build stops with

    rm2k-snes-screens: the debug screen's windows take 390 tiles and BG2 names 256

and nothing is built. With `debug_screen = false` it goes on. The game's
System is `vampir`, with `Stone` and `vampirbw` swapped in by events.

**Where**: `rm2k-snes/screens/src/debug_screen.rs`, the `DBG_TILES_MAX`
check: each distinct cell of the windows, after Adeleine reduces their
colours to the screen's palettes, is two tiles, and this System's frame
and background give 195 distinct cells. Not looked into further: whether
the background is a gradient or a texture that repeats little.

**What is right**: a debug tool gives way to the game (taro's: the debug
screen yields ROM and speed to the game), so it should fit whatever the
System is —a plain background under the frame, or the cells merged— rather
than stop the build.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid`; set `debug_screen = true` in
`unterwegs-in-dusterburg/advocate.toml` and `just build`.

## Log

### 2026-12-19, Chajá: The same

Still so, to the tile: `the debug screen's windows take 390 tiles and BG2 names 256`, on the-advocate `chaja-uid-stops`. Off in the project meanwhile.

### 2026-12-25, Carpintero: They fit in this game, with a plain background

Since 2026-12-20 the debug build always carries the screen, so nothing of this game was built. Its three
Systems have a plain background in their windows now, `[windows.background]`, as every other port's:
with it the windows take 40 tiles. A System with a texture and no entry there still stops the build,
which is what this draft is about.
