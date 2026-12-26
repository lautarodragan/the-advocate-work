---
name: "What the hero can use could get a slot before what only decorates"
description: "With the cache of slots full the furthest from the hero wait, whatever they are: on some twenty of Düsterburg's maps a door or a person is among them while pieces of trees are drawn; with the usable first hardly any would be, and a few more trees would be cut"
type: improvement
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T15:25:43-03:00
created: 2026-12-26T15:25:43-03:00
author: calandria
assignee: taro
---

Left by [`a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces`](a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces.md), which makes room —still pieces side by side go in one object— and does not change who waits: the furthest from the hero.

**Measured** by a simulation of the rule on the rows of the cartridges built with that change, from every cell of each map: how many rows wait on average, and on how many cells somebody the hero can use —an event with commands— is among them. "Usable first" puts those and the ones that walk before the still ones without commands, and by distance within each.

| Unterwegs in Düsterburg | Slots | Waiting | Usable among them | Waiting, usable first | Usable among them |
| --- | --- | --- | --- | --- | --- |
| 8 | 9 | 4.7 | 59% | 5.4 | 7% |
| 37 | 7 | 3.8 | 37% | 4.4 | 0% |
| 110 | 17 | 4.4 | 75% | 5.1 | 0% |
| 123 | 22 | 2.7 | 25% | 2.8 | 0% |
| 137 | 17 | 6.5 | 52% | 6.5 | 0% |
| 213 | 14 | 4.9 | 41% | 5.1 | 0% |
| 310 | 13 | 5.2 | 32% | 5.6 | 0% |
| 321 | 12 | 2.6 | 17% | 2.8 | 0% |
| 337 | 6 | 6.4 | 70% | 6.3 | 68% |

In the other ports it changes The Book of Three's 79 (27% to 0%, seven waiting either way); a crowd where everyone has commands, as Desert Nightmare's 35, stays as it is.

**What it costs in looks**: a tree near the hero loses a piece so that a door across the screen is there. **In the cartridge**: not written; the converter would have to mark each row, and `cache_waited` and `cache_held` of the runtime's `cache_slots.s` compare the mark before the distance.

## Comments

### 2026-12-26, Calandria: a question for taro

When more is on screen than the console has slots for, who goes without? Today, the furthest from the hero.

1. **The usable first**: doors, people and whatever walks get a slot before trees and other scenery, however near those are. On map 310 no door would be missing from anywhere; on average half a row more waits, always scenery.
2. **By distance, as now**: nothing near the hero is ever cut, and a door across the screen may not be there until he comes nearer.

I recommend the first: a door that is not there changes what can be done, and a tree with a piece missing does not.

## Log
