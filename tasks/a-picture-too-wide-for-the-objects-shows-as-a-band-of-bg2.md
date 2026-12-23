---
name: "A picture too wide for the objects shows as a band of BG2"
description: "A picture over a map that fills the objects' line —a place's title, Vampires Dawn's ASGAR'S CASTLE— is drawn as a band of BG2 switched by HDMA, as the message window is, and the converter decides per picture which way each one goes"
type: feature
status: done
status-changed: 2026-12-15T02:45:05-03:00
created: 2026-12-08T17:01:11-03:00
author: hornero
assignee: hornero
agents: [Calandria]
links:
  blocks: [vampires-dawn-asgar-s-castle-title-picture-is-cut]
  found: [a-common-event-s-move-of-a-band-s-picture-is-not-seen, a-title-the-vram-cannot-hold-is-not-drawn, the-camera-moving-under-a-band-has-no-case, the-characters-show-in-front-of-a-band]
---

taro, on 2026-12-08, about the castle's title
([`vampires-dawn-asgar-s-castle-title-picture-is-cut`](vampires-dawn-asgar-s-castle-title-picture-is-cut.md)):

> sumar otra capa de bg es una opción, pero sería solo mientras dura la
> imagen, que se ve una sola vez
>
> agregar backgrounds cuesta colores, y no tiene sentido perder colores
> _para siempre_ por una imagen que se muestra una vez, y algunos mapas no
> tienen capas disponibles
>
> mostrar el nombre de la ciudad o pueblo la primera vez que se ingresa es
> un patrón común en RPGs. creo que es un patrón que amerita una solución
> a medida.

And, choosing (d) and (g) of that task's comments:

> ohhh sí! me agrada (d)! me parece bien tu sugerencia: d+g. [...] tal
> vez mediría qué imágenes caerían en este grupo, y también listaría
> todas las imágenes de Vampires Dawn que de usan para esta
> funcionalidad, por si alguna queda afuera.

## What

- **(d) The band.** On the picture's lines HDMA points BG2 at a tilemap of
  its own, pinned to the screen; on the others BG2 is still the layer
  above, with the camera. As the message window already does
  (`build_hdma` in `runtime/messages.s`). Its palette goes up while it
  shows and comes back after: no colour is lost for good. The map keeps
  scrolling and the hero keeps moving. With the camera at rest —on the
  16-pixel grid— the band carries a copy of the layer above's cells and
  only the cells with ink are replaced; while the camera moves the band
  loses the layer above on its lines, as a message without a background
  does. A message at the same time shares the tables; if they overlap,
  the message wins.
- **(g) The converter routes.** It knows each picture's slivers per line
  when it builds: past a threshold, the band; covering the screen, the big
  picture in mode 1; otherwise objects, as today. And the build says
  which went where.

The fade is taro's to choose (additive glow from black, a 50% step,
mosaic, a cut): the first version picks one and says which.

## Comments

### 2026-12-08, Calandria: a question for taro: how a band fades

How a band fades. RM2k fades a picture smoothly; Vampires Dawn's titles
fade in and out over two seconds each. The band is BG2, and the
console's colour math, which the objects' fade uses, is
`pic_blend`'s, so a smooth fade is not free. The options:

- **(a) A cut** —what is built—: hidden until the fade passes the
  objects' half step, 76, shown from there. The title appears a little
  over a second into its fade-in and goes half a second into its
  fade-out. Costs nothing.
- **(b) A glow from black**: the band's palette written dimmer each frame
  —its fifteen colours scaled to the transparency—, so it rises out of
  black rather than out of the map. Some 30 bytes of CGRAM a frame, which
  it already writes; a few hundred bytes of code. Over the dark castle
  walls it looks close to RM2k; over a bright map, the letters go
  through black.
- **(c) A 50 % step**: shown half-transparent between, say, 25 and 75,
  with colour math on BG2 on the band's lines (HDMA on CGADSUB). It
  competes with what the objects' fade and the face use of colour math.
- **(d) Mosaic**: the band's lines in mosaic while it fades. Changes what
  is seen the most; RM2k has nothing like it.

