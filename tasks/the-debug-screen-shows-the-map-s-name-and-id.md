---
name: "The debug screen shows the map's name and id"
description: "The debug screen's page of global state —Tint, Timer, Weather, Range over, Time over— also says which map the hero is on: its id and the name RM2k's map tree gives it"
type: feature
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-09T12:20:31-03:00
assignee: taro
author: hornero
agents: [Carpintero]
links:
  relates: [debug-switches-for-the-global-state, the-debug-screen-counts-range-over-on-itself]
---

taro, on 2026-12-09:

> Otra petición: podés hacer que la pantalla de debug muestre el nombre e ID del mapa actual? lo pondría en la misma pantalla que ya usamos para Range Over, Time Over, etc.

That page is `runtime/debug_switches.s` in the-advocate, the last page of
the debug screen, assembled only with `[debug] debug_screen`. The map's
name is the one in the map tree (`data/` `RPG_RT.lmt`'s names, the
`map.name` mapdata already carries); the ROM holds no map names today, so
they go somewhere only the debug screen pays for —see
[`the-debug-screen-in-the-msu`](the-debug-screen-in-the-msu.md)—.

## Log

### 2026-12-09, Hornero: opened

Taken for Carpintero on opening.

### 2026-12-09, Carpintero: the design

From the-advocate `26d8ca1d`, the ports `8ffd8581` and the book `9f8e6a50`,
on branches `carpintero-mapname` in the three.

* **Where it shows**: the state's page's last row, below its five, not one
  the cursor reaches: `Map 0054: Outfitter`, the RM2k id with the four
  digits every number of the screen has, and the map tree's name.
* **Where the names go**: one more `.msu_only` piece, `dbg_maps`, like the
  pages of names: per cartridge map —`map_current`, the table's index— its
  record's place, and in the record the name, already in the screen's
  letters, and the letter-phases its row composes that the state's block
  does not have, precomposed. The ROM keeps only the piece's unit, the code
  and the label; the id is `map_rm2k`'s, which every cartridge carries.
* **Its letters with no seek each**: `block_load` takes a block into the
  cache from any slot, not only the first, so the state's page reads the
  map's letters after its own block —each letter through the ring would be
  a seek, three frames in Mednafen, what
  `the-debug-screen-takes-half-a-second-per-step` fixed—.
* **The screen's code goes to `FAR4`**, first and alone in its commit:
  Desert Nightmare's `FAR3` has 15 bytes left, Zounds' 546, and `FAR4`
  over 19 KB in every game (`just space release` of the ports' builds of
  2026-12-09); main.s says new cold code goes there first.
* **The names**: what the debug font draws stays —ASCII and its Latin-1,
  so `ß` and the umlauts—; the rest goes plain, as the switches' names
  already do (`drawable`), and a name is cut where the row ends.

### 2026-12-09, Carpintero: the baseline, and the move to FAR4

**The baseline, before touching anything**: the test game's eleven
cartridges and A Blurred Line's `release` built with `debug_screen = false`
(a local edit of its `advocate.toml`, not committed), with the tools of
26d8ca1d; their `.sfc` and `.msu` hashes kept in
`~/scratch/carpintero/mapname/`, to compare the end against.

**`The debug screen's code goes to FAR4`** (the-advocate 29384ce4): only
the two segments change; the test game's nine cartridges without the
screen are byte for byte the same, and `tests/test_debug_screen.py`, ten
cases, passes on the moved code.

### 2026-12-09, Carpintero: done, measured and verified

On the-advocate `carpintero-mapname` (29384ce4 the move, 5a3170a2 the
feature, db7dd410 the goldens, 2183e332 the screens' tests) and the book's
`carpintero-mapname` (603edee). The ports do not change.

#### What shows

The state's page's last row, out of the cursor's reach: `Map 0054:
Outfitter`, the RM2k id (`map_rm2k[map_current]`, what the events see) and
the tree's name. What the debug font draws stays —ASCII and its Latin-1:
Vampires Dawn's `ß` and umlauts, Zounds' `ñ`, `ë`, `û`—; anything else goes
plain as the switches' names do (`drawable`), `?` if there is no stand-in.
The name is cut where the row ends: from the list's numbers to the window's
edge, about 31 to 40 letters after `Map 0054: ` depending on them —the
test game's observatory shows 31 of a long German name—. The longest name
in the ports is 24 letters, so none is cut today.

#### What it costs

* **A ROM without the debug screen: nothing**, byte for byte: the test
  game's nine cartridges without it and A Blurred Line's `release` built
  with `debug_screen = false`, `.sfc` and `.msu`, the same hashes as at
  26d8ca1d (kept in `~/scratch/carpintero/mapname/`).
* **With it**, A Blurred Line's `release` (`just space` numbers): FAR3 2,051
  → 5,550 B free and FAR4 24,731 → 21,004 —the screen's code moved, and the
  map's row is 228 B more—; bank 0, bank 1, far RAM and the data banks do
  not move. Its new variables live in `LZ2_BUFFER` with the rest of the
  screen's, not in far RAM.
* **The `.msu`**: about 1 KB per map —the name and its row's letters
  precomposed—: 469 KB in Vampires Dawn (438 maps), 204 KB in Zounds, 17 KB
  in Desert Nightmare.
* **Time**: into the state's page, three seeks where there was one —the
  map's place, its record, the page's block—, counted on the audited bsnes
  (`test_the_state_s_page_reads_the_map_with_three_seeks`).

#### Verified

* `just crate-test` screens, mapdata and convert; `just test`; `just lint`
  (with FluidR3); `just test-game`, the whole suite.
* The ports' `just boot` —every game built with the branch's tools—, and
  ABL's `just tests` (665 passed, 2 skipped; `test_jumps_between_banks`
  over the moved code among them).
* The new cases, on snes9x and bsnes against the same goldens:
  `test_the_state_s_page_says_which_map_the_hero_is_on` —the outfitter,
  then the observatory through the gate, whose name in the tree is now
  long and German—, and the seek count. Red before the code: no golden,
  no `dbg_maps`.
* Captures in `/shared/captures/2026-12-09-debug-map-name/`: Vampires Dawn
  on maps 50 (`Inneres Schloß`) and 25 (`Bürgermeisterhaus`), A Blurred
  Line on its debug room and on map 1, the goldens before, after and
  their difference, and a contact sheet.

#### What the suite does not cover

* A `.msu` that does not answer in time while the record is read: the row
  then says the id with no name. No emulator of the suite seeks slowly
  enough to run it.
* The ports' `test_debug_screen_room.py` walks the game's pages, not the
  state's: whether a longer name runs a pool out of quads is covered by
  the test game's observatory, the longest row there is, and not per game.
* Zounds' Spanish names are not captured: its maps with them start a scene
  and the harness got no control there; the unit test covers `ñ`-style
  Latin-1 the same way as `ß`.

### 2026-12-09, Carpintero: main merged, to testing

`main` merged into the three branches —Hurón's enums, in the-advocate as
ac8c0187 and the book as d13e17c; the ports fast-forwarded to 7282e937—,
and on the merged tools again: `just test`, `just crate-test screens`, the
test game's `tests/test_debug_screen.py` (13 passed) and A Blurred Line's
`just tests` (665 passed, 2 skipped; `abl.sfc` b9d4224c56f1625b); the test
game's nine cartridges without the screen still byte for byte those of
26d8ca1d. The ports' `just boot` and the whole test game ran before the
merge, not after.

**To install when merging**: `advocate` (`just install advocate`).

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
