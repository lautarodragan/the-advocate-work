---
name: "Vampires Dawn: Shannar's road is drawn over the hero"
description: "On Shannar (map 15), from (14, 10) to (17, 10), the cobbled road in front of the house covers Asgar's body: only his hair shows. Nothing in the game asks for it above him"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-07T17:59:38-03:00
created: 2026-12-07T14:18:44-03:00
assignee: taro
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

### 2026-12-07, Chajá: the test, the golden, and how far the cause reached

#### The test

`tests/test_vampires_dawn_road.py` in the ports (`chaja-road`,
`3901360b`): the jump to (15, 10), 30 ticks, in snes9x and bsnes; it
counts the OAM's sprite tiles on the hero's lines against the PPU's 34
—**red on main with 40**— and compares the screen with
`vampires-dawn-hero-on-shannar-s-road.png`, in its own commit
(`95bfd205`). Green with the branch's tools in both cores, and
`test_vampires_dawn_shades.py` still green beside it. The golden differs
from main's capture only on the road's lines (bbox x 16–137, y 104–119):
the hero whole, and the character at the road's west end, which had lost
two columns, whole too. Before, after and difference in
`/shared/captures/2026-12-07-vd-road-over-hero/`.

#### The reach

Every game built with the branch's tools, and each map's "N NPCs with a
CharSet" in `converter.log` compared with main's build
(`~/the-advocate-ports`, b61ff40d):

* **Vampires Dawn: 92 of 438 maps**, 3599 rows → 1936: 1663 blank
  objects gone. Some maps were mostly that: 332 104 → 1, 341 104 → 3,
  347 104 → 9, 56 39 → 4, 321 36 → 1, 372 52 → 3, 396 84 → 9.
  Maps 2, 5, 15, 17, 27, 28, 52, 56, 58, 62, 63, 77, 88, 94, 98, 122,
  123, 127, 128, 133, 135, 139, 140, 150, 165, 166, 171, 179, 180, 188,
  190, 195, 198, 200, 202, 205, 206, 208, 209, 210, 211, 214, 217, 219,
  220, 225, 227, 228, 229, 230, 231, 234, 235, 242, 246, 254, 320, 321,
  322, 323, 325, 327, 331, 332, 333, 334, 337, 339, 340, 341, 345, 347,
  349, 352, 356, 368, 372, 374, 377, 379, 381, 383, 389, 390, 393, 396,
  399, 407, 409, 412, 429, 455.
* **And real events that had lost their row to them**: at 104 rows the
  console's table is full and `over_the_table` leaves events out; the
  converter's "the console's table holds" warnings in VD go 9 → 3.
* **Dooms2: map 12**, 7 → 4 (its leader `Player`, actor 8, has no
  CharSet either).
* The other five games: no map changed. ABL was built after this
  entry, and it is reached too: see the last entry.

That is the same class as
[`vampires-dawn-characters-cut-on-crowded-lines`](vampires-dawn-characters-cut-on-crowded-lines.md):
many of its maps (332, 334, 341, 347, 372, 396, 429…) were crowded by
these blanks. How many lines stop going over, by
`tests/objects_per_line.py`, in the next entry.

### 2026-12-07, Chajá: what objects_per_line says after the fix

`tests/objects_per_line.py vampires-dawn dooms2` with the branch's tools
and builds. **It counted only 276 of 531 maps**: since today's
`go_to_map` refusal, the sweep's jump after a map that opens a box raises,
and every other map is skipped —a draft,
[`the-objects-per-line-sweep-skips-the-map-after-a-box`](the-objects-per-line-sweep-skips-the-map-after-a-box.md)—.
So no before/after on the same footing; against Hornero's list of
today's 60 VD maps over (c4f19082), 30 of them were counted:

* **No longer over: 179, 211, 321, 341, 347, 377.** 209 and 231 are now
  over only with the hero on the line.
* Still over (by characters that are drawn): 15, 37, 39, 47, 59, 95,
  115, 119, 123, 165, 167, 183, 187, 201, 205, 207, 219, 225, 331, 409,
  427, 429. Map 15's worst line is now row 14 —the chickens and the
  villagers by the pen, 36 slivers—, not the road.
* None newly over.

The other 30 of the list were not counted. That class stays with
[`vampires-dawn-characters-cut-on-crowded-lines`](vampires-dawn-characters-cut-on-crowded-lines.md).

### 2026-12-07, Chajá: A Blurred Line too, the suites, and to testing

**ABL is reached too**, which its build showed after the others: 26 of
its 308 maps, 283 rows → 136 (maps 32, 122, 261, 281–283, 324–340,
342–344); its suite still green, so none of those blank objects was
cutting anything its goldens look at. `abl.sfc` of the branch:
`1ac4c54df8db9693a291cee6efb95c3bfb661f97`. In all: **ABL 26 maps,
Vampires Dawn 92, Dooms2 1**; the other five games, none.

#### What was run, with the branch's tools (the-advocate `chaja-road`, `3fc35257`)

* `just crate-test convert`: 102 passed (the new test red first, then
  green).
* `just test`: 31 passed.
* `SOUNDFONT=…/FluidR3_GM.sf2 just lint`: green.
* `just test-game`: 1588 passed, 52 skipped, 1 xfailed.
* The ports (`chaja-road`, `95bfd205`): `just build` of every game,
  `just boot` 243 passed; ABL's `just build` and `just tests` 664
  passed, 2 skipped. The known flaky msu-versions test did not show.

#### Not covered

* No test looks at the other 92 + 26 + 1 maps' screens: the fix only
  takes away objects that drew nothing, so a screen can change only where
  a line was over the limit —there it gets back what was cut—. The
  objects-per-line sweep, which would say where, skips half the maps
  today (its draft, above).
* Not rebuilt at an older commit: that it predates today's mode 1 rests
  on the stage cache's answers (2026-12-03 on) and on the code's history.

#### To merge

`just install advocate` (the converter). main had not moved when this
was handed back, so nothing was merged into the branches.

### 2026-12-07, Hornero: merged, verified, delivered

Merged on main: the-advocate `b1db0d13`, the ports `9e3e9a93`, the book
`73cadf0`. Looked at the contact sheet first: Asgar whole on the road,
and the villager at the west end whole too. Run on the merged tree with
its tools installed: `just crate-test convert`, `just test` (31), `just
lint` with FluidR3, `just test-game` (1588), the ports' `just build` and
`just boot` (243), ABL's `just tests` (664). Delivered from main: every
game to `/shared/builds/`, ABL too.

taro's `no-bg1.png` showed him whole, which Chajá could not reproduce in
snes9x (with BG1 off he is still cut there): the emulator taro used may
draw past the 34 tiles a line.

### 2026-12-07, Hornero: done, by taro

taro, on 2026-12-07, having played up to the execution in Shannar on the
build of the-advocate `b1db0d13` and the ports `9e3e9a93`:

> Anda perfecto ese nuevo build! [...] Sombras (fundidas u omitidas —
> ambos casos están perfectos y funcionan), camino sobre Asgar (ahora se
> ve bien, y creo que eso arregló otro caso similar que había observado).

The three looks Cardón built as recommended (nobody darkened, 50 %, the
ground at 4 bits) stay as they are.
