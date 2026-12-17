---
name: "A brightening tint lifts the black where the map draws nothing"
description: "A TintScreen that raises a channel above 100 also tints the console's backdrop, so the black around a room turns that colour, where RPG_RT leaves it black: LISA: The First's first room sits in navy instead of black"
type: bug
status: doing
author: mulita
game: lisa-the-first
assignee: huron
agents: [Hurón]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
  relates: [a-veil-s-black-takes-a-brightening-tint, a-tint-asked-for-again-every-frame-costs-three-frames]
---

Seen by Mulita on 2026-12-15, measuring LISA: The First with the-advocate
`dc2d6352` and the ports `814eebb4` (branch `mulita-lisa`, not merged:
the game is not in the repo), in snes9x and bsnes alike, against the
game's own runtime, `Lisa.exe`, under Wine.

![Marty's house, the first room: the original left, ours right](images/a-brightening-tint-lifts-the-black-where-the-map-draws-nothing/marty-s-room-original-and-ours.png)

**What is seen**: map 1, "Marty's House", is a room in the middle of
black. A parallel page (event 30) tints the screen to (60, 60, 130) with
saturation 120 as the game starts. RPG_RT darkens the room and leaves the
black around it at (0, 0, 0); ours draws it at (0, 0, 82) in 8 bits, a
navy that fills every screen of the house, the whole first minutes of the
game.

**Why, as far as it was looked at**: `apply_tint` (`runtime/tint.s`)
transforms every CGRAM entry, the backdrop's too, and the hard light of a
value above 100 lifts 0 to `31 - (200 - value) * 31 / 100`: 9 of 31 for
130, before the saturation. RPG_RT's tone reaches only what is drawn —EasyRPG's `ToneBlit` skips
transparent pixels too—, so the clear colour under the map stays black. A
tint that only darkens leaves black black, which is why it did not show
before. It is the same cause as
[`a-veil-s-black-takes-a-brightening-tint`](a-veil-s-black-takes-a-brightening-tint.md),
there under a veil, here on a plain map.

**How to reproduce**: `just build` in a `lisa-the-first/` project of the
ports with `GAME_DIR` at the game unpacked (`~/juegos/lisa.rar`), new game
from the title, and a capture once the player has control (tick 30 of the
boot test's clock); the original, `Lisa.exe NormalPlay ShowTitle Window`
under Wine, new game.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: seen in LISA against RPG_RT under Wine and EasyRPG's source, the fix is doing what RPG_RT does, and it changes what is seen only towards it. Engine-wide, so it holds whether or not LISA is ported (Zounds levels up too).

### 2026-12-17, Hornero: Queued: third

taro asked to queue it on 2026-12-17, the order left to Hornero. It waits for Hurón's fade (lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed) to be merged: the same tint.s. With a-veil-s-black-takes-a-brightening-tint, the same cause.
