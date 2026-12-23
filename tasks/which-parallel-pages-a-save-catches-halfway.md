---
name: "Which parallel pages a save catches halfway"
description: "Over every port: which parallel pages —map events' and common events'— can be running when the game is saved, and which of them do something different if they start over instead of going on; the cases the parallel pages' save is tested on"
type: research
status: todo
status-changed: 2026-12-03T19:46:27-03:00
created: 2026-12-03T19:46:27-03:00
author: hornero
agents: [Hornero]
links:
  blocks: [a-saved-game-carries-the-parallel-pages]
---

taro, on 2026-12-03:

> Y una tarea de medir, también en `todo`, cuyo output irá a una página
> del libro, y que bloquee a la tarea de implementación, porque vamos a
> necesitar ese dato si queremos poder probarlo.
>
> Probablemente sea un super edge case y no afecte a nada.

For [`a-saved-game-carries-the-parallel-pages`](a-saved-game-carries-the-parallel-pages.md):
to test it, real pages a save catches halfway are needed.

## What to measure

Over the dumps of every port (ABL and the seven others), read from the
data and not played:

* **which parallel pages can be running when a save happens**: on a map
  where saving is allowed —the map's can-save flag, and the
  `ChangeSaveAccess` around it if it can be read— through the pause
  menu, which opens while they run; and on any map, through an
  `OpenSaveMenu` of a page that runs while they do. Map events' and
  common events' (a parallel common event runs on every map while its
  switch is on);
* **which of those do something different starting over than going
  on**: a page whose commands before its first `Wait` are not
  idempotent —they add to a variable, flip a switch, play a sound, move
  something, show a picture—, or that waits on a key or a long `Wait`
  in the middle of a sequence. A page that does the same every time
  from the top —a weather loop, a key poll— does not count;
* for each that counts, where to see it: game, map, event or common
  event, page, and what goes different after loading.

The result is a page of the book's research, `src/research/` or the
port's when it is one game's, with the date and the commits it measured,
in `SUMMARY.md`. If the count is zero in every game, the page says so,
and the implementation is tested on a case in the test game.

## Log

### 2026-12-03, Hornero: opened in `todo`

At taro's request, blocking the implementation.
