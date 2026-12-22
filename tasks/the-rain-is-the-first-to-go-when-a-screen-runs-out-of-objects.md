---
name: "The rain is the first to go when a screen runs out of objects"
description: "The drops are drawn last, behind every character, so when a screen asks for more than the 128 objects they are what is left out; since the events drawn with a tile take up to four each, The Longing Ribbon's South Face with both gates in view loses about half of them"
type: bug
status: doing
author: cardon
agents: [Cardón]
game: the-longing-ribbon
assignee: cardon
links:
  found-in: [an-event-drawn-with-a-tile-takes-an-object-four-times-its-size]
---

Found while measuring
[`an-event-drawn-with-a-tile-takes-an-object-four-times-its-size`](an-event-drawn-with-a-tile-takes-an-object-four-times-its-size.md),
the-advocate `cbec33b4` (branch `cardon-tile-events`), The Longing Ribbon at the ports
`e7daecd9`.

The rain's drops are two 8x8 objects each, and `rain_oam` writes them **last**,
after every character —`build_oam` in `runtime/oam.s`—: behind them all, and the
first to be left out when the OAM's 128 fill. Since the events drawn with a tile are
up to four 8x8 objects each instead of one 32x32, a screen with many of them fills it:
on map 7, South Face, after the scene at the gate, with both gates in view (24 events,
96 objects), the heroine, three friends and the rain, the OAM is full —7 of 32x32 and
121 of 8x8— and about half of the drops' objects are not drawn. Before that change the
same screen used some 60 objects, but the heroine's head was not drawn (56 slivers on
her line).

![South Face with both gates in view: the OAM is full and the rain thin](images/the-rain-is-the-first-to-go-when-a-screen-runs-out-of-objects/gates-open.png)

To see it: The Longing Ribbon, the door at the top of map 9 with switch 66 on, the
scene to its end, and the camera on the heroine.

RM2k draws the weather **over** the events, not under them.

## Comments

### 2026-12-20, Cardón: a question for taro

What should give when a screen asks for more than the 128 objects?

1. **Rain in front**: the drops go first in the OAM, in front of every character, as RM2k draws the weather; when the 128 fill, what is left out is the characters furthest back —on South Face, pieces of the open gate that slid behind the walls—. Changes every rainy golden where a drop crosses a character.
2. **As it is**: the rain stays behind the characters and is what is left out; a crowded screen rains less.
3. **Hide what nobody sees**: your idea from the report —an event that a fully opaque cell of the layer above covers draws no object—, which frees the objects of the gate's pieces behind the walls on South Face; a bigger piece of work, and it does not help a screen that really shows that much.

I recommend 1: it moves towards RM2k, and the pieces it would lose on South Face are the ones behind the walls.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21, on the rain in front of every character: "coincido". It goes in Cardón's branch,
with the tile events that fill the OAM.

### 2026-12-21, hornero: The rain in front, and still the one that gives

taro, in chat, 2026-12-21:

> Me preocupa igualmente que no alcancen los tiles de objetos. No hay casos en los cuales no se pueden renderizar las rejas completas? O que desaparezca un pedazo de npc?

There is one, by the numbers of the tile events' task: with the gates closed and both in view the
characters take 104 objects, and the rain some 40 more. If the rain never gave way, pieces of a
closed gate would go. So the drops are drawn in front, as RM2k does, but only as many as the
characters leave room for. Cardón measures the worst case of the map too.
