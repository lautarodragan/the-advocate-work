---
name: "Tranak's title is still not shown"
description: "Tranak's title tiles land past BG2's reach in its +above layout; placed first in the sprite bank they fit. Shannar and the ice forest went to their own task"
type: bug
game: vampires-dawn
status: testing
status-changed: 2026-12-15T04:08:44-03:00
created: 2026-12-09T01:37:12-03:00
assignee: taro
author: calandria
agents: [Calandria]
links:
  found-in: [a-title-the-vram-cannot-hold-is-not-drawn]
  relates: [vampires-dawn-shannar-s-and-the-ice-forest-s-titles-have-no-palette]
---

Found by Calandria on 2026-12-09, doing
[`a-title-the-vram-cannot-hold-is-not-drawn`](a-title-the-vram-cannot-hold-is-not-drawn.md)
(the-advocate's `calandria-titles`). Its (a) and (b) rescued Klennar's
title, maps 6 and 239, and the earth shrine's, map 321. Three stay out,
each for a reason of its own, which `build/release/converter.log` of
Vampires Dawn says on the map's line "aren't drawn here":

- **Tranak, map 126**: its title alone fits the sprite bank, 110 tiles
  from tile 192, but the map is in a "+above" layout, whose BG2 reaches
  only the bank's first 256 tiles, and a band's cells are BG2's. Wally
  does not take that fit (`bands_reached` in `rm2k-snes/wally/src/map.rs`).
  The map has no slot cache, so nothing can be lent either.
- **Shannar, map 150, and the ice forest, map 399**: the title fits in
  the cache's lent slots, but the band needs a background palette of its
  own, and none is left: the map's cells use palettes 2 to 6, the layer
  above's starts at 7, and with shades in BG3 palettes 0 and 1 are BG3's
  in mode 1 (`band_palette` in `rm2k-snes/convert/src/pictures.rs`). A
  first try that took palette 6 by the colour count drew the ice forest's
  trunks red; that count is fixed in the same branch.

What is seen: the hero arrives in Tranak, Shannar or the ice forest and no
title fades in; the rest of the arrival is RM2k's.

## Comments

### 2026-12-09, Calandria: a question for taro

What to do with the three that are still out. Options:

- **(a) Tranak: the titles first in the sprite bank.** Wally places the
  pictures after the characters; placed before them, the 110 tiles would
  fall in BG2's reach. A converter change, nothing to see but the title.
  Only Tranak needs it.
- **(b) Shannar and the ice forest: a background palette kept for the
  title.** Adeleine would group the map's colours into one palette
  fewer, so the title has the last one. The map's colours merge more:
  the ground looks a little worse, always, for a title shown four seconds.
- **(c) The title's colours in a palette the map already has**: its reds
  drawn with the nearest of the map's colours. No cost to the map, but
  the title changes colour, likely badly in the ice forest's whites and
  blues.
- **(d) Your (g)**: the name in a custom font, in a small window at the
  top. Costs no palette of the map's, loses the art.
- **(e) Leave them out.**

Recommendation: (a) for Tranak, which costs nothing seen. For Shannar and
the ice forest, (b) only if a capture of the map with one palette fewer
looks fine to you; if not, (d).

### 2026-12-11, taro: a comment

> What does (a) do, exactly? I didn't understand the description.

### 2026-12-11, hornero: a question for taro: what (a) is, and the same choice

**Where the title lives.** A map's title is a picture drawn as a band
of BG2, the layer over the map, for the four seconds it shows. Its tiles
do not get space of their own in video memory. They borrow the end of
the **sprite bank**, the region where the map's characters keep their
poses.

**Why Tranak's is left out.** On map 126, Wally lays the bank out in this
order: the characters' poses first, in tiles 0 to 191, then the pictures.
The title's 110 tiles land in 192 to 301. But Tranak has a layer above
the hero ("+above" layout), and with that layout BG2 can only point at
the bank's **first 256 tiles**. The title's tiles from 256 onwards are
out of reach, so the converter does not draw it at all, rather than half
of it.

**What (a) does.** It reverses the order on maps like that: the title
first and the characters after. The title would take 0 to 109, within
BG2's reach, and the characters 110 to 301. Sprites can point at any tile
in the bank, so for the characters their position changes nothing.

**What is seen:** Tranak's title, and nothing else changes. **What it
costs:** converter work in Wally, and nothing in ROM. One detail for
whoever does it: since 2026-12-10 the hero always draws from block 0 of
the bank (`the-way-the-hero-is-not-drawn-on-e1map1`), so the title would
go right after the hero's block and not at tile 0. It still fits within
256.

It only applies to Tranak: Shannar and the ice forest are missing a
palette, not tiles, which is (b) to (d). The same choice, numbered:

1. **Tranak: the title first in the sprite bank**: what is described above.
2. **Shannar and the ice forest: a background palette kept for the
   title**: the map's colours in one palette fewer, always.
3. **The title's colours in a palette the map already has**: the title
   changes colour.
4. **The name in a custom font**, in a small window at the top: loses the
   art.
5. **Leave them out.**

I recommend Calandria's: **1** for Tranak, and for the other two, 2 only
if a capture with one palette fewer looks fine to you; if not, 4.

### 2026-12-14, taro: a comment

> hmm so for tranak, with (a), we’d lose nothing, if I understood correctly, right?

### 2026-12-14, Hornero: a question for taro: yes, Tranak loses nothing

Yes. With 1, Tranak loses nothing: the characters move to other tiles in the same bank, sprites reach every tile, and the ROM does not grow. The only thing that changes is that the title shows up. The cost is the converter work in Wally.

The options are still the same:

1. **Tranak: the title first in the sprite bank**: nothing is lost.
2. **Shannar and the ice forest: a background palette kept for the title**: the map has one palette fewer.
3. **The title's colours in a palette the map already has**: the title changes colour.
4. **The name in a custom font**: the art is lost.
5. **Leave them out.**

I recommend 1 for Tranak. Shannar and the ice forest can wait for a separate answer.

### 2026-12-15, Hornero: Queued: Tranak alone

> Genial! Encolemos lo de tranak entonces.  Los otros dos mapas los dejamos en otra tarea, porque ninguna opción es buena. Tenemos que analizar alternativas. Pero son soluciones distintas de una u otra, así que podemos separarlas.

Queued for Tranak alone, option 1: Wally places the title first in the sprite bank, right after the hero's block. Shannar and the ice forest are in vampires-dawn-shannar-s-and-the-ice-forest-s-titles-have-no-palette.

## Log

### 2026-12-09, Calandria: opened

Split from the titles' task after its fix: what it measured and why each
stays out is above.

### 2026-12-15, Hornero: Narrowed to Tranak, queued

Narrowed to Tranak (map 126) at taro's request, and queued. Shannar and the ice forest were split into vampires-dawn-shannar-s-and-the-ice-forest-s-titles-have-no-palette.

### 2026-12-15, Hornero: Taken: Calandria

Launched with Calandria, who found it.

### 2026-12-15, Calandria: started: the pictures first in Wally

From the-advocate 057ef0c1 and the ports 8aaadae6, on branches
`calandria-tranak-title` in both.

How it goes, in Wally:

- `MapRequest::pictures_first`, set by the conversion: the bank's slots
  past the first row of blocks move down by the rows the pictures take
  (`slot_block` in `sprites/character.rs`), and the pictures go at tile
  64, the second row. The first row's four blocks stay the characters', the
  hero's block 0 among them: a picture whose 32x32 objects are numbered
  from a row of blocks needs the base at a row's start, so "right after the
  hero's block" is the next row, with blocks 1 to 3 still the characters'.
- Tried only when the map fits a layout with its pictures and some are
  bands (`bands`, new in the request's `picture`, from the converter) that
  end past BG2's reach (`first_if_unreached`). A map whose bands BG2
  reaches, or with no bands, converts as before.
- A map with only a title past the reach used to stop the conversion in
  `band_words`; it goes through the same path.

### 2026-12-15, Calandria: the change and its test

the-advocate `calandria-tranak-title`:

- `edccf96b`, Wally and the converter: `pictures_first`, `slot_block`,
  `first_if_unreached`, the request's `picture.bands`. Unit tests:
  `the_slots_past_the_first_row_go_after_the_rows_kept` and
  `first_the_pictures_go_at_the_second_row`.
- `1615fed0`, the test game's gate, map 110 (handed out by Hornero), in
  `added` because it is past `below`: ten guards under the showcase's
  forty upper tiles, 150 tiles above the hero, so "+above", and the
  pageant's banner. `tests/test_gate.py`.
- `efa1d1f9`, its golden `gate-banner`: the banner first, at tile 64, over
  the guards; snes9x and bsnes equal at 15 bits.

**Red before**: with the tools of 057ef0c1 the test game does not build,
"map 110: a band's tile 256 of the sprite bank is past BG2's reach in
layout WINDOW_ABOVE" (the banner at 192, after eleven blocks). With the
change: "the pictures "Banner", 84 objects in 82 tiles from 64", the bank
316 tiles of the 384 "+above" has, and `pytest tests -k "gate or Gate or
pageant or band or procession"` green, 61 passed, both cores. `lint` keeps
bank 1's 36 B with and without the map.

the-advocate-docs `calandria-tranak-title`, `a8ab01c`: `internals/vram.md`
says the pictures go first when a band would end past the reach, and
Tranak's line in Vampires Dawn's "Known issues" goes; Shannar's and the
ice forest's points to their own task.

### 2026-12-15, Calandria: Tranak's title shows: the cache too, and what changes in each port

The first round did not reach Tranak: its title alone fits only with a
cache of 9 slots for its 16 characters (`slots_with_pictures`), not
plain, and the cache put it at 192. the-advocate `77df6eb2`:
`first_if_unreached` converts again in the mode the map fit in —plain,
shared or cached—, and takes it only if it still is what the caller took
(fits; slots shared; cached with nobody waiting). Tranak now: "the
pictures "Tranak", 110 objects in 110 tiles from 64, first in the bank",
a cache of 9 for up to 4 on screen, the battle box at 320 as before, 384
of 384.

#### What changes in each port

`advocate compare` of every port's `release`, the tools of 057ef0c1
(global) against those of 77df6eb2 (`.local-tools`), the ports at
8aaadae6:

- ABL, Book of Three, Desert Nightmare, Dooms2, El Dorado, Frozen World,
  Sunset over Imdahl, The Way, Zounds: equal byte for byte but for the id,
  the `.msu` too.
- Vampires Dawn: differs. Its `converter.log`, without the timings,
  differs only in map 126's lines, the title in and the `Valnar` pictures
  out, and in what follows from it: the poses kept (8 fewer of 7704),
  `map_code` +0.1 KB, the degradations (3 fewer). No other map's Wally
  answer changed. Bank 1 keeps 74 B either way.

#### Tests

- the ports `calandria-tranak-title`, `9544f468` and `3de82e5a`:
  `tests/test_vampires_dawn_tranak_title.py` and its golden
  `vampires-dawn-tranak-title`. It goes in by the world map's door
  (30, 59) and checks the band up on both cores. **Red with 057ef0c1's
  tools** ("Tranak's title never came up"), green with 77df6eb2's. It
  covers the cache path, which the test game's gate (plain) does not.
- Captures: `/shared/captures/2026-12-15-tranak-title/`. Before and
  after, both cores equal at 15 bits, and the gate's golden.

### 2026-12-15, Calandria: verified on the merged tree, to testing

Branches, each with `main` merged:

- the-advocate `calandria-tranak-title` (main at 7e063e35 merged): the
  change (`edccf96b`, `77df6eb2`), the gate (`1615fed0`, its golden
  `efa1d1f9`, README `8ef87b57`), and `61d74741`:
  `test_the_guide_goes_to_every_map` counted only the maps under `below`,
  and was red with the gate in `added`.
- the ports `calandria-tranak-title` (main at 9950dc48 merged): the test
  of Tranak's title and its golden.
- the-advocate-docs `calandria-tranak-title` (main at b395617 merged):
  `internals/vram.md` and Vampires Dawn's "Known issues" (`a8ab01c`), and
  `the-converters-stages.md`'s ladder (`3733ee2`), which main had just
  rewritten.

**To install when merging: `just install advocate`.**

#### What was run, with `.local-tools` (advocate) of the merged tree

At the-advocate 89bbab12 (main at a0e4df2f), with the ports at 8920f739
(the merges were made again with the trailer, same trees: the ROMs still
say the first merges' 87dbea02 / d4f2c8aa):

- `just test`: 31 passed.
- `just rust-test`, with `SOUNDFONT` the Microsoft GS one: every crate
  green (131 test binaries, none red). A first run with FluidR3 in
  `SOUNDFONT` failed `the_synth_bass_releases_as_the_soundfont_says`,
  which reads that SoundFont's numbers: my environment, not the change.
- `just lint`: green.
- `just test-game` on both cores: 1733 passed, 55 skipped, 1 xfailed,
  once `61d74741` was in. The run before it had that one red.
- The ports' `just boot`, which builds every game first: 268 passed.
- ABL's `just tests`: 659 passed, 2 skipped. `abl.sfc` sha256
  `fba9ffc0a04b9d0f…`, build 87dbea02 / d4f2c8aa.

The last `main` (7e063e35, 9950dc48) only changes comments and a help
text in the tools. In the ports it changes Vampires Dawn's map 91
(`veil_over_mode1`). After that merge, `just boot -k vampires` ran again
on the merged ports: 48 passed.

What no test covers: the shared-slots round of `first_if_unreached`. No
map takes it today: Tranak is the cache's and the gate is plain. A band
past the reach that comes out of another round (fewer still animations,
the masks, the battle box dropped) still stops the conversion, as before.
No map does that today either.

### 2026-12-15, Hornero: Merged

Fast-forwarded main to Calandria's branches (the-advocate 4ff8a587, ports 8cbbbdba, docs 3733ee2). Main was already merged into them, and her suites ran on that tree. Installed advocate, pushed, and delivered.
