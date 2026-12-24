---
name: "ABL: map 2 has one row for its battle animations"
description: "The opening's first map: its sprite tiles and its ground's are both full, so 78, 3 and 62 are at 85, 74 and 47 % there"
type: feature
status: draft
status-changed: 2026-12-23T22:04:15-03:00
created: 2026-12-23T22:04:15-03:00
author: carpintero
assignee: taro
---

What is left of [`abl-the-opening-s-maps-have-one-row-for-the-battle-animations`](abl-the-opening-s-maps-have-one-row-for-the-battle-animations.md), whose log has the measure of every way: the second name table gave maps 3 and 105 their rows, and reaches nothing on map 2.

## What is seen

On map 2 —the opening's first, the security door— three battle animations are smaller than RM2k's: 78, the punch on the door, at 85 %; 3 at 74 %; and 62, the lightning, at 47 %. 78 and 3 need two rows of blocks to be at their size, and 62 four.

## Why

Map 2 is `WINDOW_PANORAMA_BG`, and every word of its VRAM is taken: its sprite bank is 384 of 384 tiles —256 of characters in 13 slots, a row with the timer's digits and the drops, and the animations' row—, its ground 376 of 384 units, its panorama 320 of 320, and the window. The second name table reaches only the ground's piece, which is full.

## The one way left that takes from nothing on the screen

Map 2 keeps **eight events drawn with a ChipSet tile as 32x32 objects**, a block of 16 tiles each. As 8x8 objects a look is 4 tiles: by arithmetic up to 96 tiles come back, a row and a half. **Not built, so not measured**: whether the bank closes into a whole row is what a build says. Today they are small only where a line's slivers, the slots or the layout ask for it —`convert_at_its_depth` in `rm2k-snes/wally/src/map.rs` of the-advocate—, because four objects a tile cost the tick: Zounds' map 96 went past a tick per frame with ten of them (taro's, 2026-12-21). A fourth reason there, "its battle animations are shrunk and small tiles give them a row", is a rule for any map, with nothing tuned; what it needs is Wally knowing what the rows are worth, which today only the map data's stage does.

With one more row, 78 and 3 are at their size and 62 at about 70 %.

## Comments

### 2026-12-23, Carpintero: a question for taro

Map 2's animations can get one more row only by drawing its eight tile events as 8x8 objects, which costs the tick on the opening's busiest map: 32 objects where there are 8. Whether that is worth trying is yours.

1. **Try it**: build the rule —small tile events where they give the animations a row—, measure the tick on map 2 with the vblank probe, and show 78 and 3 at their size beside today's. If the tick does not hold, it is not merged.
2. **Leave map 2**: 85 %, 74 % and 47 % stay, as a known issue.

Recommendation: 1. The punch on the door is the first animation the game shows, and the measure costs a night; the rule only fires where an animation is shrunk for lack of a row.
