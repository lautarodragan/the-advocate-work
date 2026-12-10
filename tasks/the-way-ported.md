---
name: "The Way, ported"
description: "Lun Calsari's (Luke Wacholtz's) The Way, Episode 1, an RM2k freeware game, brought into the ports as its own project with a first build"
type: feature
game: the-way
status: doing
assignee: tijereta
author: hornero
agents: [Hornero, Tijereta]
links:
  found: [an-empty-chipset-or-panorama-name-stops-the-build, a-picture-zoomed-under-a-pixel-stops-the-build]
  blocked-by: [an-empty-chipset-or-panorama-name-stops-the-build, a-picture-zoomed-under-a-pixel-stops-the-build]
---

taro, on 2026-12-10:

> Creo que tenemos un .zip de The Way en shared. Podrías agregarlo a ports y armar un build?

What there was in `/shared/otros-juegos/` is `The Way Episode 1.exe`, a
Clickteam installer, not a `.zip`. Hornero ran it with Wine in a copy of
ABL's prefix and stored the installed game the way the other ports are:
`~/juegos/the-way.zip`, flat, and `~/juegos/The Way/` unzipped next to it
for Wine —53 maps, its own `RPG_RT.exe` and `Harmony.dll`; the
uninstaller left out—.

Its license, from the installer: "Redistributions of any form whatsoever
must retain the following information: All intellectual properties
pertaining to the storyline, characters, and locations of The Way are the
property of Luke Wacholtz. The Way is freeware and may be freely
distributed." The README of the port and its page in the book carry that.

What to do: a `the-way/` project in the ports like the others —its
`justfile`, `advocate.toml`, `data/` by `advocate import`, its README—,
in the boot tests and the root's `deliver`, a page in the book's ports,
and a first build delivered. What does not compile or does not fit is
measured and left as drafts, not forced.

## Log

### 2026-12-10, Hornero: opened and taken for Tijereta

Installed from taro's installer and stored in ~/juegos/the-way.zip; taken for Tijereta.

### 2026-12-10, Tijereta: the project, its start map and its signatures

Worktrees: ports `~/scratch/tijereta/the-way/ports` and docs `~/scratch/tijereta/the-way/docs`, both on branch `tijereta-the-way`, from ports b92837e9 and docs b2fbbb9; the global tools from the-advocate 2f91ccdb, not changed.

