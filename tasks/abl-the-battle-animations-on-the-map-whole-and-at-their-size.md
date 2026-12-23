---
name: "ABL: the battle animations on the map, all of them and at their size"
description: "Every battle animation A Blurred Line shows on a map is shrunk to a 64x64 box, down to 11 % for the biggest, and on five maps some are not drawn at all; its cinematic scenes should show every one, at RM2k's size"
type: feature
game: abl
status: testing
status-changed: 2026-12-23T20:11:40-03:00
created: 2026-12-23T15:43:56-03:00
author: taro
assignee: taro
agents: [Carpintero]
links:
  relates: [battle-animations-keep-their-most-used-colours, battle-animations]
---

taro's, 2026-12-23:

> Hoy escondemos varias de la introducción, y tampoco se ve el látigo-rayo que usan los agentes cuando encuentran a
> Talan en camino a Paradise. Y algunas animaciones, en su momento, decidimos achicarlas, porque sino, era imposible
> mostrarlas. Eso fue muy al principio del proyecto. […] Me gustaría re-visitar todo eso.
>
> Objetivo 1: no esconder ninguna animación.
> Objetivo 2: mostrarlas en tamaño completo.
>
> Creo que hasta lo priorizaría antes que todo el resto, excepto lo del `select` = `shift`

## Where it stands

At the-advocate `3be13c2e` and the ports `2c56772d`, from the debug cartridge's `converter.log`,
`degradations.json` and the game's `data/`: 388 `ShowBattleAnimation` over 81 maps, of 41 animations drawn.

* **All 41 are shrunk**: from 96x96, drawn at 66 %, to 536x416, at 11 %. One box of 64x64 in four objects of 32x32, the same for
  the whole cartridge: `BOX` in `rm2k-snes/convert/src/animations.rs`, `fit_size` in
  `rm2k-snes/images/src/animation.rs`, whose headers say where the size came from.
* **Not drawn at all**: on maps 9 and 157, the bandits' raid, which use the eight sprite palettes, where the box needs a
  whole one; and the *global* ones, 35 on map 206, 82 on 311 and 124 on 312, which only sound and flash.
* **The intro**, maps 2 and 3: 78 is drawn at 36 %, 77 at 33 %, 62 at 16 %, 79 at 12 % and 82 at 11 %.
* **The road to Paradise**, map 105: its only animation is 62, "Paralysis magic", 384x384 drawn at 16 %. It is likely
  the whip taro misses: there, but 64 pixels wide. To be confirmed on the screen beside the original.
* **What else is lost with them**: the alpha, from half up a pixel is opaque; and 164 flashes on a target
  (`battle-animation-flash-dropped`).

The book's "The shrunk battle animation" and "Seven palettes on a map with animations" are the decisions of
2026-09-12, which this revisits.

## What to look at

The box was chosen when the project had neither big pictures, nor MSU-1 streaming, nor sprite slots that come and go. Ideas,
none decided:

* **What a frame is made of**: RM2k's is a few cells of 96x96 cut from one sheet, moved, zoomed and faded. Many frames repeat
  a cell: the unit to keep in VRAM may be the cell, and not the composed frame.
* **More objects**: a 192x192 animation is 36 objects of 32x32, or 9 of 64x64, with what that asks of each line's 34 slivers.
* **The background layer that is free**, BG2, for the big ones, with real transparency by colour math; what is there on
  each map, and what happens with a message open, is the question.
* **How much goes up in a frame's time**, and what the `.msu` adds. It has to work with the `.sfc` alone.
* **While a scene runs**, who else is on the screen: the characters off it do not need their slots nor their palettes.

**Measure first, per animation and per map**: its size as drawn, its cells, how long each frame stays, what is free. Then a design
that says which ones go whole and what is left for the others, before building.

## Log

### 2026-12-23, hornero: Opened from taro's words, and queued right after Select

It goes before everything else but Select, which is small. The count of where it stands is Hornero's, read from the build and not yet seen on the screen.

### 2026-12-23, hornero: Given to Carpintero

From the-advocate `3f7f4e5b`, the ports `d03ca5b0` and the book `058db99`. First the measure and the design, then building.

### 2026-12-23, Carpintero: Measured, and the design: a box that follows the drawing, in as many rows as the map leaves

At the-advocate `3f7f4e5b` and the ports `d03ca5b0`, from the game's `data/` —every frame of every animation a map shows, composed at RM2k's size with a throwaway script— and from the runtime's and the converter's code. The original beside the console is being captured apart; this entry is the numbers and the design.

