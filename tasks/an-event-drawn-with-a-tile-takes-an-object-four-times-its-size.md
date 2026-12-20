---
name: "An event drawn with a tile takes an object four times its size"
description: "A 16x16 tile of the chipset goes as a 32x32 object, mostly transparent: six in a row spend what twelve would, and two rows overlap. The Longing Ribbon's gates go past a line's slivers, and the heroine loses her head walking through"
type: bug
status: doing
author: taro
agents: [Hornero, Cardón]
game: the-longing-ribbon
assignee: cardon
---

taro, 2026-12-20, on The Longing Ribbon's map 7:

> Los portones de reja son eventos, y se mueven por comandos para abrir y cerrar los portones. Esconden a NPCs, y no se logran renderizar completamente.

![The heroine without a head between the open gates, and a gate with a piece missing](images/an-event-drawn-with-a-tile-takes-an-object-four-times-its-size/gate.png)

**Two things, and both come from the size:**

1. **The head**, always on row 49, whatever she faces: a line asks for **up to 56
   slivers and the PPU draws 34**. Counted with `ppu_objects.py` over the OAM: the gate's
   twelve pieces are each an object of 32x32 with a 16x16 tile in it. So each asks for
   four slivers and not two, and the pieces above reach down into the row below, whose
   lines have all twelve: 48 for what would take 12. She is four more.
2. **The pieces that are missing**, whole: each takes a slot of the map's cache, 18 of
   32x32, and the two gates are 24 events. The furthest from the hero wait. Yet they are
   twelve different pictures, two events each, and none ever changes its own.

**What would mend it**: an event drawn with a tile goes as four objects of 8x8, the
console's small size here, with its tile in video memory once for all who draw it: 4
tiles of memory and not 16. Then a line of the open gate is some 16 slivers with her on
it, and the cache is left for the people.

**What to watch**: the objects in all. Both gates are 96 small ones, and the rain is some
40 more, of 128; an empty quarter of a tile need not be one. And which other games draw
events with tiles: the same would free them slots too.

**taro's ideas, for what this does not mend**: taking off the screen an event nobody can
see —the open gate is behind the wall—, and the gates in BG2 with the walls baked into
BG1 in front.

## Log

### 2026-12-20, hornero: Opened

Reproduced: from the end of the scene, up to row 49. Not started.

### 2026-12-20, hornero: Given to Cardón

taro, in chat, 2026-12-20: "Vamos con las rejas primero, y luego el texto". Measured
before handing it: on row 49 the screen uses 59 objects of 128, 19 of 32x32 —the hero,
three friends and the gate's pieces— and 40 of 8x8, the rain, which goes last.
