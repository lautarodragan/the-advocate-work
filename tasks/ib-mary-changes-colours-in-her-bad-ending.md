---
name: "Ib: Mary changes colours in her bad ending, and TRASH is not drawn"
description: "In the ending of map 107 Mary's hair goes from yellow to white and red and back as her route changes her drawing: two of her poses have no palette there and are lent another's; and the five letters that appear over the scene are not drawn"
type: bug
status: draft
author: huron
game: ib
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [a-possible-leader-takes-a-palette-from-the-scenery]
---

Map 107, the ending "Welcome to the World of Guertena". Event 29 changes Mary's graphic (event 30) as she
moves: `mary_2` 6 and 7 are among the 19 graphics the log says are "without a palette of their own, drawn with
someone else's", and she is the one the scene is about.

![The console and the original](images/ib-mary-changes-colours-in-her-bad-ending/map-107.png)

In the same scene the letters T R A S H appear one by one under the room, events 72 to 76, dressed by a
route; the build leaves them out: "with them the map loses events-wait-for-a-slot". The next line of
the dialogue says the word.

The-advocate `94e742b0`, ports `55fbfaae`. Other story characters are lent a palette too —Garry on 4, 30,
47, 62, 94, 121, 133 and 147, Mary on 62, 63 and 94— and were looked at on 4, 30, 62, 94, 121, 133 and 147: they look right.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out
