---
name: "The Way: the mist on maps 36 to 38 is fixed to the map, and not drawn"
description: "E1Map6, E1Map7 and E1Map8 show cloudsky fixed to the map, under two numbers that take turns fading at 135-195 %; a veil is fixed to the screen, and the part the map's scroll shows does not fit BG3, so no mist is drawn"
type: bug
game: the-way
status: testing
status-changed: 2026-12-22T06:31:25-03:00
created: 2026-12-11T18:29:01-03:00
author: calandria
assignee: taro
agents: [Calandria]
links:
  found-in: [the-way-the-mist-pictures-are-not-drawn]
  relates: [a-movepicture-does-not-move-a-picture-fixed-to-the-map]
---

Found by Calandria on 2026-12-11, measuring The Way's `release` on
the-advocate `calandria-mist` —the branch of
[`the-way-the-mist-pictures-are-not-drawn`](the-way-the-mist-pictures-are-not-drawn.md)—
and the ports `d2ecef47`.

**What is seen**: on E1Map6, E1Map7 and E1Map8 (maps 36, 37, 38: a bridge
over a chasm the hero walks, painted into the panorama, which the ChipSet
draws nothing over) the original lays a pale, tinted mist over the whole
map; the port shows the panorama without it. The build's
`degradations.json` says `picture 4 "cloudsky" is not shown here`.

**What the maps do**: a parallel page shows `cloudsky` as picture 4 at
(360, 130), 135 %, 75 % transparent, tinted (40, 80, 80), **fixed to the
map** (`ShowPicture`'s fifth parameter); then in a loop it grows it to
195 % over twenty seconds while picture 5, the same mist at 190 %, fades in
from 100 to 75 at the same place, and the two take turns fading out and
in. Each `MovePicture` also names a place (160, 120), but EasyRPG says
RPG_RT 2000 ignores a move's place for a picture fixed to the map
(`Game_Pictures::Picture::Move`, `ignore_position = IsLegacy() &&
fixed_to_map`): the mist does not slide, it stays where it was shown and
scrolls with the map. Not checked against RPG_RT under Wine.

**Why it is not drawn**: a veil —a translucent picture over the screen,
see the book's "What a veil does not model"— is fixed to the screen, and
on these maps the only layer one can take is BG3, whose tilemap holds
512x256 and is no ring: the map's panorama is seen, and takes BG2. Fixed
to the map, the part of the mist the screen ever shows is as big as the
map's scroll: 480x352 on the console on E1Map7 (its 480x352 panorama,
256x224 at a time), past BG3's 256 rows; and the runtime would have to
move the veil with the camera, which it does not.

**Reproduce**: `just build` in `the-way/`, then
`build/release/degradations.json`, subject `cloudsky`, maps 36-38.

## Comments

### 2026-12-11, Calandria: a question for taro

The mist on maps 36-38 rests fixed to the map and fades between two copies; no layer the console has left takes it as a veil. Which way?

1. **Draw it into the panorama**: the mist is still against the map, and
   the panorama is fixed to it, so blending it into the panorama at its
   own 25 % —RM2k's opacity, exact, where the console's colour math only
   halves— shows it as RM2k does while it rests. What the book's
   "Pictures drawn into the map" does for a project with `[graphics]
   map_pictures`; The Way does not have it on, and turning it on reaches
   every picture The Way leaves still on a map (its forests' foregrounds
   on 27, 52, 53, its shadows on 44), so this would be a rule for this
   picture, or the knob for the game. Lost: the fades between the two
   copies and the growth from 135 %; the panorama's distinct tiles grow,
   and it is grouped into the same 576.
2. **A veil fixed to the map, in BG3**: the runtime moves BG3 with the
   camera, and the tilemap streams rows as the map scrolls down, as the
   panorama's ring does. Runtime work in the vblank, and the 2-bit veil
   at half.
3. **Left as it is**: the panorama without the mist.

Recommended: **1**, the cheapest and the closest while the mist rests,
which is most of the time.

### 2026-12-18, Tijereta: the mist does slide

