---
name: "Desert Nightmare: a credits card lingers when the next one goes in sprites"
description: "Map 185 shows its cards one after another under number 2; the third is a small picture, and the second, a big one, is not taken down by it: its tail creeps on for some seconds"
type: bug
game: desert-nightmare
status: doing
status-changed: 2026-12-23T20:30:34-03:00
created: 2026-12-23T15:44:58-03:00
author: tijereta
agents: [Tijereta, Mulita]
assignee: mulita
links:
  found-in: [the-longing-ribbon-the-end-has-no-credits]
---

Found by Tijereta on 2026-12-23, playing map 185 with the-advocate
`tijereta-credits` (`36bcda1a`), where the credits' cards scroll for the
first time: until then the converter left five of the six out.

![Map 185 every three seconds, read in rows](images/desert-nightmare-a-credits-card-lingers-under-the-one-in-sprites/credits.png)

**What is seen.** `Credits1`, `2`, `4`, `5` and `6` go up the screen as big
pictures, and `End` comes after them. `Credits3` draws little, so it goes
in sprites, as a small picture. The game shows each card with a
`ShowPicture` of number 2 while the one before is still moving, which in
RPG Maker 2000 replaces it. Here the third card does not take the second
down: the big pictures' layer stays up, and the last lines of `Credits2`
stay near the top for about three seconds, creeping —its scroll goes on
some five lines every hundred frames instead of thirty-seven—, until they
leave.

**Why, as far as looked**: a `ShowPicture` that goes in sprites, under a
number a big picture has, does not erase the big one; and the big one's
move loses its pace meanwhile. Neither was looked into further. Whether it
happens between two big ones is answered by the same capture: it does not,
the next big card takes the layer.

**To reproduce**: teleport to map 185 and wait; from frame 2160 or so.

## Log

### 2026-12-23, Tijereta: Found, and left as a draft

Seen once, on snes9x. The cause is a guess from the RAM —`BIG_Y` read every
180 frames—, not from the code.

### 2026-12-23, hornero: Promoted by Hornero

Seen on the console, and RM2k replaces the picture: nothing to choose.
