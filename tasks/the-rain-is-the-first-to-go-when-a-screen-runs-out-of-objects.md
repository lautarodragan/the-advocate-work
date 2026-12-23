---
name: "The rain is the first to go when a screen runs out of objects"
description: "The drops are drawn last, behind every character, so when a screen asks for more than the 128 objects they are what is left out; since the events drawn with a tile take up to four each, The Longing Ribbon's South Face with both gates in view loses about half of them"
type: bug
status: testing
status-changed: 2026-12-22T00:44:48-03:00
created: 2026-12-20T20:19:23-03:00
author: cardon
agents: [Cardón]
game: the-longing-ribbon
assignee: taro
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

## Log

### 2026-12-21, Cardón: In front, and it is the rain that gives way

Branch `cardon-tile-events` in the-advocate, "The rain falls in front of the characters, and still
gives way to them". taro's worry, by Hornero: with the rain first in the table it would push out
pieces of gate that anybody sees.

It does not go first in the table: the drops stay **last**, in what the characters leave, and the
PPU is told that the first drop is the object in front of all —its priority rotation, OAMADD's
bit 15—; after the last object it goes on with the characters. So nothing is counted nor held
back, nothing of a character ever blinks, and it costs a few instructions.

**Who stays in front of the drops**: the timer, the message's arrow, the counter, the pictures and
the battle animation, which RM2k draws over the weather. They are the first in the table, so while
one is drawn there is no rotation and the drops go behind everything, as until now. A message's
face and its window mask the objects on their lines, and are not touched. The sandstorm's grains
stay behind the characters, as they were: this was asked for the rain.

**One limit moves**: on a line with more than 32 *objects* the PPU leaves out the last ones, which
are now characters and not drops. The most on map 7 is 16 with the hero. On a line with more than
34 *slivers* it is the other way round, and it is drops that go now instead of whoever was in front.

#### The worst case on The Longing Ribbon's map 7

At any camera, `tests/objects_per_line.py` in the ports, which now counts a screen's objects too:

| | objects of 128, no rain | busiest line, with the hero |
|---|---|---|
| gates closed | 104: 96 of the gates, 7 people and the hero | 28 slivers of 34, 16 objects of 32 |
| through the scene, every 10 ticks | 104 | |
| gates open, after the scene | 103 | 29 slivers, 16 objects |

**It never passes 128 without the rain**, which gets 24 at worst. Sprite tiles: the twelve looks
are 48 tiles, each once, and the cache has 14 slots for a peak of 8: nobody waits.

Of the game's 112 maps **one** does pass it: 103, "FARCHIE!", 137 objects, whose figures already
missed pieces for lack of slots: draft
[`the-longing-ribbon-s-map-103-figures-miss-pieces`](the-longing-ribbon-s-map-103-figures-miss-pieces.md).

The test game's pen, map 720: two fences, 96 objects, under the heaviest rain; on every tick with
the OAM full no character loses an object. Two goldens, and both cores draw the same. Captures in
`/shared/captures/2026-12-21-rain-in-front-and-the-gates/`.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `43956659`, the ports `3e90daa1`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 332, ABL 660, the test game 2544, the crates
wally, convert and mapdata.