For whoever answers the question above: one of its premises is wrong. The Way's
own `RPG_RT.exe`, run under Wine on 2026-12-18, **moves a picture fixed to the
map**; EasyRPG's `ignore_position` is not what it does. The rule: each move adds
its place less its `ShowPicture`'s to where the picture was going (the table is
in [`a-movepicture-does-not-move-a-picture-fixed-to-the-map`](a-movepicture-does-not-move-a-picture-fixed-to-the-map.md)).

So here, worked out with that rule and not captured on these maps: each mist is
shown at (360, 130) and its 20 s move to (160, 120) takes it 200 pixels left and
10 up, over the map, while it grows. Its later move to the same place, the one
that fades it out, adds as much again, 400 in all by the time the other one
replaces it. The two take turns sliding left, some ten pixels a second.

Option 1, the mist drawn into the panorama, then loses that drift too, and not
only the fades and the growth. Nothing was changed here.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21: "dale". Drawn into the panorama.

## Log

### 2026-12-22, hornero: taken for Calandria

Launched with Calandria.

### 2026-12-22, Calandria: Drawn into the three panoramas

An edit of `the-way/data/`: `Panorama/E1Map6`, `7` and `8` carry the mist, and the pages that moved it —event
30 on 36, event 1 on 37 and 38— are empty. No other map uses those panoramas, so they are edited in place.
The arithmetic is in the port's `data/README.md`; nothing in the tools or the `.toml`.

**The game's own `RPG_RT.exe` under Wine, on copies that start on each map**: Tijereta's rule holds here. On
36 a message holds the page, and the mist stays where its first slide ends. Fitting the composition to that
capture over place and size gives the centre at (160, 120) of the arrival screen and 195 %, which are the
numbers the command asks for. That is the state drawn in. 37 and 38 were looked at, not fitted; 37's copy got
a `TintScreen` of its own, since the game enters it from 36 already tinted.

**The mist goes in with the screen's tint undone**: the port tints the panorama, and RM2k does not tint its
pictures.

| map | mean distance to the original, before | after | what the reduction alone lost before | tiles |
|---|--:|--:|--:|---|
| 36 | 37.5 | 5.8 | 6.3 | 576 of 2,400, as before |
| 37 | 38.6 | 5.5 | 5.8 | 576 of 2,635, before of 2,538 |
| 38 | 39.5 | 5.4 | 6.0 | 576 of 2,383, before 575 of 2,325 |

Per pixel, 0 to 255 a channel, over the whole map under its tint, against RM2k's composed from the game's
images. None is worse than without the mist, so none is left out. What it costs is seen in the smooth parts,
in 8x8 blocks: a paler patch in the water under the bridge on 38, and the skeleton on 37 bluer in spots.
Tried and dropped: choosing the images' colours as the tint shows them, 96 of them; 5.7, 5.6 and 5.5.

Lost for good: the slide, the growth, the fades, and the mist over the characters.

Original —composed—, before and after, raw above and NTSC below:

![Map 36](images/the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map/36-screen.png)
![Map 37](images/the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map/37-screen.png)
![Map 38](images/the-way-the-mist-on-maps-36-to-38-is-fixed-to-the-map/38-screen.png)

All of them, with the whole maps and Wine's capture: `/shared/captures/2026-12-22-the-way-mist/`.

### 2026-12-22, Calandria: Verified, and for the merge

Branch `calandria-panorama-mist` in the ports (`bd4d7468`) and in the book, with `main` merged in. The Way
built with the merged tools, and the nine boot tests of The Way green on both cores. Those tests do not reach
maps 36 to 38: what was seen there is the captures, in snes9x, jumping to each map from E1Map1, and they are
the same pixels after the last merge of `main`. The battles on 38 and walking the three maps to their right
end were not played.

In the book, the mist left The Way's known issues, and "Its own files" says what the port does and loses.

### 2026-12-22, hornero: In main

the-advocate `04480c8f`, ports `9b5743d3`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2558, and the crate cartridge; of the thirteen ports only The Way's ROM changes.
