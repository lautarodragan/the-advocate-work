---
name: "On Düsterburg's towns a door far from the hero waits for a slot behind a tree's pieces"
description: "Map 310 has up to 36 events on screen and 13 slots, and the furthest from the hero go without: a house's door is not there until the hero comes near, and trees made of several events are cut"
type: bug
game: unterwegs-in-dusterburg
status: doing
status-changed: 2026-12-26T13:03:40-03:00
created: 2026-12-26T13:03:06-03:00
author: hornero
assignee: calandria
agents: [Calandria]
---

Seen by Hornero on 2026-12-26 in the delivered cartridge (the-advocate `5f5ec9c22`, ports `6cdaca1c`), map 310 by day, snes9x, still after 160 ticks:

* with the hero at (20, 24), event 68, the door at (24, 29), is not drawn, and of the tree at (13..16, 27..30) only a strip is;
* at (24, 31), the door is there, and what is on screen of that tree is whole.

![The hero at (20, 24): no door](images/a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces/far.png)

![The hero at (24, 31): the door](images/a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces/near.png)

The build says it: "up to 36 events are on screen at once and the cache has 13 slots: the furthest from the hero wait for one". 312 (24 for 21) and 314 (23 for 19) have the same warning, and trees cut in the captures of
`/shared/captures/2026-12-26-the-towns-with-the-ground-s-colours/`; there the cause was not checked.

**What is taken by what**: 56 of 310's 104 events with a slot are still poses, most of them pieces of trees that did not go in the background.

**To look at**: whether the pieces of one drawing can go in and out together, and whether what the hero can use, a door, can go before what only decorates. More trees painted into the background would also free slots:
[`klipping-still-misses-most-of-its-trees`](klipping-still-misses-most-of-its-trees.md) is that for map 200.

## Log

### 2026-12-26, hornero: Taken by Calandria

Promoted by Hornero: reproduced, and what is asked goes towards RM2k, where the door is always there. It touches the runtime's cache, not the colours that wait for taro. Measured first; what would be seen worse somewhere else is shown before it is merged.

### 2026-12-26, Calandria: Measured: who holds the slots, and what each way gives

Read from the console's RAM in the delivered cartridge, on the still screen.

**310 with the hero at (20, 24)**: 27 rows on screen, 27 different poses, 13 slots. Two of the slots are walkers' and eleven are pieces of `1-baeume-tag`; fourteen rows wait, eleven of them pieces of trees too, and the door, nine cells away. So trees take the slots and trees lose them.

**312 and 314 are not the same**: from every cell the hero can be on, 312 never has anyone waiting and 314 hardly ever. What is missing there is what the table of 104 rows leaves out —seven events of 312 and nine of 314, `events-not-drawn` in the log, tree pieces—. 310 loses nine that way as well.

**Each piece is half an object**: the CharSet is cut in pieces of sixteen pixels, columns 4 to 19 of a 24x32 pose, one per cell, and the console's object is 32x32. Two that stand side by side fit in one exactly.

**Over every cell of the map the hero can be on**, nearest first as today, and with the usable and the walking ones first (a simulation of the rule on the rows of the real cartridge; "usable" is an event with commands). On 310: 10.2 rows wait on average and a usable one is among them on 43% of the cells; with the usable first, 11.1 and 0%.

**Already tried and left**: turns (a question still taro's), measuring from the camera (taro's, to do), and what order drew before 2026-12-08, by layer and Y, which lost Shannar's door. The rule today is `cache_slots.s`, "who waits".
