---
name: "A title the VRAM cannot hold is not drawn"
description: "Vampires Dawn's place titles on maps whose sprite bank has no room for them —Tranak, Klennar, Shannar, the earth shrine, the ice forest, and the ending's pictures— are left out, band or not"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-10T23:02:39-03:00
created: 2026-12-08T18:24:45-03:00
assignee: taro
agents: [calandria, Calandria]
author: calandria
links:
  found-in: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
  found: [vampires-dawn-the-ending-s-pictures-are-not-drawn, tranak-shannar-and-the-ice-forest-titles-are-still-not-shown, a-band-s-inked-cell-hides-the-layer-above-under-it, vampires-dawn-klennar-s-title-shows-for-38-frames]
---

Seen by Calandria on 2026-12-08, on the-advocate's `calandria-band`: the
converter routes these titles to a band of BG2 and still warns "aren't
drawn here: with their N tiles the map fits no VRAM layout" —maps 6
(`klennar`), 126 (`Tranak`), 150 (`shannar`), 239 (`klennar`), 249 (the
ending, `ende41` to `ende47`, 852 tiles), 321 (`erdeschrein`) and 399
(`eiswald`)—. Before the band they were left out the same way.

Why: the band takes its cells from the map's sprite bank, where the
objects' tiles were, so it needs the same room there. It costs fewer
tiles than 32x32 blocks, not few enough for these.

What would rescue them: the band's tiles in BG2's own bank, the layer
above's, while it shows —loaded and taken back, as the measure of the
band's task first planned—, which every one of these maps would have to
be measured for. Not done: the first version kept the band inside what
the objects already had.

To see it: `build/release/converter.log` of Vampires Dawn, the "aren't
drawn" lines of those maps.

## Comments

### 2026-12-08, Hornero: a question for taro: ways to rescue them

taro asked on 2026-12-08 what options there are. What the converter log
says today (`build/release/converter.log`, the-advocate 3a0a62a5):

| map | left out | tiles |
|---|---|---|
| 6 | Valnar1-5, klennar | 233 |
| 126 | Valnar1-5, Tranak | 260 |
| 150 | shannar | 84 |
| 239 | klennar | 83 |
| 249 | ende41-ende47 | 852 |
| 321 | erdeschrein, totenk | 109 |
| 399 | eiswald, Valnar1-5, totenk | 225 |

On three maps the title falls with the `Valnar` pictures: a map's small
pictures go in all or none
([`a-map-s-small-pictures-go-in-all-or-none`](a-map-s-small-pictures-go-in-all-or-none.md)).
How short each map is, alone, is not measured yet.

- **(a) Not all or none.** Drop only what does not fit, the title last:
  on maps 6, 126 and 399 the title may fit without the `Valnar`
  pictures. This is that task's (a), for these maps.
- **(b) Borrow sprite slots while the title shows.** The sprite cache
  already decides who waits when it is full (the furthest from the
  hero). A title, a few seconds on arrival, takes slots like a
  character, and the furthest wait meanwhile. No VRAM is lost for good.
- **(c) Borrow other VRAM while it shows**: the battle animations' 64
  tiles when none plays, or the window's tiles when no message is up.
  Each is a case to give back, and the castle shows that a message can
  come with a title.
- **(d) Load it with the map, with the screen off**, into the layer
  above's bank, and take it back when it goes. That is the first plan in
  the band's task: each map must be measured for room.
- **(e) Fewer tiles**: merge near-identical cells, at the cost of a few
  pixels of the letters.
- **(f) The ending (map 249) is not a title**: seven pictures, 852 tiles,
  more like the big pictures (mode 1, the map hidden). It is a task of
  its own.
- **(g) The name in the font**, inside the band: costs no VRAM, but
  loses the art. A last resort.

Recommendation: measure first how short each map is alone; then (a) and
(b), which reuse rules that exist already; (f) as its own task; and (e)
only for what is still a few tiles short.

### 2026-12-08, Hornero: taro's answer: (a) and (b)

taro, on 2026-12-08:

