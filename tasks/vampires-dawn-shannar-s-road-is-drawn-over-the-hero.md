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

### 2026-12-07, Chajá: the cause: blank objects past the PPU's 34 tiles a line, not BG1

It is not a priority. On main (the-advocate `b61ff40d`, the ports
`36891f12`), at the task's jump and 30 ticks later, in snes9x: the road
on BG1 is priority 0 —no word of the tilemap around the hero has bit 13—
and the hero's object is priority 2 (`HERO_PRIORITY` plus mode 1's step),
in front of it. With snes9x's own layer switches, **without BG1 the hero
is still cut**: only his hair, over black.

What cuts him is the sprite line limit. The OAM has ten 32x32 objects on
the road's lines (screen 104–119): the hero (index 7), one more character,
and **eight blank objects** at cells (10-11, 10-11) and (20-21, 10-11).
That is 40 sprite tiles a line, past the PPU's 34, and the tiles dropped
are the lowest OAM indices': the hero's. On the lines above, his hair, the
count is under 34.

The blank objects are 22 events of map 15 with no graphic on any page
(EV0005, EV0006, EV0063–65, EV0081–EV0100, EV0103: a touch page that
turns a switch on, no CharSet, tile 0). They got NPC rows because
`separate_from_hero` (`rm2k-snes/convert/src/maps.rs`) renames to
`~aparte` the pages drawn with a possible leader's graphic, on maps where
something flashes the hero, and VD has a leader without a CharSet, actor 6
`Unsichtbar`: its `("", 0)` matched every page that draws nothing, and
`~aparte` is a name Wally takes for a graphic (a blank one).

#### When it was born

`git blame`: the rule is `f60acd2c` (2026-09-17, then Python, "un NPC con
el gráfico de un líder no destella con el héroe"), carried to Rust in
`97827508`; on purpose for leaders with a CharSet, and nobody thought of
one without. Not today's mode 1: the stage cache's Wally answers for VD's
map 15 carry the same 26 `~aparte` rows (22 graphic-less plus 4 that
already had a graphic) in every answer it keeps, back to the oldest,
2026-12-03 00:54, when the map was still mode 3 and the shades were
objects. So it has been there since VD's first build, whatever the mode;
it shows where eight of them share lines with the hero.

#### The fix

An actor with an empty `character_name` owns no graphic:
`copy_leaders_graphics` skips pages with no CharSet name. Red first, then
green: `a_leader_without_a_charset_owns_no_graphic` in
`rm2k-snes/convert/src/maps.rs`. the-advocate `chaja-road`, `3fc35257`.
