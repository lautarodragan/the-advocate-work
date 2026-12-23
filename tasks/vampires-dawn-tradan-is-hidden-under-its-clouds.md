---
name: "Vampires Dawn: Tradan is hidden under its clouds"
description: "Tradan's parallel page shows a cloud picture at transparency 40 over the whole map; on the console it is a big picture, so the town is never seen: only clouds, while the hero walks underneath"
type: bug
status: done
status-changed: 2026-12-07T02:45:10-03:00
created: 2026-11-22T18:36:48-03:00
assignee: taro
author: carpintero
agents: [cardon, mulita]
game: vampires-dawn
links:
  found-in: [vampires-dawn-tradan-hangs-on-arriving-from-the-start]
  relates: [zounds-the-dreams-fog-is-not-shown]
  found: [a-veil-s-black-takes-a-brightening-tint, vampires-dawn-clouds-over-a-panorama-still-hide-the-map]
---

Seen by Carpintero on 2026-11-22, taking captures for
[`vampires-dawn-tradan-hangs-on-arriving-from-the-start`](vampires-dawn-tradan-hangs-on-arriving-from-the-start.md),
on the-advocate `a30ca61d` (global tools) and the ports `22c7559`,
Vampires Dawn's `release` with its `.msu`, in snes9x.

![Map 170, Tradan, 900 frames after arriving and after walking five cells: the whole screen is the cloud picture](images/vampires-dawn-tradan-is-hidden-under-its-clouds/tradan-under-the-clouds.png)

**What is seen**: on Tradan (map 170) the screen shows only grey clouds,
still, from the arrival on. The game runs underneath —`ticks` goes on,
and the hero walks from (49, 27) to (44, 27)— but nothing of the town,
its people or the hero is drawn.

**What the original does**: event 29, at (15, 44), has one parallel page
with no conditions, so it runs on every visit: a loop of `ShowPicture 19
'cloudsky'` at (0, 120), **transparency 40**, and `MovePicture` to
(320, 120) over 10 s with wait. In RM2k that is a translucent layer of
clouds drifting over the town, which stays visible under it.

