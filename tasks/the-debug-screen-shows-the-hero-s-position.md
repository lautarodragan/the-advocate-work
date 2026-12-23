---
name: "The debug screen shows the hero's position"
description: "Beside the map's number and name, the debug screen's state page shows the hero's X and Y on the map, so a bug report can name the cell"
type: feature
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T15:31:39-03:00
author: hornero
agents: [Hornero, Hurón]
assignee: taro
links:
  relates: [the-debug-screen-s-l-and-r-step-ten-ranges-not-a-section, the-debug-screen-lets-the-game-save-anywhere]
---

Asked by taro on 2026-12-13:

> Podés agregarle al debug menu, que además de mostrar el nombre y id del
> mapa, muestre la posición X, Y en la cual estás actualmente?

The state page (Tint, Timer, Weather, …, "Build …", "Map 0088:
Valnarbalkon") gets the hero's cell on the map, in RM2k's coordinates, as
RPG Maker's editor numbers them, so taro can quote it as they quote
events (`at (46, 15)`).

## Log

### 2026-12-13, hornero: Taken for Hurón

Taken for Hurón, from the-advocate eabf6343, ports 7d717e32, docs 14ec302.

### 2026-12-13, Hurón: Done in the-advocate huron-position: a row Hero at (x, y)

The state's page gets a row of its own under the map's, the list's last:
`Hero at (10, 7)`, `tile_x` and `tile_y` —the cell `ControlVars` reads,
numbered from 0 as the editor does—, in as many digits as it takes, as
taro quotes an event's place. The map's, the build's and the save's rows
move up one. Not appended to the map's row: a long name fills it to its
end, and making room there would change the converter's cut of every name.

The label `Hero at (` is in the state's block (`HERO_LABEL` in
rm2k-snes-screens). The numbers' letters go through the cache's ring, a
seek each the cache lacks, as a variable's value does: a digit is 9 of the
512's pixels wide, so the numbers land at every phase, and putting them in
the block would be ten digits at eight phases. At the outfitter's start it
is three seeks more (seven into the page instead of four), at most eight;
in Mednafen a seek holds the loop some three frames, and on the FX Pak it
is not measured —the same cost a variable page's values already have—.

The code is in `FAR4`, bank $FF, after `dbg_map_row`: bank 0 and bank 1 do
not change. The first try forgot an `.a8` after `jsr cell`, so the comma
assembled as a 16-bit `lda` and the CPU ran into a `BRK`: the screen froze
on the state page. Found with breadcrumbs in WRAM and the stack's dump.

Commits in the-advocate, branch `huron-position`: 09f632ac (code and
tests), 55094ac1 (the six state-page goldens of the test game, looked at
one by one: (10, 7) at the start, (12, 7) after the weathercock, (10, 8)
at the observatory, where its gate's `Teleport` puts him in the source).

Captures, before and after: `/shared/captures/2026-12-13-debug-position/`.

### 2026-12-13, Hurón: Verified, to testing

Run with the branch's `advocate` (install-local): `cargo fmt --all
--check`, `just test`, `just test-game` (1700 passed, 53 skipped), `just
lint` with FluidR3, all green; the ports' `just build` and `just boot`,
green; ABL's `just tests`, 659 passed. Main merged into `huron-position`
(d16b95fb), Wally's mask only, nothing in common.

Room: bank 0 and bank 1 do not change —the code and the label are 99
bytes of `FAR4`, bank $FF—. The test game's `lint` cartridge keeps bank 1
at 1 byte, as before; `just space` and the build print each cartridge's.

What the suite does not cover: the cell's three-digit numbers (no map of
the test game is 100 cells wide), and the seeks' time on the FX Pak or in
Mednafen, which no test measures.

To install when merging: `advocate`. No change in the ports.

### 2026-12-13, Hornero: Merged and verified

Merged into main with the others (dc713653) and verified on the merged tree: fmt, `just test`, crate tests (convert, wally, events), lint, `just test-game`, the ports' `just build` and `just boot`, ABL's `just tests`: all green. Delivered to /shared/builds/.
