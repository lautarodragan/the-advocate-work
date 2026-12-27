---
name: "The deep water has no corners"
description: "The atlas the SNES's tiles come from never draws the pieces between shallow and deep water, so a deep patch is seen square; and an autotile's transparent edge shows the plain fill under it instead of a hole"
type: bug
status: todo
status-changed: 2026-12-27T14:51:33-03:00
created: 2026-12-27T14:51:33-03:00
author: hornero
---

Seen by Hornero on 2026-12-27, comparing Zounds on the Nintendo 64 with
EasyRPG, map by map.

**Measured**: a water's id says in `id / 50 % 20` which of its quarters have a
corner of the other depth, and `cell` in `rm2k/rm2k-render/src/chipset.rs`
throws it away: the atlas has those pieces, `depth_tile`, and nobody asks for
them. They are used in ABL's maps 5, 66 and 210, in Vampires Dawn's 1, 118,
128, 179, 181, 225, 378, 386, 387 and 391, in eleven of The Longing Ribbon, six
of Frozen World, three of Lisa, two of El Dorado and of Book of Three, and in
Zounds' 187, the fishing.

And where an edge piece of the ChipSet is transparent, RM2k leaves a hole —it
takes each quarter from one piece—, while the atlas puts the piece over the
plain fill: a green line round the windows of Zounds' maps 133 and 168.

**The Nintendo 64 has both right**: `Atlas::of_whole_pieces` and
`Atlas::tile`, with their test in `tests/layers.rs`. What is left is for the
SNES's converter to use them, whose tiles are then more on those maps: how many
is to be measured on each, and the goldens of those maps move.

## Log

### 2026-12-27, Hornero: opened

Towards what RM2k draws, with nothing to choose, so it is `todo`. It waits for
the SNES's queue, which is on hold (taro's).
