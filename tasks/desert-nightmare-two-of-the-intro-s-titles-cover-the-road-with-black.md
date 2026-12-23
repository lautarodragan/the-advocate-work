---
name: "Desert Nightmare: two of the intro's titles cover the road with black"
description: "On map 9, \"Nova Productions\" and \"a game by\" show over a black screen, where the other three titles show over the road: they pass the sixteen objects a picture that draws little may take, so they go as big pictures, which hide the map"
type: bug
game: desert-nightmare
status: done
status-changed: 2026-12-22T22:31:37-03:00
created: 2026-12-18T22:00:35-03:00
assignee: taro
author: taro
agents: [Hornero, Calandria]
links:
  found: [copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front]
  relates: [a-picture-s-fade-jumps-between-opaque-and-half, desert-nightmare-the-intro-and-the-file-screen]
---

taro, 2026-12-18, with every frame of the scene and notes on them
(`/shared/bug-reports-etc/dn/`, `frames.txt`):

> algunas de las imágenes se renderizan con su fondo negro, tapando completamente la pantalla. esto sí parece un bug.

It has been so since the scene could first be played.

![Four moments of the intro: "Nova Production" over black, "presents" over the road, "a game by" over black, and "Desert Nightmare" with its copies half drawn](images/desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black/the-four-titles.png)

**The scene**: map 9 "Strasse", event 2, autostart. Five titles, `Intro_Text1`
to `Intro_Text5`, each a 320x240 file with a transparent colour, shown at
(160, 120) and faded in over the road as Sandra walks it. Each leaves with
three copies of itself —`Text5`, six— at 75, 50 and 25 % that slide 50 pixels
down —three of `Text5`'s, up— while all fade out.

**Why two are black**: their files are the whole screen, so a title is a small
picture, drawn with objects over the map, only if it is cut into 16 objects or
fewer (`SPARSE_OBJECTS`, in `pictures.rs` of rm2k-snes-convert). If not, it is
a big one, which hides the map. Estimated with that rule, not read from the
converter: `Text2`, `Text4` and `Text5` pass; `Text1` would take some 31 and
`Text3` some 26, because many of their blocks are thin and go as 8x8 cells.
The build's log agrees: 2, 4 and 5 go as objects on map 9, and 1 and 3 are not
named there. `Text3` is not a larger title than `Text5`: it falls on the grid
worse.

## What to do

1. **The two titles over the road**, like the other three, by a rule for every
   game and not for this one. The limit is there for a reason: the game over's
   text, on forty maps, would take the sprites' tiles for what RM2k shows over
   black anyway. The cost to weigh is what the map can hold —objects, slivers
   on a line, tiles—, with the copies, and what is lost if it does not fit.
2. **The copies of "Desert Nightmare" are drawn in part**: the last frames
   show letters cut and only the copies that go up. Probably the 32 objects and
   34 slivers of a line, with seven pictures of 17 slivers; not measured.
   Whether cutting them otherwise, or leaving one copy out whole, looks closer
   to RM2k.
3. Which other pictures of the thirteen ports change sides with the new rule.

taro compared the doubled titles with EasyRPG: that they double is right.

## Log

### 2026-12-18, Calandria: over the road

**The counts, from the converter** (an instrumented build of `pictures.rs`,
over the thirteen ports): `Text1` takes 31 objects and `Text3` 23, not 26;
`Text2` and `Text4`, 6, and `Text5`, 16. `GO_Text` is 46, on 23 maps.

**It is where the letters fall, not how many there are.** The same five cut on
the grid of blocks where each falls best take 8, 3, 5, 3 and 10. But the limit
alone was not the whole of it: with 32 instead of 16, cut from their corners,
map 9 needs 384 sprite tiles and has 320 beside its mode 3 panorama.

**The rule** (`over_map` and `fit_grids` in `pictures.rs`, `picture_over_map` in
Wally), for any game:

* a picture in a file of the whole screen that RM2k shows over the map is cut
  where it falls best: the fewest tiles for all the map's pictures together,
  up to 32 objects for one and 96 for all the numbers that show it, and with
  no more slivers on a line than before. The five take 308 tiles;
