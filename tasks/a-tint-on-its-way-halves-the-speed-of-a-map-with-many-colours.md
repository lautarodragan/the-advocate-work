---
name: "A tint on its way halves the speed of a map with many colours"
description: "While a TintScreen moves, Unterwegs in Düsterburg's map 2 runs at 2.0 frames a tick from its first tick to its last: re-tinting 239 colours costs 0.59 frames a tick, and the map leaves 0.2"
type: optimization
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T00:10:26-03:00
created: 2026-12-26T00:10:26-03:00
author: calandria
assignee: taro
---

Found by Calandria on 2026-12-25 in [`unterwegs-in-dusterburg-map-2-runs-at-half-speed`](unterwegs-in-dusterburg-map-2-runs-at-half-speed.md), where
taro saw it. The map darkens or clears each time the hero crosses a column of cells (events 6, 27 and theirs), in two seconds, and all that time the game
goes at half speed: four seconds of a slow map.

**Measured** with the ports' `just profile`, `2:44:24:on624` and `2:38:24:on624` (`--settle 400 --ticks 118`), the-advocate's branch `calandria-half-speed`:

| | frames per tick | work of a tick, median |
|---|---|---|
| (44, 24), no tint moving | 1.02 | 0.79 |
| (44, 24), a tint on its way | 2.03 | 1.43 |
| (38, 24), a tint on its way | 2.03 | 1.32 |
| (44, 24), the tint already there | 1.04 | 0.84 |

A step re-tints 96 colours of ground, 16 above, 112 of characters and the hero's 15, each with its saturation, in two halves on two ticks: `event_tint`,
0.585 frames a tick, of which `tint_colors_saturated` is 0.49. It is some 250 cycles a colour. Writing the loop again might take a tenth or two off, by a count of its cycles, and
160 of the colours are different, so working each out once takes at most a third: neither reaches the 0.2 there is. So on this map the pace of the
steps is what has to give, which is [taro's choice of 2026-12-05](https://github.com/lautarodragan/the-advocate-docs/blob/main/src/divergences/a-tint-fade-moves-every-other-frame.md): every other frame.

At half speed a step is already seen for four frames of the screen, not two.

## Comments

### 2026-12-26, Calandria: a question for taro

How often should a tint that takes its time move? Today it does every two ticks, on every map, and where that does not fit the whole game slows down.
The console has 32 levels of each colour, so a slow fade has steps in which nothing can change by more than a fraction of one: in this one, 100 to 40 in 120 frames, even
white changes a level only every six or seven.

1. **As often as a level changes**: each fade takes its steps no closer than its brightest colour changes by one level, and a step's work is spread over those ticks. This fade would move every six ticks and cost some 0.2 a
   tick: about 1.0 at (44, 24) and 0.9 at (38, 24), calculated, not tried. A fast fade stays as it is, every two. What is lost: some colours change up to four frames later than in RM2k.
2. **Every four ticks, always**: simpler, 0.29 a tick; not enough here, and fast fades are seen in bigger steps.
3. **As it is**: the map at half speed for as long as the tint moves.

I recommend the first: it has no number to adjust, and it does not change the fades that are fast.