#### What a frame is, measured

388 `ShowBattleAnimation` on 81 maps, of 42 animations, as Hornero counted. **The box of an animation is big because its cells move, not because they are big**: number 62, the lightning, is one 96x96 cell that travels over 384x384. What a frame *draws* is small. Per animation: its box in RM2k's pixels —the console shows the map at RM2k's size, a pixel a pixel, so that is its size here too—, what today's 64x64 box shrinks it to, its cells, how many 8x8 tiles one frame draws (the most, and the mean), the widest run of drawn pixels on a line, its colours at 15 bits, and the fades its cells ask for.

| # | sheet | scope | frames | box in RM2k | today | cells: distinct / most in a frame | 8x8 tiles drawn in a frame: most / mean | widest line, px | colours | fades | maps |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | hit | target | 15 | 112x128 | 50 % | 4 / 1 | 28 / 16 | 18 | 5 | none | 11, 19, 20, 26, 96, 157 and 2 more |
| 2 | hit | target | 8 | 156x156 | 41 % | 7 / 2 | 35 / 16 | 27 | 9 | none | 19, 96 |
| 3 | hit | target | 11 | 144x190 | 33 % | 9 / 2 | 57 / 25 | 38 | 7 | none | 2, 19, 96, 157, 165, 203 |
| 6 | Sword1 | target | 6 | 160x160 | 40 % | 3 / 1 | 26 / 13 | 14 | 5 | none | 157 |
| 8 | Sword1 | target | 6 | 160x160 | 40 % | 3 / 1 | 26 / 13 | 14 | 5 | none | 142, 157 |
| 9 | Spear | target | 10 | 120x120 | 53 % | 4 / 1 | 12 / 7 | 9 | 5 | none | 11 |
| 13 | Axe | target | 5 | 192x192 | 33 % | 3 / 1 | 22 / 14 | 21 | 5 | none | 157 |
| 14 | Axe | target | 7 | 144x224 | 28 % | 4 / 1 | 21 / 13 | 29 | 5 | none | 157 |
| 18 | fang | target | 16 | 240x224 | 26 % | 4 / 1 | 22 / 15 | 15 | 4 | none | 157 |
| 20 | fang | target | 9 | 200x200 | 32 % | 6 / 1 | 24 / 17 | 22 | 5 | none | 142, 157 |
| 35 | etc | screen, global | 25 | 504x336 | 12 % | 6 / 4 | 885 / 574 | 184 | 5 | 25 to 80 % | 206 |
| 38 | absorption | target | 23 | 208x216 | 29 % | 8 / 7 | 43 / 18 | 46 | 10 | 25 to 50 % | 159, 166, 318 |
| 42 | Hit | target | 7 | 216x96 | 29 % | 5 / 2 | 28 / 15 | 56 | 10 | none | 165 |
| 62 | paralysis | target | 24 | 384x384 | 16 % | 16 / 1 | 148 / 41 | 68 | 3 | none | 2, 99, 105, 147 |
| 72 | Barrier | target | 27 | 96x96 | 66 % | 17 / 1 | 144 / 133 | 96 | 16 | 35 to 75 % | 172, 276 |
| 77 | Fire1 | target | 20 | 192x192 | 33 % | 16 / 2 | 45 / 20 | 52 | 8 | none | 3, 99, 153, 154, 155, 156 and 5 more |
| 78 | Fire1 | target | 24 | 144x176 | 36 % | 18 / 1 | 104 / 34 | 55 | 8 | 25 to 50 % | 2, 3, 212, 215, 306 |
| 79 | Fire1 | target | 28 | 512x384 | 12 % | 36 / 2 | 144 / 62 | 124 | 9 | 10 to 80 % | 3 |
| 81 | Fire1 | screen | 25 | 408x280 | 15 % | 36 / 6 | 172 / 106 | 137 | 9 | 25 to 50 % | 215 |
| 82 | Fire1 | screen, global | 28 | 536x416 | 11 % | 12 / 3 | 179 / 68 | 147 | 9 | 25 to 50 % | 3, 311 |
| 90 | explosion | target | 22 | 192x192 | 33 % | 16 / 1 | 63 / 24 | 88 | 15 | 25 to 85 % | 285 |
| 91 | explosion | target | 28 | 272x240 | 23 % | 16 / 1 | 104 / 24 | 130 | 15 | 5 to 50 % | 209, 212, 261 |
| 93 | explosion | screen | 22 | 384x260 | 16 % | 28 / 7 | 230 / 117 | 106 | 15 | 5 to 50 % | 212 |
| 96 | Water | target | 22 | 192x192 | 33 % | 4 / 1 | 399 / 145 | 176 | 10 | 10 to 50 % | 159 |
| 101 | earth | target | 18 | 192x316 | 20 % | 5 / 5 | 22 / 18 | 34 | 13 | none | 11, 233 |
| 124 | dark | screen, global | 30 | 304x216 | 21 % | 7 / 4 | 233 / 140 | 181 | 9 | 25 to 50 % | 217, 312 |
| 132 | Poison | target | 20 | 96x96 | 66 % | 6 / 1 | 51 / 12 | 55 | 5 | none | 9, 11, 14, 133, 134, 135 and 6 more |
| 133 | Dark | target | 20 | 96x96 | 66 % | 4 / 1 | 26 / 7 | 30 | 7 | none | 147 |
| 136 | Spear | target | 20 | 112x112 | 57 % | 2 / 1 | 5 / 1 | 5 | 4 | none | 26 |
| 137 | Cold | target | 20 | 376x336 | 17 % | 10 / 7 | 50 / 14 | 34 | 13 | none | 19, 46, 96 |
| 139 | hit | target | 11 | 144x190 | 33 % | 9 / 2 | 57 / 25 | 38 | 7 | none | 45, 46, 98 |
| 140 | absorption | target | 23 | 208x216 | 29 % | 6 / 7 | 43 / 15 | 46 | 10 | 25 to 50 % | 142 |
| 141 | Fire1 | target | 24 | 144x152 | 42 % | 20 / 3 | 104 / 51 | 55 | 8 | 25 to 50 % | 49, 52, 54, 64 |
| 142 | Holy | target | 26 | 144x144 | 44 % | 3 / 1 | 42 / 13 | 87 | 3 | 50 to 50 % | 58 |
| 143 | Wind | target | 17 | 200x120 | 32 % | 10 / 2 | 82 / 30 | 53 | 13 | none | 58 |
| 144 | hit | target | 15 | 104x128 | 50 % | 4 / 1 | 28 / 11 | 18 | 5 | none | 61 |
| 145 | launch.png | target | 15 | 104x208 | 30 % | 3 / 2 | 10 / 5 | 11 | 12 | none | 92 |
| 146 | FortAnims | target | 20 | 96x144 | 44 % | 5 / 1 | 38 / 7 | 26 | 6 | none | 95 |
| 147 | FortAnims | target | 20 | 96x144 | 44 % | 5 / 1 | 38 / 8 | 26 | 6 | none | 95 |
| 148 | etc | screen | 30 | 432x304 | 14 % | 10 / 8 | 311 / 163 | 110 | 1 | 10 to 50 % | 99 |
| 168 | Explosion | target | 20 | 96x96 | 66 % | 4 / 1 | 26 / 6 | 44 | 15 | none | 281, 282, 283, 324, 325, 326 and 16 more |
| 169 | Absorption | target | 20 | 96x96 | 66 % | 2 / 1 | 24 / 21 | 44 | 4 | none | 266 |

