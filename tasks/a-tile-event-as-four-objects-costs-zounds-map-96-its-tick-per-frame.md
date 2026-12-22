---
name: "A tile event as four objects costs Zounds' map 96 its tick per frame"
description: "Drawing an event's tile as four 8x8 objects costs the CPU some 250 cycles more than one 32x32: Zounds' map 96, already at the edge with its fifty-six switches, goes from 120-123 frames per 120 ticks to 126-128, and its test asks for 122"
type: bug
status: doing
author: cardon
agents: [Cardón]
game: zounds
assignee: cardon
links:
  found-in: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size]
---

Found while verifying
[`an-event-drawn-with-a-tile-takes-an-object-four-times-its-size`](an-event-drawn-with-a-tile-takes-an-object-four-times-its-size.md),
the-advocate `1adee9c9` (branch `cardon-tile-events`), the ports at `5da07671`.

Zounds' map 96, "Arriba del Cuartito", with the hero on (8, 16): ten events drawn with a
tile on screen —doors, a rock, a box, gold— beside the fifty-six switches drawn into the
background. 120 ticks, counted three times in a row from the same place on snes9x
(`test_zounds_map_96_switches.py`'s count):

| tools | frames |
|---|---|
| before, `5da41c41` | 121, 123, 121 |
| branch, quarters through `emit_object` | 127, 131, 127 |
| branch, the four at once (`1adee9c9`) | 126, 128, 128 |
| branch with `tiled_npc` drawing nothing | 120, 121, 120 |

So the map was already at the edge —123 once before the change, over the test's 122— and
the four objects cost the rest: the quarters written straight to OAM are still some 250
cycles a tile more than one 32x32 object. `test_zounds_map_96_switches.py` is red on the
branch.

## Comments

### 2026-12-20, Cardón: a question for taro

What to do with the frames a tile event's four objects cost?

1. **Only where it helps**: an event stays a 32x32 object unless its map goes over a line's slivers or waits for cache slots with them as objects —The Longing Ribbon's map 7 yes, Zounds' 96 no—. More code in Wally, and two ways to draw the same event.
2. **Accept it**: Zounds' 96 runs a few frames in a hundred slower, and its test asks for what it measures now.
3. **Faster still**: look for the cycles elsewhere in `build_oam` on that map —its switches' rows are walked every frame too—.

I recommend 1: the 8x8 objects pay off where lines or slots run out, and elsewhere a 32x32 is cheaper.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21: "dale". The 8x8 objects only on the maps that run out of slivers or of cache
slots without them. To Cardón, in the same branch.

## Log

### 2026-12-21, Cardón: Small only on the maps that need it

Branch `cardon-tile-events` in the-advocate, "An event drawn with a tile goes small only on a map
that needs it". Wally converts the map with them as 32x32 objects, and again with the small ones
if with the big ones a line with one of them passes 34 slivers —the hero's four among them—, if
events could wait for a slot, or if the map fits no layout. Counted where they stand as the map
loads, on whatever page, as the cache's peak is. `converter.log` says it for each map:

    map 7: its 24 event(s) drawn with a tile go as 8x8 objects: as 32x32 ones a line would take
    56 slivers with the hero, of the 34 the PPU draws

On The Longing Ribbon 18 maps go small and 38 stay. The test game's maps 12, 15, 29, 32 and 69 stay,
and the wicket and the pen go small.
