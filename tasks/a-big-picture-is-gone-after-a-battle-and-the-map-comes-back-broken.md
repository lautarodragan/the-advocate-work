---
name: "A big picture is gone after a battle, and the map comes back broken"
description: "With a picture of the whole screen up, a battle or the slot screen comes back to the map and not to the picture, scrolled as the picture was and without its characters, until another big picture is shown or that one erased; in RM2k the picture is still there"
type: bug
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-22T01:32:24-03:00
author: mulita
agents: [Mulita]
assignee: taro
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

### 2026-12-23, Mulita: the picture goes up again over the map

`3a25e24f` in the-advocate, on `mulita-cards`. `back_to_map`, which everything that comes back to the map goes through, ends in `big_again`: with a big picture up it loads it again over the map, with its tone, its scroll and what is left of its ramp.

The case `big-picture-through-a-battle`: a toned chart, a battle, the slot screen, and after each the screen is the one from before, to the pixel, on both cores. Seen red with main's tools.

**What it does not bring back**, said in the book: the size a zoom had left a picture with a texture at —it comes back at the one it was shown at—, and the pieces over a common event's backdrop. Neither has a test, nor a shop, which goes through the same place.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
