---
name: "Vampires Dawn: the 'Asgar's Castle' picture is cut"
description: "On Eingang Schloss (map 56) EV0017's picture saying ASGAR'S CASTLE shows with pieces missing: it is drawn as objects, and the line is full"
type: bug
game: vampires-dawn
status: draft
author: taro
assignee: taro
agents: [Calandria]
---

taro, on 2026-12-07 (`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/Eingang Schloss 56/bug.txt`):

> the picture that says "Asgar's Castle" doesn't show completely. parts
> of it are not rendered. seems to be rendered in the object layer, so it
> makes sense. [...] it seems like it would fit in the object layer if the
> doors were baked into a background layer.

![All layers](images/vampires-dawn-asgar-s-castle-title-picture-is-cut/all-layers.png)

## Comments

### 2026-12-07, Calandria: a question for taro: where the castle's title goes

The title is a whole line of objects by itself (32 of 34 slivers), so
anything else on its rows cuts it. Ways out:

- **(a)** Draw pictures that fit on a background layer —BG3, as the
  message does— instead of as objects: a picture no longer competes
  with the characters. A change in how pictures are drawn, for every
  game: a project of its own.
- **(b)** Narrow this picture to 240 pixels (cut 8 more on each side,
  letters included): 30 slivers, and with the hero 34, which fits only
  without the doors, which do not go into the background here.
- **(c)** Leave it in the known issues: the title shows for four seconds,
  once.

Recommendation: (c) now, and (a) as the real answer if more pictures over
crowded screens turn up; (b) cuts letters and still loses to the doors.

## Log

### 2026-12-07, Hornero: opened

From taro's reports of 2026-12-07, played on the build of the-advocate
`b1db0d13` and the ports `9e3e9a93` up to the execution in Shannar.

### 2026-12-07, Hornero: taken for Calandria

With the other graphical ones of the same day, after or beside the
functional ones (taro's): cheap ways first —what could leave the object
layer to make room—, before anything that changes how characters move.

### 2026-12-07, Calandria: the picture alone is 32 of the 34 slivers

Taken from the-advocate `b1db0d13`, the ports `c84211b8`. Arrived on map 56
at (8, 8) with switch 42, as out of the castle, and the OAM read every tick
for 90 ticks (`~/scratch/calandria/objects/pic.py`).

**Which limit: the 34 slivers of a line.** The worst line (screen line 97)
carries 11 objects and 44 slivers: the picture's eight 32x32 objects side
by side (x 8 to 263, 32 slivers), the hero (4) and the two doors behind
it, `Tür` (`EV0005`) and `EV0006` (8). `Asgschloss.png` is 300x100 and its
letters fill 291 of those 300 pixels across, so on our 256-pixel screen
they cover the whole width.

**Drawing the doors into the background, as taro proposed, is not
enough**: without them the line is the picture's 32 and the hero's 4, 36,
since the title lands on the hero's rows. And on this map they cannot go
in anyway: the hero reaches map 56 from places the converter cannot
bound —`standing` is `None`, "someone can be anywhere"—, so it cannot
know where he stands behind them; one of them, `Tür`, is also turned by
`EV0018`'s scene. `baked_events = true`, now on every Vampires Dawn map,
leaves this map as it was.

The PPU drops the slivers of the lowest OAM indices first, and the
picture's objects are 0 to 7: it is the picture that loses pieces.

### 2026-12-07, Calandria: captures

Captures in `/shared/captures/2026-12-07-vd-object-layer/`: the title on its fullest frame.
