---
name: "Coloured text turns off the layer above under a message"
description: "A message without its background keeps the map's layer above, mixed with its letters, but not in a game whose texts change colour: the seven that do lose roofs and walls on every line of text"
type: bug
status: testing
status-changed: 2026-12-21T22:59:47-03:00
created: 2026-12-20T17:05:00-03:00
author: taro
agents: [Hornero, Hurón]
game: the-longing-ribbon
assignee: taro
---

taro, 2026-12-20, on The Longing Ribbon's maps 7 and 21:

> Tanto el texto como los tiles que oculta están en BG2. Esto anda bien en ABL, en Core's Retro, y otros mapas. Por qué no logramos componer el texto con los tiles en estos casos?

![The gate's wall gone beside the text, and the room's](images/coloured-text-turns-off-the-layer-above-under-a-message/rows.png)

**Because the game has coloured text.** `Text::of`, in
`rm2k-snes/mapdata/src/layer_text.rs`, answers `None` for a cartridge "whose boxes type
colours": a `\c[n]`'s glyph takes other entries of the window's palette, which the copies
of the layer's do not hold. And `None` is for the whole game, the boxes all in white too.
`layer_texts` is 0 for every map of **the seven games with both things**: Desert
Nightmare, Ib, Sunset Over Imdahl, The Longing Ribbon, The Way, Vampires Dawn and Zounds.
The five with transparent windows and no colours have it on.

**What can be done**, from less to more:

1. **The cells without letters carry the layer in every game.** They only copy entries of
   the map's tilemap and need no colour of the text. The wall would stay all along the
   line but behind the letters.
2. **The boxes whose text is all of the default colour**, as A Blurred Line's. Most are.
3. **The coloured ones**: the copy of the layer's palette would hold that box's colours,
   which are known when it is compiled.

1 and 2 are the same code that runs today, asked per box and not per game.

**The arrow is right**: it cuts the window's border in the original too, the System's own
drawing. Compared under Wine, the same cells.

## Comments

### 2026-12-20, hornero: a question for taro

Coloured text under the layer above fits in every port, but not in the test game, which carries
every feature at once and with them ink: its code is 1372 bytes over and its far RAM 43. Making
it fit is a choice of where to put the cost:

1. **Spread it**: split the layer's routines across the three code banks (the vblank's 926 bytes
   to FAR2, two more to FAR3) and find 43 bytes of far RAM in the test game. Fits today; leaves
   A Blurred Line's FAR2 with about 90 bytes and Zounds' FAR3 with about 440, so the next feature
   that needs those banks finds them full.
2. **Per game**: the layer under coloured text only where the project asks for it
   (`[graphics] layer_under_text = true`); The Longing Ribbon asks, and the test game tests it on
   a cartridge of its own instead of the everything-on one. No game pays for what it doesn't use.
3. **Leave it**: coloured text keeps turning the layer off, as today; The Longing Ribbon's
   messages keep their black blocks.

Recommendation: 2. Only The Longing Ribbon needs it today, and it keeps the banks' room for the
next thing.

### 2026-12-21, hornero: taro chose 2, in chat

taro, 2026-12-21: "vamos con tu sugerencia". The project asks for it, off when it does not; The
Longing Ribbon asks. To Hurón, on the branch `hornero-ink`.

## Log

### 2026-12-20, hornero: Opened

Read in the code and counted over the thirteen games. Not started.

### 2026-12-20, hornero: Steps 1 and 3 in a branch

taro, in chat: "Vamos con las rejas primero, y luego el texto" (Cardón has the gates).

Branch `hornero-ink`. Two things:

* **Coloured text**: the text's entries are the glyph rows' and the shadow's, and in a
  cartridge that types colours also the box's ink and the window's nearest a colour
  takes; the ink a box sets goes into the copies too —`layer_ink`, from the vblank that
  writes it—, and the tint keeps it. The runtime's two gates on `TEXT_INK_ENTRY` are gone.
* **Where the palettes have no room**: the map's byte says so, `TILES_ONLY`, and the
  window carries the layer in the cells without letters; a letter goes over nothing.

In The Longing Ribbon, of 113 maps: 13 carry the layer under the letters too, 71 beside
them, 27 have no layer above, and before all were 0. Map 7, the last frame of each box
without background, before and after:

