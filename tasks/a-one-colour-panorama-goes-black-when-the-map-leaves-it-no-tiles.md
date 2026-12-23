---
name: "A one-colour panorama goes black when the map leaves it no tiles"
description: "A panorama of a single flat colour is dropped to black when the map's own tiles leave no room in VRAM, though it needs no tile at all: LISA: The First's map 32, Bile, loses its red sky"
type: bug
status: testing
status-changed: 2026-12-19T06:33:16-03:00
created: 2026-12-15T13:47:34-03:00
author: mulita
game: lisa-the-first
assignee: taro
agents: [Tijereta]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
---

Seen by Mulita on 2026-12-15, measuring LISA: The First with the-advocate
`dc2d6352` and the ports `814eebb4` (branch `mulita-lisa`, not merged:
the game is not in the repo).

![Map 32 in the cartridge, and its panorama, planet3, at a quarter of its size](images/a-one-colour-panorama-goes-black-when-the-map-leaves-it-no-tiles/map-32-ours.png) ![planet3](images/a-one-colour-panorama-goes-black-when-the-map-leaves-it-no-tiles/planet3-quarter.png)

**What is seen**: map 32, "Bile", a cave over the panorama `planet3`
—320x240 of a single colour, (164, 0, 0)—, shows black where RPG_RT
shows that red. The converter says why:

    map 32: its panorama goes black
      not flattened: in mode 3 the background spends 597 tiles and the layouts leave it 448 at most
      not mode1: in mode 1 the background spends 261 tiles and the layouts leave it 256 at most

The same panorama on map 30, with a small map, goes mode 3: "2 tiles of 1
distinct, 1 colors of 1".

**What looks off**: a panorama of one colour needs no tile and no layer:
it is the backdrop, CGRAM entry 0, which shows wherever the map draws
nothing. Every way the panorama has today spends tiles on it, so a flat
sky is refused for the same reason as a painted one. LISA has five
panoramas and four are one or two flat colours (`planet3`, `sea`, `sky2`
one each).

**How to reproduce**: `just build` in a `lisa-the-first/` project of the
ports with `GAME_DIR` at the game unpacked (`~/juegos/lisa.rar`), and the
lines above in `build/release/converter.log`; the capture, a jump to map
32 at (1, 58).

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: seen in LISA against RPG_RT under Wine and EasyRPG's source, the fix is doing what RPG_RT does, and it changes what is seen only towards it. Engine-wide, so it holds whether or not LISA is ported (Zounds levels up too).

### 2026-12-19, Tijereta: A flat sky is a colour of the map: no tile, no layer

In the-advocate, branch `tijereta-three`. A panorama of one colour at the
console's 15 bits looks the same wherever RM2k moves it, so Wally **bakes** it,
as it bakes one that does not move against its map: `Panorama::flat` in
`rm2k-snes/wally/src/layers.rs`. The map keeps its 8 bits and its layer above
the hero, and the sky costs one colour.

**Not the screen's backdrop**, which the task proposed: entry 0 is what the
message window's lines show and what no tint reaches in mode 3, while RM2k
tones a panorama as it tones the tiles. Baked, the tint, the flash, the fades
and the big pictures take it as any other colour of the map, and nothing of
what uses entry 0 changes. It keeps its layer in two cases: under a veil, which
goes over it, and on a map whose `ChangePBG` swaps it for another picture —LISA's
42, Sunset's 60, The Longing Ribbon's 33, 62, 63 and 96, The Frozen World's 1—.

**What changes in the ports**: LISA's maps 4, 5, 14, 30, 31, 32, 43 and 44, and
The Frozen World's 12 and 13. Map 32's sky is red, beside EasyRPG Player in three
places. The other seven of LISA and The Frozen World's two, captured in thirteen
places, are the same pixel by pixel; LISA's keep their layer above the hero,
where 213 pixels of map 5 and 62 of map 30 went to the wrong side of him. The other eleven games: the same ROM.

The scree, map 520 of the test game: 524 tiles under a flat red that its event
tints, then a box. Red with the tools before on both cores, black sky. Captures:
`/shared/captures/2026-12-19-flat-sky/`.

**Checked** on the branch with main merged, the-advocate's
`193793b6` and the ports' `f96d6c94`: `just lint`, the test game
(2240 passed, and the two of the canteen's visit after its fix), `just test` 41,
`just rust-test`, the thirteen builds with `advocate compare`, `just boot` 311
and A Blurred Line's suite 660. **When merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `8666ff23`, with the whole verification green on the merged tree: the
thirteen builds, boot 311, A Blurred Line 660, the test game 2,242.
