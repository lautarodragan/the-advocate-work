---
name: "The debug screen lets the game save anywhere"
description: "A toggle on the debug screen that opens saving at any place and moment, as if the game allowed it, so taro can hand over a .srm from right before a bug even where the game forbids saving"
type: feature
status: queued
author: hornero
agents: [Hornero]
links:
  relates: [the-debug-screen-shows-the-hero-s-position]
---

Asked by taro on 2026-12-13, after handing over a save from a save stone
for
[`vampires-dawn-the-morning-scene-in-valnar-s-room-does-not-start`](vampires-dawn-the-morning-scene-in-valnar-s-room-does-not-start.md):

> Otra idea para el debug menu: un toggle que permita activar save en
> cualquier lugar y momento, así en casos así te puedo pasar un .srm
> aunque el juego no permita guardar.

Bug reports go with a `.srm` from before the bug, not savestates, and
many games save only at save points or forbid it in scenes. What is
needed: a switch on the debug screen that overrides the game's "saving
forbidden" (RM2k's `ChangeSaveAccess`), and a way to reach the save
screen from wherever the hero stands, even inside an event if that can
be done safely. Measure what "any moment" can mean: a save in the middle
of a running event has to load back into the same event.

Like the rest of the debug screen, it yields ROM room to the game.

## Log

### 2026-12-13, hornero: Queued

Waits for Hurón's `the-debug-screen-shows-the-hero-s-position`, which
touches the same screen.
