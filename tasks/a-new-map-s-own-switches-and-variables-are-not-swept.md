---
name: "A new map's own switches and variables are not swept"
description: "The event compiler gives slots to the variables and sizes the switch table from every map of the dump, not from the project's new maps: a switch or a variable only a new map names —a debug map's— is past the table or has no slot, and the event that names it in a condition is left out"
type: bug
status: cancelled
status-changed: 2026-12-15T16:57:26-03:00
created: 2026-12-02T13:25:37-03:00
assignee: calandria
agents: [carpintero, Calandria]
author: carpintero
links:
  found-in: [a-project-with-a-debug-map-needs-no-cases]
---

Seen by Carpintero on 2026-12-02, with the-advocate `carpintero-no-cases`
(from `540cbbb2`) and the ports `carpintero-no-cases` (from `150f32c1`),
in A Blurred Line's `release`.

ABL's debug map got an autostart page that runs once by a switch the game
does not name. With **switch 1022** the converter left the whole event
out, and said so in `build/release/degradations.json`:

    map 1000, event 28: the event is left out: a page's condition names
    switch 1022, past the ROM's table

The table holds every switch "the game names" —`switch_top` in
`rm2k-snes/events/src/indices.rs`—, and the maps it sweeps are
`every_map`, `game.map_ids`, which `Game::from_dump`
(`rm2k-snes/events/src/game.rs`, around line 367) fills from the **dump's**
map files only. The project's new maps, from 1000 on in
`patches/manual/maps/`, are compiled but never swept, so a switch above the
game's highest (1008 in ABL) that only a new map names does not fit, and
the event is dropped. The variables' slots come from the same sweep, so a
variable only a new map names would have no slot either.

ABL went around it with switch 1007, free below 1008. Nothing is wrong in
any cartridge today that we know of: Zounds' debug map would show it only
if it names a switch above its game's highest or a variable its game does
not use.

What to do: sweep the new maps too —the project's `map_files` the
converter already hands the compiler—. It can move a cartridge whose new
map names something the game does not: Zounds' ROM has to be compared
byte for byte before and after.

## Log

### 2026-12-02, Hornero: promoted to todo

Promoted by Hornero: verified (the degradation's line, the file and the
function named), the fix is not in doubt —sweep the project's new maps
with the dump's—, and nothing seen or heard changes in any cartridge
today.

### 2026-12-15, hornero: Taken by Calandria

Taken by Calandria, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, calandria: Already swept since the debug map lives in data/: cancelled

Measured at the-advocate `26846bf1`: the project's new maps are no longer
in `patches/manual/maps/` but in the port's `data/maps/`, the dump itself,
since `78d989fa` ("The debug map and its start are read from data/",
2026-12-12) and `8dbd8c3a` ("The tools stop reading a port's
patches/manual/"). `Game::from_dump` lists `dump.map_files()`, so the debug
map —ABL's `Map1000.json`, the only new map a project may have— is one
more map of `game.map_ids`, and `every_map` sweeps it with the game's: its
switches size `switch_top` and its variables get slots.

To keep it so, a test in the events crate's small game,
`a_new_maps_own_switch_and_variable_are_swept` in
`rm2k-snes/events/tests/small_game.rs`: the small game copied with a map
1000 that turns switch 1500 on and sets variable 4321; the scan says 1500
is the table's top and 4321 has a slot. It passes on `26846bf1`, so it was
not seen red: it guards, it does not show a fix. Branch `calandria-fixes`
of the-advocate. Nothing else to do, so cancelled.
