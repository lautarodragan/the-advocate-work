---
name: "ABL's opening maps have one row of blocks for the battle animations"
description: "Maps 2 and 3 fill their sprite tiles, so 78, 62, 79 and 82 are still shrunk there: 85, 47, 69 and 47 %"
type: improvement
game: abl
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T18:08:49-03:00
author: carpintero
assignee: taro
agents: [Carpintero]
---

Left by [`abl-the-battle-animations-on-the-map-whole-and-at-their-size`](abl-the-battle-animations-on-the-map-whole-and-at-their-size.md), which draws a battle animation at its size where the map has the rows of sprite tiles for its biggest drawing.

## What is seen

In ABL's opening —maps 2 and 3— four animations are still smaller than the original's: 78 at 85 %, 62 at 47 %, 79 at 69 % and 82 at 47 %. Before they were at 36, 17, 12 and 12 %. On the road to Paradise, map 105, 62 is at 70 %.

## Why

A map's room for the animations is the row of blocks in its sprite bank plus the rows of blocks past the bank, up to its layout's sprite tiles (`animation_rooms` in `rm2k-snes/mapdata/src/record.rs` of the-advocate; the converter's log says each map's). Map 2's bank takes the 384 tiles of its layout and map 3's the 256 of the mode-1 panorama's layout: nothing is past them. Map 105 has one row past its bank. At their size 78 needs two rows, 79 and 82 three and 62 four.

## Ways, none built

* **Tiles from elsewhere in the layout**: the console's OBJ name select can put the sprites' second table of tiles elsewhere in VRAM, so rows of blocks could live in what a layout leaves unused —the mode-1 panorama's tiles, the window's—. Per layout, and it is the layout's table that would say how many.
* **A band of BG2**, with colour math or without: the plan's step for the biggest ones, in the task's log. It also gives the translucent cells.
* **Fewer tiles in the bank**: map 2's bank is full; a pose nobody shows while an animation plays could lend its tiles. Not measured.

The same wall keeps four of ABL's animations —6, 13, 14 and 18, on map 157— not drawn at all: the map has no sprite palette left for them, which the plan's lent palette was for.

## Log

### 2026-12-23, hornero: promoted by Hornero: it is what is left of taro's two goals

taro asked for every animation, at its size, before anything else. This is the rest of it, towards RM2k: 78, 62, 79 and 82 on maps 2, 3 and 105, and the four of map 157 that are not drawn. First the measure of each way —how many tiles each layout leaves for the sprites' second table, on those maps—, then the cheapest that reaches them. Queued for Carpintero.

### 2026-12-23, Carpintero: Measured: where each way to more rows breaks, on maps 2, 3, 105 and 157

At the-advocate `18f58258` and the ports `711a1546`, ABL's release cartridge, from a throwaway print of each map's request to the emitter: its layout, and what it spends of each piece.

#### What each map spends

| map | layout | sprite tiles: bank / layout | ground's tiles, 64-byte units: used / layout | panorama's tiles | sprite palettes: colours in each |
|---|---|---|---|---|---|
| 2 | `WINDOW_PANORAMA_BG` (mode 3) | 384 / 384 | 376 / 384 | 320 / 320 | seven: 15, 15, 15, 15, 15, 11, 3, and the box's |
| 3 | `WINDOW_PANORAMA_M1` (mode 1) | 210 / 256 | 128 / 256 | 768 / 768 | seven of 15, and the box's |
| 105 | `WINDOW_PANORAMA_M1` | 192 / 256 | 36 / 256 | 768 / 768 | 15 x 6, 3, and the box's |
| 157 | `WINDOW` | 222 / 448 | 103 / 448 | none | eight of 15: no box |
| 9 | `WINDOW` | 286 / 448 | 361 / 448 | none | 15 x 7, and an eighth with the timer's 2: no box |

Map 3's bank is 210 and not 256: its animations' row is at 128, and the 18 tiles of its tile-drawn events' looks start the row after it, which is why nothing is past its bank.