> Me agrada. Coincido con a+b. (e) opcional. (g) podría ser con una
> fuente custom, similar a la original, pero diseñada para las
> limitaciones. La del ShowMessage no funcionaría — en ese caso, prefiero
> usar el sistema de ventanas custom y mostrar una ventana como la de
> ShowMessage pero más chiquita, tal vez en el borde superior de la
> pantalla, con un margen superior de 8 o 16px.

So: first measure how short each map is with its title alone; then (a),
dropping only what does not fit and the title last, and (b), the title
taking sprite slots while it shows. (e) is optional, for a map a few
tiles short. (g), if a title still does not fit: not the message's font,
but a custom font like the original's, designed for the limits, in a
small window of the custom window system, like ShowMessage's, at the top
of the screen with a margin of 8 or 16 pixels. (f), the ending's
pictures on map 249, goes to its own task.

## Log

### 2026-12-08, Hornero: to todo: (a) and (b)

taro chose (a) and (b) on 2026-12-08, (e) optional and (g) as a small custom window as the fallback. To todo; no agent until asked.

### 2026-12-08, Hornero: queued

taro, 2026-12-08: queue the measure. It waits for Cardón's light palettes, merged and in its verification chain: it touches the same sprite bank, so the agent starts from that merge once green.

### 2026-12-08, Hornero: taken for Calandria

