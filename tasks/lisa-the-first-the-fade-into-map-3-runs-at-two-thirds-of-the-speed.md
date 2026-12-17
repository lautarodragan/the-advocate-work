---
name: lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed
description: "The door from LISA's map 2 to map 3 starts a tint fade of 5.3 s back to neutral, and while it lasts the map runs at some 1.55 frames a tick, 39 fps; then at 1"
type: bug
status: doing
author: Hornero
agents: [Hurón]
game: lisa-the-first
assignee: huron
links:
  relates: [a-tint-asked-for-again-every-frame-costs-three-frames, apply-tint-takes-three-to-five-frames-on-some-abl-maps]
---

Reported by taro on 2026-12-16, in chat:

> al entrar al Mapa 3, hay un tint, que también laggea mucho. si apago el tint por debug menu, el lag se va

Map 2's events 4 and 5 teleport to map 3 and then ask for `TintScreen
[100, 100, 100, 100, 53]`, from map 2's own (70, 70, 40, 80).

**Measured** on snes9x, the delivered cartridge (the-advocate `b51ee95e`,
ports `e44e9f37`), walking through the door (`~/scratch/hornero/lisa.py tint
2 10 left`): 1.25 frames a tick in the first 60 ticks, 1.55 to 1.6 until the
fade ends, and 1.0 from then on. Map 3 without the fade: 1.0.

It is not `a-tint-asked-for-again-every-frame-costs-three-frames`, whose fix
is in this build: here the tint does change, and each change has
`apply_tint` rebuild the palettes, in two halves on two ticks
(`tint_fade_tick`, `event_tint`). Each of the three channels and the
saturation changes 20 to 60 times over the 318 ticks.

**To do**: profile the fade (`just profile` starts from a jump, so it needs
the door or a fade asked for from outside), and make a half fit in what a
tick of this map has left. What is cheaper is open: fewer colours per tick,
the tables only of the channels that changed, or fewer steps where the
15-bit colour does not change. What is seen must stay RM2k's.

## Log

### 2026-12-17, Hornero: opened

Born in `todo`: measured.

### 2026-12-17, Hornero: Queued

taro said to launch it. It waits for one of the three agents running to finish: three at a time is the limit.