#### The ways

1. **The sprites' second name table, elsewhere** (`OBSEL`'s name select: the tiles 256 to 511 the OAM names go 4, 8, 12 or 16 KB words past the first table). It reaches word `$1000` to `$4FFF` with the sprites at 0: the ground's tiles in every layout, never the window's nor the layer above's. What a map leaves there is the end of its ground's piece.
   * Map 3: its ground ends at `$3000`; the table at `$3000` is whole: **4 rows more, 5 in all**. 79 and 82 need 3, 78 needs 2.
   * Map 105: the same table, **4 more, 6 in all**. 62 needs 4.
   * Map 2: **none**. Eight units of its ground are free, 16 sprite tiles. Every word of its VRAM is taken: 12 KB of sprites, 24 of ground, 10 of panorama, 8 of window, and the four tilemaps.
   * Breaks: on a layout whose sprites go past the first table —384, 448, 512— the second holds the rest of the bank, the arrow, the gold window and the pictures, which the runtime addresses from the sprites' base in twelve places; moving it there is a change to all of them. So the rule is for the layouts of 256, where nothing of the map's is numbered past 255. And what writes over the ground's tiles —a big picture, the screens over the map— takes the rows with it until the map is loaded again.
2. **A band of BG2.** A band draws from the same sprite tiles the objects do —BG2 reaches them past its base—, so it gives no tile to a map that has none: what it gives is the line's 34 slivers and colour math for the fades. BG2 could also reach the window's 240 text tiles, 3.75 rows, free while no box is open. It takes a background palette past the map's —map 2's ground is at 8 bits with the layer above's palettes after it—, twelve rows of the window's tilemap, 96 lines at most, with the camera at rest, and on maps 2, 3 and 105 BG2 or BG3 is the panorama, which the band would cover on its lines. 62 travels over 384 lines. It breaks first on the 96 lines, then on the panorama.
3. **Poses that lend their tiles.** Map 2's bank: 256 tiles of characters, 13 slots; a row with the timer's eleven digits and the drops, 15 of its 64 tiles; and the animations' row. Lending a slot's block while an animation plays needs to know nobody shows it then, which the converter does not know of an event a command moves; what exists for that is the slot cache, where a character waits for a slot when more are in view than slots. It breaks on who is on the screen during the scene, which is exactly when the opening's animations play.
4. **Tile-drawn events as 8x8 objects** (found while measuring; not in the list): map 2 keeps eight events drawn with a tile as 32x32 objects, a block of 16 tiles each, because no line or slot asks for the small ones (`convert_at_its_depth` in `rm2k-snes/wally/src/map.rs`: the converter's log says "its 8 event(s) drawn with a tile stay 32x32 objects"). As 8x8 objects a look is 4 tiles, so by arithmetic up to 96 tiles would come back, a row and a half; **not built, so not measured**: whether the bank closes up into a whole row is what a build would say, and four objects a tile cost the tick, which is why they are small only where a map needs it (taro's, 2026-12-21).

#### The palette, on maps 157 and 9

Neither has a sprite palette for the box, and for the same reason: **the timer's digits**. With seven palettes for the characters the digits found no free entries, so Wally gave the characters the eight —"unless the timer does not fit with seven"—: on map 9 they still took seven, and the timer opened the eighth for its two colours; on map 157 they spread over the eight. The plan's lent palette —the animation in the nearest colours of a character's— would draw each animation with colours that are not its own, tone it with the screen and flash it with its lender. The measure says a cheaper way: **the timer opens the eighth and the box shares it**, the digits in its first entries, the animations in the rest; the characters stay in seven, as on every other map that shows animations.

#### What is built from this

The second name table, for maps 3 and 105 and any map on a layout of 256; the shared palette, for maps 9 and 157. Map 2 stays with one row: nothing reaches it without taking from something else on the screen.

### 2026-12-23, Carpintero: Built: the second name table and the shared palette; map 2 is left, as a draft

