---
name: "A light that changes is drawn beforehand, and swapped by cells"
description: "A room whose light changes under one picture number keeps one of them for good; a painted map could carry the room under each and send the cells that differ, as it does for a ChangePBG: 3 to 8 KB each in four of Desert Nightmare's rooms"
type: feature
game: desert-nightmare
status: draft
status-changed: 2026-12-19T00:23:39-03:00
created: 2026-12-19T00:23:39-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest]
  relates: [desert-nightmare-the-locks-pictures-are-drawn-into-their-rooms]
---

taro's idea, 2026-12-18: what does not move and shows in several ways could be
drawn beforehand in several versions, shown and hidden by its commands. Measured
by Tijereta on 2026-12-19 on the-advocate `tijereta-shadow`; the numbers and how
they were taken are in the log of
[`of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest`](of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest.md).

**What is seen today**: these keep one light for good, the one shown most.

| map | what changes in the original | cells | ROM |
|---|---|--:|--:|
| 60, the bar's street at night | a light that blinks | 18 | 3 KB |
| 21, the warehouse | the light under the door goes when it closes | 36 | 4 KB |
| 26, the warehouse's small room | nearly black until the lever is pulled | 112 | 6 KB |
| 170, a house | its light changes | 158 | 7 KB |
| 95, the dream | it goes black | 732 | 26 KB |

**How**: a painted map already swaps its painting by the cells that differ, with
the screen on (`paint_swap` in `runtime/painted.s`, for `ChangePBG`), and these
five are painted. New: the version picked by which pictures are up, an opcode for
it, and the conversion of each version in the same palettes. A version for each
combination of the pictures of the map that change, and not for each picture.

## Comments

### 2026-12-19, Tijereta: a question for taro

The big lights that change are still one for good. Are they worth their versions?

1. **The four cheap ones**: 21, 26, 60 and 170, some 20 KB of ROM in all and the
   change in one to three frames. What the player sees most is 26: the room is
   nearly black until the lever is pulled, and today it is lit from the start.
2. **All five**: 95 too, 26 KB more, and its black comes from left to right in
   some ten frames instead of at once.
3. **None**: each room keeps one light, as today.

All of them share the room's palettes between its versions, which costs each
room some colours: how many is not measured.

Recommended: **1**, after the other things in the queue: it changes how a puzzle
room looks, and nothing else does it.

## Log
