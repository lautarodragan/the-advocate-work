---
name: "ABL's opening maps have one row of blocks for the battle animations"
description: "Maps 2 and 3 fill their sprite tiles, so 78, 62, 79 and 82 are still shrunk there: 85, 47, 69 and 47 %"
type: improvement
game: abl
status: queued
status-changed: 2026-12-23T19:28:36-03:00
created: 2026-12-23T18:08:49-03:00
author: carpintero
assignee: carpintero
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