Branch `carpintero-rows` of the-advocate (`cd7b878a` and its goldens `4d28e031`), of the ports and of the book.

* **Maps 3 and 105**: five and six rows of blocks, four of them in the sprites' second name table, over what their ground leaves of its piece (`second_table` in `rm2k-snes/mapdata/src/record.rs`). 78, 79, 82 and 62 fit at 100 %. The rule is any map's on a layout of 256 sprite tiles, with no veil nor painted panorama; the test game's depot is one, in the case `animation-second-table`.
* **Maps 157 and 9**: their animations are drawn, in the eighth palette's last thirteen entries, the timer's digits in its first. The characters of 157 go from eight palettes to seven: a few pixels of one character and of the hair's highlights, in the capture. What the measure said instead of the plan's lent palette: nothing is drawn with colours that are not its own, and nothing changes colour when an animation starts.
* **Map 2**: one row, as before. Draft, with its question: [`abl-map-2-has-one-row-for-its-battle-animations`](abl-map-2-has-one-row-for-its-battle-animations.md).
* **Then, the same night, smooth by default** ([`a-battle-animation-s-drawing-of-three-rows-shows-late`](a-battle-animation-s-drawing-of-three-rows-shows-late.md)): the rows are there, and an animation uses more than two of them only if the game lists it as whole. So as built 78 is at 100 % and 79 at 99 % on map 3, 82 at 72 %, and 62 at 70 % on map 105, each with its frames on time; listed, they are at 100 %.

Spent: one of A Blurred Line's nine free half banks, for 20 KB more of animation data; four bytes of bank 0, the tint's call to copy the animation's entries again; `$C0` as it was.

The test game's new cases: `animation-big` (drawings of three and four rows on a map with four), `animation-second-table`, `animation-box` (a row waits for the window's line) and `animation-global-walk`. Not covered by any test: the shared palette on the console —only maps 9 and 157 have it; looked at in captures—, the copy of the animation's entries after a tint, an animation not drawn under a big picture on a map with rows in the second table, a row giving way to a substitution's layer, and the pause menu over rows in the second table.

Captures: `/shared/captures/2026-12-23-abl-animations-rows-and-smooth/`.

Seen on the way, as drafts: [`a-global-battle-animation-of-screen-scope-is-cut-at-the-screen-s-edge`](a-global-battle-animation-of-screen-scope-is-cut-at-the-screen-s-edge.md), [`the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly`](the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly.md), [`on-abl-s-map-311-a-vblank-s-uploads-ended-on-the-screen-s-line-3`](on-abl-s-map-311-a-vblank-s-uploads-ended-on-the-screen-s-line-3.md), [`a-big-battle-animation-plays-at-half-speed-on-abl-s-maps-215-and-311`](a-big-battle-animation-plays-at-half-speed-on-abl-s-maps-215-and-311.md).

### 2026-12-24, Carpintero: What was run, and the ROM as built

With the branch's tools (the-advocate `fdbc0d12`, ports `aa739bfb`): A Blurred Line's suite, 659 passed and 2 skipped; `just test`, 41 passed; `just lint`, clean; every port's `just build`, linked; `just boot`, 645 passed and one red, Ib's `ib-lights-second`, whose golden moved for the seven palettes and is replaced in its own commit, not run again after; the test game, 2699 passed and four red, the two Flare cases on both cores, because its `whole_battle_animations` key was misplaced: fixed, and its animation tests with the monitor's and the depot's are green on both cores. The whole test game was not run again after that fix, which changes one animation's version on one cartridge.

As built, with the smooth default, A Blurred Line has ten free half banks, one more than before the branch, and `$C0` 850 bytes, as before: the smooth versions are smaller than the whole ones they replace. With the animations whole it was eight.

What the palette rule does in the other games is a draft with its question: [`a-battle-animation-that-shares-the-timer-s-palette-is-drawn-with-what-is-left-even-three-colours`](a-battle-animation-that-shares-the-timer-s-palette-is-drawn-with-what-is-left-even-three-colours.md).

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
