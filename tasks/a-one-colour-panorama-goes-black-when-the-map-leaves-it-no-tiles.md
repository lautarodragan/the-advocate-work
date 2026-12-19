---
name: "A one-colour panorama goes black when the map leaves it no tiles"
description: "A panorama of a single flat colour is dropped to black when the map's own tiles leave no room in VRAM, though it needs no tile at all: LISA: The First's map 32, Bile, loses its red sky"
type: bug
status: doing
author: mulita
game: lisa-the-first
assignee: tijereta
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
