---
name: "Translucent events that move are baked opaque"
description: "A translucent event is blended into its graphic against the floor where it starts, so one that walks carries that floor with it; taro: measure, then color math on the maps that need it"
type: feature
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T01:45:15-03:00
assignee: taro
author: hornero
agents: [Aguará]
links:
  found: [the-way-translucent-events-over-the-panorama-are-baked-against-black, the-maps-the-colour-math-mixes-pay-in-their-opaque-palettes]
---

Vampires Dawn's map 6, "Klennar", event 121 at (18, 24): page 1 is
translucent (`Extra2`, index 2) and walks toward the hero —the converter
says "1 event(s) stay objects, it walks on its own: 121"—. The book's
`divergences/translucent-events-end-up-opaque.md` bakes the blend at
conversion time, exact for a still event, and says under "When it stops
being enough": "A translucent event that walks, or one standing over
something that moves. … the way out is color math."

taro asked whether color math can be used, and, to Hornero's answer
(color math only on maps with a translucent event that moves; baked
everywhere else; measure first):

> Dale! Y lanzala apenas se pueda. La medición se debería poder lanzar ya mismo, no?

The console's colour math reaches only sprite palettes 4–7, blends at 50 %
(RM2k's "Trans" is 160/255), shows only the background through (not the
hero or another event behind), and the runtime already uses colour math
for the veil, panoramas, pictures, battle fades, terrain steps and the
game over; the battle animation's box takes a sprite palette that may be
in 4–7.

**Step 1, the measurement** (launched first, on its own):

- Across the ten ports: every translucent page that moves —a route, a
  move type other than stationary, a `MoveEvent` on it, a `FlashSprite`,
  anything that makes the baked blend wrong— or stands over something that
  moves (an animated tile, a panorama, another event); per map, how many.
- On each such map: how many sprite palettes its characters take, whether
  the opaque ones fit in 0–3 and the translucent ones in 4–7, and which
  other colour-math use the map has (veil, panorama mode, pictures,
  shades, the battle animation's box) that would collide.
- The answer as a table in this task's log, and what each collision
  costs. Hornero decides step 2 from it, or asks taro what is theirs.

**Step 2** (after it): colour math for those maps.

## Comments

### 2026-12-13, Hornero: a question for taro

Aguará's measurement (in the log): 20 maps in five games have a translucent event that moves. Colour math on a sprite reaches only palettes 4–7, so on those maps the translucent ones go there and every other character in 0–3. On 5 maps that fits with nothing lost (ABL 305, Dooms2 12, VD 37, 114, 242): those go ahead without asking. On 13 it fits only by merging one to three pairs of character palettes, which moves colours of characters that are not translucent (ABL 117; El Dorado 2, 4, 5, 11; Sunset 13; VD 6 —Klennar's ghost—, 95, 127, 182, 222, 224, 239). On VD 62 and 456 the "cloudsky" veil already holds the colour math.

What to do on the 13 and on the two with the veil:

1. **Merge where it fits**: colour math on the 13 too, the palettes merged as the converter does today when it runs short, and its log saying each merge and the pixels it moved; the veil maps keep the veil and the event stays baked. Recommended: the ghost moves right, and what is lost is said map by map, for you to look at.
2. **Only where nothing is lost**: the 5 maps; the 13 stay baked as today, until a map asks for it.
3. **Map by map**: the converter takes it only on maps the port names in its `advocate.toml`, and you choose them after seeing the merges.

### 2026-12-13, taro: an answer: (1)

> (1)

### 2026-12-13, Hornero: answer to taro

Option 1, then: colour math on the 20 maps, the 13 merging palettes with the converter's log saying each merge; VD 62 and 456 keep their veil and the event stays baked. Step 2 still waits for Calandria's palette change to merge.

## Log

### 2026-12-13, Hornero: opened and taken for Aguará

Taken for Aguará, step 1 (the measurement) only; from the-advocate a6656ba8, ports d02e28a2.

### 2026-12-13, Aguará: step 1, the measurement: 20 maps, 5 fit as they are

