---
name: "The Way: the mist on maps 36 to 38 is fixed to the map, and not drawn"
description: "E1Map6, E1Map7 and E1Map8 show cloudsky fixed to the map, under two numbers that take turns fading at 135-195 %; a veil is fixed to the screen, and the part the map's scroll shows does not fit BG3, so no mist is drawn"
type: bug
game: the-way
status: doing
author: calandria
assignee: calandria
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