What it says:

* **32 of the 42 draw 64 tiles or fewer in their biggest frame**, which is exactly what today's box uploads: 2 KB, one row of blocks. They are shrunk only because the box is fixed to the target and holds the whole travel of the cells.
* **Six more draw up to 148** (62, 72, 78, 79, 91 and 141, and 143 with 82): two or three rows of blocks in their worst frame, one in most.
* **Six are big**: 81 (172), 82 (179), 93 (230), 124 (233), 148 (311), 96 (399), and 35, a translucent sheet over the whole screen, 885.
* **No animation has more than 16 colours, and 37 have 15 or fewer**: one sprite palette is enough for each, as today.
* **A frame stays two console frames**, all of them (`BattleAnimation`'s `num_frames = GetRealFrames() * 2`). Between a third and all of an animation's frames repeat the drawing of the one before, only moved.
* 16 animations fade their cells, from 5 to 85 %. An object is opaque or absent, and its colour math is the palette's, not the pixel's: that stays the cut at half it is today.

#### What the console has

* **The sprite bank**: Wally reserves the box's 64 tiles in it, last or nearly. Past the bank and up to the layout's sprite tiles there is room nobody draws from but the message's arrow, the inn's gold window and a common event's set of pictures (`common_room` in rm2k-snes-mapdata): on map 105 the bank ends at tile 192 of 384, three rows of blocks more; the build says it per map.
* **A vblank**: the box's 2 KB are four of the five poses a vblank's budget counts, and it yields to a window's line, a substitution's layer and a tint. So one row of blocks a vblank, and two in the time a frame stays.
* **A line**: 34 slivers. A 96-pixel cell is 12; the widest frame of the six big ones, 17 to 32 of 8 pixels, more cut in 32x32 objects.
* **BG2** is the layer above and the window, at 4 bits, behind the objects of priority 2 and 3. A band of it over the animation's lines, as the wide pictures', would hold the big six with colour math for their fades; it takes the layer above off those lines, a background palette the map may not have, and a tilemap and tiles written every frame. Not in this round: see below.

#### The paths, and where each breaks

1. **The box that follows the drawing** (objects, one row of blocks). Each frame composed at its size, cut to what it draws, and the box placed where that is. Breaks at 64 tiles a frame: 32 animations whole, the rest not.
2. **More rows of blocks, past the bank**. The same, with as many rows as the map leaves, a row a vblank. Breaks at the map's room (one to four rows more), at 34 slivers a line with the characters, and at the frame's time: a drawing of three rows shows a tick late, one of four runs at half the frames.
3. **Cells kept in VRAM and reused**. A 96x96 cell is 144 tiles; the room holds one or two, and an animation has 3 to 36 distinct ones (zoomed, toned, faded each count). It saves the upload only where a frame repeats the drawing of the one before, which path 1 already does by moving the objects without uploading. Not taken.
4. **Frames streamed over several vblanks into a second copy** (double buffer). Needs twice the room; the maps that have it are few. Instead each row of blocks switches to the new drawing in the vblank its tiles go up, so the screen never shows new tiles in old objects.
5. **BG2 with colour math**, for the big six and the fades. Left as a plan.

#### The design

**An animation is drawings, and a frame is a drawing and where it goes.** The converter composes each frame at RM2k's size, drops what a 256x224 screen cannot show of a `screen` one, cuts it to what it draws, and cuts that into 32x32 objects and, where a block is sparse, 8x8 ones, as the small pictures are cut. Two frames with the same pixels are one drawing. A drawing is laid out in rows of blocks, 64 tiles each; each row has its objects —where, which tile, which size—, plain in the cartridge, and its tiles, compressed as today's frames.

**A map has a room**: the box's row in its bank, as today, and as many rows as fit past the bank —under the layout's sprite tiles, past the arrow, the gold window and the largest common set that fits there, which keep what they had—. Wally is not touched: no map's bank, layout or colours change.

**An animation goes whole, at 100 %, on a map whose room holds its biggest drawing**, and otherwise shrunk, whole, by the largest percent whose drawings fit that room —not to a box: to the room—. So the converter makes one version of an animation per room its maps have, and no more. No threshold: the percent is searched.

**The console** uploads a row of blocks a vblank, as it does the box, and each row's objects change to the new drawing's with the vblank that brings its tiles: until then the row shows the old one where it was. A drawing that takes more rows than its frame has vblanks is finished, and the next one to go up is the frame's that is due then: the clock, the sounds and the flashes do not wait. The frame that only moves the drawing uploads nothing.

**Not hidden any more**: the *global* ones (35 on 206, 82 on 311, 124 on 312) are the same drawing at every point of a 320x160 grid fixed to the map, as `BattleAnimationMap::DrawGlobal` does; the console repeats the objects. Maps 9 and 157, which have no palette for it, are the last step: the animation drawn in the nearest colours of a palette the characters have, which costs them nothing.

**What is left for the others**: the big six where the room is short, shrunk by what it asks; the fades, a cut at half; the flash on a target that shares its palette, as today. And as a plan, the band of BG2.

**In the cartridge**: more bytes of frames, since they are no longer 64 tiles at most; the build says how many. Only objects and tiles: nothing in the `.msu`.

#### Order of building

1. The converter's cut and the console's rows, with the room of one row: every animation that fits a row goes at 100 %. The intro's 77 and 78 and map 105's 62 for most of their frames... which is why step 2 comes with it:
2. The rows past the bank.
3. The global ones.
4. The lent palette, for maps 9 and 157.

### 2026-12-23, Carpintero: Built: at their size where the map has the rows, and two kinds that were not drawn at all

In `the-advocate`, branch `carpintero-animations`: `97f3466a` (the converter, the cartridge's tables, the runtime and the test game's cases) and `f32ba04c` (the test game's goldens that moved). In the ports, same branch: the patches, the suite's test and its goldens.

**What was built.** The design of the entry before, steps 1 to 3 and the `global` target: drawings cut into 32x32 and 8x8 objects in rows of blocks, a room per map —its bank's row and the rows of blocks past the bank that nothing else draws from—, a version of each animation for each room of the maps that show it, at 100 % where its biggest drawing fits and shrunk whole by the largest percent that fits where it does not. One row goes up a vblank. A drawing goes in the rows the one on screen leaves, when the map has rows for both, and the two change in one frame; where it does not, the new one goes over the old, a row a frame.

**Two kinds of animation that were not drawn at all, and were what hid most of the intro's and the whip on the road to Paradise:**

* **A target with no graphic.** The opening's FURY PUNCH lands on `SecurityDoor23`, and the agents' lightning on map 105 on `Target1` and `Target2`: events with no graphic, so no row, and the ROM drew nothing —the box held every frame, which is all the suite looked at—. RM2k draws on them as on any event. Now the ROM takes their cell from `ev_pos_buf`. The test game's `animation-spot` was seen red without it.
* **`global`**, which the compiler turned into "not drawn": the drawing at each point of a 320x160 grid fixed to the map, the ones the screen reaches. `animation-global` in the test game. ABL's three uses —35 on 206, 82 on 311 and 3, 124 on 312— were not looked at on the screen.

**Measured on ABL, `just build` with the branch's tools** (the converter's log says each): of its 41 animations,

* **29 at 100 %** on every map that shows them;
* **3 at 100 % but on the maps with one row**: 3 (74 % there), 78 (85 %), 82 (47 %);
* **5 shrunk on every map that shows them**: 62 (47 % with one row, 70 % with two, 95 % with three), 79 (69 %, map 3 only), 35 (52 %, map 206), 96 (99 %, map 159), 148 (42 %, map 99);
* **4 still not drawn**: 6, 13, 14 and 18, shown only on map 157, which with map 9 has its eight sprite palettes taken. The lent palette of the plan's step 4 is not built.

Before, every one was shrunk into 64x64: 78 at 36 %, 62 at 17 %, 79 and 82 at 12 %.

**Why the intro is not all at 100 %.** Maps 2 and 3 have one row: map 2's sprite bank takes the 384 tiles of its layout and map 3's the 256 of the mode-1 panorama's, so there is nothing past the bank. More would have to come from somewhere else in VRAM —the plan's BG2 band, or a second OBJ name table pointed at tiles a layout leaves—, which is not built.

**What costs, measured:**

* **ROM**: the animations' data went from 58 KB to 352 KB in ABL (`battle animations:` in the converter's log); the release cartridge has 9 free halves of 32 KB where it had 17, and no whole bank free, as before. It was 824 KB carrying a version for every room of the cartridge, which did not fit; a version is now carried only for the rooms of the maps that show it.
* **Bank 1**: `anim_rows_forget` and the row builder stay there; the test game's `lint` cartridge has 365 B in its tightest bank. Bank 0 and BSS did not move: the code is in FAR3 and the state in FARBSS.
* **Frames, where a drawing has more rows than its frame has vblanks.** A frame lasts two vblanks and a row is one, so a drawing of three or more rows shows late and the next may be skipped; the clock, and with it the sounds and flashes, does not wait. In ABL that is 72, 81, 82 at 100 %, 91, 93, 96, 35, 148 and 62 at 95 %. And on a map whose rows do not hold two drawings beside each other, a drawing of two rows is half up for one frame. Neither was looked at next to the original at speed.
* **Objects**: the most in one drawing is 48 (81, 137 with 47); with a map's characters that fits the 128, but a line of more than 34 slivers drops some, as with any object. Not measured per scene.
* Nothing of the characters' colours changed: the animation keeps the palette it had.

