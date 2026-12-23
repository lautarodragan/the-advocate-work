---
name: "Vampires Dawn: lights and shadows drawn opaque, over the hero"
description: "Decorative events that RPG_RT draws translucent —the torches' glow, the houses' shadows, and more— come out opaque in the port, and over the hero where they should not"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-07T17:59:38-03:00
created: 2026-12-04T01:34:40-03:00
author: hornero
agents: [Hornero, Cardón]
assignee: taro
links:
  found: [vampires-dawn-torches-glow-opaque-over-the-hero, vampires-dawn-window-lights-stay-opaque-over-the-hero, translucent-drawn-opaque-is-reported-for-painted-events, vampires-dawn-shades-stay-opaque-on-uruya-and-iranis]
  relates: [vampires-dawn-decorative-events-add-lag, a-panorama-seen-only-through-a-band-of-the-map, the-harness-jumps-to-a-map-with-a-box-up]
---

taro, on 2026-12-03, with a folder of captures,
`/shared/bug-reports-etc/vampires-dawn/wrong-layer-or-priority/`:

> un montón de capturas del emulador de distintos casos en los que algo
> se ve sobre el héroe pero no debería. muchos parecen ser eventos
> decorativos que tienen la transparencia activada en el original, y no
> la respetamos (luces, sombras).

The captures for this one: `light-1..3` against `light-rpg-rt-1..2`
(RPG_RT under Wine), `house-shadow-1..9`, `weird-shadow-maybe-1..5`,
`door-a-1..7`, `barrels_1..3`, `flying-bat-doors-1..6`, and the
torches of Gang links 2 (map 43, `/shared/bug-reports-etc/vampires-dawn/Gang links 2 - EV0008 EV0009 - *.png`).
Some of these may be another cause; sort them when looking.

A lead, not checked: Vampires Dawn does not set `[graphics]
decorative_events`, which is off when missing
(`rm2k-snes/convert/src/game.rs`), so its decorative events stay
objects and their translucency is not baked as the book's "Translucent
events end up opaque" and "Baked decorative events" describe. Turning it
on is the game's choice, and changes what is seen: taro's.

Not reproduced by Hornero: from taro's captures.

## Comments

### 2026-12-04, Cardón: a question for taro: where a translucent shade above the hero goes

The shadows and beams that Vampires Dawn draws translucent above the hero
—`chara_01`'s black wedges and bars, 493 one-page events over 17 maps,
175 of them on Asgars Schloss— are painted into the map now, when they
fit. RM2k draws them over everything, the hero included: a character
walking through a house's shadow is darkened. The layer above cannot do
that: it is one more layer, opaque where it draws, and the console's
colour math is not used in these maps. What there is to choose is where
the shade goes:

1. **Into what each layer draws on its cell, under the characters**
   (what the branch does): the ground and the tiles above come out shaded
   exactly as in RM2k, and a character walking through it is not
   darkened. Costs nothing at run time.
2. **Into a copy of the ground in the layer above**: the shade covers the
   hero as in RM2k, but so does the ground it is drawn over —he
   disappears under the shadow, which is today's complaint, only with the
   right colours—.
3. **Dithered into the layer above, over the hero too**: a checker of
   black over everything, characters included; the ground under it also
   checkered. Closest to RM2k in what covers what, the furthest in looks.

Recommendation: 1. The complaint was the hero hidden under the shadows;
with 1 what is lost is only that a character is not darkened while he
crosses one. In a 4-bit map —one with a panorama, like Asgars Schloss—
the shade is dithered in either case: a blend's shades do not fit five
palettes of fifteen.

The same question would come back for the torches (`Torch`, 84
events), which animate and so cannot go into the layer above at all:
into the background, under the characters, they could animate with the
ChipSet's water. Not done: see the draft
`vampires-dawn-torches-glow-opaque-over-the-hero`.

### 2026-12-04, taro: under the hero, without dithering

Said in the chat, after playing the build of the-advocate 0b9a27d1 and the
ports 300d21d1 in Mesen2; copied here by Hornero:

