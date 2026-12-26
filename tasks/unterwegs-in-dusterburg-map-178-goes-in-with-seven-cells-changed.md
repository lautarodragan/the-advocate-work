---
name: "Unterwegs in Düsterburg: map 178 goes in with seven cells changed"
description: "The castle's entrance and its forest fit if seven cells above the hero change: the tip of a tower's roof and a shield over the gate"
type: feature
game: unterwegs-in-dusterburg
status: queued
status-changed: 2026-12-26T05:56:14-03:00
created: 2026-12-26T03:54:58-03:00
author: hornero
assignee: hornero
agents: [Hornero]
---

Tried by Mulita in a scratch copy: [`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md), 2026-12-26. The map has 26 tiles more above the hero than the console's
most, and these seven cells are where they cost the least to take: (26, 32), (25, 32), (13, 17), (13, 18), (12, 19), (13, 19) and (14, 19). It also goes with 568 tiles of its ground fused and without battle animations. Not played.

![The console with the cells emptied, and the original](images/unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram/map-178-seven-cells.png)

## Comments

### 2026-12-26, Hornero: a question for taro

Map 178 can go in if seven cells of its layer above change, an edit of the port's `data/`.

1. **In, with other tiles there**: tiles the map already draws above the hero, looked for so that the tower ends in something and not in a cut; the captures before it goes in.
2. **In, with the cells emptied**: as in the picture, the tower's roof cut.
3. **Left out**: its door goes on showing the box.

Recommendation: **In, with other tiles there**.

### 2026-12-26, hornero: a question for taro

taro, in chat: "Contame un poco más." Looking for how to answer, a way that takes nothing off the picture. It takes the place of the question above.

The seven upper tiles of the tower's roof, 10127, 10132 to 10134 and 10138 to 10140, are each in one cell of the whole map, and so is 10014, a battlement at (10, 21); ChipSet 42 is this map's alone. If in the port's `data/db/chipsets.json` those eight are drawn below the hero and not above, the layer above loses 26 tiles by the report's count, which is what it has too many, and they are drawn just the same, in the ground. The hero does not get there: walking from the map's two entrances by its tiles' passage, without counting events, none of those cells is reached. The shield stays as it is. **Worked out, not built.**

1. **In, with those eight tiles below the hero**: the tower whole. If building it does not bear the count out, the captures come before anything else is changed.
2. **Left out**: its door goes on showing the box.

Recommendation: **In, with those eight tiles below the hero**.

## Log

### 2026-12-26, hornero: Started

taro, in chat, on the eight tiles drawn in the ground: "Dale".

### 2026-12-26, hornero: It goes in, and it does not look right yet

With the eight tiles below the hero the layer above is 254 tiles and the map goes in. Converting it took an hour and three quarters, with the machine busy.

![The tower, the gate and two torches: the original above, the console below](images/unterwegs-in-dusterburg-map-178-goes-in-with-seven-cells-changed/first-try.png)

**The roof ends in steps**: its tiles went to the ground, and there 596 of 961 are fused into others, those at the edge of the roof among them. And there is a brown box under the forest's torches. The gate, the moat, the walls and most of the forest look well.

So it waits, out of the game, for `a-ground-at-4-bits-is-not-fused-to-fit` and `a-still-light-with-a-lent-palette-is-a-brown-box`. The edit is kept in the ports' branch `hornero-dusterburg-178`. Captures: `/shared/captures/2026-12-26-dusterburg-map-178/`.
