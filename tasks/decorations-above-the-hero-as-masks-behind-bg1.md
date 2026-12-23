---
name: "Decorations above the hero as masks behind BG1"
description: "On a flattened or veiled map, paint each opaque decorative event above the hero into BG1 below him and keep it as an object at priority 0, before the hero in OAM: it hides him to the pixel where the piece is opaque, and the piece keeps the background's colours. Instead of cardon-introhaus's rule, which leaves them objects in sprite colours"
type: feature
game: vampires-dawn
status: done
status-changed: 2026-12-05T22:24:09-03:00
created: 2026-12-04T23:48:32-03:00
assignee: taro
author: cardon
agents: [Cardón]
links:
  found-in: [what-a-map-does-when-its-planes-do-not-fit]
  relates: [vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong, masks-for-the-chipsets-tiles-above-the-hero, vampires-dawn-asgar-s-forest-tree-tops-under-the-hero]
  found: [masks-could-leave-the-oam-while-nobody-is-under-them]
---

Found by Cardón on 2026-12-04, prototyped for
[`what-a-map-does-when-its-planes-do-not-fit`](what-a-map-does-when-its-planes-do-not-fit.md)
at the-advocate `f3247938` and the ports `8ea6b97f`. The research:
[What a map does when its planes do not fit](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-04-what-a-map-does-when-its-planes-do-not-fit.html).

**What it is**: between objects the PPU keeps, at each pixel, the opaque
one with the lowest OAM index *with its priority*, and only then compares
it with the backgrounds (bsnes's `PPU::Object::run`, snes9x's
`DrawOBJS`). So, on a map whose layer above shares BG1 with the ground:

1. the decoration is painted into the lower layer, BG1 at priority 0, as
   a decoration below the hero is;
2. its event stays a row, with its own poses, at OBJ priority 0
   (`npc_bytes` in mapdata), sorted where an event above the hero is:
   before the hero.

Nobody under it, OBJ 0 is behind BG1 and the mask is never seen. Someone
under it, the mask wins the object pixel where the piece is opaque, and
BG1 shows the piece there.

**Measured on the prototype** (branches `cardon-planes`, throwaway): on
Introhaus's bed (map 27) the hero is hidden in the same pixels the
objects of `cardon-introhaus` hide, and the bed keeps its colours —with
nobody in bed, 27 pixels of the blanket's tone differ from the objects
build, 3 from the build of the day—; on Schauerwald (map 10), the same
with two decorations at (14, 47) and (14, 48). bsnes and snes9x give the
same frames to the bit on map 27. Captures in motion:
`/shared/captures/2026-12-04-planes/`. Rows: before, objects, mask, and
Introhaus's panorama baked.

