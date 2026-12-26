---
name: "On Düsterburg's towns a door far from the hero waits for a slot behind a tree's pieces"
description: "Map 310 has up to 36 events on screen and 13 slots, and the furthest from the hero go without: a house's door is not there until the hero comes near, and trees made of several events are cut"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T16:00:53-03:00
created: 2026-12-26T13:03:06-03:00
author: hornero
assignee: taro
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

### 2026-12-26, Calandria: Pieces side by side in one object

Written, in the-advocate's branch `calandria-door`: `89197c139` the change, `dab9d46cc` the test game's arboretum, `ecdaa1499` its golden. All in Wally and a number in `npc_table`: the runtime does not change.

**What it is**: still events that stand side by side on one row and fit in 32 pixels go in one object, the first one's, and so in one slot and one row. Two palettes become one only if it is no further from the game's colours in sum. Only in a map with a cache where somebody waits or has no row, and kept only if fewer do and nothing else is lost. The rows it frees go to the ones the table left out. Why, in `joined.rs`, `joining_stills` in `map.rs`, and the book's "The VRAM split".

**Measured, before and after, on the whole cartridge** (ports `6cdaca1c`):

* 310 at (20, 24): the door is there. Over every cell, 10.2 rows waiting on average and 5.2; a usable one among them on 43% of the cells and 32%.
* 310 at (20, 24), Mesen2: 1.275 frames a tick and 1.017; walking there, 1.825 and 1.083.
* 314: of nine events without a row, one, and it is a tile and no tree; nobody waits. 311, six and none. 312, seven and three.
* Thirty-eight of the game's maps change, all with fewer waiting or missing but 176, which had neither. 73 KB more in the `.msu`; bank 1 and the free banks, the same.
* Other ports: Vampires Dawn's 6 and 167, Desert Nightmare's 48 and 102, The Book of Three's 79, The Longing Ribbon's 103, El Dorado's 12. ABL, Ib, Zounds, LISA, Dooms 2, The Frozen World, Sunset and The Way, byte for byte the same.

**What is left**: trees far from the hero on 310 still lose pieces, and some of 312's. The order, whether what the hero can use goes first, is taro's: [`what-the-hero-can-use-could-get-a-slot-before-what-only-decorates`](what-the-hero-can-use-could-get-a-slot-before-what-only-decorates.md). Two drafts more: [`a-still-event-lent-a-palette-could-take-the-one-nearest-to-its-pose`](a-still-event-lent-a-palette-could-take-the-one-nearest-to-its-pose.md) and [`still-events-side-by-side-could-share-an-object-without-a-cache-too`](still-events-side-by-side-could-share-an-object-without-a-cache-too.md).

**Run**: the test game, 2994 passed; the ports' boot without this game, 667 passed and 3 red —Klennar's golden, five pixels, changed on purpose in the ports' `calandria-door`, and a Zounds test that wanted `AUDIT_CORE`; both green after—; this game's tests, 12 passed and 3 red, the same three as with the cartridge from before; A Blurred Line's suite, 666; `rust-test`, `just test`, `lint`.

**What no test covers**: two pieces of different palettes on the console, only in Wally's own tests; and the rows given back to the events the table left out, seen in the captures and not in a test of the test game.

Captures: `/shared/captures/2026-12-26-still-events-in-one-object/`. To install when merging: `advocate`.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 46df7dd73, the ports 6cdaca1c.