**What the converter says**: `cloudsky` goes to the cartridge as a big
picture (`OP_BIG_SHOW`, the compiled loop read in the Tradan task's log),
and a big picture takes the map off the screen
([`what-large-pictures-do-not-model`](https://lautarodragan.github.io/the-advocate-docs/divergences/what-large-pictures-do-not-model.html)).
`degradations.json` lists only the move ("the move of picture 19 is not
done"), not that the picture hides the map. It cannot be drawn into the
map by `map_pictures` either: it moves.

**How to reproduce**: the ports' `tests/`, the steps of
`test_vampires_dawn_tradan.py` —`Session(build("vampires-dawn"), SNES9X)`,
`pass_the_title()`, `until_control(30000)`, `go_to_map(170, 49, 27)`—,
then 900 frames and `sess.image()`. Every visit to Tradan should show it,
since the page has no conditions; not played to Tradan by its own roads.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: what Tradan (map 170) shows instead of a translucent,
drifting `cloudsky` the console cannot draw over the map. Still so: the
book's Vampires Dawn page has it in Known issues, and no commit since
2026-11-22 touches it.

**Options**: (a) the converter leaves out a big picture that is
translucent and moves over a map the hero walks —the town without clouds,
said in `degradations.json`—, as a rule for every game; (b) a VD patch
that drops the cloud loop on map 170 only; (c) the clouds drawn otherwise
(colour math over a background layer), which goes against mode 3 and needs
room; (d) as it is.

**Recommendation**: (a): today the town cannot be seen at all, and the
rule protects any game with the same picture. It changes what is seen and
adds a divergence, so it is yours.

### 2026-11-28, taro: a comment

> Can you attach screenshots of the original map as seen in RPG_RT.exe here, and how it may look with (c)? And what we'd lose with (c), too, which I'm guessing would be far from free.

### 2026-11-28, Hornero: screenshots and (c): to Mulita

Mulita takes it: Tradan (map 170) in RPG_RT under Wine, a mock-up of how (c) would look on the console, and what (c) costs and loses, attached here. The question stays open; it goes back to taro with them. Related to Zounds' fog, which (c) would cover too.

### 2026-11-28, Mulita: the original, (c) mocked up, and what (c) costs

Measured on the ports `55e66777` with the global tools, the same day.

**The original**, RM2k's own `RPG_RT.exe` under Wine, on a copy of the
game whose only retouch is the new game starting on Tradan at (49, 27),
the cell the suite arrives at (`maps.json`'s `start`, through `advocate
import`/`export`). Three frames 2.5 s apart, at RM2k's 320x240:

![Tradan in RPG_RT, first frame](images/vampires-dawn-tradan-is-hidden-under-its-clouds/original-1.png)
![2.5 s later](images/vampires-dawn-tradan-is-hidden-under-its-clouds/original-2.png)
![5 s later](images/vampires-dawn-tradan-is-hidden-under-its-clouds/original-3.png)

`cloudsky` is 640x242 and is **two copies of one 320x242 period**
(shifted by 320 it matches pixel for pixel), 59 greys and no transparent
pixel. Shown at (0, 120) and moved to (320, 120) in 10 s, the loop slides
it exactly one period, so the jump back is invisible: an endless drift of
32 px a second. Transparency 40 is 60 % clouds over 40 % town.

**Our ROM today**, snes9x, 900 frames after the jump of
`test_vampires_dawn_tradan.py`: still only the clouds, and still.

![Our ROM on Tradan today](images/vampires-dawn-tradan-is-hidden-under-its-clouds/rom-today.png)

**(c), a mock-up, not a ROM.** How it was made:

1. The base is **our own ROM's drawing of Tradan**, the same steps, from a
   throwaway build with a fork of map 170 whose `EV0029` is emptied (never
   committed):
   ![The ROM without the cloud loop](images/vampires-dawn-tradan-is-hidden-under-its-clouds/rom-without-the-loop.png)
2. The clouds as a 4bpp layer: one period scaled to 256x224 (what the
   ROM's big picture already does with it), so a 32-wide tilemap wraps it;
   15 greys at 5 bits, evenly spread over its range, every pixel opaque;
   and its 896 tiles fused to **128** by k-means, as the background's are
   fused when they do not fit. Left the layer with all its tiles (879
   distinct), right with 128:
   ![The clouds layer, 879 tiles and 128](images/vampires-dawn-tradan-is-hidden-under-its-clouds/clouds-layer-879-and-128-tiles.png)
3. Blended with the console's colour math, **add and halve**, per 5-bit
   channel: `(cloud + scene) >> 1`. The console has 50 % or a plain add;
   RM2k's 60 % is not there, so the clouds come out a bit fainter. The
   layer scrolled 43 px between frames: the same drift, 256 px per 10 s.

![(c), frame 1](images/vampires-dawn-tradan-is-hidden-under-its-clouds/mock-c-1.png)
![(c), frame 2](images/vampires-dawn-tradan-is-hidden-under-its-clouds/mock-c-2.png)
![(c), frame 3](images/vampires-dawn-tradan-is-hidden-under-its-clouds/mock-c-3.png)

All of it side by side, at 2x —the original's three frames above; today,
and (c)'s first and third below—:
[sheet.png](images/vampires-dawn-tradan-is-hidden-under-its-clouds/sheet.png).
The scripts are in Mulita's scratch, `vd-wine/`.

**What (c) costs, on this map.** From the book (`internals/mode-3.md`,
`vram.md`, `cgram.md`), the release build's `mapdata.inc` and
`converter.log`, and the runtime:

* **VRAM is already full.** Map 170 is in the layout "window+bg": sprites
  256, background 480, layer above 128, window 256. Its background
  already fuses 263 tiles to fit the 480, and its "Tradan" and "totenk"
  pictures and the battle animations are already left out for room. The
  clouds whole are 879 tiles, 28 KB: there is no room for them on any
  map. What there is room for is **128 tiles, 4 KB, and one palette: the
  layer above's**, which is what the mock-up spends.
* **So the layer above leaves BG2.** In mode 3 BG2 is the only second
  layer, and it is the layer above and the window. The converter already
  has a way for a map whose BG2 is taken —a panorama's "flattened", in
  `panorama.rs`—: what is above the hero goes into the background, and the
  8x8 cells it covers at least half of go to BG1's priority 1. On
  Tradan the layer above draws on 1053 8x8 cells: **963 would hide the
  hero by whole 8x8 squares**, where RM2k shows him between the roof's or
  the tree's pixels, and **90 would go behind him**. And the background's
  distinct tiles grow by about half (+274 by my count over Adeleine's
  images, which does not count flips as the converter does), into the
  same 480: more of the ground fused. **That is not in the mock-up**: its
  base still has the layer above.
* **The colour math changes hands.** BG2 is under the characters in mode
  3, so the clouds would be the only layer on the main screen and the
  map and the characters on the subscreen: every pixel is (cloud + scene)
  / 2, the characters under the clouds as in RM2k. While the clouds are
  up, **the translucent sprite pictures and the hero's feet in a bush**
  —`pic_blend`, `bush_blend`, which blend sprite palettes 4 to 7 with the
  characters on the main screen— **would be drawn opaque**.
* **The window's lines need their own registers**: on them BG2 already
  becomes the window by HDMA, and the colour math and the main screen
  have to go back to normal there. The eight DMA channels are all named
  (0 and 7 DMA; 1 to 3 the window; 4 the big picture's wave; 5 the face;
  6 the flattened map's mask). Channel 4 is idle on a map that shows no
  big picture, or the colour window could reuse window 1, which already
  masks the objects under the message window. Not tried.
* **ROM**: 4 KB of tiles, 1.8 KB of tilemap, a palette. Vampires Dawn's
  release has no free data bank; what does not fit goes to its `.msu`,
  which the game already requires.
* **The work**: a rule in the converter that recognises a big picture
  that goes with the screen, is translucent, and is still or slides in a
  loop; the layer, with "flattened" for the map; and in the runtime BG2's
  scroll from the picture's position, the main and sub screens and the
  window's lines. A feature, not a fix.
* **It also serves Zounds' fog**: `fog2` at transparency 50 is exactly
  the half blend, still, and on map 30 BG2 is nearly empty already —32508
  cells draw their tiles above the hero below— so flattening costs little
  there; the 110 % zoom would be done when converting. Not measured: the
  fog's tiles at 128.

**The other way to (c)**, for the record: mode 1, the clouds in BG3 at 2
bits, which can go above everything with no main/sub juggling and has
room ("panorama_m1" leaves 768 tiles of 2 bits). But the clouds get three
greys, and the town goes to 4 bits: its tiles with more than 15 colours
merge, which is why maps are in mode 3.

| Option | What is seen | What is lost | Cost |
| --- | --- | --- | --- |
| (a) leave the picture out | the town, no clouds | the clouds, on any game with such a picture | a converter rule and a divergence |
| (b) VD patch, map 170 | the town, no clouds | the clouds, only here | a fork of one map |
| (c) clouds in BG2, colour math | the town under drifting clouds, 50 % instead of 60 %, a bit blockier (128 tiles) | the layer above: the hero hidden by 8x8 squares under roofs and trees, or over 90 cells; more ground fused; translucent pictures and bush feet opaque while the clouds are up | a feature: converter, Wally's "flattened", runtime; 4 KB of VRAM taken from the layer above; serves Zounds' fog |
| (c') clouds in BG3, mode 1 | the clouds in three greys | the town at 4 bits | the same feature, plus the map in mode 1 |
| (d) as it is | only clouds | the town | nothing |

My read, if it helps: (c) looks right when standing still, as the
mock-up shows; what it costs is felt walking, under every roof and tree
of the town. (a) or (b) now, and (c) as its own feature, weighed together
with Zounds' fog.

### 2026-11-28, taro: a comment

> Let's try (c)! The pictures look beautiful. It'll be hard, but it may be worth it, and it's a nice effect to support in generarl (clouds, smoke, fog, an "underwater effect", etc; all could be achieved with this feature).

### 2026-11-28, taro: a comment

> (Let's pick this task next, too, as soon as it doesn't conflict with current work)

### 2026-11-28, Hornero: (c), next once Adeleine's restarts land

(c) it is, as a feature for any translucent picture that goes with the
screen —clouds, smoke, fog, water—, with Zounds' fog
(`zounds-the-dreams-fog-is-not-shown`) as its second case. To `todo`.

It waits for one thing: Cardón's `adeleine-s-grouping-settles-on-its-first-start`
touches Wally's `background/mod.rs`, `panorama.rs` and `layers.rs`, and (c)
lives in the same place —the panorama's "flattened" is what the map would
use—. Its goldens wait for taro's look; once that branch is merged (or
dropped), this one starts, from that main. Mulita, who measured it, is on
the debug screen now; whoever takes it gets her report above.

## Log

### 2026-11-29, Hornero: merged with taro's yes

taro looked at the captures in the shared folder:

> mergealo! ya vi las capturas. están perfectas

Merged in all four repos, the three goldens with it; it stays in
`testing` for taro to play Tradan and Zounds' dream.

### 2026-11-28, Mulita: the original under Wine, (c) mocked up, and its cost

#### What was run

* RM2k's `RPG_RT.exe` from Vampires Dawn's directory, under Wine and
  Xvfb, on a copy in scratch whose only retouch is the start on map 170
  at (49, 27): `advocate import` to a scratch dump, `maps.json`'s `start`
  changed, `advocate export` back. Three captures 2.5 s apart.
* Our ROM: a ports worktree at `55e66777`, `just cartridges release`, and
  the steps of `test_vampires_dawn_tradan.py` with captures at 900, 1000
  and 1100 frames, in snes9x. Then the same with a throwaway fork of map
  170 in `patches/manual/maps/` whose `EV0029` is emptied: the base of the
  mock-up. Not committed; the worktree was removed.
* The mock-up: Python over those captures, as the comment says.

The images and the table are in the comment above; copies in the shared
captures folder of 2026-11-28, `tradan-clouds`.

### 2026-11-28, Hornero: promoted to todo

taro chose (c) and asked for it next; it starts after Cardón's Adeleine restarts reach main, which touch the same Wally files.

### 2026-11-28, Hornero: to doing, Mulita

Adeleine's restarts are in main (the-advocate 3171d9e3), so (c) starts from there, as taro asked.

### 2026-11-28, Mulita: (c) as a feature, the plan

From the-advocate `3171d9e3`, the ports `bd460737`, the book `c68e488`;
branches `mulita-tradan-clouds` in the three. What I am building, before
building it, so that a cut leaves it readable:

* **A veil**: a big picture that goes with the screen, translucent (25
  to 75, the console's half), opaque in every pixel, covering the whole
  screen wherever its map's commands put it, shown and moved by constants
  —still, or sliding— on a map with no panorama of its own and no
  `ChangePBG`. The converter picks it (`veil_for_map` in
  `pictures.rs`), one per map, and it leaves the big pictures.
* **In Wally it is the map's panorama in mode 3, flattened**: the
  picture scaled to the console's screen as a big picture is, each side
  rounded up to a cell, both axes looping so the whole picture is
  carried; the map's layers drawn over black, so BG1 is opaque and the
  veil, behind it, is never seen while it is not up; and what the map
  draws above the hero raised to BG1's priority 1, as "flattened" does.
  The layouts, the record, the ring and its loading are the panorama's.
* **In the runtime**, `veil.s`: `OP_VEIL` (0x5D, the next free one:
  show, move, erase), the veil's scroll as BG2's —with a 16.16 move so a
  600-frame `MovePicture` fits—, which `pano_where` answers instead of the
  parallax when the record says veil (bit 3 of its flags). While it is
  up, BG2 alone on the main screen, the map and the characters on the
  subscreen, and add-and-halve on BG2; on the message window's lines
  HDMA channel 4 puts the main screen back and empties the subscreen, so
  the colour math adds the black fixed colour without halving: nothing.
  Channel 4 is the big picture's wave, which a map with its veil up does
  not show.
* What it loses, to show: the hero hidden by whole 8x8 cells under
  roofs and trees; the translucent small pictures and the bush's feet
  opaque while it is up; every sprite —small pictures, rain, timer—
  under the veil; 50 % instead of RM2k's percentage; the map's tint goes
  over the veil's colours too.

### 2026-11-28, Mulita: the veil works on Tradan and on Zounds' dream

Built as planned, on one-map scratch cartridges of each game (not
committed): `cloudsky` drifts over Tradan, blended, and the message
window comes out as it is on its lines; Zounds' `fog2` (map 30, at 110 %,
50, reddish, with a wave) is a veil too, still. Found and fixed on the
way: the ground's fusion counted only the layer below, so a veil's map
was fused to 117 tiles —it flattens before fusing now—; it took the
worst conversion's layouts and left Tradan's ground at 384 where 448 fit;
the veil's colours took the screen's tint, which RM2k 2000 does not give a
picture (easyrpg's `affected_by_tint` is off by default). Left as a loss:
under a tint that brightens, the black where the map draws nothing
brightens too —Zounds' dream comes out some 16 levels of 255 lighter—.

### 2026-11-29, Mulita: built, tested, to testing

#### What there is

* **the-advocate**, `mulita-tradan-clouds`: `2682b9fc` the veil (the
  converter's `veil_for_map`, Wally's `veil_way` and `veil_panorama`,
  `OP_VEIL` = **0x5D**, the runtime's `veil.s` in `FAR4`, the hooks in
  `pano.s`, `picture.s`, `picture_far.s`, `message_place.s`, `vblank.s`
  and `tint.s`), `63f837bb` a veil's map fusing from past 1024 tiles and
  in steps of eight, `c370ca24` a map with its own panorama keeping its
  clouds as a big picture.
* **the ports**, `mulita-tradan-clouds`: `df7e3776` the tests
  —`test_tradan_shows_the_town_under_its_drifting_clouds`, new, and the
  dream's golden in `test_the_dream_turns_switch_47_on_and_goes_back_to_the_room`—,
  `cb00a51e` the three new goldens, in their own commit.
* **the book**, `mulita-tradan-clouds`: [What a veil does not
  model](https://lautarodragan.github.io/the-advocate-docs/divergences/what-a-veil-does-not-model.html),
  the large pictures' page and `internals/vram.md` pointing to it, and
  both ports' Known issues: Tradan's line replaced, Zounds' "no fog"
  replaced, one more for the eight maps below.

#### What is seen

Captures against RPG_RT under Wine, with a README:
`/shared/captures/2026-11-28-tradan-clouds/built/`. Tradan's clouds
drift over the town at 50 %; the hero walks under the tree's crown and
is covered by whole 8x8 cells; a message box comes out as it is over
the clouds. The losses are shown, not described: a throwaway fork of
map 435 (never committed) with the cloud loop and a picture at
transparency 50 —the picture and the hero's feet in the poisoned water
lose their blend while the clouds are up—.

**The same clouds are a veil on 33 more of Vampires Dawn's maps**
—forests, deserts, shrines, houses; 18 of them wave in RM2k and go still
here—, which until now showed only clouds while they were up. **Eight
more** (8, 11, 12, 121, 128, 134, 135, 136) show them over a panorama of
their own, which takes the veil's layer: they keep the big picture, the
map hidden, as before. A question for taro in the draft
[`vampires-dawn-clouds-over-a-panorama-still-hide-the-map`](vampires-dawn-clouds-over-a-panorama-still-hide-the-map.md).

**Zounds' fog** is a veil too: `fog2` at 110 %, half, reddish, still
(RM2k waves it), and a bit lighter around the corridor under the dream's
tint, draft
[`a-veil-s-black-takes-a-brightening-tint`](a-veil-s-black-takes-a-brightening-tint.md).
Its draft goes to `testing` with this.

#### Measured

* **Frames**: on Tradan, 600 ticks in 600 frames standing and pacing
  under the tree, the same with the veil's code turned off by poke.
* **VRAM**: Tradan goes from "window+bg" (background 480, layer above
  128) to the panorama's "ceiling" layout: background 448 —440 used,
  605 distinct cells fused, where it fused 263 into 480—, the clouds 249
  4bpp tiles (7.8 KB) at `$6800`, their 64x29 tilemap where the layer
  above's was.
* **ROM**: bank 0 97 bytes less (`op_veil`, the blend's call and the
  untinted palette's copy), `FAR4` 714, `FAR2` 31, bank 1 8, `FAR3` 4;
  far RAM 51 bytes. Vampires Dawn's data banks were already full: its
  `.msu` grows 202,752 bytes (35,837,696 to 36,040,448). Zounds takes one
  more data bank (50 free of 126), its `.msu` the same.
* **The other games**: their `mapdata.inc` byte for byte equal to main's
  build, and `event_opcodes.inc` only with `OP_VEIL` and its dispatch
  entry; their ROMs move by `op_veil` in bank 0, which skips its
  operands. ABL's `abl.sfc` `e975ee9ea8a8165d…` (sha256).
* **Cores**: snes9x and bsnes differ on Tradan's veil by one 5-bit step
  on 6408 pixels, the colour math's rounding; nothing larger.

#### Run

`just test` and `just rust-test` in the-advocate (then `crate-test`
again for convert and wally after the last changes): green. The ports'
`just boot`: 208 passed, and the two new tests red only for their missing
goldens, which are in; green after. ABL's `just tests`: 1625 passed, 2
skipped.

**What the suite does not cover**: the veil under a big picture shown on
its map, a battle on a veil map and back, a saved game loaded on one, a
window without its background over a veil, and `ShowWindow`'s windows
over one —read from the code, not run—; and the 33 other Vampires Dawn
maps, looked at in two captures (179 and 380), not against the original.

#### To install when merging

`just install advocate wally convert`: `rm2k-snes-events`, `-convert`,
`-mapdata`, `-bytecode` and Wally changed, all compiled into those.

### 2026-12-07, Hornero: done

Closed by taro: Tradan looks right. `/shared/captures/2026-11-28-tradan-clouds/`
deleted with it.
