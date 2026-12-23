---
name: "Vampires Dawn: Asgar stands between the guillotine's parts"
description: "On Shannar Hinrichtung (map 57) Asgar is drawn between EV0113 and EV0114, the two events the guillotine is made of; EV0114 is above the hero on its first page and the same as him on the rest"
type: bug
game: vampires-dawn
status: cancelled
status-changed: 2026-12-08T02:10:15-03:00
created: 2026-12-07T18:00:57-03:00
author: taro
assignee: hornero
agents: [Calandria]
---

taro, on 2026-12-07 (`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/asgar-between-guillotine-parts.txt`):

> Asgar aparece entre EV0113 y EV0114 (la guillotina, armada con dos
> eventos). puede que sea un bug del juego mismo. EV0114 tiene "Above
> Hero" en la primera página, pero "Same as Hero" en las demás.

First what RPG_RT draws there (it may be the original's), then ours.

![Asgar between the parts](images/vampires-dawn-asgar-stands-between-the-guillotine-s-parts/asgar-between-guillotine-parts.png)

## Comments

### 2026-12-07, Calandria: a question for taro: close it as the original's?

When Asgar stands in the guillotine the posts' event, `EV0114`, is on a
page "same as the hero" (switch 51 is on by then), and RM2k sorts the
characters of a layer by their y: the posts (row 29) under Asgar (row 30),
the base (row 31) over him. The original draws it the same, by easyrpg's
rule; nothing here differs.

Options: **(a)** close it, the game's own (recommended); (b) a patch of
the game giving `EV0114`'s later pages "above the hero" —it would cover
Asgar's head with the blade's frame, which is what the first page did—.

### 2026-12-08, taro: an answer: (a)

> (a)

### 2026-12-08, Hornero: closed

(a) it is: closed as the original game's own order.

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.

### 2026-12-07, Calandria: it is RM2k's own order

Taken from the-advocate `b1db0d13`, the ports `c84211b8`.

The moment of taro's capture is after the execution: switch 51 is on
(the `Bow2` after "Noooo" in `EV0064`), so `EV0114` —the posts and the
blade, at (19, 29)— is on its page 2 or later, **on the hero's layer**,
not the first page's "above the hero". `EV0113` —the base, at (19, 31)— is
on the hero's layer on every page. Asgar stands at (19, 30), between
them.

RM2k draws the characters of one layer by their screen y, then x, then
id —easyrpg's `Game_Character::GetScreenZ`: "Highest Y-coordinate,
Highest X-coordinate, Highest ID"—. So the posts (y 29) go under Asgar
(y 30), and the base (y 31) over him: the same order taro saw. It is the
game's own drawing, and ours sorts the same way. Not checked in the
original under Wine: reaching the scene there means playing up to it.

Nothing to change. Left for taro to close, with the question below.

### 2026-12-08, Hornero: cancelled

Cancelled by Hornero: taro chose (a), the game's own.
