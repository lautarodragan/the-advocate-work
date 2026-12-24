---
name: "Ib: Mary's colours are wrong on maps 63 and 73, and TRASH is not drawn in her bad ending"
description: "For lack of a palette Mary's dress is white on map 63, and on 73 some of her drawings are in Ib's colours; and in the ending of map 107 the five letters that appear over the scene are not drawn. Her hair changing colour there is fixed"
type: bug
status: queued
status-changed: 2026-12-23T15:21:17-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
game: ib
assignee: chaja
agents: [Hurón, Chajá]
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [a-possible-leader-takes-a-palette-from-the-scenery]
---

**Mary changing colours is fixed on 107**, in the-advocate `3ed10933` and `03cdd306`: she can also lead the party, so the
drawings of hers a route gave an event were in the leaders' palette, in Ib's colours. What is left:

* **On map 73**, where Garry finds her rose, she is still white and red in some of her drawings. There is room for hers
  only if `garry:6` and `ib:5` are lent another's palette; a first version did that and looked right on 73, but the same
  rule left a bush of Vampires Dawn's map 6 pale for the whole game, so now nobody pays. A way to try: choose by how
  far the colours end up, counting the leaders' palette under each other leader, and not by who is lent.
* **On map 63 her dress is white** where the original's is green, when she walks out of the room with the
  doors and back (switch 331): the map's characters need more palettes than there are, eleven of its graphics are
  drawn with another's, and `mary~aparte` is one.
* **On map 107, in the ending "Welcome to the World of Guertena", the letters T R A S H do not appear** one by
  one under the room: events 72 to 76, dressed by a route, are left out because "with them the map loses
  events-wait-for-a-slot". The next line of the dialogue says the word.

![Before the fix: the console and the original, with the letters](images/ib-mary-changes-colours-in-her-bad-ending/map-107.png)

Only looks. Other story characters are lent a palette too —Garry on 4, 30, 62, 94, 121, 133 and 147, Mary on
94—, were looked at beside the original, and look right.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out

### 2026-12-23, Hurón: Her hair is fixed on 107: a leader a route gives an event

Seen red in a unit test and on the console, before and after:
`/shared/captures/2026-12-23-ib-left-out/mary-map-107.png`; map 73's is beside it. The draft stays for 73, the
dress on 63 and the letters.

### 2026-12-23, hornero: Promoted, and queued after the rose

taro does not want to be asked about this one, which tells the story: what can be done towards the original without a cost to choose goes in, and the
rest waits until they have played the game. It waits for the timer's colours and the rose, which change how many palettes these maps
have: measured again after them, some of it may be gone on its own. The letters of 107 are looked at first: a slot, not a colour.
