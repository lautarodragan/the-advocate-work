---
name: "Vampires Dawn: the mage's timer is drawn only in the tent"
description: "A page of the mage in the tent (map 425) starts a timer that runs across most of the game; its digits are drawn only on the tent's maps (`timer_stays_in = [426]`), where RM2k draws them on every map"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-08T19:10:43-03:00
created: 2026-12-08T19:10:43-03:00
assignee: taro
author: hornero
links:
  found-in: [vampires-dawn-summons-dont-compile]
---

Split from
[`vampires-dawn-summons-dont-compile`](vampires-dawn-summons-dont-compile.md)
on 2026-12-08, taro's:

> Probaré los summons, pero si andan bien, esto tal vez amerita abrir una
> nueva tarea, en lugar de continuar con la misma, no?

Once the summons compiled, a page of the mage in the tent (map 425)
started a timer that kept running across most of the game, and in
Shannar its digits took three of the sprite cache's slots: a door showed
the gap. Aguará kept the digits to maps 254 and 426 with
`timer_stays_in = [426]` in Vampires Dawn's project file, as ABL does
with its own timer. If the timer is still running when the hero leaves
the tent's maps, it is not drawn elsewhere, while RM2k would draw it on
every map. Nobody played it.

## Comments

### 2026-12-08, Hornero: a question for taro: where the timer is drawn

- **(a)** Keep it as merged: only in the tent.
- **(b)** Draw it everywhere, as RM2k does, and let the sprite cache's
  rule —the furthest from the hero waits— decide who loses a slot.
- **(c)** Look first at what the timer is for in the game.

Recommendation: (a) for now, and (c) when someone plays the tent.

## Log
