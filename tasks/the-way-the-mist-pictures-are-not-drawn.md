---
name: "The Way: the mist pictures are not drawn"
description: "Six maps lay cloudsky over the map as a translucent mist, zoomed 135-290% and sliding or breathing; the converter only shrinks pictures and slides none sideways, so none is shown"
type: bug
status: doing
author: hornero
assignee: calandria
agents: [Calandria]
links:
  relates: [the-way-pictures-that-grow-are-not-drawn, pictures-that-grow-by-frames]
---

Reported by taro on 2026-12-11, on map 29 (MistyGreen), the intro map
that says "Wanderers... All who exist are wanderers". Measured by Hornero
on the-advocate `d2e6c40e` and the ports `5ba72754`.

> En uno de los mapas del comienzo de The Way, en el original se mueven niebla y piso por separados. En el nuestro parece que aplanamos ambos en bg2, junto al texto, y bg1 no se usa (está 100% negro).
>
> Es el mapa de la intro que dice "Wanderes... all who exist are wanderers". Creo que es MistyGreen (29). El mapa en sí ya tiene "horneado" un efecto de nubes/niebla en el original, pero también hace un ShowPicture. EV0001 hace el ShowText, EV0002 hace un Loop que muestra la imagen y la mueve.
>
> En realidad no sé si nosotros estamos horneando ese ShowPicture o me confunde el horneado original y no estamos haciendo el ShowPicture en absoluto. Sospecho que no lo mostramos.

**What is seen**: the port shows no picture on map 29. What is seen there is
the parallax, `E1IntroMap3`, which already has mist painted into it. The
moving mist over it, `cloudsky` (640x242), is missing. The `release`'s
`degradations.json` says so: `picture 1 "cloudsky" is not shown here`,
plus `the move of picture 1 is not done`.

**Why**: the converter shrinks pictures but never enlarges them
(`background.rs` and `show_picture.rs` in rm2k-snes-images: "only
shrinking is done"). A picture drawn as a background layer is cut to the
width of the screen: "nothing here scrolls a picture across". Every use
of `cloudsky` is zoomed over 100%:

| Map | What the event does |
|---|---|
| 29 MistyGreen | In a `Loop`: `ShowPicture` at (500, 141), 250%, 45% transparent; `MovePicture` to (0, 120) over 16 s; `Wait` 16 s. RM2k shows the picture anew on each `ShowPicture`, so on every lap it jumps back to (500, 141) and slides left about 500 px. |
| 3 ForestRun, 7 E1M9SUB-Edge | Shown centred at 260% / 195%, 70% transparent; the loop breathes the zoom (260↔290, 175↔210) every 3 s. |
| 36 E1Map6, 37 E1Map7, 38 E1Map8 | Two copies, pictures 4 and 5, at 135-195% and 75% transparent, fixed to the map. They take turns sliding from x=360 to 160 over 20 s, and fade between 75% and 100% transparent. |

**Reproduce**: `just build` in `the-way/`, then look at
`build/release/degradations.json`, subject `cloudsky`.

## Comments

### 2026-12-11, Hornero: a question for taro

`cloudsky` is The Way's mist, laid over six maps: 29, plus 3, 7, 36, 37
and 38, three of which are maps where you play. It is always enlarged,
translucent and moving, and the console shows none of it today. Which
way?

1. **A translucent layer that slides**: the picture is enlarged once
   when converting, at the zoom it is shown at, and drawn on a free
   background layer with colour math. The slide becomes that layer's
   scroll. What is lost: the zoom's breathing on maps 3 and 7, the fade
   between the two copies on 36-38 (one copy, at one transparency), and
   exact transparency (the console blends at half or adds, so 45% and
   70-75% become one of those). Work in the converter and the runtime;
   it costs VRAM and the layer.
2. **Translucent and still**: enlarged, and shown at its first position
   without moving. Converter work only, plus setting up the colour math.
   The mist is seen, frozen.
3. **Left as it is**: the painted mist of the parallax stays, and the
   moving mist does not.

I recommend **1**: on map 29 the slide is the whole effect, and the layer
is free there. How much fits on 36-38, which also have a map to draw, is
the first thing to measure. Enlarging when converting also fixes the
"only shrinking" for any picture whose zoom does not change, which
helps [`the-way-pictures-that-grow-are-not-drawn`](the-way-pictures-that-grow-are-not-drawn.md)
if you pick its option 1.

### 2026-12-11, taro: a comment

> (1)

### 2026-12-11, hornero: Option 1

Option 1, then: an enlarged, translucent layer that slides. It goes to
`todo`. It shares "enlarge when converting" with
`the-way-pictures-that-grow-are-not-drawn`, which is being done now, so
it starts after that one merges.

## Log

### 2026-12-11, hornero: Opened by Hornero from taro's report

Measured in the-way's `release` `degradations.json` and the maps' `data/`. The question is in the comments.

### 2026-12-11, hornero: taro chose; status set by Hornero

taro's answer is in the comments; status follows it.

### 2026-12-11, Hornero: taken for Calandria

taro, in the chat:

> Dale, lanzalos.

Launched Calandria, from the-advocate `da5076d5`, the ports `d2ecef47`, the book `6b5bf62`.