Measured on the-advocate `a6656ba8` and the ports `d02e28a2`, read only:
each port's `data/`, the `build/release/converter.log` of the 2026-12-12
builds, and the Wally answers those builds left in the conversion cache
(`map.json`: which palette each graphic got). The throwaway scripts are in
`~/scratch/aguara/translucent/scripts/`. Nothing was built.

#### What was looked for

Across the ten ports, 1,991 translucent pages on 202 maps. A page counts
when its baked blend goes wrong: it walks (`move_type`, a route of its own
with steps or jumps), a `MoveEvent` steps it, `ChangeEventLocation` or
`TradeEventLocations` moves it to another cell, or what is behind it
moves —an animated tile under its cell or the one above it, or a
panorama that moves against the map—. Left out, with why:

* **A moving event behind or under it** (about 100 pages, most of them
  Vampires Dawn's map 95 water and Sunset's above-the-hero ones): colour
  math mixes an object with the background layers only, never with
  another object, so the hero or an event behind is hidden by the
  translucent one just as it is baked. Colour math does not help there.
* **`FlashSprite` alone** (Dooms 2, map 12 event 7, map 20 event 3): the
  flash goes over the baked colours, still drawn in place.
* **Only a route's 40/41** (Vampires Dawn's lights on 4, 27 and 142;
  Sunset's portal on 15): it does not move them; it is
  [A route's transparency is all or nothing](https://github.com/lautarodragan/the-advocate-docs/blob/main/src/divergences/a-routes-transparency-is-all-or-nothing.md).
* **The Way's common events 21, 29, 37–47 and 74**, which move "event 3"
  and "event 23" of whatever map: they are called on maps 12, 16, 25, 38
  and 46, where those events are not translucent.
* **Panoramas that stand still against the map**: Sunset's and Desert
  Nightmare's painted ones, The Way's eleven of the map's own size. There
  the bake would be exact; on The Way it is against black instead, a
  separate bug, draft
  [`the-way-translucent-events-over-the-panorama-are-baked-against-black`](the-way-translucent-events-over-the-panorama-are-baked-against-black.md).
* A page whose other page is the one moved is counted: which page is up
  when the `MoveEvent` runs was not followed.

#### The table

Per map: the pages that need colour math; how many sprite palettes the
map uses (of 8, or 7 with the battle animation's box); the palettes of
the pages that need it (**M**) and how many palettes hold something else
—the hero, opaque characters, still baked ones, actors, route graphics—
without an M graphic (**R**, which has to fit 0–3); the extras; and the
other colour math the map has.

| map | pages that need it, why | palettes | M | R | extras | other colour math |
|---|---|---|---|---|---|---|
| ABL 117 | 23 `emily`, a `MoveEvent` steps it | 7 | 5 | 5 | rain lent 6 | none |
| ABL 305 | 1 `Future1` (below), 2 `BLAgents`, `MoveEvent` | 5 | 1, 2 | 2 | rain lent 4 | none |
| Dooms 2, 12 | 3 `dying`/`chara6gold`, `MoveEvent` (and flashes) | 7 | 1 | 4 | box 7 | none |
| El Dorado 2 | 3 `Tiere`, `MoveEvent` and `ChangeEventLocation`, over water; 24, `ChangeEventLocation` | 7 | 1, 2 | 5 | box 7, timer lent 1 | pictures not drawn |
| El Dorado 4 | 38 `Tiere`, `ChangeEventLocation` | 8 | 4 | 7 | timer lent 7; no box: no room | pictures not drawn |
| El Dorado 5 | 10, 11, 22, 23 `Tiere` 5, own route on page 2, over animated water (2000, 2400), 40/41 | 7 | 4, 6 | 5 | box 7, timer lent 5 | pictures not drawn |
| El Dorado 11 | 27 `Gold`, `ChangeEventLocation` (pages 2–4) | 7 | 5 | 6 | box 7 | pictures not drawn |
| Sunset 13 | 20, 22 `ImdahlCharacters1` 5, own route | 7 | 6 | 6 | box 7, rain lent 1 | panorama painted; the WinterMist veil already left out |
| VD 6 and 239 | 121 `Extra2` 2, walks toward the hero (taro's report); 36 `Extra2`, `MoveEvent` | 7 | 4, 5 / 3, 5 | 5 | box 7, rain lent | pictures not drawn |
| VD 62 and 456 | 2 `Extra2` (page 2 of 5), `MoveEvent` | 4 / 5 (from the log) | no answer cached | – | box 4 / 5 | **veil** "cloudsky" in BG2 at half |
| VD 95 | fish 233–235 `fishes2`, random walk; 242, 248, `MoveEvent` | 8 | 2–6 | 3 | rain lent 7; no box: no room | none (the decorative water is dithered) |
| VD 114 | 2, 21 `modified2`, `MoveEvent` | 5 | 1 | 3 | rain lent 4 | none |
| VD 182 | 97 `Extra2`, `MoveEvent` | 7 | 3 | 5 | box 7 | pictures not drawn |
| VD 242 | 6 `Asgarposen` (page 2), `MoveEvent` and flash, over a panorama that moves (mode 3, 640x480 on 1600x1600) | 6 | 3 | 4 | box 6, rain lent 5 | panorama in mode 3 |
| VD 37 | 5, 6 `Torch`, still, over animated tile 3046 | 7 | 4 | 6 (4 if its other still torches go to 4–7 too) | rain lent 5 | none |
| VD 127, 222, 224 | 12 `Torch`, still, over animated tile 3146 | 8 / 7 / 7 | 7 / 6 / 6 | 7 / 6 / 6 | box 7 on 222, 224 | none |

R counts what is in those palettes today, packed together with the M
graphics where they share one; unbaked, an M graphic is one graphic per
CharSet instead of one per cell, so M can only shrink. 20 maps in five
games; Book of Three, Desert Nightmare, Frozen World and Zounds have none,
and The Way none once its common events are read.

**ABL has them**, against what the divergence says ("In this game there
are none"): on 305 a `MoveEvent` steps both translucent events, and on 117
Emily's.

#### Which fit as they are

* **Fit with nothing lost (5)**: ABL 305, Dooms 2 12, VD 114, VD 242, and
  VD 37 if all its torches go to 4–7 (R is then 0–3). VD 62 and 456 fit
  by their count (no answer cached to split it), but have the veil,
  below.
* **R is 5 (7 maps)**: ABL 117, El Dorado 2 and 5, VD 6, 239, 182, and
  VD 95 (R 3, but five palettes mix M with the rest; it needs repacking,
  likely fits). One pair of palettes joined.
* **R is 6 or 7 (6 maps)**: El Dorado 4 and 11, Sunset 13, VD 127, 222,
  224. Two or three pairs joined.

#### The collisions, and what each costs

The colour math sprites need is **already in the runtime**: a translucent
picture (`pic_blend` in `picture.s`) and the hero's feet in a bush
(`bush_blend` in `terrain_steps.s`) both set `CGWSEL=$02`, `CGADSUB=$50`
(add, halved, on the objects) and `TS=$03` (the map's two layers), on
every vblank of the map. A translucent event wants exactly that, so it is
one more reason to set it, in the same place: no new register mode.

* **Every object in palettes 4–7 is mixed while it is on.** That is the
  palette split itself, the table above. Costs colours on the 13 maps where
  R is over 4: the converter's existing join —"the pair of theirs that
  loses least becomes one"— on the opaque side, logged with what it lost.
* **The battle animation's box**: its palette is the next free one,
  usually 7 or 6, in 4–7, so an animation on those maps would show at
  half. Cheapest: no colour math while an animation plays (a check in
  the same vblank routine); or the box in 0–3, one more opaque palette. On
  13 of the 20 maps.
* **The veil** (`veil.s`) takes the colour math with its own `TM`/`TS`/
  `CGADSUB`, and `pic_blend` yields to it already. VD 62 and 456: there
  the event can only stay baked, or the veil goes. Two maps, both the same
  scene.
* **Pictures and the bush**: same mode, they mix together. They compete
  for 4–7: the pictures take palettes from the top, and `bush_slot` looks
  for a free one in 4–7 past the timer, the rain and the gold window. Where
  these maps have pictures, they are not drawn today anyway.
* **The BG3 shades** (`SHADE_MATH`, add halved on BG1, BG2 and the
  backdrop with BG3 on the subscreen): a different mode, but none of the
  20 maps has shades.
* **Panoramas**: in mode 3 the panorama is BG2 (`pano.s`), which
  `TS=$03` puts on the subscreen, so VD 242's moving panorama shows through the
  event right —better than any bake—. `pano_mode3` turns the math off for
  screens over the map and the next vblank puts it back.
* **The battle fade and the game over** turn it off and reset it: they
  are screens of their own.
* **What colour math cannot do, here as baked**: the hero or an event
  behind does not show through; and it is 50 %, where RM2k is 160/255:
  the moving event is a little fainter than RM2k's, the still ones stay
  exact baked.

#### Recommendation for step 2

Colour math only for the pages that need it, decided by the converter
per map; every other translucent page stays baked —exact, and costs no
palette in 4–7—:

1. The converter marks the pages of the table and leaves them unbaked, in
   palettes 4–7, the rest in 0–3; the map gets a flag the runtime reads in
   `pic_blend`'s fallback, beside `bush_blend`, to set the same three
   registers while one of them is drawn. No colour math while a battle
   animation plays.
2. **First the five maps that fit with nothing lost** (ABL 305, Dooms 2 12,
   VD 114, VD 242, and VD 37 with all its torches), plus VD 6/239 if
   taro's ghost is the point: that one needs one join.
3. **Ask taro** about the 13 where the opaque side needs one to three
   joins —the converter's log says the colours and pixels each one costs;
   step 2 can print them before deciding— and about VD 62/456, where the
   veil wins.
4. Correct the divergence and the optimization page in the book in the
   same change: ABL has moving translucent events, and colour math is
   back for those.

### 2026-12-13, Hornero: queued for step 2

Step 2 waits for Calandria's a-picture-cannot-share-a-palette-with-the-map-s-characters to merge: both change how sprite palettes are dealt. The 5 maps without loss go ahead then; the 13 wait for taro's answer.

### 2026-12-13, Hornero: step 2 taken for Aguará

Step 2 taken for Aguará, from the-advocate 335b2e3b, ports 7fc0d76d, docs 16a8b3e (Calandria's palette change merged, its chain running).

### 2026-12-13, Aguará: step 2: colour math on the 18 maps, to testing

Branch `aguara-colourmath` in the-advocate (b397adac), the ports
(cd7ebf00) and the book (2d484bb), from 335b2e3b / 7fc0d76d / 16a8b3e;
`main` has not moved in any of the three since. Not pushed.

#### What was done

* **Converter** (`colour_math` in rm2k-snes-convert). The translucent
  events whose bake goes wrong get `~mixed` instead of being baked. Those
  are: one that walks (its own move type or its route); one a page of the
  map steps (`MoveEvent` with steps, `SetEventLocation`,
  `SwapEventLocations`); one over an animated lower tile, in its cell or
  the one above. A still event whose every translucent page draws what a
  mixed one draws goes with it too. A map with a veil and no panorama of
  its own keeps everything baked: VD 62 and 456.
* **Wally**. The mixed graphics take palettes no opaque character
  shares, in 4 to 7. The opaque ones go in 0 to 3, joining the pair that
  loses least until both sides fit (`fit_mixed`, `deal_mixed` in
  `sprites/split.rs`). Each join is a log line, "two sprite palettes share
  one to leave 4 to 7", with its colours and pixels. A map where they
  don't fit is drawn opaque, with a WARNING; none of the 18 hit it. The
  timer, the rain and the sand stay in 0 to 3, lent one if none has room.
* **Runtime**. `mixed_table`, one byte per map, emitted only for a game
  that mixes. Its byte goes to `MIXED_MAP` when the map loads
  (`mixed_enter`, through `picc_clear`). `bush_blend` reads it in the
  vblank and turns on CGWSEL=$02, CGADSUB=$50, TS=$03 when there is no
  bush, no battle animation and no picture up.
* **Test game**: map 89, "Ghost walk", and `test_ghost_walk.py`. It is red
  with main's tools (the ghost carries the grass) and green with these,
  on both cores.
* **The book**: "Translucent events end up opaque" lists what this leaves
  out against RM2k. It also corrects the old claim that ABL has none: 117
  and 305 are among them. Also updated: cgram.md and the optimization's
  page.

All 18 maps of the plan mix, and nothing else does: ABL 117, 305; Dooms 2
12; El Dorado 2, 4, 5, 11; Sunset 13; VD 6, 37, 95, 114, 127, 182, 222,
224, 239, 242. `advocate compare` against 335b2e3b: Book of Three, Desert
Nightmare, Frozen World, The Way and Zounds are equal byte for byte. ABL,
Dooms 2, El Dorado, Sunset and VD differ. The only maps whose log changed
are the mixed ones, plus pose-bank notes on neighbours. VD still links
with 0 free data banks.

#### What was run

`cargo fmt --check`, clippy on the workspace, and the tests of wally,
convert and mapdata. `just test`: 31 passed. `just lint`: green.
`just test-game`: 1700 passed, 53 skipped, 1 xfailed. The ports' `just
build` and `just boot`: 264 passed. ABL's `just tests`: 659 passed, 2
skipped. `abl.sfc`:
`c1562266b0c45fbaad722bd2046a5eac34bb3d22493f0e5748453e50d16e8e03`.

#### Three things the suites caught

* **The arrow of test_screen_letters.py**. The table's lookup in the
  vblank cost some forty cycles on every map of the test game. On a map
  that mixes nothing, that kept a message's arrow out of the vblank for
  fourteen frames. The lookup now happens once, when the map loads; the
  vblank reads one byte.
* **El Dorado's boot**. Map 2 mixes as you arrive, and snes9x's RGB565
  keeps a half step of green that bsnes drops, so the boot test's
  comparison of the two cores went red. The ports' `identical()` now lets
  exactly that through, and only where the map mixes.
* **`klennar-blood-at-the-bend`**: a new golden, in its own commit. The
  rain is lent another palette (grey now) and the palettes are dealt
  again.

#### For taro

Captures in `/shared/captures/2026-12-13-translucent-colour-math/`:
Klennar's ghost walking, and Dooms 2's map 12 with one join.

What these maps pay is in the draft
[`the-maps-the-colour-math-mixes-pay-in-their-opaque-palettes`](the-maps-the-colour-math-mixes-pay-in-their-opaque-palettes.md),
with a question for taro. It covers the joins, up to 43% on Sunset 13;
ABL 117's rain lent a brownish palette; El Dorado 4's cache going from
27 to 23 slots; and VD 37's lights, which still cost two joins.

#### What no suite covers

* No test mixes on a ports map: they check that the games boot and that
  Klennar's golden (with no ghost) holds.
* Nothing turns the math off while a picture or a battle animation is up
  on a map that mixes.
* Nothing loads a save on a map that mixes (`mixed_enter` runs on every
  `pic_clear`, which every load goes through, but nothing runs that
  path).
* Map 89 is the only map where a mixed event walks under test.

### 2026-12-13, hornero: Merged, verified and pushed

Merged and pushed: the-advocate eabf6343, ports 7d717e32, docs 9ce61c4. The merged tree's first chain was red in just test: test_no_game_names refused People3 in the test game's Map0089, which had no exception as maps 49, 69, 73, 74 and 86 have; added in eabf6343. Rerun green: fmt, just test (31), crate tests for screens, mapdata, convert and wally, lint, the test game on both cores (1700 passed), the ports' build and boot (264), ABL's suite (659). Not covered, as Aguará said: colour math switched off under a picture or a battle animation, loading a save on a mixing map, a mixed event on a port's map.
