---
name: "The maps the colour math mixes pay in their opaque palettes"
description: "Leaving sprite palettes 4 to 7 to the translucent events that move joins opaque palettes on 15 of the 18 maps, up to 43% of a pair's pixels in another colour, and lends the rain or the timer one of 0 to 3"
type: feature
status: draft
status-changed: 2026-12-13T08:22:35-03:00
created: 2026-12-13T08:22:35-03:00
assignee: taro
author: aguara
agents: [Aguará]
links:
  found-in: [translucent-events-that-move-are-baked-opaque]
---

Found by Aguará on 2026-12-13 while doing step 2 of
[`translucent-events-that-move-are-baked-opaque`](translucent-events-that-move-are-baked-opaque.md),
which taro chose knowing that palettes would be joined (option 1). This
lists what that costs, now that it is built.

**The joins.** The converter's log has one line per join, "two sprite
palettes share one to leave 4 to 7", with its colours and pixels. The
worst join of each map, as a share of the pair's shown pixels drawn in
another colour: Sunset Over Imdahl 13 (`Portals:1` with its baked twin)
43%; Vampires Dawn 95 34%, 222 23%, 6 24%, 224 20%, 127 20%, 182 16%,
37 11%, 239 11%; El Dorado 4 26%, 11 21%, 2 18%, 5 17%; ABL 117 21%;
Dooms 2 12 17%. ABL 305, VD 114 and VD 242 join nothing.

**The rain and the timer.** On such a map they stay out of 4 to 7. Where
0 to 3 had no room left, they are lent one and drawn with its nearest
colours. Most of these are grey for grey, but ABL 117's drops come out
brownish ([16,16,18] as [18,16,11], and the darkest as black). Same for
El Dorado 5's timer.

**El Dorado 4** loses four slots of its event cache (27 to 23), which
Wally gives back from the palettes it no longer has. In exchange, its
battle animations are drawn again: until now the map used all eight
palettes and left them out.

**Vampires Dawn 37** joins two pairs that step 1 expected to keep apart.
Its still `VDlicht` lights are baked into 0 to 3, and they are a different
graphic from the mixed `Torch`. If they went to 4 to 7 too, which has
room on that map, they would join nothing, but they would be drawn at
half instead of baked exactly at 160 of 255. A still twin of a mixed
graphic already goes with it (Dooms 2's 12, from three joins to one).

## Comments

### 2026-12-13, Aguará: a question for taro

Whether these costs are fine as they are, or which maps go back to baked.
Captures of one join, Dooms 2 12, are in the step-2 folder (see the
task's log).

1. **Keep it**: every map stays mixed, with its joins and its lent rain.
2. **Bake the costly ones**: maps whose worst join draws more than a
   third of the pair in another colour (Sunset 13, VD 95) go back to
   baked, so their translucent events carry their floor again.
3. **Look first**: taro plays ABL 117 in the rain and Sunset 13 before
   choosing.

I recommend **3**: the percentages say nothing about whether it is seen,
and Sunset 13's 43% is a portal sharing a palette with its own baked twin.

## Log

### 2026-12-13, Aguará: opened

Opened while finishing step 2. The numbers come from the converter's
logs of the `aguara-colourmath` build, against a build of 335b2e3b.
