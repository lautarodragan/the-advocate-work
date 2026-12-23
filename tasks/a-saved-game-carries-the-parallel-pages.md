---
name: "A saved game carries the parallel pages"
description: "RM2k saves every parallel page halfway —each map event's and each common event's— and loading it goes on with the next command; the console's saved game carries only the foreground page, so the parallel ones start over"
type: feature
status: todo
status-changed: 2026-12-03T19:46:27-03:00
created: 2026-12-03T19:46:27-03:00
author: hornero
agents: [Hornero]
links:
  blocked-by: [which-parallel-pages-a-save-catches-halfway]
---

taro, on 2026-12-03, after the foreground page went into the save:

> Abrí una tarea de implementación, directamente, en `todo`, porque es
> paridad que nos falta, afecte o no a estos juegos.

What RM2k saves: each map event's `parallel_event_execstate` and each
common event's, in `SaveMapEvent` and `SaveCommonEvent` —the same
`SaveEventExecState` as the foreground page: the stack of frames, the
next command, the wait—; loading, each parallel page goes on where it
was (`game_event.cpp` and `game_map.cpp` in easyrpg-player, the format
in liblcf's `fields.csv`). The console carries the foreground page
since 2026-12-03
([`a-saved-game-does-not-resume-the-page-that-saved-it`](a-saved-game-does-not-resume-the-page-that-saved-it.md):
`fg_capture` and `fg_resume` in `runtime/save_game.s`), and the
parallel ones start over, as after a teleport. The book says so in
"The save does not keep the events".

A parallel page is caught halfway far more easily than the foreground
one: the pause menu opens while they run, so any parallel page with a
`Wait` on a map where one can save is saved in the middle.

## What to do

Save, with the game, the state of every parallel page running when the
save happens —the map's and the common events'— and put it back on
loading, so each goes on with its next command and its wait, as RM2k.
Take the book's divergence down to what is left (the events' places).

The known cost is RAM: each page needs its pointer, its cursor, its
wait and its call stack, and on 2026-12-03 Desert Nightmare had 4 bytes
of far RAM left and every game some 60 of BSS. The SRAM has room (a
slot is 8 KB). Whether the copy can live only in the SRAM and be built
at save time from what the interpreter already holds for each parallel
page is the first thing to look at.

## How to test it

Blocked by the measurement, which says which pages of which games a
save catches halfway in a way that changes what happens: those are the
real cases to test on. Without one, a case in the test game.

## Log

### 2026-12-03, Hornero: opened in `todo`

At taro's request, as parity, whether or not these games need it.