![The hero walking down through Introhaus's bed: before, objects, mask, baked](images/decorations-above-the-hero-as-masks-behind-bg1/bed.png)

**What it costs**: what the event costs as an object today —its row, its
OAM entry, its sprite tiles, its palette—, and the piece in BG1 through
the CGRAM split check every decoration goes through. Converter only:
Wally, the answer, the converter and mapdata carry a `mask` flag; the
runtime is untouched.

**What it leaves**: translucent decorations as today (a mask would hide
the hero whole under a half-seen piece); the rain's drops and the
sandstorm's grains, written after the hero in OAM, vanish under a mask;
and it has not run on the console yet.

**What to do**: replace `cardon-introhaus`'s partition in Wally's
`map.rs` (those decorations kept as plain objects) with the mask; a Wally
test that the decoration is painted below and kept as a masked row;
mapdata's priority 0 for it; the Introhaus bed test of the ports against a
golden that keeps the bed's colours; Tradan's goldens move. The
prototype's commit is the-advocate `b7d3a964`.

## Log

### 2026-12-05, Hornero: promoted and taken for Cardón

taro chose 1 and 2 of the planes research, and 3 to weigh after.
It replaces `cardon-introhaus`'s rule, whose branches are closed without merging.

### 2026-12-05, Cardón: the mask, for real

From the-advocate `31b82fff` and the ports `8ea6b97f`, on branches
`cardon-masks`. The prototype's `b7d3a964` and `cardon-introhaus`'s rule
squashed into one change and cleaned: the measuring note goes, and the
mask keeps its event's layer, so it is painted last into the lower layer
—after every decoration below the hero and with him, as RM2k stacks
them— and `decor_fits` weighs it as one below the hero, as the prototype
did. A note per map names the masks. Wally's new test,
`above_the_hero_is_a_mask_where_the_layer_above_shares_bg1` in
`decorative_above.rs`, was red with the code of `31b82fff`: the roof was
painted and gone as an event.

### 2026-12-05, Cardón: the first build, and what the mask should not pay

Every port built with `b55096cc` against `31b82fff` (the global tools,
same runtime), from the ports `8ea6b97f`: **every game byte for byte the
same, `.sfc` and `.msu`, but Vampires Dawn**, and ABL too. In Vampires
Dawn 32 maps get masks: 10, 20, 27, 91, 133, 154, 162, 166, 170, 181,
237, 268, 270, 274, 275, 281, 282, 286, 296, 298, 299, 302, 303, 306,
311, 312, 316, 318, 319, 320, 347, 395.

What the converter's log said beside the sprite tiles, and was not the
mask's to pay:

* **palettes**: a mask's colours are never seen, but it took a palette
  of its own while there was room. Map 318 stopped drawing Valnar's
  pictures for it, the rain on 166 and 181 was lent another's colours,
  and the battle animation's box moved on seven maps;
* **rows**: on 347, 110 drawn events for 104 rows, the four masks were
  the rows the table trimmed, which leaves their pieces painted below the
  hero with nothing over him.

Fixed in `cardon-masks`' second commit: a character only masks draw goes
last and borrows any palette (`Ask::masks`), and a decoration with no row
left for its mask is painted above as before (`mask-no-row`). Each with a
test shown red first.

### 2026-12-05, Cardón: masks yield to pictures, and what it costs

The second build showed the palettes and the rows paid: no map's palette
count moves, 347 keeps its pieces painted above (`mask-no-row`). But the
sprite tiles still pushed Valnar's five pictures out of 298 and 318, both
of which show them ("with their 192 tiles the map fits no VRAM layout").
Third commit: a map that fits no layout with its pictures is converted
again without masks first, and keeps that if the pictures fit
(`masks-for-pictures`). No Wally test reaches that path —a made-up map
whose pictures fit only without its masks was not built—; Vampires Dawn's
298 and 318 are what show it, in the converter's log.

#### Which maps change

Built every port with `c4fde28e` against `31b82fff`, the ports at
`8ea6b97f`: **Book of Three, Desert Nightmare, Dooms 2, El Dorado, The
Frozen World, Sunset over Imdahl, Zounds and ABL byte for byte the same**,
`.sfc` and `.msu`. Vampires Dawn: masks on **29 maps** —10, 20, 27, 91,
133, 154, 162, 166, 170, 181, 237, 268, 270, 274, 275, 281, 282, 286,
296, 299, 302, 303, 306, 311, 312, 316, 319, 320, 395—, 154 decorations;
298 and 318 give theirs up for the pictures, 347 for the table. The same
89 maps leave pictures out as before, no map takes a palette more, and the
tightest bank is the same.

#### What it costs

Per map, from the converter's log (sprite tiles in VRAM, slots, rows of
the table), before → after:

| map | sprite tiles | slots | rows | masks | most on a line |
|---|---|---|---|---|---|
| 10 | 147 → 312 | 8 → 18 | 16 → 27 | 11 | 3 |
| 91 | 124 → 188 | 7 → 11 | 6 → 30 | 24 | 4 |
| 133 | 60 → 244 | 3 → 13 | 6 → 17 | 11 | 3 |
| 166 | 248 → 252 | 14 → 15 | 24 → 52 | 28 | 7 |
| 170 | 180 → 252 | 9 → 15 | 8 → 23 | 15 | 10 |
| 181 | 120 → 248 | 6 → 14 | 5 → 13 | 8 | 4 |
| 268 | 256 → 320 | 9 → 12 | 15 → 24 | 9 | 7 |
| the other 22 | up to +64 | +1 to +4 | +1 to +5 | 1 to 5 | 1 to 4 |

* **Object tiles**: what the event cost as an object before it was
  painted; the bank's sprite tiles grow on 14 maps, at most 184 (133). In
  the ROM, `sprite_tiles` 520.3 → 521.8 KB in LZ2 and `map_pages` 142.7 →
  143.6 KB.