- `the-way/` in the ports, shaped like `el-dorado/`: `justfile` with `GAME_DIR := games / "the-way.zip"`, the stock `exfont.png` (the same bytes as the other RM2k games'), `cases/nothing.json`.
- `just dump` imports it: 53 maps, RM2k headers (`LcfDataBase`, `ldb_id` 0), and the exact dump packs back byte for byte. Not RM2k 2003; its images include 68 `.xyz` (Panorama, CharSet, Picture, FaceSet, Backdrop, Title), which the tools read since Zounds.
- **Start map 4**, "Episode Start Map": the tree's `start.party_map_id` in `data/maps.json`.
- `below = 60`: the highest map id is 59.
- Signatures `TWAY` and `TWYD`: no other `advocate.toml` in the ports or the-advocate uses them (ABLS/ABLD, BOOK/BOOD, DESN/DESD, DOOM/DOOD, ELDO/ELDD, FROZ/FROD, SUNS/SUND, VAMP/VAMD, ZOUN/ZOUD, TEST/TESD).
- `fallback_backdrop = "Dang1_1c"`, its only PNG backdrop; no `[windows.background]` entry yet.

### 2026-12-10, Tijereta: it does not build: two tool bugs, measured around them; stopped to report

#### The XYZ images, as Zounds did

The tools do not read `.xyz` on purpose (taro's, in [`the-tools-do-not-read-xyz-images`](the-tools-do-not-read-xyz-images.md): convert once with common software). The game carries 68: Wally stopped at map 21's panorama `E1IntroMap1.xyz`. Converted once with EasyRPG's `xyz2png` (`~/ref/easyrpg-tools`) into `the-way/patches/manual/<Folder>/`, the game's own files replaced by name: 66 PNGs, 2.7 MB, lossless and indexed. Two left out, `Picture/Credits4` and `Credits7`: the game has them as PNG too, and RPG_RT reads the PNG first.

#### What stops the build: two tool bugs, two drafts

With the real start map and every map, `just build` fails. One cause at a time, excluding by hand to see the next:

1. `map 15: rm2k-snes-images: a 458x60 picture centred at (160, 150) is 4x0 on the console's screen`, and map 32 the same (`Rhue` at 6%): a `ShowPicture` at 1% zoom, the opening's logos, is an error instead of drawing nothing. Draft [`a-picture-zoomed-under-a-pixel-stops-the-build`](a-picture-zoomed-under-a-pixel-stops-the-build.md).
2. `wally: can't find the chipset of map 4: "" is in none of the search directories`, and map 49's panorama the same: chipset 6 has an empty name (maps 4 and 5) and maps 49 and 51 have a panorama flag with no name. RM2k and EasyRPG draw nothing. Draft [`an-empty-chipset-or-panorama-name-stops-the-build`](an-empty-chipset-or-panorama-name-stops-the-build.md).

Map 4 is the start map, so it cannot be left out. The assignment says to report a tool bug that blocks the build before changing the tools, so the tools are untouched and I stop here: `advocate.toml` stays with `start_map = 4` and nothing excluded, and **the-way does not build on the branch**, which turns the ports' `just boot` red until both drafts are fixed.

#### Measured around them, not committed

With `excluded = [4, 5, 15, 32, 49, 51]` and `start_map = 21` —it skips the difficulty choice, so not a build to deliver— `release` builds in 43.5 s, 47 of 53 maps.

`just space`: 43 of 126 data banks used, 64 whole free (18 fast) and 19 halves; bank 0 2,599 B, **bank 1 713 B** (the tightest), $C0 2,078 B, $C1 5,878 B, $FF 20,898 B; BSS 34 B, ZEROPAGE 0 B, far RAM 1,585 B; texts 31,133 B of 524,288 B; 34 pieces in the `.msu`, 1,677,472 B.

`just culprits`: maps 1807 of 1824 pages compile (14 stop whole: 13 on map 47, 1 on map 51; the rest `TimerOperation`, `MoveEvent`, `Loop`); common events 207 of 230 (`MoveEvent` 11 alone, `ControlVars` 6 —variable operands 6/3, random and the like—, `ChangeEquipment` 2, `ChangeEventLocation`, `FlashSprite`, `Loop`, 1 whole); troops 38 of 60 (12 with a condition the ROM cannot check, `ChangeFaceGraphic` 9).

What does not fit, from `converter.log` (89 warnings): map 47 (170x142) has 372 events and the console holds 120 —194 left out, 9 losing nothing, 105 only their looks, 9 an invisible wall, 29 looks and a wall—; the common events' menu pictures (`MainMenu…`, the `number0-9` digits) are not drawn on most maps, no room besides the map's own; pictures not drawn for lack of a ninth sprite palette on maps 2, 20, 23, 30 and others; `CrossSweep`, `LungeCut`, `DropSlash` fit no VRAM layout on 3 maps; raindrops lent a palette on 14 maps; 24 events at once on map 36 for a 22-slot cache; a song pair and some sound effects not fitting the ARAM on two maps; `ShowBattleAnimation_B` in troop pages. These are measured with six maps out, so they are a floor, and none is a draft yet: they show once the game boots and can be looked at.

### 2026-12-10, Tijereta: handed back unbuilt: queued behind the two drafts

Branches, both `tijereta-the-way`: ports `42681949` (the project and its dump) and `09dbfb14` (the XYZ images as PNG); docs `b6833cd` (its page, its license, Known issues with the two drafts, SUMMARY and the ports table). Main merged into both: already up to date. The tools untouched; nothing to install when merging.

Not run: the ports' `just boot` —it builds every game, and this one stops—, so there is no boot on either core, no FIRST_MAP in `tests/test_boot.py` and no capture. Nothing delivered.

**Merging the ports branch as it is turns `just boot` red** (the-way fails to build, and has no FIRST_MAP): it waits for the two drafts, or goes in with a decision about that. Queued for Hornero: when both are fixed, `just build` in `the-way/`, its FIRST_MAP from `just boot -k the-way`, and the measurements again with every map.

### 2026-12-10, Hornero: back to Tijereta with its blockers

The two blockers taken for Tijereta, who goes on with the port after them.
