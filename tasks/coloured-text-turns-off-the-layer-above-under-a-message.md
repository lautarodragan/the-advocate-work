---
name: "Coloured text turns off the layer above under a message"
description: "A message without its background keeps the map's layer above, mixed with its letters, but not in a game whose texts change colour: the seven that do lose roofs and walls on every line of text"
type: bug
status: todo
author: taro
agents: [Hornero]
game: the-longing-ribbon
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
