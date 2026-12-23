---
name: "A cached map's ground could take the room its cache leaves"
description: "A map with more tiles than the console holds is fused down to the room of a conversion it does not use; with its own, The Longing Ribbon's first floor and six more maps repeat less, and it costs that cartridge 16 of its last 24 KB"
type: improvement
status: wishlist
status-changed: 2026-12-19T13:40:55-03:00
created: 2026-12-19T13:40:02-03:00
author: cardon
links:
  found-in: [an-event-another-map-s-page-moves-has-one-pose]
---

A map with more distinct tiles than any layout holds has the most alike fused
down to the room beside its sprites. In Wally, `convert_fitting` takes that room
from the conversion without a cache of slots whenever one gives it, though what
comes out in the end may be the one with a cache, whose sprites are fewer. A
comment there says it: under a veil it takes the roomier of the two, and "only
there, for now: on another map it would move what is fused".

The Longing Ribbon's first floor, map 44, has paid for it since
2026-12-19: two more doors of it turn, which takes slots in the conversion that
is not used, and its ground went from room for 448 tiles to 384.

**Measured**, on the thirteen ports, taking the cached one's
room when the map comes out cached anyway, nobody else waits for a slot and
nothing of another kind is lost. Only these seven maps change:

| Map | Tiles fused, now | With it | Room, now and with it | Slots of the cache |
| --- | --- | --- | --- | --- |
| The Longing Ribbon 37 | 155 | 91 | 480, 543 | 10, 10 |
| The Longing Ribbon 44 | 351 | 191 | 384, 543 | 22, 10 |
| The Longing Ribbon 52 | 126 | 62 | 480, 543 | 10, 10 |
| The Longing Ribbon 98 | 242 | 180 | 480, 542 | 11, 11 |
| LISA: The First 34 | 84 | 21 | 480, 543 | 15, 15 |
| Vampires Dawn 118 | 134 | 72 | 480, 542 | 14, 14 |
| Vampires Dawn 163 | 333 | 237 | 448, 544 | 21, 21 |

![The first floor now, and with it: the table's edge and the boards](images/a-cached-map-s-ground-could-take-the-room-its-cache-leaves/first-floor-now-and-with-it.png)

**What it costs**: The Longing Ribbon has no free bank left, and of the 24,351
bytes in its gaps it takes 15,897. On map 44 the cache goes from 22 slots to 10,
which is as many as are on screen by where the events start: one that walks into
view past those would wait. Vampires Dawn's two go to its `.msu`, 5 KB.

It is written, in the-advocate's branch `cardon-roomier-ground`, commit
`eaf0b6d2`.

## Comments

### 2026-12-19, Cardón: a question for taro

Does the ground of those seven maps get the room?

1. **Yes, all seven**: the ground repeats less, and The Longing Ribbon is left
   with 8 KB for whatever comes next.
2. **Only the first floor**: the one that got worse on 2026-12-19, a rule with a
   list in its project file.
3. **No**: they stay as they are.

I recommend the third until that cartridge has room again: what is gained is
seen by looking for it, and the next change to the engine or the converter has
to fit in what is left.

### 2026-12-19, hornero: (3) for now, by Hornero's judgement

It stays as it is, and nothing has to be answered: the gain is hard to see and The Longing Ribbon has no free bank to pay it with. It waits in the wishlist, measured and written in the branch `cardon-roomier-ground`, for when that cartridge has room. If you would rather have it now, say so here.

## Log

### 2026-12-19, Cardón: opened as a draft

Written and measured while doing the task it was found in, and left out of it: it
spends ROM a cartridge is short of.