* Wally converts that map as it was and once more with them over it, and takes
  the second only if they are drawn and nothing is lost that was not: no
  picture, no palette, no event waiting, no ground fused. If not, the map is as
  it was and the title stays in the background layer;
* left out: what is over a black tint or a black picture, whose fade the
  background layer does exactly —`GO_Text`, eight copies over `Schwarz`, and
  "Once upon a time", map 6—; what goes with a still panorama; the common
  events' pictures; and maps that swap ChipSets.

![Map 9 before, after and in EasyRPG: "Nova Production", "a game by" and its copies](images/desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black/before-after-original.png)

**Which pictures change sides**: in the thirteen ports, on four maps:

* **Desert Nightmare's 9**, `Intro_Text1` and `Intro_Text3`, 16 and 22 objects;
* **Desert Nightmare's 187 and 189**, the epilogue: five texts that showed over black and now
  are beside the photograph, as in RM2k;
* **Zounds' 107**, the second screen of its intro: the continent,
  `Zounds_MyCount`, 31 objects, was over black and now is over the map's
  panorama, as in RM2k. In sprites it has fifteen colours, and its borders come
  out duller.

![The epilogue, maps 187 and 189, before and after](images/desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black/epilogue.png)

![Zounds' continent, map 107, before, after and in EasyRPG](images/desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black/zounds-107.png)

Every other cartridge is byte for byte the one from before (`advocate
compare`). Maps with pictures that could go over them and have no room, which
stay as they were, with the tiles they ask for: Desert Nightmare's 95 (384), 144
(402), 171 (385), 185 (1725) and **188 (371), the epilogue's other page, which
stays over black**; Dooms 2's 1 (677); Sunset's 1 (2537) and 35 (2388), whose
small pictures already do not fit; The Longing Ribbon's 96 (376); Zounds' 34
(576); and Vampires Dawn's 69 (2164).

**The copies**: measured and not changed; it is a choice between looks, with a
question for taro in the draft
[`copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front`](copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front.md).
Five copies of 17 slivers are up and a line holds 34; what the PPU drops is
what is in front, the title itself and then the copies that go up.

**Speed**: on map 9 no tick of the titles takes more than two frames, 4 of
3400; before, the two that went in the background layer took 13 twice each.

**Tests**: the test game's `test_titles_over_the_map.py`, maps 420 and 421, on
snes9x and bsnes, the first red before; the ports'
`test_desert_nightmare_titles_over_the_road.py`, both red with the cartridge
from before; two of the crate's. Three goldens in each repo, new; none moved.

**Captures**: `/shared/captures/2026-12-18-titles-over-the-map/`.

### 2026-12-19, Calandria: verified on the tree with main, and what to install

Branches `calandria-titles`: the-advocate `f23873b2`, with `main` at `ce9642b2`
in it; the ports `fa924f2a`; the book. On merging: `just install advocate`.

Run there, with its tools: the test game, 2182 passed; the ports' boot, 310;
A Blurred Line's suite, 660, no golden moved, `abl.sfc` sha256 `f771b223`; `just
lint`, `just test` and `just rust-test`, green. Before the merge the test game
had `test_panorama_swap.py` red on both cores: the two new entries of the
guide took the meadow's bytecode out of WRAM, which Cardón's `7e31d8e1` gives
room for.

**Not covered by a suite**: Zounds' map 107 and Desert Nightmare's 189, looked
at and compared with before, 107 with EasyRPG too; and a title that goes over the
map as a band of BG2, which the rule allows and no port does.

### 2026-12-19, hornero: Merged

the-advocate `d9ce0f58`, ports `a064de12`, with the whole verification
green on the merged tree: of the thirteen builds only Desert Nightmare and
Zounds change; boot 310, A Blurred Line 660, the test game 2,182. Not in the
builds of `/shared/builds/` yet.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, naming this task among five:

> Acabo de probar un poco de DN. Creo que podemos cerrar todas estas
