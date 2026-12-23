---
name: "Vampires Dawn: the 'Asgar's Castle' picture is cut"
description: "On Eingang Schloss (map 56) EV0017's picture saying ASGAR'S CASTLE shows with pieces missing: it is drawn as objects, and the line is full"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-08T22:35:27-03:00
created: 2026-12-07T18:00:57-03:00
author: taro
assignee: taro
agents: [Calandria]
links:
  blocked-by: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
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

### 2026-12-08, Hornero: more ways, after taro's notes

taro, in chat: a layer only while the picture shows; no colours lost for
good; a flattened map would block movement, and one layer breaks the fade;
narrowing or dropping objects does not hold for every map; a place's name
the first time in is a pattern worth a solution of its own.

What the runtime already has: the message window **is** a layer that
shows for a while. On its lines HDMA switches BG2 to a tilemap of its own,
with its scroll pinned, palette 0, and no VRAM write while it shows
(`build_hdma` in `runtime/messages.s`). A title is the same kind of band.

- **(d) The title as a band of BG2.** On the title's lines BG2 points at a
  tilemap of its own, pinned to the screen; elsewhere it is still the
  layer above. No objects, so the characters keep all 34 slivers; its
  palette goes up while it shows and comes back after, so no colour is
  lost for good; the map keeps scrolling, since only the band is pinned.
  What it costs is the layer above on those lines, which a message without
  a background already costs. That loss can shrink: **a camera at rest
  sits on the 16-pixel grid**, so at rest the band can carry a copy of the
  layer above's cells, with only the cells that have ink replaced. The
  layer above is then lost by 8x8 cells under the letters, not on whole
  lines, and only while the camera moves is the whole band lost. HDMA can
  also switch BG2's tile base on those lines, so the tiles go wherever
  VRAM has room. A message at the same time fits in the same tables; if
  they overlap, the message wins, as in RM2k. Characters marked above
  would pass in front of it; RM2k draws pictures over them.
- **(e) Objects only where there is ink.** Today the title is eight 32x32
  objects, so every line costs 32 slivers, letters or not. Cut into small
  pieces over the cells with ink, a line costs only its letters. Cheap,
  and good for every picture, but not enough alone: a dense line is still
  full, and small pieces hit the 32 objects a line allows.
- **(f) Choose who loses.** The PPU drops the lowest OAM indices' slivers
  first, and that is the picture today. The order is ours: the doors
  could lose instead, or the loss could rotate frame by frame (flicker).
  A stopgap.
- **(g) The converter measures and routes.** It knows a picture's slivers
  per line when it builds: past a threshold, the picture goes to (d); if
  it covers the screen, to the big picture (mode 1). The case is decided
  per picture, not per game, and the build says so.

The fade: no layer can fade a picture smoothly over an arbitrary map on
this console. Colour math only adds, subtracts or halves. Objects are no
better: only palettes 4-7 take part, and only at 50%. On the band's lines
HDMA can move BG2 to the subscreen and add it, so the title glows in from
black; or there can be a 50% step, or mosaic. Which of those is a
question of looks.

A Blurred Line's "1 year previously", over black, fits (d) as it is: there
is no layer above to lose.

Recommendation: (d) with (g) deciding, as a feature for every game (a
project of its own: its own task), with (e) as the cheap half if (d)
waits. To measure before choosing: free VRAM per layout for the band's
tiles, and the fade the title is given in Vampires Dawn.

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

### 2026-12-08, Hornero: taro's choice: (d) and (g)

taro chose (d) and (g) on 2026-12-08: the band of BG2, with the converter routing each picture. It waits for that feature, its own task, which Calandria takes now.

### 2026-12-08, Hornero: to testing with the band

The band of BG2 is merged and verified (the-advocate 3a0a62a5: test-game 1616 passed, the ports' boot 252, ABL 665): the title shows whole on map 56 beside Asgar's box. To testing with it.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08:

> la tarea de los títulos la podemos cerrar ahora.