> Coincido en que deberían estar horneadas por debajo del héroe, sin
> oscurecer al héroe. Deberíamos evitar el dithering, también.

So option 1, and the dithered shades of the 4-bit maps (Asgars Schloss
among them) are to be avoided too.

### 2026-12-04, Hornero: taken: under the hero, no dithering

Taken: whoever takes this task again paints every shade under the hero, without darkening him and without dithering. What the dithering costs on 4-bit maps like Asgars Schloss is to be measured here; a mode-3 way out for that castle is researched in `a-panorama-seen-only-through-a-band-of-the-map`.

### 2026-12-07, Hornero: what taro saw on map 28 and Shannar

taro, on 2026-12-07, looking at Chajá's captures of Asgars Schloss (map
28) by the east tower, at cell (86, 16): the shade comes out **opaque**,
both in today's mode 1 and in a mode-3 build, with a single cell
translucent in both. They guess EV0015 or EV0017: both `chara_01` index
4, translucent, on the hero's layer —EV0017 at (89, 14), EV0015 at (89,
108)—. They see shades wrong on other maps too, Shannar (15) among them,
and want them right "de alguna forma"; the mode-3 split for map 28 is
cancelled, since it did not change them.

### 2026-12-07, Cardón: a question for taro: shades that fuse tiles

Cardón: a question for taro.

Melsan (99), Asran (225) and Shannar Hinrichtung (57) did not fit their
background tiles even without the shades, and Wally fuses the tiles
that do not fit into the ones most like them. Painting the shades makes
more tiles, so more of them fused: Melsan 96 to 113, Asran 265 to 353,
Shannar Hinrichtung 265 to 350. It shows in Melsan's barrels under the
shade, flat grey, and a tile of Asran's wall
(`/shared/captures/2026-12-07-vd-shades/`, `map-99-1-21` and
`map-225-8-22`). On main those shades were objects, opaque over the hero
(on 57 they hide him whole).

1. **Keep them painted** (the branch): the hero under every shade, some
   tiles drawn wrong where they fuse.
2. **Refuse painting a map's shades when it fuses more tiles than
   without them**: Melsan, Asran and Shannar Hinrichtung go back to
   opaque objects over the hero, their tiles as on main.
3. **A limit on how many more**: in between, a number to pick.

Recommendation: 1. The shade over the hero is seen everywhere one walks;
the fused tiles are a few spots.

### 2026-12-07, taro: the painted shades look broken

Said in the chat on 2026-12-07, looking at Cardón's captures in
`/shared/captures/2026-12-07-vd-shades/`; copied here by Hornero:

> map-15-11-6-before-after.png mejora, pero las demás quedan muy feas,
> honestamente.
>
> las del castillo, más que sombras, parecen tiles rotos.
>
> las de los mapas 57 y 99 incluso parecen estar bien en el antes y mal en
> el después. tal vez esas mejoraron en el sentido de que ahora aparecen
> debajo del héroe y antes aparecían arriba, lo cual está bien, pero
> empeoraron en que quedan mucho más feas.
>
> en el mapa 165 ni el antes (dithering) ni el después se ven bien.

### 2026-12-07, Hornero: a question for taro: how a shade gets its colours

Every way tried so far puts the shade's colours **into the map's tiles**:
blended where the blend fits, the palette's nearest colour where it does
not, and the 8x8 tile's own colours after that. The tiles of these maps
are already short of colours, so the snap is what is seen: the castle's
dark-red stripe with dots, Melsan's grey barrels, 57's black block over
the sacks, 165's flat grey. Only Shannar (15) has the greens a shade
needs. That is a limit of baking a translucent shade into tiles, not
something more tuning fixes.

What there is to choose:

