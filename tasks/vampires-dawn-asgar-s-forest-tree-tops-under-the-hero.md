---
name: "Vampires Dawn: the tree tops in Asgar's forest are drawn under the hero"
description: "On map 91, Asgars Wald, the tops of the trees are drawn under the hero where RM2k draws them over him, as if they had been baked into the layer below"
type: bug
status: testing
status-changed: 2026-12-15T02:26:14-03:00
created: 2026-12-13T15:31:39-03:00
author: hornero
agents: [Hornero, Aguará]
assignee: taro
links:
  relates: [decorations-above-the-hero-as-masks-behind-bg1]
---

Reported by taro on 2026-12-13, playing Vampires Dawn on the build
the-advocate `eabf6343`, ports `7d717e32`, with four captures of the hero
walking among the trees:

> Mientras tanto te dejo otro: la punta de estos árboles se renderiza
> debajo del héroe. Parece estar horneada en la capa 1. Es es Asgars Wald,
> mapa 91.
>
> Creo que uno de los casos es en (46, 15).

**What the build says** (`vampires-dawn/build/release/converter.log`):

* "layer above the hero: 1 tiles, 16 colors in 1 palette(s)"
* "map 91: its panorama goes flattened, 30229 pixels on the wrong side of
  the hero": the panorama is the veil, picture 1 "cloudsky", in BG2 at
  half over the map.
* "map 91: 3 cells draw their tiles above the hero below: no character can
  cover them"
* "map 91: 24 decorative event(s) above the hero are painted below him and
  kept as masks behind BG1": these are events 2 to 25, tile events in
  2x2 groups, at (2,4), (2,25), (17,6), (37,15), (39,50) and (19,52).
* "89 distinct background tiles were fused".

**What the data says around (46, 15)** (`data/maps/Map0091.tiles`, chipset
39 "Wald2"): rows 13 to 15, x 46 to 49, are lower-layer tiles 5126 to 5141,
and their `passable_data_lower` is 0, with no "above" flag. On the upper
layer, column 46 has 10006, 10012 and 10018 on rows 15 to 17. Hornero did
not settle which of these is the tree top that taro sees, or what RM2k
does with it. That is the first thing to measure, with the chipset's image
and the original running in Wine if needed.

**What to do**: find which tiles or events make the tree tops, what RM2k
draws over the hero there, and why we draw them under him. Fix it if the
fix is clear. If the cause is a limit with a cost to choose, write it as
a question for taro.

## Comments

### 2026-12-13, Aguará: a question for taro

What there is to decide: how map 91's fir tips, and the rest of its
ChipSet's own tiles above the hero, get in front of him. The leaf bunches
on the canopy are fixed apart, with nothing to choose (see the log).

The fir at (46, 15) is upper tiles the ChipSet puts above the hero. Map 91
has a veil, so its layer above is flattened into BG1 with the ground, and
each 8x8 cell goes in front of the hero only if that layer draws half of
it or more: the fir's tip draws 11 to 28 pixels of each of its four cells,
so it goes behind him. That rule is on purpose (a square of ground over his
head looks worse), and it costs this map 30,229 pixels on the wrong side of
the hero. Captures, today's build beside each option:
`/shared/captures/2026-12-13-asgar-forest/`.

Options:

1. **Veil over mode 1**: list 91 in `veil_over_mode1`, as Schauerwald (8,
   10). Measured: it fits; the fir and every tile above the hero go over him
   to the pixel. It costs what it cost on Schauerwald: the fog at 2 bits
   (bands where it is thick) and the ground at 4 bits, 92 colours in CGRAM
   → 49; the warning of 89 fused ground tiles goes away, and battle
   animations are drawn on the map, where today they are not. Same bank
   space. One line in the port's `advocate.toml`.
2. **Wait for the ChipSet's masks** (`masks-for-the-chipsets-tiles-above-the-hero`,
   `todo`): the default you chose for flattened maps, keeping today's fog and
   colours; new runtime, objects a line, and not started.
3. **Leave it** as it is, the tips under the hero.

Recommendation: **1**, now. 91 is the same kind of forest under fog as
Schauerwald, which you already took this way having seen both, and it was
one of the 22 maps that fit it; option 2 fixes it better but is big and
nobody has started it. If the forests near 91 should look alike, they can
be listed with it.

### 2026-12-15, taro: an answer: (1)

> (1)

### 2026-12-15, Hornero: On it

Doing it as option 1: map 91 added to veil_over_mode1 in Vampires Dawn's advocate.toml. Building and booting now.

## Log

### 2026-12-13, hornero: Taken for Aguará

Taken for Aguará, from the-advocate eabf6343, ports 7d717e32, docs 14ec302.

### 2026-12-13, Aguará: what draws the tree tops, measured

From the-advocate `eabf6343` and the ports `7d717e32`, branches
`aguara-forest`. Vampires Dawn built in the ports worktree with the global
tools, and the hero put on cells with the harness's `go_to_map`, snes9x.

#### The case at (46, 15): the fir's tip, the chipset's own layer above

