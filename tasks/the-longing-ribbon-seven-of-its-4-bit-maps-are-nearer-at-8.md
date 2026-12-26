---
name: "Seven of The Longing Ribbon's 4-bit maps are nearer at 8"
description: "With the ground's colours in rows for the layer above, seven of the eight maps its project lists in four_bit_ground come nearer the original at 8 bits than at 4"
type: feature
game: the-longing-ribbon
status: draft
status-changed: 2026-12-26T08:13:48-03:00
created: 2026-12-26T08:13:48-03:00
author: mulita
assignee: taro
---

Found by Mulita on 2026-12-26, in [`the-layer-above-keeps-one-palette-and-loses-its-hues`](the-layer-above-keeps-one-palette-and-loses-its-hues.md), with `mulita-rows` in the-advocate.

The project lists eight maps in `[graphics] four_bit_ground`, since at 8 bits their layer above had one palette and lost its hues: the gate of map 7 is one. That is what the ground's colours in
rows now mend at 8 bits, without the 4 bits. How far each is from the game's own drawing, the converter's count (the mean over the map of the squared distance in CIE Lab):

| map | tiles fused at 8 | 8 bits, before | 8 bits, with the rows | 4 bits, today's build |
|---|---:|---:|---:|---:|
| 7 | 379 | 33.24 | 10.28 | 12.08 |
| 10 | 407 | 27.63 | 7.59 | 10.39 |
| 18 | 404 | 34.74 | 11.51 | 12.16 |
| 19 | 57 | 22.96 | 1.97 | 7.45 |
| 41 | 40 | 22.14 | 1.15 | 8.00 |
| 42 | 390 | 34.03 | 10.56 | 10.93 |
| 44 | 351 | 3.77 | 3.77 | 1.69 |
| 50 | 55 | 22.75 | 1.76 | 8.49 |

![Maps 7 and 19: the original, 8 bits before, 4 bits as in today's build, and 8 bits with the rows](images/the-longing-ribbon-seven-of-its-4-bit-maps-are-nearer-at-8/the-gate.png)

**What the numbers do not say**: at 8 bits those maps have ground tiles fused into others, as many as the table says, and the number and the eye have disagreed about that before. On 19, 41 and 50 they
are few and the gain is large. On 7, 10, 18 and 42 there are about four hundred and the two ways are near each other. In the picture the ground of the first column is the 8-bit one, so it does not show
what the fusion loses.

Vampires Dawn's map 249, listed too, stays nearer at 4: 17.86 against 24.25. And A Blurred Line's 148, 0.15 against 1.63.

## Comments

### 2026-12-26, Mulita: a question for taro

Which of The Longing Ribbon's eight maps at 4 bits go back to 8, now that the layer above keeps its hues there?

1. **19, 41 and 50**: the three with few fused tiles, where 8 bits is four to seven times nearer. The other five stay at 4. This is what I would do.
2. **The seven that are nearer**: 7, 10, 18 and 42 too, with some four hundred ground tiles fused in each.
3. **None**: the eight stay as they are.
