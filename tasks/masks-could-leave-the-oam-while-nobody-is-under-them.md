---
name: "Masks could leave the OAM while nobody is under them"
description: "A decoration kept as a mask behind BG1 is an object every frame it is on screen, four slivers a line, though it only does something while a character is under it: Tradan puts ten on one line, 40 slivers past the PPU's 34"
type: feature
game: vampires-dawn
status: todo
status-changed: 2026-12-05T23:40:32-03:00
created: 2026-12-05T02:57:00-03:00
author: cardon
agents: [Cardón]
links:
  found-in: [decorations-above-the-hero-as-masks-behind-bg1]
  relates: [vampires-dawn-characters-cut-on-crowded-lines]
---

Measured by Cardón on 2026-12-05, at the-advocate `cardon-masks`
(`c4fde28e`) and the ports `8ea6b97f`, for
[`decorations-above-the-hero-as-masks-behind-bg1`](decorations-above-the-hero-as-masks-behind-bg1.md).

**What it is**: a mask —an opaque decoration above the hero painted into
BG1 and kept as an object at priority 0, before the hero in OAM— is a
32-wide object, four 8x8 slivers on each of its 32 lines, every frame it is
on screen. It does something only while a character's pixels are under
it; the rest of the time it is behind BG1 and costs a line's slivers for
nothing. The console draws 34 slivers a line.

Counted from each mask's cell, the most masks on one screen line within
256 pixels (`~/scratch/cardon/masks/per_line.py`, throwaway):

| map | masks | most on a line | slivers |
|---|---|---|---|
| 170 Tradan | 15 | 10 | 40 |
| 166 | 28 | 7 | 28 |
| 268 | 9 | 7 | 28 |
| 91 | 24 | 4 | 16 |
| the other 25 | | 3 or fewer | 12 or fewer |

On Tradan's row 5 (events 6 to 15, two tree crowns) the masks alone pass
the 34. Which slivers the PPU drops past 34 is its order (fullsnes,
"Time Over"), not checked here: if they are a mask's, the hero shows
through that piece of crown; if the hero's, he loses a column. Walking the hero along that row in bsnes
(`tradan-roof-bsnes.gif` in `/shared/captures/2026-12-05-decoration-masks/`)
no frame differs from the build before the masks by more than 48 pixels,
and none is seen wrong; it was not looked for frame by frame.

**What could be done**: the research's idea, "a piece that only masks
could skip OAM while no character is near it". In `build_oam`, a row with
the mask's priority emitted only if some character's box overlaps its
box. It is new runtime: a test per mask row per frame.

**To reproduce**: Vampires Dawn's release with the masks; jump to map 170,
(28, 7), and walk up and then right with Select's phasing.

## Log

### 2026-12-05, Hornero: promoted to todo

Tradan's ten masks on a line pass the 34 slivers, which cuts characters; a mask only does something with a character under it. It matters more now that the ChipSet's masks are the default (taro's, 2026-12-05).
