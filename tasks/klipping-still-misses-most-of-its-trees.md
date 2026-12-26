---
name: "Klipping still misses most of its trees"
description: "Map 200 paints 70 of its 202 decorations by day and 2 of 201 by night: past 128 tiles above the hero its ground has to be fused further, which costs more than the trees left out draw"
type: bug
game: unterwegs-in-dusterburg
status: queued
status-changed: 2026-12-26T11:56:02-03:00
created: 2026-12-26T11:12:23-03:00
author: carpintero
assignee: hornero
---

Found by Carpintero on 2026-12-26 after [`still-events-with-a-day-and-a-night-page-are-painted`](still-events-with-a-day-and-a-night-page-are-painted.md), whole game, branch `carpintero-day-night`.

**The measured limit**, by day at 8 bits: with 103 decorations the layer above takes 184 tiles, so the layout is the one with 256 there and 160 tiles less of ground. Those count as 10,240 pixels, and the colours merged are 17,513 more; the 103 draw
23,842 pixels, so they are refused. With 63 the layer above has 127 tiles and they go in. All of them ask for 416 tiles above, and no layout has more than 256.

**Not tried to its end**: its ground at 4 bits, `four_bit_ground = [200]`, for which the build says 37.71 against 40.38. And the rule counts a pixel merged into the nearest colour as much as one of a tree that is not there, which is on the strict side.

The captures are in `/shared/captures/2026-12-26-dusterburg-day-and-night/`.

## Log

### 2026-12-26, hornero: Queued

Taken by Hornero. It waits for [`a-ground-at-4-bits-is-not-fused-to-fit`](a-ground-at-4-bits-is-not-fused-to-fit.md) and for the ground's rows, which change what its ground costs at either depth; then it is measured again before choosing.
