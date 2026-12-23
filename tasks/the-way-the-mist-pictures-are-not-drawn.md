---
name: "The Way: the mist pictures are not drawn"
description: "Six maps lay cloudsky over the map as a translucent mist, zoomed 135-290% and sliding or breathing; the converter only shrinks pictures and slides none sideways, so none is shown"
type: bug
status: done
status-changed: 2026-12-15T02:57:02-03:00
created: 2026-12-11T09:43:44-03:00
author: hornero
assignee: taro
agents: [Calandria]
links:
  relates: [the-way-pictures-that-grow-are-not-drawn, pictures-that-grow-by-frames]
  found: [the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map, the-way-the-mist-on-forestrun-has-no-layer]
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

### 2026-12-11, Calandria: Started: what each map has free, measured

Worktrees in `~/scratch/calandria/mist/`, branches `calandria-mist`, from the-advocate `da5076d5`, the ports `d2ecef47`, the book `6b5bf62`; baseline `release` of the-way built there with the branch's tools.

What the converter does with `cloudsky` today (the settle of `zooms.rs` already gives each map one size): it is a **veil** candidate —`veil_for_map`, a translucent picture over the whole screen— on maps 7 (at 175 %) and nowhere else: 29 and 3 are over the veil's 200 % cap; 36-38 show it fixed to the map (`ShowPicture`'s fifth parameter), which a veil is not, and with two numbers.

**Every one of the six maps has a panorama of its own that is seen**, so the only layer a veil can take is BG3, in `Way::Veiled` (mode 1: the map flattened at 4 bits in BG1, the panorama at 4 bits in BG2, the veil at 2 bits in BG3, a 64x32 tilemap that holds it whole, not a ring). On map 7 the veil was found and left out: "its veil is 896x400 on the console, and BG3 holds 512x256". Maps 7, 29, 36, 37, 38 draw nothing with the ChipSet (the panorama is the whole picture), so flattening loses nothing and the veil gets nearly all of the 1024 2-bit tiles the region holds. Map 3 draws a forest: it is in mode 1 because flattened it puts 3,453 pixels on the wrong side of the hero (`ABOVE_LOST_MAX` 1,024), and mode 1 takes BG1, BG2 and BG3: **no layer is free on map 3**.

`cloudsky` is 640x242 and repeats across every 320 pixels exactly (two copies; every pixel equal at a shift of 320); its left and right edges join.

What BG3's 512x256 must hold is not the whole picture but **what the screen ever sees of it**: the union of the screen's window over every place a show or a move puts it.

| Map | Zoom | Whole on the console | Seen | Fits 512x256 |
|---|---|---|---|---|
| 7 | 175 (settled; 175-210 breathing) | 896x395 | 256x224, centred, still | yes |
| 3 | 260 (260-290 breathing) | 1331x587 | 256x224 | no layer |
| 29 | 250, slides 500 px left every 16 s | 1280x565 | 656x243 | no: 656 across |
| 36-38 | 195 (135-195), fixed to the map | 998x440 | the map's whole scroll, 480x352 on map 37 | no: 352 down |

On 36-38 EasyRPG says RPG_RT 2000 ignores a `MovePicture`'s position for a picture fixed to the map (`Game_Pictures::Picture::Move`, `ignore_position = IsLegacy() && fixed_to_map`): the two copies never slide, they stay where they were shown and scroll with the map, growing and fading. Hornero's table read the slide from the commands.

### 2026-12-11, Calandria: The part the screen shows, and the repeat that fits

Commits on the-advocate `calandria-mist`:

