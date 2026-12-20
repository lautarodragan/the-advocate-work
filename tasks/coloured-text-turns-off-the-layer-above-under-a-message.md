---
name: "Coloured text turns off the layer above under a message"
description: "A message without its background keeps the map's layer above, mixed with its letters, but not in a game whose texts change colour: the seven that do lose roofs and walls on every line of text"
type: bug
status: doing
author: taro
agents: [Hornero]
game: the-longing-ribbon
assignee: hornero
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
