---
name: "Still events with a page for the day and one for the night are painted into the map"
description: "decorative_events paints an event of one page without conditions; the towns of Unterwegs in Düsterburg have hundreds of trees with a second page under the night's switch, all sprites, and four of its maps do not fit the VRAM for it"
type: feature
status: testing
status-changed: 2026-12-26T11:56:02-03:00
created: 2026-12-25T18:32:44-03:00
author: hornero
assignee: taro
agents: [Carpintero]
---

Maps 221, 312, 313 and 314 of Unterwegs in Düsterburg; the counts are in
[`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md), 2026-12-25. taro agreed that
it goes before the boxing ring.

**The idea, not measured**: the map drawn once by day and once by night, each with its events painted, and the switch choosing as
the map loads. Which switch is a decision of the game's `advocate.toml` if it cannot be told for sure from the data.

**To look at first**, before writing it: whether the switch changes with one of these maps up; how many of the pieces are on the
hero's layer and stick out of their cell, which are not painted; whether the ground and the layer above have room for them; and what
the second drawing costs in ROM, in a game that has little to spare. If it is not enough for the maps, the measured limit is the answer.

## Log

### 2026-12-26, Carpintero: the switch, and what the map swaps as it loads

Read in `data/`, with every `ControlSwitches` and `ChangeMapTileset` of the game:

* **The switch, 3001, never changes with one of these maps up.** Only pages of 171, 244, 250, 254, 309 and 326 write it, never by a variable; no common event, item or skill does. Where one of them jumps to a town,
  it writes it before the jump.
* **Each town swaps to its night's ChipSet as it loads**: a parallel page whose first command asks for 3001 and puts up 70, 74, 68 or 61, and on 200 and 221 the night's panorama too. So day and night are two maps in all but
  their cells.
* A variant of `variants.rs` does not do for them: it refuses a panorama, which 200 and 221 have, a `TileSubstitution`, which 200 has, another depth, still events drawn into the cells, and any event drawn otherwise.

**What is being tried**: the map converted twice, whole, as two maps of the cartridge: `[[maps.by_switch]]` in the project, a switch and its maps. It is done to the dump before any stage reads it —the pages that
ask for the switch resolved on each side, the ChipSet and panorama of the load as the map's own, and every `Teleport` to it a branch on the switch—, so the runtime does not change.

### 2026-12-26, Carpintero: each map on both sides: what is seen, and what still kept the trees out

The-advocate `carpintero-day-night`, cartridges of map 41 and one more:

| map | goes in | by night |
|---|---|---|
| 200 | yes, both sides | the ground, the houses and the sky of the night; until now the day's under dark characters |
| 312, 314 | yes, both sides | the same |
| 313 | no: its night side with 744 tiles of ground, which its ChipSet swaps left at 8 bits | — |
| 221 | no: 319 tiles above the hero on either side, and no layout has more than 256 | — |

**The answers to the four questions**: the switch does not change with one of them up; the second drawing costs some 40 KB of the `.msu` a map and no bank of the ROM in a small cartridge; the ground and the layer above have
room for the trees by day and by night only at a cost; and the trees on the hero's layer stick out of their cell, all of them.

**What kept the trees out once each side had one page for them**, three rules that hold for an event that is a sprite if it is not painted, and not for one the RAM leaves out, which nobody draws:

1. Painting may not cost the map colours. Now the ones left out may cost as many pixels as they draw.
2. All the drawings of a CharSet or none, and the layer above has 256 tiles at the most: 312 with every tree takes 300. Now, if not all go in, the most repeated do.
3. One on the hero's layer that sticks out of its cell is not painted. Now one left out goes in two, its cell's rows in the ground and the rest in the layer above.

### 2026-12-26, Carpintero: 313 goes in too; 201, 310 and 311 gain; and what the rules did on the other ports

**313 goes in**: the ChipSets its pages swap in, 66 and 81, are copies of the day's and the night's that only let through otherwise, so nothing kept its ground from going at 4 bits.

**Three maps more by the switch**, all in the cartridge already: 201, whose night was drawn over the day's ground, and 310 and 311, which lost trees by day and by night. 231 gains nothing: its night is a tint.

**On the other ports** the rules move The Longing Ribbon's 12 and 77 —the forest, whose 276 painted pieces had stayed sprites that waited for a slot—, and one try left Vampires Dawn's
239 without its battle animations and its 28 with fewer pieces painted than before. So what was tried before is still tried first, and a map that fits as it is may not be fused for its decorations. The rest of the differences are the
cache's table alone, shorter by the first task.

### 2026-12-26, Carpintero: the whole game, and what it costs

The whole of Unterwegs in Düsterburg builds and links with the seven towns on both sides: 200, 201, 310, 311, 312, 313 and 314. Captures from it, beside the original's: `/shared/captures/2026-12-26-dusterburg-day-and-night/`.

* **ROM**: 0 free data banks and 0 halves, as before it; what the ten maps more take pushed other pieces to the `.msu`, which goes from 46.0 to 47.5 MB.
* **A table nearly full**: the pitches of the `.msu`'s sound effects have a bank, 32,768 entries, and the first whole build passed it with 33,558. The two sides of a map now ask the music for the same, one package, and it is 32,586. Room for one map more, or two.
* **Time**: converting it all again takes some three hours of CPU, and 200 alone about an hour on a busy machine.

**What is left**: most of 200's trees, [`klipping-still-misses-most-of-its-trees`](klipping-still-misses-most-of-its-trees.md); half a tree on 310, 312's pines, some trees of 313 by day and some lit windows. 221 stays out,
[`unterwegs-in-dusterburg-map-221-has-63-tiles-too-many-above-the-hero`](unterwegs-in-dusterburg-map-221-has-63-tiles-too-many-above-the-hero.md).

To install when merging: `advocate`. The game's `[[maps.by_switch]]` needs it.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 5f5ec9c22, the ports 6cdaca1c.
