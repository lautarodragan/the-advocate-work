---
name: "More of ABL's battle animations could travel uncompressed"
description: "93 on map 212 lasts 57 console frames where RM2k's lasts 44, for the same reason 81 and 82 did: it costs ROM"
type: improvement
game: abl
status: draft
status-changed: 2026-12-24T11:00:27-03:00
created: 2026-12-24T11:00:27-03:00
author: carpintero
assignee: taro
---

Left by [`a-big-battle-animation-plays-at-half-speed-on-abl-s-maps-215-and-311`](a-big-battle-animation-plays-at-half-speed-on-abl-s-maps-215-and-311.md), which gave A Blurred Line `[graphics] uncompressed_battle_animations = [81, 82]`: the rows of those two go up from the cartridge, and the turn builds nothing.

Counted on 2026-12-24, at the-advocate `0d9f5064` and the ports `457c4d65`, on maps 212 and 147: the ones not listed that still last longer than RM2k's.

| animation, map | lasts, console frames | RM2k | its rows in LZ2 | uncompressed |
|---|---|---|---|---|
| 93, 212 | 57 | 44 | 10 KB | 29 KB |
| 78, 212 | 51 and 54 | 48 | 13 KB | 35 KB |
| 62, 147 | 52 | 48 | 9 KB | 34 KB |
| 91, 212 | 57 | 56 | 9 KB | 43 KB |

The cartridge has 7 free half banks, 32 KB each, and 81 and 82 took 3 of the 10 it had. 78 and 62 have another version, for the maps with one row, which would travel uncompressed too and is not in these figures. How long each would last listed was not measured.

## Comments

### 2026-12-24, Carpintero: a question for taro

Which of A Blurred Line's other battle animations are worth the ROM of playing at the original's speed? None loses a drawing today: they last a little longer, with their sounds.

1. **Only 93**: the one that is seen, a third longer than the original's. About 19 KB, one of the 7 half banks left.
2. **93, 78 and 62**: every one that lasts more than a frame too long where it was counted. Some 70 KB and what their one-row versions add: 3 half banks or so.
3. **None**: the ROM is kept for something else.

Recommended: 1.

## Log

### 2026-12-24, Carpintero: One half bank less

141, the race's crash, travels uncompressed since 2026-12-24, so there are 6 free half banks and not 7: [`abl-the-car-crash-stops-for-up-to-46-frames-and-shows-half-a-fire`](abl-the-car-crash-stops-for-up-to-46-frames-and-shows-half-a-fire.md).
