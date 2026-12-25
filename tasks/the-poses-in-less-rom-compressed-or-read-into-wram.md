---
name: "The poses in less ROM: compressed, or read into WRAM"
description: "The characters' poses are 3.05 MB of Unterwegs in Düsterburg's ROM, the biggest thing in it, uploaded in the vblank straight from the ROM: what a map's in WRAM, from the .msu or compressed, would free and cost, for every game"
type: research
status: doing
status-changed: 2026-12-25T11:05:50-03:00
created: 2026-12-25T11:05:50-03:00
author: hornero
assignee: carpintero
agents: [Carpintero]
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