Column 46, rows 15 to 18, is a fir drawn with the ChipSet's upper tiles
6, 12, 18 and 24 (`10006`…`10024`, column 18 of `VDWald2`, rows 9 to 12).
Chipset 39's `passable_data_upper` gives 6, 12 and 18 the flag 31, above
the hero and passable, and 24, the trunk, 0. So RM2k draws the three upper
ones over a hero standing at (46, 16) or (46, 17): his head goes under the
fir's tip at (46, 15).

The map's panorama is its veil, picture 1 "cloudsky", in BG2; so its layer
above shares BG1 with the ground, flattened (`raise_above` in Wally's
`layers.rs`): an 8x8 cell goes in front of the hero only if the upper layer
draws at least half of it. The tip's four cells draw 13, 11, 28 and 26
pixels of 64, all under half, so all four go behind him: that is the tip
under the hero. The rule is on purpose (blame: `dff2f849`, 2026-10-05,
"a square of floor over his head looked like a mistake"), and the
converter says what it costs: 30,229 pixels on the wrong side of the hero
on this map. Cells of other upper tiles are cut the same way: 7 (19 of 64
in one cell), 2 and 3, the bush tops.

This is the limit `a-veil-over-mode-1-the-layer-above-in-bg2` and
`masks-for-the-chipsets-tiles-above-the-hero` were about: on 2026-12-05
taro chose the veil over mode 1 per map, listed only 8 and 10
(Schauerwald), and left the chipset masks as the default, still `todo`.

#### A second one: the six leaf bunches on the canopy are not drawn

Events 2 to 25 are six 2x2 groups of upper tiles 78, 79, 84 and 85 (the
leaves at column 24, rows 5 and 6 of `VDWald2`), layer above the hero, at
(2,4), (2,25), (17,6), (37,15), (39,50) and (19,52): all on cells of upper
tile 25, the opaque dark canopy, also above the hero. RM2k draws events
above the hero over the ChipSet's tiles above him (EasyRPG's
`Priority_EventsAbove` over `Priority_TilesetAbove`). Since the masks
(`decorations-above-the-hero-as-masks-behind-bg1`), a flattened map paints
such a piece into the lower layer, and the layer above is composited over
it (`compose` in Wally's `decor.rs`): the opaque canopy hides the leaves
whole. On today's build they are not seen at all; that is against RM2k,
with nothing to choose, so it gets fixed here.

### 2026-12-13, Aguará: the leaves fixed; the fir's tip, a question

the-advocate `3f1dbde1` on `aguara-forest`: `compose` in Wally's
`decor.rs` paints a mask over the layer above's tiles too, only where they
draw, so their cover and every cell's priority stay what they were. Wally's
new test `a_mask_is_drawn_over_the_chipset_s_tiles_above_the_hero`
(`decorative_above.rs`) was red with the code of `eabf6343`.

Every port built with it against `eabf6343`, the ports at `7d717e32`
(`advocate compare`): all byte for byte the same, ABL included, but
Vampires Dawn, where maps 91 and 166 change. Map 91 fuses 104 ground tiles
where it fused 89 (the leaves are tiles now), 166 254 where 251; the
tightest bank is the same.

Captures: `/shared/captures/2026-12-13-asgar-forest/`, main, the fix, and
91 listed in `veil_over_mode1` side by side; map 166 before and after.

Option 1 of the question, measured on the ports worktree with the global
tools (not committed): with `veil_over_mode1 = [8, 10, 91]` the map goes
mode 1 in `WINDOW_PANORAMA_M1_VEIL`, 89 distinct ground colours of which 49
in CGRAM (80 merged) against 92 in 96 today, the layer above in 121 tiles,
no fused-tiles warning, battle animations drawn in 64 tiles, the sprite
bank full (256 of 256), the 24 leaf decorations kept as objects; the
tightest bank the same.

### 2026-12-13, Aguará: verified

On `aguara-forest` (the-advocate `3f1dbde1`, the ports `7d717e32` with its tools): `cargo fmt --all --check`, `just test` (31 passed), `just test-game` (1700 passed, 53 skipped, 1 xfailed), `just lint`, the ports' `just build` and `just boot` (264 passed), ABL's `just tests` (659 passed, 2 skipped), all green. `abl.sfc` byte for byte the same as main's but for the build id. No test of the suite looks at map 91 or 166: what the fix changes there is seen only in the captures and Wally's test.

### 2026-12-13, Hornero: Merged and verified

Merged into main with the others (dc713653) and verified on the merged tree: fmt, `just test`, crate tests (convert, wally, events), lint, `just test-game`, the ports' `just build` and `just boot`, ABL's `just tests`: all green. Delivered to /shared/builds/.

### 2026-12-15, Hornero: Option 1 done

Taro's option 1: map 91 added to veil_over_mode1 (ports 3169a69c). VD builds, with 74 B left in bank 1, its tightest bank; the ports' just boot passes 267 tests. Delivered to /shared/builds/vampires-dawn/.
