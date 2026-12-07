---
name: "Vampires Dawn: Shannar's road is drawn over the hero"
description: "On Shannar (map 15), from (14, 10) to (17, 10), the cobbled road in front of the house covers Asgar's body: only his hair shows. Nothing in the game asks for it above him"
type: bug
game: vampires-dawn
status: doing
assignee: chaja
agents: [Chajá]
author: taro
---

taro, on 2026-12-07, with `all-layers.png` and `no-bg1.png` (here, from
`/shared/bug-reports-etc/vampires-dawn/floor-over-hero/`):

> es en Shannar. posición (14, 10) - (17, 10). El piso aparece sobre
> Asgar. [...] este error estuvo siempre, o, al menos, hace varios días.

![All layers](images/vampires-dawn-shannar-s-road-is-drawn-over-the-hero/all-layers.png)
![Without BG1](images/vampires-dawn-shannar-s-road-is-drawn-over-the-hero/no-bg1.png)

With every layer only his hair shows over the road; without BG1 he is
whole. So it is BG1, on those cells, in front of the sprite.

## Log

### 2026-12-07, Hornero: reproduced on main, and what the map asks for

Reproduced on main (the-advocate `b61ff40d`, the ports `36891f12`), in
snes9x, with the ports' `go_to_map(15, 15, 10)`:
[`reproduced-main-b61ff40d.png`](images/vampires-dawn-shannar-s-road-is-drawn-over-the-hero/reproduced-main-b61ff40d.png).

What the game asks for there (`data/` of the ports): row 10, x 12 to 19,
lower layer `4420` on every cell —an autotile, chipset 33 `Stadt7`,
lower index 14, flags `0xf`: passable, **no star**—; upper layer empty
(`10000`); no event on the row (`EV0010` and `EV0011` are at (17, 9) and
(18, 9), layer 1). Row 9 above has the house's upper tiles (`10012`,
`10013`, `10059`). So RM2k draws the road under the hero, and the port
puts it over him. taro says it is days older than the shades by colour
math (merged today), and map 15 is one of their 15 maps now —mode 1—,
so both modes are suspects.

### 2026-12-07, Hornero: taken for Chajá

To find the cause —`git blame` first, and when it was born—, fix it, and
test it with a golden of the hero on that row.