1. **The console's colour math, as the veil does**: the shades go to
   their own layer —BG3, where the veil already lives on the fog maps—
   and are *subtracted* from what is under them. The ground darkens with
   no colour taken from any palette, and the hero, in sprite palettes
   0-3, is not darkened —the same as the world map's holed veil, where
   he walks over the clouds—. It is what RM2k does, minus darkening the
   hero, which taro chose already. Costs: a research first —which maps
   have BG3 free, what a map with fog *and* shades does, whether the
   other sprites (in 4-7) are darkened too—, and runtime work.
2. **Back to main for what came out worse**: keep the painting only
   where it fits blended (Shannar), and on the rest go back to what main
   did before the merge (opaque objects or dither over the hero). Cheap,
   and the castle keeps its black bars, or a dither.
3. **Leave the merge as it is** until 1 is done.

Recommendation: 1, with 3 in the meantime only if the castle's black
bars are worse to you than the broken-looking stripes; otherwise 2 while
1 is researched. The build in `/shared/builds/vampires-dawn/` is the
merged one (the-advocate `bd3c98af`).

### 2026-12-07, taro: colour math

Said in the chat on 2026-12-07; copied here by Hornero:

> oki. vamos con color math. respecto al merge: lo que vos consideres
> mejor. tal vez lo dejaría como base — intuyo que es un paso en la
> dirección correcta.
>
> pero si no es así, entonces revertirlo podría ser lo mejor, si reduce
> complejidad.
>
> en cualquier caso, ni las barras negras ni las sombras con uno o dos
> colores permiten jugar al juego. si no logramos solucionarlo, tendremos
> que quitarlas, directamente.

### 2026-12-07, Hornero: the merge stays as the base

Kept: the events the RAM leaves out reaching Wally with their
translucency (`9cf39f05`) and the shades with commands staying events
(`2517c560`) are what colour math needs too —which events are
translucent shades, and which must keep running—. The snaps to the
palette's and the tile's colours (`24653ddf`, `606bba19`) are what colour
math replaces: whoever lands it takes them out in the same change, if
nothing else uses them, so the complexity does not stay. Where colour
math cannot reach a map, the shade is taken out, not painted in one or
two colours nor drawn as a bar (taro's).

### 2026-12-07, Cardón: a question for taro: who is darkened, how dark, and the ground at 4 bits

The shades are blended in BG3 on 15 maps, and 28 and 166 draw none, by
your rule. The captures are in `/shared/captures/2026-12-07-vd-shades-math/`.
Three choices of looks went into this first version. Each has my
recommendation, and each is already built as recommended:

1. **Who is darkened.** RM2k darkens everything under a shade, the hero
   and the NPCs too. You chose not to darken the hero (2026-12-04). The
   console can take the colour math only on sprite palettes 4 to 7,
   which hold the NPCs but not the hero, and the converter does not
   choose which NPC lands in which.
   * **a. Nobody is darkened** (built): the characters always look the
     same under a shade.
   * b. The NPCs in palettes 4-7 are darkened: some NPCs darken and some
     do not, with no rule one can see. **Recommended: a.**
2. **How dark.** RM2k draws them at 62 %; the console adds and halves, so
   50 %. Over white snow (map 399) a black shade comes out mid grey,
   where RM2k's is a little darker.
   * **a. 50 %** (built).
   * b. Darker, by subtracting instead of adding: that changes the beams
     of light too, which would then darken. **Recommended: a.**
3. **The ground at 4 bits.** BG3 exists only in mode 1, so these 15 maps
   draw their ground with 16-colour tiles instead of 256. The ground
   merges many more colours: Shannar keeps 52 entries of CGRAM, where it
   had 96. I don't see it in the captures, but you play it.
   * **a. Keep it** (built), and if a map looks worse, it goes in a draft
     of its own.
   * b. Remove the shades on maps where the ground loses too much, back
     to mode 3. **Recommended: a**, and you say which map when you see
     it.

### 2026-12-07, Hornero: the fused tiles' question is moot

Cardón's question of 2026-12-07 on shades that fuse tiles (Melsan,
Asran, Shannar Hinrichtung) went with the painted shades: with colour
math nothing is painted into the tiles, and the snaps were taken out
(the-advocate `d296745c`). What is left to choose is the question below,
on colour math. Looking at its captures, one thing for taro's third
choice (the ground at 4 bits): on Shannar Hinrichtung (57) the house's
blue banner comes out grey in the "after".

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; which events, and on which maps, is the first
thing to find.

