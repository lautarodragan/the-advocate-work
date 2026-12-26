---
name: "The layer above keeps one palette and loses its hues"
description: "At 8 bits the ground takes the colour memory first and the layer above what is left, often one palette, merged by luma: on The Longing Ribbon's map 7 the lavender walls above the hero come out brown and the cream ones blue"
type: bug
status: coded
status-changed: 2026-12-26T10:28:13-03:00
created: 2026-12-22T01:09:45-03:00
author: carpintero
agents: [Carpintero, Mulita]
game: the-longing-ribbon
assignee: mulita
links:
  found-in: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
  relates: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
---

Seen by Carpintero on 2026-12-21, comparing maps with their ground at 4 bits, with the-advocate at
`33532998` and the ports at `771273e9`. Where the pavements of The Longing Ribbon's map 7 looked
wrong it was not the fused tiles, but the colours of the layer above:

![The game's drawing and today's](images/the-layer-above-keeps-one-palette-and-loses-its-hues/the-longing-ribbon-7.png)

**Why**: in `convert_with` (`rm2k-snes/wally/src/background/layers.rs`) the background keeps every
colour it can and the layer above gets the palettes left, here one of fifteen for 46 colours; and
`split_above` merges by `luma_distance`, which barely sees blue. The ground's 94 colours keep 94, the
rarest of them some tens of pixels.

**What there is already**: `best_split` in `background/mode1.rs` shares the palettes of a ground at 4
bits by what is seen to change least, in CIE Lab. The same question at 8 bits —one palette more for
the layer above against sixteen colours fewer for the ground, both in Lab— is what this asks. It
would move the colours of every map whose layer above merges, so its goldens too, and has to be
measured over the ports and looked at first.

To reproduce: build The Longing Ribbon and look at map 7, the gate around cell (32, 46), or its
`build/debug/adeleine/`.

## Log

### 2026-12-22, hornero: promoted by Hornero

Promoted as a measurement: `best_split`'s question asked at 8 bits, over the thirteen ports, with the changed maps drawn both ways. It moves the colours of many maps, so what it gives is shown to taro before it is merged, and looked at by eye: today's 4 bits had five maps where the numbers and the eye disagreed.

### 2026-12-26, hornero: taro's well, and a way that costs the ground nothing

taro, 2026-12-26, in chat, on Unterwegs in Düsterburg's map 7, whose well is brown above and grey below (`/shared/bug-reports-etc/uid/well/`):

> El mapa tiene varios tiles color piedra en BG1 (la chimenea de la casa, piedras sobre el suelo), que seguramente tienen los colores necesarios para el pozo. Tanto los árboles como el pozo parecen usar la paleta 7.
>
> Tal vez la regla puede ser pensada de otro modo. Lo que me llamó la atención fue la diferencia en colores. Prestándole más atención, en realidad la parte que quedó en BG2 está más lejos de los colores originales que la de BG1. La de BG2 toma los colores de los árboles.

They are right that the colours are there. The well's upper half is a tile the game draws above the hero, so it goes in BG2, which has one palette there, the seventh, made of the trees.

**The way**: at 8 bits a pixel of the ground names any of the 256 colours, so **in which entry each of its colours is does not matter to it**. And entries 16 to 111, which are the ground's, are
palettes 1 to 6 to BG2, which today draws nothing with them, as they are sorted by value. Put in rows that suit the layer above, they are six palettes more for it, with no colour less for the ground, no
tile and no byte. Nothing has to know what an object is.

**Measured on map 7 with a throwaway script**, over the tiles the map draws above the hero, the ground's 96 colours as they are, only their places chosen, by a greedy that is surely not the best: the mean
squared distance in CIE Lab goes **from 50.7 to 19.9**. From left to right, the game, today, and with the rows:

