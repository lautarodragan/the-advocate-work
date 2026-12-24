---
name: "A battle animation that shares the timer's palette is drawn with what is left, even three colours"
description: "The Longing Ribbon's 17 maps and Ib's 9 now draw their animations in 3 and 5 colours, and their characters go from eight palettes to seven; before, those maps drew none"
type: feature
status: draft
status-changed: 2026-12-24T02:43:21-03:00
created: 2026-12-24T02:43:21-03:00
author: carpintero
assignee: taro
---

From [`abl-the-opening-s-maps-have-one-row-for-the-battle-animations`](abl-the-opening-s-maps-have-one-row-for-the-battle-animations.md), the-advocate `cd7b878a`: a map whose timer's digits did not fit in seven sprite palettes used to give its characters the eight and draw no battle animation. Now the timer opens the eighth and the animation takes the entries it leaves.

## What it gives each game, from the converter's logs

* A Blurred Line, maps 9 and 157: thirteen entries. Looked at: the animations read as themselves.
* Zounds, one map: thirteen.
* Ib, nine maps: **five** entries.
* The Longing Ribbon, seventeen maps: **three** entries, where the palette also holds the drops and the grains.

On all of them the characters go from eight palettes to seven. Ib's one golden that moved is 268 pixels of two characters.

## Not looked at

No animation of Ib's or The Longing Ribbon's was seen on the screen in three or five colours, nor whether those maps ever play one: the converter keeps the row for any map whose pages name an animation. The rule has no floor: `map_animation` in `rm2k-snes/wally/src/sprites/extras.rs` of the-advocate shares whatever is left, and none only at zero.

## Comments

### 2026-12-24, Carpintero: a question for taro

With few entries left of the timer's palette, an animation is drawn in three or five colours and the map's characters give up a palette for it. Before, such a map drew no animation and kept its eight. Which is it, where the entries are few?

1. **Drawn with what is left**: as built. No animation is hidden; some are in three colours.
2. **Look first**: captures of one animation of The Longing Ribbon in three colours and one of Ib's in five, beside the original, and then choose.
3. **The game's choice**: a key in `advocate.toml` with the maps, or the fewest colours, under which the map keeps its eight palettes and draws none.

Recommendation: 2. "Hide no animation" was asked for A Blurred Line, where the entries are thirteen; three colours nobody has seen.

## Log

### 2026-12-24, hornero: Joined with the timer's few colours, it is ten maps

On the merged tree, where the timer's digits yield to the characters first,
fewer maps need to share: The Longing Ribbon ten and no longer seventeen
—5, 35, 36, 39, 44, 64, 83, 88, 94 and 95, still three entries—, Ib none of
its nine, and A Blurred Line the same two with thirteen. So the question is
about The Longing Ribbon alone.
