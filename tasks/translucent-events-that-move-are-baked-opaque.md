---
name: "Translucent events that move are baked opaque"
description: "A translucent event is blended into its graphic against the floor where it starts, so one that walks carries that floor with it; taro: measure, then color math on the maps that need it"
type: feature
status: doing
assignee: aguara
author: hornero
agents: [Aguará]
---

Vampires Dawn's map 6, "Klennar", event 121 at (18, 24): page 1 is
translucent (`Extra2`, index 2) and walks toward the hero —the converter
says "1 event(s) stay objects, it walks on its own: 121"—. The book's
`divergences/translucent-events-end-up-opaque.md` bakes the blend at
conversion time, exact for a still event, and says under "When it stops
being enough": "A translucent event that walks, or one standing over
something that moves. … the way out is color math."

taro asked whether color math can be used, and, to Hornero's answer
(color math only on maps with a translucent event that moves; baked
everywhere else; measure first):

> Dale! Y lanzala apenas se pueda. La medición se debería poder lanzar ya mismo, no?

The console's colour math reaches only sprite palettes 4–7, blends at 50 %
(RM2k's "Trans" is 160/255), shows only the background through (not the
hero or another event behind), and the runtime already uses colour math
for the veil, panoramas, pictures, battle fades, terrain steps and the
game over; the battle animation's box takes a sprite palette that may be
in 4–7.

**Step 1, the measurement** (launched first, on its own):

- Across the ten ports: every translucent page that moves —a route, a
  move type other than stationary, a `MoveEvent` on it, a `FlashSprite`,
  anything that makes the baked blend wrong— or stands over something that
  moves (an animated tile, a panorama, another event); per map, how many.
- On each such map: how many sprite palettes its characters take, whether
  the opaque ones fit in 0–3 and the translucent ones in 4–7, and which
  other colour-math use the map has (veil, panorama mode, pictures,
  shades, the battle animation's box) that would collide.
- The answer as a table in this task's log, and what each collision
  costs. Hornero decides step 2 from it, or asks taro what is theirs.

**Step 2** (after it): colour math for those maps.

## Log

### 2026-12-13, Hornero: opened and taken for Aguará

Taken for Aguará, step 1 (the measurement) only; from the-advocate a6656ba8, ports d02e28a2.