### 2026-12-04, Hornero: to `todo`

At taro's request. First, taro tries `decorative_events = true` in the
game's `advocate.toml` by hand; map 28, Asgars Schloss, is one of the
maps with opaque shadows over the hero.

### 2026-12-04, Cardón: which are which, and what is fixed

Sorted by event, over the whole game (the captures' maps could not be
told from their pixels, tinted, but for map 28):

* `chara_01`'s shadows, one page, translucent, above the hero: 493 on 17
  maps. With `decorative_events` on and the-advocate's branch
  `cardon-bake-above-the-hero`, they are painted into the map, under the
  characters, wherever they fit; the hero is no longer hidden under them.
  Where they go is a question for taro, in the comments. Where they do
  not fit —43 maps keep some decorations as objects, map 57's shadows
  among them— they are still opaque over the hero: draft
  `vampires-dawn-decorations-that-do-not-fit-stay-objects`.
* `VDlicht`'s beams through the windows (`light-*`): 126, with two more
  pages for night and indoor rain, so not decorations: draft
  `vampires-dawn-window-lights-stay-opaque-over-the-hero`.
* `Torch`'s glow: 84, animated, which the layer above cannot be: draft
  `vampires-dawn-torches-glow-opaque-over-the-hero`.
* `door-a-*`, `barrels_*`, `flying-bat-doors-*`: not looked at one by
  one.

Captures in `/shared/captures/2026-12-04-vd-bake-above-the-hero/`; what
the build changes, in the tops task's log.

### 2026-12-04, Hornero: back to `todo`: shadows still over the hero

taro, on the delivered build:

> Las sombras que vi seguían tapando al héroe. Me parece que algunas
> tenían dithering, y esas quedaban debajo del héroe.

They looked at map 28 and some of the start town. Two of their captures,
on map 28: solid black bars over the hero, next to the castle's walls.

![Map 28: a black shadow bar covers the hero by the wall.](images/vampires-dawn-lights-and-shadows-over-the-hero/castle-shadow-over-hero-1.png)
![Map 28: another black bar, over the hero, between two walls.](images/vampires-dawn-lights-and-shadows-over-the-hero/castle-shadow-over-hero-2.png)

The dithered ones are the painted ones, under the hero. Which events
the solid ones are is not checked. A guess to verify first: the
converter's log says map 28's RAM leaves 179 events out, all of them
decorations, so if the map has more decorative shades than that, the
rest stay objects, drawn opaque.

What is left here: every shade under the hero, and without dithering.

### 2026-12-07, Hornero: the 2026-12-04 captures deleted

At taro's word: `/shared/captures/2026-12-04-vd-bake-above-the-hero/`
showed `cardon-bake-above-the-hero` before it merged, since overtaken by
the masks behind BG1. Whoever picks this task up captures the shadows
again from main.

### 2026-12-07, Hornero: queued

At taro's word, for the next agent free: Calandria is on the portraits
and Cardón's dithering waits for its merge. Whoever takes it starts by
telling which shades on 28 and Shannar are objects (left out of RAM) and
which are painted.

### 2026-12-07, Hornero: taken for Cardón

Cardón takes it from the-advocate `c4f19082` and the ports `9128d6c0`.

### 2026-12-07, Cardón: map 28's black bars, and the shades without dither

From the-advocate `c4f19082` and the ports `9128d6c0`, on branches
`cardon-shades`.