Taken for Calandria from the-advocate cd5eadd0, the ports e2d370b0, the docs 4745c2a (Cardón's light palettes merged and verified).

### 2026-12-08, Calandria: the measure, before code

Measured on Vampires Dawn with the-advocate `cd5eadd0` plus a scratch
instrumentation (not committed): Wally printing, for each map's picture
branch, the bank as plain and as a cache with and without the pictures,
and the converter asking Wally again for each map with only the title,
the title plus each other picture, and the others without the title.
"Slots" are the cache's 32x32 blocks, 16 tiles each.

| map | title, tiles | the bank without pictures | with the title alone | with the title plus |
|---|---|---|---|---|
| 6 `klennar` | 83 | cache of 17, 12 on screen at most; 384 of 384, the battle box at 320 | a cache of 9 for 12: refused, people would wait | any `Valnar`: 121, out; the five `Valnar` alone, out too |
| 126 `Tranak` | 110 | plain, 17 slots, 384 of 384, the box at 320 | **fits**: a cache of 9 for 4 | one `Valnar`: 148, fits (cache of 5 for 4); all five: 260, out |
| 150 `shannar` | 84 | cache of 13 for 14 (already one waits), 252 of 256, no battle box | a cache of 5 for 14: refused | — |
| 239 `klennar` | 83 | cache of 17 for 13, 384 of 384, the box at 320 | a cache of 9 for 13: refused | — |
| 321 `erdeschrein` | 93 | plain, 128 tiles; its background is 401 tiles, fused to 383 | 256 tiles: fits the "+above" layout's 384 **once the background is fused** | `totenk`: 109, the same |
| 399 `eiswald` | 59 | cache of 9 for 8, 256 of 256, the box at 192 | a cache of 5 for 8: refused | `totenk`: 75, out; any `Valnar`: 97, out |

What decides each one:

* **126: (a) alone rescues it.** The five `Valnar` pictures are shown
  together by one command list (the gate guards' scene: five pictures
  stacked at 20 to 100), so they go or stay as a group: without them the
  title fits, with nobody waiting.
* **321: neither (a) nor (b), but the order of Wally's steps.** It drops
  the pictures before it fuses the background, and the conversion
  without them fuses the same 17 tiles anyway: fused first, the title and
  `totenk` fit with room to spare. The fusion is "the very last" step
  because it changes what is seen; here it is spent either way.
* **6, 150, 239 and 399 need (b).** Each title alone takes 4 to 8 of the
  cache's slots for good, and the cache would then have fewer slots than
  people on screen. Borrowed only while the title shows —6 slots for
  `klennar` and `shannar`, 4 for `eiswald`, packed by 16 tiles— the cache
  keeps them the rest of the time.
* **The `Valnar` pictures on 6 and 399 stay out** whatever is done: they
  do not fit even without the title, and they are not a title (they
  would need the general rounds of
  [`a-map-s-small-pictures-go-in-all-or-none`](a-map-s-small-pictures-go-in-all-or-none.md),
  after its windows).

### 2026-12-09, Calandria: done: two titles rescued, three still out

On the-advocate's `calandria-titles` (from cd5eadd0, main not moved since)
and the book's `calandria-titles` (from 4745c2a). The ports did not change.

the-advocate, in order:

- `b914dbaa`: a band's palette goes past every palette the map's cells
  use, not only past its colours counted, and never 0 or 1 on a map with
  shades. Found here, a birth defect of bands: Adeleine's palettes repeat
  colours, so the count fell short. The first lend drew the ice forest's
  trunks red, and clobbered palette 6 off screen in Shannar.
- `97965c2a`, **(a)**: Wally tries the titles alone before none, and the
  pictures beside a fusion the map does anyway. Neither takes a band past
  BG2's reach (`bands_reached`).
- `4cfc1446`, **(b)**: a title the bank cannot hold borrows the cache's
  slots while it shows (`pictures::lend`, `cache_lend` and `lend_*` in
  band.s). Test game: the pageant, map 74, `test_pageant.py`. Seen red
  with the tools from before the change (the banner "aren't drawn here",
  no band), green after.
- `495fbbec`: the pageant's golden.

The six maps, in VD's `converter.log` and on screen:

| map | title | how |
|---|---|---|
| 6 | klennar | lent 6 of 17 slots; the `Valnar` pictures stay out |
| 239 | klennar | lent 6 of 17 slots |
| 321 | erdeschrein | fits beside the fusion its background does anyway, with `totenk` |
| 126 | Tranak | out: fits alone only at tile 192 in "+above", past BG2's 256; no cache to lend |
| 150 | shannar | out: lend fits, but its cells use palettes 2–6 and shades take 0–1 |
| 399 | eiswald | out: the same as 150 |

The three still out, with options and a question for taro:
[`tranak-shannar-and-the-ice-forest-titles-are-still-not-shown`](tranak-shannar-and-the-ice-forest-titles-are-still-not-shown.md).
Seen while capturing:
[`a-band-s-inked-cell-hides-the-layer-above-under-it`](a-band-s-inked-cell-hides-the-layer-above-under-it.md),
a black strip of roof under Klennar's "NAR". (g) was not built: it is an
option in the new draft. (e) was not needed for any of the six.

Captures on both cores, equal at 15 bits:
`/shared/captures/2026-12-09-vampires-dawn-titles/`.

Run, with the branch's tools in `.local-tools`:

- `just lint`;
- `cargo test` of convert, wally and mapdata;
- `just test`;
- `just test-game`: 1620 passed, 52 skipped, 1 xfailed;
- the ports' `just build`: all eight build;
- ABL's `just tests`: 665 passed, 2 skipped;
- the ports' `just boot`: see the next entry.

Not covered by a test: the lend's `lend_reload` after a battle, the menu
or a big picture. The pageant does not open any of them while the banner
is up.

### 2026-12-09, Calandria: the ports' boot, and Klennar's bend

The ports' `just boot`, first run: `test_vampires_dawn_klennar_blood.py`'s
bend was red on both cores. Klennar's title now fades in over the bend
and covers the hero the test looks at. The ports' `calandria-titles`
(from e2d370b0, main not moved since):

- `e7882e87`: the test waits for the title to come and go before
  looking.
- `75613bdf`: its golden, its own commit. The same frame, darker,
  because Klennar's night tint has settled by then. Equal on both cores.

The second run: 253 passed.

### 2026-12-09, Hornero: merged and delivered

Merged into main (the-advocate 26d8ca1d, ports 8ffd8581, docs 9f8e6a5) by Hornero, with one fix of its own: the guard on game names (tests/test_no_game_names.py) had no exception for map 74, whose throng wears EasyRPG's People3, as map 73's does (26d8ca1d). Verified on the merged tree with the merge's advocate installed: crate tests of wally, convert and mapdata; just test, 31 passed; just lint; just test-game, 1620 passed, 52 skipped, 1 xfailed; the ports' just build and just boot, 253 passed; ABL's just tests, 665 passed, 2 skipped. Delivered to /shared/builds/ for every game, and ABL's.