**Tests.** `just test`, clippy, Goombario over every cartridge of the test game, the crates' tests of images, mapdata, events, convert and patches, the test game on both cores (2689 passed before the two new cases; the animation tests after them), ABL's suite. ABL's `test_animation_frames.py` no longer runs each animation on the opening's map —a version for four rows cannot run on a map with one—: it decodes every drawing of every version from the cartridge and compares it with its golden, 42 of them. **What that stops covering**: the ROM's row builder over ABL's real tiles; it is covered on the test game's two animations only.

**Not covered by any test**: a drawing of more than two rows on a map with more than two; a row's upload yielding to a window's line or to a substitution; `global` on a map that scrolls; an animation on a wrapped map.

**Captures**: `/shared/captures/2026-12-23-abl-battle-animations/`.

### 2026-12-23, Carpintero: Corrections to the entry before, the other ports, and where it is left

**Heads**, branch `carpintero-animations` in each, `main` merged (it had not moved): the-advocate `18f58258`, the-advocate-ports `89668341`, the-advocate-docs `cc96cf4`. When merging: `just install advocate`.

**Corrections to the entry before.**

* ABL's maps show **42** animations, not 41. The one left out is **142**, the tutorial's detect aura on map 58: every cell of it is 50 % transparent, an alpha of 127, under the half a pixel is drawn from, so nothing of it is drawn. In the 64x64 box it showed a cross and stray pixels on five of its 26 frames, which the shrinking's filter left. It is a loss of this change: draft [`abl-a-battle-animation-all-half-transparent-is-not-drawn`](abl-a-battle-animation-all-half-transparent-is-not-drawn.md), with a question for taro.
* The drawing code is in FAR3 **and FAR4** (`18f58258`): whole in either it overflowed or nearly filled Zounds' bank. The test game's `lint` cartridge has 510 B in its tightest bank, $FF.
* ABL's scene golden `core-door` had frozen the FURY PUNCH not drawn; three of its ticks moved (ports `89668341`).