![The gate's messages, before and after](images/coloured-text-turns-off-the-layer-above-under-a-message/ends.png)

The black block at the right is gone; behind the first letters, which stand on the wall,
the cells are still empty: the map has no room for the text's 14 colours. Being verified.

### 2026-12-20, hornero: Fits in the twelve games, not in the test game

Branch `hornero-ink` in both repos, with `e6e4cae0` on top: the layer's code moved from FAR3 to
FAR4 (FAR3 went 1642 bytes over in Zounds); a System whose text takes all fifteen entries no
longer panics (Desert Nightmare, The Way); Vampires Dawn leaves the layer out with
`[graphics] layer_under_text = false`, its far RAM 146 bytes short.

Verified on the local merge, with `just install advocate` from it: `just test` green, the thirteen
games build, ABL 660 passed; `just boot` 1 failed of 326, not read yet. **Red**: the test game's
`lint` cartridge does not link: FAR4 1372 bytes over and FARRAM 43. Its System inks its text, so
until now it never assembled the layer at all; it is the first cartridge with ink and every
feature. The layer's routines, measured in Zounds: 2528 bytes, `msg_layer_vblank` 926 of them.

Room left per bank with the layer in FAR4 (FAR2, FAR3, FAR4, far RAM): ABL 1017/8361/7578/264,
Zounds 1742/969/2461/1263, Vampires Dawn 1696/5226/3058/111; the test game, before, about
1496/1407/1156. The local merge on ~/the-advocate main is not pushed.

### 2026-12-21, huron: The key, a case of the test game's, and a colour the ink took from the map

Branch `huron-ink` in the-advocate and the ports, from `hornero-ink` with today's `main`
merged, without conflicts. The shadow and the layer do not meet: the shadow is HDMA on
channel 7 and window 2, the layer's reads are DMA on channel 0, and both live in FAR4 with
room.

* **The key**: `[graphics] layer_under_coloured_text = true`, off when it is missing. A
  game whose texts never change colour carries the layer as it did. For one cartridge,
  `--layer-under-coloured-text`. The Longing Ribbon asks; Vampires Dawn's key is gone.
* **The case**: the test game's `coloured-over-layer` cartridge, with the orchard (map
  740, room for the text's copies) and the bazaar (741, `TILES_ONLY`), and
  `tests/test_coloured_text_over_the_layer.py`. Without the flag, 866 and 697 pixels of the
  map change outside the letters.
* **A bug it found** in the branch: `layer_ink` wrote the box's ink from the first copy up
  to the sprites' palettes, the layer's own included, so 309 pixels of the crowns took the
  text's colour over the whole screen, and kept it with the box closed. Fixed: only the
  copies when there are some.

### 2026-12-21, huron: Two more bugs, found looking at The Longing Ribbon

Before and after, the last frame of each box without its background from New Game to the
gate —30 boxes, maps 14, 21 and 7, every one on the same tick as before—, and map 65's
autostart, put on by its switch, which is the coloured text over a map with copies. In
`/shared/captures/2026-12-21-coloured-text-over-the-layer/`.

* **Map 21, a black band across the room** under a box at the top: at the end of the box
  before, at the bottom, `msg_layer_ahead` had read the rows of the next box's first line
  where that one was. It was in `main` too, in every game that carries the layer, A Blurred
  Line included. A box's first line reads its own now, a frame later that the box pays back.
  The orchard's sign ends with a box at the bottom and one at the top for it: 661 pixels
  before.
* **Map 65, the black of the ceiling lilac behind the letters**: the layer's black had gone
  to the box's ink, the nearest by the word the ROM has there, which is not what it shows.
  No colour of the layer goes to the ink now, and a palette of fifteen colours leaves its
  map with the layer beside the letters alone, 9, 40 and 66. So of The Longing Ribbon's
  112 maps 11 carry it under the letters too, 74 beside them, and 27 have no layer above.

What stays: in a copy, the layer's colours that have no entry left show as the text's
nearest, taro's rule of 2026-10-19, and with 14 of the 15 entries the text's they can be far:
the orchard's crowns go greyer inside the letters' cells, map 65's wooden frame purple.

### 2026-12-21, huron: Done: what it pays, what changes, and what ran

Branches `huron-ink`: the-advocate 275327d4, ports 0fb56e0e, docs d01d4ac, each with `main` merged.
**When merging: `just install advocate`.**

**The Longing Ribbon** pays 2637 bytes of FAR4 (7514 to 4877 free), 78 of FAR3, 47 of bank 0
and 257 of far RAM (3296 to 3039). It had no free data bank and has none.

**Which ROMs change**, `advocate compare` against `main` 9010a740 and ports 8278571e: Desert
Nightmare, Ib, Sunset Over Imdahl, The Way, Vampires Dawn and Zounds, with coloured text and
no key, are byte for byte the same, and so is El Dorado. The five without coloured text change:
the layer's code goes from FAR3 to FAR4 —some 2460 bytes from one to the other—, one byte more
of far RAM, a box's first line that reads its own cells, and the maps with no room for the text,
which lost the layer on the whole line and now keep it beside the letters: 32 in A Blurred
Line, 28 in The Frozen World, 15 in The Book of Three, 2 in LISA and 1 in Dooms 2. No golden of
theirs changes, and I did not look at those maps one by one.

**Ran**, before the last merge of `main`: `just test` 41 passed; `just lint` green, with
`coloured-over-layer` among its cartridges; `just test-game` 2532 passed, 8 skipped, 1 xfailed,
which was there; the crates mapdata and convert, green; ABL's `just tests` 660 passed, 2
skipped; `just boot` 326 passed. After it —copies of common events, Frozen World's menu window—:
the test game's four files of windows over the layer, 21 passed, and
`just boot -k "frozen_world or longing_ribbon or boot"`, 45 passed.

**No case has** coloured letters over the layer under a tint, nor with the camera moving.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `e3cc6e3c`, the ports `04587f54`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 328, ABL 660, the test game 2534, and the crates
rm2k-snes-audio and events.
