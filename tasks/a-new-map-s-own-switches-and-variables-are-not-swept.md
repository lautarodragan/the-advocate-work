---
name: "A new map's own switches and variables are not swept"
description: "The event compiler gives slots to the variables and sizes the switch table from every map of the dump, not from the project's new maps: a switch or a variable only a new map names —a debug map's— is past the table or has no slot, and the event that names it in a condition is left out"
type: bug
status: todo
assignee: hornero
agents: [carpintero]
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
