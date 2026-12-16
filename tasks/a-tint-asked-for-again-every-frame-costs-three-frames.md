---
name: "A tint asked for again every frame costs three frames"
description: "LISA: The First's map 1 has a parallel page whose only command is TintScreen (60, 60, 130, 120) with no wait, so it asks for the same tint on every tick; the console rebuilds every palette each time, and the room runs at 4 frames a tick, 15 fps, where RM2k does nothing"
type: bug
status: doing
author: hornero
agents: [Hornero, Hurón]
game: lisa-the-first
assignee: huron
links:
  relates: [a-brightening-tint-lifts-the-black-where-the-map-draws-nothing]
---

Seen by taro playing LISA's build of 2026-12-16 ("tiene muchísimo
lag"), and measured by Hornero the same day with the ports' `just
profile lisa-the-first 1:41:24` (Mesen2's core, the-advocate `c4dc5f6c`):

    4.000 frames/tick; work per tick 3.363 frames
    event_tint      3.156 frames/tick, 1 call
    tint_palette    2.959, 4 calls
    saturate_color  2.373, 134 calls

**Why**: event 30 of map 1, `EV0030`, is a parallel page whose only
command is `TintScreen [60, 60, 130, 120, 0, 0]`, with a duration of 0 and
no wait. RPG_RT runs it every frame, and a tint to the values already in
place changes nothing (easyrpg's `Game_Screen::TintScreen` sets the same
target). Here each one sets `tint_pending`, so `event_tint`
(`runtime/tint.s`) runs `apply_tint` on every tick and rebuilds every
palette.

**What it takes**: a tint to the values already in place, with no tint
fade under way, does nothing and costs nothing. That check can live in the
runtime, where the opcode sets `tint_pending`, or in the compiler, where
it cannot know the tint in place. Then the profile of the same spec should
show about one frame per tick.

**Not the same as**, but seen in the same room: the navy background where
the original is black, which is
[`a-brightening-tint-lifts-the-black-where-the-map-draws-nothing`](a-brightening-tint-lifts-the-black-where-the-map-draws-nothing.md),
with this tint's blue at 130.

## Log

### 2026-12-16, Hornero: Taken for Hurón

taro, in chat:

> Es cierto! Apagar el Tint con el debug menu remueve el lag completamente.
>
> Lanzá a-tint-asked-for-again-every-frame-costs-three-frames solo, que seguro tiene un arreglo trivial.