![The game, today, and with the ground's colours in rows](images/the-layer-above-keeps-one-palette-and-loses-its-hues/the-ground-s-rows.png)

**How many maps**: the layer above has one palette on 290 of the 345 of this game, and it merges colours on 234; one palette too on most of the other ports' maps by their logs, 265 of 308 in A Blurred Line, 275 of 439 in Vampires Dawn.

**To mind**: a row's first entry is transparent to BG2; a face borrows palette 1 on the window's lines, and `face_palettes` names it by map where the map shows there; the clear colour's entry is the ground's
first; tiles of the layer above that are the same but for the colour can now be one tile in two palettes, or two that were one; what copies the layer above (the text without a window, a veil, `ChangeMapTileset`'s swaps) reads
its palettes. And the shades a palette is made of can be chosen with the rows in mind: the seventh's own fifteen, once the others help.

### 2026-12-26, Mulita: the ground's colours in rows, and what they give

Branches `mulita-rows` in the-advocate and the docs, worktrees in `~/scratch/mulita/rows/`.

**The rule**: Adeleine's `share_colors` says which of the ground's colours goes in which row and which row each tile of the layer above takes, in CIE Lab, and Wally's
`background/rows.rs` moves the ground's entries —tiles, animation, words— by it. It runs on a map's layers once everything else of it is decided, so the tiles of the ground, the sprites and the layout
stay as they were. The clear colour keeps its entry; the layer's own palettes are chosen again beside the rows, and the entries the ground leaves free in its last row are filled.
If the tiles of the layer above passed a layout they fitted, it takes fewer rows, or none.

**First counts**, the mean squared distance over the layer above, on the maps where it lost colours: A Blurred Line's 14, 18.9 to 2.1; Zounds' 30, 22.7 to 2.0. None worse, no more blocks, three
tiles more at most. The search takes tens of milliseconds a map.

**A map whose bare messages go over the layer above** is asked of Wally both ways, and the emission takes the layer in its own palettes alone where they have a place for the text's colours,
as today, and the one in the ground's rows where they have none. The first try left all such maps as they were, and among them was every map of The Longing Ribbon, the gate of map 7 too.

### 2026-12-26, Mulita: the count over every port, and what reads those entries

#### What it gives

The mean over the layer above's pixels of the squared distance to the game's drawing, in CIE Lab, by the converter's own log, over the maps it moves. **No map comes out further**, and no map is left out. 520 maps:

| game | maps moved | before | after |
|---|---:|---:|---:|
| Unterwegs in Düsterburg | 188 | 15.3 | 2.0 |
| Vampires Dawn | 156 | 11.6 | 0.9 |
| The Longing Ribbon | 56 | 7.0 | 0.4 |
| Zounds | 30 | 22.7 | 1.8 |
| The Frozen World | 24 | 17.5 | 5.2 |
| A Blurred Line | 22 | 15.9 | 1.3 |
| Desert Nightmare | 19 | 3.6 | 0.3 |
| The Book of Three | 12 | 10.0 | 2.0 |
| Ib | 7 | 26.0 | 4.3 |
| The Way | 3 | 19.6 | 0.9 |
| El Dorado | 3 | 27.8 | 5.8 |
| Dooms 2, Sunset Over Imdahl, LISA: The First | 0 | | |

taro's well, on map 7 of Unterwegs, after:

![The original, before and after, as composite and raw](images/the-layer-above-keeps-one-palette-and-loses-its-hues/the-well-after.png)

**In two steps**, over the first 56 maps of The Longing Ribbon: the rows alone take 7.0 to 1.2, and choosing the layer's own palettes again beside them, to 0.5. Choosing them again without any row, to 2.9.

**The ground is the same colour for colour**: a build with a check inside compared every pixel of every ground tile and of its animation, by the word it draws, on every map it moved in the thirteen ports
and Unterwegs, and it never failed.

**The layer above's tiles** hardly change: from two fewer to six more, and it never passed a layout, so no map gave up a row for it. Two maps of Unterwegs change by a block.

#### What reads those entries by their place

* **The face's palette 1** on the window's lines: BG2 is the window there, and what comes back after it is read from `cgram_shadow`. In Ib, whose frames leave the map in sight, `face_palettes` already
  counted the layer above's cells: over the map 38 pixels go from 33 to 161, 45's from 572 to 431, 65's from 64 to none.
* **The clear colour's entry** does not move.
* **Tints, flashes, the sandstorm**: they walk ranges of entries, with each colour's own word. `nothing_untinted` reads only the clear colour's.
* **Animated tiles** move with the ground; **swapped ones** are blocks, made after. **`ChangeMapTileset`'s variants** are conversions of their own, each with its colours.
* **The text without a window**: a map that may show one is converted both ways, and takes the layer in its own palettes if the text has a place in them. On no map of the ports did that happen: where the
  layer loses colours its palettes are full. So it is a guard, with its unit tests, and no game shows it.
* **Veils, mode 1, a panorama in BG2, big pictures**: none has a layer above at 4 bits over a ground at 8, or they replace all of colour memory and the map's load writes it again.
* **A band** takes the first palette past the ground's, and the ground does not grow past its last one.
* **The debug screen, the battle and the menus** upload their own and come back through the map's load.

#### The gate, and the ground at 4 bits

**Map 7 of The Longing Ribbon is not moved**: its project already has it at 4 bits. It would now be nearer at 8, with six more; that is
[`the-longing-ribbon-seven-of-its-4-bit-maps-are-nearer-at-8`](the-longing-ribbon-seven-of-its-4-bit-maps-are-nearer-at-8.md), asked of taro.

Of the 14 maps of Unterwegs the log compares, 4 bits was nearer on four, 7, 88, 123 and 159, and now on three: map 7 by 18.35 against 33.10, 159 by 7.56 against 13.59, and 88 by a hair, 14.35 against 14.78.

Captures: `/shared/captures/2026-12-26-the-layer-above-with-the-ground-s-colours/`.

### 2026-12-26, Mulita: what it costs, and what no test sees

**A cold build takes the same**: with `NO_CACHE=1`, in seconds of CPU before and after, 188.3 and 187.9 on El Dorado, 640.1 and 622.5 on Zounds. The search is once a map, at its end, 86 ms on average and
433 the longest over 69 maps. The first build after merging is a cold one for every game: Adeleine's code changes, and with it the key of whatever asks her, the big pictures too.

**The goldens that change**, all looked at, and only in the layer above: nine in A Blurred Line, of four places, with its patches rewritten for 22 maps; ten in the test game, the same on both
cores; and twenty-three of The Book of Three, The Frozen World, Ib, Vampires Dawn and Zounds in the ports' boot.

**What no test sees**: the ground's animated tiles after moving, on the console, with a layer above in its rows —the unit test reads them back out of the tiles—; a `ChangeMapTileset` on a map moved; a tint
or a flash over cells drawn with the ground's rows, though the same routine reaches both; and the map asked both ways for its text, which no game takes.

### 2026-12-26, Mulita: main merged in, with the maps by a switch, and the towns

The three `mulita-rows` have `main` in them: the-advocate `7f0053137`, ports `8e243ce7`, docs `29e4714`. The one conflict, in `map.rs`, was two lists side by side. Nothing new was added.

**What could have gone wrong without a conflict**, since both branches count a map's colours: checked by a build with asserts inside, over the thirteen ports and the seven towns, 343 maps with rows, none tripped:

1. The rows go in once in a conversion, over what is painted in the end: also on both sides of a map by a switch, which are two maps to every stage, and with events in two pieces —312 by day has 185 in 212—.
2. No count that decides what is painted has rows on either side: `decor_fits` and `lost_more` compare what `layered` answers, before them.
3. The ground is the same colour for colour, in its tiles, its animation and its cells.

**In the towns the rows paint nothing more and nothing less**, events painted of those that could be, the same before and after:

| | by day | by night |
|---|---:|---:|
| 200 | 70 of 202 | 2 of 201 |
| 201 | 3 of 21 | 0 of 20 |
| 310 | 32 of 94 | 42 of 104 |
| 311 | 121 of 159 | 113 of 168 |
| 312 | 185 of 278 | 185 of 302 |
| 313 | 44 of 118 | 78 of 123 |
| 314 | 10 of 111 | 27 of 116 |

And the layer above comes nearer the game's drawing on eleven of the fourteen sides: 200 by day from 86.1 to 5.6, 314 by day from 208.5 to 15.9, 313 by day from 169.8 to 20.2. 310 by night gets none and 312 by day little:
[`a-layer-above-that-fills-its-layout-gets-no-rows`](a-layer-above-that-fills-its-layout-gets-no-rows.md). 200 and 313 by night have their ground at 4 bits.

Console captures: `/shared/captures/2026-12-26-the-towns-with-the-ground-s-colours/`.

### 2026-12-26, hornero: Main merged in, and still not in main

The code is on the branches `mulita-rows` with main in them, all suites green in Mulita's run, no golden changed beyond the 42 of before. Hornero looked at the towns' captures of 310, 312 and 314 by day: lamp posts and chimneys get their hue back, nothing is worse. It still waits for taro's answer to go into main.