Recommendation: **(b)**, if the cut looks abrupt in play: it is the one
that follows the fade's curve without touching colour math. Until taro
says, the cut stays.

### 2026-12-15, taro: an answer: (a)

> (a)

### 2026-12-15, Hornero: Already so

(a) is what is built: the cut stays, and nothing changes. Close it when the titles look right to you in play.

## Log

### 2026-12-08, Hornero: taken for Calandria

Taken for Calandria from the-advocate 8f8f64d1, the ports 70aa5ee7, the docs 1bf7f35. First the measure taro asked for —which pictures of every port fall in the band, and every Vampires Dawn picture this is for— then the feature.

### 2026-12-08, Calandria: the measure: which pictures go to the band

Measured on the-advocate `8f8f64d1` and the ports `70aa5ee7`, every port's
`release` cartridge built again with an `advocate` that printed, for each
picture `for_map` cuts —before Wally keeps or drops it— its widest line in
slivers, its objects on that line, its inked 8x8 cells and distinct ones;
and for each map its layout and what it spends. The instrument is not
committed; the scripts are in `~/scratch/calandria/band/measure/`
(`analyse.py`, `cmds.py`, `msgs.py`), the raw lines in `<game>.err`.

#### The threshold: more than 18 slivers

A line holds 34 slivers and the characters take 4 each (a 32x32 object; the
castle's line was the hero and two doors, 12). A picture past 18 leaves
fewer than 16, room for fewer than four characters on its lines. Vampires
Dawn's place titles fall from 12 to 32, and the ones that are dropped today
(Shannar's 20, Klennar's 20, the ice forest's 20) fall past 18 —at 22 they
would stay objects, and stay dropped—. Lower, at 16, Sunset Over Imdahl's
menus and half of Vampires Dawn's short titles come in for no gain.

#### Which way (g) routes, besides the slivers

A picture past 18 goes to the band only if it is a screen picture placed by
constants, never moved to another place or zoom —its moves change only
transparency or tone—, a map's own —not a common event's, for now—, on a
map whose BG2 is the layer above (the six window layouts and the two
shade ones: not a panorama in BG2, not painted, not a veil), with no
`ShowMessage` in its page while it is up, and if its tiles, added to the
layer above's, still leave the map a layout. Desert Nightmare has
`ShowWindow`, which takes the same rows of the window's tilemap: none of
its pictures goes. The rest stays objects as today.

| game | past 18 | band | stays objects: why |
|---|---|---|---|
| A Blurred Line | 3 | 3 (maps 4, 81, 295: "1 year previously" and the two like it) | — |
| The Book of Three | 9 | 3 (credits 1, 2, 4) | map 69: tiles; map 72: the four quotes together do not fit, `theend` zoomed |
| Desert Nightmare | 2 | 0 | painted maps, a message while up, ShowWindow |
| Dooms 2 | 0 | — | — |
| El Dorado | 1 | 1 (map 4, a book page, dropped today) | — |
| Frozen World | 8 | 0 | map 10: the three together do not fit; 142, 147 zoomed; 150 moved |
| Sunset Over Imdahl | ~370 (the menu on every map) | 0 | painted maps; common events'; map 11: they do not fit together |
| Vampires Dawn | 79 | 11 | below |
| Zounds | 31 | 2 (map 136's two menu faces) | the signs (`sign`, 32) are read with a message over them; the bars move; common events' |

#### Vampires Dawn: every picture this is for

The place titles are one pattern: picture 20 (1 on the castle), 300x100 at
(160, 120), 240x93 on the console at (8, 65), shown at 100 % transparency,
moved to 0 % in 2 s with a wait, to 100 % in 2 s with a wait, erased. Every
title, its widest line and where it goes:

| map | event | picture | slivers | route |
|---|---|---|---|---|
| 6, 239 | EV0123 | klennar | 20 | band, palette 0 (dropped today: VRAM) |
| 56 | EV0017 | Asgschloss | 32 | band, a free BG palette; WINDOW to WINDOW_ABOVE |
| 99 | EV0032 | Melsan | 16 | objects |
| 126 | EV0052 | Tranak | 29 | band, palette 0 (dropped today: VRAM) |
| 141 | — | Limm | 12 | objects |
| 150 | EV0063 | shannar | 20 | band, a free BG palette (dropped today: VRAM) |
| 161 | EV0024 | Lombar | 17 | objects |
| 163, 165, 167, 168, 225 | — | Herlis, Uruya, Iranis, Esrik, Asran | 12–13 | objects |
| 164, 166, 169, 170 | EV0006, EV0028, EV0015, EV0002 | Thessa, Asdion, Isthar, Tradan | 16 | objects |
| 179 | EV0027 | Schattenw | 32 | objects: panorama in BG2 (dropped today: VRAM) |
| 202 | EV0007 | Aturm | 32 | band, palette 0 |
| 320 | EV0007 | schattenschr | 32 | objects: panorama in BG2 |
| 321 | EV0003 | erdeschrein | 25 | band, palette 0 (dropped today: VRAM) |
| 332 | EV0001 | lichtschr | 25 | objects: panorama in BG2 |
| 347 | EV0008 | luftschrein | 20 | objects: panorama in BG2 |
| 352 | EV0005 | feuerschr | 21 | objects: panorama in BG2 |
| 356 | EV0010 | wasserschr | 28 | band, a free BG palette |
| 386 | — | strand | 12 | objects |
| 399 | EV0020 | eiswald | 20 | band, a free BG palette (dropped today: VRAM) |
| 404 | EV0270 | pyamide | 17 | objects |

And the same pattern for text, not places:

| map | event | pictures | slivers | route |
|---|---|---|---|---|
| 88 | EV0003 | untot, verspottet | 25, 20 | band, palette 0 (dropped today: palettes) |
| 88 | EV0003 | wieviel | 27 | objects: moved (dropped today) |
| 88 | EV0003 | Geboren | 17 | objects |
| 9 (the intro) | EV0049 | Esist, dasblut, wurde, boese, ewigk, Marlex, Vampires, Einspiel, doch | 15–29 | objects: together 616 tiles, no layout (dropped today) |
| 10 | EV0022 | wasist, wasist2, darfman | 20–22 | objects: veil in mode 1 (dropped today) |
| 1, 27 (credits) | EV0073, EV0012 | ende31–36, Ende21–28 | 12–32 | objects: panorama in BG2 (dropped today) |
| 69, 241, 249 (credits) | EV0001, EV0032, EV0010 | Dankan… theend, ende11–14, ende41–47 | 19–32 | objects: together they do not fit (dropped today); one at a time they would on 69 and 241 |
| 87 | — | menugesicht, aufgaben, aufgaben2 | 20 | objects: no layout (dropped today: palettes) |
| 94, 455 | EV0063, 68, 70 | the spells' `*spruch1` | 24 | objects: zoomed (dropped today) |
| common events 3, 26–28, 43, 44 | — | church1, church2, dracula41, Dracula4, kampfmusik… | 20–28 | objects: a common event's |

**Within a few slivers, staying objects**: the titles at 16–17 —Melsan,
Lombar, Thessa, Asdion, Isthar, Tradan, pyamide— leave 17 or 18, four
characters; a fifth on their lines (y 65 to 158, where the hero walks)
cuts them. Map 88's `Geboren` (17), map 9's `boese` (15), and the spell
menu's `HLTod` and `schattenma` (17) on maps 94 and 455 too.

#### VRAM, per layout

The band needs its tiles where BG2 reaches —1024 4bpp tiles from its base,
which wraps at 32K words— and a tilemap of its rows. **The tilemap is free
in every layout**: rows 20 to 31 of the window's own tilemap, past the
message's two planes, as `ShowWindow` uses them: twelve rows, and no
picture routed to the band inks more than 7 (8 on the screen's grid). A
picture that inks more than 12 rows stays objects. For the tiles:

| layout | BG2 base | the layer above | sprite tiles BG2 reaches |
|---|---|---|---|
| WINDOW, WINDOW_BG, WINDOW_SPRITE, WINDOW_BOTH, WINDOW_BG_CEILING | $6000 | 128 | all of them (from $0000, BG2 index 512 on) |
| WINDOW_ABOVE, WINDOW_SHADE | $5000 | 256 | the first 256 (index 768 on) |
| WINDOW_SHADE_SPRITE | $5000 | 128 | the first 256 |
| the panorama, painted and veil layouts | BG2 is the panorama or the window alone | — | — |

The sprite tail is shared with the message arrow, the gold window, the
common events' sets and the slot cache. So the band's tiles go **with the
layer above's**, loaded with the map, in the same bank: the layout is then
chosen for them too, and a map whose tiles no longer fit loses the band,
never its ground. A title takes 55 to 139 tiles (the castle's 116, 3.7 KB);
with them the castle goes from WINDOW to WINDOW_ABOVE —54 + 116 above tiles,
its sprites from 256 to 128 without the title's objects—. Measured per
map in `t18.txt`: every Vampires Dawn title above fits on its map.

#### Palettes

Most maps leave no BG palette: Vampires Dawn's are at 96 of 96 colours on
almost every title map. Free on maps 56, 150, 356 and 399, and on A Blurred
Line's and Zounds' band maps. Elsewhere the band takes **palette 0, the
message window's**: entries 1 to 15 are the window's alone —BG1 starts at
16—, so with no window up nothing else changes. A window that opens while
the band is up needs them back: there the message wins whole, not only on
the lines they share. None of the pictures routed has a message in its
page while it is up; another event's could.

#### The fade

Every title fades the same way: `ShowPicture` at 100 % transparency,
`MovePicture` to 0 % over 2 s (map 9's intro over 4, map 69's credits
over 5), and back to 100 % over 2 s. As objects today that is three steps:
hidden from 76 up, half from 25, opaque under 25.

### 2026-12-08, Calandria: the band: where its tiles and colours go

Three turns from what the measure planned, each for a reason the code
showed:

- **The band's tiles are the map's sprite tiles, not the layer above's.**
  BG2 reaches the sprite bank past its base, which wraps at 32K words: with
  BG2 at `$6000` (the window layouts) every sprite tile, from BG2's tile
  512; at `$5000` the first 256. So the converter cuts a band's picture on
  the screen's grid into 8x8 cells of the sprite bank, where its objects
  went, and nothing in Wally or the layouts changes. What that costs: the
  titles dropped today for VRAM (Tranak, Klennar, Shannar, the earth
  shrine, the ice forest) stay dropped —their tiles did not fit as objects
  and do not as cells—; with the layer above's tiles they might. A draft.
- **The palette is chosen per map.** `CGRAM_BASE` is 16 only in Vampires
  Dawn, Zounds, Desert Nightmare and Dooms 2; A Blurred Line's and The Book
  of Three's are 13, El Dorado's 9, Frozen World's 8, Sunset's 15, so there
  palette 0 is partly the map's. A band takes the first background palette
  past the map's colours if the layer above's leave it, or else palette 0
  only where the window leaves it all fifteen entries; a map with neither
  stops the conversion, which no port does.
- **A band takes no sprite palette**: it is routed before the pictures'
  palettes are shared, and keeps its own colours.

The fade, first version: **a cut at the objects' hidden step** —shown under
76, hidden from 76 up, no half step—. It costs no colour math, which
`pic_blend` owns for the objects, and with Vampires Dawn's two-second fades
the title appears a little over a second in and goes half a second into
the fade-out. The choice is taro's, asked in the comments.

### 2026-12-08, Calandria: the band built, beside the box

Built on the-advocate's `calandria-band`: `90da73c4` the band, `8d03f33c`
its two goldens; the book's `calandria-band`, `4326f1e`.

**"A message wins" undid the castle's title, so a box beside the band
shares the screen.** On Vampires Dawn's map 56 the title is event 17, a
parallel page —show, fade in, fade out, erase—, and it runs its whole
life, some 240 ticks, under Asgar's box from the autostart: with the
message winning, the band never showed, worse than the objects' cut
title. Now a band in a palette of its own (2 up: 0 is the window's, 1 a
face writes on the window's lines) whose lines are all above or below the
window's stays up: `msg_hdma_build` cuts the map's stretch around it
(`band_run`), with its own scroll, `hdma_ofs_band`, and its rows are made
one at a time in a 64-byte far buffer, since `text_buf` holds the line
being typed. A box over its lines, a band in palette 0, a choice and a big
picture still win. The converter still keeps as objects a picture talked
over in its own list: it cannot tell where that box goes.

Verified:

- test game, `tests/test_band.py`, snes9x and bsnes: a 256x40 banner
  centred, faded in, beside the box of common event 4 and alone after it,
  two goldens; red with the tools before the change (global `advocate`
  from `main`), where the banner did not fit the meadow's sprite palettes
  and every picture of the meadow was dropped.
- Vampires Dawn's release, map 56 with switch 42, both cores: the title up
  from tick 36 (transparency 69, past the cut at 76) to tick 211, the box
  up throughout, the two cores equal at 15 bits. Captures in
  `/shared/captures/2026-12-08-the-band-of-bg2/`.
- `cargo test` of rm2k-snes-mapdata and rm2k-snes-convert, with three new
  tests: the cut on the screen's grid, which pictures `Bands` allows, and
  the palette `band_words` picks or refuses.

What it costs on Vampires Dawn's release, against `main`: 24 B of bank 1
(57 left), some 1.7 KB of FAR4, 89 B of far RAM (519 left) and 4 of BSS
(26 left). The test game's lint cartridge has 27 B of bank 1 left.

Seen and not fixed, as drafts: the characters show in front of the band
(`the-characters-show-in-front-of-a-band`, also in Vampires Dawn's known
issues); the titles no map has room for stay dropped
(`a-title-the-vram-cannot-hold-is-not-drawn`, the same); no test moves the
camera under a band, nor has a box that wins
(`the-camera-moving-under-a-band-has-no-case`); a common event's moves are
not looked at (`a-common-event-s-move-of-a-band-s-picture-is-not-seen`).

### 2026-12-08, Calandria: the suite, the other ports, and bands only where palette 0 is whole

The whole test game on `90da73c4`: 1614 passed, 52 skipped, 2 failed —
`test_pictures.py` in both cores, which pins the slots of the meadow's
pictures, highest number first: the banner, number 20, took slot 0—.
`40bb4d8d` moves its slots up one, and both pass.

Building the other ports found what the band could not do: The Book of
Three's credits (maps 67, 68, 71) routed to a band on maps with no free
background palette, and the conversion stopped —main draws them as
objects—, and A Blurred Line's three captions (maps 4, 81, 295) went to
bands. Whether a map leaves a palette free is known only after its
pictures are cut, so `40bb4d8d` gives bands only to games whose window
leaves palette 0 whole, which a band falls back on: Vampires Dawn,
Zounds, Desert Nightmare, Dooms 2 and the test game. With it A Blurred
Line, The Book of Three and El Dorado build byte for byte main's ROMs
(`abl.sfc` sha256 `a46c3a8b…a628b`), so ABL's suite was not run; the test
game builds the same ROM its suite ran on; Vampires Dawn still routes 26
pictures to bands. Zounds, Desert Nightmare and Dooms 2 were not built.

Branches: the-advocate `calandria-band` (`b9888690`, `90da73c4`,
`8d03f33c`, `40bb4d8d`), the book `calandria-band` (`4326f1e`,
`cd3011a`); the ports untouched. `main` had not moved in either.

### 2026-12-08, Calandria: the bat's red door: a band's slot wrote a sprite palette

Merged with the-advocate's local main a26b0ebf (Hornero's merge of the band and a rustfmt over it). The ports' `test_vampires_dawn_bat_tileset` failed on it: the right door of map 56 red after the bat's swap. `pic_slot_palette` built a sprite palette for a band's slot from its `PIC_PAL`, a background palette with `PIC_BAND` in it, and the castle's title, shown at 100 on arrival, put its reds over the door's. `7599150a` leaves a band's slot alone there, as `pic_oam` and `pic_blend` do. The test is red with the local tools before it and green after.

Run with the merge's tools installed in `.local-tools`: `just lint` (rustfmt and clippy clean, Goombario green), the whole test game (1616 passed, its goldens unchanged by the fix), the ports' `just boot` (252 passed). Vampires Dawn's map 56 retaken on both cores, equal at 15 bits, in `/shared/captures/2026-12-08-the-band-of-bg2/`: my first captures had the red door too.