Map 28's solid black bars over the hero are **the shades the console's
RAM left out**, painted opaque. Wally paints a decoration the RAM left
out from the whole map and reads whether its page is translucent in its
name, which the converter decorates (`~horneado:`) only for the events
it keeps: the left-out ones reached Wally with their plain CharSet name,
were taken for opaque decorations above the hero and painted solid black
into the layer above. On map 28 that is ids 37 to 199 and a few more
—every shade column but the eighteen in the table—; the in-table ones
were dithered. Seen on main's build: the hero at (18, 35) is hidden under
a black bar, and the layer above's converted picture has colour 113,
black, over the whole cell, where the map's upper layer is tile 10000,
empty. Fixed in the converter: `Game::dropped_names`, the decorated
names of the left-out events' translucent pages, go into Wally's request
with the others'.

Second: no dither. A translucent decoration whose blend does not fit is
now blended and each pixel brought to the nearest colour, in Lab, of the
colours its layer already draws that pixel's tile with —the tile's
palette at 4 bits, any of the layer's at 8— (`Decoration::snapped` in
Wally): it brings the map no colour, so it fits wherever the blend did
not for colours, and the dither is left only for when even that does
not fit. Stages: blended, snapped, dithered at 8 bits; snapped, dithered
at 4.

### 2026-12-07, Cardón: map 28 by each tile's colours; the doors; the classification

Asgars Schloss's shades did not fit snapped to their palettes: at 4 bits
the palettes are packed again with each conversion, and the 207 shades
snapped merged 152,177 pixels of the ground against 121,401 without
them; dithered, 196,222. So a stage between the two: each pixel takes
the nearest colour its own 8x8 tile already draws (`606bba19`). Map 28
fits whole with it (115,500), and Weg (95), Melsan (99) and Wald12
(399) too. The two shadows that are doors, EV0015 and EV0017, are
painted and keep their page (`2517c560`): measured, both still teleport
to map 38, on both cores (`door.py` in the scratchpad).

Tried and dropped: preferring inside the tile colours the map had not
merged (map 28 worse, 399 no longer fit), and painting on the ground
only (no map gained).

Classification, over the whole game (1089 translucent events on 82
maps), at the end:

* `chara_01` shades above the hero, 493 decorative on 17 maps: painted
  blended on 323, 328, 334; with the palettes' colours on 15, 57, 150,
  163, 166, 168, 225, 353, 386; with the tiles' colours on 28, 99, 399;
  objects still 21 of 43 on Uruya (165) and 37 of 60 on Iranis (167):
  draft `vampires-dawn-shades-stay-opaque-on-uruya-and-iranis`.