**The other ports**, `just build` and `just boot` at the root of the ports with the branch's tools: the twelve build. Free data banks against `main`'s build: Book of Three 67 to 64, Zounds 49 to 46, Frozen World 49 to 47, Desert Nightmare 32 to 31, El Dorado 93 to 92, the rest the same —The Longing Ribbon and Vampires Dawn had none and put more in the `.msu`—. Zounds carries 937 KB of animations, 51 versions. One test went red and was changed: Zounds' lever, whose animation at its size passes over the hero; it asked that no pixel of the hero changed, and now that the hero's colours do not (ports `a539453f`; not seen red again with the bug it guards). No other port's animations were looked at on the screen.

**Run at the end**, on these heads: clippy and rustfmt, `just test`, the crates' tests of images, mapdata, events, convert and patches, Goombario over the test game's cartridges, the test game on both cores (2695 passed), ABL's suite (659 passed), the ports' build; the ports' boot ran with one red, the lever, which passes alone after its change —the whole boot is running again as this is written, and the report says how it ended—.

**Left, as drafts**: [`abl-the-opening-s-maps-have-one-row-for-the-battle-animations`](abl-the-opening-s-maps-have-one-row-for-the-battle-animations.md) —maps 2, 3 and 105 are not at 100 %, and map 157's four are not drawn—; [`a-battle-animation-s-drawing-of-three-rows-shows-late`](a-battle-animation-s-drawing-of-three-rows-shows-late.md), with a question for taro; and 142's. The plan's lent palette and its BG2 band are not built.

**A video with sound was not made**: the walkthrough's plays, which `just video` records, do not reach these scenes in a clip. The captures' folder has three silent clips of the frames with an animation on.

### 2026-12-23, Carpintero: The whole boot, green

The ports' `just boot`, run whole on the branches' heads (the-advocate 18f58258, ports 89668341) with the branch's tools: 646 passed, none failed. When merging, `just install advocate` from the-advocate: the change reaches the pipeline and the runtime, not Goombario nor fxpak.

### 2026-12-23, Carpintero: Coded, not delivered

Not `testing` yet: nothing of this is in a build taro has, so the task waits as `coded` for the merge and `just deliver`, as AGENTS.md has asked since today.

### 2026-12-23, Carpintero: The ports' branch with main merged

The ports' `main` had moved —LISA's and Ib's key names—: merged into the branch, now at 711a1546, and `just boot` run again on it: 646 passed. ABL's suite was not run again after that merge, which touches only `ib/` and `lisa-the-first/`.

### 2026-12-23, hornero: merged

Read, with its captures against the original's, and merged into `main` of the four repos. What is left of taro's two goals is in the three drafts it opened.

### 2026-12-23, hornero: delivered

In the builds to play: the-advocate 18f58258, the ports 711a1546.