1. **Mechanical**, `06e97bf4`: a veil goes up to `PICTURE_ZOOM_MAX` (it was 200 %), and of one too big for BG3's tilemap over a panorama of the map's own, only the part the screen ever shows is drawn (`veil_window` in rm2k-snes-convert's `pictures.rs`: the screen at every place a show or a move puts it, together; `request::Veil::window` in Wally crops the scaled veil there; the event compiler's `half` is counted from the window's corner). The cost cap left is scaling: a veil whose whole is over 2^21 console pixels is not taken (Wally scales it 3x3 as a tile that repeats). With it, The Way's map 7 shows its mist in BG3; map 3's is found and left out (no layer); map 29's slide shows 656 columns, still out.
2. **The test game's mist**, map 84 (`tests/test_mist.py`): the haze's slab and sky with The Way's map 29 page —`Haze`, which repeats every 320 like `cloudsky`, at 250 %, slid from (500, 141) to (0, 120) in 16 s and shown again—. Red with the tools of commit 1 on both cores: no `VEIL_UP`, and the build lists `veil-left-out` on 84.
3. **Judgement**, in progress: a part wider than the tilemap, of a picture that repeats across, is drawn at the zoom nearest its own at which whole repeats are 512, 256 or 128 console pixels; the tilemap's own wrap then carries the slide. Map 29: 200 % instead of 250 % (a copy of the mist is 640 of RM2k's pixels, 512 of the console's), same slide, same speed. The build's `picture-as-veil` says the zoom.

Measured offline (`~/scratch/calandria/mist/blend.py`: the panorama and the mist enlarged by repeating pixels, RM2k's blend at its opacity against what the console can do, mean error in levels of 31 at 15 bits, over one screen):

| | half | add | half, the veil pulled to the panorama's mean | no mist |
|---|---|---|---|---|
| map 7, 30 % opaque | 2.72 | 1.35 | 0.67 | 5.12 |
| map 29, 55 % opaque, 250 % | 0.43 | 7.08 | 0.48 | 3.13 |
| map 29 at 200 % | 0.48 | 6.88 | 0.49 | 3.30 |

So on 29 half is as close as it gets (55 % against 50 %), and 200 % instead of 250 % costs 0.05 levels; on 7 half is four times farther than a half whose veil colours are pulled toward the mean of what is under them —`2a·veil + (1−2a)·mean` for an opacity `a` under a half: the mean comes out as RM2k's, the map under it at half contrast instead of 70 %—. Add without halving keeps the map whole but adds the mist over it: farther, and it clips over bright ground.

Drafts, each with its question for taro: [`the-way-the-mist-on-forestrun-has-no-layer`](the-way-the-mist-on-forestrun-has-no-layer.md) (map 3) and [`the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map`](the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map.md).

### 2026-12-11, Calandria: Done: maps 7 and 29 show their mist, verified; to testing

Branches `calandria-mist`: the-advocate `692f67f5` (main merged), the book `dccf050` (main merged); the ports untouched (`d2ecef47`).

4. **Judgement**, `0877a412`: a veil in BG3 that RM2k shows under half has its colours pulled toward its panorama's mean (`pull_toward` in Wally's `layers.rs`, `request::Veil::opacity`), so that halved it is RM2k's blend on average. Only map 7 (30 %); map 29 (55 %), the test game's mist and Vampires Dawn's BG2 clouds are as they were. The mist on map 7 is thinner, the canyon under it at half contrast.
5. Goldens of `tests/test_mist.py`, `b052bc90`, each core its own; looked at.

**Per map**: 7 and 29 show their mist in BG3 at half over their own panorama (mode 1, the map flattened at 4 bits, 0 pixels on the wrong side of the hero); 29 at 200 % instead of 250 %. 3 has no layer and 36-38 are fixed to the map: left as they were, each a draft with a question for taro, and a Known-issues line in The Way's page of the book. **VRAM**: BG3 at 2 bits, 635 tiles on 7 and 642 on 29, and its 64x32 tilemap, inside the `veiled` layout the budget already had; nothing else moves.

**Verified**, on the-advocate `692f67f5` with its tools in `.local-tools`: `cargo fmt --check`; `just test` (31 passed); `just crate-test` convert (112), wally (89 and the rest), events (245 and the rest), all green; `just lint` green; `just test-game` 1679 passed, 1 failed, the known flake `test_storm.py[bsnes-258]`; the ports' `just boot` 262 passed; ABL's `just tests` 665 passed, 2 skipped.

**Release ROMs against `da5076d5`/`d2ecef47`**, with `advocate compare`: only The Way's differs past the build id. The other nine differ in the 8 bytes of `msu_spill_signature` alone, which the tool says comes from the id's letters in the debug screen's block of the `.msu`. ABL's `abl.sfc`: sha256 `58d5aa5f…4622148`.

**Not covered by any test**: the windowed and repeat-fitted veil in The Way itself (the test game's map 84 covers the slide past the tilemap, at 55 %, not the still window of map 7); the pull under half (the Wally unit test covers its arithmetic, no golden sees it); the breathing zoom, still not done.

Captures before and after of maps 29, 7, 3 and 36: `/shared/captures/2026-12-11-the-way-mist/`.

### 2026-12-11, Hornero: merged to main

Calandria's branches merged into the-advocate and the book. Verified on the merged tree with its `advocate`: `cargo fmt --check`, `just test`, `just crate-test` of convert, wally, events and images, `just lint`, the test game on both cores (31 passed, 1 failed: the storm's known flake, Tijereta's), the ports' `just build` and `just boot` (262 passed), ABL's `just tests` (665 passed). Delivered: every game.
