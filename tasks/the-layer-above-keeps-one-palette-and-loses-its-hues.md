---
name: "The layer above keeps one palette and loses its hues"
description: "At 8 bits the ground takes the colour memory first and the layer above what is left, often one palette, merged by luma: on The Longing Ribbon's map 7 the lavender walls above the hero come out brown and the cream ones blue"
type: bug
status: doing
status-changed: 2026-12-26T04:31:50-03:00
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

**Left as they were**: the maps that show messages without their background whose letters go over the layer above, since the text's colours need entries in the palette of each cell with letters. By
the ports' last builds, 26 of the maps whose layer above loses colours: 9 in A Blurred Line, 14 in The Frozen World and 3 in The Book of Three; only 11 of them have the text over the layer today.
