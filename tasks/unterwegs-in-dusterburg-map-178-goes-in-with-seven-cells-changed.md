---
name: "Unterwegs in Düsterburg: map 178 goes in with seven cells changed"
description: "The castle's entrance and its forest fit if seven cells above the hero change: the tip of a tower's roof and a shield over the gate"
type: feature
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T03:54:58-03:00
created: 2026-12-26T03:54:58-03:00
author: hornero
assignee: taro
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
