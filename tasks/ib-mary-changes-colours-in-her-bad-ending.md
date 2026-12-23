---
name: "Ib: Mary's dress is white on map 63, and TRASH is not drawn in her bad ending"
description: "On map 63 Mary's dress is white and not green, for lack of a palette; and in the ending of map 107 the five letters that appear over the scene are not drawn. Her hair changing colour there and on 73 is fixed"
type: bug
status: draft
author: huron
game: ib
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [a-possible-leader-takes-a-palette-from-the-scenery]
---

**Mary changing colours is fixed**, on 107 and on 73, in the-advocate `3ed10933`: she can also lead the party, so
the drawings of hers a route gave an event were in the leaders' palette, in Ib's colours. What is left:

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

### 2026-12-23, Hurón: Her hair is fixed: a leader a route gives an event

Seen red in a unit test and on the console, maps 73 and 107, before and after:
`/shared/captures/2026-12-23-ib-left-out/mary-map-73.png` and `mary-map-107.png`. The draft stays for the
dress on 63 and the letters.
