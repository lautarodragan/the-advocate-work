---
name: "A brightening tint lifts the black where the map draws nothing"
description: "A TintScreen that raises a channel above 100 also tints the console's backdrop, so the black around a room turns that colour, where RPG_RT leaves it black: LISA: The First's first room sits in navy instead of black"
type: bug
status: testing
status-changed: 2026-12-17T07:57:50-03:00
created: 2026-12-15T13:47:34-03:00
author: mulita
game: lisa-the-first
assignee: taro
agents: [Hurón]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
  relates: [a-veil-s-black-takes-a-brightening-tint, a-tint-asked-for-again-every-frame-costs-three-frames]
  found: [where-a-brightening-tint-still-reaches-the-clear-colour]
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

### 2026-12-17, Hurón: The cause, and what RM2k does with a flash

Worktrees in `~/scratch/huron/black/`, branches `huron-black-tint`, from the-advocate `74458a1d`, the ports `3ef9cfe8` and the book `54a28932`.

**It is not the backdrop.** Entry 0 of CGRAM is below `CGRAM_BASE` and no tint reaches it on a map without a panorama. RM2k's clear colour is drawn as opaque black into the map's lower picture (`rm2k-render/src/layers.rs`, `Under::Black`), and from there it is one more colour of the 8-bit background, shared with any black the ChipSet draws. The same on LISA's map 1 and under Zounds' veil.

**It has to stay opaque**, so sending it to the backdrop is not the way: a veil and a translucent character blend with the subscreen, and where the subscreen draws nothing the console does not halve.

**A flash does reach it** in RM2k: easyrpg's `Screen::Draw` lays a rectangle of the colour over the whole finished screen, at `Priority_Screen`, where the tone goes over the tiles (`TilemapLayer`, `ToneBlit`). So the black needs an entry the tint skips and the flash does not, which the backdrop's, out of the flash's range, is not either.

So: the converter tells the two blacks apart and gives the clear colour an entry of its own in the background's, marked with the word's bit 15, which CGRAM does not use; the runtime puts it back to black in `cgram_shadow` after the tint, and the flash, which reads the shadow, reaches it.

### 2026-12-17, Hurón: The clear colour in an entry of its own

the-advocate `c54dfe57` and before, branch `huron-black-tint`: the drawing marks the clear colour with an alpha no RM2k image has, the 8-bit background gives it its first entry —bit 15 of the word—, and `nothing_untinted` (`runtime/tint_nothing.s`) puts it back to black after the tint. The test, case `black-under-a-tint` on the islet, map 190: red on both cores before, (0, 0, 10) in 15 bits under LISA's tint; green at once, on every step of a two-second fade, under a flash —which does reach it—, after a map's load and after the menu, with the drawn blacks of the outlines taking the tint beside it.

The converter's pictures of LISA, Zounds and ABL, before and after: 1418, and none different. What it costs is an entry and a tile at most, and only on a map that draws a black of its own and has an entry left. One with every entry taken goes on sharing it: none in LISA; in Zounds, the only map with a brightening tint of its own where the two blacks are still one and some nothing shows is 35, two cells of 3600.

### 2026-12-17, Hurón: Verified, to testing

On the merged branches (the-advocate `dcfefa36`, ports `b7980745`), with the branch's own tools: `just test`, the crates wally and rm2k-render and `just lint`, green; the twelve ports built, and `just boot` with LISA's "No" red on both cores —its golden had not been moved—, green run alone after moving it; ABL's suite, 660 passed and none of its goldens moved; the whole test game on both cores, 1892 passed, `tint-fade-saturated` among them.

The converter's pictures of the twelve ports, 4963 before and after: none different. Each cartridge: 4 bytes of bank 0, 22 of FAR4, none of FAR3 nor of bank 1. Zounds takes one more data bank, its 57 having been full to 7 bytes.

Goldens of the ports: LISA's "Exit Game?", its two, 13824 pixels each, (0, 0, 10) to (0, 0, 0); Zounds' dream, 23168 pixels, one level of 31 darker. Before, after and the difference, with the originals: `/shared/captures/2026-12-17-black-under-a-tint/`.

Not covered by any test: a brightening tint under the sandstorm's overlay, the return from a battle, and the real console. What still shares its black is in the draft [`where-a-brightening-tint-still-reaches-the-clear-colour`](where-a-brightening-tint-still-reaches-the-clear-colour.md). In a battle the plain backdrop is entry 0, which no tint reaches. **To look at**: LISA's first room, its surround black; Zounds' dream after sleeping in Uname's bed, the dark under the fog.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate c2f4579f, ports cf9a7c40, docs 0fd3cf68. Each merged tree is the same as Hurón's branch, which had main merged, so the runs of the report hold for it: just test, the wally and rm2k-render crates' tests, just lint, the whole test game (1892 passed) and ABL's suite (660 passed). The ports' whole boot suite, which had a golden of LISA still to move, was run again on the merge: all green. The goldens looked at by Hornero: only the black changed. Not in the builds delivered on 2026-12-17, which are of eb11b58d.