* `chara_01` with commands, 2 (map 28's doors): painted, events kept.
* `VDlicht`, 126 on 15 maps: three pages under switches, not painted;
  options in `vampires-dawn-window-lights-stay-opaque-over-the-hero`.
* `Torch`, 84 above the hero and 109 on its layer, all animated: not
  painted; in `vampires-dawn-torches-glow-opaque-over-the-hero`.
* `chara11`, 16 that spin or move (99, 118, 225), and 2 `water1` above
  the hero: objects, the layer above does not animate.
* On the hero's layer and below it, mostly `water1` (183 + 24, Weg),
  painted as before, and a handful with pages, conditions or names,
  objects.

The `translucent-drawn-opaque` degradation lists the painted ones too:
draft `translucent-drawn-opaque-is-reported-for-painted-events`.

Goldens: three new ones in the ports, `test_vampires_dawn_shades.py`
(`9f04e718`, goldens `7b62dc66`). Captures before and after in
`/shared/captures/2026-12-07-vd-shades/`.

### 2026-12-07, Cardón: verified, to testing

Branches: the-advocate `cardon-shades` (`9cf39f05`, `24653ddf`,
`606bba19`, `2517c560`, `cbf797b2`), the ports `cardon-shades`
(`9f04e718`, `7b62dc66`), the book `cardon-shades` (`d6b0f94`). Main had
not moved in any of them.

Run, with the branch's tools: `just crate-test wally` and `convert`,
`just test`, `just lint` (FluidR3), `just test-game`; the ports' `just
build` and `just boot` (with `test_vampires_dawn_shades.py`), ABL's
`just tests`. All green. The doors of map 28 measured by hand, both
cores.

No test covers: the tile's-colours snap on maps other than 28 (Weg,
Melsan, Wald12), the fused tiles it causes (the question above), and
the shadow doors' teleport (`door.py` in the scratchpad, not a test).

### 2026-12-07, Hornero: merged and verified

Merged on main: the-advocate `bd3c98af`, the ports `fd3d073b`, the book
`60b9870`. Looked at the three new goldens first: the hero is over the
shade, and there are no black bars. Run on the merged tree with its tools
installed:
- `just crate-test wally` and `convert`
- `just test`, `just lint` with FluidR3
- `just test-game`: 1583 passed
- the ports' `just build` and `just boot`: 242 passed
- ABL's `just tests`: 664 passed

The shades painted by tile outside map 28, the fused tiles, and the doors'
teleport are not covered by any test, as Cardón said. Delivered from
main to `/shared/builds/`.

### 2026-12-07, Hornero: taken for Cardón: colour math

At taro's word: the shades subtracted in their own layer, as the veil
is. From the-advocate `bd3c98af` and the ports `fd3d073b`.

### 2026-12-07, Cardón: colour math: what reaches which map, from the code

From the-advocate `bd3c98af` and the ports `fd3d073b`, branches
`cardon-shades-math`. Read from the code and the converter's log of
main's VD build, before building anything.

**The blend.** RPG_RT draws a translucent event at opacity 159 of 255
(easyrpg's `GetOpacity`, `(8 - 3) * 32 - 1`), 62 %. The console halves:
with the map and the characters on the main screen and the shades alone
on the subscreen in BG3, *add and halve* gives (map + shade) / 2 where a
shade is drawn and the map whole where it is not —where the subscreen
has nothing the hardware adds the black fixed colour without halving,
which is what the world map's holed veil already leans on (`veil.s`)—.
A black shade comes out at 50 % where RPG_RT draws 62 %; `chara_01`'s
greys and its white beam blend the same way. Nothing is taken from the
map's palettes: the shade brings its own colours, in BG3's palettes 4 to
7, three a palette.

**Who is darkened.** The math is enabled per layer; the objects are
reached only in sprite palettes 4 to 7. Turned on for BG1, BG2 and the
backdrop and off for the objects: no character is darkened, the hero
(palettes 0-3, taro's 2026-12-04) nor the NPCs in 4-7 —one bright and
one darkened under the same shade would look like a bug—. RM2k darkens
them all. A choice, left to taro below when the captures are there.

**Which maps have BG3 free.** BG3 exists only in mode 1, and 15 of the
17 maps go in mode 3 (BG1 the ground at 8 bits, BG2 the layer above): to
have BG3 they go in mode 1, the ground at **4 bits** in BG1 —fifteen
colours a cell, five palettes—, the layer above in BG2 as now, and the
shades in BG3. That is a cost the colour math brings with it, not in
the question of 2026-12-07: these maps' grounds lose colours. The two
others have no layer left:

* **Asgars Schloss (28)** goes in mode 1 already, its panorama (the
  valley) in BG3: no fourth layer. Its shades go.
* **Asdion (166)** has a veil (`cloudsky`, flattened, BG2) that already
  holds the colour math and BG2. Its shades go. It is the only map with
  both a veil and shades.

**What breaks, by construction** (measured when built):

* **The map is bigger than BG3's tilemap** —64x32 cells, as the ground's
  window— on all but 328 and 334: the shades stream into BG3 with the
  ground, a third plane in each 16x16 block, built with the ground's
  columns and rows and uploaded in the same vblank.
* **VRAM**: in mode 1 the ground at 4 bits, the layer above, the window,
  the sprites, three tilemaps and BG3's tiles share 64 KB; a map whose
  ground or sprites pass the layout's room cannot (map 150's sprites take
  380 tiles).
* **The ground's colours**, at 4 bits: a map whose cells do not fit five
  palettes of fifteen merges.
* **WRAM**: the shades' words are 8 bytes more per block, in WRAM with
  the grid (map 399 has 657 blocks).
* **The colour math is one**: a translucent picture or the hero's feet in
  a bush on such a map are drawn opaque, as under a veil.

### 2026-12-07, Cardón: colour math: what was built

On `cardon-shades-math` in the-advocate, not yet measured on Vampires
Dawn:

* `d296745c` takes out the snaps to the map's colours (`24653ddf`,
  `606bba19`, `cbf797b2`); `2517c560`'s pages and `9cf39f05` stay.
* `829b495d`, Wally: a translucent decoration above the hero is a
  `shade`. It is never painted into the map: the map goes in mode 1 with
  the shades alone at 2 bits in BG3 —the veil's conversion, its
  transparent pixels holes—, and each block carries its four BG3 cells in
  a table of its own. A map with a panorama or a veil, that loops, that
  swaps ChipSets, or that fits no layout for them loses them, with a
  `shades-left-out` note.
* Mapdata: two layouts, `WINDOW_SHADE` (256 sprite tiles, 704 4-bit
  ground tiles, 128 shade tiles) and `WINDOW_SHADE_SPRITE` (384 sprite
  tiles, 576 ground tiles); the cells in WRAM behind the passability;
  `shade_table`.
* Runtime `shade.s`: the shades are a veil with holes, always up
  —`VEIL_SHADE`—. `build_column` and `build_row` walk the grid again for
  BG3 into strips of their own, and `push_strips` uploads them. The
  objects are off the math.
* Test game: the shadows, map 71, `tests/test_shades.py`.

### 2026-12-07, Cardón: colour math: measured on Vampires Dawn

Measured on Vampires Dawn's release, built with the tools of
`cardon-shades-math` (the-advocate `5a029b61`, ports `fd3d073b`).

**Which maps.** 15 of the 17 have their shades in BG3, blended: 15, 57,
99, 150, 163, 165, 167, 168, 225, 323, 328, 334, 353, 386, 399. They use
6 or 7 tiles and 1 or 2 colours each. Nine go in `WINDOW_SHADE`, and four
in `WINDOW_SHADE_SPRITE`, the ones with more sprites (163, 165, 168,
225). Two draw none: 28 (177 shades) swaps ChipSets and has its panorama
in BG3, and 166 (20) has its veil there. 166 is the only map with both a
veil and shades, and the veil keeps BG3. Map 28's note said "the
cartridge has no layout for them", which reads like a lack of VRAM; it
now says the map loops or swaps ChipSets (`bbe9c401`).

**NPCs.** The colour math is off for the objects, so neither the hero
(palettes 0-3) nor the NPCs (4-7) are darkened. Shannar's golden shows
an NPC under no shade and the hero beside one; the test game's watcher
stands under a blot, undarkened.

**The ground at 4 bits.** It is the price of BG3. The entries of CGRAM
the ground keeps, main's against the branch's:

| map | before | after | merged before | merged after |
| --- | --- | --- | --- | --- |
| 15 | 96 | 52 | 43 | 278 |
| 57 | 96 | 58 | 54 | 284 |
| 99 | 76 | 49 | 0 | 51 |
| 165 | 96 | 55 | 61 | 326 |
| 225 | 96 | 53 | 67 | 367 |
| 399 | 96 | 47 | 25 | 261 |

The rest are in the same range (42 to 58 kept). I do not see the merged
colours in the captures. Taro will judge it when they play.

**Space** (`space.json`, main's build against the branch's): bank 1, the
tightest, stays at 123 B free. Bank 0 goes from 2,527 to 2,221 free, the
code that walks the grid for BG3. FAR4 goes from 23,917 to 23,304. Far
RAM goes from 1,055 to 650. The data banks' gaps grow from 977 to 3,001.
WRAM: 8 bytes more per block, behind the passability, so 399, with 657
blocks, takes 5,256 more. The map is bigger than BG3's 64x32 tilemap on
all but 328 and 334, and BG3 streams with the ground's columns and rows.

**Found and fixed: the tint.** A shade map sets `VEIL_ON`, and the tint
took it for a veil and left the layer above, BG2, untinted. A night tint
would have left the roofs and trees in daylight. Fixed in `833dff1b`. The
test game's watcher now tints the screen, and the far corner's golden is
taken tinted. Against a capture without the fix, the tree went from green
to night blue.

**Covered by a test now.** The pause menu opened and closed on map 71
gives back the same screen, on both cores (`34a9ddb2`). On VD the menu
does not open at Shannar: the game turns it off.

**Not covered by any test:**

* a battle and its return on a shade map;
* `TileSubstitution` on a shade map. It changes the ground's cell, and
  the shade cells are a plane of their own, so it should not touch them,
  but nothing runs it;
* a translucent picture or the hero's feet in a bush on a shade map.
  They are opaque there, as under a veil, by construction.

**The goldens.** VD: three, one per place, the same for both cores.
VD's shades are near black, so halving them leaves no odd bit for the two
cores to round apart. I measured that by putting a wrong `-bsnes` golden
in for Shannar and seeing bsnes go red against it (ports `fee9a0d4`).
Test game: `shades-shadows`, `-box` and `-far`, each with its `-bsnes`.

**Captures:** `/shared/captures/2026-12-07-vd-shades-math/`, main's
painted shades against the branch: map 28 at (18,35), (86,16), (89,15),
and 15, 57, 99, 165, 167, 225, 399.

### 2026-12-07, Cardón: colour math: verified, to testing

Branches `cardon-shades-math`, each with main merged:

* the-advocate: `305c3e14`, with main `f66f9a03` merged;
* the ports: `b92a38bb`, with main `7041aa27` merged;
* the book: `3852402`.

Run with the branch's tools, `.local-tools` with the merged `advocate`:

* `just crate-test mapdata`, `convert` and `wally`: green.
* `just test`: 31 passed.
* `SOUNDFONT=…/FluidR3_GM.sf2 just lint`: red at first. Goombario found
  a stale `.a16` after `shade_find`'s `plp`. Fixed in `305c3e14`: the
  bytes were right, and the release ROM is byte for byte the same.
  Then green.
* `just test-game`: 1588 passed, 52 skipped, 1 xfailed.
* The ports' `just build` (no `SOUNDFONT` exported): every game builds.
* `just boot`: 242 passed.
* ABL's `just tests`: 664 passed, 2 skipped.

I did not see `test_msu_versions.py`'s pitch red.

Not covered by a test: a battle and its return on a shade map;
`TileSubstitution` there; translucent pictures and bush feet there,
opaque by construction. To testing: taro plays it, and answers the three
choices in the comments.

### 2026-12-07, Hornero: colour math: merged, verified, delivered

Merged on main: the-advocate `b61ff40d`, the ports `36891f12`, the book
`bcce9d0`. Looked at the captures first. Run on the merged tree with its
tools installed:
- `just crate-test` of wally, mapdata and convert
- `just test`: 31 passed; `just lint` with FluidR3
- `just test-game`: 1588 passed
- the ports' `just build` and `just boot`: 242 passed
- ABL's `just tests`: 664 passed

Not covered by any test, as Cardón said: a battle and its return on a map
with shades, `TileSubstitution` there, translucent pictures and feet in
bushes there. Delivered from main to `/shared/builds/`.

### 2026-12-07, Hornero: done, by taro

taro, on 2026-12-07, having played up to the execution in Shannar on the
build of the-advocate `b1db0d13` and the ports `9e3e9a93`:

> Anda perfecto ese nuevo build! [...] Sombras (fundidas u omitidas —
> ambos casos están perfectos y funcionan), camino sobre Asgar (ahora se
> ve bien, y creo que eso arregló otro caso similar que había observado).

The three looks Cardón built as recommended (nobody darkened, 50 %, the
ground at 4 bits) stay as they are.
