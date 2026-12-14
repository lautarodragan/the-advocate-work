---
name: "The menu's faces and rows are off by a few pixels"
description: "In the pause menu's party list the face sits a pixel off the selection box, and the HP, MP and EXP rows are spaced unevenly: wide between H and B, almost nothing between B and EP"
type: bug
status: doing
author: hornero
agents: [Hornero, Hurón]
assignee: huron
links:
  relates: [vampires-dawn-two-faces-are-missing-from-the-menu]
---

Reported by taro on 2026-12-14, with two screenshots of Vampires Dawn's
pause menu (the-advocate 03be4d07 / ports 53a045ae), the cursor on Asgar
and on Alaine:

> las caras no están bien alineadas con la caja de los detalles del
> personaje.
>
> Hay 1px vertical entre la cara y el rectángulo de selección, estando
> abajo el rectángulo de selección.
>
> Y hay bastante margen vertical entre `H` (HP) y `B`(MP), pero casi nada
> entre `B` y `EP` (puntos de experiencia).

What to do: the face's top and the selection box's top on the same line,
and the rows of each member's block evenly spaced, as RPG_RT lays them
out where it can be measured (its menu, read from easyrpg's
`Window_MenuStatus`/`Window_Base::DrawActor*`), within the block's height.
Every game's menu changes, so every menu golden moves, in its own commit.

## Log

### 2026-12-14, Hornero: Queued

Queued behind Hurón's changeactorface-changes-the-face-the-menu-and-slots-show, which touches the same menu code.

### 2026-12-14, Hornero: Taken by Hurón

ChangeActorFace merged (the-advocate 8f60d94b); launched Hurón from it and ports f91add46.