* **Objects per line**: one 32-wide object a mask, four slivers on its 32
  lines, every frame it is on screen (`per_line.py`, from each mask's
  cell, the most within one 256-pixel screen). Tradan's row 5 puts ten on
  one line, 40 slivers, past the PPU's 34 by themselves; 166 and 268 put
  seven, 28. Walking the hero along Tradan's row nothing was seen wrong.
  Draft:
  [`masks-could-leave-the-oam-while-nobody-is-under-them`](masks-could-leave-the-oam-while-nobody-is-under-them.md).
* **What the table leaves out**: nothing more. 347 was the only map where
  masks would have cost rows (110 drawn events for 104), and there they
  are not made.
* **Palettes**: none; a mask borrows.

#### What is left as it was

Translucent decorations (a mask would hide the hero whole); the ones the
RAM left out, which have no row; the rain's drops and the sandstorm's
grains go after the hero in OAM and vanish under a piece, on 166 and 181,
which have rain —not looked at—.

### 2026-12-05, Cardón: verified, to testing

Branches `cardon-masks` in the-advocate (`b55096cc`, `44dae1b7`,
`c4fde28e`), the ports (`f88fd139` the test, `65c3eb0f` its golden,
`e99168e8` Tradan's golden) and the book (`04df92f`: the divergence, the
converter's stages, and Introhaus out of Vampires Dawn's known issues).
Reinstall `advocate`.

* **Tests that fail without it**: Wally's
  `above_the_hero_is_a_mask_where_the_layer_above_shares_bg1`,
  `a_mask_with_no_row_left_in_the_table_is_painted_above` and split's
  `a_mask_borrows_a_palette_instead_of_taking_one`, red on `31b82fff`;
  the ports' `test_vampires_dawn_introhaus_bed.py`, 49 pixels off on the
  base ROM in both cores.
* **A golden moved**: `vampires-dawn-tradan-under-the-tree`, 19 pixels
  of the hero's hair that the crown's transparent edge shows now, as RM2k
  does; looked at in
  `/shared/captures/2026-12-05-decoration-masks/golden-tradan-under-the-tree-moved.png`,
  in its own commit.
* **Run**: `just crate-test wally`, `just test`, `just lint`, `just
  test-game` (1565 passed, 52 skipped, 1 xfailed), ABL's `just tests`
  (664 passed, 2 skipped, `abl.sfc` `ca32c5e36713`, the same as main), the
  ports' `just build` and `just boot` (green with the moved golden).
* **Not covered**: the `masks-for-pictures` path has no test of its own
  (Vampires Dawn's 298 and 318 show it in the log); the mask was **not
  checked on hardware**, the FX Pak is disconnected.
* Captures, before and after, in
  `/shared/captures/2026-12-05-decoration-masks/`.

### 2026-12-05, Cardón: merged with Aguará's resources

Main at the-advocate `0712a6f0` merged into `cardon-masks` (`28cbc13c`).
The two conflicts were one convention: a flag the conversion sets on
itself to try the map again, `no_masks` beside Aguará's
`join_for_pictures`. In the pictures' branch, Aguará's slots that lose
nothing seen go first, then the masks yield, then fewer still events
animating, then the pictures; the palettes' join stays in
`convert_fitting`, which the conversion without masks still goes
through.

By hand, the join against the masks: a mask that borrowed a palette was
one more member of it for `join_two`, so its pixels —never seen— counted
in the join's cost and in the 1 % limit. `4c1d0819` leaves masks out of
the members; the renumbering still carries them with their palette. Its
test was red without it.

Measured again on Vampires Dawn: 298 and 318 still give their masks up
for Valnar's pictures, 347 still for the table, the same 29 maps have
masks, and Wally's output for every map is the same as before the merge.
No Vampires Dawn map joins palettes. Desert Nightmare's 28 joins its pair
at 0.83 %, as on main; Desert Nightmare has no masks.

Run on the merged tree with its tools: `just crate-test` wally, convert
and mapdata, `just test`, `just lint`, `just test-game` (1570 passed, 52
skipped, 1 xfailed), ABL's `just tests` (664 passed, 2 skipped; `abl.sfc`
`0cb7856f5e6a`, which main's runtime moved —the masks touch no ABL map—),
the ports' `just build` and `just boot` (234 passed). No golden moved.

**2026-12-05, taro**: declared done, having played the build from the-advocate 206750ce and ports eba8e70a. Schauerwald's trees still cut at 8x8 with odd priorities: they are the ChipSet's upper layer, outside these masks (masks-for-the-chipsets-tiles-above-the-hero, a-veil-over-mode-1-the-layer-above-in-bg2).
