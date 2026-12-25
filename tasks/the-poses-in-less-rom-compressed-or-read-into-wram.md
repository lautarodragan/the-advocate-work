---
name: "The poses in less ROM: compressed, or read into WRAM"
description: "The characters' poses are 3.05 MB of Unterwegs in Düsterburg's ROM, the biggest thing in it, uploaded in the vblank straight from the ROM: what a map's in WRAM, from the .msu or compressed, would free and cost, for every game"
type: research
status: done
status-changed: 2026-12-25T11:27:38-03:00
created: 2026-12-25T11:05:50-03:00
author: hornero
assignee: carpintero
agents: [Carpintero]
links:
  found: [the-pose-tables-repeat-a-character-s-twelve-pointers-in-every-map]
---

taro chose to measure this before deciding how Unterwegs in Düsterburg fits its cartridge
([`unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge`](unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge.md), 2026-12-25).
It is 2.7 MB over with every map in.

To measure, for that game and the thirteen ports, and **not to implement**:

* how many bytes of poses the ROM keeps, and how many each map, or each map's looks, can ask for: what a
  WRAM copy would have to hold, against the WRAM that is free;
* what each way frees: a map's poses read from the `.msu` into WRAM as it loads; compressed in the ROM
  and decompressed into WRAM; compressed a pose at a time; poses that are another's mirrored or recoloured;
* what each costs: the load's time, the vblank's, the far RAM, and what happens on a map whose poses do not fit;
* whether it is enough for the 344 maps, alone or with what else there is, by kind.

## Log

### 2026-12-25, Carpintero: Measured: enough, with the tables, by 0.31 MB

Measured on the-advocate `3baefc0e6`, the ports `78c9753e` and Unterwegs in Düsterburg `af30d94c` with
its 344 maps, converted for this. The whole of it, with every port's numbers and how each was obtained, is the
book's `src/research/2026-12-25-the-poses-in-less-rom.md`, branch `carpintero-poses`. Nothing was implemented.

**It is enough, by 0.31 MB**, if the poses and the tables that point at them leave together, read from the
`.msu` into WRAM as the map loads. Unterwegs in Düsterburg is 2.60 MB over:

| way | frees, MB | still over |
|---|--:|--:|
| poses and tables from the `.msu` | 2.92 | 0.31 to spare |
| the poses alone from the `.msu` | 2.55 | 0.05 |
| in LZ2 a character, and the tables made at the load | 1.42 | 1.19 |
| in LZ2 a character | 1.08 | 1.52 |
| in LZ2 a pose at a time | 0.70 | 1.91 |
| mirrored, or with other colours | 0.31, or 0.08 | |

- **What a map asks for**: 88 KB the median, 112 what nine in ten do not pass, 245 the largest; the other ports, 6 to 47 the median. **What WRAM is free**, behind
  the grid, with nothing to move: 60 KB the median. Written with a pattern and played, no byte changed on the
  156 maps of the thirteen ports that were not left meanwhile.
- **A map whose poses do not fit has the rest in the ROM**, a pose at a time: 0.52 MB stay. Whole maps do not do: 122 of the 344
  fit, and leaving the others as they are frees 0.11 MB, since they share the poses.
- **The vblank**: the same, frame by frame, in 15 maps in snes9x and bsnes, with the poses put in WRAM from
  outside. Zounds' 178, 104 characters and already losing ticks, lost 3 more of 762 in snes9x.
- **The load**, worked out: a seek and up to 1.3 frames, and the same after a battle, which writes over them. In LZ2, 2 to 20 frames.
- **The others**: 1.61 MB for Vampires Dawn, 0.69 for The Longing Ribbon. The rest have room.

Not known: the runtime's size, a load's time played, and anything on the console. No cartridge with it was linked.

The scripts are throwaway, in `~/scratch/carpintero/poses/`. Nothing to install when merging. Found:
[`the-pose-tables-repeat-a-character-s-twelve-pointers-in-every-map`](the-pose-tables-repeat-a-character-s-twelve-pointers-in-every-map.md).

### 2026-12-25, hornero: Done: the research is on main

docs 943eb4c. What to do with it is asked in Unterwegs' task.
