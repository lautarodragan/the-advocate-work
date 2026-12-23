---
name: "A game that names switches past 2047 is refused"
description: "Seraphic Blue names 1,382 switches up to 5,000, 793 of them past the 2,048 the ROM's table holds, and 906 ControlSwitches pick the switch by a variable: the converter refuses the whole game"
type: bug
game: seraphic-blue
status: draft
status-changed: 2026-12-15T15:22:26-03:00
created: 2026-12-15T15:22:26-03:00
author: aguara
links:
  found-in: [seraphic-blue-what-it-takes-to-port]
---

Seen by Aguará on 2026-12-15, measuring Seraphic Blue
([`seraphic-blue-what-it-takes-to-port`](seraphic-blue-what-it-takes-to-port.md))
with the-advocate `dc2d6352`: the first `just build` of its project stops
with

    rm2k-snes-events: the game names switch 5000 and the ROM's table holds 2048: see SWITCHRAM in rm2k-snes/cartridge

**What the game does**: RM2k's editor gives 5,000 switches, and Seraphic
Blue uses the whole range: 1,382 switches named, in blocks —0–499,
1000–1499, 2000–3499, 4000–5000—, 793 of them past 2047, used by 23,995
commands and conditions. **906 `ControlSwitches` pick the switch by a
variable** (`parameters[0] == 2`), so the switches cannot be renumbered
densely by the compiler: which one a variable names is known only at run
time.

**Where it stops**: `SWITCH_TABLE_MAX` (`256 * 8`) in
`rm2k-snes/events/src/compile.rs`, because the table is 256 bytes —
`switches.s`' `.assert SWITCH_BYTES <= 256`, "the switch table's index is
a byte: see compar_table"—: `compar_table`'s `+0` is the byte the
parallel common event's switch is in, and `compar_one` reads it as a byte.
The bytecode's `OP_SWITCH` already carries the id as a word.

To measure past it, the survey renumbered the 793 high switches of its
`data/` (not committed) into free ones below 2048; the 906 by-variable
ones were left as they were.

**Reproduce**: the project on the ports' branch `aguara-seraphic-blue`,
`GAME_DIR=<the game unzipped>/Seraphic\ Blue\ English just build` in
`seraphic-blue/`.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: a limit of the cartridge's tables (WRAM, a byte's reach), which taro asked to leave aside for now (2026-12-15); only Seraphic Blue needs it so far.
