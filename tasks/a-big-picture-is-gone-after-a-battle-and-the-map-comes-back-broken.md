---
name: "A big picture is gone after a battle, and the map comes back broken"
description: "With a picture of the whole screen up, a battle or the slot screen comes back to the map and not to the picture, scrolled as the picture was and without its characters, until another big picture is shown or that one erased; in RM2k the picture is still there"
type: bug
status: todo
status-changed: 2026-12-22T05:50:46-03:00
created: 2026-12-22T01:32:24-03:00
author: mulita
agents: [Mulita]
links:
  found-in: [a-big-picture-that-replaces-another-blinks]
---

Seen by Mulita on 2026-12-22, on the test game built with the-advocate at
`ef3e4466`, on both cores. A page shows `Chart` as picture 1, starts a battle
and waits half a second after it: what is on the screen in that half second is
the map, some lines and columns off, with black where it does not reach, and
neither the hero nor anybody else.

![The chart, what comes after the battle, and the chart shown again](images/a-big-picture-is-gone-after-a-battle-and-the-map-comes-back-broken/battle.png)

**Why**: `back_from_battle` and `back_to_map` load the map's VRAM and set its
mode again, and nothing asks whether a big picture was up. `BIG_ON` stays
set, so `flush_video` goes on doing the picture's vblank: its scroll, and
nothing of the map's. The pause menu does not open with one up, so it is only
what a page opens: a battle, a shop, the slot screen. No game is known to do
it; none was looked for.

**The fix**: with `BIG_ON` set, coming back ends in `big_load` with the picture
that was up, whose tone and scroll are still in RAM.

To reproduce: `ShowPicture` of `Chart`, `Wait`, `EnemyEncounter`, `Wait`, as a
case of the tester. `big-takes-its-place-after-a-screen` passes through the
same state with the slot screen.

## Log

### 2026-12-22, hornero: promoted by Hornero

Reproduced on both cores, RM2k keeps the picture, and the fix is written here. Low priority: no game is known to do it.
