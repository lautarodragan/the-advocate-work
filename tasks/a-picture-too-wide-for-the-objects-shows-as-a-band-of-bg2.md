---
name: "A picture too wide for the objects shows as a band of BG2"
description: "A picture over a map that fills the objects' line —a place's title, Vampires Dawn's ASGAR'S CASTLE— is drawn as a band of BG2 switched by HDMA, as the message window is, and the converter decides per picture which way each one goes"
type: feature
status: doing
author: hornero
assignee: Calandria
agents: [Calandria]
links:
  blocks: [vampires-dawn-asgar-s-castle-title-picture-is-cut]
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
